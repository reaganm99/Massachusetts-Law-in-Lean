import Std
namespace MA.SmartGrowth
abbrev redevelopment (cost old : Nat) (conversion : Bool) :=
 old<2*cost ∨ conversion
abbrev qualifies (taxable after zoningPermit : Bool) (cost old : Nat) (conversion : Bool) :=
 taxable ∧ after ∧ zoningPermit ∧ redevelopment cost old conversion
--@ 24986 | 成本恰为原评估值一半时，非住宅转住宅仍可符合重大改建，单靠成本不行 | 已纳地方房产税、在合格区采纳规划后获许可，限改建分支
theorem equality (c : Nat) :
 qualifies true true true c (2*c) true ∧ ¬qualifies true true true c (2*c) false ∧
 ¬qualifies false true true c (2*c) true := by simp [qualifies,redevelopment]
def amount (cost revenue aid : Nat) := cost - (revenue+aid)
--@ 24986 24987 | 逐学区先取正差再相加会严格高估市镇结果，当且仅当一个区有缺口另一区有严格盈余 | 两区成本各按本区学生数与人均支出计算，收入和增援合计拆作任意两份用于检验错误算法，2008财政年后合格市镇，先于拨款折算
theorem pooling (c d x y : Nat) :
 amount c x 0 + amount d y 0 > amount (c+d) (x+y) 0 ↔
 (x<c ∧ d<y) ∨ (y<d ∧ c<x) := by unfold amount; omega
--@ 24986 24987 | 把新增第70章援助同时漏算和重复扣减各自产生偏差的精确条件不同 | 本地教育收入已按上一财年比例计算，援助含应分摊的区域款，非负计量
theorem aidErrors (c r a : Nat) :
 (amount c r 0 > amount c r a ↔ r<c ∧ 0<a) ∧
 (amount c r (a+a) < amount c r a ↔ r+a<c ∧ 0<a) := by unfold amount; omega
--@ 24986 24987 | 两区各一名学生、人均支出100与200，补偿120时按人数平分各60，不按成本权重40和80 | 收入加援助180，单位可缩放，足额拨款，净学校支出分配
theorem equalStudents :
 let pay := amount (1*100 + 1*200) 120 60
 pay=120 ∧ 60*2=pay*1 ∧ 40*2≠pay*1 ∧ 40*300=pay*100 := by decide
abbrev dataReady (certified vehicles education localData : Bool) :=
 certified && vehicles && education && localData
--@ 24988 | 单有学生住所认证和教育计算不等于地方服务部门已收齐数据 | 车辆校核和地方收入计算分开，其他材料已齐，仅判本款最终计算条件
theorem inbound : ¬dataReady true false true true ∧ ¬dataReady true true true false ∧
 dataReady true true true true := by decide
def fundedNumerator (own total budget : Nat) := own * min total budget
--@ 24987 24988 | 全州恰为两个市镇有应补额，按比例分配的两项分子相加恰等于可付总额乘共同分母 | 两市金额由正差公式产生，共同分母非零时用于还原有理数，无货币舍入。拨款足额则不超名义应补额
theorem conservation (x y b : Nat) :
 fundedNumerator x (x+y) b + fundedNumerator y (x+y) b =
 (x+y) * min b (x+y) := by simp only [fundedNumerator,←Nat.add_mul,Nat.min_comm b]
--@ 24987 24988 | 分别对每个市镇按总预算封顶可能超支，两地各需80而预算100时应按比例各50 | 两地为仅有的申请者，完整数据和合法拨款
theorem capError : min 80 100 + min 80 100 > 100 ∧
 fundedNumerator 80 160 100 = 50*160 := by decide
--@ 24988 | 预算仅一个最小单位且两市权重相等时，精确同比例与整数全额分配不相容 | 揭示舍入需额外约定，不断言现实支付制度矛盾
theorem indivisible : ¬∃ x y : Nat, x+y=1 ∧ x=y := by
 rintro ⟨x,y,h,e⟩; omega
--@ 27141 | 学校委员会失职致镇承担相应没收才可走扣留报酬支路，单有损失不够 | 有因果关系的失职为外给事实，扣留为裁量
theorem committee :
 let power := fun (loss defaultCause : Bool) => loss && defaultCause
 power true true ∧ ¬power true false ∧ ¬power false true := by decide
end MA.SmartGrowth
#print axioms MA.SmartGrowth.equality
#print axioms MA.SmartGrowth.pooling
#print axioms MA.SmartGrowth.aidErrors
#print axioms MA.SmartGrowth.equalStudents
#print axioms MA.SmartGrowth.inbound
#print axioms MA.SmartGrowth.conservation
#print axioms MA.SmartGrowth.capError
#print axioms MA.SmartGrowth.indivisible
#print axioms MA.SmartGrowth.committee
