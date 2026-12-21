import Std
namespace MA.Witnesses
-- The numerical models are alternative readings of the text, not legal conclusions.
def adult (age : Nat) := decide (18 ≤ age)
def generalAdult (contrary : Bool) (age : Nat) :=
 if contrary then none else some (adult age)
def capacity (domiciled transaction override disability : Bool) (age : Nat) :=
 (domiciled || transaction) && !override && !disability && adult age
--@ 18697 42638 | 满十八岁可符合一般成人定义，但存在年龄外法定无行为能力时并不触发完全能力拟制；非本州住所者另限本州法交易 | 第4章第7条第五十款反意时保留未定，另有特别规定仅退出第85P条测试
theorem distinct (a : Nat) (h : a ≥ 18) :
 generalAdult false a = some true ∧ generalAdult true a = none ∧
 ¬ capacity true true false true a ∧ ¬ capacity false false false false a ∧
 capacity false true false false a := by simp [generalAdult,capacity,adult,h]
structure Pair where
 first : Nat
 second : Nat
 eitherCaregiver : Bool
 distinctPersons : Bool
def rule (w : Pair) := w.distinctPersons && !w.eitherCaregiver && adult w.first && adult w.second
def printed (w : Pair) :=
 w.distinctPersons && !w.eitherCaregiver && decide (18 < w.first ∧ 18 < w.second)
--@ 18697 40879 40880 | 适用一般成人定义时，照护授权第5条与第6条表样严格读法对一对见证人分歧的充要条件是两人不同、都非照护者、最小整岁恰为18 | 只比较见证人条件，假定第4章无明显反意，按已满整岁把over解为严格大于，第6条允许一致替代表述
theorem boundary (w : Pair) :
 (rule w ∧ ¬ printed w) ↔ w.distinctPersons ∧ ¬ w.eitherCaregiver ∧ min w.first w.second = 18 := by
 rcases w with ⟨a,b,c,d⟩
 cases c <;> cases d <;> simp [rule,printed,adult] <;> omega
--@ 40879 40880 | 严格表样通过时两名见证人年龄一定符合一般成人测试，反方向例为18和35岁 | 其余签署、公证、文书内容条件另定
theorem refinement (w : Pair) : (printed w → rule w) ∧
 rule ⟨18,35,false,true⟩ ∧ ¬ printed ⟨18,35,false,true⟩ := by
 rcases w with ⟨a,b,c,d⟩
 cases c <;> cases d <;> simp [rule,printed,adult] <;> omega
def afterBirthday (completed : Nat) (pastAnniversary : Bool) :=
 decide (18 < completed) || (completed == 18 && pastAnniversary)
--@ 18697 40879 40880 | 若over指实际年龄超过第十八个生日瞬间而非整岁，满18整岁且已过生日瞬间者也通过；与成人门槛差异只剩边界 | pastAnniversary表示距最近生日已过正时间，未选定法律计龄规则
theorem precision (a : Nat) (p : Bool) :
 (adult a ∧ ¬ afterBirthday a p) ↔ a=18 ∧ ¬ p := by
 cases p <;> simp [adult,afterBirthday] <;> omega
def phrasing (alternativeConsistent : Bool) (w : Pair) :=
 printed w || (alternativeConsistent && rule w)
--@ 40879 40880 | 若采用与正文一致的替代措辞获准且写作两名成人，形式路径并集恰恢复第5条见证人条件 | 未认定任何具体替代文本已获认可，不从表样直接推导无效
theorem substitute (w : Pair) : phrasing true w ↔ rule w := by
 have h := (refinement w).1
 simp [phrasing]; exact fun h1 => h h1
def authorization (holds removed circumvent solelySchool : Bool) :=
 holds && !removed && !circumvent && !solelySchool
def control (authorizer caregiver : Option Bool) := authorizer.or caregiver
def reliance (compliant knowsContrary knowsOverride : Bool) :=
 compliant && !knowsContrary && !knowsOverride
--@ 40876 40878 | 授权方相反决定优先，依赖人知悉优先决定时失去本条信赖保护；决定优先与第三人知悉并非同一条件 | 假定教育或医疗事项在授权内，不推出自动承担责任，其他法律保留
theorem override : control (some false) (some true) = some false ∧
 reliance true false false ∧ ¬ reliance true false true ∧ ¬ authorization true true false false := by decide
def care (age : Nat) (livesWith attests : Bool) := adult age && livesWith && attests
--@ 40875 40879 | 成年人与未成年人同住仍要由照护人签署确认；符合照护人条件不能兼任见证人 | 一般成人门槛、所列同住与签字条件，非完整授权
theorem caregiver : care 19 true true ∧ ¬ care 19 true false ∧ ¬ rule ⟨19,32,true,true⟩ := by decide
def proxy (w : Pair) (agent signs attests : Bool) :=
 w.distinctPersons && adult w.first && adult w.second && !agent && signs && attests
def giftAgent (byProxy record : Bool) := byProxy || record
--@ 40867 32753 | 获医疗委托的代理人可属器官赠与定义中的代理人，同时不得作该医疗委托见证人；另有专门签署记录也是代理路径 | 代理资格由既有有效文件外给，不推断可凭该文件直接捐赠；两位成年人书面签字和确认均为输入
theorem agent : giftAgent true false ∧ giftAgent false true ∧
 ¬ proxy ⟨21,22,false,true⟩ true true true ∧ proxy ⟨21,22,false,true⟩ false true true := by decide
def trustAdult (a : Nat) := decide (a ≥ 18)
def adoption (deceased : Bool) (age : Nat) : Option Bool :=
 if !deceased then none else some (decide (18 ≤ age))
--@ 25801 40947 32753 | 养子女去世后查询申请人界线与保管信托及解剖赠与的成年定义相同，死者子女满18从家长或监护人改为本人 | 比较年龄条件，some false表示家长或监护人，none为不属此款；未推断其他授权
theorem applicant (n : Nat) :
 (adoption true n = some true ↔ trustAdult n) ∧
 (adoption true n = some false ↔ ¬ adult n) ∧ adoption false n = none := by
 simp [adoption,trustAdult,adult]

#print axioms MA.Witnesses.distinct
#print axioms MA.Witnesses.boundary
#print axioms MA.Witnesses.refinement
#print axioms MA.Witnesses.precision
#print axioms MA.Witnesses.substitute
#print axioms MA.Witnesses.override
#print axioms MA.Witnesses.caregiver
#print axioms MA.Witnesses.agent
#print axioms MA.Witnesses.applicant
end MA.Witnesses
