import Std
namespace MAOperations
def emergencySelection (chairPresent byChair byViceOrSenior consulted : Bool) (finalists : Nat) :=
 (if chairPresent then byChair else byViceOrSenior) && consulted && decide (finalists ≥ 6)
-- @ 16406|已接紧急声明且主席缺席，替代主持人选足六人仍须咨询|名单来源及代表资格已满足
theorem consult : emergencySelection false false true true 6 ∧ ¬emergencySelection false false true false 6 := by decide
abbrev designPanel (total professionals architects engineers : Nat) := total ≥ 6 ∧ professionals ≥ 4 ∧ architects ≥ 1 ∧ engineers ≥ 1
-- @ 16408|遴选组虽有四名专业人员但全为建筑师不足|四人为必要下限，专业总人数去重
theorem composition : ¬designPanel 6 4 4 0 ∧ designPanel 6 4 3 1 := by decide
def disciplineRefund (paid successful withdrawn : Bool) (requestDays : Nat) :=
 if paid && successful && !withdrawn && decide (requestDays ≤ 30) then 50 else 0
-- @ 16413|纪律案已缴费胜诉方收终局决定后30日申请可返50，撤回不返|本版费用，贫困免缴不作已缴处理
theorem refund : disciplineRefund true true false 30 = 50 ∧ disciplineRefund true false true 1 = 0 ∧ disciplineRefund true true false 31 = 0 := by decide
def repositories (count : Nat) (secureDesignated trackedRetrievable : Bool) :=
 decide (count ≥ 1) && secureDesignated && (decide (count = 1) || trackedRetrievable)
-- @ 16416|多处安全指定保管仍需足以定位每份记录并及时取回的文档|仅第二款，单库仍受完整性等要求
theorem distributed : ¬ repositories 2 true false ∧ repositories 1 true false := by decide
def grantException (higherEd research expands incidental : Bool) (annual : Nat) :=
 higherEd || (research && !expands && decide (annual ≤ 50000)) || (incidental && decide (annual ≤ 5000))
-- @ 16420|非高校五万研究补助新增州承诺不能走研究例外，高校独立路径不受此限|仅第3款前三路，expands含新增项目
theorem researchGrant : ¬grantException false true true false 50000 ∧ grantException true true true false 50000 := by decide
def invoiceCheck (excluded conforming documented accurate : Bool) (elapsed : Nat) :=
 !excluded && !(conforming && documented && accurate && decide (elapsed ≤ 15))
-- @ 16430|普通部门15自然日内只确认金额和合同而未确认所需文件仍不足|福利、盲人委员会及指定Medicaid服务例外输入
theorem supporting : invoiceCheck false true false true 15 ∧ ¬invoiceCheck true true false true 15 := by decide
def assessmentDeadline (initialAGO : Bool) (ago department : Nat) := (if initialAGO then ago else department)+6
-- @ 16435|第258章先向总检察长提交时部门较晚收件不重启六个月期限|每月同日坐标，其他内部步骤另计
theorem presentment (a d : Nat) (h : a<d) : assessmentDeadline true a d < assessmentDeadline false a d := by simp [assessmentDeadline,h]
def smallCharge (request : Bool) (perRequest annual : Nat) (hardship : Bool) :=
 decide ((if request then perRequest else annual) < 2500) && !hardship
-- @ 16445|低于25美元的公共记录申请逐笔限制，其他费用按部门财政年度累计，重大困难例外|金额为美分，已有法律收费依据
theorem annualization : smallCharge true 1000 3000 false ∧ ¬smallCharge false 1000 3000 false ∧ ¬smallCharge true 1000 3000 true := by decide
abbrev contingentContract (months : Nat) (linked paidFrom : Bool) := months ≤ 36 ∧ linked = true ∧ paidFrom = true
-- @ 16450|增收合同按收入增长挂钩但非从中支付仍不满足定义列项|2026年登记版本，另有36月上限
theorem revenueSource : ¬contingentContract 36 true false ∧ ¬contingentContract 37 true true := by decide
def intercept (mosaic exempt : Bool) (daysPast : Nat) := mosaic && !exempt && decide (daysPast = 120)
-- @ 16459|Mosaic欠款到120日仍因豁免标记不自动移交截留|仅触发日，不推催收机构义务
theorem flag : intercept true false 120 ∧ ¬intercept true true 120 := by decide
def formalElection (value days : Nat) (mail email paid : Bool) := decide (value > 20000 ∧ days ≤ 30) && (mail || email) && paid
-- @ 16475|估价须严格大于两万，三十日内邮件书面通知仍须缴费|评估员选择正式程序，限适格邮件
theorem election : ¬formalElection 20000 30 true false true ∧ formalElection 20001 30 false true true ∧ ¬formalElection 20001 30 false true false := by decide
def membership (permanent halfTime temporaryClass : Bool) (annual consecutiveFull : Nat) :=
 (permanent && halfTime && decide (annual ≥ 5000)) || (temporaryClass && decide (consecutiveFull ≥ 6))
-- @ 16793|2009年7月起首次服务常任路径有五千下限，临时类连续全职六月独立列举|仅初始资格路径，非持续待遇
theorem seasonal : ¬membership true true false 4999 0 ∧ membership false true true 4999 6 := by decide
def nonspouse (year : Nat) (ira annuity endowment roth inherited : Bool) :=
 decide (year ≥ 2007) && inherited && (ira || (annuity && !endowment) || roth)
-- @ 16804|2007起指定非配偶受益人可用继承型Roth路径，但两全合同不属年金路径|已具适格分配权且专设接收账户
theorem rollover : nonspouse 2007 false false false true true ∧ ¬nonspouse 2007 false true true false true := by decide
def trust (created boardTrustees articleVI : Bool) := !created || (boardTrustees && articleVI)
-- @ 16807|授权创设超额福利信托不强制设立，但设立时须按第六条|仅创设方式，未解释计划内容
theorem optionalTrust : trust false false false ∧ ¬trust true true false := by decide
def modification (days : Nat) (writing scope reasons properRecipient : Bool) :=
 decide (days ≤ 5) && writing && scope && reasons && properRecipient
-- @ 16812|五日内向指定人申请变更传票条件仍须具体说明范围和理由|仅请求条件，不推同意
theorem particulars : ¬modification 5 true true false true ∧ modification 5 true true true true := by decide
def riskSubmission (estimate : Nat) (request detailed writtenReasons : Bool) := request && decide (estimate ≥ 5000000) && !(detailed && writtenReasons)
-- @ 16825|风险施工管理项目恰五百万申请开工通知不能省书面适当性理由|建筑工程，仅申请欠缺
theorem riskNotice : riskSubmission 5000000 true true false ∧ ¬riskSubmission 4999999 true true false := by decide
def dbInfo (authority plan technical : Bool) := authority && plan && technical
-- @ 16834|公共工程设计施工一体化申请有授权和管理计划仍须提供技术协助设计专业人员信息|假定达五百万并申请通知，非全部文件
theorem technicalAdvice : ¬dbInfo true true false := by decide
def infrastructure (estimate : Nat) (publicOwner publicUse privateContract : Bool) :=
 decide (estimate > 50000000) && (publicOwner || (privateContract && publicUse))
-- @ 16840|列举私人设施通过合同或租赁采购仍须公众使用且严格超五千万|主体和工种适格，含间接采购
theorem privateUse : infrastructure 50000001 false true true ∧ ¬infrastructure 50000000 false true true ∧ ¬infrastructure 50000001 false false true := by decide
def aviation (construction : Bool) (certified : Nat) := construction && decide (certified > 50000000)
-- @ 16857|第五章列举航空设施建设，单纯维修不凭金额纳入该建设项|建设和纯维修为互斥的已定性输入
theorem scopeOfWork (n : Nat) (h : n > 50000000) : aviation true n ∧ ¬aviation false n := by simp [aviation,h]
def alteredRFP (included published : Bool) (lead : Nat) := included && published && decide (lead ≥ 30)
-- @ 16876|改变州剩余土地遴选流程须同时载入征求书及提前三十日公示|两处内容均含变更与理由
theorem publicationOnly : ¬alteredRFP false true 31 ∧ alteredRFP true true 30 := by decide
def cleanupLoan (amount total : Nat) (waived matchShown : Bool) :=
 decide (amount ≤ 500000) && (waived || (matchShown && decide (amount < total)))
-- @ 16880|非优先清理项目获配套资金豁免可过全额融资限制，五十万上限仍独立|限符合其他贷款条件且不超过响应行动总额
theorem waiverLimit : cleanupLoan 500000 500000 true false ∧ ¬cleanupLoan 500001 500001 true false ∧ ¬cleanupLoan 500000 500000 false true := by decide
def sanction404 (first withinYear warning : Bool) (fine : Nat) :=
 if first then (warning && decide (fine = 0)) || (!warning && decide (fine = 150))
 else withinYear && !warning && decide (fine = 300)
-- @ 16910|4.04首违可警告或罚150，首违后12月内再违改300|只在4.97路径且仅评首违或一年内再违
theorem escalating : sanction404 true true true 0 ∧ ¬sanction404 false true true 0 ∧ sanction404 false true false 300 := by decide
def parking (ambiguousDG : Bool) (days : Nat) : Option Nat := if ambiguousDG then none else some (15*days)
-- @ 16928|5.07普通违反逐日15美元，疑似d与g例外留空|PDF例外写496而主条946，未改号
theorem unresolved (n : Nat) : parking false (n+1) = some (15*n+15) ∧ parking true n = none := by simp [parking,Nat.mul_add]
def petition (valid petitionerNotified _otherNotified : Bool) (days : Nat) :=
 valid && !(petitionerNotified && decide (days ≤ 30))
-- @ 16931|有效请愿收到三十日内通知第三人不替代通知请愿人|只看首通知，后续30与120措辞另议
theorem noticeParty : petition true false true 30 ∧ ¬petition true true false 30 := by decide
abbrev alarmContact (available authorized accessSite : Nat → Prop) := ∃ i j : Nat, i ≠ j ∧ (available i ∧ authorized i ∧ accessSite i) ∧ (available j ∧ authorized j ∧ accessSite j)
-- @ 16939|需两名各自全天可联络且获授权可进入者，只有一人获授权不够|仅联系人条件
theorem soleContact (a s : Nat → Prop) : ¬alarmContact a (fun n => n = 0) s := by
  rintro ⟨i,j,ne,⟨_,hi,_⟩,⟨_,hj,_⟩⟩
  exact ne (hi.trans hj.symm)
def voucher (fte : Nat) : Option Nat := if fte ≤ 10 then some 75 else if fte ≤ 50 then some 50 else none
-- @ 16952|十与十一等效全职员工对应补贴上限不同，五十一以上无资格|整数人数，假定人数口径一致，无例外
theorem tier : voucher 10 = some 75 ∧ voucher 11 = some 50 ∧ voucher 51 = none := by decide
def priority (statute : Option Bool) (rule : Bool) := statute.getD rule
-- @ 16978|公司登记处规则或有限酌处与明确法规冲突时法规优先|上位法适用及结论已给定
theorem overrideRule (r : Bool) : priority (some false) r = false ∧ priority (some true) r = true := ⟨rfl,rfl⟩
def classification (nice : Nat → Nat) (goods : Nat) := nice goods
-- @ 17549|按采纳的尼斯分类，同一类别的两个对象在110B行政分类中不可按对象编号区分|分类表作为外部函数，未给商品分类意见
theorem sharedClass (nice : Nat → Nat) (a b : Nat) (h : nice a = nice b) : classification nice a = classification nice b := h
abbrev brief (elapsed : Nat) (approved : Option Nat) (requested copied : Bool) :=
 elapsed ≤ approved.getD 30 ∧ (requested = true → copied = true)
-- @ 17598|正当理由另定期可容许第31日提交但不免转送希望取得副本者|按听证结束后天数
theorem extension : brief 31 (some 35) true true ∧ ¬brief 31 none true true ∧ ¬brief 31 (some 35) true false := by decide
def finance (bps dollars : Nat) (prepay : Bool) := decide (bps ≤ 1800 ∧ (dollars = 0 ∨ (prepay = false ∧ dollars = 16)))
-- @ 17602|预付旧协议的融资即使年利率合限也不得收16美元手续费|仅审列示金额，精算法年率基点
theorem refinance : finance 1800 16 false ∧ ¬finance 1800 16 true ∧ finance 1800 0 true := by decide
def catastrophe (base already30 exempt : Bool) := base && (!already30 || exempt)
-- @ 17614|计划年度开始前已满30有适格豁免可过附加测试，基础资格仍需满足|按一般条件与附加择一并列读法
theorem ageExemption : catastrophe true true true ∧ ¬catastrophe false true true := by decide
def carrierScope (plans : List Bool) := plans.any (fun x => x)
-- @ 17630|承保人只需有一个州内适格计划即纳入风险调整章|列表为该承保人所有州内计划的受覆盖标记
theorem mixedCarrier (xs ys : List Bool) : carrierScope (xs ++ true :: ys) := by simp [carrierScope]
def familyLimit (individual rawIncrease : Nat) := 2*(individual + rawIncrease/50*50)
-- @ 17642|按通常调整先对个人增量向下取整至50倍数再倍增家庭额度，顺序不能交换|默认非负整美元，无另定；原文965交叉号疑误
theorem roundFirst (x : Nat) : familyLimit x 49 < 2*x + (2*49)/50*50 := by unfold familyLimit;omega
def housingHardship (homeless notice : Bool) (arrears : Nat) := homeless || notice || decide (arrears > 30)
-- @ 17652|欠租正好30日未过天数线，但驱逐通知独立触发考虑|同税年，非必然免罚
theorem noticeIndependent : ¬housingHardship false false 30 ∧ housingHardship false true 30 := by decide
abbrev wellness (initial active : Nat) (employer : Bool) := employer = true ∧ 100*active ≥ 33*initial
-- @ 17660|初始百人有33人达标符合33%而不足三分一，雇主自身亦须参与|假设证明及时，不核返款额
theorem percent : wellness 100 33 true ∧ 3*33 < (100:Nat) ∧ ¬wellness 100 33 false := by decide
def student (percent : Nat) (degree onlineOnly shortOnly : Bool) := decide (percent ≥ 75) && degree && !onlineOnly && !shortOnly
-- @ 17665|达到兼职学业门槛仍排除全线上或全部短期课程|限兼职路径及章内学校，课程事实外置
theorem enrollment : student 75 true false false ∧ ¬student 75 true true false ∧ ¬student 75 true false true := by decide
end MAOperations
#print axioms MAOperations.consult
#print axioms MAOperations.composition
#print axioms MAOperations.refund
#print axioms MAOperations.distributed
#print axioms MAOperations.researchGrant
#print axioms MAOperations.supporting
#print axioms MAOperations.presentment
#print axioms MAOperations.annualization
#print axioms MAOperations.revenueSource
#print axioms MAOperations.flag
#print axioms MAOperations.election
#print axioms MAOperations.seasonal
#print axioms MAOperations.rollover
#print axioms MAOperations.optionalTrust
#print axioms MAOperations.particulars
#print axioms MAOperations.riskNotice
#print axioms MAOperations.technicalAdvice
#print axioms MAOperations.privateUse
#print axioms MAOperations.scopeOfWork
#print axioms MAOperations.publicationOnly
#print axioms MAOperations.waiverLimit
#print axioms MAOperations.escalating
#print axioms MAOperations.unresolved
#print axioms MAOperations.noticeParty
#print axioms MAOperations.soleContact
#print axioms MAOperations.tier
#print axioms MAOperations.overrideRule
#print axioms MAOperations.sharedClass
#print axioms MAOperations.extension
#print axioms MAOperations.refinance
#print axioms MAOperations.ageExemption
#print axioms MAOperations.mixedCarrier
#print axioms MAOperations.roundFirst
#print axioms MAOperations.noticeIndependent
#print axioms MAOperations.percent
#print axioms MAOperations.enrollment
