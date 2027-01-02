import Std
namespace MA.Offices72.Offices
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section16K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section157
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section158
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section159
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section177W
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-101
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-103
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-104
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-105
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-207
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-401
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter251/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter251/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter251/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter251/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter251/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter265/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleII/Chapter279/Section60


/- Section 20(c½), for an appropriation and a fiscal year within its term.
   Exactly five separate providers. Three count once toward the statutory
   share. The common bounds are experimental, not a limit in the statute.
   All other eligibility, expense and allocation criteria are held fixed.
   Unless stated otherwise, no provider is subject to the special 1% cap. -/

def bound (lo hi x : Nat) : Prop := lo ≤ x ∧ x ≤ hi

def annual (lo hi total quota p q r s t : Nat) : Prop :=
  bound lo hi p ∧ bound lo hi q ∧ bound lo hi r ∧ bound lo hi s ∧
  bound lo hi t ∧ p + q + r + s + t = total ∧ quota ≤ p + q + r

def priorityCan (lo hi total quota x : Nat) : Prop :=
  ∃ q r s t, annual lo hi total quota x q r s t

def otherCan (lo hi total quota x : Nat) : Prop :=
  ∃ p q r t, annual lo hi total quota p q r x t

--@ 19351 | 2027财年优先组约束以当年实际发放额为分母，按整数单位换算的最低额为向上取整的101T/200 | 固定有拨款且分配总额为正。只审第20(c½)项，金额为统一不可分单位，无舍入裁量。最低额不以未发余额为分母
theorem priorityMinimum (distributed part : Nat) :
    (101 * distributed ≤ 200 * part) ↔
    (101 * distributed + 199) / 200 ≤ part := by omega

--@ 19351 | 给定三家计入法定比例、两家不计，求一家计入者全部可取金额。除余额容量外须兼顾另两家计入者的上限和两家未计入者的下限 | 任意非负整数总额与同一上下界，quota可取法定最低额或零。只论五家金额条件的可行集合，不预言实际拨款
theorem priorityProjection (lo hi total quota x : Nat) :
    priorityCan lo hi total quota x ↔
    bound lo hi x ∧ x + 4 * lo ≤ total ∧ total ≤ x + 4 * hi ∧
    quota ≤ x + 2 * hi ∧ quota + 2 * lo ≤ total := by
  unfold priorityCan annual bound
  constructor
  · rintro ⟨q,r,s,t,h⟩
    omega
  · intro h
    let target := max (x + 2 * lo) (max quota (total - 2 * hi))
    have ht : x + 2 * lo ≤ target ∧ target ≤ x + 2 * hi ∧
        quota ≤ target ∧ target + 2 * lo ≤ total ∧ total ≤ target + 2 * hi := by
      unfold target
      omega
    let q := min hi (target - x - lo)
    let s := min hi (total - target - lo)
    refine ⟨q,target - x - q,s,total - target - s,?_⟩
    unfold q s
    omega

--@ 19351 | 同一模型下，不计入比例者还能获得多少，受三家合计容量及另一家未计入者最低额共同约束 | 任意非负总额和对称上下界，仍只审第20(c½)比例与假设金额条件
theorem otherProjection (lo hi total quota x : Nat) :
    otherCan lo hi total quota x ↔
    bound lo hi x ∧ x + 4 * lo ≤ total ∧ total ≤ x + 4 * hi ∧
    quota ≤ 3 * hi ∧ quota + x + lo ≤ total := by
  unfold otherCan annual bound
  constructor
  · rintro ⟨p,q,r,t,h⟩
    omega
  · intro h
    let target := max (3 * lo) (max quota (total - x - hi))
    have ht : 3 * lo ≤ target ∧ target ≤ 3 * hi ∧ quota ≤ target ∧
        target + x + lo ≤ total ∧ total ≤ target + x + hi := by
      unfold target
      omega
    let p := min hi (target - 2 * lo)
    let q := min hi (target - p - lo)
    refine ⟨p,q,target - p - q,total - x - target,?_⟩
    unfold q p
    omega

--@ 19351 | 三个计入位置可互换，两个未计入位置也可互换，故两类一维投影结论同时适用于五个位置 | 此处对称来自只比较年发放额和同一金额区间，不断言部门分配公式在不同机构间实际对称
theorem grantSymmetries (lo hi total quota p q r s t : Nat) :
    (annual lo hi total quota p q r s t ↔ annual lo hi total quota q p r s t) ∧
    (annual lo hi total quota p q r s t ↔ annual lo hi total quota r q p s t) ∧
    (annual lo hi total quota p q r s t ↔ annual lo hi total quota p q r t s) := by
  unfold annual bound
  omega


def projectionsEqual (lo hi total quota : Nat) : Prop :=
  ∀ x, (priorityCan lo hi total quota x ↔ priorityCan lo hi total 0 x) ∧
       (otherCan lo hi total quota x ↔ otherCan lo hi total 0 x)

--@ 19351 | 当无比例条件时每家能取区间全部金额，加入比例后五家一维投影全部不变，当且仅当一家计入者取最低、或一家未计入者取最高时仍可补足 | 两个总额假设保证原模型两个端点均可实现。比较整张可行金额集的投影，不比较中签率或同一输入的实际给付
theorem projectionCut (lo hi total quota : Nat) (ord : lo ≤ hi)
    (left : hi + 4 * lo ≤ total) (right : total ≤ lo + 4 * hi) :
    projectionsEqual lo hi total quota ↔ quota ≤ lo + 2 * hi ∧ quota + hi + lo ≤ total := by
  unfold projectionsEqual
  simp only [priorityProjection,otherProjection,bound]
  constructor
  · intro h
    have h₁ := (h lo).1.mpr
    have h₂ := (h hi).2.mpr
    omega
  · intro h x
    omega

--@ 19351 | 只去掉专项比例时，新放行的联合分配恰为受其余约束且三家合计低于向上取整门槛的分配 | 以实际年发放额作分母，未计入两家拿到其余全部金额，整数单位。去掉一项是假想审核器
theorem jointLoss (lo hi total p q r s t : Nat) :
    (annual lo hi total 0 p q r s t ∧
      ¬ (101 * total ≤ 200 * (p + q + r))) ↔
    annual lo hi total 0 p q r s t ∧ p + q + r < (101 * total + 199) / 200 ∧
      99 * total < 200 * (s + t) := by
  unfold annual bound
  omega

--@ 19351 | 年总额固定时，比例条件对所有联合分配完全无影响的充要条件。计入者三份下限或另外两家容量限制中有一个已足够 | 原五家模型可行，quota取法定最低额。必要性通过使三家合计最少的真实整数分配构造，无实际授款选择主张
theorem noJointChange (lo hi total quota : Nat)
    (low : 5 * lo ≤ total) (high : total ≤ 5 * hi) :
    (∀ p q r s t, annual lo hi total 0 p q r s t ↔ annual lo hi total quota p q r s t) ↔
    quota ≤ 3 * lo ∨ quota + 2 * hi ≤ total := by
  constructor
  · intro h
    let v := max (3 * lo) (total - 2 * hi)
    have hv : 3 * lo ≤ v ∧ v ≤ 3 * hi ∧ v + 2 * lo ≤ total ∧ total ≤ v + 2 * hi := by
      unfold v
      omega
    let p := min hi (v - 2 * lo)
    let q := min hi (v - p - lo)
    let s := min hi (total - v - lo)
    have hA : annual lo hi total 0 p q (v - p - q) s (total - v - s) := by
      unfold annual bound q p s
      omega
    have hB := (h p q (v - p - q) s (total - v - s)).mp hA
    unfold annual bound at hB
    have balance : p + q ≤ v := by unfold q p; omega
    have lower : quota ≤ v := by omega
    unfold v at lower
    omega
  · intro h p q r s t
    unfold annual bound
    omega

--@ 19351 | 总额200、每家至少1时，假设上限允许每家达到1或上限，单人结果全不变的精确上限区间为50到98。联合误放恰是三家计入者合计不超100 | 上限50到196是单项两端均可实现的假设。未有机构适用年度资金1%特别上限。仅建模2027财年
theorem positiveRange (cap : Nat) (a : 50 ≤ cap) (b : cap ≤ 196) :
    (projectionsEqual 1 cap 200 ((101 * 200 + 199) / 200) ↔ cap ≤ 98) ∧
    (∀ p q r s t, (annual 1 cap 200 0 p q r s t ∧
      ¬ annual 1 cap 200 101 p q r s t) ↔
      annual 1 cap 200 0 p q r s t ∧ p + q + r ≤ 100) := by
  constructor
  · rw [projectionCut 1 cap 200 _ (by omega) (by omega) (by omega)]
    omega
  · intro p q r s t
    unfold annual bound
    omega

--@ 19351 | 同上，50至98的任何假设上限都确有误放。选三家33、33、34和其余各50，移动一个单位即从不合比例变为符合 | 五家始终有正数，未变更受款资格。联合差额由比例而非单家上限导致
theorem oneUnitShift (cap : Nat) (a : 50 ≤ cap) (b : cap ≤ 98) :
    projectionsEqual 1 cap 200 101 ∧
    annual 1 cap 200 0 33 33 34 50 50 ∧
    ¬ annual 1 cap 200 101 33 33 34 50 50 ∧
    annual 1 cap 200 101 33 33 35 49 50 := by
  refine ⟨(positiveRange cap a (by omega)).1.mpr b,?_⟩
  unfold annual bound
  omega

--@ 19351 | 总额200且假设上限99时，允许零则单人投影相同，改为每家至少1时仅非计入者的99从投影中消失 | 零仅表示本假例未获款，机构资格本身另定。仅比较两种下限对第20(c½)敏感性的影响
theorem lastUnit (x : Nat) :
    projectionsEqual 0 99 200 101 ∧
    (priorityCan 1 99 200 101 x ↔ priorityCan 1 99 200 0 x) ∧
    ((otherCan 1 99 200 0 x ∧ ¬ otherCan 1 99 200 101 x) ↔ x = 99) := by
  rw [projectionCut 0 99 200 101 (by decide) (by decide) (by decide)]
  simp only [priorityProjection,otherProjection,bound]
  omega


--@ 19351 | 在全体单人投影不变时，加入比例也不会改变一家计入者与一家未计入者的联合投影 | 仅限三加二模型，原区间两端皆可实现。结论量化任意一对异组机构的金额，并未假定受款机构之间独立
theorem mixedProjection (lo hi total quota x y : Nat)
    (ord : lo ≤ hi) (left : hi + 4 * lo ≤ total) (right : total ≤ lo + 4 * hi)
    (same : projectionsEqual lo hi total quota) :
    (∃ q r t, annual lo hi total quota x q r y t) ↔
    (∃ q r t, annual lo hi total 0 x q r y t) := by
  have cut := (projectionCut lo hi total quota ord left right).mp same
  unfold annual bound
  constructor
  · rintro ⟨q,r,t,h⟩
    exact ⟨q,r,t,by omega⟩
  · rintro ⟨q,r,t,h⟩
    let target := max quota (max (x + 2 * lo) (total - y - hi))
    have ht : x + 2 * lo ≤ target ∧ target ≤ x + 2 * hi ∧ quota ≤ target ∧
        target + y + lo ≤ total ∧ total ≤ target + y + hi := by unfold target; omega
    let q' := min hi (target - x - lo)
    exact ⟨q',target - x - q',total - target - y,by unfold q'; omega⟩

--@ 19351 | 非计入者两家合计一百或以上的组合在未设比例时可能，却不符合年发放额200时的门槛。正数模型五家单看与跨组两家合看均可不变 | 固定每家1至98，给出所有涉差异的非计入者两人组合，保留其他三家下限和上限
theorem outsidePair (s t : Nat) :
    ((∃ p q r, annual 1 98 200 0 p q r s t) ∧
      ¬ (∃ p q r, annual 1 98 200 101 p q r s t)) ↔
    1 ≤ s ∧ s ≤ 98 ∧ 1 ≤ t ∧ t ≤ 98 ∧ 100 ≤ s + t := by
  have reachable (k : Nat) :
      (∃ p q r, annual 1 98 200 k p q r s t) ↔
        1 ≤ s ∧ s ≤ 98 ∧ 1 ≤ t ∧ t ≤ 98 ∧ k + s + t ≤ 200 := by
    unfold annual bound
    constructor
    · rintro ⟨p,q,r,h⟩
      omega
    · intro h
      let p := min 98 (198 - s - t)
      let q := min 98 (199 - s - t - p)
      refine ⟨p,q,200 - s - t - p - q,?_⟩
      unfold q p
      omega
  rw [reachable,reachable]
  omega

--@ 19351 | 三家计入者任意两家中恰有同时取最小额1的联合结果被比例排除。单人金额仍可实现 | 固定五家各1至98，年发放额200。最小额并非法定配额，举例中另两家未计入者可以任意分摊剩余
theorem priorityPair (p q : Nat) :
    ((∃ r s t, annual 1 98 200 0 p q r s t) ∧
      ¬ (∃ r s t, annual 1 98 200 101 p q r s t)) ↔ p = 1 ∧ q = 1 := by
  have reachable (k : Nat) (small : k ≤ 101) :
      (∃ r s t, annual 1 98 200 k p q r s t) ↔
        1 ≤ p ∧ p ≤ 98 ∧ 1 ≤ q ∧ q ≤ 98 ∧ k ≤ p + q + 98 := by
    unfold annual bound
    constructor
    · rintro ⟨r,s,t,h⟩
      omega
    · intro h
      let r := min 98 (198 - p - q)
      let s := min 98 (199 - p - q - r)
      refine ⟨r,s,200 - p - q - r - s,?_⟩
      unfold s r
      omega
  rw [reachable 0 (by decide),reachable 101 (by decide)]
  omega

def largeLimit (eligible waiver : Bool) (centers funds paid : Nat) : Prop :=
  (eligible = false ∧ centers > 10 ∧ waiver = false) → 100 * paid ≤ funds

--@ 19351 | 法定大机构上限中的超过十家按直接及关联渠道经营的不同中心合计。直接只算十家或更少会漏掉哪些超额分配 | 第20(c)节，eligible表示第18节组织身份，waiver表示专员按法定最佳利益标准已给豁免。extra剔除重复中心，funds为项目年度资金
theorem affiliates (eligible waiver : Bool) (direct extra funds paid : Nat) :
    (largeLimit eligible waiver direct funds paid ∧
      ¬ largeLimit eligible waiver (direct + extra) funds paid) ↔
    (eligible,waiver) = (false,false) ∧ direct ≤ 10 ∧ 11 ≤ direct + extra ∧
      funds / 100 < paid := by
  unfold largeLimit
  cases eligible <;> cases waiver <;> simp <;> omega

--@ 19351 | 若两家计入者受1%上限且年度资金与实际发放均为200，第三家假设上限98，则三家相对各自上限的总空余至多为一 | 其余均有资格，五家金额各1至98，前两家均经营11个不同中心且非第18节组织、无豁免；另三家均不受该上限。恰好满足比例者可有一单位空余
theorem twinLimits (p q r s t : Nat)
    (base : annual 1 98 200 0 p q r s t)
    (one : largeLimit false false 11 200 p)
    (two : largeLimit false false 11 200 q) :
    (annual 1 98 200 101 p q r s t ↔
      (2 - p) + (2 - q) + (98 - r) ≤ 1) ∧
    (annual 1 98 200 101 p q r s t → 97 ≤ r) := by
  unfold annual bound at *
  simp [largeLimit] at one two
  omega

--@ 19351 | 同一年度资金若发放额不足年度资金，互换两个分母可同时误报超额和专项不足，两类错误的交集可精确给出 | 以受1%限制的一家属于计入者为例，grant不超过优先合计。只测两条比例且保留拨款前提，年度资金不必已全部分出
theorem twoDenominators (funds distributed counted grant : Nat) :
    ((100 * grant ≤ funds ∧ 101 * distributed ≤ 200 * counted) ∧
      ¬ (100 * grant ≤ distributed) ∧ ¬ (101 * funds ≤ 200 * counted)) ↔
    distributed < 100 * grant ∧ 100 * grant ≤ funds ∧
      (101 * distributed + 199) / 200 ≤ counted ∧
      counted < (101 * funds + 199) / 200 := by omega


/- Chapter 94. Counts are numbers of distinct vehicles or municipalities
   already meeting the statutory fault and scope tests. -/

def noScalesOrList (refused neglected unfiled : Nat) : Prop :=
  0 < refused ∨ 0 < neglected ∨ 0 < unfiled

def fieldFault (missingPosts : Nat) (weightFault request refusedWeigh : Prop) : Prop :=
  missingPosts > 0 ∨ weightFault ∨ (request ∧ refusedWeigh)

def refusedSale (contract customerDealer : Prop) (cents : Nat) : Prop :=
  ¬ contract ∧ ¬ customerDealer ∧ 5 ≤ cents ∧ cents ≤ 50 ∧ cents % 5 = 0

--@ 30654 | 冰商车辆配秤拒绝或疏忽与各经营市镇报现价的疏忽独立。错写为两类均缺时漏报的完整范围，并计入单案50美元上限 | 拒绝、疏忽按涉事零售送冰车辆计，各市镇未向计量官报送按疏忽所涉地计。即使同时触发也不推断可罚几次，charge只检拟议罚款上限
theorem retailLists (refused neglected unfiled charge : Nat) :
    (noScalesOrList refused neglected unfiled ∧ charge ≤ 50 ∧
      ¬ ((refused > 0 ∨ neglected > 0) ∧ unfiled > 0 ∧ charge ≤ 50)) ↔
    charge ≤ 50 ∧ ((refused + neglected = 0 ∧ unfiled ≥ 1) ∨
                  (refused + neglected ≥ 1 ∧ unfiled = 0)) := by
  unfold noScalesOrList
  omega

--@ 30654 30655 | 同一冰商掌管唯一送冰车辆，秤已配足。即便车身两侧张贴且按重量销售，市镇漏报与按请求拒秤仍可分别造成不同结果 | missing和weightFault只计疏忽未显著张贴现价与拒绝或疏忽按重销售。请求须买受人提出，只判行为要件，未合并罚金
theorem fieldAndOffice (unfiled missing : Nat) (weightFault request refusedWeigh : Prop) :
    (noScalesOrList 0 0 unfiled ∧ ¬ fieldFault missing weightFault request refusedWeigh) ↔
    (1 ≤ unfiled ∧ missing = 0 ∧ ¬ weightFault ∧ (request → ¬ refusedWeigh)) := by
  simp [noScalesOrList,fieldFault]
  grind

--@ 30653 30654 | 零售拒售款的合同送货例外不能移植给漏报现价的冰商。非合同且买家非冰商时按法定金额拒售可另触及不同上限 | 固定同时为冰商和零售商，秤齐全，拒绝从常规零售分销点或车以公允价值出售，支付为美国法币。比较分项上限，不主张竞合罚或累计
theorem separateSales (contract dealer : Prop) (unfiled cents proposed : Nat) :
    (noScalesOrList 0 0 unfiled ∧ ¬ (¬ contract ∧ noScalesOrList 0 0 unfiled) ↔
      contract ∧ unfiled > 0) ∧
    (refusedSale contract dealer cents ∧ proposed ≤ 100 ∧
      noScalesOrList 0 0 unfiled ∧ ¬ (proposed ≤ 50) ↔
      ¬ contract ∧ ¬ dealer ∧ 1 ≤ cents / 5 ∧ cents / 5 ≤ 10 ∧
      cents % 5 = 0 ∧ 0 < unfiled ∧ 51 ≤ proposed ∧ proposed ≤ 100) := by
  unfold noScalesOrList refusedSale
  grind


/- In Chapter 175, §§177G–L and §§177N–W are distinct ranges.
   Letter numbers below follow the alphabet (A=1). The second range is
   used as a control when classifying a broker-only contract breach. -/
def managerRange (letter : Nat) := 7 ≤ letter ∧ letter ≤ 12
def misplacedRange (letter : Nat) := 7 ≤ letter ∧ letter ≤ 23

def managerStatus (premium surplus : Nat)
    (claims negotiates employee branchManager qualifyingUnderwriter proxy : Prop) : Prop :=
  surplus ≤ 20 * premium ∧ (claims ∨ negotiates) ∧
    ¬ (employee ∨ branchManager ∨ qualifyingUnderwriter ∨ proxy)

def agentBreach (inState licensedInsurer domestic licensedProducer coverage : Prop) : Prop :=
  ((inState ∧ licensedInsurer) ∨ (¬ inState ∧ domestic)) ∧ ¬ (licensedProducer ∧ coverage)

--@ 38529 38530 | §177G通常定义下达到5%并有附加职能者，遗漏州外风险分支恰在哪些情况下漏掉§177H资格缺口 | 已管理保险业务并作代理，计单季或年度含关联方直接间接保费和上年报表保单持有人盈余，未满足其他考察期门槛。四种排除均按完整法定身份判定。州外须代表本州住所保险人
theorem agentAbroad (premium surplus : Nat)
    (claims negotiates employee branchManager qualifyingUnderwriter proxy
      inState insuredHere domestic licensed coverage : Prop) :
    let active := managerStatus premium surplus claims negotiates employee
      branchManager qualifyingUnderwriter proxy
    (active ∧ agentBreach inState insuredHere domestic licensed coverage ∧
      ¬ (active ∧ inState ∧ insuredHere ∧ ¬ (licensed ∧ coverage))) ↔
    ((surplus + 19) / 20 ≤ premium ∧ (claims ∨ negotiates) ∧
      ¬ employee ∧ ¬ branchManager ∧ ¬ qualifyingUnderwriter ∧ ¬ proxy ∧
      ¬ inState ∧ domestic ∧ (¬ licensed ∨ ¬ coverage)) := by
  simp only [managerStatus,agentBreach]
  grind

def mPenalty (letter amount : Nat) (separateBreach : Prop) : Prop :=
  amount = 0 ∨ (separateBreach ∧ managerRange letter ∧ amount ≤ 10000)

--@ 38528 38530 38531 38534 | 行政程序中独立认定的§177H资格违规和§177I缺合格书面合同而安排业务的违规各自按§177F界定的Act进入§177L。均成立时只查总额上限会漏哪些超分项额 | 固定有管理总代理人身份且发生业务安排。contract指有生效且符合法定内容的书面合同，分别认定须另行证明。零指未施加该罚。其他救济不计
theorem penaltySplit (inState insuredHere domestic licensed coverage contract : Prop)
    (h i : Nat) (fault : agentBreach inState insuredHere domestic licensed coverage)
    (noContract : ¬ contract) :
    (h + i ≤ 20000 ∧
      ¬ (mPenalty 8 h (agentBreach inState insuredHere domestic licensed coverage) ∧
        mPenalty 9 i (¬ contract))) ↔
    (h ≥ 10001 ∧ h + i ≤ 20000 ∧ i < 10000) ∨
    (i ≥ 10001 ∧ h + i ≤ 20000 ∧ h < 10000) := by
  simp [mPenalty,managerRange,fault,noContract]
  omega

--@ 38528 38534 38538 38545 | 同一主体兼两职，§177P的再保经纪书面合同违规在§177F的法名范围以外。若将两个法域混同，仅对这一违例另按§177L罚款，会在何金额区间多开一笔 | 只给§177P未以书面合同代表保险人的行为，不同时触犯§177G至L，单独行政认定。§177W的独立制裁另计，不假设其只能针对本法域。未计赔偿或其他制裁
theorem brokerOnly (p w : Nat) :
    (w ≤ 10000 ∧
      (p = 0 ∨ (misplacedRange 16 ∧ p ≤ 10000)) ∧
      ¬ mPenalty 16 p True) ↔
    1 ≤ p ∧ p ≤ 10000 ∧ w ≤ 10000 := by
  unfold mPenalty misplacedRange managerRange
  omega


/- Chapter 132A. Encoding 1202 = 12B and 1610 = 16J.
   Keep the Act, the definition domain, and express references separate. -/
def oceanAct (s : Nat) := (1202 ≤ s ∧ s ≤ 1610) ∨ s = 1800
def improvementsTest (s : Nat) := (1202 ≤ s ∧ s ≤ 1611) ∨ s = 1800
def riverDrain (residential approvedPlan approvedConservation : Prop) :=
  ¬ residential ∧ ¬ (approvedPlan ∧ approvedConservation)
def agencyBar (scope : Nat → Prop) (ad drainage : Prop) :=
  (scope 1500 ∧ ad) ∨ (scope 1700 ∧ drainage)

--@ 29151 29152 29156 29164 29165 | 对零个、一个或两个项目的组合，若把§12B中定义适用段落误当Act实体范围，§18首句对受管机关的禁止会何时多命中。独立的内河排水禁令仍有效 | 固定海洋保护区内单纯商业广告且无§16例外、或指定内河保护区新设径流通道。home含一二户住宅附属设施。只分离禁止来源，不由§18首句未命中推出可批
theorem riverNotOcean (ad pipe home plan conservation : Prop) :
    let drainage := pipe ∧ riverDrain home plan conservation
    let allSections := fun s : Nat => 1201 ≤ s ∧ s ≤ 1800
    let proper := agencyBar oceanAct ad drainage
    let widened := agencyBar allSections ad drainage
    (widened ∧ ¬ proper ↔
      ¬ ad ∧ pipe ∧ ¬ home ∧ (¬ plan ∨ ¬ conservation)) ∧
    (widened ↔ proper ∨ drainage) := by
  simp [agencyBar,oceanAct,riverDrain]
  grind

--@ 29151 29157 29163 | §16其他改良项目逐节审查范围比§12A法名范围多且仅多§16K。漏查此节，会漏掉已采纳排放条件对第21章排放许可证的约束 | 固定§16其他改良适格项目，无特定禁止，所需联邦与州批准齐全。不判断能否批准排放，只判批准时设定的条件是否也约束相应许可证。差距按节编码计，不把§16K排除于具体明引
theorem extraDischargeCondition (s : Nat) (adopted carried : Prop) :
    (improvementsTest s ∧ ¬ oceanAct s ↔ s = 1611) ∧
    (((oceanAct 1611 ∧ adopted) → carried) ∧
      ¬ ((improvementsTest 1611 ∧ adopted) → carried) ↔
      adopted ∧ ¬ carried) := by
  unfold improvementsTest oceanAct
  grind


/- Chapter 190B. An application to register an order is a Part 4 matter.
   A communication about that proceeding is governed by Part 1.
   Use 1–5 for Article 5A's own parts. Outside matters have tag 0 or >5,
   even where an unrelated article has a part with the same number. -/
def article5A (partNo : Nat) := 1 ≤ partNo ∧ partNo ≤ 5
def asState (partNo : Nat) (state country election : Prop) :=
  state ∨ (country ∧ election ∧ (partNo = 1 ∨ partNo = 2 ∨ partNo = 3 ∨ partNo = 5))

def mayRegister (qualifies pending notice certified venue : Prop) :=
  qualifies ∧ ¬ pending ∧ notice ∧ certified ∧ venue

--@ 40667 40668 40669 40670 40684 | 法院即使就第4部分登记程序按第1部分与外国法院作实质交流并记录，也不能把本次拟制为州的选择移到第4部分。扩大选择时新增的登记路径恰需哪些手续 | 已有外国监护任命且不属州定义，交流针对该法下的程序并已进行，非单纯行政事务。只审本路径。certified指以外国判决方式提交任命令、任职文书及若有担保的认证副本，venue为有资格分庭
theorem communicationNotRegistration (elected pending notice certified venue : Prop) :
    let proper := mayRegister (asState 4 False True elected) pending notice certified venue
    let broad := mayRegister (asState 1 False True elected) pending notice certified venue
    ((article5A 4 ∧ asState 1 False True elected) ∧ broad ∧ ¬ proper) ↔
      elected ∧ ¬ pending ∧ notice ∧ certified ∧ venue := by
  simp [mayRegister,article5A,asState]

--@ 40667 40669 40670 40671 | 对另一州或获准视同州的外国法院，实体交流须留记录与应请求取得有限协助管辖分别判定。记录不要求必有逐字稿 | 在本法所管程序内，已发生交流且可只记交流事实。行政事项限§104(b)，pending为外地监护或保护程序在审，request为该法院提出§105(a)所述请求。只审所列州际机制
theorem assistanceNotTranscript (state country elected admin pending request : Prop) (p : Nat) :
    let qualifies := asState 1 state country elected
    let recording := article5A p ∧ qualifies ∧ ¬ admin
    let assist := qualifies ∧ pending ∧ request
    (recording ∧ ¬ assist ↔
      1 ≤ p ∧ p ≤ 5 ∧ (state ∨ (country ∧ elected)) ∧ ¬ admin ∧ (¬ pending ∨ ¬ request)) ∧
    (assist ∧ ¬ recording ↔
      (state ∨ (country ∧ elected)) ∧ pending ∧ request ∧ (p = 0 ∨ 5 < p ∨ admin)) := by
  simp only [asState,article5A]
  grind

def expenseRoute (finding reasonable publicBody outside : Prop) :=
  finding ∧ reasonable ∧ (¬ publicBody ∨ outside)

--@ 40667 40679 | 即使当事人以不当行为促成管辖，误用第5A编自身作为向州方计费所需的额外授权仍会扩张裁量范围。精确列出误入范围 | finding含本州法院认定请求管辖当事人行为致取得指定监护人或发保护令管辖。reasonable为必要合理费用，州方含本州及其政府分支机构等。只比本款裁量门槛
theorem expensesAgainstState (finding reasonable publicBody outside : Prop) (p : Nat) :
    (expenseRoute finding reasonable publicBody (outside ∨ article5A p) ∧
      ¬ expenseRoute finding reasonable publicBody outside) ↔
    finding ∧ reasonable ∧ publicBody ∧ ¬ outside ∧ 1 ≤ p ∧ p ≤ 5 := by
  unfold expenseRoute article5A
  grind


/- Cash gifts credited to a financial institution under Chapter 201A.
   The account legend names the Massachusetts Uniform Transfers to
   Minors Act. Section 24 identifies that name with "this chapter" in
   §2. A reference to another jurisdiction's act is not that legend. -/
def maAccount (cash properCustodian legend : Prop) (children custodians : Nat) :=
  cash ∧ properCustodian ∧ legend ∧ children = 1 ∧ custodians = 1

def atTransfer (donor child keeper property : Prop) :=
  donor ∨ child ∨ keeper ∨ property

--@ 40850 40857 40835 40845 40852 | §9(a)(2)账户使用§24法名而没有章号的不可撤销赠与，单凭没有章号即排除会漏掉的§2(a)适用范围 | 固定一项已入账款，账户名义人为转让人、另一成年个人或信托公司，未成年人和保管人各一名。legend为实质对应指定语，非仅出现法名。排除§21和§22过渡及他州路线
theorem namedGift (legend chapterNumber donor child keeper property : Prop)
    (children custodians : Nat) :
    (maAccount True True legend children custodians ∧ atTransfer donor child keeper property ∧
      ¬ (maAccount True True (legend ∧ chapterNumber) children custodians ∧ atTransfer donor child keeper property)) ↔
      (legend ∧ ¬ chapterNumber ∧ children = 1 ∧ custodians = 1 ∧
        (donor ∨ child ∨ keeper ∨ property)) := by
  simp only [maAccount,atTransfer]
  grind

--@ 40850 40857 40845 40836 40846 40852 | 上述现金赠与以名称指定本章，后来全部迁离或未尽快交付控制并不单独消灭已成立的保管。若错误要求持续地域联系或已守控制义务，会漏掉哪些终止交付 | 以此前依第4节完成的赠与为限，无其他效力瑕疵，§9(c)义务仍在。after表示当前任一地域联系，died表示受益人已亡，age为存活者已达年龄。只审交付触发，不判断逾期
theorem exitAfterGift (legend donor child keeper property after timely died : Prop) (age : Nat) :
    let initial := maAccount True True legend 1 1 ∧ atTransfer donor child keeper property
    let due := initial ∧ (21 ≤ age ∨ died)
    (due ∧ ¬ (due ∧ after ∧ timely)) ↔
    legend ∧ (donor ∨ child ∨ keeper ∨ property) ∧
      (died ∨ 20 < age) ∧ (¬ after ∨ ¬ timely) := by
  simp only [maAccount,atTransfer]
  grind

def fiduciaryTransfer (adultAge dollars : Nat) (best consistent court : Prop) :=
  21 ≤ adultAge ∧ best ∧ consistent ∧ (dollars > 10000 → court)

--@ 40834 40854 40855 | 非遗嘱授权的第6节受托移转与第7节无提名的债务人移转，交另一位成年家属，超过一万美元时法院授权只在前一路足以补金额条件 | 分开两个案件，未成年人在第7节无监护人、债务为确定金额、债务人非第5或6节主体。第6节固定文件未授权的受托人，合法形式均已满足，best及consistent分别为最佳利益判断与不抵触文书
theorem twoThresholds (adultAge dollars : Nat) (best consistent court : Prop) :
    (fiduciaryTransfer adultAge dollars best consistent court ∧
      ¬ (adultAge ≥ 21 ∧ dollars ≤ 10000)) ↔
    adultAge ≥ 21 ∧ best ∧ consistent ∧ court ∧ dollars ≥ 10001 := by
  unfold fiduciaryTransfer
  grind

--@ 40834 40846 40852 40854 18697 | 第6节未提名受托移转到一般成年即达到交付年龄，而第4节赠与须到21岁。两项时间差可在同一年龄带逐人检验 | 两份已成立且保管人不同的移转，受益人入账时均未满18岁。第6节无第3节提名，majority以第4章§7第五十一项为18。死亡独立触发，不主张一般成年即取得本章成年人身份
theorem ageWindow (age : Nat) (died : Prop) :
    ((18 ≤ age ∨ died) ∧ ¬ (21 ≤ age ∨ died)) ↔
    ¬ died ∧ 18 ≤ age ∧ age ≤ 20 := by grind


/- Under Chapter 151, a class may be addressed somewhere in the law
   yet be outside the defined occupation used by §9. No certificate
   is inferred from passing a screen. -/
def subminimumScreen (occupation learner approved impaired certified : Prop) :=
  occupation ∧ (learner ∨ approved ∨ impaired ∨ certified)

def workScope (farm regularOutside reports visits : Prop) :=
  ¬ farm ∧ ¬ (regularOutside ∧ ¬ (reports ∨ visits))

--@ 35450 35446 35457 | §9以§22所指本章的职业范围为门槛。若把远程日传订单也作日常到场报告，会误将哪些外勤销售雇主列为特证候选 | 采用2002年12月16日州劳动部门函的历史解释，限§2所列经常外出销售产品、无别的排除。四项身份分别为学习者、合格学徒、法定原因致收入能力受损、依法取得证明。只比较成文法初筛
theorem dailySales (reports visits electronic learner approved impaired certified : Prop) :
    (subminimumScreen (workScope False True (reports ∨ electronic) visits)
        learner approved impaired certified ∧
      ¬ subminimumScreen (workScope False True reports visits)
        learner approved impaired certified) ↔
    electronic ∧ ¬ reports ∧ ¬ visits ∧ (learner ∨ approved ∨ impaired ∨ certified) := by
  unfold subminimumScreen workScope
  grind

--@ 35450 35446 35451 35457 | 第151章专门调整农业工资，却从职业定义中排除农活。若把专条所及等同职业，会多收哪些本已触发农业工资推定的特证候选 | 固定本州农活无争议且按现金时薪美分计。immediate含父母配偶子女及其他直系家庭成员。只审低于8美元的不可推翻推定与§9职业入口，不推断其他工资要求或能否取得证书
theorem farmingScope (age cents : Nat) (immediate learner approved impaired certified : Prop) :
    let presumption := cents < 800 ∧ ¬ (age ≤ 17 ∨ immediate)
    (presumption ∧ subminimumScreen True learner approved impaired certified ∧
      ¬ subminimumScreen (workScope True False False False) learner approved impaired certified) ↔
    18 ≤ age ∧ ¬ immediate ∧ cents ≤ 799 ∧ (learner ∨ approved ∨ impaired ∨ certified) := by
  simp only [subminimumScreen,workScope]
  grind


/- Commonwealth v. Colon-Cruz, 393 Mass. 150 (1984), note 35, is
   the external authority for taking all of the 1982 §§57–71 out of
   force. Test stale records, not the administration of any sentence. -/
def staleRule (s : Nat) := 57 ≤ s ∧ s ≤ 71

def oldFile (apply59 apply60 qualified location : Prop) :=
  (apply59 → qualified) ∧ (apply60 → location)

--@ 45288 45290 | 历史案卷有§59执行主体与§60专用场所两个独立记录域。若只撤前一项、错误保留后一项，会在哪些旧记录上多报不合格 | 只测1982年法文本中两个元数据条件。Colon-Cruz 第35注认定第57至71节整组无效为外部前提，非由Lean裁判。location指在州监狱内为该目的设置的围区或建筑，不以仅在监狱内代替
theorem staleVenue (authorized prison designated : Prop) :
    let proper := oldFile (¬ staleRule 59) (¬ staleRule 60) authorized (prison ∧ designated)
    let partialMask := oldFile (¬ staleRule 59) True authorized (prison ∧ designated)
    let textual := oldFile True True authorized (prison ∧ designated)
    (proper ∧ ¬ partialMask ↔ ¬ prison ∨ ¬ designated) ∧
    (oldFile True False authorized (prison ∧ designated) ∧ ¬ textual ↔
      authorized ∧ (¬ prison ∨ ¬ designated)) := by
  simp only [oldFile,staleRule]
  grind

--@ 44100 45290 | 仅从旧法删除场所约束，与错误地让该约束单独决定当前选刑，二者不同。对比保留无期刑结果时历史场所资料增加的虚假刑种 | 固定本州法院对行为时满21岁、一级谋杀定罪作原始量刑，未改判或减刑。仅对无期与无效旧法选项作二元测试。依据§2(a)及Colon-Cruz 第35注，不判假释
theorem oldTextCannotAuthorize (prison designated oldOption : Prop) :
    let proper := ¬ oldOption ∨ (oldOption ∧ ¬ staleRule 60 ∧ prison ∧ designated)
    let wrong := ¬ oldOption ∨ (oldOption ∧ prison ∧ designated)
    (proper ↔ ¬ oldOption) ∧ (wrong ∧ ¬ proper ↔ oldOption ∧ prison ∧ designated) := by
  simp only [staleRule]
  grind


/- Kelleher v. Cersosimo, 2 Mass. App. Ct. 904, 905–06 (1974).
   The construction of the particular written clause, including its
   condition-precedent language, comes from the decision. -/
def agreement (mandatoryClause conditionLanguage letDefeat : Prop) :=
  mandatoryClause ∧ ¬ (conditionLanguage ∧ letDefeat)

def vacateForAbsence (agreed adverse attended objected : Prop) (days : Nat) :=
  days ≤ 30 ∧ ¬ agreed ∧ ¬ adverse ∧ ¬ (attended ∧ ¬ objected)

--@ 43411 43401 43412 43404 | Kelleher依同款合同判例并引§19，前置条件用语不排除强制仲裁。若相反误读，该差异传至§12(a)(5)撤裁的全部边界 | 只限案中书面建筑合同同款、无一般合同撤销事由、非集体谈判协议。按现行条文对假想申请重算，adverse为§2程序已对异议人作不利判断，出席指参加仲裁听证，非重判原案
theorem arbitrationGate (conditionLanguage adverse attended objected : Prop) (days : Nat) :
    let grant := fun readOut =>
      vacateForAbsence (agreement True conditionLanguage readOut) adverse attended objected days
    (grant True ∧ ¬ grant False) ↔
      conditionLanguage ∧ days ≤ 30 ∧ ¬ adverse ∧ (¬ attended ∨ objected) := by
  unfold vacateForAbsence agreement
  grind

--@ 43411 43401 43403 43404 | 在同一仲裁条款下，按30日边界比较两种读法的确认结果。参与听证而不异议或逾期均会遮蔽误译 | 一方申请确认且仅争§12(a)(5)，无其他救济申请。days为收到裁决副本后按法定规则已计算的天数，排除独立欺诈等延迟起算原因，及时申请不成立按§12(d)
theorem confirmationMasked (adverse attended objected : Prop) (days : Nat) :
    let confirm := fun readOut =>
      ¬ vacateForAbsence (agreement True True readOut) adverse attended objected days
    ((confirm False ↔ confirm True) ↔
      31 ≤ days ∨ adverse ∨ (attended ∧ ¬ objected)) ∧
      (confirm False ∧ ¬ vacateForAbsence (agreement True True False)
        adverse attended objected days) := by
  unfold vacateForAbsence agreement
  grind


/- Cavadi v. DeYeso, 458 Mass. 615, 629–31 (2011). -/
def equity (judgment failed asset overlaps exclusive : Prop) :=
  judgment ∧ failed ∧ asset ∧ ¬ overlaps ∧ ¬ exclusive

def avoidance (actual good equivalent : Prop) (filing fourYears discoveryYear : Nat) :=
  actual ∧ ¬ (good ∧ equivalent) ∧ (filing ≤ fourYears ∨ filing ≤ discoveryYear)

--@ 30151 30157 30160 30161 30150 | 对重叠的实际故意转让，误让衡平路径绕过§10到期，会在哪些本来通过§9(a)的直接受让阶段多开一条路 | 仅查§5(a)(1)首手受让、§8(a)(1)所求限于偿债所需。其他衡平要件成立。日期取正确求得的四年届满与实际或合理可发现起一年届满，排除期间变更
theorem noEquityBypass (actual good equivalent : Prop)
    (filing fourYears discoveryYear : Nat) :
    let statutory := avoidance actual good equivalent filing fourYears discoveryYear
    let other := equity True True True True False
    ((actual ∧ ¬ (good ∧ equivalent)) ∧ equity True True True False False ∧
        ¬ (statutory ∨ other)) ↔
      actual ∧ (¬ good ∨ ¬ equivalent) ∧ max fourYears discoveryYear < filing := by
  unfold avoidance equity
  grind

--@ 30152 30151 30150 30157 30161 | 同一债权人有独立代持财产和另一个§5(a)(1)请求。即便逐人只看有无一路可审没有变化，把统一目的误作完全排他仍会漏掉代持财产一路 | 代持不依赖撤销欺诈转让，核判决、执行未果、不能普通执行的债务人财产。第二请求为另一次直接转让。只测两项入口，不推断赔偿或胜诉
theorem twoAssetMask (judgment failed asset actual good equivalent : Prop)
    (filing fourYears discoveryYear : Nat) :
    let stat := avoidance actual good equivalent filing fourYears discoveryYear
    let reach := equity judgment failed asset False False
    let wrong := equity judgment failed asset False True
    ((reach ∨ stat ↔ wrong ∨ stat) ∧ (reach ∧ ¬ wrong)) ↔
      judgment ∧ failed ∧ asset ∧ actual ∧ (¬ good ∨ ¬ equivalent) ∧
      filing ≤ max fourYears discoveryYear := by
  unfold avoidance equity
  grind


end MA.Offices72.Offices
#print axioms MA.Offices72.Offices.priorityMinimum
#print axioms MA.Offices72.Offices.priorityProjection
#print axioms MA.Offices72.Offices.otherProjection
#print axioms MA.Offices72.Offices.grantSymmetries
#print axioms MA.Offices72.Offices.projectionCut
#print axioms MA.Offices72.Offices.jointLoss
#print axioms MA.Offices72.Offices.noJointChange
#print axioms MA.Offices72.Offices.positiveRange
#print axioms MA.Offices72.Offices.oneUnitShift
#print axioms MA.Offices72.Offices.lastUnit
#print axioms MA.Offices72.Offices.mixedProjection
#print axioms MA.Offices72.Offices.outsidePair
#print axioms MA.Offices72.Offices.priorityPair
#print axioms MA.Offices72.Offices.affiliates
#print axioms MA.Offices72.Offices.twinLimits
#print axioms MA.Offices72.Offices.twoDenominators
#print axioms MA.Offices72.Offices.retailLists
#print axioms MA.Offices72.Offices.fieldAndOffice
#print axioms MA.Offices72.Offices.separateSales
#print axioms MA.Offices72.Offices.agentAbroad
#print axioms MA.Offices72.Offices.penaltySplit
#print axioms MA.Offices72.Offices.brokerOnly
#print axioms MA.Offices72.Offices.riverNotOcean
#print axioms MA.Offices72.Offices.extraDischargeCondition
#print axioms MA.Offices72.Offices.communicationNotRegistration
#print axioms MA.Offices72.Offices.assistanceNotTranscript
#print axioms MA.Offices72.Offices.expensesAgainstState
#print axioms MA.Offices72.Offices.namedGift
#print axioms MA.Offices72.Offices.exitAfterGift
#print axioms MA.Offices72.Offices.twoThresholds
#print axioms MA.Offices72.Offices.ageWindow
#print axioms MA.Offices72.Offices.dailySales
#print axioms MA.Offices72.Offices.farmingScope
#print axioms MA.Offices72.Offices.staleVenue
#print axioms MA.Offices72.Offices.oldTextCannotAuthorize
#print axioms MA.Offices72.Offices.arbitrationGate
#print axioms MA.Offices72.Offices.confirmationMasked
#print axioms MA.Offices72.Offices.noEquityBypass
#print axioms MA.Offices72.Offices.twoAssetMask
