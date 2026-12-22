import Std
namespace MA.Insurance32

def riderBlock (operating guest : Bool) := operating || guest
def ownerSavings (household comparable operating guest : Bool) :=
  household && comparable && !riderBlock operating guest
-- https://www.mass.gov/doc/211-3pdf/download
--% m211-50 | 211 CMR 3.02(1)–(3) | 车主家庭成员符合可比小客车赔偿条件时，(3)保留路径与驾驶或乘客身份导致的(2)阻断不能同时出现 | 事故时身份，(2)仅指定计划与本人或家庭其他车辆保障，行人强制保障另计
theorem riderVersusOwner (h c o g : Bool) :
    ownerSavings h c o g = true → riderBlock o g = false := by
  simp [ownerSavings]

def formC (request arrives filed : Nat) := request ≤ arrives ∧ arrives ≤ filed ∧ filed ≤ arrives+30
-- https://www.mass.gov/doc/211-cmr-700-massachusetts-insurance-holding-company-system/download
--% m211-51 | 211 CMR 7.02(1)(b) | 自请求出具日计算的误判恰发生在超过发出后30日但仍在收件后30日内 | 获授权经营州书面索取Form C，限发出后收件再申报
theorem serviceLag (s r f : Nat) (h : s ≤ r) (k : r ≤ f) :
    formC s r f ∧ f > s+30 ↔ 30 < f-s ∧ f-r ≤ 30 := by
  unfold formC; omega

def domesticCargo (transit custody returning owned leased operated : Bool) :=
  (transit || custody || returning) && !(owned || leased || operated)
-- https://www.mass.gov/doc/21110pdf/download
--% m211-52 | 211 CMR 10.02(3)(a) | 即使寄售货物由他人保管且正在退回，寄售方无所有权却租赁场所亦被排除 | 仅美国国内合格寄售货物可保范围，不代替实际保单
theorem leasedPremises (operated : Bool) :
    domesticCargo false true true false true operated = false := by cases operated <;> decide

def proxyScope (holders control residual : Nat) :=
  holders ≥ 100 ∧ ¬ (9900 ≤ control ∧ residual < 500)
-- https://www.mass.gov/doc/211-cmr-1300-proxies-consents-and-authorizations-of-domestic-stock-insurers/download
--% m211-53 | 211 CMR 13.01 | 具百人登记股类的本州股份保险人即使受母公司控制99%以上，例外仍在剩余持有人达500时终止 | 控制按基点，登记人数非股数，SEC等效合规另核
theorem residualHolders (n c r : Nat) (h : 100 ≤ n) (g : c ≥ 9900) :
    proxyScope n c r ↔ 500 ≤ r := by unfold proxyScope; omega

def timelyObjection (filing rejection : Nat) := filing ≤ rejection ∧ rejection ≤ filing+30
-- https://www.mass.gov/doc/211-cmr-1500-statistical-plans/download
--% m211-54 | 211 CMR 15.05 | 相同否决日可晚于原计划的30日期限却仍及时阻断修订的视为符合 | 各自单独提交，否决对象另认定，不否定前瞻修改权
theorem amendedPlan (d : Nat) :
    ¬ timelyObjection d (d+31) ∧ timelyObjection (d+1) (d+31) := by
  unfold timelyObjection; omega

def petitionNotice (decision sent : Nat) (written : Bool) :=
  written = true ∧ decision ≤ sent ∧ sent ≤ decision+10
-- https://www.mass.gov/doc/211-cmr-1600-petitions-for-the-adoption-amendment-or-repeal-of-regulations/download
--% m211-55 | 211 CMR 16.02(2) | 申请收件20日后决定，再过10日书面发出处置通知仍满足本款，口头即日不满足 | 假定(1)提交合格，只计决定后通知，不推决定时限
theorem petitionTiming (received : Nat) :
    petitionNotice (received+20) (received+30) true ∧
    ¬ petitionNotice received received false := by simp [petitionNotice]

def requestedRBC (notice filingDate : Nat) := max (notice+15) filingDate
-- https://www.mass.gov/doc/211-cmr-2000-risk-based-capital-rbc-for-insurers/download
--% m211-56 | 211 CMR 20.02(1)(b) | 收通知后十五日与规定申报日取较迟者，相比仅按规定日期增加的天数等于15日终点超出量 | 本州保险人向获准经营且已书面索取州申报，规定日期为3月1日，州内申报另计
theorem laterDeadline (n d : Nat) :
    requestedRBC n d = d + ((n+15)-d) := by unfold requestedRBC; omega

def liability (people per annual : Nat) :=
  (100000*people ≤ per ∧ 250000*people ≤ annual) ∨
  (500000 ≤ per ∧ 1000000 ≤ annual)
-- https://www.mass.gov/doc/211-cmr-2400-limited-liability-companies-and-limited-liability-partnerships-minimum-amount-of/download
--% m211-58 | 211 CMR 24.04(1)–(2) | 每案50万全年100万美元的固定方案无论人数可达金额要求，人数至少5时若只按人头就会误拒 | 限适用LLP或LLC，人数已按持照者口径确认，保障内容及24.05另核
theorem fixedAlternative (n : Nat) :
    liability n 500000 1000000 ∧
    (¬ (100000*n ≤ 500000 ∧ 250000*n ≤ 1000000) ↔ 5 ≤ n) := by
  unfold liability; omega

def healthEvent (capital acl : Nat) (trend : Bool) :=
  (3*acl ≤ 2*capital ∧ capital < 2*acl) ∨
  (2*acl ≤ capital ∧ capital < 3*acl ∧ trend = true)
-- https://www.mass.gov/doc/211-cmr-2500-risk-based-capital-rbc-for-health-organizations/download
--% m211-59 | 211 CMR 25.01、25.03(1)(a) | 健康组织趋势测试只在资本达到授权控制额2倍但不足3倍时改变申报事件判断 | 按申报分支第二句作为附加触发，趋势事实外给，非调整报告或20章主体
theorem trendBand (a c : Nat) :
    (healthEvent c a true ∧ ¬ healthEvent c a false) ↔
    2*a ≤ c ∧ c < 3*a := by simp [healthEvent]; omega

def volume (premium holders assumed : Nat) (finding : Bool) :=
  premium < 1000000 ∧ holders < 1000 ∧ assumed < 1000000 ∧ finding = false
-- https://www.mass.gov/doc/211-cmr-2600-promulgated-2020/download
--% m211-60 | 211 CMR 26.03(2) | 本州直保金额及全国年末人数均在低量线下时，恰因承担再保达百万或主管特别认定而丧失该路径 | 2020文本，仅年度低量豁免，其他州等效审计另核
theorem assumedOverride (p h a : Nat) (s : Bool) (hp : p < 1000000) (hh : h < 1000) :
    ¬ volume p h a s ↔ a ≥ 1000000 ∨ s = true := by
  cases s <;> simp [volume,hp,hh]

def militarySales (door appointment onDuty : Bool) :=
  door || !appointment || onDuty
-- https://www.mass.gov/doc/211-cmr-2700-military-sales-practices/download
--% m211-61 | 211 CMR 27.05(1)(a)、(c) | 已预约且非逐门的当面寿险招揽仍可因明知在常规值勤时间招揽而触禁 | 对现役人员于军事设施内明知招揽，假设无27.03豁免
theorem scheduledSolicitation :
    militarySales false true true = true ∧ militarySales true true false = true := by decide

def illustratedExclusion (a b : Nat) := max a b ≤ 10000
-- https://www.mass.gov/doc/211-cmr-2800-life-insurance-illustrations/download
--% m211-62 | 211 CMR 28.03(4) | 两人保单各自演示死亡保障仅6000美元，合计超万仍能满足逐人不超万的排除 | 2006-09-01起出售，仅金额排除
theorem splitIllustration (x : Nat) (h : 5000 < x) (k : x ≤ 10000) :
    illustratedExclusion x x ∧ x+x > 10000 := by unfold illustratedExclusion; omega

def universalExempt (years premium reserve charge annual : Nat) :=
  years ≤ 5 ∧ reserve ≤ premium ∧ annual ≤ charge
-- https://www.mass.gov/doc/211-cmr-2900-valuation-of-life-insurance-policies/download
--% m211-63 | 211 CMR 29.03(1)(b) | 有五年次级保证且指定保费恰达准备金保费时，初始退保费低于第一年年化指定保费仍阻断本项豁免 | 2001起签发万能寿险已有次级保证，基准精算值外给
theorem surrenderCondition (p c a : Nat) :
    ¬ universalExempt 5 p p c a ↔ c < a := by simp [universalExempt]

def exposure (risk surplus : Nat) := 100*risk ≤ 2*surplus
-- https://www.mass.gov/doc/211-cmr-3000-reinsurance-of-property-and-casualty-risks-by-life-insurers/download
--% m211-64 | 211 CMR 30.07 | 错把含资本总盈余缩减为不含资本数额时，错误拒绝的风险区间为两基数各2%上限之间 | 寿险人单一财产或意外再保风险，非准入时未分配盈余额
theorem capitalIncluded (r base capital : Nat) :
    exposure r (base+capital) ∧ ¬ exposure r base ↔
    base < 50*r ∧ 50*r ≤ base+capital := by unfold exposure; omega

def summaryDisplay (separate : Bool) (deathA deathB : Nat) (grouped : Bool) :=
  separate = true ∨ (grouped = true ∧ deathA = deathB)
-- https://www.mass.gov/doc/211-cmr-3100-life-insurance-solicitation/download
--% m211-65 | 211 CMR 31.05(1)(b) | 同一类两名被保险人仅按类显示而不逐人列示时，死亡利益差异恰使合并路径失败 | 不通过演示营销的保单摘要，按类列表已标明，其他格式另核
theorem groupedBenefits (a b : Nat) :
    ¬ summaryDisplay false a b true ↔ a ≠ b := by simp [summaryDisplay]

def smoker1958 (date actual valuation : Nat) :=
  19850522 < date ∧ date < 19890101 ∧ valuation ≤ actual ∧ actual ≤ valuation+6
-- https://www.mass.gov/doc/211-cmr-3200-use-of-gender-blended-and-smokernonsmoker-mortality-tables/download
--% m211-66 | 211 CMR 32.06(1)(b) | 历史1958表替代路径的六岁下调例在1985年5月23日通过，前一日及1989年首日不通过，七岁下调也失败 | 合格女性寿险历史样本，有效日期输入，只比可选下调范围
theorem sixYearAge :
    smoker1958 19850523 40 34 ∧ ¬ smoker1958 19850522 40 34 ∧
    ¬ smoker1958 19890101 40 34 ∧ ¬ smoker1958 19850523 40 33 := by
  unfold smoker1958; omega

def loanTrigger (loanValue a b : Nat) := 4*(a+b) > loanValue
-- https://www.mass.gov/doc/211-cmr-3400-the-replacement-of-life-insurance-and-annuities/download
--% m211-67 | 211 CMR 34.02 Replacement (e) | 各笔均未超保单贷款值25%时仍可因借款计划合计触发，恰超过第一笔后剩余四分之一额度才触发 | 已拟购新寿险或年金、有因果且知道或应知，34.03豁免另查
theorem aggregateBorrowing (v a b : Nat) (h : 4*a ≤ v) (k : 4*b ≤ v) :
    ¬ loanTrigger v a 0 ∧ ¬ loanTrigger v b 0 ∧
    (loanTrigger v a b ↔ v-4*a < 4*b) := by unfold loanTrigger; omega

def disclosure (lawful authorization : Bool) := lawful && authorization
def requestTest (priorConsent fair : Bool) := priorConsent && fair
-- https://www.mass.gov/doc/211-cmr-3600-the-use-of-aids-related-information-for-life-and-health-insurance-and-informed/download
--% m211-68 | 211 CMR 36.03(1)–(3) | 已取得检测前知情书面同意且检测请求公平，仍不能从检测同意推出向他人披露授权 | 不推定检测同意涵盖特定披露，若同一表格已明示则另计，36.04完整合规另核
theorem separatePermissions (lawful : Bool) :
    requestTest true true = true ∧ disclosure lawful false = false := by cases lawful <;> decide

def attempts (age previous later : Nat) (failedBirth : Bool) :=
  later + (if failedBirth then previous else 0) ≥ if age ≤ 35 then 12 else 6
-- https://www.mass.gov/doc/211-37-infertility-benefits/download
--% m211-69 | 211 CMR 37.03 | 年龄恰35与36的等待标准差异精确落在累计六个月至不足十二个月，未能活产前尝试期计入 | 仅保险定义，固定年龄观察，以整月计，不累计妊娠时间，非临床结论
theorem creditedMonths (prior later : Nat) :
    (¬ attempts 35 prior later true ∧ attempts 36 prior later true) ↔
    6 ≤ prior+later ∧ prior+later < 12 := by simp [attempts]; omega

def excludedExcess (charge bidA bidB : Nat) := charge - max bidA bidB
-- https://www.mass.gov/doc/211-cmr-3800-coordination-of-benefits-cob/download
--% m211-70 | 211 CMR 38.02 Allowable Expense(f)3 | 全部采用协商价的两个计划，按低价而非高价计算超额，恰在请求金额超过低价且两价不同才高估排除额 | 仅此排除段，未推剩余全赔，不含混合报销制度
theorem highestFee (a b c : Nat) (h : a ≤ b) :
    c-a > excludedExcess c a b ↔ a < b ∧ a < c := by unfold excludedExcess; omega

inductive Table where | iar | unprojected deriving DecidableEq
def post2016 (contingent listedSettlement : Bool) : Table :=
  if contingent && listedSettlement then .unprojected else .iar
-- https://www.mass.gov/doc/211-39pdf/download
--% m211-71 | 211 CMR 39.03(4)–(5) | 2016起个人人寿或有年金为侵权和解定期给付融资，适用无投影1983表；仅和解用途而无人寿或有条件不能触发该例外 | 只比较2016起签发的个人年金，其他列明和解类型外给
theorem settlementOverride (life : Bool) :
    post2016 life true = .unprojected ↔ life = true := by cases life <;> decide

def marketingDefect (refers clear application : Bool) := refers && !(clear && application)
-- https://www.mass.gov/doc/211-40pdf-marketing-of-insured-health-plans-section-4001/download
--% m211-72 | 211 CMR 40.07(1)(c) | 以住院为给付条件且宣传提到保费时，已显著披露计费基础仍须在申请书上披露 | 限宣传所及给付、费用或风险，实际成本及住院长度依产品判定
theorem applicationRequired (app : Bool) :
    marketingDefect true true app = true ↔ app = false := by cases app <;> decide

def indemnityCarve (daily adjusted : Nat) (independent uncoordinated : Bool) :=
  daily ≤ adjusted ∧ independent = true ∧ uncoordinated = true
-- https://www.mass.gov/doc/211-cmr-4100-nongroup-health-insurance-rate-and-policy-form-filings-review-and-hearing-procedures-under-mgl-c-176m/download
--% m211-73 | 211 CMR 41.02 Health Plan (e) | 若年度调整上限高于基准500美元，沿用原数仅在日给付超500而未超调整上限时漏掉住院定额排除 | 假定独立且不协调、符合175章及受款人要求，金额按整美元，调整数外给
theorem indexedDaily (d cap : Nat) (h : 500 < cap) :
    (indemnityCarve d cap true true ∧ ¬ indemnityCarve d 500 true true) ↔
    500 < d ∧ d ≤ cap ∧ 500 < cap := by simp [indemnityCarve]; omega

def recurringPresumed (gapMonths : Nat) := gapMonths ≤ 6
def lookPresumed (days : Nat) := 10 ≤ days
-- https://www.mass.gov/doc/211-cmr-4200-the-form-and-contents-of-individual-accident-and-sickness-insurance/download
--% m211-74 | 211 CMR 42.05(1)(d)–(e) | 再次住院间隔最长六月与交付起审阅期最短十日方向相反，延长两者一天或一月仅前者失去明列合规依据 | 分别增加整月和整日，丧失安全港不直接断违法
theorem oppositeLimits :
    recurringPresumed 6 ∧ lookPresumed 10 ∧ ¬ recurringPresumed 7 ∧ lookPresumed 11 := by
  unfold recurringPresumed lookPresumed; omega

def stockPresume (p : Nat) (rebutted : Bool) := 1000 ≤ p ∧ rebutted = false
def charityPresume (rights directors : Nat) (rebutted : Bool) :=
  (rights > 1000 ∨ directors > 1000) ∧ rebutted = false
-- https://www.mass.gov/doc/211-cmr-4300/download
--% m211-75 | 211 CMR 43.02 Control | 表决证券与第180章非营利会员权利按相同比例且未反驳时，若董事任免未过线，两推定不同恰在10% | 基点计，比较不同主体的特定推定，不认定实际控制
theorem controlEquality (p d : Nat) (h : d ≤ 1000) :
    stockPresume p false ∧ ¬ charityPresume p d false ↔ p = 1000 := by
  simp [stockPresume,charityPresume]; omega

def publicBids (deadline opening notice : Nat) :=
  deadline ≤ opening ∧ opening ≤ deadline+30 ∧ opening ≤ notice ∧ notice ≤ opening+3
-- https://www.mass.gov/doc/211-44-confidentiality-of-bids-submitted-for-restricted-pharmacy-network-contracts/download
--% m211-76 | 211 CMR 44.06 | 书面告知相对截止日可至第33日，但恰在第33日合规要求此前第30日开标 | 1994年底后适用招标，排除44.02(2)，预先指定及保密等另核
theorem lastNotice (d o : Nat) : publicBids d o (d+33) ↔ o = d+30 := by
  unfold publicBids; omega

def producerCents (p : Nat) :=
  9 * min p 1000 + 5 * min (p-1000) 4000 + 4 * min (p-5000) 95000 + 3 * (p-100000)
-- https://www.mass.gov/doc/211-45-establishment-of-service-fee-to-insurance-producers-assisting-employers-in-obtaining-workers-compensation-insurance/download
--% m211-77 | 211 CMR 45.04 | 标准保费十万美元及以上，按累进费率所得服务费比统一3%恒多1090美元 | 适格工伤保险指定代理人，整美元保费，结果按美分
theorem upperPremium (p : Nat) (h : 100000 ≤ p) :
    producerCents p = 3*p + 109000 := by unfold producerCents; omega

def laterEducation (all ethics : Nat) := 45 ≤ all ∧ 3 ≤ ethics
-- https://www.mass.gov/doc/21150pdf/download
--% m211-78 | 211 CMR 50.04 | 首次续证后总课时45以上仍可能因伦理课不足三小时不合格，逐险种一小时只是鼓励 | 适用持照人单个36月期，伦理课已含总数，只算认可课程
theorem ethicsShortfall (all ethics : Nat) (h : 45 ≤ all) :
    ¬ laterEducation all ethics ↔ ethics < 3 := by unfold laterEducation; omega

def externalVisit (initial qualified represented : Bool) :=
  !initial || (qualified && !represented)
-- https://www.mass.gov/doc/211-cmr-5100-preferred-provider-health-plans-and-workers-compensation-preferred-provider/download
--% m211-79 | 211 CMR 51.04(3)(i) | 持证网络外提供者在网络内已有对应专科时，首次与随后预约的免负担告知会有差异 | 工伤可赔且后续符合152章30节，仅核年度雇员材料告知内容
theorem initialNetwork (represented : Bool) :
    externalVisit true true represented ≠ externalVisit false true represented ↔
      represented = true := by cases represented <;> decide

def complaint (timelySatisfied adverse internalProcess : Bool) :=
  !timelySatisfied || adverse || !internalProcess
-- https://www.mass.gov/doc/211-cmr-5200-managed-care-consumer-protections-and-accreditation-of-carriers/download
--% m211-80 | 211 CMR 52.02 Complaint | 即使三个工作日内解释或解决获满意，不利决定事项或无内部问询程序仍进入投诉定义 | 假设参保人或代表的适格问询，非处理期限裁判
theorem earlyComplaint (adverse internal : Bool) :
    complaint true adverse internal = true ↔ adverse = true ∨ internal = false := by
  cases adverse <;> cases internal <;> decide

def revision (receive request hearing finish refile : Nat) :=
  receive ≤ request ∧ request ≤ receive+10 ∧ request ≤ hearing ∧
  hearing ≤ request+30 ∧ hearing ≤ finish ∧ finish ≤ refile ∧ refile ≤ finish+30
-- https://www.mass.gov/doc/211-cmr-5400-procedure-for-surrender-and-non-renewal-of-licenses-by-insurers-authorized-to-write-motor-vehicle-insurance/download
--% m211-81 | 211 CMR 54.05(7) | 申请人要求听证时，若请求当日收到且听证当日结束，修订撤出计划最晚为收决定后70日；多日听证可突破 | 退出含车险许可，限决定要求修改且已选择上诉，算日期上界，听证举行与结束分开
theorem hearingDuration (d r h f : Nat) :
    (revision d r h h f → f ≤ d+70) ∧ revision d (d+10) (d+40) (d+41) (d+71) := by
  unfold revision; omega

def chronic (activities days : Nat) (analogous supervision certified : Bool) :=
  ((2 ≤ activities ∧ 90 ≤ days) ∨ analogous = true ∨ supervision = true) ∧ certified = true
-- https://www.mass.gov/doc/211-cmr-5500-disclosure-requirements-for-life-insurance-policies-with-accelerated-benefit-provisions-and-annuity-contracts/download
--% m211-82 | 211 CMR 55.04 Chronic Illness | 即使两项活动障碍达90日，缺过去十二个月内执业人员证明仍不成立，严重认知监督路径亦如此 | 只作保险定义，功能依赖及替代路径事实外给，未推保险金
theorem certificationApplies (a d : Nat) (s u : Bool) :
    ¬ chronic a d s u false ∧ chronic 2 90 false false true := by simp [chronic]

def continues (goodCause differentOrder laterSuspension : Bool) :=
  !(goodCause && differentOrder) && !laterSuspension
-- https://www.mass.gov/doc/211-cmr-56/download
--% m211-83 | 211 CMR 56.04(4) | 单纯启动撤销程序不足暂停，须区分正当理由另令和其后实际暂停 | 已批准且无其他终止原因，只测程序启动的效果
theorem institutionOnly (cause order : Bool) :
    continues cause order false = false ↔ cause = true ∧ order = true := by
  cases cause <;> cases order <;> decide

def mixedTables (differentRates separateNet separateBase : Bool) :=
  (!separateNet && !separateBase) || (differentRates && separateNet)
-- https://www.mass.gov/doc/211-57-recognition-of-the-2001-cso-mortality-table-for-use-in-determining-minimum-reserve-liabilities-and-non-forfeiture-benefits/download
--% m211-84 | 211 CMR 57.05(1)–(2) | 将估值净保费和追加准备金按吸烟分表、基本准备金等用综合表，取决于保费是否分档，反向组合未列 | 限该条三种明列组合，其余价值项目随基本准备金，非其他法规穷尽性判断
theorem directedMix (rates : Bool) :
    (mixedTables rates true false = true ↔ rates = true) ∧
    mixedTables rates false true = false := by cases rates <;> decide

def preferred (year share : Nat) (consent extra : Bool) :=
  share ≥ 2000 ∧ (2007 ≤ year ∨ (2004 ≤ year ∧ year < 2007 ∧ consent = true ∧ extra = true))
-- https://www.mass.gov/doc/211-cmr-5800-permitting-the-recognition-of-preferred-mortality-tables-for-use-in-determining/download
--% m211-85 | 211 CMR 58.04 | 2006与2007签发的特定表替换路径出现门槛差异恰因比例至少20%且早期同意或特别条件未满足 | 基点计，同一计划其余条件通过，特别条件为58.05(4)，未将住所州同意当当然同意
theorem priorIssue (p : Nat) (c e : Bool) :
    preferred 2007 p c e ∧ ¬ preferred 2006 p c e ↔
      2000 ≤ p ∧ (c = false ∨ e = false) := by
  cases c <;> cases e <;> simp [preferred]

def keep130 (subject59 conflicts : Bool) := !(subject59 && conflicts)
-- https://www.mass.gov/doc/211-cmr-5900-final-for-website/download
--% m211-86 | 211 CMR 59.02 | 同一合格再保条约一项有直接冲突，59章优先仅及该项，另一兼容项的130章要求保留 | 假设两章适用且无59.03豁免，直接冲突外给，未发现具体条文冲突
theorem limitedPriority :
    keep130 true true = false ∧ keep130 true false = true ∧ keep130 false true = true := by decide

def lifetime (dailyA dailyB amount : Nat) := 730*max dailyA dailyB ≤ amount
-- https://www.mass.gov/doc/211-65-long-term-care-insurance/download
--% m211-87 | 211 CMR 65.05(2)(b)2–3 | 个人长期护理保单用终身金额替代期间时，仅按较低日上限乘730必不达标，恰当且仅当另一日上限更高 | 2005-02-25后本州发售，两项服务同币种，限金额下限，等待期与给付条件另核
theorem highDaily (a b : Nat) :
    ¬ lifetime a b (730*a) ↔ a < b := by unfold lifetime; omega

def carryover (lost now finish : Nat) (exception : Bool) :=
  lost ≤ now ∧ now ≤ finish ∧ exception = false
-- https://www.mass.gov/doc/211-cmr-6600-small-group-health-insurance/download
--% m211-88 | 211 CMR 66.03 Eligible Small Business | 小企业在费率期间中途失格，未另有规定时仍适用至期末当日，翌日不再由该延续句支持 | 原资格成立且失格已核，期间结束为最后覆盖日，不推保单终止
theorem periodTail (loss finish : Nat) (h : loss ≤ finish) :
    carryover loss finish finish false ∧ ¬ carryover loss (finish+1) finish false ∧
    ¬ carryover loss finish finish true := by simp [carryover,h]

end MA.Insurance32
#print axioms MA.Insurance32.riderVersusOwner
#print axioms MA.Insurance32.serviceLag
#print axioms MA.Insurance32.leasedPremises
#print axioms MA.Insurance32.residualHolders
#print axioms MA.Insurance32.amendedPlan
#print axioms MA.Insurance32.petitionTiming
#print axioms MA.Insurance32.laterDeadline
#print axioms MA.Insurance32.fixedAlternative
#print axioms MA.Insurance32.trendBand
#print axioms MA.Insurance32.assumedOverride
#print axioms MA.Insurance32.scheduledSolicitation
#print axioms MA.Insurance32.splitIllustration
#print axioms MA.Insurance32.surrenderCondition
#print axioms MA.Insurance32.capitalIncluded
#print axioms MA.Insurance32.groupedBenefits
#print axioms MA.Insurance32.sixYearAge
#print axioms MA.Insurance32.aggregateBorrowing
#print axioms MA.Insurance32.separatePermissions
#print axioms MA.Insurance32.creditedMonths
#print axioms MA.Insurance32.highestFee
#print axioms MA.Insurance32.settlementOverride
#print axioms MA.Insurance32.applicationRequired
#print axioms MA.Insurance32.indexedDaily
#print axioms MA.Insurance32.oppositeLimits
#print axioms MA.Insurance32.controlEquality
#print axioms MA.Insurance32.lastNotice
#print axioms MA.Insurance32.upperPremium
#print axioms MA.Insurance32.ethicsShortfall
#print axioms MA.Insurance32.initialNetwork
#print axioms MA.Insurance32.earlyComplaint
#print axioms MA.Insurance32.hearingDuration
#print axioms MA.Insurance32.certificationApplies
#print axioms MA.Insurance32.institutionOnly
#print axioms MA.Insurance32.directedMix
#print axioms MA.Insurance32.priorIssue
#print axioms MA.Insurance32.limitedPriority
#print axioms MA.Insurance32.highDaily
#print axioms MA.Insurance32.periodTail
