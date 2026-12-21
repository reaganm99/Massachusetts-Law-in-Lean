import Std
namespace MA.Assembly
def majority (yes total : Nat) := decide (0 < total ∧ yes ≤ total ∧ total < 2*yes)
def twoThirds (yes total : Nat) := decide (0 < total ∧ yes ≤ total ∧ 2*total ≤ 3*yes)
def proposal (senate house : Nat) := majority senate 40 && twoThirds house 240
def revision (a b c d yes total : Nat) (recorded published : Bool) :=
 proposal a b && recorded && published && proposal c d && majority yes total
def referral (a b yes total : Nat) (rollCall : Bool) :=
 majority a 40 && majority b 240 && rollCall && majority yes total
--@ 18313 18376 | 两种已废程序在两院均全员投票且两届票数相同时，普通提交可成但修宪不足的众院区间为121至159票 | 假设40与240名有效表决者，仅比较门槛，人民投票及记录公布已满足，席数不作同期事实断言
theorem thresholds (b : Nat) :
 (referral 21 b 51 100 true ∧ ¬ revision 21 b 21 b 51 100 true true) ↔
 121 ≤ b ∧ b ≤ 159 := by simp [referral,revision,proposal,majority,twoThirds]; omega
--@ 18313 | 两届合计三分之二不足以代替逐届三分之二，第二届少一票不能用第一届多一票抵 | IX历史程序，假设上院与公投满足要求
theorem aggregation :
 twoThirds (161+159) (240+240) ∧ ¬ revision 21 161 21 159 51 100 true true ∧
 revision 21 160 21 160 51 100 true true ∧ ¬ revision 21 160 21 160 51 100 true false := by decide
def effective (later : Option Nat) := max 30 (later.getD 30)
--@ 18376 | 经提交并在下一次通常选举通过后，三十日届满前指定日不能提前生效，较晚日则推后 | XLII历史规则，把不符合更迟要求的日期退回一般期限，仅机理测试
theorem later (d : Nat) : effective none < effective (some d) ↔ 30 < d := by
 simp [effective]; omega
--@ 18419 18313 | 1795年召集制宪会议以到场投票者三分之二为门槛，而IX最终民决为投票者过半，前者推出后者且反向不成立 | 只对照同一票数下的不同程序环节，1795为一次性历史表决
theorem convention (y t : Nat) :
 (twoThirds y t → majority y t) ∧ majority 6 10 ∧ ¬ twoThirds 6 10 := by
 simp [majority,twoThirds]; omega

def location (townLocations outside : Nat) (authorized : Bool) :=
 authorized && decide (townLocations > 1 ∧ outside = 0)
--@ 18393 | 立法获准设置多处选举场所不消除各会址均须在镇界内的限定 | 仅多地点授权，不否定单地点的一般依据，另须遵守召集方式
theorem electionSites (n m : Nat) :
 location n m true ↔ n ≥ 2 ∧ m = 0 := by simp [location]; omega
def recess (prior extra : Nat) (advice : Bool) := advice && decide (prior+extra ≤ 90)
def relocate (disease danger inState mostConvenient : Bool) :=
 (disease || danger) && inState && mostConvenient
--@ 18480 | 单一休会期分段延期不能逐段各算九十日，因疫病或健康危险改会址仍限州内最便利处 | 历史原文，假定顾问建议具备，延期按同一次休会累计，另行修正待比对
theorem prorogation (x : Nat) :
 (recess 60 x true ↔ x ≤ 30) ∧ ¬ recess 60 31 true ∧
 relocate false true true true ∧ ¬ relocate true false false true := by
 simp [recess,relocate]; omega
def provision (reasonable welfare contrary : Bool) (_penalty : Bool) :=
 reasonable && welfare && !contrary
def appointments (civil otherwiseSpecified annual standing : Bool) :=
 civil && !otherwiseSpecified && (annual || standing)
--@ 18449 | 立法是否带处罚不改变不得违反宪法的约束，法定常规任命途径也不覆盖宪法另有规定的文职 | 本条一般授权的局部必要条件，合理性、公共福利和冲突各由外部给定
theorem competence (p : Bool) :
 ¬ provision true true true p ∧ provision true true false p ∧
 appointments true false false true ∧ ¬ appointments true true false true := by cases p <;> decide
def legislation (senate house assembled authority : Bool) :=
 senate && house && assembled && authority
def published (parchment deposited firstEdition laterEdition : Bool) :=
 parchment && deposited && firstEdition && laterEdition
--@ 18417 18421 | 制定语须同时提及参众两院等要素，不能用具备制定语替代宪法羊皮纸存档和后续法典版本前置印刷 | 两类独立形式义务，测试一个初版与一个后版，非完整逐字检查，不直接判定立法效力
theorem publication : legislation true true true true ∧ ¬ legislation false true true true ∧
 ¬ published true true true false ∧ ¬ published false true true true ∧ published true true true true := by decide
def judicial (inState inhabitants residing brought : Bool) (_criminal : Bool) :=
 inState || inhabitants || residing || brought
def oath (pending controversy truth : Bool) := (pending || controversy) && truth
--@ 18448 | 事项不在州内发生时，所涉当事人被带入州内仍可触及设院授权文字，民刑不改变这一点，另有宣誓取证目的限制 | 只测试立法设院及法庭取证权限文字，非具体案件对人管辖或送达判定
theorem courts (c : Bool) :
 judicial false false false true c ∧ ¬ judicial false false false false c ∧
 ¬ oath true true false ∧ oath true false true := by cases c <;> decide
def accounting (threeMonths request commander plansAsked : Bool) :=
 (threeMonths || request, commander && plansAsked)
--@ 18488 | 三个月主动报告和临时索报并行，要塞图纸只在指挥官受索时触发，定期报告不等于附图义务 | 仅测报告与图纸触发，不处理情报转送和已删旧官职
theorem stores (period asked officer maps : Bool) :
 ((accounting period asked officer maps = (true,false)) ↔
 (period ∨ asked) ∧ ¬(officer ∧ maps)) := by
 cases period <;> cases asked <;> cases officer <;> cases maps <;> decide
def salary (permanent byLaw insufficient : Bool) (previous proposed : Nat) :=
 permanent && byLaw && (!insufficient || decide (previous < proposed))
--@ 18489 | 州长和最高司法法院法官薪俸若已认定不足，仅维持原额不满足增额要求，条文未给固定增幅 | 一次调整、同一价值单位，假定议会确认不足；不推论任意正增幅都足够
theorem enlargement (p q : Nat) :
 (salary true true false p q ∧ ¬ salary true true true p q) ↔ q ≤ p := by simp [salary]


#print axioms MA.Assembly.thresholds
#print axioms MA.Assembly.aggregation
#print axioms MA.Assembly.later
#print axioms MA.Assembly.convention
#print axioms MA.Assembly.electionSites
#print axioms MA.Assembly.prorogation
#print axioms MA.Assembly.competence
#print axioms MA.Assembly.publication
#print axioms MA.Assembly.courts
#print axioms MA.Assembly.stores
#print axioms MA.Assembly.enlargement
end MA.Assembly
