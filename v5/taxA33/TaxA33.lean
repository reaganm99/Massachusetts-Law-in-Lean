import Std
namespace MA.TaxA33

inductive Funding where | school | commonwealth | none deriving DecidableEq
def volunteerScreen (source : Funding) (assigned conflict : Bool) :=
  decide (source ≠ .commonwealth) && !(assigned && conflict)
-- https://www.mass.gov/regulations/830-CMR-1431-volunteer-personnel
--% m830-58 | 830 CMR 14.3.1 | 由学校发津贴与被指派存在表见冲突的特定事项是不同条件，有津贴也不能豁免冲突回避 | 限必要的志愿任用，假定津贴属于许可来源，其他州冲突法另查
theorem fundedIntern :
    volunteerScreen .school false true = true ∧
    volunteerScreen .school true true = false ∧ volunteerScreen .commonwealth false false = false := by decide

def sufficient (fullName ssn equivalent : Bool) (items : Nat) :=
  fullName = true ∧ (ssn = true ∨ 2 ≤ items ∨ equivalent = true)
-- https://www.mass.gov/regulations/830-CMR-1818a1-cooperation-by-applicants-for-and-recipients-of-public-assistance-with-efforts-by-the-child-support-enforcement-division-of-the-department-of-revenue-to-establish-parentage-and-establish-modify-and-enforce-child-support-orders
--% m830-59 | 830 CMR 18.18A.1(3)(b)2–3 | 已有全名而无社保号及等效认定时，两个不同完整项目足够，雇主名称和地址合为一项 | 限逐名充分性，不推已核实准确或完整合作
theorem employerPair (extra : Nat) :
    sufficient true false false (1+extra) ↔ 0 < extra := by
  simp [sufficient]; omega

def mandatory (n returned : Nat) (history registered : Bool) :=
  n ≥ 5 ∨ returned ≥ 2 ∨ history = true ∨ registered = true
-- https://www.mass.gov/regulations/830-CMR-119a51-child-support-enforcement-electronic-funds-transfer-program
--% m830-60 | 830 CMR 119A.5.1(3)(b)–(d) | 已登记强制参与的雇主从五人降为四人不能自动退出，未登记四人雇主仍可能因两张退票触发 | 2004起，人数限扣缴抚养费员工，因余额不足退票，无已获豁免，另案申请不等于退出
theorem eftHistory :
    mandatory 4 0 false true ∧ mandatory 4 2 false false ∧
    ¬ mandatory 4 1 false false := by unfold mandatory; simp

def chargeScaled (arrears paid due : Nat) (exempt : Bool) :=
  if arrears > 50000 ∧ paid < due ∧ exempt = false then arrears else 0
-- https://www.mass.gov/regulations/830-CMR-119a61-assessment-of-interest-and-penalties-on-past-due-child-support
--% m830-61 | 830 CMR 119A.6.1(3)–(5) | 月末欠款恰五百美元不计，两项各月率0.5%在超过线且少付时以全部本金为基数，付足当月额则排除 | 2010年7月起，限不超付且无豁免，单位分，输出为单项金额乘200，不算利息罚金复利
theorem fullPrincipal (a d : Nat) (h : a > 50000) (positive : d > 0) :
    chargeScaled 50000 0 d false = 0 ∧ chargeScaled a (d-1) d false = a ∧
    chargeScaled a d d false = 0 := by
  simp [chargeScaled,h]; omega

def settlement (liabilityDoubt noPast reason noPresent noProspect fraud concealed : Bool) :=
  (liabilityDoubt || (noPast && reason && noPresent && noProspect)) && !fraud && !concealed
-- https://www.mass.gov/regulations/830-CMR-119a62-settlement-or-equitable-adjustment-of-child-support-arrearages-owed-to-the-commonwealth
--% m830-62 | 830 CMR 119A.6.2(4)(a)–(c) | 仅现时无力不足以表明可收回性有严重疑问，独立责任疑问可补足该门槛但不能克服故意隐瞒阻却 | 州受让欠款的和解筛查，最佳利益已另核，未推必须和解或适用衡平调整
theorem settlementBarrier (doubt hidden : Bool) :
    settlement doubt false false true false false hidden = true ↔
    doubt = true ∧ hidden = false := by cases doubt <;> cases hidden <;> decide

def compareClaim (gross : Nat) := 500 ≤ gross
-- https://www.mass.gov/regulations/830-CMR-17524d11-intercept-of-insurance-payments-to-satisfy-child-support-liens
--% m830-63 | 830 CMR 175.24D.1.1(1)(b) | 保险付款扣除前达五百美元时，误按净额遗漏查验的充要条件为扣除额大于毛额超出五百的部分 | 限非经常适格付款及索赔人，无(3)豁免，整美元，(6)(a)扣除已核，不直接推留置
theorem grossBeforeDeductions (g d : Nat) (h : 500 ≤ g) (k : d ≤ g) :
    compareClaim g ∧ (¬ compareClaim (g-d) ↔ g-500 < d) := by
  unfold compareClaim; omega

def additionalAid (actual baseline : Nat) := actual - baseline
-- https://www.mass.gov/regulations/830-CMR-40s11-smart-growth-school-cost-reimbursement-procedures
--% m830-64 | 830 CMR 40S.1.1(2) | 合格学生分属两个学区时先取各区正增量再加，误合并后取正差恰在两个差异符号相反时低估 | 两区增额均全额归本市的算例，区域分摊已处理，财政2008起，不保证拨款
theorem districtNetting (a b c d : Nat) :
    additionalAid a b + additionalAid c d > additionalAid (a+c) (b+d) ↔
    (a > b ∧ c < d) ∨ (a < b ∧ c > d) := by
  unfold additionalAid; omega

def substantial (sales staff property : Nat) :=
  25 ≤ sales ∨ (25 ≤ staff ∧ 15 ≤ sales) ∨ (25 ≤ property ∧ 15 ≤ sales) ∨ 35 ≤ property
-- https://www.mass.gov/regulations/830-CMR-5821-manufacturing-corporations
--% m830-65 | 830 CMR 58.2.1(6)(d) | 收入比例不足15%时，四项一般测试中即使雇员比例很高也仅有形财产达35%方通过 | 各比例按整数百分数，1月1日在州制造另核，(7)允许替代证明
theorem lowReceipts (r e p : Nat) (h : r < 15) : substantial r e p ↔ 35 ≤ p := by
  unfold substantial; omega

def qualification (anniversary : Nat) := max 20240916 anniversary
-- https://www.mass.gov/regulations/830-CMR-5831-qualifications-of-assessors
--% m830-66 | 830 CMR 58.3.1(4) | 先填补空缺后当选，以后次当选周年误延培训截止日，恰在其超过2024年9月16日时出现差异 | 周年日已按日历算好且后者严格较晚，无(5)例外或特别延期
theorem laterElection (a e : Nat) (h : a < e) :
    qualification a < qualification e ↔ 20240916 < e := by unfold qualification; omega

def saleRestriction (licensed permission : Bool) := !(licensed || permission)
def transitRestriction (licensed permission stamper knows : Bool) :=
  knows && !(licensed || permission || stamper)
-- https://www.mass.gov/regulations/830-CMR-64c341-penalty-for-possession-or-transportation-of-unstamped-cigarettes
--% m830-67 | 830 CMR 64C.34.1(3) | 在无其他许可且明知的情况下，贴印人身份仅在第二句明列，不能自动移作第一句销售例外 | 只比未贴印条文列举，不推实际授权、处罚或行为事实
theorem separateRoles (s : Bool) :
    saleRestriction false false ≠ transitRestriction false false s true ↔ s = true := by
  cases s <;> decide

def turnpike (toll : Bool) (fuelAge bulkAge : Nat) :=
  toll = true ∧ (fuelAge ≤ 3 ∨ bulkAge ≤ 3)
-- https://www.mass.gov/regulations/830-CMR-64f61-payment-of-tax
--% m830-68 | 830 CMR 64F.6.1(1)(c) | 燃料购买早于三日前仍可凭合格的近期散装转入凭据满足燃料项，但按两类并需读法不能替代通行凭据 | 1998年4月起，限IFTA承运人且单据类型合格，日期以距使用日的非负日数计
theorem alternateFuelEvidence (purchase : Nat) (h : 3 < purchase) :
    turnpike true purchase 3 ∧ ¬ turnpike true purchase 4 ∧
    ¬ turnpike false purchase 0 := by unfold turnpike; simp; omega

def taxedNights (days price : Nat) := if days ≤ 90 ∧ 15 ≤ price then days else 0
-- https://www.mass.gov/regulations/830-CMR-64g11-massachusetts-room-occupancy-excise
--% m830-69 | 830 CMR 64G.1.1(3)(a) | 同一旅馆连续住宿从90日变91日，日租至少15美元时连前90日也不课此税 | 限州税、固定日总租、无(4)豁免，非短租住宅分类
theorem longStay (rent : Nat) :
    taxedNights 90 rent > taxedNights 91 rent ↔ 15 ≤ rent := by
  simp [taxedNights]; split <;> omega

def jetScaled (average : Nat) := max 100 average
-- https://www.mass.gov/regulations/830-CMR-64j41-general-application-of-the-aircraft-jet-fuel-tax
--% m830-70 | 830 CMR 64J.4.1(2) | 每加仑价格低于一美元时固定五美分下限严格高于单用百分之五，等于一美元两者持平 | 按1985文本，主管核定季度加权均价以整美分计，税率结果为每加仑美分乘20
theorem jetFloor (p : Nat) :
    (jetScaled p > p ↔ p < 100) ∧ jetScaled 100 = 100 := by unfold jetScaled; omega

def directoryBan (listed : Bool) := !listed
def stampCompliant (listed required64C stamped : Bool) :=
  (!stamped || !directoryBan listed) && (!required64C || stamped)
-- https://www.mass.gov/regulations/830-CMR-94e11-non-participating-cigarette-manufacturers
--% m830-71 | 830 CMR 94E.1.1(4)(c)–(d) | 被列入目录仅解除本项禁止，若64C无需贴印，本款不创造独立强制义务 | 只区分规章禁止与外部要求，64C适用外给
theorem listedNotMandatory :
    stampCompliant true false false = true ∧ stampCompliant true false true = true ∧
    stampCompliant false false true = false := by decide

def salesMix (tobacco food drinks : Nat) := 51*(tobacco+food+drinks) ≤ 100*tobacco
-- https://www.mass.gov/regulations/830-CMR-27011-provisions-concerning-the-issuance-of-a-smoking-bar-permit
--% m830-73 | 830 CMR 270.1.1(3)(b) | 烟草收入过半但不足51%时，以简单多数代替许可证声明比例会错误放行 | 2025修订文本，三类收入同单位且合计为正，仅核声明条件
theorem majorityNotEnough :
    ¬ salesMix 509 300 191 ∧ salesMix 510 300 190 ∧ 509 > (300+191 : Nat) := by
  unfold salesMix; omega

def rentBase (cash deposit applied : Nat) := cash + min applied deposit
-- https://www.mass.gov/regulations/830-CMR-6231-rent-deduction
--% m830-74 | 830 CMR 62.3.1(3) | 服务换减租不计实物，押金仅实际抵欠租的部分计入，故把未用押金加入会恰好多报该余额 | 麻州主要居所，仅计算租金基数，不使用旧扣除上限
theorem depositBalance (cash balance applied : Nat) :
    cash + balance + applied - rentBase cash (balance+applied) applied = balance := by
  simp [rentBase]; omega

def charity (year : Nat) (federalCarry goods usedClothes : Bool) :=
  (year ≥ 2023 ∨ federalCarry = true) ∧ goods = false ∧ usedClothes = false
-- https://www.mass.gov/regulations/830-CMR-6232-charitable-contribution-deduction
--% m830-76 | 830 CMR 62.3.2(4)(a)、(d) | 2023年前捐赠按联邦结转进入后期仍不能覆盖家庭用品和旧衣排除 | 2023起可扣年度，§170等其他条件及(5)另核，仅联邦表已结转路径
theorem carryRestriction (g c : Bool) :
    charity 2022 true g c ↔ g = false ∧ c = false := by simp [charity]

def inStateDay (inside outside : Nat) (proved : Bool) :=
  ¬ (outside > inside ∧ proved = true)
-- https://www.mass.gov/regulations/830-CMR-625a1-non-resident-income-tax
--% m830-78 | 830 CMR 62.5A.1(5)(a)1 | 跨州同日各半仍归麻州，州外略多但不能举证也仍归麻州 | 非居民雇员无精确工资分配、按日分摊且仅两地工作，已排除特别规则
theorem splitDay :
    inStateDay 4 4 true ∧ inStateDay 3 5 false ∧ ¬ inStateDay 3 5 true := by
  unfold inStateDay; simp

def teamFraction (ma total travel : Nat) := (ma,total+travel)
-- https://www.mass.gov/regulations/830-CMR-625a2-compensation-received-by-non-resident-professional-team-athletes
--% m830-80 | 830 CMR 62.5A.2(2)、(3) Duty Days(e) | 无球队活动的单纯差旅只增分母，加入一天对正的州内份额产生严格稀释 | 2002起，非居民职业队员，原工作天数不含追加日，以交叉乘积比较
theorem travelDilution (ma total : Nat) (h : 0 < ma) (k : ma ≤ total) :
    0 < total ∧ (teamFraction ma total 1).1 * total <
      ma * (teamFraction ma total 1).2 := by
  simp [teamFraction,Nat.mul_add]; omega

def pandemicShare (active sameEmployer : Bool) (janFeb previous chosen : Nat) :=
  active = true ∧ (chosen = janFeb ∨ (sameEmployer = true ∧ chosen = previous))
-- https://www.mass.gov/regulations/830-CMR-625a3-massachusetts-source-income-of-non-residents-telecommuting-due-to-the-covid-19-pandemic
--% m830-83 | 830 CMR 62.5A.3(1)(d)、(3)(b) | 疫情特殊窗口内改用2019比例仅在同雇主且两期比例不同时新增一个选择，窗外本条不支持 | 历史，2020年3月10日至结束通知后90日，符合疫情远程与原按日分配条件，2019申报比例正确
theorem historicChoice (same : Bool) (j p : Nat) :
    ((pandemicShare true same j p p ∧ j ≠ p) ↔ same = true ∧ j ≠ p) ∧
    ¬ pandemicShare false same j p p := by
  simp [pandemicShare]; grind

def renewableCents (netDollars : Nat) := min 100000 (15*netDollars)
-- https://www.mass.gov/regulations/830-CMR-6261-residential-energy-credit
--% m830-84 | 830 CMR 62.6.1(1) | 同一主要住宅两笔正支出分别封顶会高估，恰在合计达6667美元时开始 | 同一合格非受扶养人同年度，无历史已用限额，合格净支出整美元，按文件数值计美分
theorem sharedDwelling (a b : Nat) (h : 0 < a) (k : 0 < b) :
    renewableCents a + renewableCents b > renewableCents (a+b) ↔ 6667 ≤ a+b := by
  unfold renewableCents; omega

def ownerAgent (age : Nat) (directed employee unpaid contractor moderate : Bool) :=
  18 ≤ age ∧ directed = true ∧ (employee = true ∨ unpaid = true ∨ contractor = true) ∧
  (moderate = false ∨ contractor = false)
-- https://www.mass.gov/regulations/830-CMR-6263-lead-paint-removal-credit
--% m830-85 | 830 CMR 62.6.3(2) | 同一成年受指示有偿独立承包人可进入低风险业主代理定义，却被中风险定义排除 | 仅税务定义，不判作业许可、安全标准或实际税额
theorem riskCategory (n : Nat) (h : 18 ≤ n) :
    ownerAgent n true false false true false ∧ ¬ ownerAgent n true false false true true := by
  simp [ownerAgent,h]

def conservationCents (market : Nat) := min 5000000 (50*market)
-- https://www.mass.gov/regulations/830-CMR-6264-conservation-land-tax-credit
--% m830-87 | 830 CMR 62.6.4(4)–(5) | 两名各半权利人捐赠同一认证土地，市值达十万美元后各自比例上限仅25000美元，不能各取五万 | 2011起，本文版本金额，合格捐赠并获认证，无其他减额，整美元输入美分输出
theorem donorCap (m : Nat) (h : 100000 ≤ m) :
    conservationCents m / 2 = 2500000 ∧ conservationCents m < 2*5000000 := by
  unfold conservationCents; omega

def headcount (all localEmployees fullTime : Nat) :=
  all ≤ 2 * localEmployees ∧ fullTime ≤ 20
-- https://www.mass.gov/regulations/830-CMR-6265-angel-investor-tax-credit
--% m830-89 | 830 CMR 62.6.5(2) Qualifying business | 全职20且员工总数41时，主要营业地有20人未过半数测试，21人则通过 | 2020起投资，员工总数与初次投资时全职数分列，其他营业地及营收计划条件假定已核
theorem partTimeEffect :
    ¬ headcount 41 20 20 ∧ headcount 41 21 20 ∧ ¬ headcount 41 21 21 := by
  unfold headcount; omega

def communityCredit (mailYear checkYear amount : Nat) (cleared : Bool) :=
  if cleared = true ∧ checkYear = mailYear ∧ 1000 ≤ amount then 50*amount else 0
-- https://www.mass.gov/regulations/830-CMR-626m1-community-investment-tax-credit
--% m830-90 | 830 CMR 62.6M.1(4)–(5) | 无条件寄出并随后正常兑付的千元支票，按邮寄年而非跨年兑付年确认，少一美元未过线 | 2024年末寄2025年兑现，单笔、同一日历纳税年口径，结果美分，认证总额另核，不推延长效力
theorem mailedAtYearEnd :
    communityCredit 2024 2024 1000 true = 50000 ∧
    communityCredit 2024 2025 1000 true = 0 ∧ communityCredit 2024 2024 999 true = 0 := by decide

def bogCents (expense : Nat) := min 10000000 (25*expense)
-- https://www.mass.gov/regulations/830-CMR-626w1-cranberry-bog-renovation-credit
--% m830-91 | 830 CMR 62.6W.1(2)、(3)、(5) | 恰50%销售满足主业收入线，但同年两项各30万美元翻修一般公式合计仍至多十万美元 | 2020起，主业农业其余资格和项目合格外给，主管酌准，非当然获授
theorem bogAnnual :
    (2*50 ≥ (100 : Nat)) ∧ bogCents (300000+300000) = 10000000 ∧
    bogCents 300000 * 2 > bogCents 600000 := by unfold bogCents; omega

def sOwnership (votes value : Nat) := votes > 5000 ∨ value > 5000
def combinedControl (largest : Nat) := 5000 ≤ largest
-- https://www.mass.gov/regulations/830-CMR-6217a2-restatement-of-massachusetts-taxation-of-s-corporations-and-their-shareholders
--% m830-96 | 830 CMR 62.17A.2(2) Common ownership | 共同股东恰持两公司各半投票及价值时，若各自其余股东不重合，合并申报单人线达标但本款严格多数未达 | 两公司同构，已核归属无重叠，基点计，仅定义差异
theorem commonBoundary (p : Nat) :
    combinedControl p ∧ ¬ sOwnership p p ↔ p = 5000 := by
  unfold combinedControl sOwnership; omega

def groupDecision (a b : Nat) (first second : Bool) :=
  (1000000 ≤ a ∧ 1000000 ≤ b) → first = second
-- https://www.mass.gov/regulations/830-CMR-62631-installment-transactions
--% m830-97 | 830 CMR 62.63.1(4)(a) | 同年两笔联邦分期交易分别达到百万州收益时不可一进一出，合计达到但单笔不足则本句不生同组选举要求 | 2005起固定对价交易，仅百万分组约束，州单独选择及担保仍须另查
theorem transactionNotSum :
    ¬ groupDecision 1000000 1000000 true false ∧ groupDecision 600000 600000 true false := by
  simp [groupDecision]

def newlyEarned (months used : Nat) := min (100*months) (1200-used)
-- https://www.mass.gov/regulations/830-CMR-1181-full-employment-program-credit
--% m830-99 | 830 CMR 118.1(2)–(5) | 同一参与者跨年已取1100美元时，补贴结束后另两完整月仅余100美元上限，新参与者相同两月则200 | 符合计划且无最低税等当年抵用限制，非累计次数跨人共享
theorem participantCap : newlyEarned 2 1100 = 100 ∧ newlyEarned 2 0 = 200 := by decide

def performerDue (day endMonth : Nat) :=
  (if day ≤ 7 then 7 else if day ≤ 15 then 15 else if day ≤ 22 then 22 else endMonth) + 3
-- https://www.mass.gov/regulations/830-CMR-62b21-withholding-of-taxes-on-wages-and-other-payments
--% m830-101 | 830 CMR 62B.2.1(2)、(6)(a)3 | 同月7日与8日的扣缴仅差一天，按四段报告截止日相隔八天 | 指定演出扣缴人，(6)适用2006起税年，按本文现有期间定义，不计节假日与延期
theorem unequalPeriods (last : Nat) :
    performerDue 8 last - performerDue 7 last = 8 := by simp [performerDue]

def firstCertificate (fourth joined : Nat) := max fourth (joined+30)
-- https://www.mass.gov/regulations/830-CMR-62b22-pass-through-entity-withholding
--% m830-102 | 830 CMR 62B.2.2(3)(c) | 成员年度内身份变动后30日更新期限可能早于首次最迟日，恰在第四月末晚于变动后30日 | 假定入会即已交首次证明，早知州内来源收入，无延迟预见例外
theorem changeBeforeLongstop (m j c : Nat) (h : j ≤ c) :
    c+30 < firstCertificate m j ↔ c+30 < m := by unfold firstCertificate; omega

def extraCents (annual threshold : Nat) := 4*(annual-threshold)
-- https://www.mass.gov/regulations/830-CMR-62b23-motion-picture-production-company-withholding
--% m830-104 | 830 CMR 62B.2.3(3)(b) | 同一制作方同年付同一对象两笔各未过线，逐笔计算少扣额恰为合计超过年度线部分的4% | 已入附加税期且适用该版规则，整美元输入，限州内适格款增量美分，不推税收优惠资格
theorem stackedPayments (a b t : Nat) (ha : a ≤ t) (hb : b ≤ t) :
    extraCents (a+b) t - (extraCents a t + extraCents b t) = 4*((a+b)-t) ∧
    (extraCents (a+b) t > extraCents a t + extraCents b t ↔ a+b > t) := by
  unfold extraCents; omega

def filing (closing gross : Nat) (located : Bool) :=
  closing ≥ 20251101 ∧ located = true ∧ gross ≥ 1000000
def standardCents (share : Nat) (exempt : Bool) := if exempt then 0 else 4*share
-- https://www.mass.gov/regulations/830-CMR-62b24-withholding-on-sales-of-massachusetts-real-estate
--% m830-106 | 830 CMR 62B.2.4(1)(b)、(3)(a)–(c) | 两位各半出售州内百万房产，门槛按全交易，双方均免扣款仍有申报路径，实施日前一日不走本条 | 2025年11月1日交割起，无(5)其他例外，(4)两人均免，另交各自证明，非替代计价
theorem allExemptReturn :
    filing 20251101 (500000+500000) true ∧ ¬ filing 20251031 1000000 true ∧
    ¬ filing 20251101 500000 true ∧ standardCents 500000 true * 2 = 0 := by
  simp [filing,standardCents]

def reliable (direct lawChanged courtLater writingLater : Bool) :=
  !(direct || lawChanged || courtLater || writingLater)
-- https://www.mass.gov/regulations/830-CMR-62c31-department-of-revenue-public-written-statements
--% m830-107 | 830 CMR 62C.3.1(5)(c)–(d) | 没有直接撤回公告也可能因后续判决或书面文件取代而丧失依赖基础 | 限Directive与TIR，输入为已认定产生取代效果的变动，并非任何判决
theorem indirectSupersession (c w : Bool) :
    reliable false false c w = false ↔ c = true ∨ w = true := by cases c <;> cases w <;> decide

def rounded (cents : Nat) := (cents+50)/100
-- https://www.mass.gov/regulations/830-CMR-62c41-use-of-whole-dollar-method
--% m830-110 | 830 CMR 62C.4.1(5)–(6) | 两笔非负支持金额分别取整再加与精确相加再取整两种合规口径相差至多一美元，两个方向均可达到 | 整张申报表一致使用同一方法，金额为美分，限加法
theorem oneDollarGap (a b : Nat) :
    rounded a + rounded b ≤ rounded (a+b)+1 ∧ rounded (a+b) ≤ rounded a + rounded b+1 ∧
    rounded 50 + rounded 50 = rounded 100 + 1 ∧ rounded 98 = rounded 49 + rounded 49 + 1 := by
  unfold rounded; omega

def reportPayee (ma : Bool) (gross : Nat) := ma = true ∧ gross ≥ 600
def electronic (forms : Nat) := 50 ≤ forms
-- https://www.mass.gov/regulations/830-CMR-62c81-massachusetts-reporting-requirements-for-third-party-settlement-organizations
--% m830-111 | 830 CMR 62C.8.1(3) | 一个州内地址收款人一笔600美元即达申报线，但电子强制提交按全年1099-K表数量50份触发 | 第三方结算组织，无联邦义务仍查州法，未断定收款人应税所得
theorem formVersusPayment :
    reportPayee true 600 ∧ ¬ electronic 1 ∧ electronic 50 := by simp [reportPayee,electronic]

def correction (dec31 filed copy : Nat) := filed ≤ dec31 ∧ filed ≤ copy ∧ copy ≤ filed+30
-- https://www.mass.gov/regulations/830-CMR-62c82-motor-vehicle-insurer-annual-information-returns
--% m830-112 | 830 CMR 62C.8.2(1)(b)、(3)(c) | 更正申报最晚日提交，修理厂副本可跨年，最迟在该截止日后30天；若提前提交则该末日已迟 | 2025年1月起适用付款，次年12月31日与提交日分别计时，无延期
theorem repairCopy (d f : Nat) :
    correction d f (d+30) ↔ f = d := by unfold correction; omega

--% m830-106 | 830 CMR 62B.2.4(3)(b)–(c) | 整笔过百万线而两人份额均低于另定附加税门槛时，逐人算无附加额，误按整笔算可能多扣 | 两人均为62章应税人且标准公式，交割日期合格，整美元份额，门槛符号化，另取4%以美分计
theorem individualThreshold (a b threshold : Nat) (ha : a < threshold)
    (hb : b < threshold) (ht : 1000000 ≤ a+b) (combined : threshold < a+b) :
    filing 20251101 (a+b) true ∧ extraCents a threshold + extraCents b threshold = 0 ∧
    extraCents (a+b) threshold > 0 := by
  simp [filing,extraCents,ht]; omega

--% m830-110 | 830 CMR 62C.4.1(5)–(6) | 两笔均含至少半美元而各不足一美元的尾数单独进位，恰在尾数和不足150美分时比合并取整多报一美元 | 单纯尾数，非负两项，恰半元向上，其他项目保持同一方法
theorem doubleCarry (a b : Nat) (h : 50 ≤ a ∧ a < 100 ∧ 50 ≤ b ∧ b < 100) :
    rounded a + rounded b = rounded (a+b)+1 ↔ a+b < 150 := by
  unfold rounded; omega

end MA.TaxA33
#print axioms MA.TaxA33.fundedIntern
#print axioms MA.TaxA33.employerPair
#print axioms MA.TaxA33.eftHistory
#print axioms MA.TaxA33.fullPrincipal
#print axioms MA.TaxA33.settlementBarrier
#print axioms MA.TaxA33.grossBeforeDeductions
#print axioms MA.TaxA33.districtNetting
#print axioms MA.TaxA33.lowReceipts
#print axioms MA.TaxA33.laterElection
#print axioms MA.TaxA33.separateRoles
#print axioms MA.TaxA33.alternateFuelEvidence
#print axioms MA.TaxA33.longStay
#print axioms MA.TaxA33.jetFloor
#print axioms MA.TaxA33.listedNotMandatory
#print axioms MA.TaxA33.majorityNotEnough
#print axioms MA.TaxA33.depositBalance
#print axioms MA.TaxA33.carryRestriction
#print axioms MA.TaxA33.splitDay
#print axioms MA.TaxA33.travelDilution
#print axioms MA.TaxA33.historicChoice
#print axioms MA.TaxA33.sharedDwelling
#print axioms MA.TaxA33.riskCategory
#print axioms MA.TaxA33.donorCap
#print axioms MA.TaxA33.partTimeEffect
#print axioms MA.TaxA33.mailedAtYearEnd
#print axioms MA.TaxA33.bogAnnual
#print axioms MA.TaxA33.commonBoundary
#print axioms MA.TaxA33.transactionNotSum
#print axioms MA.TaxA33.participantCap
#print axioms MA.TaxA33.unequalPeriods
#print axioms MA.TaxA33.changeBeforeLongstop
#print axioms MA.TaxA33.stackedPayments
#print axioms MA.TaxA33.allExemptReturn
#print axioms MA.TaxA33.indirectSupersession
#print axioms MA.TaxA33.oneDollarGap
#print axioms MA.TaxA33.formVersusPayment
#print axioms MA.TaxA33.repairCopy
#print axioms MA.TaxA33.individualThreshold
#print axioms MA.TaxA33.doubleCarry
