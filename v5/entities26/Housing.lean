import Std
namespace MA.Entities26
def stockRelief (corp publicSource qualifiedUse consistent boardApproved : Bool) :=
  corp && publicSource && qualifiedUse && consistent && boardApproved
--@ 33329 | 第3条公司从公共主体取得指定用途土地时，董事会批准与条件相容并需，适用地主配股例外 | 只判第7A条路径的免发售和无优先认购，未排除其他法源，购买或承租
theorem stockException : stockRelief true true true true true ∧
    ¬ stockRelief true true true true false ∧ ¬ stockRelief true false true true true := by decide

-- 121D, 121E and 121F each require the minimum assistance needed for feasibility.
-- Explicit hypothesis: in this model a project is feasible exactly when cash covers cost.
def grantMinimal (own costs award : Nat) : Prop :=
  costs ≤ own + award ∧ ∀ lower : Nat, lower < award → own + lower < costs
--@ 33438 33443 33449 | 三基金共同的最小必要援助在纯资金缺口假设下唯一等于成本减自筹额截零 | 仅假设项目可行当且仅当资金覆盖成本。并非无条件给付或真实估值公式
theorem amountUnique (own costs award : Nat) :
    grantMinimal own costs award ↔ award = costs - own := by
  constructor
  · rintro ⟨feasible,least⟩
    by_cases z : award = 0
    · omega
    · have h := least (award-1) (by omega)
      omega
  · intro eq
    constructor
    · omega
    · intro i h; omega
def defaultTerm (otherRestriction : Bool) (years : Nat) : Option Bool :=
  if otherRestriction then none else some (decide (30 ≤ years))
def repairShort (spent : Nat) := 5000000 - spent
--@ 33438 | 公房维修更新年度支出底线五百万美元与通常30年可负担期不是同一条件 | 仅3(a)(8)及(c)的缺省最低期，有其他限制时期限外判，最长期另审
theorem annualFloor (s : Nat) :
    (repairShort s = 0 ↔ 5000000 ≤ s) ∧ defaultTerm true 12 = none ∧
    defaultTerm false 29 = some false ∧ defaultTerm false 30 = some true := by
  simp [repairShort,defaultTerm];omega
def release (repaid deed disposition better proceeds buy rehabilitate : Bool) :=
  repaid || deed || (disposition && better && proceeds && (buy || rehabilitate))
--@ 33443 | 解除土地限制的处置分支须另有替代更优认定、替换款用途及购买或修缮；已全额还本息或已登记止赎契据独立 | 仅第3(b)(3)必要门槛，末段但书限定处置路径的读法，不推定自动解除
theorem dispositionBranch (d b p a r : Bool) : release false false d b p a r ↔
    d ∧ b ∧ p ∧ (a ∨ r) := by simp [release,and_assoc]

-- F counts beneficiaries. G counts units, and uses an inner denominator.
def beneficiaries (total low veryLow : Nat) :=
  decide (0 < total ∧ veryLow ≤ low ∧ low ≤ total ∧ 3*total ≤ 4*low ∧ 13*total ≤ 100*veryLow)
--@ 33449 | 收入不超60%和30%地区中位数的两项人数门槛均以全部受益人为分母，错用低收入子群会放宽 | 121F 第3(a)，低收入人数含极低收入群，非其他资助条件
theorem wrongBaseF : ¬ beneficiaries 100 75 10 ∧ 13*75 ≤ (100:Nat)*10 ∧
    beneficiaries 100 75 13 := by decide
def units (allUnits affordable deep : Nat) :=
  decide (0 < allUnits ∧ deep ≤ affordable ∧ affordable ≤ allUnits ∧
    allUnits ≤ 2*affordable ∧ affordable ≤ 10*deep)
--@ 33455 | 80%收入线可负担且符合入住要求的单元至少一半，其中至少十分之一可供50%线家庭，推出总量5%必要下限 | 121G 第3条，假定更高比例未触发，子集计数，5%不是充分条件
theorem lowerBoundG (t a d : Nat) (h : units t a d) : t ≤ 20*d := by
  simp [units] at h; omega
--@ 33455 | 总量5%可达但可负担单元增加一个后即可能不足，固定用总量10%也会误拒 | 新增指其他存量单元转为可负担，总单元不变，限基准比例
theorem marginalUnitG (n : Nat) (pos : 0 < n) :
    units (20*n) (10*n) n ∧ ¬ units (20*n) (10*n+1) n ∧ 10*n < 20*n := by
  simp [units];omega
def durationG (recorded : Nat) := max 40 recorded
--@ 33455 | 有效登记的更长期限优先于40年最低期 | 有效年限按主管机关确定的使用寿命及登记限制，无更长限制时输入零
theorem longerRestriction (n y : Nat) :
    y ≥ durationG n ↔ y ≥ 40 ∧ y ≥ n := by unfold durationG; omega

def grantH (agency authorizedSubcontract stable services thirdParty : Bool) :=
  (agency && authorizedSubcontract, stable && services && thirdParty)
--@ 33459 33460 | 受托管理机构经合格非营利组织分包援助与项目经第三方提供服务为两个判定，后者不证明前者 | 121H 限两种间接路径，非排除直接实施，合格分包方指第180章组织
theorem distinctThirdParties :
    grantH true false true true true = (false,true) ∧
    grantH true true true false true = (true,false) := by decide
end MA.Entities26
#print axioms MA.Entities26.stockException
#print axioms MA.Entities26.amountUnique
#print axioms MA.Entities26.annualFloor
#print axioms MA.Entities26.dispositionBranch
#print axioms MA.Entities26.wrongBaseF
#print axioms MA.Entities26.lowerBoundG
#print axioms MA.Entities26.marginalUnitG
#print axioms MA.Entities26.longerRestriction
#print axioms MA.Entities26.distinctThirdParties
