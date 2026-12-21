import Std
namespace MA.Ballot
-- The threshold concerns an in-person action, assuming lawful attendance, distinct seats and no special procedure.
structure Vote where
 total : Nat
 present : Nat
 eligible : Nat
 cast : Nat
 yes : Nat
def valid (v : Vote) : Prop :=
 0 < v.total ∧ v.yes ≤ v.cast ∧ v.cast ≤ v.eligible ∧ v.eligible ≤ v.present ∧ v.present ≤ v.total
instance (v : Vote) : Decidable (valid v) := by unfold valid; infer_instance
inductive Rule where | fixed (n : Nat) | all | present | eligible | cast
def test (rule : Rule) (v : Vote) : Prop := match rule with
 | .fixed n => n ≤ v.yes
 | .all => v.total < 2*v.yes
 | .present => v.present < 2*v.yes
 | .eligible => v.eligible < 2*v.yes
 | .cast => v.cast < 2*v.yes
instance (r : Rule) (v : Vote) : Decidable (test r v) := by cases r <;> simp only [test] <;> infer_instance
def gate (q : Nat) (r : Rule) (v : Vote) := valid v ∧ q ≤ v.present ∧ test r v
instance (n : Nat) (r : Rule) (v : Vote) : Decidable (gate n r v) := by unfold gate; infer_instance
theorem chain (n : Nat) (v : Vote) :
 (gate n .all v → gate n .present v) ∧ (gate n .present v → gate n .eligible v) ∧
 (gate n .eligible v → gate n .cast v) := by
 simp only [gate,valid,test]; omega
--@ 21515 21597 | 两个出席且投票的委员会中，出席者口径与实际投票口径分歧的精确区间 | 只问普通动议门槛，缺席及弃权不作赞成
theorem castGap (q : Nat) (v : Vote) :
 (gate q .cast v ∧ ¬ gate q .present v) ↔
 valid v ∧ q ≤ v.present ∧ v.cast < 2*v.yes ∧ 2*v.yes ≤ v.present := by
 simp only [gate,valid,test]; omega
--@ 21515 21597 | 七人中五票投出三赞成以及四人中三票投出两赞成均符合投票者多数，未达出席多数 | 仅票数测试
theorem postAndRetirement : gate 7 .cast ⟨9,7,7,5,3⟩ ∧ ¬ gate 7 .present ⟨9,7,7,5,3⟩ ∧
 gate 4 .cast ⟨7,4,4,3,2⟩ ∧ ¬ gate 4 .present ⟨7,4,4,3,2⟩ := by decide
--@ 20478 24873 | 到会且有资格与实际投票过半的分歧区间，仅有弃权时也可能改变结果 | 技术咨询五人和董事十二人起，资格另核
theorem eligibleGap (q : Nat) (v : Vote) :
 (gate q .cast v ∧ ¬ gate q .eligible v) ↔
 valid v ∧ q ≤ v.present ∧ v.cast < 2*v.yes ∧ 2*v.yes ≤ v.eligible := by
 simp only [gate,valid,test]; omega
--@ 20478 24873 | 分别到会五与十二人，投票者多数不足以达到有资格者多数 | 假设均有表决资格，未投者按弃权计
theorem quorumTests : ¬ gate 5 .eligible ⟨7,5,5,3,2⟩ ∧ gate 5 .cast ⟨7,5,5,3,2⟩ ∧
 ¬ gate 12 .eligible ⟨12,12,12,11,6⟩ ∧ gate 12 .cast ⟨12,12,12,11,6⟩ := by decide
--@ 19684 20118 20546 21411 | 乳业、竞技、能源和交通的到会过半，在法定最低出席数时可低于全员过半 | 假定各有9、5、15、11席，正确召集及普通议程
theorem fourBoards :
 (gate 5 .present ⟨9,5,5,5,3⟩ ∧ ¬ gate 5 .all ⟨9,5,5,5,3⟩) ∧
 (gate 3 .present ⟨5,3,3,3,2⟩ ∧ ¬ gate 3 .all ⟨5,3,3,3,2⟩) ∧
 (gate 8 .present ⟨15,8,8,8,5⟩ ∧ ¬ gate 8 .all ⟨15,8,8,8,5⟩) ∧
 (gate 6 .present ⟨11,6,6,6,4⟩ ∧ ¬ gate 6 .all ⟨11,6,6,6,4⟩) := by decide
--@ 19326 33429 | 九席教育融资和七席经济发展董事会，全员过半等价于达到固定五或四票 | 完整编制且无特别程序
theorem fullBoards (v : Vote) :
 (v.total = 9 → (gate 5 .all v ↔ gate 5 (.fixed 5) v)) ∧
 (v.total = 7 → (gate 4 .all v ↔ gate 4 (.fixed 4) v)) := by
 simp only [gate,valid,test]; omega

inductive Fixed where
 | cleanWater | localWater
 | industrial | ethics | gaming
 | school | waste | health | education | oversight | development | college | labor | commission
def minYes : Fixed → Nat
 | .cleanWater | .localWater => 2
 | .industrial | .ethics | .gaming => 3
 | .school => 4
 | .waste => 5
 | .health | .education | .oversight | .development => 6
 | .college | .labor | .commission => 7
def fixedGate (body : Fixed) (v : Vote) := gate (minYes body) (.fixed (minYes body)) v
--@ 22169 24947 24835 44513 20578 26839 24859 21492 19354 19023 24844 19277 20298 32057 | 十四个机关在恰好达到各自法定出席数的会议上，固定同数赞成票门槛等价于与会者全部赞成 | 仅审议程中的人数与票数，不推断其余法律效力或书面程序
theorem minimumMeeting (body : Fixed) (v : Vote) (ok : valid v) (h : v.present = minYes body) :
 fixedGate body v ↔ v.yes = v.present := by
 unfold fixedGate gate test
 unfold valid at ok ⊢; omega
theorem twoNotions (body : Fixed) (v : Vote) (h : valid v) :
 (gate (minYes body) .present v ∧ ¬ fixedGate body v) ↔
 minYes body ≤ v.present ∧ v.present < 2*v.yes ∧ v.yes < minYes body := by
 simp only [fixedGate,gate,test,h,true_and]; omega
theorem tiers : minYes .cleanWater = 2 ∧ minYes .ethics = 3 ∧ minYes .school = 4 ∧
 minYes .waste = 5 ∧ minYes .health = 6 ∧ minYes .college = 7 := by decide
def action (afterChange dulyCalled allWritten filed : Bool) (v : Vote) :=
 (dulyCalled = true ∧ gate (if afterChange then 5 else 6) .present v) ∨ (allWritten = true ∧ filed = true)
--@ 20531 | 2025年11月25日改动只在恰五人出席且过半赞成、无独立书面路径时改变开会决议结果 | 假定无利益冲突、有效席位、召集合法和有效同意
theorem amendment (v : Vote) (called written filed : Bool) :
 (action true called written filed v ∧ ¬ action false called written filed v) ↔
 valid v ∧ called ∧ v.present = 5 ∧ v.yes ≥ 3 ∧ ¬(written ∧ filed) := by
 cases called <;> cases written <;> cases filed <;> simp [action,gate,test,valid] <;> omega
def workers (v : Vote) (employees : Nat) :=
 gate 7 (.fixed 7) v ∧ 2 ≤ employees ∧ employees ≤ v.present
--@ 20443 | 工伤咨询委员会达七票仍因雇员代表不足不能满足开会条件 | 出席人数只计有投票权的委员，雇员代表分类外给
theorem representation (v : Vote) (e : Nat) (h : gate 7 (.fixed 7) v) (he : e ≤ v.present) :
 ¬ workers v e ↔ e ≤ 1 := by simp only [workers,h,he,true_and,and_true]; omega
def serving (v : Vote) := valid v ∧ v.total < 2*v.present ∧ test .present v
--@ 32853 | 退伍军人平等审查委员会，现任委员严格过半出席再按出席数投票，四人到会两票不足 | 以任职中而非空缺席位作分母
theorem veteran : ¬ serving ⟨7,4,4,4,2⟩ ∧ serving ⟨7,4,4,4,3⟩ := by
 unfold serving; decide
def servingHalf (v : Vote) := valid v ∧ v.total ≤ 2*v.present ∧ test .eligible v
--@ 28522 | 半数出席与严格过半出席的差异只可能在在任人数为偶数时的恰好一半 | half 按至少一半，有表决资格者另计
theorem half (v : Vote) (ok : valid v) (h : test .eligible v) :
 (servingHalf v ∧ ¬ v.total < 2*v.present) ↔ v.total = 2*v.present := by simp only [servingHalf,ok,h,true_and,and_true]; omega




#print axioms MA.Ballot.chain
#print axioms MA.Ballot.castGap
#print axioms MA.Ballot.postAndRetirement
#print axioms MA.Ballot.eligibleGap
#print axioms MA.Ballot.quorumTests
#print axioms MA.Ballot.fourBoards
#print axioms MA.Ballot.fullBoards
#print axioms MA.Ballot.minimumMeeting
#print axioms MA.Ballot.twoNotions
#print axioms MA.Ballot.tiers
#print axioms MA.Ballot.amendment
#print axioms MA.Ballot.representation
#print axioms MA.Ballot.veteran
#print axioms MA.Ballot.half
end MA.Ballot
