import Std
namespace MA.AssetRules
def enhanced (age : Nat) (disabled : Bool) := decide (60 ≤ age) || disabled
def seniorHome (age : Nat) := decide (62 ≤ age)
def equityExempt (age equity : Nat) (disabled : Bool) :=
 min equity (if enhanced age disabled then 15000 else 7500)
def dismiss (age : Nat) (disabled : Bool) (equity otherUnprotected : Nat) :=
 enhanced age disabled && (equityExempt age equity disabled == equity) && (otherUnprotected == 0)
--@ 42940 42405 40345 | 假定唯一资产为本人必需车辆且法院确认无其他未豁免收入财产，无残疾者60、61岁可触发提高限额及无损再诉的驳回而尚非宅基地章老年人 | 第235章34第十六项，整美元净值等于批发转售价，未计算第十七项兜底或其他豁免，未证明实际法院认定
theorem ageWindow (a e : Nat) :
 (dismiss a false e 0 ∧ ¬ seniorHome a) ↔ 60 ≤ a ∧ a ≤ 61 ∧ e ≤ 15000 := by
 simp [dismiss,equityExempt,enhanced,seniorHome]; split <;> omega
--@ 42940 42405 | 六十岁门槛提高车辆限额恰在7500美元以上到15000美元使全部净值免执行；一美元另有未豁免收入即阻断强制驳回 | 假定同一辆必要车辆、无债权抵减，比较单项豁免，法院已按这些事实认定
theorem fullProtection (v : Nat) :
 ((equityExempt 60 v false = v ∧ equityExempt 59 v false ≠ v) ↔ 7500 < v ∧ v ≤ 15000) ∧
 ¬ dismiss 60 false v 1 := by
 simp [equityExempt,enhanced,dismiss]; omega
def reverse (youngest families : Nat) (allOccupy approved : Bool) :=
 decide (youngest ≥ 60 ∧ families ≤ 4) && allOccupy && approved
def owner (title beneficiary : Bool) := title || beneficiary
--@ 37899 40345 | 逆向抵押两名业主中一名合格信托受益人虽未具名仍计年龄，最年轻者60或61时住房条件和宅基地老年年龄测试分歧 | 住宅四户、方案获批、全体占用，限本节业主条件，未推断银行必予贷款
theorem youngest (n : Nat) :
 (owner false true ∧ reverse (min n 70) 4 true true ∧ ¬ seniorHome n) ↔ n=60 ∨ n=61 := by
 simp [owner,reverse,seniorHome]; omega
def freeEligible (a : Nat) := decide (a ≤ 18 ∨ 65 ≤ a)
def joint (age other demand savings : Nat) (spouse personal : Bool) :=
 freeEligible age && (spouse || freeEligible other) && personal && decide (demand ≤ 1 ∧ savings ≤ 1)
--@ 37884 | 联名人是配偶时免独立年龄检验，差异恰在联名人19至64岁，两个活期账户不能占用一个空置储蓄名额 | 主申请人18岁，家庭用途，所列基础服务；未推断全部费用可免
theorem jointSpouse (n : Nat) :
 ((joint 18 n 1 1 true true ∧ ¬ joint 18 n 1 1 false true) ↔ 19 ≤ n ∧ n ≤ 64) ∧
 ¬ joint 65 n 2 0 true true := by simp [joint,freeEligible]; omega

def pension (service age : Nat) (incapacity retired : Bool) :=
 (decide (10 ≤ service) && incapacity) ||
 (decide (15 ≤ service) && (retired || decide (65 ≤ age)))
--@ 39123 | 满十年未满十五年时，符合失能路径者与仅年满65者可给付条件不同 | 假定适格组织章程允许且连续服务，retired 指因年老体弱退休，十五年共同修饰后一组的读法
theorem service (s : Nat) :
 (pension s 65 true false ∧ ¬ pension s 65 false false) ↔ 10 ≤ s ∧ s < 15 := by
 simp [pension]; omega
def disregard (age years : Nat) (contributed : Bool) :=
 decide (age < 30 ∧ years < 5) && !contributed
def mustInclude (age years : Nat) := decide (30 ≤ age ∨ 5 < years)
--@ 35618 | 三十岁以下恰五年时，少于五年的可忽略与超过五年的不得排除均未直接命中，参保人缴费亦限制忽略 | 取服务当时整岁和年资；测试两句充分条件间空档，不能推定可以排除
theorem five (a y : Nat) :
 (¬ disregard a y false ∧ ¬ mustInclude a y) ↔ a < 30 ∧ y=5 := by
 simp [disregard,mustInclude]; omega
def association (count : Nat) (qualified : Bool) := decide (15 ≤ count) && qualified
def fund (benefit lawful adminReasonable investment : Bool) :=
 benefit || (lawful && (adminReasonable || investment))
--@ 37995 | 十五家储蓄银行可以发起合格退休服务组织，合法合理管理费路径不要求该笔支出直接属于退休给付 | 仅发起门槛和用途例外，未认定费用合理性或强制入会
theorem retirement : association 15 true ∧ ¬ association 14 true ∧ fund false true true false ∧
 ¬ fund false false true false ∧ ¬ fund false true false false := by decide
def acquisition (reciprocal ageOK capOK transactionOK arrangementsNotice : Bool) :=
 reciprocal && ageOK && capOK && transactionOK && arrangementsNotice
--@ 37816 | 银行收购互惠、机构年限及存款上限满足，若交易原受第四条约束，仍不能在住房伙伴基金通知前获得批准 | 合并等其余条件假定成立，通知按已满意安排列入，未推定收到即批准
theorem housingFund (n : Bool) :
 acquisition true true true true n = n ∧ ¬ acquisition true false true true n := by
 cases n <;> decide
def doubtful (speculative fromAge fromFinances : Bool) :=
 speculative && (fromAge || fromFinances)
def exposure (amount months : Nat) (included serious : Bool) :=
 if !included && serious && decide (months ≤ 12) then amount else 0
--@ 39029 | 账龄本身不够否认应收款价值，另项重大或有债务在未来十二月且未计入才进入可增计路径 | 仅测试专员裁量入口，时间按整月，未推定自动调整
theorem insurer (v : Nat) : ¬ doubtful false true false ∧ doubtful true false true ∧
 exposure v 12 false true = v ∧ exposure v 13 false true = 0 ∧
 exposure v 12 true true = 0 := by simp [doubtful,exposure]

#print axioms MA.AssetRules.ageWindow
#print axioms MA.AssetRules.fullProtection
#print axioms MA.AssetRules.youngest
#print axioms MA.AssetRules.jointSpouse
#print axioms MA.AssetRules.service
#print axioms MA.AssetRules.five
#print axioms MA.AssetRules.retirement
#print axioms MA.AssetRules.housingFund
#print axioms MA.AssetRules.insurer
end MA.AssetRules
