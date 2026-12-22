import Std
namespace MA.ExecutiveDuties
inductive Staff where | deputy (rank : Nat) | stateField | authorityField
def covered : Staff → Bool
 | .deputy n => decide (2≤n ∧ n≤4)
 | .stateField | .authorityField => true
def removal (s : Staff) (cause : Bool) := covered s && cause
--@ 18890 | 任命权限与有因免职不同，列举含第二至第四副职及两类现场主管，不从本节推出第一副职权限 | 正当事由已认定，裁量未转为强制
theorem appointment : covered (.deputy 2) ∧ ¬removal (.deputy 2) false ∧
 removal (.deputy 4) true ∧ ¬removal (.deputy 1) true ∧
 removal .stateField true ∧ removal .authorityField true := by decide
abbrev budget (annual supplementary : Bool) (q1 q2 q3 q4 : Nat) :=
 (annual ∨ supplementary) ∧ 0<q1 ∧ 0<q2 ∧ 0<q3 ∧ 0<q4
--@ 19156 | 全年累计四次更新不保证逐季提交，首季缺报无法由末季两次弥补 | 完整四季，年度或补充预算已按适用情形递交地方服务部门，未推断季度具体日期
theorem distribution (k : Nat) : budget true false 1 1 1 1 ∧
 ¬budget true false 0 1 1 (k+2) := by simp [budget]
abbrev displaced (privateOwner privateOperator imposedHere landOnlyRealty : Bool) :=
 (privateOwner || privateOperator) && imposedHere && !landOnlyRealty
--@ 19396 | 私有与私营择一即可触发按量收费替代，本地单就土地征收的不动产税保留，异地征费不在替代范围 | 限残余废物处理设施，收费经合规条例规定，未处理混合地上物估值
theorem volume : displaced false true true false ∧ displaced true false true false ∧
 ¬displaced true true true true ∧ ¬displaced true true false false := by decide
abbrev advocate (internal adopt necessary valid : Bool) :=
 internal ∧ (adopt → necessary ∧ valid)
--@ 19538 | 制订内部程序属独立义务，合规制定外部规则不能替代，暂不行使制定权也可满足内部义务 | valid代表第30A章程序，internal指适当的内部程序
theorem rulemaking : advocate true false true false ∧ ¬advocate false true true true ∧
 ¬advocate true true true false := by decide
abbrev zoned (state town : Bool) := state && town
--@ 19891 | 州章许可与地方分区独立并存的模型内，州许可不能消除地方限制 | 本章不取代地方分区，假定另无优先法且两项都适用，未判断具体项目
theorem separate : ¬zoned true false ∧ zoned true true := by decide
abbrev blocked (adequacy recovery : Bool) := adequacy && !recovery
--@ 20072 | 非第5节追偿诉讼中的充分性审查受阻；追偿诉讼仅解除这项禁止 | 限部门采取的紧急缓解响应，不从例外直接推导管辖权
theorem review : blocked true false ∧ ¬blocked true true ∧ ¬blocked false false := by decide
abbrev terminal (schedule requirements dock load unload : Bool) :=
 !(schedule && requirements) && (dock || load || unload)
--@ 20086 | 不合联邦双壳时间表时即使仅卸载也在限制内，不符实质要求而仅靠泊亦同 | 合规性由外部法确定，地点为州内海运终端
theorem doubleHull : terminal false true false false true ∧ terminal true false true false false ∧
 ¬terminal true true true true true := by decide
abbrev assignment (secretary internal aim : Bool) := secretary && internal && aim
--@ 20518 | 仅有秘书批准不能转派至部门外，效率目的也不豁免批准 | 限主任依本款转派的联邦职责，不含其他授权
theorem inside : ¬assignment true false true ∧ ¬assignment false true true ∧ assignment true true true := by decide
abbrev limited (specificOnly : Bool) (specific damages : Bool) := specificOnly → specific ∧ ¬damages
--@ 20635 | 二级市场披露协议可把违约救济限于实际履行，未作此限时本条不能单独排除损赔 | 仅比对假设的合同救济组合，不肯定独立损赔请求权
theorem disclosure : limited true true false ∧ ¬limited true true true ∧ limited false true true := by decide
abbrev participate (yes total : Nat) (resolution : Bool) :=
 resolution ∨ (yes≤total ∧ total<2*yes)
--@ 20638 | 适格委员会偶数票平分未达到多数，另有经授权立法机关决议途径 | total是合法确定的分母，resolution仅在该机关路径适用时为真，不混合机关凑票
theorem majority (n : Nat) (h : 0<n) : ¬participate n (2*n) false ∧
 participate (n+1) (2*n) false ∧ participate n (2*n) true := by simp [participate]; omega
abbrev certified (report oct : Nat) (amount name address : Bool) :=
 report≤oct ∧ amount ∧ name ∧ address
abbrev paid (received pay : Nat) := received≤pay ∧ pay≤received+30
--@ 20667 | 十月一日完整认证后通知迟到时，从认证日起算可能误判逾期，缺地址仍不是完整认证 | 第9A节评征，公司收到专员通知日起算，以序日代表日期无顺延
theorem assessment (oct recv : Nat) (h : oct<recv) :
 certified oct oct true true true ∧ ¬certified oct oct true true false ∧
 paid recv (recv+30) ∧ ¬paid oct (recv+30) := by simp [certified,paid]; omega
abbrev forbidden (owned operated replacing unable : Bool) (efficiency mean : Nat) :=
 owned ∧ operated ∧ replacing ∧ ¬unable ∧ efficiency≤mean
--@ 20723 | 达到同级新车平均效率仍未超过均值，无法履行任务的例外会改变结论 | 联邦分类与均值外给，unable指购入超均车辆会无法履行预定职责，未判断其他采购法
theorem average (m : Nat) : forbidden true true true false m m ∧
 ¬forbidden true true true true m m ∧ ¬forbidden true false true false m m ∧
 ¬forbidden true true true false (m+1) m := by simp [forbidden]
abbrev hearing (present leads designated : Bool) := if present then leads else designated
--@ 20764 | 专员在场时指定职员并不能替代亲自主持，不在场时须指定部门雇员 | 限专员主持与指定职责，不判听证效力
theorem chair : ¬hearing true false true ∧ hearing false false true ∧ ¬hearing false false false := by decide
abbrev psych (director accredited : Bool) (degree : Nat) :=
 accredited ∧ (if director then degree=3 else 2≤degree)
--@ 20800 | 受认可院校心理学硕士满足首席心理学家的学历下限但非心理研究主任要求 | 硕士编码2博士3，仅比报考学历，不含其他职位
theorem qualifications : psych false true 2 ∧ ¬psych true true 2 ∧
 psych true true 3 ∧ ¬psych false false 3 := by decide
abbrev digital (immediate longTerm refreshed published : Bool) :=
 immediate && longTerm && refreshed && published
--@ 21763 | 公开旧版计划无法弥补未年度更新，更新但缺长期投资同样不全 | 州级信息技术计划，published指在州网站公布
theorem planning : ¬digital true true false true ∧ ¬digital true false true true ∧ digital true true true true := by decide
abbrev exempt (participant application support : Bool) := participant && (application || support)
--@ 21855 | 参加者的证明附件单独出现仍适用强制披露豁免，不限申请表本身 | 仅所列公共记录义务，不判断其他信息渠道
theorem privacy : exempt true false true ∧ exempt true true false ∧ ¬exempt true false false := by decide
abbrev property (countyPurchased custody mainUse : Bool) :=
 countyPurchased && (custody || mainUse)
--@ 22152 | 县购置且主要供司法使用即使不由其保管也进入州所有司法控制范围，仅有保管而非县购不足 | 限列举财物，不涉及其他所有权依据
theorem ownership : property true false true ∧ property true true false ∧ ¬property false true true := by decide
def revert (prior current method accepted : Nat) := if method=accepted then prior else current
--@ 22479 | 依法同方式撤销后回到接受前适用范围，并不当然恢复全面适用 | prior是受第31章约束的事项数，授权程序均满足，未成功则维持原状为模型假设
theorem priorScope (prior curr method full : Nat) (h : prior<full) :
 revert prior curr method method < full := by simpa [revert] using h
end MA.ExecutiveDuties
#print axioms MA.ExecutiveDuties.appointment
#print axioms MA.ExecutiveDuties.distribution
#print axioms MA.ExecutiveDuties.volume
#print axioms MA.ExecutiveDuties.rulemaking
#print axioms MA.ExecutiveDuties.separate
#print axioms MA.ExecutiveDuties.review
#print axioms MA.ExecutiveDuties.doubleHull
#print axioms MA.ExecutiveDuties.inside
#print axioms MA.ExecutiveDuties.disclosure
#print axioms MA.ExecutiveDuties.majority
#print axioms MA.ExecutiveDuties.assessment
#print axioms MA.ExecutiveDuties.average
#print axioms MA.ExecutiveDuties.chair
#print axioms MA.ExecutiveDuties.qualifications
#print axioms MA.ExecutiveDuties.planning
#print axioms MA.ExecutiveDuties.privacy
#print axioms MA.ExecutiveDuties.ownership
#print axioms MA.ExecutiveDuties.priorScope
