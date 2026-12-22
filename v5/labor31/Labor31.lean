import Std
namespace MA.Labor31
-- https://www.mass.gov/regulations/452-CMR-100-adjudicatory-rules-of-the-industrial-accident-board
-- https://www.mass.gov/regulations/452-CMR-300-workers-compensation-trust-fund
-- https://www.mass.gov/regulations/452-CMR-400-vocational-rehabilitation
-- https://www.mass.gov/regulations/452-CMR-500-self-insurers

abbrev newEvidenceTimely (employee department hearing : Nat) :=
 employee+5≤hearing ∧ department+5≤hearing
abbrev continuancePossible (discovered hearing : Nat) (request : Bool) :=
 discovered≤hearing ∧ hearing<discovered+5 ∧ request=true
--% m452-50 | 452 CMR 1.04 | 新证据向雇员与部门双报须以较晚报告衡量五工作日；恰提前五日发现却迟报其中一方不符合迟发现延期条件 | 仅原拒付未列的新证据分支，发现与报告用工作日序号，延期属裁量；五日内指余时不足五日
theorem doubleReport (a b h : Nat) :
 (newEvidenceTimely a b h ↔ max a b+5≤h) ∧
 ¬newEvidenceTimely a (a+1) (a+5) ∧ ¬continuancePossible a (a+5) true ∧
 continuancePossible (a+1) (a+5) true := by
 simp [newEvidenceTimely,continuancePossible];omega

abbrev memorandum (employer claim filed : Nat) :=
 min employer claim ≤ filed ∧ filed ≤ min employer claim + 30
--% m452-50 | 452 CMR 1.05(1) | 按较晚收件日办理恰满三十日的付款备忘录，只有两份材料同日收到才不会超出本项上限 | 已经及时支付，法定表式，两个收件日期均已知，日历日
theorem laterReceipt (a b : Nat) : memorandum a b (max a b+30) ↔ a=b := by
 unfold memorandum;omega

def canAmend (beforeConference notified motion prejudice : Bool) :=
 if beforeConference then notified else motion && !prejudice
abbrev withinPrep (notice untilDay : Nat) (needFound : Bool) :=
 notice≤untilDay ∧ (untilDay≤notice+45 ∨ needFound=true)
--% m452-50 | 452 CMR 1.22(1),(3) | 会议当日仅送达书面通知不能替代动议；无过当不利的动议应准许也不自动延长对方准备期 | 限伤害时间地点原因性质；只核最长时限，不推一律享有45日或追加期当然确定
theorem distinctOrders : ¬canAmend false true false false ∧ canAmend false true true false ∧
 ¬withinPrep 0 46 false ∧ withinPrep 0 46 true := by unfold withinPrep;decide

def latentBase (section31 employed : Bool) (current last minimum : Nat) :=
 if employed then current else if section31 then minimum else last
--% m452-51 | 452 CMR 3.02(1)–(2) | 潜伏损害的两组给付基数出现差额，恰因首次合格日未就业且最后周均工资异于第31条最低标准 | 假设§35C本已适用，受伤五年内已获所列给付者排除；仅比较取值基础
theorem latentDifference (employed : Bool) (current last minimum : Nat) :
 (latentBase true employed current last minimum ≠ latentBase false employed current last minimum) ↔
 employed=false ∧ minimum≠last := by cases employed <;> simp [latentBase]

def futureOffset (settled paid : Nat) (waived : Bool) :=
 if waived then 0 else settled-paid
--% m452-51 | 452 CMR 3.04(5) | 同意少汇回不等同放弃未来抵销；结算额足以覆盖基金已付额时，以实汇额扣除会把可抵销差额高估恰为减免额 | 按和解或判决时已付额，六十日自收款起算；只核可抵销基数，未分摊利息及律师费
theorem waiverGap (gross paid remitted : Nat) (h : remitted<paid) (cover : paid≤gross) :
 futureOffset gross remitted false = futureOffset gross paid false + (paid-remitted) ∧
 futureOffset gross remitted false>futureOffset gross paid false ∧ futureOffset gross paid true=0 := by
 simp [futureOffset];omega

def examOrder (insurerFailed physicianCanSupply : Bool) := insurerFailed && !physicianCanSupply
def assignedByOffice (secondReceived stillNoProvider : Bool) := secondReceived && stillNoProvider
--% m452-52 | 452 CMR 4.06 | 未交医疗资料且医师无法提供现报告会触发独立检查，但未收到第二次指派请求时不能由此推定办公室代指派 | 资料未预交，医疗资料十工作日与服务请求三十日分开；合理检查费由保险人补偿
theorem separateFailures : examOrder true false ∧ ¬assignedByOffice false true ∧
 ¬examOrder true true ∧ assignedByOffice true true := by decide

def refusalSteps (suitable refuses team letter : Bool) :=
 suitable && refuses && (team || letter)
def clearAuthorization (attended resumed justified : Bool) := attended || resumed || justified
--% m452-52 | 452 CMR 4.09(2)–(3) | 职业服务拒绝减付程序即使已满足会议或挂号信步骤，获认可的正当理由仍可使原授权失效，未必先实际恢复服务 | 适格且拒绝者仅可请求15%减付；按and/or择一，假设信函含五工作日联系指令，未推定自动扣款
theorem cureWithoutResumption : refusalSteps true true false true ∧
 clearAuthorization false false true ∧ ¬refusalSteps true true false false := by decide

abbrev lead (renew : Bool) (filed start : Nat) := filed+(if renew then 60 else 90)≤start
--% m452-53 | 452 CMR 5.02(1),(2)(g) | 同一递交日及目标日只满足续证提前量而不满足首次申请，当且仅当相隔60至89日 | 仅提前量，不合并新申请三年资料和已自保四年者续证四年损失记录
theorem renewalBand (f s : Nat) :
 (lead true f s ∧ ¬lead false f s) ↔ f+60≤s ∧ s≤f+89 := by simp [lead];omega

def securityAmount (incurred future : Nat) := max 100000 (incurred+future)
--% m452-53 | 452 CMR 5.03(1) | 忽略未来责任将低估保证额，恰当未来责任为正且合计突破十万美元；合计恰达底线不会造成差额 | 按保险办公室核定的美元数，取责任额与最低额较大者，另须再保证明
theorem securityFloor (paid future : Nat) :
 securityAmount paid future > securityAmount paid 0 ↔ future>0 ∧ paid+future>100000 := by
 unfold securityAmount;omega


def initialIncrease (anniv october : Nat) :=
 if anniv≤october then october else october+12
--% m452-51 | 452 CMR 3.03(2) | 受伤满二十四个月的纪念日恰逢十月一日复查日可当日增付，若迟一个月到达纪念日则须等到下一十月，两次初增时点相距十二个月 | 限适用34B且各日期均为月初，输入为同年连续月序；不处理1982特别给付及后续调整
theorem octoberEdge (oct : Nat) :
 initialIncrease (oct+1) oct - initialIncrease oct oct = 12 ∧
 initialIncrease (oct+1) oct - (oct+1) = 11 := by simp [initialIncrease];split <;> omega

end MA.Labor31
#print axioms MA.Labor31.doubleReport
#print axioms MA.Labor31.laterReceipt
#print axioms MA.Labor31.distinctOrders
#print axioms MA.Labor31.latentDifference
#print axioms MA.Labor31.waiverGap
#print axioms MA.Labor31.separateFailures
#print axioms MA.Labor31.cureWithoutResumption
#print axioms MA.Labor31.renewalBand
#print axioms MA.Labor31.securityFloor
#print axioms MA.Labor31.octoberEdge
