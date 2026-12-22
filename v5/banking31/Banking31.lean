import Std
namespace MA.Banking31

/- Keep each state condition separate from any imported federal determination. -/
def callGate (priorCalls : Nat) (daysSinceConversation : Option Nat) :=
  priorCalls + 1 ≤ 2 ∧ ∀ d, daysSinceConversation = some d → 7 < d
-- https://www.mass.gov/doc/conduct-of-the-business-of-debt-collectors-student-loan-servicers-and-third-party-loan-servicers/download
--% m209-51-77 | 209 CMR 18.14 | 七日内此前只拨过一次仍可能不得再拨，前次在六日前谈过同一债务即为反例 | 同一消费者同一债务，假定通话日起后七天，不裁联邦规则、同日或未接通争议
theorem conversationOverridesCount :
    callGate 1 none ∧ ¬ callGate 1 (some 6) ∧ ¬ callGate 2 none := by
  simp [callGate]

def salesWorth (afterCosts : Int) (renewal waiver : Bool) :=
  afterCosts ≥ 20000 ∨ (renewal = true ∧ waiver = true)
def smallLoanWorth (afterCosts : Int) := afterCosts ≥ 75000
-- https://www.mass.gov/doc/209-cmr-2000-small-loans-sales-finance-companies-and-insurance-premium-finance-companies-1/download
--% m209-52-76 | 209 CMR 20.03(2)(a)1–2 | 不豁免时，费用付清后达255B门槛却未达小贷门槛的差异区间为2万至不足7.5万美元，续期且获豁免才向下扩大 | 限净值子条件，续期不自动豁免，保证金和财务证明另核
theorem differentLicenses (w : Int) (r g : Bool) :
    (salesWorth w r g ∧ ¬ smallLoanWorth w) ↔
    (20000 ≤ w ∧ w < 75000) ∨ (w < 20000 ∧ r = true ∧ g = true) := by
  cases r <;> cases g <;> simp [salesWorth, smallLoanWorth] <;> omega

def refinanceNotice (rightToTwo extraCharge signedReceipt : Bool) (notice refi : Nat) :=
  rightToTwo = true ∧ extraCharge = true ∧ signedReceipt = true ∧ notice < refi
-- https://www.mass.gov/doc/209-cmr-2600-small-loans-regulatory-board-1/download
--% m209-53-76 | 209 CMR 26.01(1)(b) | 原利率存量贷款按命令提息再融资，已事先书面披露分别借款权及合并增费仍缺借款人书面收悉则本项未过 | 仅11/18/94文件原文，限受规制且贷款不超6000美元，不据以断现行利率
theorem signedReceiptRequired (n r : Nat) (h : n < r) :
    refinanceNotice true true true n r ∧ ¬ refinanceNotice true true false n r := by
  simp [refinanceNotice,h]

def feeAllowed (priorInTwelve : Nat) (newFee : Nat) :=
  newFee = 0 ∨ (priorInTwelve = 0 ∧ newFee = 2000)
--% m209-53-76 | 209 CMR 26.01(1)(a) | 在跨年仍落入连续十二个月的一对贷款中，上月已收一次行政费，次月不能因跨年再收20美元 | 1994文件，借款人及适用贷款相同，金额用分，仅比较不收与列明金额
theorem rollingYear :
    feeAllowed 0 2000 ∧ ¬ feeAllowed 1 2000 ∧ feeAllowed 1 0 := by
  simp [feeAllowed]

def terminal (fed permanentID alwaysOpen free : Bool) :=
  fed && permanentID && alwaysOpen && free
-- https://www.mass.gov/doc/209-cmr-3100-electronic-fund-transfers-and-establishment-and-operation-of-electronic-branches-0/download
--% m209-54-76 | 209 CMR 31.09 | 已满足联邦收据项和永久审计编号要求，有电话仍可能因非全天或非免费而失败 | 仅所列电子终端收据，12 CFR 1005.9判定外给，未核生效日期
theorem receiptGap (openAll free : Bool) :
    terminal true true openAll free = false ↔ openAll = false ∨ free = false := by
  cases openAll <;> cases free <;> decide

def forfeiture (base charges : Nat) (failed alreadyForfeited derivativeTotal : Bool) :=
  if failed && !alreadyForfeited && !derivativeTotal then min 5000 (base + charges) else 0
-- https://www.mass.gov/doc/209-cmr-3200-truth-in-lending-1/download
--% m209-55-77 | 209 CMR 32.13 | 两项独立争议合计超50美元且每项均正时，逐项封顶额严格高于整单封顶额，纯衍生合计错误不另累加 | 以美分计，假定债权人程序违规，不要求确有错账，不涉及其他法定救济
theorem perItemCap (a b : Nat) (h : 0 < a) (j : 0 < b) :
    (forfeiture a 0 true false false + forfeiture b 0 true false false >
      min 5000 (a+b) ↔ 5000 < a+b) ∧
    forfeiture (a+b) 0 true false true = 0 ∧ forfeiture a 0 true true false = 0 := by
  simp [forfeiture]; omega

def boardThreshold (all yes : Nat) := 3*yes ≥ 2*all
-- https://www.mass.gov/doc/209-cmr-33-conversion-by-co-operative-banks-and-savings-banks-from-mutual-to-stock-form/download
--% m209-56-76 | 209 CMR 33.04(1)(a) | 已按到会人数取得三分之二时，缺席票数的两倍超过赞成票加权余量恰使全体门槛失败 | 1998年更正页，假定全体人数已确定，会议记录证明及审批另核
theorem absenteeMargin (present absent yes : Nat) (h : boardThreshold present yes) :
    ¬ boardThreshold (present + absent) yes ↔
    2 * absent > 3 * yes - 2 * present := by
  unfold boardThreshold at *; omega

def premiumAPR (first : Bool) (apr benchmark : Int) :=
  apr - benchmark > if first then 800 else 900
-- https://www.mass.gov/doc/209-cmr-4000-unfair-and-deceptive-acts-and-practices-in-consumer-transactions/download
--% m209-57-77 | 209 CMR 40.02 高成本住房贷款(a)1、(b) | 固定利率下只有利差大于800且不超过900基点时第一顺位通过高成本利率测试而次顺位未过 | 自住房担保消费贷款，基准已按申请前月15日同期限国债确定，排除反向抵押与无担保开放信贷，其他触发另核
theorem lienSpread (a t : Int) :
    premiumAPR true a t ∧ ¬ premiumAPR false a t ↔
      t + 800 < a ∧ a ≤ t + 900 := by
  simp [premiumAPR]; omega

def processorException (sole contractor employee qualifiedEmployer : Bool) :=
  sole && !contractor && !(employee && qualifiedEmployer)
-- https://www.mass.gov/doc/209-cmr-4100-the-licensing-of-mortgage-loan-originators-1/download
--% m209-58-76 | 209 CMR 41.03(5) | 本人仅从事处理或承销且不是独立承包人仍可能因受雇于提供该类服务的独立承包人而失去本项豁免 | 只断第5项，不推出须持照或排除其他豁免
theorem payrollException (employee qualified : Bool) :
    processorException true false employee qualified = false ↔
    employee = true ∧ qualified = true := by
  cases employee <;> cases qualified <;> decide

def deMinimis (own related : Nat) := own + related < 5
-- https://www.mass.gov/doc/209-cmr-4200-the-licensing-of-mortgage-lenders-and-mortgage-brokers-3/download
--% m209-59-76 | 209 CMR 42.02A(3) | 贷款人单独不足五笔而丧失本项豁免的窗口，恰需并入至少五减本身笔数的受共同多数控制交易 | 单个连续十二月窗口，笔数去重，其他期间另核，不类推经纪人
theorem combinedCount (own linked : Nat) (h : own < 5) :
    deMinimis own 0 ∧ (¬ deMinimis own linked ↔ 5-own ≤ linked) := by
  unfold deMinimis; omega

def scheduledCPA (assets yearsSince : Nat) :=
  50000000 < assets ∨ (5000000 ≤ assets ∧ assets ≤ 50000000 ∧ 3 ≤ yearsSince)
def opinion (annualDone metRequirements persistentSerious : Bool) :=
  !annualDone || !metRequirements || persistentSerious
-- https://www.mass.gov/doc/209-cmr-4300-audit-and-security-requirements-for-credit-unions-0/download
--% m209-60-76 | 209 CMR 43.05(1)(b)、43.06 | 中档资产信用社刚于前年由独立会计师审计且本年度常规已达标，严重持续账簿缺陷仍可单独触发当年意见审计 | 严格在500万至5000万之间，避免端点歧义，缺陷已超过合理期限，由外部认定
theorem specialAudit (a : Nat) (lo : 5000000 < a) (hi : a < 50000000) :
    ¬ scheduledCPA a 2 ∧ opinion true true true = true ∧ opinion true true false = false := by
  simp [scheduledCPA,opinion]; omega

/- Denominator 200 keeps half-percentage increments exact. -/
def scaledFloor (assets : Nat) :=
  max (200*100000) (6 * min assets 100000000 +
    4 * min (assets-100000000) 900000000 + (assets-1000000000))
-- https://www.mass.gov/doc/209-cmr-4400-the-licensing-and-regulation-of-money-transmitters/download
--% m209-61-76 | 209 CMR 44.04(2)(a)1 | 资产逾十亿美元，精确净值门槛为2100万美元加超额的0.5%，不将最低档边际率乘总资产 | 无因正当理由部分或全部豁免，输入美元，输出按美元乘200保留有理精度，另须合规报表
theorem lastBracket (a : Nat) (h : a ≥ 1000000000) :
    scaledFloor a = 200*21000000 + (a-1000000000) ∧ a < scaledFloor a := by
  unfold scaledFloor; omega

--% m209-61-76 | 209 CMR 44.04(2)(a)1 | 首档整数美元资产的固定十万下限最后主导点为3333333，下一美元起比例更高 | 未获豁免且资产不超过1亿，未作会计取整
theorem fundingKink (a : Nat) (h : a ≤ 100000000) :
    scaledFloor a = 200*100000 ↔ a ≤ 3333333 := by
  have h' : a ≤ 1000000000 := by omega
  simp only [scaledFloor, Nat.min_eq_left h, Nat.sub_eq_zero_of_le h, Nat.sub_eq_zero_of_le h']
  omega

/- Dates measured from the same filing on a business-day axis. -/
def notice45 (toDivision toCommissioner : Nat) :=
  toDivision ≤ 1 ∧ toCommissioner ≤ 10
-- https://www.mass.gov/doc/209-cmr-4500-the-licensing-and-regulation-of-check-cashers-0/download
--% m209-62-76 | 209 CMR 45.11(1)(d) | 集体诉讼拟议和解备案后，若同一次书面通知同时送达两个列明对象，则仅满足十日句而未满足一日句恰在第2到第10工作日 | 以同一起点测试两项并行义务和例外读法，限代表消费者且与营业实质相关的诉讼
theorem twoClocks (d : Nat) :
    d ≤ 10 ∧ ¬ notice45 d d ↔ 2 ≤ d ∧ d ≤ 10 := by
  unfold notice45; omega

--% m209-62-76 | 209 CMR 45.11(1)(d) | 同时适用两项时一日内报Division而第十日报Commissioner可同时满足，次序互换则不满足 | 两收件记录分立，假定工作日起算和备案事件同一，不认定必须重复报送
theorem distinctRecipients : notice45 1 10 ∧ ¬ notice45 10 1 := by
  unfold notice45; omega

def small (upper y1 y2 : Nat) := y1 < upper ∨ y2 < upper
def intermediate (lo hi y1 y2 : Nat) :=
  small hi y1 y2 ∧ lo ≤ y1 ∧ lo ≤ y2
def lendingRoute (now before : Prop) := ¬ now ∨ ¬ before
def expandedRoute (now before : Prop) := now ∨ before
-- https://www.mass.gov/doc/209-cmr-4600-community-reinvestment-0/download
--% m209-63-99 | 209 CMR 46.26(1)(a)–(b) | 在小型机构前提下，按两处正文或字直读，两种测试描述同时命中恰在本年和上年中间小型身份不同 | 限§46.21(1)(c)适用且未另选的非信用社，未把(a)标题金额另作硬门槛，额外社区发展测试可与放贷测试共存
theorem transitionOverlap (curr prev : Prop) :
    lendingRoute curr prev ∧ expandedRoute curr prev ↔ ¬ (curr ↔ prev) := by
  unfold lendingRoute expandedRoute
  by_cases h : curr <;> by_cases j : prev <;> simp [h,j]

--% m209-63-99 | 209 CMR 46.12、46.26(1) | 以连续三个年末为观测点，最早一年不足旧下界、中间一年在两年共同范围、最近一年超过新上界，仍可从非中间小型进入中间小型并触发双描述 | 年度调整门槛外给，使用低于上界任一年和不低于下界两年，限未另选的非信用社
theorem entryWitness (prevLow prevHigh low high x y z : Nat)
    (h : x < prevLow ∧ prevLow ≤ y ∧ y < prevHigh ∧ low ≤ y ∧ y < high ∧ high < z) :
    small prevHigh x y ∧ ¬ intermediate prevLow prevHigh x y ∧
    intermediate low high y z ∧
    lendingRoute (intermediate low high y z) (intermediate prevLow prevHigh x y) ∧
    expandedRoute (intermediate low high y z) (intermediate prevLow prevHigh x y) := by
  unfold lendingRoute expandedRoute intermediate small; omega

def smallStandards (previous current validOtherChoice : Bool) :=
  (previous || current) && !validOtherChoice
def ordinaryElection (elects collects reports : Bool) :=
  elects && collects && reports
--% m209-63-99 | 209 CMR 46.21(1)(c) | 上年为小型而本年退出，若只作普通标准选择，收集却未报告数据仍不能靠该选择排除小型标准 | 非信用社，未选批发和战略计划路线，假定其他选举要求已满足
theorem reportingGate (r : Bool) :
    smallStandards true false (ordinaryElection true true r) = true ↔
    r = false := by cases r <;> decide

def studentMinimum (paid assigned : Nat) (override : Bool) : Option Nat :=
  if override then none else some (min paid assigned + 2)
-- https://www.mass.gov/doc/209-cmr-4800-licensee-record-keeping-2/download
--% m209-64-78 | 209 CMR 48.03 | 学贷若先转让后最终偿清，误用较迟日期会将本条常规保存终点推迟两事件间隔，联邦规定另有要求时不输出本地日期 | 同月同日的周年坐标，持续两年，另核其他法律与教育部长合同，不视作销毁许可
theorem earlierEvent (p a : Nat) (h : a < p) :
    studentMinimum p a false = some (a+2) ∧
    (p+2)-(a+2) = p-a ∧ studentMinimum p a true = none := by
  simp [studentMinimum,Nat.min_eq_right (Nat.le_of_lt h)]

def referral (times : Nat) (nominal fixed outcomeLinked discusses : Bool) :=
  discusses = false ∧ (times = 0 ∨
    (times = 1 ∧ nominal = true ∧ fixed = true ∧ outcomeLinked = false))
-- https://www.mass.gov/doc/209-cmr-4900-insurance-sales-for-banks-credit-unions-and-lenders-0/download
--% m209-65-79 | 209 CMR 49.06(3) | 一次固定小额转介报酬仍须不取决于成交，且转介合格不能补救讨论具体保单条件 | 例行存款区未持证收存款人员，客户主动求购且转介给有证人士，限该修订文件
theorem referralIndependence (linked discussion : Bool) :
    referral 1 true true linked discussion ↔
      linked = false ∧ discussion = false := by
  cases linked <;> cases discussion <;> simp [referral]

def activityNotice (filed intended actual : Nat) (waiver : Bool) (clearance : Option Nat) :=
  filed ≤ intended ∧ (filed + 30 ≤ intended ∨ waiver = true) ∧
  ∃ t, clearance = some t ∧ filed ≤ t ∧ t < actual
-- https://www.mass.gov/doc/209-cmr-5000-parity-with-federal-credit-unions-effective-12192025-1/download
--% m209-66-76 | 209 CMR 50.06(1)–(3) | 不足三十日而已获剩余期豁免，仍须开办前书面不反对，开办同时或无答复均不通过 | 限已具资格且书面材料完整的列举活动，计划日即实施日，豁免已实际授予
theorem waivedNotSilent (d : Nat) :
    activityNotice d (d+15) (d+15) true (some (d+14)) ∧
    ¬ activityNotice d (d+15) (d+15) true (some (d+15)) ∧
    ¬ activityNotice d (d+15) (d+15) true none ∧
    ¬ activityNotice d (d+15) (d+15) false (some (d+14)) := by
  simp [activityNotice]

def mixedExcluded (oldAge otherAge : Nat) := oldAge > 60 ∧ otherAge ≤ 60
def forbiddenRefi (oldAge otherAge : Nat) (knowing inInterest : Bool) :=
  ¬ mixedExcluded oldAge otherAge ∧ oldAge ≤ 60 ∧ knowing = true ∧ inInterest = false
-- https://www.mass.gov/doc/209-cmr-5300-determination-and-documentation-of-borrowers-interest/download
--% m209-67-76 | 209 CMR 53.02、53.03 | 借款人同时清偿近期其他债务，在明知且不利时，原房贷61个月适用混合用途排除，而59个月仍触发禁止 | 以收到申请时完整月龄，均为合格房贷且不适用其他利益路径，避开60个月端点
theorem oldHomeLoan (d : Nat) (h : d < 60) :
    mixedExcluded 61 d ∧ ¬ forbiddenRefi 61 d true false ∧
    ¬ mixedExcluded 59 d ∧ forbiddenRefi 59 d true false := by
  simp [mixedExcluded,forbiddenRefi]; omega

def lender54 (licensed : Bool) (reportable : Nat) := licensed = true ∧ 50 ≤ reportable
def serviceExempt (total : Nat) := total < 100
-- https://www.mass.gov/doc/209-cmr-5400-mortgage-lender-community-investment-0/download
--% m209-68-99 | 209 CMR 54.12、54.23(1) | 上年可报告房贷与州内总房贷分列，按可报告笔数误判服务测试豁免恰在50至99笔且总数至少百笔 | 仅持照、两数同一上年与州且可报告数不超总数，假定服务测试使用全部州内住房抵押贷款
theorem volumeMismatch (r t : Nat) (h : r ≤ t) :
    lender54 true r ∧ ¬ (serviceExempt r ↔ serviceExempt t) ↔
      50 ≤ r ∧ r < 100 ∧ 100 ≤ t := by
  simp [lender54, serviceExempt]; omega

def optIn (counsel cert form returned commit : Nat) :=
  counsel < form ∧ cert < form ∧ form ≤ returned ∧ returned < commit
def revocable (written : Bool) (notice close : Nat) :=
  written = true ∧ notice < close
-- https://www.mass.gov/doc/209-cmr-5500-reverse-mortgage-loans-0/download
--% m209-69-77 | 209 CMR 55.03(1)(b)–(e)、55.04(1) | 书面承诺发出后至成交前仍有书面撤回并取回支付给抵押权人全部费用的窗口，成交时才通知不在其中 | 假定咨询、书证、表单与签回顺序合格，时点非整天，退款不含支付其他人的金额
theorem afterCommitment (t close : Nat) (h : t+5 < close) :
    optIn t (t+1) (t+2) (t+3) (t+4) ∧
    revocable true (t+5) close ∧ ¬ revocable true close close := by
  simp [optIn,revocable,h]

def certain (programA programB unresolved other : Bool) (ltv dti combined : Nat) :=
  programA = false ∧ programB = false ∧
  (unresolved = true ∨ other = true ∨ (9000 ≤ ltv ∧ 3800 < dti) ∨ 9500 < combined)
-- https://www.mass.gov/doc/209-cmr-5600-foreclosure-prevention-options/download
--% m209-70-76 | 209 CMR 56.02 Certain Mortgage Loan (f)–(g) | 贷款价值比90%且债务收入比恰38%、综合比恰95%均不足以单独命中，但尽合理调查仍无法判别其他特征时纳入，两个计划除外 | 自住自然人个人等目的合格抵押贷款，基点计，综合比针对组合交易，其他特征无已知命中
theorem unresolvedBoundary (a b unknown : Bool) :
    certain a b unknown false 9000 3800 9500 ↔
    a = false ∧ b = false ∧ unknown = true := by
  simp [certain]

def requiredFlood (principal amount deductible : Nat) (contents : Bool) :=
  amount ≤ principal ∧ contents = false ∧ 5000 ≤ deductible
-- https://www.mass.gov/doc/209-cmr-5700-flood-insurance-0/download
--% m209-71-76 | 209 CMR 57.03(1)–(2) | 续期按请求调至期初本金后，若仍强制内容物保障或低于5000美元免赔额，本条其他禁止项仍未消除 | 限单一普通住宅抵押贷款及被要求的保障，不处理多顺位、信用额度或自愿购买
theorem reductionNotEnough (balance d : Nat) (contents : Bool) :
    ¬ requiredFlood balance balance d contents ↔ contents = true ∨ d < 5000 := by
  cases contents <;> simp [requiredFlood]

inductive Filing where | notice | application | outside deriving DecidableEq
def branch (home listed : Bool) (miles : Nat) :=
  if miles > 100 then Filing.outside
  else if home then Filing.notice else if listed then Filing.application else Filing.outside
def exceedsApplications (prior : Nat) (f : Filing) :=
  f = .application ∧ 1 < prior+1
-- https://www.mass.gov/doc/209-cmr-5800-credit-union-branching/download
--% m209-72-76 | 209 CMR 58.04、58.05(1)(a)–(2) | 同为距总社99英里的支行且十二个月内已有一次申请，本州通知与列举外州申请的次数限制结果不同 | 合资格麻州特许信用社，§58.05次数限制按申请计，未把通知类推为申请，不推100英里外的许可
theorem noticeVersusApplication (n : Nat) :
    branch true false 99 = .notice ∧ ¬ exceedsApplications n (branch true false 99) ∧
    (exceedsApplications n (branch false true 99) ↔ 0 < n) := by
  simp [branch,exceedsApplications]

end MA.Banking31
#print axioms MA.Banking31.conversationOverridesCount
#print axioms MA.Banking31.differentLicenses
#print axioms MA.Banking31.signedReceiptRequired
#print axioms MA.Banking31.rollingYear
#print axioms MA.Banking31.receiptGap
#print axioms MA.Banking31.perItemCap
#print axioms MA.Banking31.absenteeMargin
#print axioms MA.Banking31.lienSpread
#print axioms MA.Banking31.payrollException
#print axioms MA.Banking31.combinedCount
#print axioms MA.Banking31.specialAudit
#print axioms MA.Banking31.lastBracket
#print axioms MA.Banking31.fundingKink
#print axioms MA.Banking31.twoClocks
#print axioms MA.Banking31.distinctRecipients
#print axioms MA.Banking31.transitionOverlap
#print axioms MA.Banking31.entryWitness
#print axioms MA.Banking31.reportingGate
#print axioms MA.Banking31.earlierEvent
#print axioms MA.Banking31.referralIndependence
#print axioms MA.Banking31.waivedNotSilent
#print axioms MA.Banking31.oldHomeLoan
#print axioms MA.Banking31.volumeMismatch
#print axioms MA.Banking31.afterCommitment
#print axioms MA.Banking31.unresolvedBoundary
#print axioms MA.Banking31.reductionNotEnough
#print axioms MA.Banking31.noticeVersusApplication
