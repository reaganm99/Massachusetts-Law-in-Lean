import Std
namespace MALicensing
def omitClosed (period : Nat) (closed : Bool) := closed && decide (period < 7)
-- @ 15973|期间不足七日方剔除中间闭门日|不处理末日顺延
theorem shortClock : omitClosed 6 true ∧ ¬ omitClosed 7 true := by decide
def individual (resident : Bool) (months : Nat) := resident && decide (months ≥ 6)
-- @ 15989|灾害发生前已确立州内居所满六个月满足个人定义|非救济资格
theorem disaster : individual true 6 ∧ ¬ individual true 5 := by decide
def challenge (receipt investigated : Nat) := receipt ≤ investigated ∧ investigated ≤ receipt + 30
-- @ 16001|个人数据异议收件后第31日才调查超期|收件日为零点，不涉更正结果
theorem objection (d : Nat) : ¬ challenge d (d+31) := by unfold challenge; omega
def denial (elapsed : Nat) (timelyResponse : Bool) := decide (elapsed > 14) && !timelyResponse
-- @ 16009|分配申请逾14日无及时回复视为拒绝|不预测明示决定
theorem silent : denial 15 false ∧ ¬ denial 15 true := by decide
def timelyHousing (initial : Bool) (gapYears : Nat) := initial && decide (gapYears ≤ 5)
-- @ 16014|住房协议后续估价未隔超五年不能弥补起初无独立估价|只看首个间隔
theorem appraisal : ¬ timelyHousing false 4 ∧ timelyHousing true 5 := by decide
def waiverRequest (written signed scope reasons support : Bool) := written && signed && scope && reasons && support
-- @ 16023|特别需要申请虽签名并写明交易条文理由仍须支持文件|不推准予
theorem supportNeeded (w s c r : Bool) : waiverRequest w s c r false = false := by simp [waiverRequest]
abbrev component (tax debt : Nat) := 2*tax ≥ 3*debt
-- @ 16026|总预计税收满足1.5倍仍可能有单项不足|同年度分配债务，其他条件外置
theorem separated : component (10+20) (10+10) ∧ ¬ component 10 10 := by decide
def advance (days : Nat) (allUnits : Bool) := decide (days ≥ 2) && allUnits
-- @ 16043|医保变更投票通知提前两日仍不得漏掉应通知的谈判单位|仅处理发送
theorem bargaining : ¬ advance 2 false ∧ advance 2 true := by decide
abbrev auditTrigger (appropriation : Nat) := appropriation ≥ 500000
-- @ 16051|州机构单财政年度总拨款累计达到50万触发专项年度审计|不处理其他审计义务
theorem combined : auditTrigger (300000+200000) ∧ ¬ auditTrigger 300000 := by decide
def bonds (principal gap : Nat) (derivative fixedSpreadReset : Bool) :=
 decide (principal ≤ 250000000) && (!derivative || (fixedSpreadReset && decide (gap ≥ 5)))
-- @ 16056|合规预定指数利差重置间隔五年以上可过衍生品限制仍受本金上限约束|仅两项必要条件
theorem resets : bonds 250000000 5 true true ∧ ¬ bonds 250000001 5 true true ∧ ¬ bonds 1 4 true true := by decide
def considerUpdate (years : Nat) (censusChange : Bool) := decide (years ≥ 2) || censusChange
-- @ 16070|人口普查标准变更可使考虑更新早于两年|文本层重复，考虑不等于更新
theorem earlyCensus : considerUpdate 1 true ∧ ¬ considerUpdate 1 false := by decide
def pip (days : Nat) (plan waiver extension : Bool) := decide (days ≤ 45) && (plan || waiver || extension)
-- @ 17680|收到改善通知45日内申请延期可替代立即交计划|仅检验首次提交
theorem pipRequest : pip 45 false false true ∧ ¬ pip 46 false false true := by decide
abbrev resolution (urgent : Bool) (calendar business : Nat) := if urgent then business ≤ 3 else calendar ≤ 14
-- @ 17699|紧急加急申诉四工作日即可能超过时限而普通申诉未超|书面决定，普通路径与紧急路径分别示例
theorem separateClocks : resolution false 6 4 ∧ ¬ resolution true 6 4 := by decide
abbrev reporting (days : Nat) (agreedWritten : Option Nat) := days ≤ agreedWritten.getD 30
-- @ 17720|书面约定可替代被转介厂商默认30日答复期|假定委员会经执行主任有效约定
theorem negotiated : reporting 32 (some 35) ∧ ¬ reporting 32 none := by decide
def surcharge (bp : Nat) := 60000000 * bp / 10000
-- @ 17734|合资格医院分摊百分比每多一基点增加六千美元|基点可精确表示且比例合法
theorem extraBasisPoint (n : Nat) : surcharge (n+1) = surcharge n + 6000 := by unfold surcharge; omega
def evidence (practicable based : Bool) := !practicable || based
-- @ 17743|医疗必要性指引循证要求受可行性限定|只测最低标准中一项
theorem infeasible : evidence false false ∧ ¬ evidence true false := by decide
def applyWaiver (eligible prescribedNotice : Bool) (days : Nat) := eligible && prescribedNotice && decide (days ≤ 30)
-- @ 17792|符合条件者收到规定拒保通知第30自然日仍在申请窗口|只看首款，非批准
theorem enrollment : applyWaiver true true 30 ∧ ¬ applyWaiver false true 30 := by decide
def incompleteRisk (days : Nat) (allReceived : Bool) := !allReceived || decide (days > 5)
-- @ 17803|补充材料到第六工作日才收齐可被认定不全|届满后判断，保留主任裁量
theorem materials : incompleteRisk 6 true ∧ ¬ incompleteRisk 5 true := by decide
def registerGate (contracts risk : Bool) (revenue panel : Nat) := risk || (contracts && decide (revenue ≥ 25000000 ∧ panel > 15000))
-- @ 17808|缔约路径收入下限含等号但患者数严格超过，承担风险组织有独立路径|仅第一款登记测试，后款外置
theorem panel : ¬ registerGate true false 25000000 15000 ∧ registerGate true false 25000000 15001 ∧ registerGate false true 0 0 := by decide
def materialNotice (lead : Nat) (commission center ag : Bool) := decide (lead ≥ 60) && commission && center && ag
-- @ 17814|适用重大变更通知提前60日仍须覆盖三个接收机关|交易类型和其他例外外置
theorem recipients : ¬ materialNotice 60 true true false ∧ materialNotice 60 true true true := by decide
abbrev nurseCap (a b : Nat) := a ≤ 2 ∧ b ≤ 2
-- @ 17831|平均每名护士两名ICU患者不足以推出每人均合限|患者稳定性可进一步限制
theorem staffing : 3+1 = 2*2 ∧ ¬ nurseCap 3 1 := by decide
def assessmentNumerator (expense percent : Nat) := expense * 40 * percent
-- @ 17843|急症医院或门诊手术中心分摊比例10%对应总开支4%|分母10000，仅年度金额
theorem scaledExpense (x : Nat) : assessmentNumerator x 10 = x*400 := by unfold assessmentNumerator;omega
end MALicensing
#print axioms MALicensing.shortClock
#print axioms MALicensing.disaster
#print axioms MALicensing.objection
#print axioms MALicensing.silent
#print axioms MALicensing.appraisal
#print axioms MALicensing.supportNeeded
#print axioms MALicensing.separated
#print axioms MALicensing.bargaining
#print axioms MALicensing.combined
#print axioms MALicensing.resets
#print axioms MALicensing.earlyCensus
#print axioms MALicensing.pipRequest
#print axioms MALicensing.separateClocks
#print axioms MALicensing.negotiated
#print axioms MALicensing.extraBasisPoint
#print axioms MALicensing.infeasible
#print axioms MALicensing.enrollment
#print axioms MALicensing.materials
#print axioms MALicensing.panel
#print axioms MALicensing.recipients
#print axioms MALicensing.staffing
#print axioms MALicensing.scaledExpense
