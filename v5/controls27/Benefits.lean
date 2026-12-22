import Std
namespace MA.Controls27
-- All amounts here are whole dollars, all elapsed time units explicit per rule.
def funeral (total requested months : Nat) (eligible itemized : Bool) :=
  eligible && itemized && decide (total ≤ 3500 ∧ requested ≤ 1100 ∧ months ≤ 6)
--@ 5157|attendant funeral director|丧葬总费超过3500时申请更小给付也不通过，给付上限1100另判|死亡六历月内，适格且提交明细，直接给付承办人仍属裁量|-A(x>3500,y<=1100,w<=6,x<=3500)
theorem expenseGate (n : Nat) : ¬ funeral 3501 n 1 true true ∧ funeral 3500 1100 6 true true ∧
    ¬ funeral 3500 1101 6 true true := by simp [funeral]
def ordinaryExit (posted transit : Nat) := decide (90+transit ≤ posted)
def urgentExit (contact writing : Nat) (reason proof : Bool) :=
  reason && proof && decide (contact ≤ 1 ∧ contact ≤ writing ∧ writing ≤ contact+3)
--@ 6628|emergency withdrawal|日间照料机构普通退出须提前90日收到，紧急退出一工作日内联系并随后三工作日书面说明|普通邮寄方式合规，紧急证明按要求，书面从联系日起算，会员通知另审|+A(x==90,y>0,x<90+y,w==1,u==4,u<=w+3)
theorem delivery (delay : Nat) (h : 0 < delay) :
    ¬ ordinaryExit 90 delay ∧ urgentExit 1 4 true true ∧ ¬ urgentExit 2 3 true true := by simp [ordinaryExit,urgentExit,h]
def home (qualified privateMA occupied listedFacility accessible : Bool) :=
  qualified && privateMA && occupied && !listedFacility && accessible
--@ 6730|occupied by the AFC caregiver|成人寄养住所即便合格且无障碍，照护者不居住或受列举机构许可约束仍失败|仅A开头两项|+A(a,b,N(c),N(d),e,N(A(a,b,c,N(d),e)))
theorem setting : home true true true false true ∧ ¬ home true true false false true ∧
    ¬ home true true true true true := by decide
def voluntary (offered pressureMethod pressureService : Bool) :=
  (offered, !pressureMethod && !pressureService)
--@ 7001|completely voluntary|向全部申请会员开放服务仍不能强迫接受特定方法|限服务可及性与自愿性，误导另判|+A(a,b,N(c),N(A(N(b),N(c))))
theorem method : voluntary true true false = (true,false) ∧ voluntary false false false = (false,true) := by decide
def excluded (outside codeNotPayable travel groupVisit : Bool) :=
  outside || codeNotPayable || travel || groupVisit
--@ 7678|Group doula visits|陪产服务即便目的和计费情形合格，集体访视或交通费用仍排除|仅不支付事由，非足额支付推断|-A(N(a),N(b),O(c,d),N(O(a,b,c,d)))
theorem serviceExclusions (t g : Bool) : excluded false false t g ↔ t ∨ g := by simp [excluded]
def reactivate (denial receipt : Nat) (asset repeatUnappealed : Bool) : Option Nat :=
  if asset || repeatUnappealed then none else
    if denial ≤ receipt ∧ receipt ≤ denial+30 then some receipt else none
--@ 7812|date of reapplication|验证材料缺失被拒后30日内收件日替代原申请日，第31日需新申请|一次收齐，资产超额另转520.004，重拒未上诉须新申请，none表示本路径不用收件日|-A(x>=0,y==x+31,y<=x+30)
theorem refile (d : Nat) : reactivate d (d+30) false false = some (d+30) ∧
    reactivate d (d+31) false false = none ∧ reactivate d d true false = none := by simp [reactivate]

def underPrice (cash trade options fees _tax : Nat) := decide (cash+trade+options+fees < 700)
--@ 8006|over allowance|二手车低于700美元排除担保，置换及经销商选项计入，税款不计|费用含计入项目，不重复计价，其他例外另审|+A(x==690,y==10,x<700,x+y>=700)
theorem taxNeutral (t : Nat) : underPrice 690 0 0 0 t ∧ ¬ underPrice 690 10 0 0 t ∧
    ¬ underPrice 690 0 10 0 t := by simp [underPrice]
def referral (refund replace complied : Bool) := (refund || replace) && !complied
--@ 8076|superior court|定制轮椅退款或更换裁决未履行消费者可通知总检察长|被裁决方属列举主体，提起诉讼仍属裁量|-A(O(a,b),c,A(O(a,b),N(c)))
theorem performance : referral true false false ∧ referral false true false ∧ ¬ referral true false true := by decide
def ownership (evidence identity approved : Bool) :=
  (!(evidence && identity),evidence && identity && approved)
--@ 9261|changes in ownership|建筑产权变更通知材料不完整则名册原主继续负责，齐备但未获批不自动更新|两输出分别为明示继续义务及更新触发，不推断审查期责任归属|+A(a,b,N(c),N(A(a,b,c)))
theorem pending : ownership true true false = (false,false) ∧ ownership false true true = (true,false) ∧
    ownership true true true = (false,true) := by decide
end MA.Controls27
#print axioms MA.Controls27.expenseGate
#print axioms MA.Controls27.delivery
#print axioms MA.Controls27.setting
#print axioms MA.Controls27.method
#print axioms MA.Controls27.serviceExclusions
#print axioms MA.Controls27.refile
#print axioms MA.Controls27.taxNeutral
#print axioms MA.Controls27.performance
#print axioms MA.Controls27.pending
