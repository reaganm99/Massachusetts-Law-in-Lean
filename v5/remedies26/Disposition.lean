import Std
namespace MA.Participation
abbrev school (approved ordered : Bool) (pupils cap : Nat) (outside : Bool) :=
 (approved && ordered) || (!outside && decide (pupils<cap))
abbrev home (approved ordered : Bool) (waiting : Nat) :=
 (approved && ordered) || decide (waiting=0)
--@ 44032 44033 | 依法批准的保护计划若只要求转校，跨区且已满员仍不能据此阻挡，但不能借此越过公共住房轮候 | 关键证人且申请计划均已批，模型仅问指定障碍是否解除，不推导一般入学或分房权
theorem selective (n : Nat) : school true true n n true ∧ ¬home true false 1 ∧
 home true true 1 ∧ ¬school true false n n true := by simp [school,home]
abbrev proofGate (confession : Bool) (charged actA actB witnessA witnessB : Nat) :=
 confession ∨ (witnessA≠witnessB ∧ actA=charged ∧ actB=charged)
--@ 44054 | 两名不同证人但指向不同外显行为不足，同一人重复作证也不足；庭上认罪另有路径 | 假设仅有列出的证言，编号对应被指控行为，限定叛国定罪的必要证据，未判断证据可信或其他构成
theorem sameAct : ¬proofGate false 7 7 8 1 2 ∧ ¬proofGate false 7 7 7 1 1 ∧
 proofGate false 7 7 7 1 2 ∧ proofGate true 7 7 8 1 2 := by decide
abbrev recognized (term : Nat) (order : Bool) := order ∧ term≤6
def custody (term : Nat) (posts : Option Nat) :=
 match posts with
 | none => term
 | some m => min m term
--@ 44865 44866 | 以保证代替判刑且先拒后提交时，本项拘禁不超过保证令期限，有效具保更早则提前结束 | 定罪后命令且初拒，按月格点，未更改或撤令，不含第七节费用拘禁
theorem earlier (m t : Nat) (h : recognized t true) :
 custody t (some m)≤6 ∧ (custody t (some m)<t ↔ m<t) ∧ custody t none=t := by
 unfold recognized at h; simp [custody]; omega
abbrev expense (noCause badComplaint : Bool) := (noCause,noCause && badComplaint)
--@ 44867 | 无正当恐惧理由可立即释放而不必认定投诉恶意等费用前提 | 第二位仅表示可令投诉人负担费用，badComplaint包括无根据、轻率或恶意
theorem costs : expense true false=(true,false) ∧ expense true true=(true,true) := by decide
abbrev eligible (before sex household serious : Bool) :=
 !(before && (sex || household || serious))
abbrev divert (voluntary accepts prosecutor victim allowed : Bool) :=
 voluntary && accepts && prosecutor && victim && allowed
--@ 45066 45067 45068 | 检方与受害人同意不能排除定罪或裁断前特定伤害指控的资格限制，事后该条本身不再阻断 | 接受责任及自愿参加外给，serious包含死亡，未从资格推出必然分流
theorem restrictions :
 ¬divert true true true true (eligible true false false true) ∧
 divert true true true true (eligible false false false true) ∧
 ¬divert true true true false (eligible true false false false) := by decide
def directions (completed violation : Bool) := (completed, !completed || violation)
--@ 45067 | 若成功完成和被认定违反可同时存在，撤诉和退回指令同时触发的充要条件恰为两者均真 | 结果标签当作独立输入，未认定实践允许兼存或两动作必互斥，预审前分流的退回地另核
theorem simultaneous (c v : Bool) :
 ((directions c v).1 ∧ (directions c v).2) ↔ (c ∧ v) := by cases c <;> cases v <;> decide
--@ 45067 | 若成功定义本身排除任何已认定的违反，则撤诉与退回恰好一项触发 | 同一案件同时点，条件为附加解释
theorem exclusive (c v : Bool) (h : c → ¬v) :
 (directions c v).1 ≠ (directions c v).2 := by cases c <;> cases v <;> simp_all [directions]
abbrev blocked (inProgram independent inevitable : Bool) := inProgram && !independent && !inevitable
--@ 45069 | 合法必然发现与独立来源是分别足够的例外，不需同时满足 | 只检验项目资料的本节排除，不判断其他可采性及保密特权
theorem independentSource : blocked true false false ∧ ¬blocked true true false ∧
 ¬blocked true false true := by decide
abbrev committee (other retired reps : Nat) :=
 other=10 ∧ retired=1 ∧ reps=6 ∧ other+retired+reps=17
--@ 45070 | 总数17且州长任命7人仍不能保证符合指定席位构成 | 前十席分别合格，末七席按指定配额角色互斥计数，未裁定双重资格
theorem composition : committee 10 1 6 ∧ ¬committee 10 2 5 ∧ 10+2+5=17 := by decide
def permittedSeat (recommendations : List Nat) (seat : Nat) := recommendations.contains seat
--@ 45164 45165 45170 | 建议名单限制开庭地，起诉书须在开庭县交回，但后续审判可选另一个依法适格县 | 取2026年12月31日前快照版本，总检察长已书面说明理由且获准，审判适格县外给，不推定延续
theorem places : permittedSeat [1,2] 1 ∧ ¬permittedSeat [1,2] 3 ∧
 (1 : Nat)≠3 ∧ [3,4].contains 3 := by decide
abbrev sitting (months : Nat) (ongoing necessary proper granted : Bool) :=
 months≤18 ∨ (ongoing ∧ necessary ∧ proper ∧ granted)
--@ 45168 | 专门召集的全州大陪审团超过18个月既需继续调查与公共必要，也需依法获准延长 | 仅2026年12月31日前快照版本，granted表示覆盖所问期间的延期，proper包含交叉条款
theorem term : sitting 18 false false false false ∧ ¬sitting 19 true true true false ∧
 sitting 19 true true true true := by decide
end MA.Participation
#print axioms MA.Participation.selective
#print axioms MA.Participation.sameAct
#print axioms MA.Participation.earlier
#print axioms MA.Participation.costs
#print axioms MA.Participation.restrictions
#print axioms MA.Participation.simultaneous
#print axioms MA.Participation.exclusive
#print axioms MA.Participation.independentSource
#print axioms MA.Participation.composition
#print axioms MA.Participation.places
#print axioms MA.Participation.term
