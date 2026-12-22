import Std
namespace MA.Pupils31

def services (order : Bool) (n : Nat) := order && decide (14≤n)
def team (eligible : Bool) (likely : Nat) := eligible && decide (60<likely)
-- https://www.doe.mass.edu/lawsregs/603cmr28.html
--% m603-156 | 603 CMR 28.03(3)(c), 28.04(4) | 居家或医院教学安排已触发而非常规评估会议的天数条件未触发，精确相差区间为14至60学日 | 已具特教资格，公校学生同一学年，医生书面指令与预测同长且不涉护理院；教学是否算特教还看IEP
theorem medicalDays (days : Nat) :
    services true days ∧ ¬team true days ↔ 14≤days ∧ days≤60 := by
  simp [services,team]

def mathPath (alg geom first second undocumented qualifying : Bool) :=
  (alg && geom) || (first && second) || (undocumented && qualifying)
-- https://www.doe.mass.edu/lawsregs/603cmr30.html
--% m603-157 | 603 CMR 30.03 | 代数一与综合数学二混搭不形成任一路径，既往课程无法记录时合格替代证明才改变该例 | 2026届起，同等一年学业输入，只测列举数学门槛及无法记录的替代路线，不判定毕业
theorem mixedCourses (missing score : Bool) :
    mathPath true false false true missing score = true ↔ missing ∧ score := by
  simp [mathPath]

def awardGate (ela mathSci arts stem : Bool) :=
  (ela || mathSci) && (ela || arts) && (mathSci || stem)
-- https://www.doe.mass.edu/lawsregs/603cmr31.html
--% m603-158 | 603 CMR 31.03(1)(b), (2)(b) | 数学科学达到最高档而英语仅达标时，两项均非人文的成果不能补齐，须至少一项艺术人文 | 2026届起，假定其他成绩达标且有两个合格领域、能力认定齐备；数学科学均最高避免或字歧义
theorem artsCondition (arts stem : Bool) : awardGate false true arts stem = arts := by
  cases arts <;> cases stem <;> decide

def reporting (toGroups toIndividuals officers receipts outsideContact policy : Bool) :=
  toGroups && toIndividuals && officers && receipts && outsideContact && policy
-- https://www.doe.mass.edu/lawsregs/603cmr33.html
--% m603-159 | 603 CMR 33.03, 33.04(2) | 校方发送给校内外团体且获校内签收仍不能替代非隶属团体联系人对成员分发的确认 | 存在校内活动的非隶属组织，其他个人签收及纪律政策项目均满足，仅报表证明项
theorem distribution : ¬reporting true true true true false true ∧
    reporting true true true true true true := by decide

inductive Outcome | proficientOrAbove | needs | unsatisfactory deriving DecidableEq
def lawfulEnd (result : Outcome) (improvement : Bool) :=
  result = .proficientOrAbove ∨ (result = .unsatisfactory ∧ improvement)
-- https://www.doe.mass.edu/lawsregs/603cmr35.html
--% m603-160 | 603 CMR 35.06(7)(b)–(c) | 定向成长计划到期若未达熟练，不能仅再次评需改进；须不合格并安排改进计划 | 资深教育者，先前需改进，假定适用该评价周期，非推断解聘
theorem escalation (r : Outcome) (f : Bool) (h : r≠.proficientOrAbove) :
    lawfulEnd r f ↔ r=.unsatisfactory ∧ f := by simp [lawfulEnd,h]

def electionDates (notice meeting bargaining : Nat) :=
  notice+21≤bargaining ∧ meeting+7≤bargaining ∧ notice≤meeting
-- https://www.doe.mass.edu/lawsregs/603cmr41.html
--% m603-161 | 603 CMR 41.04(1)(a) | 谈判前恰21日发通知时，会议距通知至多14日；两个提前量不能推出最少14日间隔 | 取首次开始谈判，通知在会前或同日，其余公开会议法条件另计
theorem lead (n m : Nat) :
    (electionDates n m (n+21) ↔ n≤m ∧ m≤n+14) ∧
    electionDates n (n+5) (n+21) := by unfold electionDates;omega

def credit (points : Nat) := if points≥10 then points else 0
def need (extra : Nat) := 150+30*extra
-- https://www.doe.mass.edu/lawsregs/603cmr44.html
--% m603-162 | 603 CMR 44.06(1)–(3) | 按名义积分恰达主证及附加证总额时，任何一项独立主题仅1到9分都可使实际总分不足 | 每一主题仅计一次，其余分全有效，专项15分和特种执照另查，积分取整数
theorem thresholdLoss (other p extra : Nat) (h : other+p=need extra)
    (lo : 0<p) (hi : p<10) : other + credit p < need extra := by
  simp [credit,show ¬p≥10 by omega]
  omega

def review (principalUser designatedReviewer principalReview : Bool) :=
  if principalUser then designatedReviewer else principalReview
-- https://www.doe.mass.edu/lawsregs/603cmr46.html
--% m603-163 | 603 CMR 46.07(3)(c), 46.08 | 校长本人为干预实施者时仅自己审阅不足，须向获指定者交书面报告；程序分歧恰在两种审阅状态不同时 | 2026年8月17日起，公立教育项目，假定已发生该类紧急干预；不认定其合法，审阅变量指提交审阅
theorem reportRouting (p designated self : Bool) :
    review p designated self ≠ self ↔ p ∧ designated ≠ self := by
  cases p <;> simp [review]

def practicum (instruction other : Nat) := instruction+other=150 ∧ instruction≥100
-- https://www.doe.mass.edu/lawsregs/603cmr47.html
--% m603-165 | 603 CMR 47.05(3)(a) | 150小时实习中非直接授课上限50小时，等号要求授课恰100小时 | 成人基础教育普通实习，互斥小时，非实习等效路径；督导反思教学演示另计
theorem teaching (d o : Nat) (h : d+o=150) :
    (practicum d o ↔ o≤50) ∧ (o=50 ↔ d=100) := by unfold practicum;omega

def passes (yes no : Nat) := 3*yes≥2*(yes+no) ∧ 0<yes+no
-- https://www.doe.mass.edu/lawsregs/603cmr48.html
--% m603-166 | 603 CMR 48.04(4)(a)–(b) | 一名准假教师的有效赞成票能使原未过的方案通过，当且仅当原赞成票比反对票两倍少一票 | 学校改制或既有项目改制，已有有效票；排除退休及明知来年不留任者，只算有效赞反票
theorem ballot (y n : Nat) (pos : 0<y+n) :
    ¬passes y n ∧ passes (y+1) n ↔ y+1=2*n := by unfold passes;omega

def police (reasonable handled : Bool) := reasonable && !handled
def parentAggressor (found student : Bool) := found && student
-- https://www.doe.mass.edu/lawsregs/603cmr49.html
--% m603-167 | 603 CMR 49.04(1), 49.05(2) | 已认定学生欺凌且可在校内妥处时，家长通知义务不能推导执法通知义务；反之认定前可先触发执法通知 | 已收报告，按可妥处末句限制本条，其他法独立义务和事先自愿联系另计
theorem reportingSplit :
    (parentAggressor true true ∧ ¬police true true) ∧
    (police true false ∧ ¬parentAggressor false true) := by decide

end MA.Pupils31
#print axioms MA.Pupils31.medicalDays
#print axioms MA.Pupils31.mixedCourses
#print axioms MA.Pupils31.artsCondition
#print axioms MA.Pupils31.distribution
#print axioms MA.Pupils31.escalation
#print axioms MA.Pupils31.lead
#print axioms MA.Pupils31.thresholdLoss
#print axioms MA.Pupils31.reportRouting
#print axioms MA.Pupils31.teaching
#print axioms MA.Pupils31.ballot
#print axioms MA.Pupils31.reportingSplit
