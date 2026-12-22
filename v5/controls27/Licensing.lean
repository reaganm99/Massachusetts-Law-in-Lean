import Std
namespace MA.Controls27
def assess (disabled unaided withAdjustment : Bool) :=
  if disabled then withAdjustment else unaided
--@ 9321|reasonable accommodation|职业学校在学生有残障时须按合理便利后能力判断，裸能力不足不能单独否定|仅此能力判断，不推断具体录取或就业|+A(a,N(b),c,z.If(a,c,b))
theorem accommodation : assess true false true ∧ ¬ assess false false true ∧
    ¬ assess true true false := by decide
def architectMeeting (present aligned : Nat) := (decide (3 ≤ present),decide (3 ≤ aligned))
--@ 9365|three like votes|建筑师委员会三人到会且二人同意可有法定人数仍不足正式决定|同向票不超过到会数，其他程序外判|+A(x==3,y==2,2*y>x,y<3)
theorem quorum : architectMeeting 3 2 = (true,false) ∧ architectMeeting 3 3 = (true,true) := by decide
def misconduct (hearing majority personal authorized aided : Bool) :=
  hearing && majority && (personal || authorized || aided)
--@ 9377|aiding or abetting fraud|建筑师协助注册申请欺诈也属纪律事由，听证及多数表决不能省略|适格注册人，列举路径及裁量|+A(a,b,N(c),N(d),e,O(c,d,e))
theorem assistance : misconduct true true false false true ∧ ¬ misconduct false true true false false := by decide
def advice (certified inPerson officeHours signed addressed clear : Bool) :=
  (certified || (inPerson && officeHours)) && signed && addressed && clear
--@ 9401|normal business hours|脊医咨询意见申请当面递交限办公时间，认证邮件与之并列|利害关系人或律师，送达指定人员，支持材料可选|+A(a,N(b),N(c),d,e,f,O(a,A(b,c)))
theorem office : advice true false false true true true ∧ ¬ advice false true false true true true := by decide
def conclusive (verdict continued acceptedNolo _sentence : Bool) := verdict || continued || acceptedNolo
--@ 9412|conclusive evidence|牙科纪律程序中法院接受的不抗辩答辩即使未判刑也属该罪的决定性证据|仅三种明列路径，不外推刑事程序或自动处分|+A(N(a),N(b),c,N(d),O(a,b,c))
theorem plea (sentence : Bool) : conclusive false false true sentence ∧
    conclusive false true false sentence ∧ ¬ conclusive false false false sentence := by simp [conclusive]
def ceWaiver (writing cause _listed : Bool) := writing && cause
--@ 9481|demonstration of good cause|牙科继续教育豁免须书面请求及证明理由，所列情形不穷尽|正当理由外判，委员会可要求到场，不推定获准|+A(a,b,N(c),A(a,b))
theorem nonexclusive : ceWaiver true true false ∧ ¬ ceWaiver false true true ∧ ¬ ceWaiver true false true := by decide
def advisory (publicRecord formal finding : Bool) := publicRecord && !formal && !finding
--@ 9487|no determination|牙科咨询函系公开记录，但不能同时当作正式行动或事实认定|仅函本身的法律性质，内容另核|-A(a,O(b,c),A(a,N(b),N(c)))
theorem letter : advisory true false false ∧ ¬ advisory true false true ∧ ¬ advisory false false false := by decide
def apprentice (licensed learning direct qualified : Bool) := !licensed && learning && direct && qualified
--@ 9539|direct supervision|已持第141章证照即使受直接监督学习也不满足此学徒定义|限237第12章且不限制上位法，不判独立执业|-A(a,b,c,d,A(N(a),b,c,d))
theorem learner : apprentice false true true true ∧ ¬ apprentice true true true true ∧ ¬ apprentice false true false true := by decide
def instructor (days : Nat) (written licensedMA : Bool) := (written && decide (days ≤ 10),licensedMA)
--@ 9567|change of his or her instructors|继续教育机构更换教师十日内书面通知与教师麻州持证分别审查|教师独立授课也受持证限制|+A(x==10,a,N(b),A(a,x<=10))
theorem change : instructor 10 true false = (true,false) ∧ instructor 11 true true = (false,true) := by decide
def interstate (good equivalent form fee : Bool) :=
  (good && equivalent && form && fee,!good)
--@ 9635|Out-of-state Applicants|外州美容资格有效良好但标准不等同既不满足直接路径，也不由本项推得必考|两输出为裁量入口与明确考试触发，限美国外州|+A(a,N(b),c,d,N(A(a,b,c,d)),N(N(a)))
theorem noConverse : interstate true false true true = (false,false) ∧ interstate false true true true = (false,true) := by decide
def remainder (credited : Nat) := 1000-credited
--@ 9645|maximum of 750 hours|理发结业抵扣不超过750学时，仅此抵扣时美容千学时尚余至少250|合格学校成功结业且入学时交证明，实际获抵扣数输入|-A(x>=0,x<=750,1000-x<250)
theorem leastHours (x : Nat) (h : x ≤ 750) : 250 ≤ remainder x ∧ (remainder x = 250 ↔ x = 750) := by unfold remainder;omega
def seminar (matchesLicense title hours impliesSkill : Bool) := (matchesLicense,title && hours && !impliesSkill)
--@ 9662|greater professional competence|进阶研讨会须持对应证，结业证有标题学时仍不得暗示更高技能|参与资格和结业文字分判|+A(a,b,c,d,N(A(b,c,N(d))))
theorem certificate : seminar true true true true = (true,false) ∧ seminar false true true false = (false,true) := by decide
def changeShop (owner site : Bool) (lead : Nat) :=
  (owner || site) && decide (lead < 30)
--@ 9680|not transferable|理发店变更业主或地点均须提前至少30天申请新证|假定已申请，非自动转让，停业另须即时通知|-A(O(a,b),x==30,x<30)
theorem transfer : changeShop true false 29 ∧ changeShop false true 29 ∧ ¬ changeShop true true 30 := by decide
def nurseProof (requested newLicense currentPeriod : Bool) := requested && !(newLicense && currentPeriod)
--@ 9778|New licensees|首次领证人员本登记期免交继续教育证据，例外限本期|仅受要求提交证据，不推定免保管或永久免学时|+A(a,b,N(c),A(a,N(A(b,c))))
theorem current : ¬ nurseProof true true true ∧ nurseProof true false true ∧ nurseProof true true false := by decide
def reopen (fresh unavailable formal : Bool) := (fresh || unavailable) && !formal
--@ 9827|reopening|养老管理者投诉驳回后新证据或原不可得证据允许重开，正式审理后驳回例外|仅委员会授权裁量，正式听证按801 CMR 1.01|-A(O(a,b),c,A(O(a,b),N(c)))
theorem hearingFinal : reopen false true false ∧ ¬ reopen true true true ∧ ¬ reopen false false false := by decide
end MA.Controls27
#print axioms MA.Controls27.accommodation
#print axioms MA.Controls27.quorum
#print axioms MA.Controls27.assistance
#print axioms MA.Controls27.office
#print axioms MA.Controls27.plea
#print axioms MA.Controls27.nonexclusive
#print axioms MA.Controls27.letter
#print axioms MA.Controls27.learner
#print axioms MA.Controls27.change
#print axioms MA.Controls27.noConverse
#print axioms MA.Controls27.leastHours
#print axioms MA.Controls27.certificate
#print axioms MA.Controls27.transfer
#print axioms MA.Controls27.current
#print axioms MA.Controls27.hearingFinal
