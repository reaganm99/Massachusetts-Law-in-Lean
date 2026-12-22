import Std
namespace MA.SanctionBranches
abbrev fuel (distributor exporter importer buyer : Bool) := distributor || exporter || importer || buyer
abbrev carrier (motor : Bool) := motor
abbrev bounded (d m : Nat) := d≤1000 ∧ m≤12 ∧ 0<d+m
abbrev residual (specific : Bool) (d m : Nat) := !specific ∧ bounded d m ∧ (m=0 ∨ m=12)
--@ 23710 23810 | 某人仅为燃料买方和仅为汽车运输承运人并违反相应章时两条主体条件各自独立，罚则上界相同不足以互换 | 输入各章独立违法，出口与进口变量只含未分类者，不判双重处罚
theorem roles : fuel false false false true ∧ ¬carrier false ∧
 ¬fuel false false false false ∧ carrier true ∧ bounded 1000 12 := by decide
--@ 23710 23795 23810 23916 | 相较“不超过一年”，若将另两条的“一年”读为定期，则无其他罚则时仅1至11个整月分离两种模型 | 仅刑期用语的敏感性，0指无该刑，整月和美元，主体和各章违法已满足，不断言真实可判刑期
theorem fixedGap (d m : Nat) :
 (bounded d m ∧ ¬residual false d m) ↔ d≤1000 ∧ 1≤m ∧ m≤11 := by
 simp [residual,bounded]; omega
--@ 23795 23916 | 另有专门处罚时即便组合在一般上限内，补缺条款路径也被关闭 | 两章分别适用，非免罚结论
theorem special (d m : Nat) : ¬residual true d m := by simp [residual]
abbrev stamp (agent offer sold : Bool) (fine term : Nat) :=
 ¬agent ∧ (offer ∨ sold) ∧ fine≤2000 ∧ (term=0 ∨ term=60) ∧ 0<fine+term
--@ 23760 | 非授权人仅要约可触发，已授权人实际出售也不满足同一身份条件 | 章内完税印花，五年按字面作固定分支，展示罚金单支
theorem offerOnly : stamp false true false 2000 0 ∧ ¬stamp true true true 2000 0 ∧
 ¬stamp false false true 2001 0 := by decide
abbrev evasion (intent attempt convicted : Bool) (fine months : Nat) :=
 intent ∧ attempt ∧ convicted ∧ fine≤5000 ∧ months≤30 ∧ 0<fine+months
--@ 23964 | 故意企图即使未得逞也可在定罪后走并科分支；定罪与否及30个月上界各自影响结果 | 只限本条处罚，其他责任独立，未判断本罪定罪事实
theorem attemptOnly : evasion true true true 5000 30 ∧ ¬evasion true true false 5000 30 ∧
 ¬evasion true true true 1 31 := by decide
abbrev refusal (selectman required refused neglected : Bool) :=
 if selectman && required && (refused || neglected) then 20 else 0
--@ 25347 | 同一项法定义务的拒绝与疏忽按单次触发，双重标记不使金额翻倍 | 限前两节义务及同一次事件，未决定多次累加
theorem oneDuty : refusal true true true true = refusal true true false true ∧
 refusal true true true true = 20 ∧ refusal true false true true=0 := by decide
abbrev pound (intent : Bool) (d m : Nat) :=
 intent ∧ d≤50 ∧ m≤3 ∧ 0<d+m ∧ (d=0 ∨ m=0)
--@ 25961 | 故意损害圈栏时，两种单项上界分别可取，组合在排他读法下不取 | 将or与or both区别解释，未核判例和总则
theorem exclusive : pound true 50 0 ∧ pound true 0 3 ∧ ¬pound true 50 3 ∧ ¬pound false 50 0 := by decide
abbrev campaign (civil : Nat) (term : Nat) := (civil,decide (term>0 ∧ term≤12))
--@ 26539 | 一年自由刑分支与章内已确定民事责任并存，不作抵销 | 仅自由刑单支，原文on $1,000疑有误不作金额推论
theorem added (civil : Nat) : campaign civil 12 = (civil,true) ∧ campaign civil 13 = (civil,false) := by exact ⟨rfl,rfl⟩
abbrev fence (publicSidewalk work : Bool) (inch fine : Nat) :=
 publicSidewalk ∧ work ∧ inch≤72 ∧ 20≤fine ∧ fine≤50
--@ 27790 | 在六英尺取含界值解释时，罚金下界20和上界50均可取，私道或高一英寸不能由本条推出 | 沿公共道人行道建造或维持刺铁丝篱，整英寸，未解决within的等号争议
theorem fenceBoundary : fence true true 72 20 ∧ fence true true 72 50 ∧ ¬fence true true 72 19 ∧
 ¬fence true true 73 50 ∧ ¬fence false true 71 20 := by decide
abbrev tree (sec amount : Nat) := 3≤sec ∧ sec≤5 ∧ 0<amount ∧ amount≤500
--@ 27802 | 同额500美元没收仅在所指前三节范围内可走本条，不能自指第六节 | 章内连续编号3至5，违法外给，归市镇
theorem backwards : tree 3 500 ∧ tree 5 500 ∧ ¬tree 6 500 ∧ ¬tree 4 501 := by decide
abbrev receipt (eligible aware fraudulent issues aids : Bool) :=
 eligible && aware && fraudulent && (issues || aids)
--@ 29375 30024 | 两类单据都能在只协助签发时触发，但知道虚假本身不能替代欺诈要件 | 各自主体、收据或提单和虚假陈述已分类，欺诈行为和欺诈故意分别外给
theorem assistance (i : Bool) : receipt true true true i true ∧
 ¬receipt true true false i true ∧ ¬receipt true false true i true := by cases i <;> decide
abbrev goods (n fine term : Nat) := n=16 ∧ fine≤100 ∧ term≤6 ∧ 0<fine+term
abbrev bank (n fine term : Nat) := (n=5 ∨ n=10) ∧ fine≤5000 ∧ term≤12 ∧ 0<fine+term
--@ 30178 37970 | 跨章比较只取制裁的金额和刑期交集，共同可选向量受第110章较窄上界约束 | 各有独立基础违法，不主张合并执行，整数美元与月
theorem overlap (d m : Nat) : (goods 16 d m ∧ bank 10 d m) ↔ goods 16 d m := by
 simp [goods,bank]; omega
--@ 37970 | 对第5与第10节的列举不包含中间各节 | 本条独立途径
theorem noInterval : bank 5 5000 12 ∧ bank 10 5000 12 ∧ ¬bank 7 5000 12 := by decide
abbrev marks (counterfeit sworn altered deceive : Bool) :=
 counterfeit || (!sworn && altered && deceive)
--@ 31224 | 若非宣誓测量员限制仅修饰第二分支，宣誓者伪造仍命中但只改动不命中 | 限皮革标记，含使人伪造和损污，按标点分读不作最终解释
theorem qualifier : marks true true false false ∧ ¬marks false true true true ∧
 marks false false true true ∧ ¬marks false false true false := by decide
abbrev lumber (authorized claims : Bool) (fine : Nat) := ¬authorized ∧ claims ∧ 50≤fine ∧ fine≤200
--@ 31227 27790 | 冒称官方木材测量员与篱笆罚金区间的公共值只有50美元 | 两案分别满足事实要件，仅比较数额
theorem singleton (d : Nat) : (lumber false true d ∧ fence true true 60 d) ↔ d=50 := by
 simp [lumber,fence]; omega
abbrev survey (wrong used : Bool) (complainant county : Nat) :=
 wrong ∧ used ∧ 0<complainant ∧ 0<county ∧ complainant+county=1000
--@ 31245 | 前一年实际用罗盘测角是独立门槛，10美元分给双方本身推不出等分 | 仅按本条总额与双方正分额约束，以分计，第二节违反外给，不推断实际比例
theorem division : survey true true 500 500 ∧ survey true true 400 600 ∧ ¬survey true false 500 500 := by decide
abbrev info (knows willful falsePretense : Bool) (fine months : Nat) :=
 knows ∧ willful ∧ falsePretense ∧ 0<fine+months ∧ fine≤10000 ∧ months≤12
--@ 39018 | 明知、故意和虚假借口分别测试，并科最大值需要全部要件 | 从指定保险主体取得个人信息，整美元整月
theorem mensRea : info true true true 10000 12 ∧ ¬info true false true 10000 12 ∧
 ¬info false true true 1 0 ∧ ¬info true true false 0 1 := by decide
abbrev pretext (custody : Bool) (actual pretended : Option Nat) :=
 custody ∧ pretended ≠ none ∧ actual ≠ pretended
--@ 44010 | 执勤人员无文书却假称有与持有其他文书却假称本件均可命中，仅无文书且未假称不够 | 已逮捕或羁押，编号仅表示文书同一性，pretended代表已证实的假称行为
theorem mismatch : pretext true none (some 1) ∧ pretext true (some 2) (some 1) ∧
 ¬pretext true none none ∧ ¬pretext true (some 1) (some 1) := by decide
end MA.SanctionBranches
#print axioms MA.SanctionBranches.roles
#print axioms MA.SanctionBranches.fixedGap
#print axioms MA.SanctionBranches.special
#print axioms MA.SanctionBranches.offerOnly
#print axioms MA.SanctionBranches.attemptOnly
#print axioms MA.SanctionBranches.oneDuty
#print axioms MA.SanctionBranches.exclusive
#print axioms MA.SanctionBranches.added
#print axioms MA.SanctionBranches.fenceBoundary
#print axioms MA.SanctionBranches.backwards
#print axioms MA.SanctionBranches.assistance
#print axioms MA.SanctionBranches.overlap
#print axioms MA.SanctionBranches.noInterval
#print axioms MA.SanctionBranches.qualifier
#print axioms MA.SanctionBranches.singleton
#print axioms MA.SanctionBranches.division
#print axioms MA.SanctionBranches.mensRea
#print axioms MA.SanctionBranches.mismatch
