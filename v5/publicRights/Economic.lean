import Std
namespace MA.EconomicGates
abbrev scope (covered gross : Nat) := gross < 5*covered ∧ 2500000 < covered
abbrev event (entered renewed amended : Bool) := entered || renewed || amended
abbrev action (covered gross : Nat) (linked loss occurred eventOK : Bool) (file anniversary : Nat) :=
 scope covered gross ∧ linked ∧ loss ∧ occurred ∧ eventOK ∧ file≤anniversary
--@ 30501 | 对给定总销售额，最少覆盖销售额是总额整除五与250万美分两者的较大者加一分 | 同一年，汽油及相关产品协议，美分计，未要求阈值一定可达
theorem minimumSales (c g : Nat) : scope c g ↔ max (g/5) 2500000 + 1 ≤ c := by
 unfold scope; omega
--@ 30501 | 全部销售都可计入时，存在合格覆盖额当且仅当总销售额严格超过25000美元 | 仅§2条件，整数分，不蕴含实际存在此协议
theorem possible (g : Nat) : (∃ c, c ≤ g ∧ scope c g) ↔ 2500000 < g := by
 constructor
 · rintro ⟨c,h,b⟩; unfold scope at b; omega
 · intro h; exact ⟨g,Nat.le_refl g,by unfold scope; omega⟩
--@ 30501 30514 30509 30513 | 旧协议经1972年11月1日当日修改，可按§9越过生效门槛。仅有列举违法且未造成损失，或超过一周年，均不能走此损害赔偿路径 | 假定协议涉汽油，四项之一下的因果关系外给，已依法起算无中止，周年日用外给序号表示
theorem damages : action 2500001 12500000 true true true (event false false true) 366 366 ∧
 ¬action 2500001 12500000 true false true true 366 366 ∧
 ¬action 2500001 12500000 true true true true 367 366 ∧
 ¬action 2500001 12500000 true true true (event false false false) 366 366 := by decide
--@ 30501 30509 30513 | 同一协议覆盖销售额不变，扩大未覆盖销售使占比恰降到20%时，赔偿路径会消失 | 两种假设年度情形，其他条件满足，不排除其他请求权
theorem dilution (c : Nat) (h : 2500000<c) :
 action c (5*c-1) true true true true 1 2 ∧ ¬action c (5*c) true true true true 1 2 := by
 simp [action,scope]; omega
abbrev ordinary (actOverride regOverride : Bool) := !actOverride && !regOverride
--@ 23698 23705 | 2021年起税年与2026年起税年分别设门槛，两章共同适用的年份中法条明示覆盖和获授权规章明示覆盖均会阻断转引 | 指执行日已到2026年6月12日后、两税种各自有适格主体。只比征管转引，不断言重复课税
theorem parallel (year : Nat) (a r : Bool) :
 ((2021≤year ∧ ordinary a r) ∧ (2026≤year ∧ ordinary a r)) ↔
 2026≤year ∧ a=false ∧ r=false := by simp [ordinary] <;> grind
--@ 23691 | 两段税年时长合计满12个月，不排除各自须按短期规章处理 | 各为独立合法税年、按整月计
theorem splitTax (n : Nat) (h : 0<n ∧ n<12) : 12-n<12 ∧ n+(12-n)=12 := by omega
--@ 23937 23938 | 仅到期未付不能触发已缴税未来权益抵免，已缴且后续税应付时余额恰在归属额小于后税时为正 | 条件税制模型，不断言适用于当代遗产；未计利息和延期，先后次序外给
theorem futureCredit (part later : Nat) (paid : Bool) (h : later>0) :
 later - (if paid then min part later else 0)>0 ↔ paid=false ∨ part<later := by
 cases paid <;> simp <;> omega
--@ 26753 | 两税年分配总额达标不能补足首年缺口 | 每年避免联邦税的金额已按外部法算定，假定无跨年结转，均符合组织目的
theorem charity (x y : Nat) (h : 0<x) : x-1+(y+1)=x+y ∧ ¬(x≤x-1 ∧ y≤y+1) := by omega
abbrev waiver (surrenders settlement : Bool) := surrenders && !settlement
--@ 37826 | 消费者事先放弃、争议和解放弃、纯增加保护三个分支可区分 | 仅本章权利，未处理混合条款的可分性，不断言和解必有效
theorem waiverCases : waiver true false ∧ ¬waiver true true ∧ ¬waiver false false := by decide
abbrev daily (isTrust words misuse : Bool) (days : Nat) :=
 if !isTrust && words && misuse then 100*days else 0
--@ 38195 | 分隔出现的两个指定词仍算命中，符合条件时持续日数每增一天加100美元 | 非信托公司在业务名称使用，按连续违法日，假设分隔词不影响命中
theorem continuing (d : Nat) : daily false true true (d+1)=daily false true true d+100 ∧
 daily true true true (d+1)=0 := by simp [daily,Nat.mul_add]
abbrev terminate (deleted yes minimum : Nat) := deleted=1 ∧ yes≥minimum
--@ 36406 | 通过门槛不能替代章程删除，差一票也不构成有效终止 | 以1表示已删除身份声明，法定投票门槛外给，其余修订程序完备
theorem amendment (m : Nat) (h : 0<m) : terminate 1 m m ∧ ¬terminate 0 m m ∧
 ¬terminate 1 (m-1) m := by unfold terminate; omega
--@ 37256 | 第十五名参加书面协议会改变人数结论，单有意向不够 | 限拟组建电气铁路公司，人数去重
theorem association (n : Nat) (written : Bool) :
 (¬(written ∧ 15≤n) ∧ (written ∧ 15≤n+1)) ↔ written ∧ n=14 := by grind
abbrev effort (request inScope : Bool) (members outsiders : Nat) :=
 request ∧ inScope ∧ (members≥2 ∨ (members≥1 ∧ outsiders≥1))
--@ 39050 | 两州争议至少一州为缔约州时才满足组合条件，全为非缔约州不够 | 会员请求且属协定事项，按混合双方至少各一解释，只证明尝试解决的义务，不保证解决
theorem compact (m o : Nat) (h : m+o≥2) : effort true true m o ↔ m≥1 := by
 unfold effort; simp; omega
end MA.EconomicGates
#print axioms MA.EconomicGates.minimumSales
#print axioms MA.EconomicGates.possible
#print axioms MA.EconomicGates.damages
#print axioms MA.EconomicGates.dilution
#print axioms MA.EconomicGates.parallel
#print axioms MA.EconomicGates.splitTax
#print axioms MA.EconomicGates.futureCredit
#print axioms MA.EconomicGates.charity
#print axioms MA.EconomicGates.waiverCases
#print axioms MA.EconomicGates.continuing
#print axioms MA.EconomicGates.amendment
#print axioms MA.EconomicGates.association
#print axioms MA.EconomicGates.compact
