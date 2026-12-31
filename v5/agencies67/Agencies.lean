import Std
namespace MA.Agencies67

--@ 15882 15884 15886 | 三十日未寄亦未交为自动失效，已及时的六十日资金短缺则有终止选择和半厘承诺费返还 | 两个钟分别从申请截止和通知签立起，费用以原额的百分之零点五表示，短缺无其他调整
theorem noticeOrDiscretion (mail hand fund amount fee : Nat) (endIt : Bool) :
    let valid := mail≤30 ∨ hand≤30
    let refund := valid ∧ fund>60 ∧ endIt = true ∧ amount=200*fee
    (refund ∨ ¬valid) ↔ (mail>30 ∧ hand>30) ∨ fund>60 ∧ endIt = true ∧ amount=200*fee := by
  dsimp only
  grind

--@ 15885 15905 15940 | 认可的第三人签服务协议能免卖方自签，仍需两份协议 | 收到接受通知，替代安排已获请求及准许，第三人为合格贷款人
theorem bothAgreements (approved third seller participation : Bool) :
    let ok := participation = true ∧ (seller = true ∨ approved = true ∧ third = true)
    seller = false → (ok ↔ approved = true ∧ participation = true ∧ third = true) := by
  dsimp only
  grind

--@ 15892 15893 15918 | 列举203(b)贷款，书免二级市场核准仍不能替代联邦贷款人资格与州内办公 | 只查三项，假设其他联邦保险有效，不推必须收购
theorem fhaRoute (listed seller waiver federal office : Bool) :
    let gate := listed = true ∧ (seller = true ∨ waiver = true) ∧ federal = true ∧ office = true
    listed = true → seller = false → (gate ↔ office = true ∧ waiver = true ∧ federal = true) := by
  dsimp only
  grind

--@ 15894 15942 | 州内有合格人员设施仍须维持两类保险及至少第六级的保险公司 | 无偏离批准，同一承保人，按级序数字，机构已确认人员
theorem servicingFacility (grade : Nat) (facility fidelity surety policy : Bool) :
    let ok := facility = true ∧ (fidelity = true ∨ surety = true) ∧ policy = true ∧ 6≤grade
    facility = true → fidelity = false → (ok ↔ policy = true ∧ surety = true ∧ grade>5) := by
  dsimp only
  grind

--@ 15895 15946 15961 | 联邦违约处理和保险要求具备，未收到借款人付款仍欠当月应汇利息 | 受保贷款，月末已到期未抵销，实收为零，保险和违约各项外给
theorem arrearsInterest (owed sent received : Nat) (insurance action : Bool) :
    let passAll := insurance = true ∧ action = true ∧ owed≤sent
    insurance = true → action = true → received=0 → sent=received → (¬passAll ↔ owed>0) := by
  dsimp only
  grind

--@ 15896 15897 | 小于百名股东的机构拟变更至少三分之一股份即触发即时通知，不能代替受让抵押房产的不反对书 | 同一卖方亦欲取得担保房产，限列举直接股份变动，非判定未列重大变化
theorem sharesNotSecurity (owners shares changed : Nat) (acquire written : Bool) :
    let tell := owners<100 ∧ 3*changed≥shares
    let prohibited := acquire = true ∧ written = false
    owners=99 → changed*3=shares → (tell ∧ prohibited ↔ acquire = true ∧ written = false) := by
  dsimp only
  grind

--@ 15899 15900 15920 | 申请人书面申请可启动复查，不能单凭复查跳过逐案审信和预先书面例外 | 只限可豁免的指南，申请人或卖方，非免除平等信贷法
theorem petitionNotWaiver (borrower seller consent individual : Bool) :
    let review := borrower = true ∨ seller = true
    let exception := seller = true ∧ consent = true ∧ individual = true
    borrower = true → (review ∧ ¬exception ↔ seller = false ∨ consent = false ∨ individual = false) := by
  dsimp only
  grind

--@ 15902 15941 | 同寄两指南仅一方适用新页恰在过五营业日、实质非报告变更且只有一方同意 | 均在未结承诺内，两个实质影响标志与报告属性相同，分立主体
theorem changingGuides (days : Nat) (material report seller servicer : Bool) :
    let sa := days≥5 ∧ (material = false ∨ report = true ∨ seller = true)
    let sb := days≥5 ∧ (material = false ∨ report = true ∨ servicer = true)
    (¬(sa ↔ sb)) ↔ days≥5 ∧ material = true ∧ report = false ∧ seller≠servicer := by
  dsimp only
  grind

--@ 15903 15909 15910 | 免除完全满足保证的依赖条件不替代卖方名义交割及可执行无抗辩债务 | 限文字保证依赖，非免除明示保证责任，合同其余条件成立
theorem reliance (waiver warranties own binding defense : Bool) :
    let gate := (waiver = true ∨ warranties = true) ∧ own = true ∧ binding = true ∧ defense = false
    warranties = false → waiver = true → (¬gate ↔ own = false ∨ binding = false ∨ defense = true) := by
  dsimp only
  grind

--@ 15904 15911 15930 | 纯纠违或必要维修可免两年租金限制协议，不能免未完工投保及托管 | 二至四户有现租客，修缮贷款，保险为必需，评估与其他要求已足
theorem codeRepairs (units need held : Nat) (code maintenance insured : Bool) :
    let agreement := 2≤units ∧ units≤4 ∧ code = false ∧ maintenance = false
    let early := insured = true ∧ need≤held
    2≤units → units≤4 → (¬agreement ∧ early ↔ (code = true ∨ maintenance = true) ∧ held≥need ∧ insured = true) := by
  dsimp only
  grind

--@ 15904 15935 | 纯必要维修时协议除外不取消含修缮起办费上界，与仅购房比较差集为超过1%且至1.5% | 三户楼，纯购与纯修分开比较，二年租约只问该项
theorem mixedRehab (amount fee : Nat) (essential : Bool) :
    let purchase := 100*fee≤amount
    let rehab := 200*fee≤3*amount
    essential = true → ((rehab ∧ ¬purchase ∧ essential = true) ↔ amount<100*fee ∧ 200*fee≤3*amount) := by
  dsimp only
  grind

--@ 15882 15908 15963 | 二十至三十年逐月等周期摊还下次月开始至到期共240至360期，30/360年折算一致 | 月末收款且到期整年，无中间断期，只计期数不估利息
theorem firstPayment (years periods first close : Nat) :
    first=close+1 → first+periods=close+12*years+1 → ((20≤years ∧ years≤30) ↔ 240≤periods ∧ periods≤360 ∧ 30*periods=360*years) := by
  grind

--@ 15912 15934 | 二十日前交付锁月末营业日，交割未欠款不能代替购入日的本息与费用审查 | 仅当月路径，另假定其他垫款为零
theorem timelyLoan (day purchase last closing : Nat) (fees delinquent : Bool) :
    let ok := day<20 ∧ purchase=last ∧ fees = true ∧ delinquent = false
    day≤19 → closing<purchase → purchase=last → (¬ok ↔ fees = false ∨ delinquent = true) := by
  dsimp only
  grind

--@ 15913 15916 15958 | 两阶段均免强制收取灾害保费托管，但交割灾害保险和法准其他托管仍独立 | 应收上限外给，收款可选限额另符，单月核对
theorem escrowException (contract paid maximum : Nat) (hazard separate : Bool) :
    let ok := contract=maximum ∧ paid=maximum ∧ hazard = true
    separate = false → contract=maximum → (¬ok ↔ paid≠maximum ∨ hazard = false) := by
  dsimp only
  grind

--@ 15914 15915 15917 | 惯例免产权保险及测绘并不自动免律师意见、通行描述及上级索图 | 无联邦索图，地区惯例均不要求，未投保未供图，按末句机构仍可要求解
theorem titleAndSurvey (opinion description demand customary : Bool) :
    let title := customary = false ∧ opinion = true
    let survey := customary = false ∧ demand = false
    customary = false → (title ∧ survey ∧ description = true ↔ demand = false ∧ opinion = true ∧ description = true) := by
  dsimp only
  grind

--@ 15882 15919 | 非修缮按买价和估值较低者，用较高者会漏掉九成以上的25%档 | 普通贷款正额，两估值均足覆盖至95%，排池保，检验档位非实际获保
theorem valuationBranch (price appraisal loan : Nat) :
    let v := min price appraisal
    90*v<100*loan ∧ 100*loan≤95*v → ((90*max price appraisal ≥ 100*loan) ↔ 90*price≥100*loan ∨ 90*appraisal≥100*loan) := by
  dsimp only
  grind

--@ 15919 | 从低档20%改高档25%的临界是严格超九成，九成五仍适用 | 普通贷款，已超八成且不超九成五，按本金整数单位不作舍入
theorem coverageCliff (value loan coverage : Nat) :
    80*value<100*loan → 100*loan≤95*value → (100*coverage=(if 100*loan≤90*value then 20*loan else 25*loan) → (5*coverage>loan ↔ 90*value<100*loan)) := by
  grind

--@ 15923 15924 15925 | 前一年证明不足时不能仅凭常见且可能持续就按指南认加班，近期换岗仍要历史资料及偿付判断 | 两年内换岗，其他核查均足，按指南采纳，未获豁免
theorem overtimeReport (typical likely proof history affordable : Bool) :
    let countIt := typical = true ∧ likely = true ∧ proof = true
    let ready := history = true ∧ affordable = true
    typical = true → likely = true → (ready ∧ ¬countIt ↔ history = true ∧ proof = false ∧ affordable = true) := by
  dsimp only
  grind

--@ 15926 15927 15931 | 常规替代表获准不恢复被停用估价人资格，结构与可比价值仍须进入评估 | 仅普通贷款，估价人经验足，表格其他分支排除
theorem appraisalSource (form banned condition comparables seller : Bool) :
    let ok := form = true ∧ seller = true ∧ banned = false ∧ condition = true ∧ comparables = true
    form = true → seller = true → (¬ok ↔ banned = true ∨ condition = false ∨ comparables = false) := by
  dsimp only
  grind

--@ 15882 15932 15933 | 按协议采用定义进度时最终本金九成等额并不能补救首批30%的缺口 | 承诺正额，三期累计，协议2.2明确同表，九月外限另满足，货币可精确表示
theorem aggregateDelivery (principal commitment first second last : Nat) :
    9*principal=10*commitment → last=commitment → 10*second≥6*commitment → ((10*first≥3*commitment ∧ 10*second≥6*commitment ∧ 10*last=9*principal) ↔ 100*first≥27*principal) := by
  grind

--@ 15936 15937 15943 15962 | 催收表信可用载日期记录替代，不能代替原签证书交付、票据副本留档与永久账户参与号 | 另有全部惯例文件，票据副本同时已交，表信未留存
theorem loanCopies (record certificate note number dated : Bool) :
    let ok := record = true ∧ dated = true ∧ certificate = true ∧ note = true ∧ number = true
    certificate = true → note = true → (¬ok ↔ record = false ∨ dated = false ∨ number = false) := by
  dsimp only
  grind

--@ 15945 15960 | 一般三年巡查未入户可行，不能据此放行超2500美元损失分期支取 | 按美元，满三年窗内一次合范围巡查，另问款项对应实地确认
theorem inspectionSubstitute (loss finished draw : Nat) (inspection routine : Bool) :
    let progress := inspection = true ∧ draw≤finished
    loss>2500 → routine = true → (routine = true ∧ ¬progress ↔ inspection = false ∨ finished<draw) := by
  dsimp only
  grind

--@ 15949 15950 | 优先留置即将附着与拟征收同时被知悉，迅速通知贷款方与立即通知保险路径不能相互替代 | 受保贷款，各通知均指合格收受者，征收另需具体批准
theorem preTaking (lien taking timely immediate approval : Bool) :
    let notify := (lien = true → timely = true) ∧ (taking = true → immediate = true ∧ approval = true)
    lien = true → taking = true → (¬notify ↔ timely = false ∨ immediate = false ∨ approval = false) := by
  dsimp only
  grind

--@ 15952 15954 | VA通常三十日等待与九十日建议期限可以分离，不能把等满前者当建议前提 | 通知与建议分别距首欠日数，排弃置出租等，普通路径
theorem vaRecommendation (notice recommend sue : Nat) :
    recommend≤90 → notice≤recommend → sue=notice+30 → (sue>90 ↔ notice>60 ∧ recommend>60) := by
  grind

--@ 15953 15955 15957 | 普通贷款拍前十五日建议与取得后六十日保护均适用，止赎中仍另须保护 | 取得与拍卖同日，无提前书止，无其他指示，完整天数
theorem protectProperty (bid sale endDay : Nat) (protectedDuring : Bool) :
    let allOK := bid+15≤sale ∧ protectedDuring = true ∧ sale+60≤endDay
    endDay=bid+75 → (allOK ↔ protectedDuring = true ∧ sale=bid+15) := by
  dsimp only
  grind

--@ 15956 | 未获机构同意时，全额和不足额的可单方选择恰好反转 | 止赎中核清垫付费用，末句HMFA按同一机构，限同意条件，排超额
theorem payoffReversal (offer due : Nat) (accept consent : Bool) :
    let gate := if offer=due then accept = true ∨ consent = true else accept = false ∨ consent = true
    offer≤due → consent = false → (gate ↔ (accept = true ↔ offer=due)) := by
  dsimp only
  grind

--@ 15907 15959 | 联邦贷款无加速权且无后续服务事项可免转让通知，不能由此推出买方可承担债务 | 只问通知豁免与承担的必要许可，区分带押买入和债务承担，假定无其他许可
theorem subjectNotAssumed (accel later consent required : Bool) :
    let exempt := accel = false ∧ later = false
    let assumeOK := consent = true ∨ required = true
    (exempt ∧ ¬assumeOK) ↔ accel = false ∧ required = false ∧ later = false ∧ consent = false := by
  dsimp only
  grind

--@ 15939 15944 15966 | 单笔澄清报告须用指定多用途表，要求答复时另需双份及卖方副本 | 限非月报且要求澄清者，已向机构传送，收件份数，排另有指示
theorem questionnaire (copies : Nat) (response sellerCopy correct : Bool) :
    let report := correct = true ∧ (response = true → copies≥2) ∧ sellerCopy = true
    copies=1 → (report ↔ response = false ∧ correct = true ∧ sellerCopy = true) := by
  dsimp only
  grind

--@ 15966 | 三十日截点不在短月自然存在，能填主表也不能省对账表及明细 | 考查日历可表示及附表齐交，不补短月，送达按指导语截至次月十日
theorem reportingClock (days delivery : Nat) (reconcile schedules : Bool) :
    let reports := days≥30 ∧ delivery≤10 ∧ reconcile = true ∧ schedules = true
    delivery=10 → (¬reports ↔ days<30 ∨ reconcile = false ∨ schedules = false) := by
  dsimp only
  grind

--@ 15947 15951 15952 | 特别宽限违约后建议交契时，第六十日前及首欠九十日内双钟可能恰差一天 | 自愿提出，利益最优、可售产权和全保险；首欠后满三十日开始宽限违约，单次建议兼作两项，交契非必选
theorem deedRecommendation (day : Nat) (best title insurance : Bool) :
    let deed := best = true ∧ title = true ∧ insurance = true
    let timely := day≤90 ∧ day<30+60 ∧ deed
    (day≤90 ∧ deed ∧ ¬timely ↔ day=90 ∧ title = true ∧ insurance = true ∧ best = true) := by
  dsimp only
  grind

--@ 15887 15888 15889 | 既有申请的贷款人继受者受约束，管辖同意不消除自愿再转让的事前书准要求 | 同一申请，贷款人仍受原承诺约束，排其他管辖及另订约
theorem successorConsent (succ connected prior transfer : Bool) :
    let submit := succ = true ∧ connected = true
    let assignOK := succ = true ∧ (transfer = true → prior = true)
    succ = true → (submit ∧ ¬assignOK ↔ connected = true ∧ transfer = true ∧ prior = false) := by
  dsimp only
  grind

--@ 15938 15909 | 借款人问卷必须不晚于交割日，房主出售者不填不构成该项缺漏，另要求贷款出售者为具名抵押权人 | 区分购房借款人、售房人和贷款人三主体，购房交割
theorem buyerQuestionnaire (done close : Nat) (named homeSeller : Bool) :
    let eligible := named = true ∧ done≤close
    homeSeller = false → (¬eligible ↔ named = false ∨ close<done) := by
  dsimp only
  grind

--@ 15946 15961 15965 | 只付月度应计利息但不循清算或信托人直汇仍不符；欠款不消除汇付 | 无当期本金及其他款，月利息正，应汇日已至，未收款
theorem remittanceModes (sent due : Nat) (wire clearing : Bool) :
    let passAll := due≤sent ∧ (wire = true ∨ clearing = true)
    0<due → (sent=due → (¬passAll ↔ wire = false ∧ clearing = false)) := by
  dsimp only
  grind

--@ 15947 | 两段各不超十二个月，计划合计十三至十八个月时联邦与普通贷款的期限条件分离 | 特别宽限违约后建议续宽，均已受批，已满足另行及时性
theorem forbearanceCliff (used next : Nat) :
    used≤12 → next≤12 → ((used+next≤18 ∧ ¬used+next≤12) ↔ 13≤used+next ∧ used+next≤18) := by
  grind

--@ 15947 | 清偿协议须签函但未触发报告的窗口为普通46至60日或联邦61至90日 | 最早欠期至签订，未逾十二月清偿上限，按本文两分支
theorem letterWindow (days : Nat) (fed : Bool) :
    let letter := if fed then 60 else 45
    let report := if fed then 90 else 60
    (letter<days ∧ ¬report<days) ↔ fed = true ∧ 61≤days ∧ days≤90 ∨ fed = false ∧ 46≤days ∧ days≤60 := by
  dsimp only
  grind

--@ 15904 | 两现租户均签仍不能只按总费核验各自可分摊涨额 | 适格非除外，基准租已建，两年中按相同份额分配合格费用，覆盖恰好总增加额，无其他变更
theorem rentAllocation (left right delta : Nat) :
    left+right=delta → ((2*left≤delta ∧ 2*right≤delta) ↔ left=right) := by
  grind

--@ 15894 | 五千万至一亿区间仍须先段按0.4%，仅超出部分按0.2%，有更高政府标准则取高 | 无特别调整，整数美元，所需保额乘一千精确计，限忠诚险
theorem insuranceLayers (portfolio other : Nat) :
    let here := 4*50000000+2*(portfolio-50000000)
    50000000≤portfolio → portfolio≤100000000 → (max here other=other ↔ other≥2*portfolio+100000000) := by
  dsimp only
  omega

--@ 16294 | 婚内仅可双个人或一张共同家庭单，离婚独立选单路径恰多出双方均具名家庭主保的组合 | 双在保雇员，两个共同合格子女，家庭选项各至少配一人，无交叉保障义务，投影只看具名状态
theorem familyNamed (left right : Bool) :
    let married := left = false ∧ right = false ∨ left = true ∧ right = false ∨ left = false ∧ right = true
    let separated := (left = true ∨ left = false) ∧ (right = true ∨ right = false)
    (separated ∧ ¬married) ↔ left = true ∧ right = true := by
  dsimp only
  grind

--@ 16294 | 独立双家庭单仅在每单有不同合格受养人时可行，若两个子女均获保各占其一 | 两个子女为仅有备选受养人，固定每张家庭单至少一受养人，离婚独立路径，行是父母列是子女
theorem childAllocation (aa ab ba bb : Bool) :
    let two := (aa = true ∨ ab = true) ∧ (ba = true ∨ bb = true)
    let disjoint := ¬(aa = true ∧ ba = true) ∧ ¬(ab = true ∧ bb = true)
    two ∧ disjoint ↔ (aa = true ∧ bb = true ∧ ab = false ∧ ba = false) ∨ (ab = true ∧ ba = true ∧ aa = false ∧ bb = false) := by
  dsimp only
  grind

--@ 16294 | 各人具名与否都能取到，同时具名需由两个不同受养人支持 | 两子女，家庭主保人数为二元指标之和，婚内共单覆盖全部，离婚可独立按人拆分
theorem aggregateNamed (pick : Bool) :
    let named := if pick then 1 else 0
    let old := fun l r : Nat => l+r≤1
    let split := fun l r : Nat => l+r≤2
    old named 0 ∧ old 0 named ∧ split named 0 ∧ split 0 named ∧ (¬old named named ↔ pick = true) ∧ split named named := by
  dsimp only
  grind

--@ 16290 16292 16308 | 普通州雇员新入职满条件且选基础寿险，医疗基础门槛可达但额外寿险免证上限为八倍 | 固定非季节、非紧急，无合理续期，首次合格，工资基数外给
theorem initialEmployee (months salary cover : Nat) (basic : Bool) :
    let health := months>3 ∧ basic = true
    let extraLife := health ∧ cover≤8*salary
    health ∧ ¬extraLife ↔ months≥4 ∧ basic = true ∧ cover>8*salary := by
  dsimp only
  grind

--@ 16293 16294 | 双雇员夫妻仅一人具名并不能替代受养人失格三十日内通知，年外转个人仍审其他保险或家庭变化证明 | 夫妻已在保，现有家属单保留另一合格家属，分别检通知和改保申请必要条件
theorem familyChange (delay : Nat) (left right other change : Bool) :
    let status := left≠right
    let switchOK := other = true ∨ change = true
    status → delay≤30 → ((status ∧ delay≤30) ∧ ¬switchOK ↔ change = false ∧ other = false) := by
  dsimp only
  grind

--@ 16295 16314 | 候工伤认定无薪可走全费续保，但单位撤销且无雇主份额补偿机制的文字条件会另外阻断 | 按全体参保雇员字面交集，排其他法定续保，不判零份额是否仍需机制
theorem abolishedEmployer (paid premium : Nat) (waiting abolished mechanism : Bool) :
    let leave := waiting = true ∧ premium≤paid
    let lost := abolished = true ∧ mechanism = false
    leave ∧ lost ↔ abolished = true ∧ waiting = true ∧ paid≥premium ∧ mechanism = false := by
  dsimp only
  grind

--@ 16296 16302 16311 | 事后发现自始不合格与错误材料导致获批的可终止分开，资格决定不循自保给付复核 | 已收保费，排联邦另规，资格事项，错误尚未构成欺诈，非其他救济
theorem erroneousEnrollment (ineligible wrong caused benefit : Bool) :
    let forced := ineligible = true
    let option := wrong = true ∧ caused = true
    let appeal := benefit = true ∧ ineligible = false
    forced → (¬appeal ∧ ¬option ↔ wrong = false ∨ caused = false) := by
  dsimp only
  grind

--@ 16300 16301 | 健康终止与通知取迟后31日节点可落在寿险携带申请之后而仍在转保九十日内 | 州雇员良好缴费离职，家保同日终止且受养人失格，健康仅比较文字节点，排其他延展
theorem clocksUponLeaving (endDay notice : Nat) :
    let health := max endDay notice+31
    let portable := endDay+31
    let convert := endDay+90
    (portable<health ∧ health≤convert) ↔ endDay<notice ∧ notice≤endDay+59 := by
  dsimp only
  grind

--@ 16297 16307 | 终止后丧失养老金即使同意扣款也失续保资格；仍享月金者又需授权代扣 | 通常州退休续保，保费已付申请齐，排首次或另续路径
theorem pensionCut (entitled lost deduction : Bool) :
    let pension := entitled = true ∧ lost = false
    let keep := pension ∧ deduction = true
    entitled = true → (¬keep ↔ lost = true ∨ deduction = false) := by
  dsimp only
  grind

--@ 16298 16299 | 同为六个月内申请，配偶及受养人仍会因再婚、替代团体保险资格或年龄而分离 | 原已参保，配偶在世非分居无本人雇员及退休资格，未展期，年龄完整周岁
theorem survivingFamily (months age : Nat) (married other : Bool) :
    let spouse := months≤6 ∧ married = false
    let child := months≤6 ∧ age<26 ∧ other = false
    spouse ∧ ¬child ↔ months≤6 ∧ married = false ∧ (age≥26 ∨ other = true) := by
  dsimp only
  grind

--@ 16303 16304 16298 | 转联邦当日已保的技术员退休31日内申请与遗孀六个月内申请为两次检验 | 1969年1月1日后州月金，当次申请获准且保至死亡，普通遗属无展期，仅问健康险
theorem guardFamily (days months : Nat) (transfer pension remarried : Bool) :
    let retire := transfer = true ∧ pension = true ∧ days≤31
    let survivor := retire ∧ months≤6 ∧ remarried = false
    retire → (¬survivor ↔ 6<months ∨ remarried = true) := by
  dsimp only
  grind

--@ 16305 16307 16294 | 再受雇如不放弃月退休金，不能同时以在职与退休双列，退休路径仍须扣款 | 福利职位，资格并存选一，固定退休金放弃恰与领取相反，退保等排除
theorem rehireChoice (waive active retired deduction : Bool) :
    let status := active≠retired
    let ok := status ∧ (active = true → waive = true) ∧ (retired = true → waive = false ∧ deduction = true)
    waive = false → (ok ↔ active = false ∧ retired = true ∧ deduction = true) := by
  dsimp only
  grind

--@ 16296 16306 | 资格变化默认次月末终止，恰在该末日才再入职不属于明文提前续接 | 无改期，月末绝对日外给，已缴清保费，限9.19(1)不论其他接续
theorem seamlessStart (changeMonth finalMonth cutoff start : Nat) (timely : Bool) :
    let usual := finalMonth=changeMonth+1
    let seamless := usual ∧ start<cutoff ∧ timely = true
    usual → start≥cutoff → ¬seamless := by
  dsimp only
  grind

--@ 16309 16310 | 合格事件可使保费税务变更与牙医离网后的换计划时机分离 | 同时具资格的在职州雇员，无集体谈判，限这两个入口
theorem taxChange (annual event dentistGone : Bool) :
    let tax := annual = true ∨ event = true
    let dental := annual = true
    dentistGone = true → ((tax ∧ ¬dental) ↔ event = true ∧ annual = false) := by
  dsimp only
  grind

--@ 16310 16313 | 18.75至不足20小时之内，两项计划的周工时门槛均随标准工时改变，不改变相互独立保险资格 | 活跃州半职，工时按四分之一小时，比较37.5与40标准周，账户只问医疗
theorem halfTime (quarters : Nat) (health basic : Bool) :
    let both := fun n : Nat => n≤quarters ∧ health = true ∧ basic = true
    both 75 ∧ ¬both 80 ↔ 75≤quarters ∧ quarters<80 ∧ health = true ∧ basic = true := by
  dsimp only
  grind

--@ 16312 16292 | 在职州雇员放弃医保切换给付需保留基础寿险，整期十二个月合计为三个月全额保费 | 可比外部保险证实、指定期提出，固定全月保费，税前精确，原医保合格
theorem buyoutAnnual (premium monthly months : Nat) (basic : Bool) :
    let allowed := basic = true ∧ months≤12 ∧ 4*monthly=premium
    allowed → premium>0 → (months=12 ↔ months*monthly=3*premium) := by
  dsimp only
  intro h pos;obtain ⟨_,hm,he⟩ := h;have hp : 0 < monthly := by omega
  rw [← he, ← Nat.mul_assoc];exact (Nat.mul_right_cancel_iff hp).symm

--@ 15070 15072 | 拨款预计不足的书面认定同时引起关停加入及调整费用收入表，下一财年投影另需九个月资料 | 只看这两条明示依据；足够资料允许作出而不强制作出
theorem projectedExcess (months : Nat) (current next written : Bool) :
    let forecast := current = true ∨ months≥9 ∧ next = true
    let adjust := written = true ∧ forecast
    let close := written = true ∧ forecast
    current = false → (close ∧ adjust ↔ written = true ∧ next = true ∧ 9≤months) := by
  dsimp only
  grind

--@ 15069 15070 | 未满六十五的残障人群开放期加入，188%与月四十小时均含边界，符合医保资格仍需D计划 | 2006起，本州居民无MassHealth资格，已满足任一列举残障标准，FPL整百分点
theorem disabilityRoute (age ratio hours : Nat) (medicare partD closed : Bool) :
    let eligible := (65≤age ∧ (medicare = false ∨ ratio≤500) ∨ ratio≤188 ∧ hours≤40) ∧ (medicare = true → partD = true)
    age<65 → (eligible ∧ closed = false ↔ ratio≤188 ∧ hours≤40 ∧ (medicare = false ∨ partD = true) ∧ closed = false) := by
  dsimp only
  grind

--@ 15068 15073 15074 | 非D资格且他保不付的一项，计划主付仍须有效期、目录或复核批准；请求复核本身不够 | 合格非住院自用药，未涉及Medicare，唯一他保，已付自付额，未命中授权限制
theorem secondaryCoverage (drugDay effective : Nat) (listed asked approved otherPays : Bool) :
    let primary := otherPays = false ∧ drugDay≥effective ∧ (listed = true ∨ approved = true)
    asked = true → listed = false → (primary ↔ effective≤drugDay ∧ approved = true ∧ otherPays = false) := by
  dsimp only
  grind

--@ 15075 15068 | 计划自办邮递收到处方付款并不补救有效期前取药或住院内使用 | 非D计划，维持药、自用及名录合格，配送渠道获批，分开寄件条件与给付
theorem prescribedMail (filled effective : Nat) (rx paid inpatient : Bool) :
    let send := rx = true ∧ paid = true
    let covered := effective≤filled ∧ inpatient = false
    send ∧ ¬covered ↔ paid = true ∧ rx = true ∧ (filled<effective ∨ inpatient = true) := by
  dsimp only
  grind

--@ 15076 15077 15079 | 从复审通知投邮同日发生资格变更，按营业日计第16至23日可同时错过变更报告而未触发二十日提醒 | 头等预付，变更及时性按同一书面提交，复审期从推定签收算，均为未关闭营业日
theorem reminders (filing : Nat) :
    let received := 3
    let remind := received+20<filing
    let miss := 15<filing
    (miss ∧ ¬remind ∧ filing≤received+30) ↔ 16≤filing ∧ filing≤23 := by
  dsimp only
  grind

--@ 15077 15078 15079 | 复审未交恰过三十营业日仅产生可终止事由，书面通知与救济说明仍单列 | 复审通知邮寄推定三日，至今未补交，非自动生效，预告例外另审
theorem terminateNotAutomatic (elapsed : Nat) (mailed review : Bool) :
    let cause := elapsed>3+30
    let notice := mailed = true ∧ review = true
    cause ∧ ¬notice ↔ elapsed≥34 ∧ (mailed = false ∨ review = false) := by
  dsimp only
  grind

--@ 15079 15080 | 拒绝加入的书面再议从投邮算十八营业日，误按十五将漏三日 | 头等预付，均开门，排其他复核对象，以收到申请为准
theorem reconsideration (elapsed : Nat) :
    let received := 3
    let deadline := received+15
    ((elapsed≤deadline ∧ elapsed>15) ↔ elapsed=16 ∨ elapsed=17 ∨ elapsed=18) := by
  dsimp only
  grind

--@ 15067 15080 | 末日遇不对外开放顺延到下一开放营业日，早一天和晚一天的相对位置可分离 | 原十五营业日边界外给，取额外临时关闭的解释，纯条件命题
theorem closedDoor (normal next filed : Nat) (shut : Bool) :
    let last := if shut then next else normal
    normal<next → (filed≤last ∧ normal<filed ↔ shut = true ∧ filed≤next ∧ normal<filed) := by
  dsimp only
  grind

--@ 15078 15081 15082 | 明知故意骗取给付引再入限制，而多付款追偿权不以欺诈成立为限 | 只问多付与欺诈事由，假定认定完成，行政裁量与实际回收另计
theorem overpaidWithoutFraud (overpaid deliberate falseInfo obtained : Bool) :
    let fraud := deliberate = true ∧ falseInfo = true ∧ obtained = true
    let recover := overpaid = true ∨ fraud
    recover ∧ ¬fraud ↔ overpaid = true ∧ (deliberate = false ∨ falseInfo = false ∨ obtained = false) := by
  dsimp only
  grind

--@ 17648 17649 | 个人分报按个人列，雇主分担不能加到居民保费，可使与公布最低保费的比较反转 | 固定相同期间、保障标准，非实际处罚判定；政府分担为零
theorem schedules (paid employer level : Nat) (joint married : Bool) :
    let individual := married = true ∧ joint = false
    individual → (paid≤level ∧ level<paid+employer ↔ paid≤level ∧ level-paid<employer) := by
  dsimp only
  grind

--@ 17649 17650 | 保费表可十二月一日送达，证明请求须在该日前，同日办两事最晚前一日 | 同年，同一日序且已符合居民购保等，分别接收
theorem decemberOne (day dec : Nat) :
    dec>0 → ((day≤dec ∧ day<dec) ↔ day≤dec-1) := by
  grind

--@ 17648 17650 17651 17653 | 证明拒绝的30日与处罚困难申诉各有入口，及时前者不补逾期的后者 | 同时两项争议，困难申诉截止外给，均具实质理由，逾期为可驳事由
theorem appealObjects (notice filed limit : Nat) (denied penalty : Bool) :
    let first := denied = true ∧ filed≤notice+30
    let miss := penalty = true ∧ limit<filed
    first ∧ miss ↔ denied = true ∧ penalty = true ∧ limit<filed ∧ filed≤notice+30 := by
  dsimp only
  grind

--@ 17653 17651 | 以个案指定补充期限为准，及时申诉也可能因不答而有终局驳回事由 | 有效困难申诉、正式请求、期限明确，非自动驳回
theorem informationRequest (answer deadline : Nat) (valid request responsive : Bool) :
    let dismiss := request = true ∧ (responsive = false ∨ deadline<answer)
    valid = true → request = true → (¬dismiss ↔ responsive = true ∧ answer≤deadline) := by
  dsimp only
  grind

--@ 17658 17659 17661 | 一至二十五人之间，唯一合格人恰是独资者时阻断小雇主准入，拒绝可申诉 | 人数按Connector计划合格受保人数，其余条件已足，另有书面决定，排参与或金额争议
theorem soleOwner (count : Nat) (onlyOwner denied : Bool) :
    let ok := 1≤count ∧ count≤25 ∧ ¬(count=1 ∧ onlyOwner = true)
    1≤count → count≤25 → ((¬ok ∧ denied = true) ↔ count=1 ∧ onlyOwner = true ∧ denied = true) := by
  dsimp only
  grind

--@ 17661 | 能证明实际收件晚于寄后三日时，三十三日之后仍可有及时申诉 | 小雇主书面指定表，无反证才用三日推定，按寄出日为零
theorem rebatePresumption (actual filed : Nat) (proof : Bool) :
    let receipt := if proof then actual else 3
    (33<filed ∧ filed≤receipt+30) ↔ proof = true ∧ 3<actual ∧ 33<filed ∧ filed≤actual+30 := by
  dsimp only
  grind

--@ 15066 15072 15074 | D计划受助者的合格D自付纳入年度上限，入会费不纳入，达到上限也不改变付款先后 | 符合拨款和补助类别，只有D自付及入会费，其他保障先用，只计年度自付条件
theorem partDSpending (partD fee cap : Nat) (exhausted : Bool) :
    let reaches := cap≤partD
    let pay := exhausted = true ∧ reaches
    exhausted = true → (cap≤partD+fee ∧ ¬pay ↔ partD<cap ∧ cap≤partD+fee) := by
  dsimp only
  grind

--@ 16346 16349 | 主要电子设备位于既有建筑时五百平方英尺含配柜不含列举线缆，误加线缆可能漏掉初案例外 | 合格州机构非购置，非出售或永久处分，线缆仅杆上或地下管内
theorem cabinetArea (base cabinets wires : Nat) :
    let light := base+cabinets≤500
    let wrong := base+cabinets+wires≤500
    (light ∧ ¬wrong) ↔ base+cabinets≤500 ∧ wires>500-(base+cabinets) := by
  dsimp only
  grind

--@ 16347 16352 | 书面无重大变化认定也不允许追溯豁免防串通证明或对公私同施的法律 | 拟核准追溯变更，排另列c.7C及62C，替代程序已拟，不推应予批准
theorem waiverFloor (written equal collusion standards : Bool) :
    let retro := written = true ∧ standards = true ∧ equal = false ∧ collusion = false
    written = true → standards = true → (¬retro ↔ equal = true ∨ collusion = true) := by
  dsimp only
  grind

--@ 16353 16354 | 已获准取得一半收益的信托，与项目报告均须年度九十日内，各自到期不能看平均时间 | 同一财政年，信托与项目报告分投；只考时间，假设收益合规
theorem fiscalReports (project fund : Nat) :
    project+fund=180 → ((project≤90 ∧ fund≤90) ↔ project=fund) := by
  grind

--@ 16355 | 启动一年以内与实施中断满一年含端不同，等长一年时已启动仍自动终止 | 已获批，整月以周年对应，未恢复，取刚满一年为及时
theorem lapseYear (start gap : Nat) :
    let lapse := start>12 ∨ (start≤12 ∧ gap≥12)
    start=gap → (lapse ↔ 12≤start) := by
  dsimp only
  grind

--@ 16357 16383 16384 | 总合同额与未完余额年化两种分子，仅在总限额位于两和之间时改变门槛 | 公共建筑工程，一未完两年、一投标三年，基准标无备选，单项已足，金额乘六精确，非裁断
theorem annualizedBacklog (total work bid limit : Nat) :
    let gross := 3*total+2*bid
    let net := 3*work+2*bid
    work≤total → ((¬(gross≤6*limit ↔ net≤6*limit)) ↔ net≤6*limit ∧ 6*limit<gross) := by
  dsimp only
  grind

--@ 16383 16384 | 现合同120剩48余两年，新标90分三年，总额法90余额法54，总限70结论分开 | 相同金额单位，单项限额90，无备选，限额为整数，项目均合定义
theorem annualizedExample (limit : Nat) :
    let full := 3*120+2*90
    let balance := 3*48+2*90
    (balance≤6*limit ∧ 6*limit<full ↔ 54≤limit ∧ limit≤89) ∧ (balance≤6*70 ∧ 6*70<full) := by
  dsimp only
  grind

--@ 16358 16380 16384 | 证书有效日23时59分期满，合格期内即使未选备选项目也要全加再比单项上限 | 精确分钟，排延期、暂停；只比较届满之前，证书限额外给
theorem singleProject (base extras limit minute : Nat) :
    let valid := minute<23*60+59
    valid → ((base≤limit ∧ ¬(valid ∧ base+extras≤limit)) ↔ base≤limit ∧ extras>limit-base) := by
  dsimp only
  grind

--@ 16358 16365 | 承揽及分包两证并延相同期限，共同可延的数量门槛取既延月数较大者 | 仅期限条件，无相应重大不利改变，延期非当然
theorem renewals (general sub n : Nat) :
    ((general+n≤6 ∧ sub+n≤6) ↔ max general sub+n≤6) := by
  grind

--@ 16359 16366 | 新增特殊分包类别与总包类别安排均以总标接收前可取证为基准，误用分包日会多拒一段 | 两个特殊类别均已成立，只问时间安排文字，不推能迟交分包证
theorem specialSchedule (gReady sReady subDay genDay : Nat) :
    let both := gReady<genDay ∧ sReady<genDay
    subDay<genDay → (both ∧ ¬sReady<subDay ↔ gReady<genDay ∧ subDay≤sReady ∧ sReady<genDay) := by
  dsimp only
  grind

--@ 16360 16367 | 两类总评分下限不同则相同分值仅在下限之间遇不同的低分禁止 | 两指南下限独立外给，假设同量纲，适用类别已定，不推其余条件
theorem categoryMinimum (score general sub : Nat) :
    ((score<general ∧ ¬score<sub) ∨ (score<sub ∧ ¬score<general)) ↔ min general sub≤score ∧ score<max general sub := by
  grind

--@ 16362 16363 16368 16369 | 五年和三年窗口各采可靠项目，旧项目低分可使总包未达而分包已达平均门槛 | 平行比较，分别一项两年前共同分数及总包另采四年前一项，按整周年，均无其他样本；同门槛非事实断言
theorem samplingWindows (recent aged floor yrs : Nat) :
    let general := if yrs≤5 then 2*floor≤recent+aged else floor≤recent
    let sub := if yrs≤3 then 2*floor≤recent+aged else floor≤recent
    3<yrs → yrs≤5 → (sub ∧ ¬general ↔ floor≤recent ∧ recent+aged<2*floor) := by
  dsimp only
  grind

--@ 16364 16371 | 总分包同日初定不同日收件，索副本期限分离而机关三十日终定同源 | 以初定为零，营业日，双方均未延长，仅用分包正文开头，排尾部附带文字
theorem differentStarts (first second request finalDay : Nat) :
    let g := request≤first+5 ∧ finalDay≤30
    let s := request≤second+5 ∧ finalDay≤30
    first≤second → (s ∧ ¬g ↔ first+5<request ∧ request≤second+5 ∧ finalDay≤30) := by
  dsimp only
  grind

--@ 16370 16387 16389 | 分包不得发容量评级，已担保须证据；证上仍列均分和不及格项目数 | 核给证文本字段与担保证据，不推出实质合格
theorem bondNoRating (rated bonded evidence score count : Bool) :
    let ok := rated = false ∧ (bonded = true → evidence = true) ∧ score = true ∧ count = true
    bonded = true → evidence = true → (¬ok ↔ rated = true ∨ score = false ∨ count = false) := by
  dsimp only
  grind

--@ 16381 16382 | 未交更新表须拒与已交及时补正形式错不得仅据此拒的情形互斥 | 适当承揽证已交，仅形式错误，已请求补正
theorem completeNotPerfect (filed prompt error : Bool) :
    let reject := filed = false
    let protect := filed = true ∧ error = true ∧ prompt = true
    error = true → ((¬reject ∧ ¬protect) ↔ filed = true ∧ prompt = false) := by
  dsimp only
  grind

--@ 16388 16390 | 分包递交了两材料可过齐件关，但实质遗漏仍禁止补正，不能用酌准轻微形式更正路径 | 适格证书和更新表，给定轻微形式瑕疵及另有无实质遗漏
theorem subMaterial (certificate update material chance : Bool) :
    let filed := certificate = true ∧ update = true
    let allowed := filed ∧ material = false ∧ chance = true
    chance = true → (filed ∧ ¬allowed ↔ material = true ∧ certificate = true ∧ update = true) := by
  dsimp only
  grind

--@ 16383 16385 16391 | 总分包评分表与答复均公开，更新表均不公开，机关目的承诺不能变公开性质 | 仅列举的认证档案类别，0评分1答复2更新3其他，限制资格核查用途
theorem publicFile (kind : Nat) (promise : Bool) :
    let contractor := kind=0 ∨ kind=1
    let sub := kind=0 ∨ kind=1
    let agency := contractor ∨ promise = true
    kind≤3 → (agency ∧ ¬sub ↔ promise = true ∧ 2≤kind) := by
  dsimp only
  grind

--@ 16386 16369 | 九十日内评表合计各项也不许与分包商协商评分 | 完工时起无提前终止，两项标准，认证准确，排其他评分
theorem subReview (day aScore bScore total : Nat) (negotiated : Bool) :
    let valid := day≤90 ∧ total=aScore+bScore ∧ negotiated = false
    day=90 → total=aScore+bScore → (¬valid ↔ negotiated = true) := by
  dsimp only
  grind

--@ 16373 16374 16375 | 工资违法终裁可提议排除，任职中提供服务的机关雇员不在该通道，拟期不得超五年 | 工资违法限列举，合格提议人，关联者另需点名通知听证机会
theorem exclusionScope (years : Nat) (employee adjudicated affiliate named process : Bool) :
    let ok := employee = false ∧ adjudicated = true ∧ years≤5 ∧ (affiliate = true → named = true ∧ process = true)
    adjudicated = true → affiliate = true → (¬ok ↔ employee = true ∨ 5<years ∨ named = false ∨ process = false) := by
  dsimp only
  grind

--@ 16375 16377 | 拟排除通知后十四日听证申请与拒绝解除后禁三十日重提并非同一时钟 | 先后两阶段按距各自起算的同一日数比较，排第30天争议
theorem debarmentClocks (elapsed : Nat) :
    let hearing := elapsed≤14
    let barred := elapsed<30
    elapsed≠30 → ((¬hearing ∧ barred) ↔ 15≤elapsed ∧ elapsed≤29) := by
  dsimp only
  grind

--@ 16808 16809 16817 | 未列明的协助方式仍须在法定职权、法律许可、请求及资源范围中 | 公采反浪费范围，机关请求，仅考察明文授权可能，不排独立调查
theorem assistance (procurement lawful request resources : Bool) :
    let extra := procurement = true ∧ lawful = true
    let help := extra ∧ request = true ∧ resources = true
    request = true → resources = true → (¬help ↔ procurement = false ∨ lawful = false) := by
  dsimp only
  grind

--@ 16810 16817 | 公职举报人书面限对象同意不覆盖另一个接收方，必要披露时合作机关仍受保密约束 | 同意签字有效，有协议共享，必要含不可避免且由总监认定，法外依据排除
theorem limitedConsent (consent covered necessary confidential : Bool) :
    let permit := consent = true ∧ covered = true ∨ necessary = true
    let compliant := permit ∧ confidential = true
    covered = false → (compliant ↔ necessary = true ∧ confidential = true) := by
  dsimp only
  grind

--@ 16811 16814 16813 | 普通面谈可带律师不等于机关提供，私会主张拒答特权与事前撤销传票动议中止为独立保护 | 召集日及此前向Suffolk法院提出，排续令和其他事由，拒答仅限当时该问题
theorem witnessRights (filing hearing : Nat) (privilege : Bool) :
    let stay := filing<hearing
    let answerBlocked := privilege = true
    let provide := False
    answerBlocked ∧ ¬stay ∧ ¬provide ↔ privilege = true ∧ hearing≤filing := by
  dsimp only
  grind

--@ 16815 16816 | 已请求书面答复的报告自发出三十日，及时回复不替代转介建议与多数授权 | 限1.09(3)正式转介，普通通知另列，计票基数外给
theorem referrals (yes votes days : Nat) (recommended : Bool) :
    let formal := recommended = true ∧ 2*yes>votes
    days≤30 ∧ ¬formal ↔ days≤30 ∧ (recommended = false ∨ 2*yes≤votes) := by
  dsimp only
  grind

--@ 16818 16819 16820 | 非公开请求须由总监回应，可合法委托员工也不能偏私或造成图私利印象 | 员工已被授权并被认定适当，不等于准予公开，排法律禁止
theorem recordsConduct (nonpublic forbidden gain appearance : Bool) :
    let assignment := nonpublic = true ∧ forbidden = false
    let conductOK := gain = false ∧ appearance = false
    nonpublic = true → (assignment ∧ ¬conductOK ↔ forbidden = false ∧ (gain = true ∨ appearance = true)) := by
  dsimp only
  grind

--@ 16348 16347 | 开放竞争与无冲突的项目仍可能须委员本人回避；只查本人会漏掉家庭成员利益 | 未主张268A合规推定，排其他利益，其余五项满足，不判断决定无效
theorem voteOrMember (conflict fair member family : Bool) :
    let clear := conflict = false ∧ fair = true
    let allowed := clear ∧ ¬(member = true ∨ family = true)
    (clear ∧ member = false ∧ ¬allowed) ↔ conflict = false ∧ fair = true ∧ member = false ∧ family = true := by
  dsimp only
  grind

--@ 16378 16386 | 使用在先则分包评价九十日起点前移，仅按许可证日可能误收迟件 | 使用与发证都早于整体终止，未提前解除分包
theorem completionClock (used certificate ended sent : Nat) :
    let start := min used (min certificate ended)
    used<certificate → certificate≤ended → ((sent≤certificate+90 ∧ ¬sent≤start+90) ↔ used+90<sent ∧ sent≤certificate+90) := by
  dsimp only
  grind

--@ 16843 16860 | 两种重大合同均存在违反事前选定要求却未落入明示无效时间条件的间隔 | 授标与签立先后固定，事件严格排序、无同刻，另行保留法律后果
theorem selectionGap (award sign choose : Nat) :
    let late := ¬choose<award
    let voidTime := ¬choose<sign
    award<sign → choose≠award → ((late ∧ ¬voidTime) ↔ award<choose ∧ choose<sign) := by
  dsimp only
  grind

--@ 16844 16861 | 两种合同的多代表预选名单期限均不逾五年，名单内免再公告不免首次十四日 | 两制度各自适用，初次公告届满均在办公日，单一项目公开另论
theorem prequalified (years lead : Nat) (listed multiple : Bool) :
    let initial := years≤5 ∧ lead≥14
    let noRepeat := initial ∧ listed = true ∧ multiple = true
    listed = true → multiple = true → (¬noRepeat ↔ 5<years ∨ lead≤13) := by
  dsimp only
  grind

--@ 16845 16862 | 两制度在职代表满五年仍须有注册、类似公共项目管理及额外资格，并签雇佣监督协议 | 已被正式指定，类似施工和监督年数整体输入，两法分别适用
theorem employeeRoute (years : Nat) (licensed practice extras agreement : Bool) :
    let qualified := years≥5 ∧ licensed = true ∧ practice = true ∧ extras = true
    let duties := qualified ∧ agreement = true
    years=5 → licensed = true → (¬duties ↔ practice = false ∨ extras = false ∨ agreement = false) := by
  dsimp only
  grind

--@ 16846 16847 16863 16864 | 两制度代表在订约当日作独立性证明可满足时点，机关在授标当日才作选任证明则不行 | 两个证词内容齐，固定同日为同一时点语义；以同时刻建模，不排一天内先后
theorem differentCertifications (rep contract agency award : Nat) :
    let ready := rep≤contract ∧ agency<award
    rep=contract → ((¬ready ∧ agency≤award) ↔ agency=award) := by
  dsimp only
  grind

--@ 16848 16865 | 两类重大合同生效年度即使完成每月设计报告，仍须年底前具誓年报 | 无假日顺延，固定正常开放十二月三十一，接收者齐，各月为合格不同月份
theorem swornReport (filed december months : Nat) (sworn : Bool) :
    let annual := filed≤december ∧ sworn = true
    months=12 → ((months=12 ∧ ¬annual) ↔ december<filed ∨ sworn = false) := by
  dsimp only
  grind

--@ 16850 16851 | 无阻现场和文件访问义务不等于可跳过申请人书面描述与地址，齐备才检六十日答复 | 合格请求者，另有书面形式，普通工作日届满，适格答复不局限交件
theorem publicRequest (delay : Nat) (site records address description : Bool) :
    let access := site = true ∧ records = true
    let overdue := address = true ∧ description = true ∧ delay>60
    access → (¬overdue ↔ address = false ∨ description = false ∨ delay≤60) := by
  dsimp only
  grind

--@ 16868 | 若拒绝外部请求，拒绝送达与纠错决定送达各启动三十日 | 设计施工适格申请，书面救济材料全，已认不当拒绝，办公日届满，仅问原始时钟
theorem reconsiderDisclosure (denial appeal decision reply : Nat) (access : Bool) :
    let timely := appeal≤denial+30 ∧ reply≤decision+30
    access = true → appeal=denial+30 → (¬timely ↔ decision+30<reply) := by
  dsimp only
  grind

--@ 16842 16852 16859 16869 | 两类合同的过失与故意违法各一，按总额一万五千元校验会误放单项越界 | 两类均按定义，区分合法行为失当与故意错误，已落入制裁条款，不叠计，美元
theorem perViolation (negligent intentional : Nat) :
    let passBoth := negligent≤5000 ∧ intentional≤10000
    negligent+intentional=15000 → (passBoth ↔ negligent=5000 ∧ intentional=10000) := by
  dsimp only
  grind

--@ 16853 16854 16841 | 制裁事实编号和救济说明未必与申诉及时性同步，休息日届满可延至下一工作日 | 按收件次日起算，已收到通知，书面递交总监，未推材料瑕疵影响起算
theorem noticePapers (receipt next filed : Nat) (shut facts rights : Bool) :
    let last := if shut then next else receipt+30
    receipt+30<next → (filed≤last ∧ filed>receipt+30 ∧ ¬(facts = true ∧ rights = true) ↔ shut = true ∧ receipt+30<filed ∧ filed≤next ∧ (facts = false ∨ rights = false)) := by
  dsimp only
  grind

--@ 16870 16858 16868 | 不当拒绝信息的救济与制裁申诉虽均三十日，周末可使相邻两次收件的末日相同 | 设计施工，信息拒绝与制裁分别送不同当事人，同一申诉日，先者第30日周六后者周日，周一开门，均收到有效通知，制裁三十日据另核5.16，与4.16原文相同不重复登记
theorem simultaneousChallenges (first second monday filed : Nat) (reason right : Bool) :
    let valid := reason = true ∧ right = true
    let info := filed≤first+30+2
    let sanction := filed≤second+30+1
    second=first+1 → monday=first+32 → valid → ((info ↔ sanction) ∧ (info ↔ filed≤monday)) := by
  dsimp only
  grind

--@ 16891 16897 | 区内一般准入附守规条件，进入不因已有默许而消除张贴或口头禁令 | 他人场所，入口明示或所有人有效警告，排撤回
theorem permissionNotice (entered implied post warning : Bool) :
    let barred := post = true ∨ warning = true
    let agreed := entered = true
    let conflict := agreed ∧ barred
    implied = true → (conflict ↔ entered = true ∧ (post = true ∨ warning = true)) := by
  dsimp only
  grind

--@ 16892 16899 16915 | 志愿者获雪车紧急特许仍需从公道或机关准予的路径进入，且走该类交通通道 | 非军车，主管认定应急且授权警官，非一般娱乐车辆，特许对象仅指示公道
theorem snowPermission (permit emergency publicWay alternative designated : Bool) :
    let snow := permit = true ∧ emergency = true
    let gate := (publicWay = true ∨ alternative = true) ∧ designated = true
    snow → (¬gate ↔ designated = false ∨ publicWay = false ∧ alternative = false) := by
  dsimp only
  grind

--@ 16890 16902 16914 | 报警门槛达到，机关执法人员并非都可替代区内警察总部受报 | 普通机动车，警察含州警，另有负责人可执法，限报告地点与权限分离
theorem policeReport (report police director headquarters : Bool) :
    let authorized := police = true ∨ director = true
    let wrong := report = true ∧ headquarters = false
    director = true → police = false → ((authorized ∧ wrong) ↔ report = true ∧ headquarters = false) := by
  dsimp only
  grind

--@ 16893 16895 | 私地控制人可允饮酒但非所有人时不能仅凭此在他人墙面张贴 | 同一私宅，进行两行为且无代理，饮用物依法属酒精，排其他授权
theorem consentNotUniversal (owner control wallOwner : Bool) :
    let drink := owner = true ∨ control = true
    let post := owner = true ∨ wallOwner = true
    (drink ∧ ¬post) ↔ owner = false ∧ control = true ∧ wallOwner = false := by
  dsimp only
  grind

--@ 16894 16896 16905 | 签工业污水合同仅过排入系统前置条件，不允许向街道排污或放垃圾桶 | 公道，工业签约早于排放，另有泵水及垃圾桶行为变量
theorem sewageLimit (signed discharged : Nat) (drain bin : Bool) :
    let contract := signed<discharged
    let street := drain = true ∨ bin = true
    contract → ((¬(contract ∧ ¬street)) ↔ drain = true ∨ bin = true) := by
  dsimp only
  grind

--@ 16903 16904 | 发传单需授权，受保护权利经合理确认须给附合理条件的许可，给许可义务不等于已经授权 | 机关物业，已申请、认定外给，排违宪推论，限未获时先行分发
theorem leaflet (applied established given distributed : Bool) :
    let duty := applied = true ∧ established = true
    let barred := distributed = true ∧ given = false
    duty ∧ barred ↔ established = true ∧ distributed = true ∧ given = false ∧ applied = true := by
  dsimp only
  grind

--@ 16904 16930 | 机关地商业活动有特别许可仍受服务、就业反歧视约束 | 6.02设施持证经营者，受法律允许范围，已知按列举特征，排平行法独立违法
theorem permittedVendor (permit covered goods jobs services : Bool) :
    let activity := permit = true
    let noBias := covered = true → goods = false ∧ jobs = false ∧ services = false
    activity ∧ ¬noBias ↔ covered = true ∧ permit = true ∧ (goods = true ∨ jobs = true ∨ services = true) := by
  dsimp only
  grind

--@ 16930 | 删除列举服务歧视分支只在独立平等义务未被违反且确有列举歧视时改变文本命中 | 限列明相对人，假设其他法违反作为独立输入，不主张真实个案一定存在
theorem facilitiesScope (lessee licensee listed external : Bool) :
    let covered := lessee = true ∨ licensee = true
    let full := covered ∧ (listed = true ∨ external = true)
    let short := covered ∧ external = true
    (full ∧ ¬short) ↔ listed = true ∧ external = false ∧ (lessee = true ∨ licensee = true) := by
  dsimp only
  grind

--@ 16900 34159 34178 | 区规领证年龄含满六月，州法领证超过六月，州法接种则含边界，文字分离恰在到龄当日 | 居民自幼持续饲养普通犬，无犬舍、研究、迁入、临时展览、豁免等；日期按日，不校改印刷章号
theorem sixthMonth (day anniversary : Nat) :
    let zone := anniversary≤day
    let license := anniversary<day
    let vaccine := anniversary≤day
    (zone ∧ vaccine ∧ ¬license ↔ day=anniversary) ∧ (license → zone ∧ vaccine) := by
  dsimp only
  grind

--@ 16900 34159 34178 | 已过龄但取得医疗豁免的犬仍须领证，可凭合格豁免证明满足发证材料而无接种证明 | 资格机关已作有效豁免，排犬舍和研究，非已豁免自动发证，排公证替代件
theorem exemptProof (age sixth : Nat) (exempt proof vaccinated : Bool) :
    let obligation := sixth<age
    let shots := sixth≤age ∧ exempt = false
    let papers := vaccinated = true ∨ exempt = true ∧ proof = true
    vaccinated = false → (obligation ∧ ¬shots ∧ papers ↔ age>sixth ∧ exempt = true ∧ proof = true) := by
  dsimp only
  grind

--@ 16900 | 已获实际参赛时段免绳并不文字消除扣留中任一独立触发，走失另计 | 仅对照第2与4款孤立文义，排实际执法推论，不推犬只已逃散
theorem dogAtTrial (leash trial exempt loose : Bool) :
    let duty := ¬(trial = true ∧ exempt = true)
    let seize := leash = false ∨ loose = true
    loose = false → (¬duty ∧ seize ↔ trial = true ∧ exempt = true ∧ leash = false) := by
  dsimp only
  grind

--@ 16901 16924 16923 16927 | 未经私地权利人准许遗车同时落入禁止弃物与专门车辆路径，停车文员有协调职责但非警务 | 非本人地，权利人含所有或承租人，普通机动车个人财产，排其他授权
theorem abandonVehicle (abandon owner lessee police : Bool) :
    let general := abandon = true
    let vehicle := general ∧ owner = false ∧ lessee = false
    let clerk := vehicle ∧ police = false
    general → (¬clerk ↔ owner = true ∨ lessee = true ∨ police = true) := by
  dsimp only
  grind

--@ 16906 16904 | 一般商业活动许可不自动排除独立水域特别禁令，普通休闲钓具另论 | 限第3款，非提供作业指引，不论其他法律限制
theorem eventPermit (permitted covered ordinary : Bool) :
    let block := covered = true ∧ ordinary = false
    permitted = true → (¬block ↔ covered = false ∨ ordinary = true) := by
  dsimp only
  grind

--@ 16907 16908 16909 | 正式投诉按连续日各五百上界，非刑事通知另循特定罚额，执法授权与程序选择分离 | 已授权知悉者，单一持续项目，假设特定额外给，无例外，投诉最高不推实际
theorem alternativePenalty (days rate : Nat) (authorized alternative : Bool) :
    let ceiling := 500*days
    let path := authorized = true ∧ alternative = true
    days=3 → path → (3*rate>ceiling ↔ rate>500) := by
  dsimp only
  grind

--@ 16912 16917 16922 | 单号侧特许可泊在开始积雪即须移车，开铲前干扰清雪即可另触移车，不以违停为前提 | Auman普通位置不在延伸路缘人行横道，警方未另示，已停车
theorem oddStreet (odd cross snow plow obstruct : Bool) :
    let allowed := odd = true ∧ cross = false ∧ snow = false
    let ticket := odd = true ∧ plow = true
    let move := obstruct = true
    odd = true → cross = false → (¬allowed ∧ ¬ticket ∧ move ↔ snow = true ∧ plow = false ∧ obstruct = true) := by
  dsimp only
  grind

--@ 16916 16925 | 校区每小时十五英里与一般三十五及合理速度共同限制，仅在常规上界较高时有额外效果 | 指定Barnum段，按条文静态比较，普通车辆，其他标速不低，合理上界外给
theorem schoolSpeed (reasonable speed : Nat) :
    let regular := min reasonable 35
    let school := min regular 15
    (speed≤regular ∧ speed>school) ↔ 15<speed ∧ speed≤reasonable ∧ speed≤35 := by
  dsimp only
  grind

--@ 16918 16920 | 已在Antietam东向指定路口按牌停车也不能解除特定时段右转Auman禁令 | 比较同一次行程两检查点，交警未另示，分钟数，排四端点，非实地指路
theorem turnWindow (clock : Nat) (stopped : Bool) :
    let rush := (420<clock ∧ clock<540) ∨ (810<clock ∧ clock<1020)
    stopped = true → 540<clock → (¬(stopped = true ∧ ¬rush) ↔ 810<clock ∧ clock<1020) := by
  dsimp only
  grind

--@ 16912 16919 16921 | 绿灯后才进入标线人行横道的行人仍受让行保护，标线外延定义不能直接代替明示标线要件 | 直行，排其他路口占用，不推无标线即无其他保护
theorem pedestrianOverride (green marked existing crossing extension : Bool) :
    let cross := marked = true ∨ extension = true
    let signalYield := green = true ∧ cross ∧ existing = true
    let mustYield := marked = true ∧ crossing = true
    green = true → (mustYield ∧ ¬signalYield ↔ marked = true ∧ crossing = true ∧ existing = false) := by
  dsimp only
  grind

--@ 16916 16920 | Sherman指定段向南且不超过三十，反向即使满足一般三十五也不行 | 普通车辆，合理速度上界至少三十五，路段锁定
theorem oneDirection (speed : Nat) (south : Bool) :
    let route := speed≤30 ∧ south = true
    speed≤35 → (¬route ↔ south = false ∨ (31≤speed ∧ speed≤35)) := by
  dsimp only
  grind

--@ 16934 16938 16940 | 直接主盒接警与中央站公司的更新义务均可触发日罚，只有前者在本款有主盒预报义务 | 各主体分别适用，无重叠，资料变化未更，满日数，只算可能额
theorem masterUpdate (days fee : Nat) (direct central : Bool) :
    let master := direct = true
    let possible := (master ∨ central = true) ∧ fee=50*days
    direct≠central → (possible ∧ ¬master ↔ central = true ∧ fee=50*days) := by
  dsimp only
  grind

--@ 16938 16942 | 采纳时已有设备的自动拨号拆除从采纳算，主盒资料从挂号通知寄出算，两六十天界可分离 | 两种设备并存，采纳为零，计算未完成时机，非合并罚金
theorem legacyClocks (sent day : Nat) :
    let disconnect := day≤60
    let disclose := day≤sent+60
    (disclose ∧ ¬disconnect) ↔ 61≤day ∧ day-60≤sent := by
  dsimp only
  grind

--@ 16943 16946 | 五户与六户住宅钥匙盒门槛不同，转让硬接线探测器条文未照搬六户界 | 州法26E或F背景，排26A至C，已安装报警，首次后转让，局限库中残句明示义务部分
theorem sixUnits (units : Nat) (resale alarm : Bool) :
    let key := units≥6 ∧ alarm = true
    let smoke := resale = true
    alarm = true → (smoke ∧ ¬key ↔ resale = true ∧ units≤5) := by
  dsimp only
  grind

--@ 16937 | 消防主管执行自动喷淋要求，遇实际用水危险应容许建筑规范替代；附属车库不享独立车库免除 | 普通拟使用住宅车库，非电话或旧军用，另规未变，不推执法结果
theorem fireAuthority (attached danger substitute sprinkler : Bool) :
    let required := attached = true
    let allow := danger = true ∧ substitute = true
    let ok := ¬required ∨ sprinkler = true ∨ allow
    attached = true → sprinkler = false → (ok ↔ danger = true ∧ substitute = true) := by
  dsimp only
  grind

--@ 16941 16944 | 发账三十日未付的催告时点不能代替消防主管行动起十日书面申诉 | 假定计罚行动与账单同日，未付，合格业主，首次书面催告时钟，非实际断联
theorem malfunctionAppeal (day : Nat) (written : Bool) :
    let timely := written = true ∧ day≤10
    let first := day≤30
    written = true → (first ∧ ¬timely ↔ 11≤day ∧ day≤30) := by
  dsimp only
  grind

--@ 16940 16947 | 每日五十元罚款若全额收取，消防部门须全转财政，不能截留一部分 | 更新不履行，经裁量逐日定额，排其他费用
theorem fineRemittance (days forwarded kept : Nat) :
    forwarded+kept=50*days → (forwarded=days*50 ↔ kept=0) := by
  grind

--@ 15461 15463 15464 15465 | 持续监测模拟预测触发预告后，六十日内告知且认定可消除过载才阻断该宣告路径；正式公告另需至少三十日 | BOS初次，已发预告并给调整机会，宣告仍裁量，排非自愿假设
theorem voluntaryAdjustment (advised notice effective : Nat) (predicted adequate : Bool) :
    let mayDeclare := predicted = true ∧ ¬(advised≤60 ∧ adequate = true)
    let gates := mayDeclare ∧ notice+30≤effective
    predicted = true → notice+30≤effective → (¬gates ↔ advised≤60 ∧ adequate = true) := by
  dsimp only
  grind

--@ 15465 15466 | 防迫近过载可免扩张的先期协调，不免调整公告或另改金额的三十日 | 同时调整时段和费率，已认紧急，公告对各方齐，无同项遗漏
theorem urgentPeak (periodNotice feeNotice effective : Nat) (urgent consulted : Bool) :
    let change := (urgent = true ∨ consulted = true) ∧ periodNotice+30≤effective ∧ feeNotice+30≤effective
    urgent = true → (change ↔ max periodNotice feeNotice+30≤effective) := by
  dsimp only
  grind

--@ 15466 15467 15472 | 原无意在BOS降落因空中紧急改降免该次，随后一次普通高峰起飞未报又未付仍只按一次计 | 民航，另无豁免，原额150，须报且未报，另有最高限，非必罚
theorem emergencyLanding (cap : Nat) (unexpected emergency : Bool) :
    let liable := if unexpected = true ∧ emergency = true then 1 else 2
    let ceiling := min cap (3*150)
    unexpected = true → emergency = true → (liable=1 ∧ (ceiling=450 ↔ 450≤cap)) := by
  dsimp only
  grind

--@ 15467 15468 15469 | 合格社区两种客运例外只共用一个按历史班表和四次最低值的每日限，不各领一次 | 假定两类分别计且去重，若实际仅一类则另一零，未再酌减；排医疗及临时降落
theorem sharedFloor (historic automatic special : Nat) :
    let pool := max historic 4
    automatic≤pool → special≤pool → (pool<automatic+special ↔ historic<automatic+special ∧ 4<automatic+special) := by
  dsimp only
  grind

--@ 15468 15469 15474 | 示例PVC九次仅为假设获特殊豁免，实际少于四的时窗转取四；审批期六十日与许可期五年分开 | 2005年3月11日后完整申请，独一枢纽、必要性、全年等实质条件另给，不推届期自动批准
theorem provinceCondition (history delay years : Nat) (approved : Bool) :
    let quota := if approved then max 4 history else 0
    delay≤60 → years≤5 → ((quota=9 ↔ approved = true ∧ history=9) ∧ (history<4 → approved = true → quota=4)) := by
  dsimp only
  grind

--@ 15469 15474 | 十一地逐行至少四次，附表58变71，若先加总再取四会少十三 | 2003年8月含加班，例示16时至19时59分，PVC按注假设，指可用名额
theorem tableReconstruction (floor : Nat) :
    let q := fun n : Nat => max floor n
    let total := q 17+q 0+q 4+q 3+q 4+q 13+q 2+q 9+q 4+q 1+q 1
    floor=4 → total=71 ∧ total=max floor (17+0+4+3+4+13+2+9+4+1+1)+13 := by
  dsimp only
  grind

--@ 15469 15474 | ACK示例十七名额若两家全年运营商需求均足，轮换首位时每家可达八或九次，不能同时均取九 | 假设两种顺位均可，足额依次分配；非记录当地真实承运人或结果
theorem operatorsAlternate (leftFirst : Bool) :
    let x := if leftFirst then 9 else 8
    let y := if leftFirst then 8 else 9
    x+y=17 ∧ ((x=9 ∧ y=8) ∨ (y=9 ∧ x=8)) ∧ ¬(x=9 ∧ y=9) := by
  dsimp only
  grind

--@ 15469 | 任意偶数轮替配额两方得数不随先后变，奇数仅首位多一，次月反向两月合计同 | 两家各月需求均足的全年客运，同额，逐一交替构造
theorem pairedRounds (pairs : Nat) (extra first : Bool) :
    let total := 2*pairs + (if extra then 1 else 0)
    let a := pairs + (if extra ∧ first then 1 else 0)
    let b := pairs + (if extra ∧ ¬first then 1 else 0)
    a+b=total ∧ (a=b ↔ extra = false) ∧ (a>b ↔ extra = true ∧ first = true) := by
  dsimp only
  grind

--@ 15374 15394 15399 | Worcester明排21.61第三项而不排实际火险指挥，Logan另将整组用于水污染防治 | 只比列举机场下的规章引入，不排独立上位义务
theorem worcesterScope (worcester logan incident : Bool) :
    let incorporated := worcester = false
    let control := incident = true
    let water := logan = true
    worcester = true → logan = false → ((control ∧ ¬incorporated ∧ ¬water) ↔ incident = true) := by
  dsimp only
  grind

--@ 15384 15385 | 紧急例外列明设备和机型，未明及无动力降落许可；违反机场规则可触拒用权 | 只比较列举要件，不推最终处置，假定适用规则独立
theorem operatingTypes (emergency equipment typeOK motorless permit : Bool) :
    let failure := (emergency = false ∧ (equipment = false ∨ typeOK = false)) ∨ (motorless = true ∧ permit = false)
    emergency = true → (failure ↔ motorless = true ∧ permit = false) := by
  dsimp only
  grind

--@ 15392 15393 | 获准时段地点与专区车辆资格仍须并审，越时不能靠专区授权补正 | 普通停放，已给许可起点，无临时例外
theorem parkingHours (time expiry : Nat) (reserved authorized : Bool) :
    let ok := time≤expiry ∧ (reserved = true → authorized = true)
    reserved = true → (¬ok ↔ expiry<time ∨ authorized = false) := by
  dsimp only
  grind

--@ 15395 15398 | 恰六英尺的燃料溢出进入大漏报告路径，同时发现火险另有即报对象 | 按英寸，另有明确火情风险，独立通知，排统一转达
theorem twoReports (inches : Nat) (fire notifiedEmergency notifiedFire : Bool) :
    let large := inches≥6*12
    let duties := (large → notifiedEmergency = true) ∧ (fire = true → notifiedFire = true)
    fire = true → inches=72 → (¬duties ↔ notifiedEmergency = false ∨ notifiedFire = false) := by
  dsimp only
  grind

--@ 15396 15397 15399 | Logan污染防治引用下，燃料场六十日报计划不免每日清走所涉废液义务 | 同一租户经营者，发生待清废液，分别核执行，不推惩处
theorem loganEnforcement (filed days cleared : Nat) :
    let satisfied := filed≤60 ∧ cleared=days
    cleared≤days → (¬satisfied ↔ filed>60 ∨ cleared<days) := by
  dsimp only
  grind

--@ 15378 15500 | 储物有租约授权并不当然满足无人看护须另获允许的条件 | 机场非特许货区，租约仅同意存储，排兼授解释
theorem storageScope (lease storage unattended approval : Bool) :
    let place := lease = true ∨ storage = true
    let leave := unattended = true → approval = true
    lease = true → (place ∧ ¬leave ↔ unattended = true ∧ approval = false) := by
  dsimp only
  grind

--@ 15376 15479 15490 | 不向公众开放的限制区，值勤符合一般列举仍须有机关或主管方准入授权 | 适用30章定义优先，职责与授权分列，仅检共同必要条件
theorem publicArea (duty publicAccess authorized : Bool) :
    let restricted := publicAccess = false
    let general := duty = true
    let further := restricted → authorized = true
    general ∧ ¬further ↔ duty = true ∧ publicAccess = false ∧ authorized = false := by
  dsimp only
  grind

--@ 15497 15498 | 拒绝依请求交出合理相信存图的介质可触扣留，不直接决定程序未结的准入禁止 | 区内符合事实，相应违反已由机关认定，处罚满足和未结程序分列
theorem mediaAction (requested refused satisfied pending : Bool) :
    let confiscate := requested = true ∧ refused = true
    let bar := satisfied = false ∨ pending = true
    satisfied = true → (confiscate ∧ ¬bar ↔ requested = true ∧ refused = true ∧ pending = false) := by
  dsimp only
  grind

--@ 15499 15506 15508 | 应即时报告的主体故意不作为可触目的性规制，单纯迟报不自动满足两个故意条款 | 只作抽象要件，已知报告义务，独立目的与积极行为、合理危险外给
theorem omissionIntent (omitted purpose deliberate risk : Bool) :
    let affirmative := deliberate = true ∧ risk = true
    let evasion := omitted = true ∧ purpose = true
    deliberate = false → (omitted = true ∧ ¬affirmative ∧ ¬evasion ↔ omitted = true ∧ purpose = false) := by
  dsimp only
  grind

--@ 15480 15497 | 观察到规章违反的即时处置不同于机关认定后的继续禁入，联邦违反认定另限TSA或法院 | 联邦依据按30.02转引30.03限域，另有30章违规被观察，排推定移植
theorem finalGate (tsa court observed found pending : Bool) :
    let federal := tsa = true ∨ court = true
    let bar := found = true ∧ pending = true
    observed = true → (observed = true ∧ ¬federal ∧ ¬bar ↔ tsa = false ∧ court = false ∧ (found = false ∨ pending = false)) := by
  dsimp only
  grind

--@ 15481 15505 | 普通商用客机包件在两个阶段均有先行筛查义务，登机前完成不当然证明前一时点满足 | 同件行李，排例外，两个义务主体各自判断
theorem screeningDuties (first screened boarded : Nat) :
    first<boarded → (screened<boarded ∧ ¬screened<first ↔ first≤screened ∧ screened<boarded) := by
  grind

--@ 15260 15269 | 通常适用同一管辖路网，明示并入1997版联邦编号不连续，390至399漏394、397和398 | 限第七章明列，非其他依据实际效力
theorem federalScope (part : Nat) (underJurisdiction : Bool) :
    let listed := part=325 ∨ 390≤part ∧ part≤393 ∨ 395≤part ∧ part≤396 ∨ part=399
    underJurisdiction = true → 390≤part → part≤399 → (¬listed ↔ part=394 ∨ part=397 ∨ part=398) := by
  dsimp only
  grind

--@ 15261 15266 | 仅拆解时间分支须严格超八工时，申请人另须证明时长 | 已超重或长，排功能价值分支，适当设备，不推发证
theorem indivisible (minutes : Nat) (shown : Bool) :
    let passIt := 8*60<minutes ∧ shown = true
    minutes≥480 → (¬passIt ↔ minutes=480 ∨ shown = false) := by
  dsimp only
  grind

--@ 15266 15267 | 大型双挂冲突长度优先，两段各四十八尺仍不能放宽组合一百二十尺上限 | 已获专证普通大型组合，非运车，行驶地点有效，其余长度外给
theorem tandemOverride (first second other : Nat) :
    let lengths := first≤48 ∧ second≤48 ∧ first+second+other≤120
    first=48 → second=48 → (lengths ↔ other≤24) := by
  dsimp only
  grind

--@ 15265 15268 15272 | 州警要求反常规方向时可优先于标志且属处罚豁免，许可双向的标志本身不能推出警令豁免 | 仅考州警豁免，普通驾驶人，排工作、紧急等
theorem directedTravel (direction sign otherWay : Bool) :
    let prohibited := otherWay = true ∧ sign = false ∧ direction = false
    let excused := direction = true
    otherWay = true → (¬prohibited ∧ ¬excused ↔ sign = true ∧ direction = false) := by
  dsimp only
  grind

--@ 15261 15271 | 非隧道修车双尺净空与两小时条件并行，按故障例外还要通知和在场 | 依其他程序获准，另无移走命令，净空按英寸，时间按分钟
theorem outsideTunnel (clear delay : Nat) (attended notified : Bool) :
    let repair := 24≤clear ∧ delay≤120 ∧ attended = true
    let disabled := delay≤120 ∧ notified = true
    delay=120 → (repair ∧ ¬disabled ↔ clear≥24 ∧ attended = true ∧ notified = false) := by
  dsimp only
  grind

--@ 15274 15275 15277 | 可减载组合在指定道路，即便总重不逾八万，近轴仍可能独立触证 | 三轴以上，轴荷最大值，间距不足六尺用低限，仅8.04(1)(2)，排法定与特别例外
theorem axleTriggers (gross weight feet : Nat) (covered : Bool) :
    let permit := covered = true ∧ (gross>80000 ∨ weight>22400 ∨ feet<6 ∧ weight>18000)
    gross≤80000 → weight≤22400 → (permit ↔ covered = true ∧ feet<6 ∧ weight>18000) := by
  dsimp only
  grind

--@ 15277 15278 15286 | 四轴超八万至八万七属需证且不超一般许可上界，偏离图示尺寸还须应要求补资料 | 指定路径，不在除外类，只问重量和补正，不推安全或准行
theorem fourAxles (weight : Nat) (different request supplied : Bool) :
    let inRange := weight>80000 ∧ weight≤87000
    let complete := different = true ∧ request = true → supplied = true
    different = true → request = true → (inRange ∧ complete ↔ 80001≤weight ∧ weight≤87000 ∧ supplied = true) := by
  dsimp only
  grind

--@ 15279 15285 15289 | 列明许可路线不能越较低桥牌限重，另有暴雪独立限制 | 普通可减载持证运行，无例外或豁免，磅
theorem bridgeLimit (posted gross : Nat) (listed storm : Bool) :
    let passRoute := listed = true ∧ posted≥gross ∧ storm = false
    listed = true → (¬passRoute ↔ gross>posted ∨ storm = true) := by
  dsimp only
  grind

--@ 15280 15282 | 受拒者书面申诉五工作日与总工程师个案豁免权互不替代 | 无实际豁免，受影响，豁免裁量未行使，非判断迟件能否另获宽免
theorem deniedPermit (days : Nat) (writing judgment : Bool) :
    let appeal := writing = true ∧ days≤5
    let discretion := judgment = true
    discretion ∧ ¬appeal ↔ judgment = true ∧ (writing = false ∨ days≥6) := by
  dsimp only
  grind

--@ 15281 15289 | 通常年度证尚未到期也不能越过登记机关通知后的九十日最低禁发期 | 十二月内再次列举定罪且已吊贴，通知后按完整日，不推届满即发
theorem revocation (day remaining ban : Nat) (notified : Bool) :
    let bar := notified = true ∧ day<ban
    90≤ban → day<90 → day<remaining → notified = true → (day<remaining ∧ bar) := by
  dsimp only
  grind

--@ 15288 15290 | 额定值不低时，车六万与挂二万五的上限已蕴含组合八万五，若组合额定更低才会额外拒绝 | 可减载、挂重超五千，已持许可，磅，仅这三上限，排特别条件
theorem combinationCaps (truck trailer rating : Nat) :
    let parts := truck≤60000 ∧ trailer≤25000
    let combined := truck+trailer≤min rating 85000
    5000<trailer → parts → (¬combined ↔ rating<truck+trailer ∧ rating<85000) := by
  dsimp only
  grind

--@ 15293 15294 15297 | 双向任一留宽不足十二英尺触禁停及可拖车条件，依警令行事例外 | 管辖州道上，排其他路径，有权警员，属裁量
theorem obstruction (left right : Nat) (directed : Bool) :
    let narrow := left<12 ∨ right<12
    let tow := directed = false ∧ narrow
    ¬tow ↔ directed = true ∨ min left right≥12 := by
  dsimp only
  grind

--@ 15295 15297 | 单向牌与环岛逆时针方向不同义务，明确警令可使两段一般规定不适用 | 两个相邻路段均有牌，确实依指示，鲁莽后果另行
theorem oneWayOverride (correct counter police : Bool) :
    let bad := (correct = false ∨ counter = false) ∧ police = false
    correct = false → (¬bad ↔ police = true) := by
  dsimp only
  grind

--@ 15296 15299 | 行人按三百尺内标线过街，车辆即使前方无人也须核过街后方容纳空间 | 标线确在三百内，行人无另行限制，排例外，空间判断外给
theorem crosswalkRoom (feet : Nat) (crossed room : Bool) :
    let foot := feet≤300 → crossed = true
    feet<300 → (foot ∧ room = false ↔ crossed = true ∧ room = false) := by
  dsimp only
  grind

--@ 15262 15263 | 共乘计划年度续期仅凭有效租约与驾照仍受电子使用清晰车牌条件约束 | 适格车辆已获授权且有效登记，同意条款，续期完成，其余条件齐
theorem ezDrive (lease registration driving visible timely : Bool) :
    let papers := (lease = true ∨ registration = true) ∧ driving = true ∧ timely = true
    let both := papers ∧ visible = true
    registration = false → (papers ∧ ¬both ↔ lease = true ∧ driving = true ∧ timely = true ∧ visible = false) := by
  dsimp only
  grind

--@ 15387 15466 15471 | 非高峰降落费含按次与按重两部分，每次150附加费使两部分收入合计刚超目标时缺口决定调减额 | 只有非高峰降落和高峰起飞，收入限额外给，已认定有必要，排豁免与费率调整
theorem combinedRevenue (n operations byWeight cap cut : Nat) :
    let before := 150*n+operations+byWeight
    cut≤operations+byWeight → ((150*n+(operations+byWeight-cut)≤cap) ↔ before-cap≤cut) := by
  dsimp only
  grind

--@ 15469 | 全年服务先配，四次最低不保证季节商有一席；五日门槛失守即改变优先池 | 十二月每月最弱周达到规定往返的天数；一全年候选和另一季节候选，仅问全年阶段余量
theorem seasonalRemainder (history fullDemand weekMinimum : Nat) :
    let seats := max history 4
    let preferred := if weekMinimum≥5 then fullDemand else 0
    let residual := seats-preferred
    residual=0 ↔ weekMinimum≥5 ∧ history≤fullDemand ∧ 4≤fullDemand := by
  dsimp only
  grind

--@ 15484 15485 15486 15494 | 两人均按位置规则展示时，陪同者非履职或偏离后仅报一方均可另有缺漏 | 临时证处于两规定重合范围，指定陪同人有独立通行权，排其他监视与陪同瑕疵
theorem credentialScope (visitor escort duty deviation police operations : Bool) :
    let displayed := visitor = true ∧ escort = true
    let valid := displayed ∧ duty = true ∧ (deviation = true → police = true ∧ operations = true)
    police = true → (displayed ∧ ¬valid ↔ displayed ∧ (duty = false ∨ (deviation = true ∧ operations = false))) := by
  dsimp only
  grind

--@ 17538 30282 | 三月内登记或在后买前登记，假想合取会且仅会多报单项命中的相对无效 | 合格商誉、书面双方具誓签署、州注册，后手有价且无通知独立外给；受理登记时刻、月界外给
theorem assignmentDisjunction (recorded cutoff purchase : Nat) (qualified value notice : Bool) :
    let timely := recorded≤cutoff
    let prior := recorded<purchase
    let applies := qualified = true ∧ value = true ∧ notice = false
    let statutory := applies ∧ ¬(timely ∨ prior)
    let erroneous := applies ∧ ¬(timely ∧ prior)
    (erroneous ∧ ¬statutory) ↔ applies ∧ ((timely ∧ purchase≤recorded) ∨ (cutoff<recorded ∧ prior)) := by
  dsimp only
  grind

--@ 17538 30282 | 同一一月十五转让，三月十五登记晚于二月十五后买；五月十五登记早于六月十五后买，各只命中一个分支 | 各月同日序号，门槛四月十五，纯时序，非考证实际交易，单项满足足以排本时间性瑕疵
theorem twoDates (month : Nat) :
    let a := fun r p : Nat => r≤month+3 ∧ ¬r<p
    let b := fun r p : Nat => r<p ∧ ¬r≤month+3
    month=1 → a 3 2 ∧ b 5 6 ∧ (2<3 ∧ 4<5) := by
  dsimp only
  grind

--@ 17538 30282 | 若先登记必使后买方有法律通知，漏判仅剩三月内但未先于后买的时序 | 附加假设非州法结论，固定有价有效转让，模型截止已确定
theorem constructiveNotice (recorded cutoff purchase : Nat) (notice : Bool) :
    let a := recorded≤cutoff
    let b := recorded<purchase
    let misses := notice = false ∧ (a ∨ b) ∧ ¬(a ∧ b)
    (b → notice = true) → (misses ↔ notice = false ∧ a ∧ purchase≤recorded) := by
  dsimp only
  grind

--@ 17538 30282 | 给定后买时刻，三月内与后买前两个截止条件合并等于取较晚边界，较早分支可删 | 按离散有序时间，后买在转让后，严格先于用前一刻，非将三月换九十日
theorem branchRedundancy (r p last : Nat) :
    0<p → ((r≤last ∨ r<p) ↔ r≤max last (p-1)) ∧ ((last<p → (r≤last ∨ r<p ↔ r<p)) ∧ (p≤last → (r≤last ∨ r<p ↔ r≤last))) := by
  grind

--@ 17538 17539 30282 | 同一权利人更名登记与转让的宣誓签署人数门槛不同，单签不能替代双方签 | 不同让与方受让方，注册人即让与方，各表其他内容齐且改变姓名
theorem newName (registrant assignee goodwill : Bool) :
    let amended := registrant = true
    let assignment := registrant = true ∧ assignee = true ∧ goodwill = true
    amended ∧ ¬assignment ↔ registrant = true ∧ (goodwill = false ∨ assignee = false) := by
  dsimp only
  grind

--@ 17523 17535 | 服务广告伴州内实际提供可满足使用分支，却不能免活人肖像须书面同意的拒绝风险 | 真实通常交易，非仅保留，限拒绝事由文字，不审宪法及实际决定
theorem markUse (advert localService portrait consent : Bool) :
    let useIt := advert = true ∧ localService = true
    let mayRefuse := portrait = true ∧ consent = false
    portrait = true → ((useIt ∧ mayRefuse) ↔ localService = true ∧ consent = false ∧ advert = true) := by
  dsimp only
  grind

--@ 17539 17540 | 名称变更与自愿注销均需注册人具誓；不续展可触另一注销依据 | 限注册人手续，两请求各自具备其他字段，审判注销另论
theorem voluntaryChoice (signed nonrenew requested : Bool) :
    let voluntary := signed = true ∧ requested = true
    let ground := voluntary ∨ nonrenew = true
    signed = false → (ground ∧ ¬voluntary ↔ nonrenew = true) := by
  dsimp only
  grind

--@ 16987 16988 16989 | 旧制营利股份组织法人地位从章程生效起，经营力本已具备也须列明第六项才走合伙路径 | 旧156B文字，排银行等专类，未事后修订，生效日外给
theorem oldEnterprise (effective today : Nat) (bank profit item : Bool) :
    let company := bank = false ∧ profit = true ∧ effective≤today
    let mayJoin := company ∧ item = true
    profit = true → today≥effective → (company ∧ ¬mayJoin ↔ bank = false ∧ item = false) := by
  dsimp only
  grind

--@ 16990 16991 17043 | 旧制名称预留开始不启动异议期限，内外公司各从设立或更名文书提交起算三十日 | 同名争议，书面，比较同日对两公司提出，排其他程序
theorem protestStarts (reservation domestic foreignDay filed : Nat) :
    let localOK := filed≤domestic+30
    let otherOK := filed≤foreignDay+30
    reservation<domestic → domestic<foreignDay → (otherOK ∧ ¬localOK ↔ domestic+30<filed ∧ filed≤foreignDay+30) := by
  dsimp only
  grind

--@ 16990 | 旧名预留及展期各三十日共三十元，第三次不能无营业日间隔 | 第一、二次获准，签字申请，非当前收费建议
theorem reserveNames (paid gap : Nat) :
    let both := paid≥15+15
    let third := gap≥1
    paid=30 → (both ∧ ¬third ↔ gap=0) := by
  dsimp only
  grind

--@ 16992 16993 | 非本州书记须有生效代理，代理迁址后五日内申报独立于原委任 | 旧制，任命书已合格，按提交生效，日序
theorem agentDates (filed today move updated : Nat) (resident : Bool) :
    let clerkOK := resident = true ∨ filed≤today
    let change := updated≤move+5
    resident = false → (clerkOK ∧ ¬change ↔ filed≤today ∧ updated≥move+6) := by
  dsimp only
  grind

--@ 16994 16996 | 重述夹带无损害的更名不能仅靠董事会，表决门槛按各类过半 | 旧制，两类均有票权，无其他变更，其他手续齐
theorem restatementOrChange (yesA allA yesB allB : Nat) (directors : Bool) :
    let classVote := 2*yesA>allA ∧ 2*yesB>allB
    let plain := classVote ∨ directors = true
    plain ∧ ¬classVote ↔ directors = true ∧ (2*yesA≤allA ∨ 2*yesB≤allB) := by
  dsimp only
  grind

--@ 16995 16996 | 法院命令改组的授权签署与一般重述的两类签署不可互替 | 旧制，各自无其他授权，签字均具誓，非同一程序
theorem signatureGroups (president vice clerk assistant court : Bool) :
    let restate := (president = true ∨ vice = true) ∧ (clerk = true ∨ assistant = true)
    let reorg := court = true
    president = true → (reorg ∧ ¬restate ↔ court = true ∧ clerk = false ∧ assistant = false) := by
  dsimp only
  grind

--@ 16997 16998 | 跨州合并本州存续仍循本州登记，延期超过三十日仅有外州允许不足 | 旧制，他州准许，延期由备案起，只问本州路径
theorem mergerDate (delay : Nat) (localSurvivor permitted : Bool) :
    let passIt := permitted = true ∧ (localSurvivor = true → delay≤30)
    permitted = true → (¬passIt ↔ localSurvivor = true ∧ 31≤delay) := by
  dsimp only
  grind

--@ 16999 17000 | 母子捷径逐类九成，信托并入还有反向全类九成分支，不能各类混用不同方向 | 旧制，两类按整百分比，两边各类均存在，限门槛
theorem ownershipVectors (aOne aTwo bOne bTwo : Nat) :
    let forward := aOne≥90 ∧ aTwo≥90
    let reverse := bOne≥90 ∧ bTwo≥90
    let mixed := (aOne≥90 ∨ bOne≥90) ∧ (aTwo≥90 ∨ bTwo≥90)
    aOne≥90 → bTwo≥90 → (mixed ∧ ¬(forward ∨ reverse) ↔ aTwo<90 ∧ bOne<90) := by
  dsimp only
  grind

--@ 17001 17003 | 旧自愿解散和全面复活都要十年报告，未满半年曾发股仍触期中补报 | 已存满十年，非限期恢复，历史报告分别按各自前十年完整，发行事实在未完年度
theorem dissolutionFile (months reports : Nat) (issued finalReport : Bool) :
    let complete := reports=10
    let dissolve := complete ∧ (months≥6 ∨ issued = true → finalReport = true)
    months<6 → (complete ∧ ¬dissolve ↔ reports=10 ∧ issued = true ∧ finalReport = false) := by
  dsimp only
  grind

--@ 17004 16993 | 年报改主址可满足地址路径，逾第三月十五日却仍有迟报后果 | 旧制，指定年报含新街址，签字官已在表内，排简表
theorem timelyAddress (day : Nat) (newAddress officer : Bool) :
    let annual := officer = true ∧ newAddress = true
    let timely := day≤15
    newAddress = true → (annual ∧ ¬timely ↔ officer = true ∧ day≥16) := by
  dsimp only
  grind

--@ 17037 17038 17039 | 外州公司营业初证十日内、更名修证六十日内，从同一日计二者分离 | 旧181文本，外州设立，状态证书已齐，更名恰同日，比较时限
theorem foreignStatus (delay : Nat) (outside : Bool) :
    let initial := outside = true ∧ delay≤10
    let change := outside = true ∧ delay≤60
    change ∧ ¬initial ↔ outside = true ∧ delay≥11 ∧ delay≤60 := by
  dsimp only
  grind

--@ 17044 17046 | 退出交件费用75美元与取得证明10美元不同，清税及状态证齐备也不能只交领证费 | 旧文本，已停本州经营，普通纸件，排其他费用
theorem withdrawalForm (money : Nat) (tax current : Bool) :
    let acceptable := tax = true ∧ current = true ∧ money≥75
    tax = true → current = true → (money≥10 ∧ ¬acceptable ↔ 10≤money ∧ money≤74) := by
  dsimp only
  grind

--@ 17050 17055 17056 | 错交办事处不开始收件，批准与指定较晚生效日又可晚于正确送达 | 有效纸件，法准且确指较晚生效，地址合规送达日外给
theorem wrongOffice (other right approved specified today : Nat) :
    other<right → right≤approved → approved<specified → (right≤today ∧ today<specified ↔ (right≤today ∧ today<approved) ∨ (approved≤today ∧ today<specified)) := by
  grind

--@ 17051 17052 17055 | 工作日下午四至五点之间可查档但现场交件关门，在线授权可用而电邮不能递件 | 非假日无停机，排边界，分钟数，网页授权传输
theorem onlineOnly (clock : Nat) (email authorized : Bool) :
    let counter := 525≤clock ∧ clock<960
    let search := 525≤clock ∧ clock<1020
    let net := email = false ∧ authorized = true
    clock>960 → (¬counter ∧ search ∧ net ↔ clock<1020 ∧ authorized = true ∧ email = false) := by
  dsimp only
  grind

--@ 17048 17053 17054 | 非官方版式十号字不足需拒，副本及回邮信封只关涉寄回；个案例外受法约束 | 标准纸及版式合格，仅字号有争，额外原件已交，审理是否经有效批准例外
theorem unofficialForm (font : Nat) (exception lawful envelope : Bool) :
    let fileOK := 10≤font ∨ (exception = true ∧ lawful = true)
    let returned := fileOK ∧ envelope = true
    font<10 → (fileOK ∧ ¬returned ↔ exception = true ∧ lawful = true ∧ envelope = false) := by
  dsimp only
  grind

--@ 17057 17058 | 同姓普通合伙人例外可解名称限制，不能省全体普通合伙人签字与代理人书面同意 | 名称含有限合伙人姓，完整法定文字，无旧名例外，签字人去重均为普通合伙人
theorem lpName (signed partners : Nat) (same consent : Bool) :
    let nameOK := same = true
    let filed := signed=partners ∧ consent = true
    nameOK ∧ ¬filed ↔ same = true ∧ (signed≠partners ∨ consent = false) := by
  dsimp only
  grind

--@ 17060 17056 | 合并文件须载具体延期日，不能由拟延期直接推出批准即失效 | 仅问法准延期生效条件，文件已获准，排未完备拒受
theorem laterMerger (approval later today : Nat) (lawful setDate : Bool) :
    let effective := if lawful = true ∧ setDate = true ∧ approval<later then later else approval
    approval≤today → (today<effective ↔ lawful = true ∧ setDate = true ∧ today<later) := by
  dsimp only
  grind

--@ 17061 17068 | 已无有限合伙人是独立注销触发，外国申请仍需税费已付或安排声明及应报已交 | 外州注册，签署已满足，无解散清理，安排仅指声明，实际应交费用另检
theorem noLimitedPartner (limited : Nat) (taxStatement reports fees : Bool) :
    let cancel := limited=0
    let ready := taxStatement = true ∧ reports = true ∧ fees = true
    cancel ∧ ¬ready ↔ limited=0 ∧ (taxStatement = false ∨ reports = false ∨ fees = false) := by
  dsimp only
  grind

--@ 17064 17067 | 初次外州登记十日和两类证明文件九十日可能同时束缚，复权证明九十日另起 | 证明签发日为零，独立比较相同文件年龄，翻译与其他要件齐，非同案复用
theorem registrationAgain (commence delay : Nat) :
    let fresh := commence+delay≤90
    let first := fresh ∧ delay≤10
    fresh ∧ ¬first ↔ 11≤delay ∧ commence+delay≤90 := by
  dsimp only
  grind

--@ 17066 17067 | 两年连续漏报或通知后六十日未委任可启动，正式 notice 后九十日内全补可免该路径撤销，复权从批准起 | 两次通知不同，排其他公共利益，资格认定外给，无已证不存在事由
theorem cureBeforeReinstate (years agentDelay cure : Nat) (approved : Bool) :
    let grounds := years≥2 ∨ agentDelay>60
    let revoked := grounds ∧ cure>90
    revoked ∧ approved = false ↔ (years≥2 ∨ 61≤agentDelay) ∧ 91≤cure ∧ approved = false := by
  dsimp only
  grind

--@ 17070 17071 | 十二元存在与二十五元良好存续的差别除价格外还有历年报告及其缴款 | 依法存续，无注销或行政解散，比较单独申领，美元足额
theorem certificateCosts (budget : Nat) (reports fees : Bool) :
    let existence := 12≤budget
    let good := 25≤budget ∧ reports = true ∧ fees = true
    existence ∧ ¬good ↔ 12≤budget ∧ (budget≤24 ∨ reports = false ∨ fees = false) := by
  dsimp only
  grind

--@ 17040 17041 17045 | 六月期满后获合格六十日内延长仍漏报，届满次日合法通知加三十日宽限，超宽限第十六日上限达350 | 旧文，年末12月31日，次年六月末作日0，漏报持续，书准有充分事由，不推实罚
theorem annualForeign (extension elapsed : Nat) (written cause granted : Bool) :
    let allowed := if written = true ∧ cause = true ∧ granted = true ∧ extension≤60 then extension else 0
    let late := elapsed-(allowed+1+30)
    let ceiling := 10*min 15 late + 200*(late-15)
    (ceiling>150 ↔ allowed+47≤elapsed) ∧ (elapsed=allowed+47 → ceiling=350) := by
  dsimp only
  grind

--@ 17065 17069 17071 | 年报及时且付足本身费用仍可少另份修证费，登记代理变更另须专门手续 | 外国有限合伙，修证另更正一个初始不实字段且已签，代理手续费用另结，排抵免
theorem annualVsAmend (paid annualDate due : Nat) (agent specialFiling : Bool) :
    let report := annualDate≤due ∧ paid≥500
    let both := report ∧ (agent = true → specialFiling = true) ∧ paid≥500+100
    report ∧ ¬both ↔ annualDate≤due ∧ 500≤paid ∧ (paid<600 ∨ (agent = true ∧ specialFiling = false)) := by
  dsimp only
  grind

--@ 14108 14110 14117 | 赠送亦属销售，旧库存两项先于元旦且同比可比才能排除测试禁售 | 批零商2008年元旦后既有本州库存，非跨州例外，未测达标，仅问本禁令，凭证有效，日序1月1日作界
theorem samplesCount (stamp bought jan : Nat) (gift money comparable : Bool) :
    let sale := money = true ∨ gift = true
    let exempt := stamp<jan ∧ bought<jan ∧ comparable = true
    money = false → (sale ∧ ¬exempt ↔ gift = true ∧ (jan≤max stamp bought ∨ comparable = false)) := by
  dsimp only
  grind

--@ 14111 14113 | 三周年续证不自动沿用旧测试，测试龄跨三百六十五天后该次测试不合时，清单费用按项累加 | 未调费，统一到期日后的普通全周期续期，预算不表示已收款，计龄取续证开始日前自然日，各项同龄且已合格，预算为美元
theorem rollingCertificate (age brands budget : Nat) :
    let compliant := age≤365 ∧ 3000*brands≤budget
    compliant ∧ (age+1>365 ∨ budget<3000*(brands+1)) ↔ (age=365 ∧ 3000*brands≤budget) ∨ (age≤365 ∧ 3000*brands≤budget ∧ budget-3000*brands<3000) := by
  dsimp only
  grind

--@ 14112 | 十日届满无决定有拟制批准，但两品牌采用不同标记仍违单标规则 | 同厂商两项均预先申报，排纽约已认可情形，经过完整十日后，无后变更
theorem markSilence (elapsed first second : Nat) (decision : Bool) :
    let deemed := elapsed>10 ∧ decision = false
    let gate := deemed ∧ first=second
    elapsed>10 → (¬gate ↔ decision = true ∨ first≠second) := by
  dsimp only
  grind

--@ 14114 14115 14116 | 凭证齐时纯库存也可要求进入，违法库存但未售未要约并不因此取得本款扣押触发 | 零售商、主管机关合格执法员、固定已发现违反2B，转2E处罚暴露，不断实扣实罚
theorem inventoryAction (credentials inventory offered sold violation : Bool) :
    let access := credentials = true ∧ (inventory = true ∨ offered = true ∨ sold = true)
    let penalty := violation = true
    let seizure := penalty ∧ (sold = true ∨ offered = true)
    access ∧ penalty ∧ ¬seizure ↔ credentials = true ∧ inventory = true ∧ offered = false ∧ sold = false ∧ violation = true := by
  dsimp only
  grind

--@ 14120 14121 14123 | 州警选择加入才承接统一发证义务，在职两名分别一证且正面军阶不得被同一外观取代 | 固定其余设计与安全要素，指同一机构不同职级两名，合格州警，其他法源义务不论
theorem statePoliceCard (countA countB : Nat) (joined uniform rankA rankB : Bool) :
    let rule := joined = true → countA=1 ∧ countB=1 ∧ uniform = true ∧ rankA = true ∧ rankB = true
    countA+countB=2 → uniform = true → (¬rule ↔ joined = true ∧ (countA≠countB ∨ rankA = false ∨ rankB = false)) := by
  dsimp only
  grind

--@ 14122 | 失窃后补发与事后找回两个事件共同决定原证销毁，找回后的撤销登记不待补发 | 已向上级报告且录入NCIC，排其他独立吊销事由，检查找回后的两义务
theorem recoveredCard (recovered replaced cancel destroy : Bool) :
    let ok := recovered = true → cancel = true ∧ (replaced = true → destroy = true)
    cancel = true → (¬ok ↔ recovered = true ∧ replaced = true ∧ destroy = false) := by
  dsimp only
  grind

--@ 14125 14126 14129 14131 | 受训双要求的季节上限及2009旧任初训豁免交叉，只有旧任非季节可只负年训 | 在委员会批准项目，确属港务主管，临时季节聘用周数，未获个别豁免，旧任指曾有法定常任职
theorem seasonalTraining (weeks : Nat) (temporary old : Bool) :
    let seasonal := temporary = true ∧ weeks≤24
    let annual := ¬seasonal
    let initial := ¬seasonal ∧ old = false
    (annual ∧ ¬initial ↔ old = true ∧ (temporary = false ∨ 24<weeks)) ∧ (initial → annual) := by
  dsimp only
  grind

--@ 14128 14130 | 任命后报送与决定后书面通知各三十天，与训练后两年资历互不替代 | 任职即预期行权，30天解为报姓名时限，初训后整月资历，已有等同培训和证明，不推批准
theorem councilTimes (name decision notice experience : Nat) :
    let times := name≤30 ∧ notice≤decision+30
    decision≤notice → (times ∧ experience<24 ↔ max name (notice-decision)≤30 ∧ experience<24) := by
  dsimp only
  grind

--@ 14129 14130 | 申请时至少两年既往经验不能替代批准，递交申请后至批准前仍受行权限制 | 无一般豁免，无另行完成新训，已有完整等同资料，符合程序并最终获准，比较日期非同日时刻
theorem exemptionOnly (months petition grant nowDay : Nat) :
    let pending := months≥24 ∧ petition≤nowDay
    let useWaiver := pending ∧ grant≤nowDay
    petition≤grant → (pending ∧ ¬useWaiver ↔ months≥24 ∧ petition≤nowDay ∧ nowDay<grant) := by
  dsimp only
  grind

--@ 14132 | 一年至两年、两年至五年、至少五年三段均含端时，双触发只在两个周年点 | 按中断实长整月，非等效服务，未漏课独立触发，无其他时钟，不确定含端解释
theorem interruptionOverlap (months : Nat) :
    let short := 12≤months ∧ months≤24
    let medium := 24≤months ∧ months≤60
    let long := 60≤months
    ((short ∧ medium) ∨ (medium ∧ long) ∨ (short ∧ long)) ↔ months=24 ∨ months=60 := by
  dsimp only
  grind

--@ 14132 | 恰两年时短档已满足，叠加中档仅在漏训补考超九十日或雇主额外训练未毕时改变 | 双含端与仅短档的条件比较，急救及预备更新已满足，按中断后整日，不判断返岗日期
theorem twoYearCumulative (annual missed : Nat) (extra : Bool) :
    let short := annual≤90
    let medium := missed≤90 ∧ extra = true
    (short ∧ ¬(short ∧ medium)) ↔ annual≤90 ∧ (missed≥91 ∨ extra = false) := by
  dsimp only
  grind

--@ 14132 14133 | 合法并行政策另设较短补训期限时，严格标准新增拦截区间取决于两个日期差 | 只取一年半中断当年培训，运营者政策经委员会事先书准且不抵触，非同一条内歧义规则
theorem stricterPolicy (employer program actual : Nat) :
    let deadline := min 90 (min employer program)
    actual≤90 ∧ ¬actual≤deadline ↔ (employer<actual ∨ program<actual) ∧ actual≤90 := by
  dsimp only
  grind

--@ 14175 14176 14177 | 列入联邦清单与州核准及一年认证是不同关口，清单成立不弥补证书逾年或缺号 | 拟按联邦列名路径增列，无其他增列路径，周年到期按已过整年，已发证，其余认证字段齐
theorem deviceApproval (years : Nat) (listed approved serial : Bool) :
    let recognized := listed = true ∧ approved = true
    let valid := recognized ∧ years<1 ∧ serial = true
    listed = true → (¬valid ↔ approved = false ∨ years≥1 ∨ serial = false) := by
  dsimp only
  grind

--@ 14177 14178 14179 14180 | 讲师须有操作员认证，设备一年、操作员三年同日发证，后两年两者时间效力可分离 | 未续，排除暂停撤销时算资格，未将违规直接等同处分；指定及培训另已完备，周年即到期
theorem trainerDivergence (months : Nat) (discipline : Bool) :
    let equipment := months<12
    let teacher := months<36 ∧ discipline = false
    teacher ∧ ¬equipment ↔ 12≤months ∧ months≤35 ∧ discipline = false := by
  dsimp only
  grind

--@ 14179 14189 14190 14191 | 同一双证州警科学人员仅违反呼气规范时可处分该证，不推另证当然失效，三年内血液分析证明职责可持续 | 分别适用书面规程与呼气要求，已完成培训，同期签发，无其他撤销事由，处分指已行使
theorem analystDiscipline (age : Nat) (breathBreach bloodBreach btoSanction btaSanction : Bool) :
    let issue := age<36 ∧ btaSanction = false
    let constrained := (btoSanction = true → breathBreach = true) ∧ (btaSanction = true → bloodBreach = true)
    constrained → bloodBreach = false → (btoSanction = true ∧ issue ↔ btoSanction = true ∧ breathBreach = true ∧ age<36) := by
  dsimp only
  grind

--@ 14182 14183 | 连续五次控制测试逐项合格不等于均值合格，保持总和时可恰有两项越界 | 用截至三位的千分单位，标准已准，三次80，另两次关于80对称，排不定时另测
theorem fiveControls (low high : Nat) :
    let each := 74≤low ∧ low≤86 ∧ 74≤high ∧ high≤86 ∧ 74≤(80:Nat) ∧ (80:Nat)≤86
    low+high=160 → low≤high → ((low+high+80+80+80=5*80) ∧ (¬each ↔ low<74 ∧ 86<high)) := by
  dsimp only
  grind

--@ 14184 | 重新起算与累加十五分钟会在总长够但重启后尚短时分离 | 已提议并同意，假定合法重启事由，尚未重新检测，逐分钟比较，不推可采性
theorem restartedObservation (before after : Nat) :
    let flawed := 15≤before+after
    let enough := 15≤after
    flawed ∧ ¬enough ↔ after<15 ∧ before≥15-after := by
  dsimp only
  grind

--@ 14187 14188 | 已告知后拒绝，血检禁止明列法院令或搜查令除外，呼检明文未列，拒绝通知不随之消失 | 单比本两条的拒检门槛，非独立采样授权或宪法结论，排先同意后拒
theorem refusalDifference (refused order warrant notice : Bool) :
    let breathBar := refused = true
    let bloodBar := refused = true ∧ order = false ∧ warrant = false
    let missing := refused = true ∧ notice = false
    breathBar ∧ ¬bloodBar ∧ missing ↔ refused = true ∧ (order = true ∨ warrant = true) ∧ notice = false := by
  dsimp only
  grind

--@ 14376 14385 | 判决后政府持有证据及接触日志保存同步，假释或缓刑尾期长于在押则仅算在押会早停 | 同罪，连续监督，排法院命毁、没收、审前及其他除外，期末作半开，不问是否庭审出示
theorem retainedLogs (custody parole probation day : Nat) :
    let evidence := day<custody ∨ day<parole ∨ day<probation
    let logs := day<max custody (max parole probation)
    (evidence ↔ logs) ∧ (logs ∧ custody≤day ↔ custody≤day ∧ day<max parole probation) := by
  dsimp only
  grind

--@ 14383 14384 | 属指定人员且已有进出登记不能替代移出证物时同步记录和移交追踪 | 已移出，移交清单含物件人员新地点日期，限行政记录，排其他环节
theorem separateLogs (designated entry transfer manual electronic : Bool) :
    let ok := designated = true ∧ entry = true ∧ transfer = true ∧ (manual = true ∨ electronic = true)
    designated = true → entry = true → (¬ok ↔ transfer = false ∨ (manual = false ∧ electronic = false)) := by
  dsimp only
  grind

--@ 14134 14135 | 自愿书面退训与纪律开除最低两年禁期的差别，重新赞助、免责、年龄共同形成可观察差异 | 有赞助而无雇佣时检验签字，前者个人原因无胁迫，后者只检法定最低期，不推出期满必能复入
theorem voluntaryEnrollment (age elapsed : Nat) (employed sponsored signed : Bool) :
    let base := 18≤age ∧ (employed = true ∨ sponsored = true) ∧ (sponsored = true → signed = true)
    let barred := elapsed<24
    employed = false → (base ∧ ¬(base ∧ ¬barred) ↔ sponsored = true ∧ signed = true ∧ age≥18 ∧ elapsed<24) := by
  dsimp only
  grind

--@ 14173 14185 14186 | 同一低值71，第二值91与99重启判断相反，错用两位后再比会漏掉92至99 | 先已截至三位千分单位，控制居中合格，首样足够，次样须足够分析，.020含端，非定罪结论
theorem restartBeforeTruncation (second : Nat) (sufficient : Bool) :
    let again := 71+20<second
    let wrong := (71:Nat)/10+2<second/10
    let reported := min 71 second / 10
    71≤second → ((sufficient = true ∧ again ∧ ¬wrong ↔ sufficient = true ∧ 92≤second ∧ second≤99) ∧ (sufficient = true ∧ ¬again → reported=7)) := by
  dsimp only
  grind

--@ 14111 14113 | 2025年7月起新款提前获批时随厂既有款到期，独按三年会在两届满日间误认仍有效 | 已统一厂内到期日，一款按期满后不续，假定新款生效日为月零，提前申报获批，周年届满，非按月计费
theorem alignedRenewal (left elapsed : Nat) :
    let standalone := elapsed<36
    let aligned := elapsed<left
    0<left → left<36 → ((standalone ∧ ¬aligned ↔ left≤elapsed ∧ elapsed<36) ∧ (¬standalone → ¬aligned)) := by
  dsimp only
  grind

--@ 14783 14785 | 有偿教学机构获证和负责人连续持证两年不能代替学生十五岁九月与路训许可 | 专业驾校，教育机关要求另满足，按整月计，只看指明条件和路训障碍
theorem hiringSchool (principal age : Nat) (school permit : Bool) :
    let program := school = true ∧ principal≥24
    let enroll := program ∧ age≥189
    let road := enroll ∧ permit = true
    enroll ∧ ¬road ↔ school = true ∧ principal≥24 ∧ 189≤age ∧ permit = false := by
  dsimp only
  grind

--@ 14786 14787 | 同时停教与十日异议期可能并行，也可能驾驶权限先恢复 | 受不利Registrar决定，期限同日起，暂停以持续整日数表示，排独立停教及另有中止，仅行政异议
theorem suspendedInstructor (length day : Nat) :
    let concurrent := day<length
    let appeal := day≤10
    (appeal ∧ ¬concurrent ↔ length≤day ∧ day≤10) ∧ (concurrent ∧ ¬appeal ↔ 11≤day ∧ day<length) := by
  dsimp only
  grind

--@ 14789 14792 14798 | 许可申请人或持有人有相关操控受限事实且不能矫正才过本项证据关，年龄或诊断代替实效会多纳 | D类在州机动车，观察限方向盘及踏板动作实际危及安全，无其他症状，非资格终判
theorem relevantEvidence (applicant licensed ageOrDiagnosis observed corrected : Bool) :
    let covered := applicant = true ∨ licensed = true
    let actual := covered ∧ observed = true ∧ corrected = false
    let loose := covered ∧ (observed = true ∨ ageOrDiagnosis = true) ∧ corrected = false
    (loose ∧ ¬actual ↔ covered ∧ ageOrDiagnosis = true ∧ observed = false ∧ corrected = false) ∧ (actual → loose) := by
  dsimp only
  grind

--@ 14793 14794 | 六个月内视力证明与至少六个月无发作反向时钟，若同日开始则标准窗口只有周年点 | 固定拒现场视力测试需证，原签齐全，发作影响安全已报告，非双焦，医评其余齐，排豁免延长及修改，按月周年比较
theorem visionAndEpisode (screen event now : Nat) :
    let vision := now≤screen+6
    let episode := event+6≤now
    let joint := screen≤now ∧ event≤now ∧ vision ∧ episode
    (screen=event → (joint ↔ now=event+6)) ∧ (joint → event≤screen) := by
  dsimp only
  grind

--@ 14790 14795 | 医评由无法无不适活动的IV级改为低级别仍需额外文件，推定安全可另受反证 | 当前及过往由医生确定符合AHA功能分类，限I至IV，医生认定既往IV症状齐备，无其他例外
theorem physicianReclass (nowClass : Nat) (wasUnable priorIV reason : Bool) :
    let safe := nowClass≤3
    let required := priorIV = true ∧ wasUnable = true ∧ safe
    let mayRestrict := safe ∧ reason = true
    1≤nowClass → nowClass≤4 → (required ∧ ¬mayRestrict ↔ priorIV = true ∧ wasUnable = true ∧ nowClass≠4 ∧ reason = false) := by
  dsimp only
  grind

--@ 14796 14797 | 关节炎无法自理和重度认知障碍并存，认知恢复三项医评不能替代关节炎书面材料 | 原两项均已评定，认知复评及资质齐，关节炎仍在，不另改标准或索补，分两项必要条件
theorem functionalRecords (noLonger capacity medsSafe arthritisStatus dosage : Bool) :
    let cognitive := noLonger = true ∧ capacity = true ∧ medsSafe = true
    let both := cognitive ∧ arthritisStatus = true ∧ dosage = true
    cognitive ∧ ¬both ↔ noLonger = true ∧ capacity = true ∧ medsSafe = true ∧ (arthritisStatus = false ∨ dosage = false) := by
  dsimp only
  grind

--@ 14800 14805 | 两次以上相关违法且限制未除，摩托恢复障碍仍在，D类申请仍须每一自有租用或操作车辆安装 | 2006年元旦后本案因两次以上违法停吊，适用许可范围内汽车，限一个候选车辆，未推复权
theorem classDOnly (violations : Nat) (removed owned leased operated installed : Bool) :
    let barred := violations≥2 ∧ removed = false
    let omitted := barred ∧ (owned = true ∨ leased = true ∨ operated = true) ∧ installed = false
    barred → owned = false → (omitted ↔ (leased = true ∨ operated = true) ∧ installed = false) := by
  dsimp only
  grind

--@ 14802 14803 | 设备类型获准不能替代服务商订约及逐站申报，站点资料变更另有三十日 | 已按所引联邦规格认定即入册，考虑拟核准商一家站点及其后唯一变化，排其余要求
theorem typeAndService (delay : Nat) (meets contracted site : Bool) :
    let validType := meets = true
    let service := validType ∧ contracted = true ∧ site = true ∧ delay≤30
    validType ∧ ¬service ↔ meets = true ∧ (contracted = false ∨ site = false ∨ 31≤delay) := by
  dsimp only
  grind

--@ 14804 | 困难书面认定免通常设备费用但不吸收损坏与无正当理由锁定费用 | 无其他费用或补偿，固定美元，合格证明已受理，认定已出与否外给
theorem hardshipCharges (routine damage lock budget : Nat) (hardship : Bool) :
    let due := (if hardship = true then 0 else routine)+damage+lock
    hardship = true → ((due=0 ↔ damage+lock=0) ∧ (budget<due ↔ budget<damage+lock)) := by
  dsimp only
  grind

--@ 14804 14806 14807 | 日31未复检立即永久锁而非另等48小时，单次缺席与累计两次违规有别 | 仅服务缺访，其余无，未获免责，按上次服务日差，核此一个新增缺访，排设备已释放
theorem missedVisits (days previous : Nat) :
    let missed := days>30
    let immediate := missed
    let violation := previous+(if missed then 1 else 0)≥2
    (immediate ∧ ¬violation ↔ days≥31 ∧ previous=0) ∧ (days=31 → immediate) := by
  dsimp only
  grind

--@ 14806 14807 14808 | 两次启动失败所致锁定才构成该款违规，认定后首次与再次分别六和六十月，第三次才达十年 | 锁定数指不同锁定，未免责，排其他违规及终身条款，行政认定已作，限原困难许可残期之后的附加期间
theorem twoLockouts (lockouts prior : Nat) :
    let sanction := if lockouts≥2 then (if prior=0 then 6 else if prior=1 then 60 else 120) else 0
    ((sanction=120 ↔ lockouts≥2 ∧ prior≥2) ∧ (sanction=6 ↔ lockouts≥2 ∧ prior=0) ∧ (sanction=60 ↔ lockouts≥2 ∧ prior=1)) := by
  dsimp only
  grind

--@ 14809 | 申请解除要求回溯六个月扣除停牌，原限不足六月则逐期核 | 整月，原短期一直有效，最近一次未免责单次缺访，其后无其他违规，实际已过完整无事有效月，已走完原限制期，第一次申请
theorem cleanTime (term elapsed inactive : Nat) :
    let clean := elapsed-inactive
    let enough := if term<6 then term≤clean else 6≤clean
    0<term → (enough ↔ inactive+min 6 term≤elapsed) := by
  dsimp only
  grind

--@ 14800 14810 | 拒测停牌五年起适用范围与法院复权应遵从可同时满足，另有停牌原因则本句不再强制 | 限列明法院令及拒测，排其他适用入口，不凭此推自动安装
theorem courtAndLicense (years : Nat) (order other : Bool) :
    let applies := years≥5
    let honor := order = true ∧ other = false
    order = true → ((applies ∧ honor ↔ 5≤years ∧ other = false) ∧ (honor ∧ ¬applies ↔ years≤4 ∧ other = false)) := by
  dsimp only
  grind

--@ 14808 14811 | 听证认定重大违规且危及安全时，非本人登记车辆还可因有理由相信能接触而纳入撤销裁量 | 已识别违规有听证权，未以即时保护代替听证，限额外登记制裁，不推决定
theorem registrations (hearing significant risk own accessible : Bool) :
    let power := hearing = true ∧ significant = true ∧ risk = true ∧ (own = true ∨ accessible = true)
    own = false → (power ↔ hearing = true ∧ significant = true ∧ risk = true ∧ accessible = true) := by
  dsimp only
  grind

--@ 18155 18185 18188 18147 37479 | 按未发证孤读与未作终局决定整合读法的差集恰为按期终局拒绝 | 69T大项目，完整性决定与通知同日，期限15月未缩短，草案已备，批准含附条件且同时发证，排迟发证与重审
theorem refusalInsteadOfSilence (month : Nat) (finalized rejection : Bool) :
    let inTime := finalized = true ∧ month≤15
    let permit := inTime ∧ rejection = false
    let isolated := ¬permit
    let combined := ¬inTime
    (isolated ∧ ¬combined ↔ finalized = true ∧ month≤15 ∧ rejection = true) ∧ (combined → isolated) := by
  dsimp only
  grind

--@ 18188 18189 | 拟制生效日与分送日不同，错误从前者起算上诉会过早截断，当且仅当落在两截止日之间 | 按时分送五个营业日内，按自然日序比较无顺延，法定上诉长度外给，证据分送时封卷
theorem distributionClock (due dist appeal span work : Nat) :
    let timely := dist≤appeal ∧ appeal≤dist+span
    work≤5 → due≤dist → dist≤appeal → ((timely ∧ due+span<appeal) ↔ due+span<appeal ∧ appeal≤dist+span) := by
  dsimp only
  grind

--@ 18150 18154 18187 | 申请人提出条件不表示终局照采，拟制文本适用的共通条件须列除非经建议明示替代 | 69T项目，申请时应列拟订条件，考察一个适用共通条件，已纳入对应建议，普通终局可拒绝非强制提议
theorem conditionHierarchy (proposed adopted common superseded : Bool) :
    let application := proposed = true
    let constructive := common = true ∨ superseded = true
    let ordinaryRejected := application ∧ adopted = false
    (ordinaryRejected ∧ ¬constructive ↔ proposed = true ∧ adopted = false ∧ common = false ∧ superseded = false) := by
  dsimp only
  grind

--@ 18155 18156 | 有管辖机关者由机关执行，无机关者归委员会，逐项点名遗漏不能靠总数抵消 | 两条件，第一项限一个机关，第二项无机关，记录指定0委员会1主管机关
theorem enforcementActor (one two : Nat) :
    let correct := one=1 ∧ two=0
    one+two=1 → (¬correct ↔ one=0 ∧ two=1) := by
  dsimp only
  grind

--@ 18157 18159 18161 | 地方无资源路径须公众听证且完整起十二个月，普通不服路径可酌开且收件起六个月 | 小项目重审，两起点同日，排其他命令和改变，只取该时点是否已违时及听证条件
theorem hearingRoutes (elapsed : Nat) (hearing : Bool) :
    let resource := hearing = true ∧ elapsed≤12
    let ordinary := elapsed≤6
    (resource ∧ ¬ordinary ↔ hearing = true ∧ 7≤elapsed ∧ elapsed≤12) ∧ (ordinary ∧ ¬resource ↔ elapsed≤6 ∧ hearing = false) := by
  dsimp only
  grind

--@ 18161 18162 | 不符合规章或上位法任一须替代地方决定，重审后裁判上诉日窗不始于地方决定 | 14.02(1)(a)(b)受影响方，裁判已送，按决定次日计无延展，SJC其他条件另验
theorem supersedingReview (town director appeal : Nat) (ruleError lawError : Bool) :
    let replaceTown := ruleError = true ∨ lawError = true
    let openWindow := director≤appeal ∧ appeal≤director+20
    town<director → director≤appeal → (replaceTown ∧ openWindow ∧ town+20<appeal ↔ (ruleError = true ∨ lawError = true) ∧ town+21≤appeal ∧ appeal≤director+20) := by
  dsimp only
  grind

--@ 18160 18135 18157 | 地方重审当事人可带宣誓书另递证据，但听后书面陈词获准不能排除一般新证禁止 | 限无第14章相反规定的协调读法，新增证据非原机关卷宗，分合格宣誓和载体审查
theorem evidenceByBrief (affidavit brief allowed novel : Bool) :
    let format := affidavit = true ∧ (brief = true → allowed = true ∧ novel = false)
    allowed = true → novel = true → (¬format ↔ affidavit = false ∨ brief = true) := by
  dsimp only
  grind

--@ 18131 18137 | 复议五日排闭门日，末日十七时整与迟一分钟分界 | 即时提出的书面裁定复议，无延展，同日发同日得，非电子例外，工作日分钟，序号1为次个开门日
theorem reconsiderFive (ordinal minute : Nat) :
    let deemed := if minute≤1020 then ordinal else ordinal+1
    ordinal>0 → (deemed≤5 ↔ ordinal<5 ∨ (ordinal=5 ∧ minute≤17*60)) := by
  dsimp only
  grind

--@ 18132 18151 18152 | 三十日完整性、四十五日听证、听证后至少两周方可截异议，三步取边界为第八十九天 | 完整性认定即通知，单次公众听证，截的是参加或介入申请，未延期休假日顺延，总日非强制上限
theorem filingWindows (notice hearing close : Nat) :
    let valid := notice≤30 ∧ notice≤hearing ∧ hearing≤notice+45 ∧ hearing+14≤close
    notice=30 → hearing=notice+45 → (valid ↔ close≥89) := by
  dsimp only
  grind

--@ 18133 18134 18135 | 介入申请亦备位申请有限参加，获准后可陈词，程序会陈述无批准约定不能靠陈词入证 | 有限参加已准，准许提交书状，载体限一项程序会陈述，约定只移除本项禁止
theorem recordLimits (intervene limited ruling stipulation : Bool) :
    let fallback := intervene = true ∨ limited = true
    let brief := fallback ∧ ruling = true
    let excluded := stipulation = false
    limited = false → (brief ∧ excluded ↔ intervene = true ∧ ruling = true ∧ stipulation = false) := by
  dsimp only
  grind

--@ 18136 18194 18195 18196 | 裁决终局不能委托或全签同意取代开会，签名页还需主席及各票 | 委员会裁决，不含拟制或主任终局，理由已书面写明，会议合规投票，单问形式必要条件
theorem finalNotConsent (delegated consentOnly meeting chair votes : Bool) :
    let regular := delegated = false ∧ consentOnly = false ∧ meeting = true ∧ chair = true ∧ votes = true
    chair = true → votes = true → (¬regular ↔ delegated = true ∨ consentOnly = true ∨ meeting = false) := by
  dsimp only
  grind

--@ 18192 18196 | 全签同意程序须先于开会，机关作为当事人的委员披露后异议期限独立，会议先到可使全签失效而异议仍及时 | 非终局加急事项，已足额预告，会议及异议均于披露后，签署即返，按营业日且分日，不推出委员应回避
theorem consentObjection (signed meeting object : Nat) :
    let consent := signed<meeting
    let challengeOK := object≤10
    meeting≤object → (¬consent ∧ challengeOK ↔ meeting≤signed ∧ object≤10) := by
  dsimp only
  grind

--@ 18197 18198 | 咨询答复通知六十天与管辖认定四个月，不得把等待上限互换，管辖公告意见至少十四日 | 同人两份独立申请同日递交收齐，四个月按当年历日外给，无延期，咨询通知不是必须作出咨询裁定
theorem differentPetitions (decision fourMonths notice comment : Nat) :
    let advice := decision≤60
    let jurisdiction := decision≤fourMonths ∧ notice+14≤comment
    jurisdiction ∧ ¬advice ↔ 61≤decision ∧ decision≤fourMonths ∧ 14+notice≤comment := by
  dsimp only
  grind

--@ 18155 18186 18187 18188 | 草案程序可在期限前结束，第十四月终局拒绝不满足无最终决定，却满足模板所述未签发证照 | 距法定期末九十日发预告，各步14、14、7、7日，末日开门，无迟延，举14月距期末31日，假定按期发证或终局拒绝
theorem timelyDraft (lead toEnd : Nat) (reject : Bool) :
    let draftReady := 14+14+7+7+toEnd<lead
    let final := toEnd≤lead
    let noPermit := ¬(final ∧ reject = false)
    let isolated := draftReady ∧ noPermit
    lead=90 → toEnd=31 → (lead≥60 ∧ draftReady ∧ final ∧ (isolated ↔ reject = true)) := by
  dsimp only
  grind

--@ 18146 18157 18185 18190 | 两套规则开始适用晚于规则生效，地方重新审理即使同日开始亦排除第17章 | 2026年，日期按有效月日四位编码，申请或重审请求与程序同日启动，限两类路径无混合
theorem separateRoutes (date : Nat) (deNovo : Bool) :
    let inForce := 301≤date ∧ 227≤date
    let applicable := inForce ∧ date≥701
    let formal := applicable ∧ deNovo = false
    ((inForce ∧ ¬applicable ↔ 301≤date ∧ date<701) ∧ (applicable → (¬formal ↔ deNovo = true))) := by
  dsimp only
  grind

--@ 18149 18185 18187 | 申请时自动合并不确保完整性认定时仍在卷或拟制文本声明齐备 | 普通合格申请随案且仅一项区划例外，假设可在认定前撤回，事件按先后编号无同时，限拟制条件非实际豁免
theorem zoningGate (filed withdrawn complete : Nat) (request cancelled statement : Bool) :
    let joined := request = true
    let remains := cancelled = false ∨ complete<withdrawn
    let possible := joined ∧ remains ∧ statement = true
    filed<complete → (joined ∧ ¬possible ↔ request = true ∧ ((cancelled = true ∧ withdrawn≤complete) ∨ statement = false)) := by
  dsimp only
  grind

--@ 18130 18198 | 管辖裁断时可预见五年内扩建并看才会纳入规模低于门槛的分段申请 | 同一设施认定外给，可加规模、整月，五年含端，届外不另考虑，无其他管辖入口
theorem wholeFacility (base increase months floor : Nat) (likely : Bool) :
    let whole := base+(if likely = true ∧ months≤60 then increase else 0)
    base<floor → (whole≥floor ↔ likely = true ∧ months≤60 ∧ floor-base≤increase) := by
  dsimp only
  grind

--@ 18138 18140 | LNG项目两址含非城市与申报时退役计划事前社区协商须分别检验 | 固定现有及其他替代说明，限申报两址与计划内容另已完成，排输配电例外
theorem siteAlternatives (urban other consult file : Nat) :
    let sites := urban+other≥2 ∧ other≥1
    let together := sites ∧ consult<file
    urban+other=2 → (¬together ↔ urban=2 ∨ file≤consult) := by
  dsimp only
  grind

--@ 18143 18144 | 拟建发电项目排放保证可用时，单一污染物不含且燃烧不产生才有本项文件例外，超标另触发 | 69G定义且69J四分之一程序，分析及DEP权限不减，限一个所列污染物，非许可结论
theorem technologyEvidence (level standard : Nat) (generating review present produced : Bool) :
    let applies := generating = true ∧ review = true
    let evidence := applies ∧ (present = true ∨ produced = true)
    let detail := applies ∧ standard<level
    applies → (evidence ∧ ¬detail ↔ (present = true ∨ produced = true) ∧ level≤standard) := by
  dsimp only
  grind

--@ 18148 18174 | 同办地方许可的小型发电或储能项目可免16章及13.03对应预协商说明，单办州许可时不入该例外 | 69V适格，同时启动地方与请求地方按同事实，非重新审理，仅对照本款例外，不免225章
theorem frontEndExemption (smallGen smallStore statePermit localPermit : Bool) :
    let narrow := statePermit = true ∧ (smallGen = true ∨ smallStore = true)
    let excluded := narrow ∧ localPermit = true
    statePermit = true → smallGen = false → (excluded ↔ smallStore = true ∧ localPermit = true) := by
  dsimp only
  grind

--@ 18164 18166 | 收入恰为州中位数65%或MES恰75分均含端，误为合取丢失的区块精确成两类 | 普通MES区块，正州中位收入，等比例整数比较，分数取整点，不把指标升高与地区门槛合一
theorem burdenedDisjunction (score income statewide : Nat) :
    let high := score≥75
    let low := 100*income≤65*statewide
    0<statewide → (((high ∨ low) ∧ ¬(high ∧ low)) ↔ (score≥75 ∧ 65*statewide<100*income) ∨ (score<75 ∧ 100*income≤65*statewide)) := by
  dsimp only
  grind

--@ 18165 18166 18167 | 输配线四分之一英里和储能一英里分算，单看线路漏掉仅储能相交的受负担区 | 以英尺为最近边界距离，单区分数达标或收入达标，混合项目已公告，无额外请愿，含边
theorem alternativeRadius (line storage score : Nat) (income : Bool) :
    let burden := score≥75 ∨ income = true
    let anyPart := burden ∧ (line≤1320 ∨ storage≤5280)
    let lineAlone := burden ∧ line≤1320
    anyPart ∧ ¬lineAlone ↔ (score≥75 ∨ income = true) ∧ 1320<line ∧ storage≤5280 := by
  dsimp only
  grind

--@ 18165 18167 18171 | 相交为零终止继续分析，但未写相交评估或意义仍少必要报告内容 | 固定一公告方案，无非负担区特别申请，不排适宜性报告
theorem shortReport (areas : Nat) (assessment meaning : Bool) :
    let further := areas≥1
    let report := assessment = true ∧ meaning = true
    ¬further ∧ ¬report ↔ areas=0 ∧ (assessment = false ∨ meaning = false) := by
  dsimp only
  grind

--@ 18166 18151 | 非负担区十人含一名关键方的请求获准后六十日补交可晚于三十日完整性期限，不得据此顺延 | 十名合格当地居民已履行前置请求，在十四天内转请并获准，末日开门无延长，按自然日
theorem nonBurdenedPetition (members key grant filing : Nat) (granted : Bool) :
    let allowed := members≥10 ∧ key≥1 ∧ granted = true
    let supplement := allowed ∧ grant≤filing ∧ filing≤grant+60
    grant≤30 → (supplement ∧ 30<filing ↔ members≥10 ∧ 1≤key ∧ granted = true ∧ 31≤filing ∧ filing≤grant+60) := by
  dsimp only
  grind

--@ 18168 18169 18170 | 化石设施全部指标视为升高，仅在原无升高而预计实质加重时新增补救说明 | 仅相交一负担区一个指标，预计加重为独立调查判断，限应入评估与补救说明，非实际损害
theorem fossilDifference (fossil elevated worse : Bool) :
    let ordinary := elevated = true ∧ worse = true
    let actual := (fossil = true ∨ elevated = true) ∧ worse = true
    (actual ∧ ¬ordinary ↔ fossil = true ∧ elevated = false ∧ worse = true) ∧ (ordinary → actual) := by
  dsimp only
  grind

--@ 18170 18172 18173 | 社区计划获权衡不自动取得评分修正，即使有书面协议仍须另作必要缓解说明 | 需评适宜性、唯一负担区已认严重不利，无法避减，适用场址指南，协议指合格双方书面，评分修改裁量
theorem communityBenefit (plan signed writtenPair benefits mitigation : Bool) :
    let weight := plan = true ∨ signed = true
    let modify := benefits = true ∧ writtenPair = true
    let completeReport := mitigation = true
    weight ∧ modify ∧ ¬completeReport ↔ (plan = true ∨ signed = true) ∧ writtenPair = true ∧ benefits = true ∧ mitigation = false := by
  dsimp only
  grind

--@ 18176 18178 | 两周前递交会议资料与豁免请求发出后两周内评论，若同日发件且拟在首次会上评论，只有第十四日双合 | 无顺延，已向DPP等同日合格提交，利害人当日评论，只比时序，非须同日
theorem advanceMaterials (start first second : Nat) :
    let prepared := start+14≤min first second
    let comments := first≤start+14
    first≤second → (prepared ∧ comments ↔ first=start+14) := by
  dsimp only
  grind

--@ 18177 18179 18191 | 免环境法特定程序不免申请人申报前向MEPA至少一次及向另列机关咨询 | 69T非豁免项目，计预申报期内且在预通知前，早期时点和其他要求另足，额外机关经推荐
theorem mepaConsult (count : Nat) (additional met : Bool) :
    let agency := additional = true → met = true
    let compliant := count≥1 ∧ agency
    ¬compliant ↔ count=0 ∨ (additional = true ∧ met = false) := by
  dsimp only
  grind

--@ 18177 18181 | 第二场前置会议的三周意见期独立于至少两渠道宣传目标 | 公众外展努力义务，渠道合宽达，固定无豁免，仅目标对照，不认定努力不够
theorem invitationEfforts (channels second close : Nat) :
    let publicity := channels≥2
    let comment := second+21≤close
    publicity ∧ ¬comment ↔ 2≤channels ∧ close<second+3*7 := by
  dsimp only
  grind

--@ 18180 18182 | 一英里内地标应在会用与网页地图均体现，直接上传含个人识别信息版本仍不合 | 一个已知地标，两种地图其他项目均齐，位置英尺，披露禁限只对发布文件
theorem mapsAndPrivacy (feet : Nat) (shown web pii : Bool) :
    let required := feet≤5280
    let meeting := required → shown = true
    let posted := (required → web = true) ∧ pii = false
    meeting ∧ ¬posted ↔ meeting ∧ ((required ∧ web = false) ∨ pii = true) := by
  dsimp only
  grind

--@ 18183 18184 18177 | 完成清单预通知与正式递交两次均需，获拒豁免请求不能从清单抹去 | 既往仅一次基于正当理由的请求，固定支持文件除该项齐全，机构副本均齐
theorem checklistTwice (early late requested denied recorded : Bool) :
    let full := requested = true → recorded = true
    let ready := early = true ∧ late = true ∧ full
    requested = true → denied = true → early = true → (¬ready ↔ late = false ∨ recorded = false) := by
  dsimp only
  grind

--@ 18199 18188 | 把未发证当作逾期会把及时拒绝加入拟制批准公开统计，误差恰等于该类数量 | 同一日届满项目互斥分组，假设草案均在、获准当日出票、无其他处理，不陈述实际数据
theorem dashboardCount (issued denied silent total : Nat) :
    let constructive := silent
    let missing := total-issued
    total=issued+denied+silent → (missing=constructive+denied ∧ (missing=constructive ↔ denied=0)) := by
  dsimp only
  grind

--@ 16417 16419 | 州部门对特定受款人的直接定额和另列群体补助两路，明列采购或Grant不入本项 | 非部门间交易，法定授权已达，固定名称清楚，限识别金额并指定名义的授权，付款协议另验
theorem subsidyOrGrant (department named direct group excluded : Bool) :
    let subsidy := department = true ∧ ((named = true ∧ direct = true) ∨ group = true) ∧ excluded = false
    department = true → group = false → (¬subsidy ↔ named = false ∨ direct = false ∨ excluded = true) := by
  dsimp only
  grind

--@ 16421 16422 | 对象固定但金额按申请酌定仍须公开竞争，且获奖函不能代替签立及备案 | 普通拨款，已有通知，无特别法及例外，文件指两表均齐，非必付
theorem awardLetters (discretion publicProcess executed filed : Bool) :
    let selection := discretion = true → publicProcess = true
    let payment := selection ∧ executed = true ∧ filed = true
    executed = true → (¬payment ↔ (discretion = true ∧ publicProcess = false) ∨ filed = false) := by
  dsimp only
  grind

--@ 16423 16424 | 已报使用情况不结束保存，最低七年和审计未决所需期限取较迟 | 受款人合同，末付次日起算整月，审计需要仍保留资料，排其他询问，期末即解除本项
theorem reportingRecords (elapsed audit : Nat) (reported records : Bool) :
    let preserve := elapsed<84 ∨ elapsed<audit
    let compliant := reported = true ∧ (preserve → records = true)
    reported = true → (¬compliant ↔ elapsed<max 84 audit ∧ records = false) := by
  dsimp only
  grind

--@ 16426 16427 16429 | 1988财政年无预留支付例外仅与3月24日后之交收条件在同年春末有交集 | 1988同日交收并在该财政年度支付，非排除群体，日期为月日，预算分类698；仅问交收及例外年度
theorem fyLegacy (delivery pay : Nat) (registered listed : Bool) :
    let eligible := registered = true ∧ listed = true ∧ delivery>324
    let historical := pay≤630
    delivery≤pay → (eligible ∧ historical ↔ registered = true ∧ listed = true ∧ 325≤delivery ∧ pay≤630) := by
  dsimp only
  grind

--@ 16428 16431 | 无约定时发票后四十五日与跨年度关账失格分离，迟列付款令仍可被失格拦截 | 一般厂商，排医疗，货已验收，逾关账且违反4.03为失格值，无停表，回款令日外给
theorem unscheduledInvoice (received warrant : Nat) (afterClose contrary : Bool) :
    let overdue := received+45<warrant
    let gate := overdue ∧ ¬(afterClose = true ∧ contrary = true)
    overdue ∧ ¬gate ↔ received+46≤warrant ∧ afterClose = true ∧ contrary = true := by
  dsimp only
  grind

--@ 16431 16432 | 申请六十日无答复与不审罚息要求各有案头复查路径，付款凭证不齐不能用后一路假设 | 厂商，两类请求分别已提，第二路假定其余要件齐，拒审事实单给，仅问4.07所列事由
theorem deskReview (days : Nat) (answered check wire ignored : Bool) :
    let demand := check = true ∨ wire = true
    let review := (60<days ∧ answered = false) ∨ (demand ∧ ignored = true)
    days≤60 → (review ↔ (check = true ∨ wire = true) ∧ ignored = true) := by
  dsimp only
  grind

--@ 16436 16439 | 诉后258经准走专门基金，其他案件才进普通非侵权文书通道，专款未批不自动改道 | 固定终局和解为5.03所列诉后侵权或普通非侵权，排其他专款
theorem distinctSettlement (tort approved prepared forwarded : Bool) :
    let fund := tort = true ∧ approved = true
    let ordinary := tort = false ∧ prepared = true ∧ forwarded = true
    (¬fund ∧ ¬ordinary ↔ (tort = true ∧ approved = false) ∨ (tort = false ∧ (prepared = false ∨ forwarded = false))) := by
  dsimp only
  grind

--@ 16438 16439 | 合同争讼后三十日风险报告与无可用款时终局后通常两周送表的起算各异 | 本节资本项目诉后，无可用资金，普通处置，两周仅一般基准，不当绝对失权期
theorem riskAndResolution (risk endDay form : Nat) :
    let report := risk≤30
    let usual := form≤endDay+14
    endDay≤form → form=risk → (report ∧ ¬usual ↔ endDay+15≤risk ∧ risk≤30) := by
  dsimp only
  grind

--@ 16440 16441 | 有代理者联名受款仍须分别满足送交代理及付款后通知承办律师时序 | 5.07文书已审、无改送要求，通知时点严格后于付款，款项足额
theorem checkAndDelivery (paid notified : Nat) (both counsel : Bool) :
    let ready := both = true ∧ counsel = true ∧ paid<notified
    both = true → (¬ready ↔ counsel = false ∨ notified≤paid) := by
  dsimp only
  grind

--@ 16447 16465 | 跨部门争议与州追收机构争议的三十天均受五月三十截断，不同起点可汇至同一末日 | 同一财政年，均在截止前，日序按日历，善意或合理解决努力期限，重大事故另计
theorem mayBoundary (early later cap : Nat) :
    let first := min (early+30) cap
    let next := min (later+30) cap
    early<later → later≤cap → (first=next ↔ cap≤early+30) := by
  dsimp only
  grind

--@ 16455 | 十五日决定通知、十日上诉、十日终决三段总计三十五日仍可能单段迟延 | 审完档案后起，通知与决定同日，承揽人不服衡量基准并使用全部阶段，无另延
theorem appealTotal (answer request decision : Nat) :
    answer+request+decision=35 → ((answer≤15 ∧ request≤10 ∧ decision≤10) ↔ answer=15 ∧ request=10 ∧ decision=10) := by
  grind

--@ 16457 16458 16462 | 普通到期在开票后三十日，Mosaic逾期一百二十日自动转入时，模板末次通知距转入仅三十天 | 开票即账户发生，初告含必要预警，按1、30、60、90日所示催告，未争议无豁免，不将末告当初告
theorem interceptClock (bill due finalNotice transfer : Nat) :
    due=bill+30 → finalNotice=due+90 → transfer=due+120 → (transfer=bill+150 ∧ transfer-finalNotice=30 ∧ bill+120≤transfer) := by
  grind

--@ 16461 16462 | 全额分期可在提交前提出，自动转入日严格排除，六个月建议与十二个月外限不同 | 非豁免Mosaic，按日0到期，当日先自动转入，排和解及合同终期限制，已获延长时最多12月，非当然获准
theorem priorPlan (day term : Nat) (approved : Bool) :
    let duration := term≤6 ∨ approved = true ∧ term≤12
    let target := day<120 ∧ duration
    target ∧ 6<term ↔ approved = true ∧ day≤119 ∧ 7≤term ∧ term≤12 := by
  dsimp only
  grind

--@ 16460 16463 | 承包追收机构的核销建议可使双转介前置例外成立，不等于有事前书准谈判 | 州部门，部分清偿与部分核销，排死亡或无收回可能，国家最佳利益另验
theorem partialDischarge (intercept referral recommend written : Bool) :
    let eligible := (intercept = true ∧ referral = true) ∨ recommend = true
    let negotiation := written = true
    referral = true → (eligible ∧ ¬negotiation ↔ (intercept = true ∨ recommend = true) ∧ written = false) := by
  dsimp only
  grind

--@ 16456 16464 | 州部门另有截留授权不会仅据此移除受本章规制的收款入账义务 | 在本章程序收款，问两项必要条件，单独法令不另改入账要求，非税
theorem collectionSystems (independent process revenue recorded : Bool) :
    let route := independent = true ∨ process = true
    let ledger := revenue = true → recorded = true
    process = false → (route ∧ ¬ledger ↔ independent = true ∧ revenue = true ∧ recorded = false) := by
  dsimp only
  grind

--@ 16434 16437 | 损害请求含律师费，但在册补薪可用的当年工资余款渠道不因此覆盖律师费 | 在册职员一般补薪和律师费，排追溯集体协议调整、仲裁、特别分类，已有支出计划批准，美元
theorem employmentExclusion (pay counsel available : Nat) (current : Bool) :
    let total := pay+counsel
    let usable := current = true ∧ pay≤available
    let uncovered := if usable then total-pay else total
    pay>0 → (uncovered=0 ↔ current = true ∧ pay≤available ∧ counsel=0) := by
  dsimp only
  grind

--@ 16458 16462 | 只从逾期首日催告起计至第120日相差119天，若必须足120天则至少缺提前一日的通知 | Mosaic自动转入，普通模板，不含到期日预警，无争议及豁免，完整日差与首末日均计对照，不判断实际告知效力
theorem firstWarning (due first automatic : Nat) :
    first=due+1 → automatic=due+120 → (automatic-first=119 ∧ automatic-first+1=120 ∧ automatic<first+120 ∧ automatic=due+120) := by
  grind

--@ 16458 16462 | 及时书面申请听证能在自动截留日引出暂停义务，已有听证机会与无法确认债务两例外分层 | 州部门，距催告十五营业日内为及时，无另行争议，prior指既往程序已给机会，未决且无解除，按暂停优先解释
theorem contestedSubmission (businessDay overdue : Nat) (written prior verified : Bool) :
    let suspend := verified = false ∨ (written = true ∧ businessDay≤15 ∧ prior = false)
    let automatic := overdue≥120
    automatic → ((automatic ∧ ¬suspend) ↔ verified = true ∧ (written = false ∨ businessDay>15 ∨ prior = true)) := by
  dsimp only
  grind

end MA.Agencies67
#print axioms MA.Agencies67.noticeOrDiscretion
#print axioms MA.Agencies67.bothAgreements
#print axioms MA.Agencies67.fhaRoute
#print axioms MA.Agencies67.servicingFacility
#print axioms MA.Agencies67.arrearsInterest
#print axioms MA.Agencies67.sharesNotSecurity
#print axioms MA.Agencies67.petitionNotWaiver
#print axioms MA.Agencies67.changingGuides
#print axioms MA.Agencies67.reliance
#print axioms MA.Agencies67.codeRepairs
#print axioms MA.Agencies67.mixedRehab
#print axioms MA.Agencies67.firstPayment
#print axioms MA.Agencies67.timelyLoan
#print axioms MA.Agencies67.escrowException
#print axioms MA.Agencies67.titleAndSurvey
#print axioms MA.Agencies67.valuationBranch
#print axioms MA.Agencies67.coverageCliff
#print axioms MA.Agencies67.overtimeReport
#print axioms MA.Agencies67.appraisalSource
#print axioms MA.Agencies67.aggregateDelivery
#print axioms MA.Agencies67.loanCopies
#print axioms MA.Agencies67.inspectionSubstitute
#print axioms MA.Agencies67.preTaking
#print axioms MA.Agencies67.vaRecommendation
#print axioms MA.Agencies67.protectProperty
#print axioms MA.Agencies67.payoffReversal
#print axioms MA.Agencies67.subjectNotAssumed
#print axioms MA.Agencies67.questionnaire
#print axioms MA.Agencies67.reportingClock
#print axioms MA.Agencies67.deedRecommendation
#print axioms MA.Agencies67.successorConsent
#print axioms MA.Agencies67.buyerQuestionnaire
#print axioms MA.Agencies67.remittanceModes
#print axioms MA.Agencies67.forbearanceCliff
#print axioms MA.Agencies67.letterWindow
#print axioms MA.Agencies67.rentAllocation
#print axioms MA.Agencies67.insuranceLayers
#print axioms MA.Agencies67.familyNamed
#print axioms MA.Agencies67.childAllocation
#print axioms MA.Agencies67.aggregateNamed
#print axioms MA.Agencies67.initialEmployee
#print axioms MA.Agencies67.familyChange
#print axioms MA.Agencies67.abolishedEmployer
#print axioms MA.Agencies67.erroneousEnrollment
#print axioms MA.Agencies67.clocksUponLeaving
#print axioms MA.Agencies67.pensionCut
#print axioms MA.Agencies67.survivingFamily
#print axioms MA.Agencies67.guardFamily
#print axioms MA.Agencies67.rehireChoice
#print axioms MA.Agencies67.seamlessStart
#print axioms MA.Agencies67.taxChange
#print axioms MA.Agencies67.halfTime
#print axioms MA.Agencies67.buyoutAnnual
#print axioms MA.Agencies67.projectedExcess
#print axioms MA.Agencies67.disabilityRoute
#print axioms MA.Agencies67.secondaryCoverage
#print axioms MA.Agencies67.prescribedMail
#print axioms MA.Agencies67.reminders
#print axioms MA.Agencies67.terminateNotAutomatic
#print axioms MA.Agencies67.reconsideration
#print axioms MA.Agencies67.closedDoor
#print axioms MA.Agencies67.overpaidWithoutFraud
#print axioms MA.Agencies67.schedules
#print axioms MA.Agencies67.decemberOne
#print axioms MA.Agencies67.appealObjects
#print axioms MA.Agencies67.informationRequest
#print axioms MA.Agencies67.soleOwner
#print axioms MA.Agencies67.rebatePresumption
#print axioms MA.Agencies67.partDSpending
#print axioms MA.Agencies67.cabinetArea
#print axioms MA.Agencies67.waiverFloor
#print axioms MA.Agencies67.fiscalReports
#print axioms MA.Agencies67.lapseYear
#print axioms MA.Agencies67.annualizedBacklog
#print axioms MA.Agencies67.annualizedExample
#print axioms MA.Agencies67.singleProject
#print axioms MA.Agencies67.renewals
#print axioms MA.Agencies67.specialSchedule
#print axioms MA.Agencies67.categoryMinimum
#print axioms MA.Agencies67.samplingWindows
#print axioms MA.Agencies67.differentStarts
#print axioms MA.Agencies67.bondNoRating
#print axioms MA.Agencies67.completeNotPerfect
#print axioms MA.Agencies67.subMaterial
#print axioms MA.Agencies67.publicFile
#print axioms MA.Agencies67.subReview
#print axioms MA.Agencies67.exclusionScope
#print axioms MA.Agencies67.debarmentClocks
#print axioms MA.Agencies67.assistance
#print axioms MA.Agencies67.limitedConsent
#print axioms MA.Agencies67.witnessRights
#print axioms MA.Agencies67.referrals
#print axioms MA.Agencies67.recordsConduct
#print axioms MA.Agencies67.voteOrMember
#print axioms MA.Agencies67.completionClock
#print axioms MA.Agencies67.selectionGap
#print axioms MA.Agencies67.prequalified
#print axioms MA.Agencies67.employeeRoute
#print axioms MA.Agencies67.differentCertifications
#print axioms MA.Agencies67.swornReport
#print axioms MA.Agencies67.publicRequest
#print axioms MA.Agencies67.reconsiderDisclosure
#print axioms MA.Agencies67.perViolation
#print axioms MA.Agencies67.noticePapers
#print axioms MA.Agencies67.simultaneousChallenges
#print axioms MA.Agencies67.permissionNotice
#print axioms MA.Agencies67.snowPermission
#print axioms MA.Agencies67.policeReport
#print axioms MA.Agencies67.consentNotUniversal
#print axioms MA.Agencies67.sewageLimit
#print axioms MA.Agencies67.leaflet
#print axioms MA.Agencies67.permittedVendor
#print axioms MA.Agencies67.facilitiesScope
#print axioms MA.Agencies67.sixthMonth
#print axioms MA.Agencies67.exemptProof
#print axioms MA.Agencies67.dogAtTrial
#print axioms MA.Agencies67.abandonVehicle
#print axioms MA.Agencies67.eventPermit
#print axioms MA.Agencies67.alternativePenalty
#print axioms MA.Agencies67.oddStreet
#print axioms MA.Agencies67.schoolSpeed
#print axioms MA.Agencies67.turnWindow
#print axioms MA.Agencies67.pedestrianOverride
#print axioms MA.Agencies67.oneDirection
#print axioms MA.Agencies67.masterUpdate
#print axioms MA.Agencies67.legacyClocks
#print axioms MA.Agencies67.sixUnits
#print axioms MA.Agencies67.fireAuthority
#print axioms MA.Agencies67.malfunctionAppeal
#print axioms MA.Agencies67.fineRemittance
#print axioms MA.Agencies67.voluntaryAdjustment
#print axioms MA.Agencies67.urgentPeak
#print axioms MA.Agencies67.emergencyLanding
#print axioms MA.Agencies67.sharedFloor
#print axioms MA.Agencies67.provinceCondition
#print axioms MA.Agencies67.tableReconstruction
#print axioms MA.Agencies67.operatorsAlternate
#print axioms MA.Agencies67.pairedRounds
#print axioms MA.Agencies67.worcesterScope
#print axioms MA.Agencies67.operatingTypes
#print axioms MA.Agencies67.parkingHours
#print axioms MA.Agencies67.twoReports
#print axioms MA.Agencies67.loganEnforcement
#print axioms MA.Agencies67.storageScope
#print axioms MA.Agencies67.publicArea
#print axioms MA.Agencies67.mediaAction
#print axioms MA.Agencies67.omissionIntent
#print axioms MA.Agencies67.finalGate
#print axioms MA.Agencies67.screeningDuties
#print axioms MA.Agencies67.federalScope
#print axioms MA.Agencies67.indivisible
#print axioms MA.Agencies67.tandemOverride
#print axioms MA.Agencies67.directedTravel
#print axioms MA.Agencies67.outsideTunnel
#print axioms MA.Agencies67.axleTriggers
#print axioms MA.Agencies67.fourAxles
#print axioms MA.Agencies67.bridgeLimit
#print axioms MA.Agencies67.deniedPermit
#print axioms MA.Agencies67.revocation
#print axioms MA.Agencies67.combinationCaps
#print axioms MA.Agencies67.obstruction
#print axioms MA.Agencies67.oneWayOverride
#print axioms MA.Agencies67.crosswalkRoom
#print axioms MA.Agencies67.ezDrive
#print axioms MA.Agencies67.combinedRevenue
#print axioms MA.Agencies67.seasonalRemainder
#print axioms MA.Agencies67.credentialScope
#print axioms MA.Agencies67.assignmentDisjunction
#print axioms MA.Agencies67.twoDates
#print axioms MA.Agencies67.constructiveNotice
#print axioms MA.Agencies67.branchRedundancy
#print axioms MA.Agencies67.newName
#print axioms MA.Agencies67.markUse
#print axioms MA.Agencies67.voluntaryChoice
#print axioms MA.Agencies67.oldEnterprise
#print axioms MA.Agencies67.protestStarts
#print axioms MA.Agencies67.reserveNames
#print axioms MA.Agencies67.agentDates
#print axioms MA.Agencies67.restatementOrChange
#print axioms MA.Agencies67.signatureGroups
#print axioms MA.Agencies67.mergerDate
#print axioms MA.Agencies67.ownershipVectors
#print axioms MA.Agencies67.dissolutionFile
#print axioms MA.Agencies67.timelyAddress
#print axioms MA.Agencies67.foreignStatus
#print axioms MA.Agencies67.withdrawalForm
#print axioms MA.Agencies67.wrongOffice
#print axioms MA.Agencies67.onlineOnly
#print axioms MA.Agencies67.unofficialForm
#print axioms MA.Agencies67.lpName
#print axioms MA.Agencies67.laterMerger
#print axioms MA.Agencies67.noLimitedPartner
#print axioms MA.Agencies67.registrationAgain
#print axioms MA.Agencies67.cureBeforeReinstate
#print axioms MA.Agencies67.certificateCosts
#print axioms MA.Agencies67.annualForeign
#print axioms MA.Agencies67.annualVsAmend
#print axioms MA.Agencies67.samplesCount
#print axioms MA.Agencies67.rollingCertificate
#print axioms MA.Agencies67.markSilence
#print axioms MA.Agencies67.inventoryAction
#print axioms MA.Agencies67.statePoliceCard
#print axioms MA.Agencies67.recoveredCard
#print axioms MA.Agencies67.seasonalTraining
#print axioms MA.Agencies67.councilTimes
#print axioms MA.Agencies67.exemptionOnly
#print axioms MA.Agencies67.interruptionOverlap
#print axioms MA.Agencies67.twoYearCumulative
#print axioms MA.Agencies67.stricterPolicy
#print axioms MA.Agencies67.deviceApproval
#print axioms MA.Agencies67.trainerDivergence
#print axioms MA.Agencies67.analystDiscipline
#print axioms MA.Agencies67.fiveControls
#print axioms MA.Agencies67.restartedObservation
#print axioms MA.Agencies67.refusalDifference
#print axioms MA.Agencies67.retainedLogs
#print axioms MA.Agencies67.separateLogs
#print axioms MA.Agencies67.voluntaryEnrollment
#print axioms MA.Agencies67.restartBeforeTruncation
#print axioms MA.Agencies67.alignedRenewal
#print axioms MA.Agencies67.hiringSchool
#print axioms MA.Agencies67.suspendedInstructor
#print axioms MA.Agencies67.relevantEvidence
#print axioms MA.Agencies67.visionAndEpisode
#print axioms MA.Agencies67.physicianReclass
#print axioms MA.Agencies67.functionalRecords
#print axioms MA.Agencies67.classDOnly
#print axioms MA.Agencies67.typeAndService
#print axioms MA.Agencies67.hardshipCharges
#print axioms MA.Agencies67.missedVisits
#print axioms MA.Agencies67.twoLockouts
#print axioms MA.Agencies67.cleanTime
#print axioms MA.Agencies67.courtAndLicense
#print axioms MA.Agencies67.registrations
#print axioms MA.Agencies67.refusalInsteadOfSilence
#print axioms MA.Agencies67.distributionClock
#print axioms MA.Agencies67.conditionHierarchy
#print axioms MA.Agencies67.enforcementActor
#print axioms MA.Agencies67.hearingRoutes
#print axioms MA.Agencies67.supersedingReview
#print axioms MA.Agencies67.evidenceByBrief
#print axioms MA.Agencies67.reconsiderFive
#print axioms MA.Agencies67.filingWindows
#print axioms MA.Agencies67.recordLimits
#print axioms MA.Agencies67.finalNotConsent
#print axioms MA.Agencies67.consentObjection
#print axioms MA.Agencies67.differentPetitions
#print axioms MA.Agencies67.timelyDraft
#print axioms MA.Agencies67.separateRoutes
#print axioms MA.Agencies67.zoningGate
#print axioms MA.Agencies67.wholeFacility
#print axioms MA.Agencies67.siteAlternatives
#print axioms MA.Agencies67.technologyEvidence
#print axioms MA.Agencies67.frontEndExemption
#print axioms MA.Agencies67.burdenedDisjunction
#print axioms MA.Agencies67.alternativeRadius
#print axioms MA.Agencies67.shortReport
#print axioms MA.Agencies67.nonBurdenedPetition
#print axioms MA.Agencies67.fossilDifference
#print axioms MA.Agencies67.communityBenefit
#print axioms MA.Agencies67.advanceMaterials
#print axioms MA.Agencies67.mepaConsult
#print axioms MA.Agencies67.invitationEfforts
#print axioms MA.Agencies67.mapsAndPrivacy
#print axioms MA.Agencies67.checklistTwice
#print axioms MA.Agencies67.dashboardCount
#print axioms MA.Agencies67.subsidyOrGrant
#print axioms MA.Agencies67.awardLetters
#print axioms MA.Agencies67.reportingRecords
#print axioms MA.Agencies67.fyLegacy
#print axioms MA.Agencies67.unscheduledInvoice
#print axioms MA.Agencies67.deskReview
#print axioms MA.Agencies67.distinctSettlement
#print axioms MA.Agencies67.riskAndResolution
#print axioms MA.Agencies67.checkAndDelivery
#print axioms MA.Agencies67.mayBoundary
#print axioms MA.Agencies67.appealTotal
#print axioms MA.Agencies67.interceptClock
#print axioms MA.Agencies67.priorPlan
#print axioms MA.Agencies67.partialDischarge
#print axioms MA.Agencies67.collectionSystems
#print axioms MA.Agencies67.employmentExclusion
#print axioms MA.Agencies67.firstWarning
#print axioms MA.Agencies67.contestedSubmission
