import Std
namespace MA.ServiceAge
def tickets (age : Nat) (school contrary : Bool) :=
 !contrary && (decide (age < 12) || school)
def mileage (miles : Nat) := decide (500 ≤ miles)
--@ 36527 | 满十二岁的在校生仍可凭学生路径享受减价票授权，主管部门另定可排除；行李特别待遇另按五百英里 | 授权而非承运人必须给付，里程票另计
theorem pupil (a : Nat) :
 ((tickets a true false ∧ ¬ tickets a false false) ↔ 12 ≤ a) ∧
 ¬ tickets 11 true true ∧ mileage 500 ∧ ¬ mileage 499 := by simp [tickets,mileage]
def driver (age : Nat) (localReg maTest otherReg otherTest insured notified : Bool) :=
 decide (21 ≤ age) && ((localReg && maTest) || (otherReg && otherTest)) && insured && notified
--@ 36644 | 网约车司机满二十一且车辆外州注册时可用注册州检查，保险人通知不能被已投保替代 | 只测前四项，适任性、背景审查与其他规定另核
theorem outOfState (a : Nat) :
 (driver a false false true true true true ∧ ¬ driver a false true true false true true ∧
 ¬ driver a false false true true true false) ↔ 21 ≤ a := by simp [driver]
def service (existing excess old sufficient certificate : Bool) :=
 certificate && (if existing then excess || old else sufficient)
def secondary (total other : Nat) (detracts : Bool) :=
 !detracts && decide (0 < total ∧ 100*other ≤ 15*total)
--@ 37242 | 既有服务可用车队平均年龄超标支撑，但新服务须需求证据，次要用途恰15%也不能损害主要服务 | 需求等由主管机关认定，使用量同单位，发证条件外给
theorem supply (n : Nat) :
 service true false true false true ∧ ¬ service false false true false true ∧
 (secondary 100 n false ↔ n ≤ 15) ∧ ¬ secondary 100 15 true := by
 simp [service,secondary]; omega
def cooking (age : Nat) (reasonable enclosed bareSandOrGravel tidalBeach : Bool) :=
 decide (18 ≤ age) && reasonable && enclosed && (bareSandOrGravel || tidalBeach)
--@ 25839 | 合格潮滩与无植被沙砾地两种烹饪场所任选仍不能消除不燃围护及十八岁要求 | 只核指定烹饪条款，地点等法定事实外给，不判断其他禁令
theorem alternatives (s t : Bool) :
 (cooking 18 true true s t ∧ ¬ cooking 18 true false s t ∧ ¬ cooking 17 true true s t) ↔
 s ∨ t := by simp [cooking]
def tankDuty (gallons : Nat) (farmOrHome noncommercialMotor onSiteHeating : Bool) :=
 !onSiteHeating && !(farmOrHome && noncommercialMotor && decide (gallons ≤ 1100))
def timely (elapsed : Nat) (age size kind place uses : Bool) :=
 decide (elapsed ≤ 30) && age && size && kind && place && uses
--@ 20105 | 1991年起投入的地下罐，农宅非商业机动车燃料例外在1100加仑封顶，原址供暖油独立排除；第三十日通报仍需罐龄 | 限第1款，motor fuel 指机动车燃料，历史罐另核
theorem capacity (n : Nat) :
 (tankDuty n true true false ↔ 1100 < n) ∧ ¬ tankDuty n false false true ∧
 timely 30 true true true true true ∧ ¬ timely 30 false true true true true := by
 simp [tankDuty,timely]

#print axioms MA.ServiceAge.pupil
#print axioms MA.ServiceAge.outOfState
#print axioms MA.ServiceAge.supply
#print axioms MA.ServiceAge.alternatives
#print axioms MA.ServiceAge.capacity
end MA.ServiceAge
