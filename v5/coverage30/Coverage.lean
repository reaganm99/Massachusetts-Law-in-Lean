import Std
namespace MA.Coverage

/- Day 0 is 1 July 2025. Negative values are offsets, not durations.
   Dates need not coincide. The instrument text and applicability rule are distinct. -/
inductive Subject where | insured | insurer deriving DecidableEq
def operativeWord (asOf : Int) : Subject :=
  if asOf < 0 then .insured else .insurer
def exemptionCohort (commence : Int) : Prop := 0 ≤ commence
def timing (applySchedule : Bool) (commence review : Int) :=
  commence ≤ review ∧ (applySchedule = true → exemptionCohort commence)

--@ 38954|若将酌付也纳入2024年法第4节的清算适用范围且审查不早于清算，则已适用而仍用旧词的情形为空|清算日起与审查日分开，若酌付非豁免或采用其他连接点则不得直接推用
theorem noLegacyWindow (c r : Int) (h : timing true c r) :
    operativeWord r = .insurer := by
  have hc : 0 ≤ c := h.2 rfl
  have hr := h.1
  simp [operativeWord, show ¬ r < 0 by omega]

--@ 38954|不把酌付归入清算适用限制且放开普通承保路径时，纯文字出现旧词的时间域恰为清算不晚于审查且审查早于切换日|仅测试日期必要条件，不认定2024年法在任意负日已生效
theorem openReading (c r : Int) :
    timing false c r ∧ operativeWord r = .insured ↔ c ≤ r ∧ r < 0 := by
  by_cases h : r < 0 <;> simp [timing, operativeWord, h]

structure Order where
  member : Bool
  finding : Bool
  domicileCourt : Bool
  finalOrder : Bool
  stayed : Bool
  appealOpen : Bool
  entry : Int
  qualifiesOn : Int

def ordinary (o : Order) : Prop :=
  o.member = true ∧ o.finding = true ∧ o.domicileCourt = true ∧
  o.finalOrder = true ∧ o.stayed = false ∧ o.appealOpen = false ∧
  0 < o.entry ∧ o.entry ≤ o.qualifiesOn ∧ 0 < o.qualifiesOn
def cleanOrder (d : Int) : Order := ⟨true,true,true,true,false,false,d,d⟩

--@ 38954|清算、终局裁令及身份取得同日且无其他障碍时，豁免时间条件满足而普通破产会员保险人条件失败恰在7月1日当天|2024 c.389 §§1、4，after按严格大于，on or after含当日，不裁特殊拟制
theorem singleDay (d : Int) :
    exemptionCohort d ∧ ¬ ordinary (cleanOrder d) ↔ d = 0 := by
  simp [ordinary, cleanOrder, exemptionCohort]; omega

--@ 38954|即使不套用豁免时间条款，走通常破产会员保险人路径且取得资格后才审查，仍不可能读到旧词|不把insolvent insurer无条件等同法定术语，限明确依赖通常资格的路径
theorem independentBarrier (o : Order) (r : Int) (h : ordinary o)
    (t : o.qualifiesOn ≤ r) : operativeWord r ≠ .insured := by
  rcases h with ⟨_,_,_,_,_,_,_,_,hd⟩
  simp [operativeWord, show ¬ r < 0 by omega]

--@ 38954|6月30日开始清算而7月2日作终局裁令并取得资格，可满足通常身份日期条件却不在明列清算群组|时间反模型，未证明个案程序允许这种日期排序
theorem delayedOrder :
    ordinary (cleanOrder 1) ∧ ¬ exemptionCohort (-1) ∧
    operativeWord 1 = .insurer ∧ (-1 : Int) ≤ (cleanOrder 1).entry := by
  simp [ordinary, cleanOrder, exemptionCohort, operativeWord]

def issueScreen (directMember sole statutory novation successorMember : Bool) :=
  !( !directMember && sole && (statutory || novation) && successorMember )
--@ 38954|不具会员资格的原出单人将保单唯一责任经合格更替转给会员，后者再破产仍不能仅以其身份进入普通承保路径|2024 c.389 §3所载§18(b)否定筛查，§18(a)特别拟制另核
theorem nonmemberTransfer (statutory : Bool) (d : Int) (h : 0 < d) :
    ordinary (cleanOrder d) ∧ issueScreen false true statutory true true = false := by
  simp [ordinary, cleanOrder, h, issueScreen]

/- Values in cents. Consolidation and netting of intra-group interests are external. -/
def threshold : Int := 2500000000
def high (government : Bool) (consolidated : Int) :=
  government = false ∧ consolidated > threshold
def costShift (contested priorRefusal : Bool) (proved : Option Int) : Prop :=
  contested = true ∧ priorRefusal = true ∧ ¬ ∃ n, proved = some n ∧ n < threshold

--@ 38954|非政府被保险人在合规程序中拒供且争执本条，确证净值恰2500万美元时，同时不达高净值且未证明低于门槛，仅此一点有此交集|按前一公历年末合并净值，§12(f)适用金额取同一门槛，费用后果与实体资格分开
theorem equalityGap (n : Int) :
    ¬ high false n ∧ costShift true true (some n) ↔ n = threshold := by
  simp [high, costShift]; omega

--@ 38954|拒供后举证失败可触发诉讼费用规则，即使其真实净值低于门槛|有争议诉讼且拒供符合(e)，未知证据不作真实高净值推定
theorem evidenceGap (n : Int) (h : n < threshold) :
    costShift true true none ∧ ¬ high false n := by
  simp [costShift, high]; omega

--@ 38954|抵销后单体不超门槛而合并超限的精确翻转条件是集团净贡献大于剩余额度|以前一年12月31日合并调整后净增额为输入，非直接相加全部关联企业账面值
theorem consolidation (solo delta : Int) :
    (¬ high false solo ∧ high false (solo + delta)) ↔
      solo ≤ threshold ∧ delta > threshold - solo ∧ delta > 0 := by
  simp [high]; omega

inductive Purpose where | firstDenial | thirdDenial | reimbursement deriving DecidableEq
def deem (old17 priorRefusal available stillMissing : Bool) (p : Purpose) :=
  priorRefusal && available && stillMissing &&
    (p == .firstDenial || if old17 then p == .reimbursement else p == .thirdDenial)
--@ 38954|历史§17(5)与新§12(e)临时认定的用途从第一方及追偿转为第一及第三方拒赔，不能由新临时认定直接触发(c)|合规请求且可得而拒供未补，旧制只按2006 c.342 §2核文，非同案并用
theorem purposeMigration :
    deem true true true true .reimbursement = true ∧
    deem false true true true .reimbursement = false ∧
    deem true true true true .thirdDenial = false ∧
    deem false true true true .thirdDenial = true := by decide

def receipt (allAssets substantial applied consented : Bool) :=
  (allAssets || substantial) && (applied || consented)
def creditor (competent application ruling reorgApproved : Bool) :=
  competent && application && (ruling || reorgApproved)
def exclusionB (net relation against receiver debtorFiling court : Bool) :=
  net && relation && !(against && (receiver || debtorFiling || court))
--@ 38954|即使已同意实质资产范围的接管，相关保单索赔能否排除通常抗辩取决于是否针对该高净值被保险人|仅§12(b)(1)第二句，不断言其他责任或排除酌付
theorem directedClaim (a filing decision : Bool) :
    exclusionB true true a (receipt false true false true) filing decision = true ↔
    a = false := by cases a <;> cases filing <;> cases decision <;> decide

--@ 38954|只有债权人申请且尚无裁判，既无自愿程序又只同意非实质少量资产接管，第三方抗辩仍在；法院批准合格重整后发生变化|假定有管辖权法院、直接针对被保险人且无其他例外
theorem creditorPetition :
    exclusionB true true true (receipt false false false true) false
      (creditor true true false false) = true ∧
    exclusionB true true true (receipt false false false true) false
      (creditor true true false true) = false := by decide

def otherState (covered obligation : Bool) (localAllowed amount : Int)
    (deniedOnThatBasis : Bool) :=
  covered = true ∧ obligation = true ∧ localAllowed < amount ∧ deniedOnThatBasis = true
--@ 38954|居住州门槛较低且据此已拒赔时，净值未超麻州门槛仍可触发(d)的净值抗辩|同一义务受益人及相同净值测量结果，时间按该州法外给，原本受保
theorem foreignDenial (limit worth : Int) (h : limit < worth) (k : worth ≤ threshold) :
    ¬ high false worth ∧ otherState true true limit worth true ∧
    ¬ otherState true true limit worth false := by
  simp [high, otherState, h]; omega

inductive Benefit where | cyber | comp | pip | noFault | ongoingMedical | other
  deriving DecidableEq
def mayConsider (o : Order) (c r : Int) (worth : Int) (gov coveredByPolicy
    thirdPartyOrProvider onBehalf : Bool) (kind : Benefit) :=
  timing true c r ∧ ordinary o ∧ o.qualifiesOn ≤ r ∧ operativeWord r = .insurer ∧
  high gov worth ∧ coveredByPolicy = true ∧ thirdPartyOrProvider = true ∧
  onBehalf = true ∧ kind ≠ .other

--@ 38954|通常资格已成立且第三方持续医疗付款条件满足时，可有§12(b)(2)酌付选项并同时缺少(b)(1)强制支付基础|把豁免时间界限及通常保险人条件均作为严格场景假设，其他前提已满足，不推出必付或不可付
theorem optionWithoutDuty (n : Int) (h : n > threshold) :
    mayConsider (cleanOrder 1) 0 2 n false true true true .ongoingMedical ∧
    exclusionB true true true false false false = true := by
  simp [mayConsider, timing, exemptionCohort, ordinary, cleanOrder, operativeWord,
        high, h, exclusionB]

--@ 38954|通常路径同日起算时，选择性付款仅在7月1日之后并且保单、受款方、代表高净值被保人和种类条件合取时通过此筛查|限无停止上诉等瑕疵的普通主体，不裁特殊转移、豁免词义和列举修饰范围
theorem optionWindow (d : Int) (n : Int) (g p t b : Bool) (k : Benefit) :
    mayConsider (cleanOrder d) d d n g p t b k ↔
    0 < d ∧ high g n ∧ p = true ∧ t = true ∧ b = true ∧ k ≠ .other := by
  by_cases h : 0 < d
  · simp [mayConsider, timing, exemptionCohort, ordinary, cleanOrder, operativeWord,
          h, show 0 ≤ d by omega, show ¬ d < 0 by omega]
  · simp [mayConsider, ordinary, cleanOrder, h]

def recourse (paid allocated legal court : Nat) (necessary : Bool) :=
  if paid = 0 then 0 else paid + allocated + if necessary then legal + court else 0

--@ 38954|基金确已代高净值被保人付款时，追偿量超过实付本金恰在有分摊理赔费或必要追收诉讼有合格费用时|仅§12(c)实际付款，金额不重叠且法费合理，非可收回性判断
theorem expenses (p a l c : Nat) (necessary : Bool) (h : 0 < p) :
    p < recourse p a l c necessary ↔
      a > 0 ∨ (necessary = true ∧ (l > 0 ∨ c > 0)) := by
  cases necessary <;> simp [recourse, Nat.ne_of_gt h] <;> omega

def ordinaryBalance (fund judgment policy otherLimit recovered : Nat)
    (demonstrated stated : Bool) :=
  min fund (min judgment policy) - if demonstrated || !stated then recovered else otherLimit
--@ 38954|当第三方索赔获(b)(1)例外且其余承保成立，其他保险限额抵扣与尽合理努力后实收抵扣出现差额的充要条件|2024 c.389 §3所载§11(b)，限明示限额且实收不超过限额，负差归零，非酌付计价
theorem creditDifference (f j p l r : Nat) (h : r ≤ l) :
    ordinaryBalance f j p l r false true < ordinaryBalance f j p l r true true ↔
    r < l ∧ r < f ∧ r < j ∧ r < p := by
  simp [ordinaryBalance]; omega

--@ 38954|第三方符合接管例外仍可能因其他保单限额抵扣使通常付款余额为零，证明合理努力后才有正余额|假定应穷尽已另核，单位美元，保单及基金限额50万、和解30万、实收10万、他保限额30万
theorem erasedBalance :
    exclusionB true true true (receipt true false true false) false false = false ∧
    ordinaryBalance 500000 300000 500000 300000 100000 false true = 0 ∧
    ordinaryBalance 500000 300000 500000 300000 100000 true true = 200000 := by decide

/- c.175 §224. Election and certifications are distinct from eligibility.
   Amounts whose threshold/exact reading matters are supplied as determinations. -/
structure Commercial where
  pcContract : Bool
  entity : Bool
  nonCompPremium : Bool
  electsAndUnderstands : Bool
  certifiesCriteria : Bool
  worthMet : Bool
  salesMet : Bool
  companyEmployees : Nat
  groupEmployees : Nat
  publicOrNonprofitAndAssetsOrBudget : Bool
  municipalAndPopulation : Bool
  licensedAndQualifiedManager : Bool

def score (x : Commercial) :=
  x.worthMet.toNat + x.salesMet.toNat +
  (decide (x.companyEmployees > 25 ∨ x.groupEmployees > 50)).toNat +
  x.publicOrNonprofitAndAssetsOrBudget.toNat + x.municipalAndPopulation.toNat +
  x.licensedAndQualifiedManager.toNat
def large (x : Commercial) : Prop :=
  x.pcContract = true ∧ x.entity = true ∧ x.nonCompPremium = true ∧
  x.electsAndUnderstands = true ∧ x.certifiesCriteria = true ∧ 2 ≤ score x

def payrollOnly (n g : Nat) (sales : Bool) : Commercial :=
  ⟨true,true,true,true,true,false,sales,n,g,false,false,false⟩

--@ 38682|单企26人与集团51人即使都过线也只算一个指标，另满足销售项才到二项|已作必要选举及声明，若仅员工一项则声明与实况不符，其他四项均不成立
theorem oneEmployeeCriterion :
    ¬ large (payrollOnly 26 51 false) ∧ large (payrollOnly 26 51 true) ∧
    ¬ large (payrollOnly 25 50 true) := by
  simp [large, score, payrollOnly]

inductive Matter where | policyFormOrContent | rateFilingApprovalFixing | claim | records
  deriving DecidableEq
def exempt224 (x : Commercial) (what : Matter) :=
  large x ∧ (what = .policyFormOrContent ∨ what = .rateFilingApprovalFixing)

--@ 38682 38954|大型商业投保人享有表单监管例外却未必属于高净值被保险人，且该监管例外不涵盖§12索赔及档案留存|同一主体，示例财产险保费3万美元、销售500万美元、净值900万美元、单企26人，按两项认证
theorem commercialNotHigh :
    let x := payrollOnly 26 26 true
    exempt224 x .policyFormOrContent ∧ ¬ exempt224 x .claim ∧
    ¬ exempt224 x .records ∧ ¬ high false 900000000 := by
  simp [exempt224, large, score, payrollOnly, high, threshold]

--@ 38682 38954|反向即使超过高净值门槛，也无法弥补大型商业投保人选择与理解声明缺失|同一非政府主体，净值按前一年末合并额，不处理监管事项以外的权益
theorem highWithoutElection (x : Commercial) (n : Int) (h : threshold < n)
    (noElection : x.electsAndUnderstands = false) : high false n ∧ ¬ large x := by
  simp [high, h, large, noElection]

def affidavit (maHome procuredUnauthorized commercial signed nonadmission noFund
  priorInTwelve : Bool) :=
  maHome && procuredUnauthorized &&
  !(commercial && signed && nonadmission && noFund) && !priorInTwelve
def policyNotice (procuredUnder168 : Bool) := procuredUnder168
--@ 38498 38682|麻州本州的合资格商业保户在无前件时须书面确认未获准入及基金不赔两项才免本次宣誓书，保单披露仍须保留|限§168(b)(iii)(iv)与(c)，不将§224表单监管例外扩大为全免，商业资格认定外给
theorem commercialAffidavit (signed admission fund : Bool) :
    (affidavit true true true signed admission fund false = false ↔
       signed = true ∧ admission = true ∧ fund = true) ∧ policyNotice true = true := by
  cases signed <;> cases admission <;> cases fund <;> decide

def sharing (program policyholder nonadmission noFund : Bool) :=
  (program || policyholder) && nonadmission && noFund
--@ 38498|车辆共享平台单方明示两项认知可过(i)，却不能自动代替商业书面豁免；同一标的另有前12个月宣誓书则结果改变|假设持照经纪、麻州本州且非商业豁免，前件由任一合格经纪提交，未推承保
theorem separateAcknowledgments :
    sharing true false true true = true ∧
    affidavit true true false false true true false = true ∧
    affidavit true true false false true true true = false := by decide

--@ 38498 38954|保单未经麻州许可的原公司即使投保对象为高净值，不能仅凭其清算得到本模型通常酌付资格|假设承保人从未系会员且无保单转移或特殊拟制，未从保单告知文字本身推出拒赔
theorem noMembership (o : Order) (c r : Int) (worth : Int) (k : Benefit)
    (h : o.member = false) : ¬ mayConsider o c r worth false true true true k := by
  intro option
  have contrary := option.2.1.1
  simp [h] at contrary

/- Both full node and enacted §225 supply the second delivery alternative. -/
def signatureRenewal (materialPolicy : Bool) := materialPolicy
def formRenewal (materialForm : Bool) := materialForm
--@ 38683|假定表单实质变更必伴保单实质变更，两处续签标准分歧恰在只变更保单未实质变更表单|保留§225(a)与(b)文字差异，不将候选分歧断为真实冲突
theorem renewalMismatch (p f : Bool) (h : f = true → p = true) :
    signatureRenewal p ≠ formRenewal f ↔ p = true ∧ f = false := by
  cases p <;> cases f <;> simp_all [signatureRenewal, formRenewal]

def delivery (received effective window : Int) (proRata noPenalty : Bool) :=
  received + 10 ≤ effective ∨ (window ≥ 20 ∧ proRata = true ∧ noPenalty = true)

--@ 38683|仅截取末行前半句会误拒迟交但保留收到后完整20日比例无罚解约选择的情形|仅交付替代条件，按SQLite原文与2004 c.146 §2双核，日历差值模型
theorem firstBranchOnly (r e w : Int) (pro free : Bool) :
    delivery r e w pro free ∧ ¬ r + 10 ≤ e ↔
      e < r + 10 ∧ 20 ≤ w ∧ pro = true ∧ free = true := by
  unfold delivery
  cases pro <;> cases free <;> simp <;> omega

--@ 38682 38683|大型商业保户表单例外且交付替代条件合格，仍可因首次列名被保险人到生效日才签署确认而未达严格在先条件|设§225特别披露规则适用，确认与交付分开，未裁两条优先顺序
theorem sameDaySignature (x : Commercial) (h : large x) (e : Int) :
    exempt224 x .policyFormOrContent ∧ delivery (e-9) e 20 true true ∧
    ¬ e < e := by
  exact ⟨⟨h,Or.inl rfl⟩, Or.inr ⟨by decide,rfl,rfl⟩, by omega⟩

end MA.Coverage
#print axioms MA.Coverage.noLegacyWindow
#print axioms MA.Coverage.openReading
#print axioms MA.Coverage.singleDay
#print axioms MA.Coverage.independentBarrier
#print axioms MA.Coverage.delayedOrder
#print axioms MA.Coverage.nonmemberTransfer
#print axioms MA.Coverage.equalityGap
#print axioms MA.Coverage.evidenceGap
#print axioms MA.Coverage.consolidation
#print axioms MA.Coverage.purposeMigration
#print axioms MA.Coverage.directedClaim
#print axioms MA.Coverage.creditorPetition
#print axioms MA.Coverage.foreignDenial
#print axioms MA.Coverage.optionWithoutDuty
#print axioms MA.Coverage.optionWindow
#print axioms MA.Coverage.expenses
#print axioms MA.Coverage.creditDifference
#print axioms MA.Coverage.erasedBalance
#print axioms MA.Coverage.oneEmployeeCriterion
#print axioms MA.Coverage.commercialNotHigh
#print axioms MA.Coverage.highWithoutElection
#print axioms MA.Coverage.commercialAffidavit
#print axioms MA.Coverage.separateAcknowledgments
#print axioms MA.Coverage.noMembership
#print axioms MA.Coverage.renewalMismatch
#print axioms MA.Coverage.firstBranchOnly
#print axioms MA.Coverage.sameDaySignature
