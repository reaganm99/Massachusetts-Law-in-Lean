import Std
namespace MA.Portions37
-- Massachusetts G.L. c. 62C. All tax amounts in cents.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62c/Section35a
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section35B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section35D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section36B
-- Test threshold after removing each eligible cent once, even if two bases overlap.
def substantial (required raw removed : Nat) :=
  100000 < raw-removed ∧ required < 10*(raw-removed)

--@ 23396 | 若按披露和充分依据两种剔除理由重复扣同一部分，使原本严格过线变成不过线，恰在正确剔除后余额超过门槛且不超过门槛加重叠额时 | 整分且已申报，正确剔除额按并集，两个理由分别成立，无其他调整，单测重大少报路径
theorem doubleRemoval (req raw union overlap : Nat)
    (_sub : overlap ≤ union) (_valid : union ≤ raw) :
    let floorCut := max 100000 (req/10)
    (substantial req raw union ∧ ¬substantial req raw (union+overlap)) ↔
      floorCut < raw-union ∧ raw-union ≤ floorCut+overlap := by
  unfold substantial
  dsimp
  omega

--@ 23396 | 应列税额20000美元、原少报2200美元，其中同一150美元同时具备两种剔除理由，重复扣减会错过2000美元严格门槛 | 假设该部分不在滥用清单内、披露充分且处理有合理基础并有实质权威依据；不计算处罚基数
theorem overlapCase :
    substantial 2000000 220000 15000 ∧ ¬substantial 2000000 220000 30000 := by
  unfold substantial
  omega

def reduce (authority disclosed basis listed : Prop) :=
  authority ∨ (disclosed ∧ basis ∧ ¬listed)
--@ 23396 23397 | 同一事项被列入滥用清单只排除披露加合理基础一项，恰在无独立实质权威依据而披露与合理基础俱备时改变剔除结果 | 名单状态作为外部事实；仅限35A(d)的重大少报调整，不推断名单中确有此类项目或个案豁免
theorem listedItem (authority disclosed basis : Prop) :
    (reduce authority disclosed basis False ∧ ¬reduce authority disclosed basis True) ↔
      ¬authority ∧ disclosed ∧ basis := by
  unfold reduce
  grind

-- Individual underpayment portion. The two (b) predicates are evaluated independently.
def exposed (filed negligent large cause faith : Prop) :=
  filed ∧ (negligent ∨ large) ∧ ¬(cause ∧ faith)
--@ 23396 23397 | 即使排除重大少报，该部分仍可能因过失而触发。仅具合理事由且无善意时，第35B条这项保护不足 | 限已申报和该部分过失已独立认定；不认定有合理事由必能与过失共存；不处理名单另行豁免
theorem residual (n c f : Prop) :
    (exposed True n False c f ↔ n ∧ (¬c ∨ ¬f)) ∧
    (exposed True n False True False ↔ n) ∧ ¬exposed False n True c f := by
  unfold exposed
  grind

def relief36 (officialWritten specificWritten relied failure : Prop) :=
  officialWritten ∧ specificWritten ∧ relied ∧ ¬failure
--@ 23396 23397 23404 | 对具备35A触发事由的已申报部分，先问35B是否禁止施罚，再问若已评罚是否因依赖错误书面答复而须减免；仅第二层才排除的条件可精确分离 | 只讨论同一可归因金额，输入含职务答复错误、特定书面请求、合理依赖、信息缺失致错；不推两类认定事实独立
theorem reliefOrder (cause faith advice request relied failed : Prop) :
    let before := exposed True False True cause faith
    let after := before ∧ ¬relief36 advice request relied failed
    (before ∧ ¬after) ↔
      (¬cause ∨ ¬faith) ∧ advice ∧ request ∧ relied ∧ ¬failed := by
  dsimp [exposed,relief36]
  grind

def inconsistent (sameLaw : Prop) (actual alternate : Nat) :=
  sameLaw ∧ actual < alternate
--@ 23399 | 对同一事项分别对照两个他州，适用其一解释使本州所得增加，另一使其减少，以净额判定会漏报首个差异的精确范围 | 假设两个他州均申报且相关法律实质相同，按州分别审视，合并只作反事实，金额为应税所得而非税额
theorem stateByState (actual high low : Nat) (h : low ≤ actual) :
    (inconsistent True actual high ∧ ¬inconsistent True (2*actual) (high+low)) ↔
      0 < high-actual ∧ high-actual ≤ actual-low := by
  simp only [inconsistent,true_and]
  omega

--@ 23396 23399 | 假设不一致未披露且同一税额全部另受少缴百分之二十加罚，两项相加为该税额的百分之一百二十。若误取较高者，低估额恰为该税额五分之一 | 相关税款与受罚少缴部分假定同额，另行适用事实已认定，无豁免，单位为五分之一分，不混用所得与税额
theorem cumulative (tax : Nat) :
    5*tax + tax = 6*tax ∧ 5*tax + tax - max (5*tax) tax = tax := by omega
end MA.Portions37
#print axioms MA.Portions37.doubleRemoval
#print axioms MA.Portions37.overlapCase
#print axioms MA.Portions37.listedItem
#print axioms MA.Portions37.residual
#print axioms MA.Portions37.reliefOrder
#print axioms MA.Portions37.stateByState
#print axioms MA.Portions37.cumulative
