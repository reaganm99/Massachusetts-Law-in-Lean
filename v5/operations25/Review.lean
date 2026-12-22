import Std
namespace MAOperations
def waiverAuthority (demonstratedCause commonwealthInterest : Bool) := demonstratedCause || commonwealthInterest
-- @ 16078|即使请求方未证明正当事由，SSPO认定符合州利益也可个案豁免|授权不等于已经豁免
theorem waiver (cause interest : Bool) : waiverAuthority cause interest = false ↔ cause = false ∧ interest = false := by simp [waiverAuthority]
abbrev preReleaseWindow (decision release : Nat) := decision ≤ release ∧ release ≤ decision+12
-- @ 16082|拘禁或民事收容对象预期释放推迟可使原最终分级日期早于一年窗口|按月周年，仅测释放前，不适用于建议阶段
theorem rescheduled (d : Nat) : preReleaseWindow d (d+12) ∧ ¬preReleaseWindow d (d+13) := by unfold preReleaseWindow;omega
def training (dealer passed : Bool) (days : Nat) := (dealer && passed, passed && decide (days ≤ 60))
-- @ 16117|经销商完成指定培训不等于自通知起60日内完成|仅区分准入必要项与时限，不推自动准入
theorem belated : training true true 61 = (true,false) ∧ training false true 60 = (false,true) := by decide
abbrev literalSalary (s : Nat) := s > 75000 ∨ s < 75000
abbrev highBand (s : Nat) := s ≥ 75000
-- @ 16131 16135|年薪恰75000时11.06字面高于或低于都不适用，11.10却归入含等号档|仅就业筛查，措辞缺口，非相反义务
theorem equalityGap (s : Nat) : ¬literalSalary s ∧ highBand s ↔ s = 75000 := by unfold literalSalary highBand;omega
def subjectGate (age : Nat) (reached17BeforeCutoff superiorAdult transferredAdult : Bool) :=
 decide (age ≥ 18) || reached17BeforeCutoff || (decide (age < 18) && (superiorAdult || transferredAdult))
-- @ 16143|未满18且无2013年9月18日前满17经历仍可因移送后成人审判满足年龄项|仅CORI定义年龄项
theorem adultCase : subjectGate 17 false false true ∧ ¬subjectGate 17 false false false := by decide
def housing (monthsAfterSignature : Nat) (authorizedAgain : Bool) := (decide (monthsAfterSignature < 12),authorizedAgain)
-- @ 16175|住房确认书仍在签字后一年最低保存期不授权再次调取|再次请求法源授权独立，程序要求另计
theorem repeatHousing : housing 8 false = (true,false) ∧ housing 13 false = (false,false) := by decide
def principal (age : Nat) (charged convicted disciplineFelony : Bool) := decide (age ≥ 18) && (charged || convicted) && disciplineFelony
-- @ 16198|年满十八学生尚仅被控也可落入校长披露路径，但须是可能导致停学或开除的重罪|仅向法定校方人员，依法判断适格重罪
theorem scopeLimit : principal 18 true false true ∧ ¬principal 18 true true false ∧ ¬principal 17 true true true := by decide
def researchEnd (completionOrTermination : Nat) := completionOrTermination+36
-- @ 16209|保密协议原件保管从研究完成或终止另起三年，中途结束不能按开工日算|负责人保存，月份周年
theorem researchRetention (start stop : Nat) (h : stop > start) : researchEnd stop > start+36 := by unfold researchEnd;omega
def vnr (monthsSinceExit : Nat) (express written : Bool) := (decide (monthsSinceExit < 12), !(express && written))
-- @ 16219|用户离职满一年确认书最低保存期结束并不解除登记状态保密|第二项为缺少本人明确书面授权
theorem confidentiality : vnr 13 true false = (false,true) ∧ vnr 13 true true = (false,false) := by decide
def filing (special151C : Bool) (known shouldKnow filed : Nat) : Option Bool :=
 if special151C then none else some (decide (filed ≤ min known shouldKnow + 300))
-- @ 16226|应知早于实知可使实知后300日内仍迟延，151C另依专法|行为已发生，无连续行为等例外，未建模顺延
theorem constructiveKnowledge (t : Nat) :
 filing false (t+2) t (t+301) = some false ∧ filing true t t (t+301) = none := by
  simp [filing]
abbrev actionLead (inquiry demand : Nat) := inquiry ≥ 30 ∧ demand ≥ 30
-- @ 16250|须兼作履行询问和催告的执行情形，提前期不能合并计足|假定终局令未履行且两项均适用
theorem independentLeads (n : Nat) : ¬actionLead n 29 := by unfold actionLead;omega
def feeInstruction (annual prerequisite waiver referral : Bool) := annual && prerequisite && waiver && referral
-- @ 16256|年度培训收费指示还须包含排期前要求、减免及转介信息|不推个别减免权
theorem missingReferral (a p w : Bool) : ¬feeInstruction a p w false := by simp [feeInstruction]
def commissionFees (queries hearingDays : Nat) := 10*queries + 25*hearingDays
-- @ 16260|数据库查询与可提供的数字听证复制分别按次及听证日收费，两日与五次等额|仅列示费率，不解读扫描异常的每页金额
theorem feeUnits (q d : Nat) : commissionFees (q+5) d = commissionFees q (d+2) := by unfold commissionFees;omega
def access (afterMarch1991 : Bool) (units : Nat) (entry paths : Bool) := afterMarch1991 && decide (units ≥ 3) && !(entry && paths)
-- @ 16264|1991年3月以后新建三户住宅只有无障碍入口而无公共通路仍有欠缺|仅基础通行两项，不排除其他义务
theorem commonPaths : access true 3 true false ∧ ¬access true 2 true false := by decide
def employee (full part domestic contractor : Bool) := (full || part) && !domestic && !contractor
-- @ 16267|兼职不当然排除雇员身份，但个人家务与独立承包另有排除|不处理亲属索赔限制和年龄上位法
theorem employment : employee false true false false ∧ ¬employee false true true false ∧ ¬employee true false false true := by decide
def maternalFloor (eligible : Bool) (disability policy : Nat) := eligible && decide (disability < 8 ∨ policy < 8)
-- @ 16269|符合105D时分娩相关失能不足八周或政策导致不足均可触发八周保障|仅归档条款，未合并后法
theorem leaveFloor : maternalFloor true 7 10 ∧ maternalFloor true 10 7 ∧ ¬maternalFloor false 7 7 := by decide
def childEnd (dependencyLossAge : Nat) := min 26 (dependencyLossAge+2)
-- @ 16271|特定同住子女在24岁前丧失税务依赖时较早截止点先于26岁|整岁周年，亲子关系已证明，其他路径另计
theorem earlierEnd (a : Nat) : childEnd a < 26 ↔ a < 24 := by unfold childEnd;omega
def lateCharge (days : Nat) (charged separate laterIdentified : Bool) :=
 decide (days > 30) && charged && !(separate && laterIdentified)
-- @ 16275|账单逾期另收滞纳金时须分列且后续发票标明，逾期本身不强制收费|仅收费后的开票欠缺
theorem laterInvoice : lateCharge 31 true true false ∧ ¬lateCharge 31 false false false := by decide
def municipalExit (joining : Bool) (joinDate jointTermination : Nat) := if joining then joinDate else jointTermination
-- @ 16282|地方加入19条医疗覆盖按加入日终止原寿险和牙险，退出覆盖则按共同确定日终止原教师资格|分支事件及其对应终止对象不同
theorem differentDates (j w : Nat) (h : j ≠ w) : municipalExit true j w ≠ municipalExit false j w := h
abbrev feeCap (premium fee : Nat) := 100*fee ≤ premium
-- @ 16284|按含管理费总成本算百分之一可超过保费基数上限|同单位无舍入
theorem feeBase (f : Nat) (h : f > 0) : feeCap (99*f+f) f ∧ ¬feeCap (99*f) f := by unfold feeCap;omega
def needsOption (minutes : Nat) (localChoice : Bool) := decide (minutes < 1125) && !localChoice
-- @ 16291|民选地方雇员周工时恰18.75小时不触发低工时地方选择限制|按分钟，不推其他承保资格
theorem elected : needsOption 1124 false ∧ ¬needsOption 1125 false ∧ ¬needsOption 1124 true := by decide
def deemedAdverse (elapsed : Nat) (issued : Option Nat) := decide (elapsed > 60) && !(issued.any (· ≤ 60))
-- @ 16317|复核申请收件逾60日没有及时书面认定即视为不利|仅未及时出具效果，不推实体裁定
theorem findings : deemedAdverse 61 none ∧ deemedAdverse 61 (some 61) ∧ ¬deemedAdverse 61 (some 60) := by decide
abbrev amendment (distribution vote : Nat) (voteCompliant : Bool) := distribution+7 ≤ vote ∧ voteCompliant = true
-- @ 16322|即使表决方式合格，修订案仅提前六日分发仍不足|一周按七天，表决规则外置
theorem council (t : Nat) : ¬amendment t (t+6) true := by unfold amendment;omega
abbrev jointCommittee (board council : Nat) := board ≥ 2 ∧ council ≥ 2
-- @ 16325|两机关各至少两位指定成员，合计正好四人时必须均分|代理参与不改变组成
theorem balanced (b c : Nat) (sum : b+c=4) : jointCommittee b c ↔ b=2 ∧ c=2 := by unfold jointCommittee;omega
abbrev retention (revenue surplus kept : Nat) := kept ≤ surplus ∧ 5*kept ≤ revenue
-- @ 16330|非营利承包商保留上限以收入而非净盈余为分母，低盈余可能全额在上限内|合格服务，OSD仍须核准金额与用途
theorem revenueBase (r s : Nat) (h : 5*s ≤ r) (pos : s>0) : retention r s s ∧ ¬retention s s s := by unfold retention;omega
def general (cost : Nat) (exempt atRisk : Bool) := decide (cost ≥ 10000000) && !exempt && !atRisk
def subBid (cost trade threshold : Nat) (exempt atRisk filed : Bool) := general cost exempt atRisk && filed && decide (trade ≥ threshold)
-- @ 16336 16393|达到千万项目线可触发总包预审却未满足指定分包工种门槛|均为44A合同，44F门槛从外部输入
theorem subthreshold (t : Nat) : general 10000000 false false ∧ ¬subBid 10000000 t (t+1) false false true := by simp [subBid,general]
-- @ 16393|风险型施工管理模式排除本章总承包预审，不因金额提高恢复|仅149A适用模式
theorem riskMode (n : Nat) : ¬ general n false true := by simp [general]
def extraNotice (value : Nat) (interest : Bool) := interest && decide (value > 100000)
-- @ 16350|不动产权益取得或处分恰十万不触发该项追加通知|仅法定追加收件人门槛
theorem property : ¬extraNotice 100000 true ∧ extraNotice 100001 true := by decide
def projectScaled (a b : Nat) (increase : Bool) := if increase then 18*(a+b) else 13*(a+b)
-- @ 16361|两项合同均值由130%提至180%增加两项总值四分之一|分母20，假定提额程序适用且保证额度未约束
theorem meanIncrease (a b : Nat) : projectScaled a b true = projectScaled a b false + 5*(a+b) := by simp [projectScaled];omega
def debar (months : Nat) (necessary proportionate : Bool) := decide (months ≤ 60) && necessary && proportionate
-- @ 16376|禁投期限虽合比例且有必要也不能超过五年|周年月，专业判断外置
theorem maximum : ¬debar 61 true true ∧ ¬debar 60 true false := by decide
def timelyEvaluation (trigger submitted : Nat) (interimSent : Bool) := (decide (trigger ≤ submitted ∧ submitted ≤ trigger+70),interimSent)
-- @ 16379|完工后及时提交评价不等于已向承包商送交中期评价|常规完工场景，另有解约触发
theorem midpoint (t : Nat) : timelyEvaluation t (t+70) false = (true,false) := by simp [timelyEvaluation]
end MAOperations
#print axioms MAOperations.waiver
#print axioms MAOperations.rescheduled
#print axioms MAOperations.belated
#print axioms MAOperations.equalityGap
#print axioms MAOperations.adultCase
#print axioms MAOperations.repeatHousing
#print axioms MAOperations.scopeLimit
#print axioms MAOperations.researchRetention
#print axioms MAOperations.confidentiality
#print axioms MAOperations.constructiveKnowledge
#print axioms MAOperations.independentLeads
#print axioms MAOperations.missingReferral
#print axioms MAOperations.feeUnits
#print axioms MAOperations.commonPaths
#print axioms MAOperations.employment
#print axioms MAOperations.leaveFloor
#print axioms MAOperations.earlierEnd
#print axioms MAOperations.laterInvoice
#print axioms MAOperations.differentDates
#print axioms MAOperations.feeBase
#print axioms MAOperations.elected
#print axioms MAOperations.findings
#print axioms MAOperations.council
#print axioms MAOperations.balanced
#print axioms MAOperations.revenueBase
#print axioms MAOperations.subthreshold
#print axioms MAOperations.riskMode
#print axioms MAOperations.property
#print axioms MAOperations.meanIncrease
#print axioms MAOperations.maximum
#print axioms MAOperations.midpoint
