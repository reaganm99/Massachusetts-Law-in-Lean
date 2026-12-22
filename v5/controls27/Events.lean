import Std
namespace MA.Controls27
-- Applied only upon accidental foul, injury and inability to continue.
def scoring (scheduled stoppedRound elapsed duration : Nat) : Option Nat :=
  if stoppedRound ≤ (if scheduled ≤ 3 then 2 else 3) then none
  else some (stoppedRound-1 + if duration < 2*elapsed then 1 else 0)
--@ 14573|more than half way|因意外犯规伤停时第三回合是否计分取决于赛程，恰半不计本回合，过半才计|即时终止，none为无结果，既往回合完整，迟发加重另判|+A(x==3,y==3,w==4,u==2,y>2,y<=3,w==2*u)
theorem halfway (n : Nat) : scoring 3 3 n (2*n) = some 2 ∧
    scoring 3 3 (n+1) (2*n+1) = some 3 ∧ scoring 5 3 n (2*n) = none := by
  have h : 2*n+1 < 2*(n+1) := by omega
  simp [scoring,h]
def eventFile (documentation rulesFiled follows : Bool) := (documentation && rulesFiled,follows)
--@ 14576|copy of the official rules|比赛许可材料完整仍须批准前另交正式规则，赛时遵守为独立义务|仅第17章所涉项目，非获批保证|+A(a,N(b),c,N(A(a,b)))
theorem promoter : eventFile true false true = (false,true) ∧ eventFile true true false = (true,false) := by decide
def returnGate (overEdge assisted team : Bool) (seconds : Nat) :=
  if overEdge then decide (seconds ≤ 20) && !(assisted && team)
  else decide (seconds ≤ 10) && !assisted
--@ 14648|anyone except|出绳越台沿可有非团队人员帮助及20秒，未越台沿限10秒且不得帮助|团队特指助手或经纪人，仅比较回场条件|+A(x>10,x<=20,a,N(b),N(A(a,b)))
theorem returnTime (s : Nat) : (returnGate true false false s ∧ ¬ returnGate false false false s ↔
    10 < s ∧ s ≤ 20) ∧ ¬ returnGate true true true s ∧ ¬ returnGate false true false s := by
  simp [returnGate];omega
def variance (approvedForm written citations cause : Bool) := approvedForm && written && citations && cause
--@ 14652|specifically cite|委员会认为事由充分不免书面核定表格及逐项引条|仅进入变通裁量|-A(a,b,N(c),d,A(a,b,c,d))
theorem citationNeeded : variance true true true true ∧ ¬ variance true true false true := by decide
inductive Jurisdiction where | investigation | proceedings | revocation | discipline
def retained (existing _expired : Bool) : Jurisdiction → Bool
  | .investigation | .proceedings | .revocation | .discipline => existing
--@ 14665|expiration of a license|既有调查、程序、吊销与处分管辖权均不因到期消灭|只排除期满这一抗辩，假定其他管辖事实固定|-A(a,b,N(z.If(b,a,a)))
theorem expiry (j : Jurisdiction) (h : Bool) : retained h true j = retained h false j := by cases j <;> rfl
def presentation (weighIn ordered shown licensed knowingViolation : Bool) :=
  ((weighIn || ordered) && !shown, licensed && knowingViolation)
--@ 14667|ordered by the Commission|称重或另行要求时不出示身份卡可禁赛，持证者纪律路径另需明知|仅第3至4款，明知违规为外部事实，处分非自动|+A(N(a),b,N(c),d,N(e),O(a,b),N(A(d,e)))
theorem noAutomaticDiscipline : presentation false true false true false = (true,false) ∧
    presentation true false true true true = (false,true) := by decide

def comparison (treated consent completed police : Bool) :=
  (treated,consent && completed && police)
--@ 14717|comparison blood test|拒测听证中因就医产生的血检默示同意范围与完成指定呼气检查后可选择对照血检不同|警官依规定要求及实施，第一输出仅该听证拟制|+A(N(a),b,c,d,A(b,c,d))
theorem compare : comparison false true true true = (false,true) ∧ comparison true true false true = (true,false) := by decide
def inspections (spring autumn : Nat) :=
  decide ((spring = 2 ∨ spring = 3) ∧ (autumn = 10 ∨ autumn = 11))
--@ 14767|October or November|学生运输车每年两次分别落在二三月与十十一月，不能均在同一窗口|同年按月份升序输入|+A(x==2,y==3,N(A(O(x==2,x==3),O(y==10,y==11))))
theorem separated (s t : Nat) (ok : inspections s t) : 7 ≤ t-s ∧ t-s ≤ 9 := by
  simp [inspections] at ok;omega
def historicSeats (registered now seats : Nat) (approved compliance revoked : Bool) :=
  approved && compliance && !revoked &&
    decide (20200630 ≤ registered ∧ registered ≤ now ∧ now ≤ 20210831 ∧ seats = 11)
--@ 14870|August 31 2021|临时十一客座豁免最迟2021年8月31日届满，登记日期仅合格起点|历史条款，座位不含驾驶员，批准有效期另判|-A(x>20210831,x<=20210831,y>=20200630)
theorem temporalLimit (r today : Nat) (h : 20210831 < today) :
    ¬ historicSeats r today 11 true true false ∧ historicSeats 20200630 20210701 11 true true false := by
  simp [historicSeats];omega
def action (mandatory emergency priorNoticeOpportunity withoutHearing evidence : Bool) :=
  ((mandatory || emergency || priorNoticeOpportunity) && (mandatory || evidence),
   emergency && withoutHearing)
--@ 14878 14879|substantial evidence;opportunity for a hearing|登记官依据第22(a)条未经听证采取不利行动仍须事后通知并给听证机会，裁量事项实质证据另判|第90或90D章，不认定强制法条排除其他程序|+A(N(a),b,N(c),d,N(e),A(b,d),N(O(a,e)))
theorem subsequentNotice : action false true false true true = (true,true) ∧
    action false true false true false = (false,true) ∧ action false false false false true = (false,false) := by decide
end MA.Controls27
#print axioms MA.Controls27.halfway
#print axioms MA.Controls27.promoter
#print axioms MA.Controls27.returnTime
#print axioms MA.Controls27.citationNeeded
#print axioms MA.Controls27.expiry
#print axioms MA.Controls27.noAutomaticDiscipline
#print axioms MA.Controls27.compare
#print axioms MA.Controls27.separated
#print axioms MA.Controls27.temporalLimit
#print axioms MA.Controls27.subsequentNotice
