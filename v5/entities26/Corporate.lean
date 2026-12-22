import Std
namespace MA.Entities26
def professional (directors licensed : Nat) (otherOfficers _secretary : Bool) :=
  decide (directors < 2*licensed) && otherOfficers
--@ 35972 | 专业公司董事严格多数执照要求不受秘书职务例外影响，非豁免高管须全部有证 | 董事与高管身份分别判断，人数有效，执照限本州章程业务
theorem directorSecretary (n : Nat) :
    ¬ professional (2*n) n true true ∧ professional (2*n+1) (n+1) true false ∧
    ¬ professional (2*n+1) (n+1) false true := by simp [professional];omega
def reserve (regular called : Bool) (members present : Nat)
    (building firstMortgage owned occupied : Bool) :=
  (regular || called) && decide (members < 2*present) &&
  (building || (firstMortgage && owned && occupied))
--@ 36425 | 第3条合作社常会或依法召集特别会需股东过半出席，第一抵押路径还须股东自有自住 | 限储备投资两项列举，营业楼及股东住宅，实际授权另判
theorem ownerOccupancy :
    reserve false true 6 4 false true true true ∧ ¬ reserve false true 6 3 false true true true ∧
    ¬ reserve true false 6 4 false true true false ∧ reserve true false 6 4 true false false false := by decide
def dualCarrier (common contract hearing publicInterest policy : Bool) :=
  common && contract && !(hearing && publicInterest && policy)
--@ 36684 | 两类承运资格并持须公开听证并使主管部门确信符合公益和第1条政策 | 只判并持禁令，单持资格另审
theorem noSilentApproval :
    dualCarrier true true false true true ∧ dualCarrier true true true true false ∧
    ¬ dualCarrier false true false false false ∧ ¬ dualCarrier true true true true true := by decide

def referendum (authorized certified : Bool) (registered signatures days : Nat) :=
  authorized || (certified && decide (registered ≤ 20*signatures ∧ 60 ≤ days))
def withdraw (yes no : Nat) := decide (yes+no < 2*no)
--@ 37208 | 退出交通局议题经认证请愿路线至少5%且提前60日，否决票严格超过赞成票才触发立即采取退出措施 | 法定选举，签署者为登记选民，按该议题投票，60日限定请愿，实际终止另判
theorem twoElectorates (n y : Nat) :
    referendum false true (20*n+1) (n+1) 60 ∧ ¬ referendum false true (20*n+1) n 60 ∧
    ¬ referendum false true (20*n+1) (n+1) 59 ∧ ¬ withdraw y y ∧ withdraw y (y+1) := by
  simp [referendum,withdraw];omega
def surplus (rights commonwealth imminent specificInState : Bool) :=
  (rights || commonwealth) && imminent && specificInState
--@ 37238 | 州内有权运营或运营州有线路的货运铁路仍须证明特定州内地点的迫近需求 | 列举剩余铁路资产，转让裁量
theorem location : surplus false true true true ∧ ¬ surplus true true true false ∧
    ¬ surplus true false false true := by decide
def moveOffice (sameTown anotherInState written deposits withdrawals loans : Bool) :=
  ((sameTown || anotherInState) && written,deposits || withdrawals || loans)
--@ 37857 | 银行总行即便镇内搬迁也需书面同意，收存取款放贷至少一项为独立营业要求 | 仅第2条，通知和申请另判
theorem intratown : moveOffice true false false false false true = (false,true) ∧
    moveOffice false true true false false false = (true,false) := by decide
def associations (board banking inState reasonable benefitBank benefitCustomers : Bool) :=
  board && (banking || (inState && reasonable && benefitBank && benefitCustomers))
--@ 37913 | 银行保护促进类协会与本州其他组织的入会门槛不同，后一类需董事会认定合理且银行与储户均实质受益 | 有权机关投票，限入会不含费用支付
theorem mutualBenefit : associations true true false false false false ∧
    ¬ associations true false true true true false ∧ associations true false true true true true := by decide

def security (deposit insured : Nat) := deposit-insured
def trust (waiting : Bool) (deposit insured initial minimumLater : Nat) :=
  waiting && decide (security deposit insured ≤ min initial minimumLater)
--@ 37917 37921 | 信托待投资或待分配款转银行部门的例外，合格担保在先且持续覆盖未保险部分；分别对初始和后续最低价值加保险额等价 | FDIC保险及存款在时段内固定；原独立记账要求不推定解除
theorem collateral (d i a b : Nat) :
    trust true d i a b ↔ d ≤ i+a ∧ d ≤ i+b := by simp [trust,security];omega
--@ 37921 | 初始担保足额但任一后期下降到未保险余额以下即失败，完全保险则无需担保 | 担保资产适格且由信托部门持有，零担保为无转移
theorem laterFall (i n : Nat) :
    ¬ trust true (i+n+1) i (n+1) n ∧ trust true i i 0 0 := by simp [trust,security];omega

def unwind (clauseThree unauthorizedAsset unauthorizedActivity : Bool) (disposed ceased : Nat) :=
  (clauseThree && unauthorizedAsset && decide (24 < disposed),
   clauseThree && unauthorizedActivity && decide (24 < ceased))
--@ 37932 37924 | 第7条第3项合并收购后两年内既须处理不准投资资产也须停止不准活动，第4项不能直接套用 | 适格交易输入，既存事项按周年月份核处置，不推定允许新增
theorem cleanup : unwind true true true 24 25 = (false,true) ∧
    unwind true true true 25 24 = (true,false) ∧ unwind false true true 25 25 = (false,false) := by decide

inductive Petition where | mandatory | discretionary | neither
  deriving DecidableEq
def old169 (date : Nat) (insolvent impaired hazard excess breach : Bool) : Option Petition :=
  if 20260101 ≤ date then none else
  if insolvent || impaired || hazard then some .mandatory else
  if excess || breach then some .discretionary else some .neither
--@ 38016 | 历史条文2026年1月1日废止前，检查后发现资不抵债、资本受损或法定危险须申请禁制，单独越权或违法可申请 | 2024 c.312 §§2及5，仅旧法适用期，竞合按强制义务保留，法院裁量另判
theorem historicalOrder :
    old169 20251231 false true false false true = some .mandatory ∧
    old169 20251231 false false false true false = some .discretionary ∧
    old169 20260101 true true true true true = none := by decide
end MA.Entities26
#print axioms MA.Entities26.directorSecretary
#print axioms MA.Entities26.ownerOccupancy
#print axioms MA.Entities26.noSilentApproval
#print axioms MA.Entities26.twoElectorates
#print axioms MA.Entities26.location
#print axioms MA.Entities26.intratown
#print axioms MA.Entities26.mutualBenefit
#print axioms MA.Entities26.collateral
#print axioms MA.Entities26.laterFall
#print axioms MA.Entities26.cleanup
#print axioms MA.Entities26.historicalOrder
