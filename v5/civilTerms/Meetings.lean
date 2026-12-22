import Std
namespace MA.LocalBodies
-- County compensation in dollars and cents. No travel is required in the first two tests.
def daily (days dollars : Nat) : Prop := 5 * days ≤ dollars ∧ dollars ≤ 500
--@ 24281 24258 | 若每日最低额与全年上限同时约束同一替补委员，实际服务天数不超过100才可能满足，两条在第101日相差至少5美元 | 假设依第12条合法任命、同年累计、无差旅，未证明服务超100日在事实上可发生
theorem feasible (days : Nat) : (∃ dollars, daily days dollars) ↔ days ≤ 100 := by
 constructor
 · rintro ⟨p,h⟩
   unfold daily at h
   omega
 · intro h; exact ⟨5*days, by unfold daily; omega⟩
--@ 24281 | 100日时若差旅每英里10美分计入总上限，任一正里程都会突破500美元；另计则可以支付 | 以往返总英里为输入，两种解释作敏感性分析，不选择其一
theorem travel (m : Nat) (h : 0 < m) : daily 100 500 ∧ 50000 < 50000+10*m := by
 unfold daily; omega
def distinctTown (canOrganize sameCommissionerTown sameAlternateTown : Bool) :=
 !canOrganize || (!sameCommissionerTown && !sameAlternateTown)
--@ 24258 | 通常替补人选与既任委员同镇或替补间同镇均受限，不能另行组成时居住地不再排除 | 无法组成作为外部事实，仅检居住地条件，不核任命程序
theorem fallback : ¬distinctTown true true false ∧ ¬distinctTown true false true ∧
 distinctTown false true true := by decide
-- Counts by county, considering exactly four named counties with no signers elsewhere.
def petition (a b c d : Nat) : Prop :=
 24 ≤ a+b+c+d ∧ a ≤ 6 ∧ b ≤ 6 ∧ c ≤ 6 ∧ d ≤ 6
--@ 23523 | 当所有申请人只来自指定四县时总人数和单县上限同时满足当且仅当每县恰六人，三县不足 | 已确认申请人为本州应税居民；法院有权执行，非自动胜诉
theorem exactlyFour (a b c d : Nat) :
 petition a b c d ↔ a=6 ∧ b=6 ∧ c=6 ∧ d=6 := by unfold petition; omega
--@ 23523 | 给四县各六人的合格名单在原县加一人后名单反而不合格 | 数整个联名名单，不讨论能否剔除多余签名
theorem addingSigner : petition 6 6 6 6 ∧ ¬petition 7 6 6 6 := by unfold petition; omega
def prevail (a b : Nat) : Option Bool :=
 if a=b then none else some (decide (b<a))
--@ 25549 | 同场通过的两个冲突方案中唯一得票较高者随两边同增票数保持，平票无法仅由最高票唯一选出 | 两方案均已通过，未引入抽签或其他平票法
theorem equalGain (a b k : Nat) :
 prevail (a+k) (b+k) = prevail a b ∧ prevail a a = none := by simp [prevail]
def charterFirst (adopted inconsistent : Bool) := adopted && inconsistent
--@ 25549 25550 | 即使方案甲得票领先且距原选举仅两年，依43B章通过的不一致章程规定仍可优先；四年门槛限制的是另行撤销提问 | 已知章程依法采纳、确有不一致；未判定票数相同情况下的救济
theorem beforeFour : prevail 501 500 = some true ∧ (2:Nat)<4 ∧ charterFirst true true ∧
 ¬charterFirst true false := by decide
def timelyFound (days places : Nat) (station report newspaper : Bool) :=
 decide (days≤2) && (newspaper || if station then report else decide (2≤places))
def vests (posted appearedWithinYear : Bool) := posted && !appearedWithinYear
--@ 33861 33864 | 价值至少三美元、失主未知且一年内未出现，站点存在与否只在报站与两处张贴恰有一项满足时改变本模型结果，报纸替代可消除差别 | 只比较同一两日内行为，报纸须本镇发行，张贴地点合格，且无后续失主主张
theorem stationDifference (days places : Nat) (report newspaper : Bool) :
 (vests (timelyFound days places true report newspaper) false ≠
  vests (timelyFound days places false report newspaper) false) ↔
 days ≤ 2 ∧ ¬newspaper ∧ (report ≠ decide (2 ≤ places)) := by
 cases newspaper <;> cases report <;> by_cases d : days ≤ 2 <;> by_cases p : 2 ≤ places <;>
 simp [vests,timelyFound,d,p]
--@ 33861 33864 | 第二日报纸公告可替代报告，失主年内出现仍阻断本条归属；有站时仅在两处张贴不足 | 同一拾得物满足金额和失主未知条件，只检第1和5条路径
theorem newspaperRoute :
 vests (timelyFound 2 0 true false true) false ∧ ¬vests (timelyFound 2 0 true false true) true ∧
 ¬vests (timelyFound 2 2 true false false) false := by decide
def seatCount (year : Nat) := if (year-1960)%3=0 then 1 else 3
--@ 33471 | 自1960年起医院理事会任意连续三年六月应任命人数之和恰为七 | 只计常规任命，任期三年，不计补缺
theorem cycle (y : Nat) (h : y≥1960) :
 seatCount y + seatCount (y+1) + seatCount (y+2) = 7 := by
 unfold seatCount
 split <;> split <;> split <;> omega
def twoYears (first second : Nat) := 2 * first + second
--@ 24319 | 第一年补半、第二年补四分之一，第二年地方分摊恰为首年两倍时两年补助相等 | 农技学校符合74A建校条件，金额按四倍缩放，不计四舍五入
theorem aidEqual (first second : Nat) : (twoYears first second = 4 * first) ↔ second = 2 * first := by
 unfold twoYears; omega
def elections (term yearsAfter : Nat) := decide (10 ≤ term ∧ term ≤ 30 ∧ term = yearsAfter)
--@ 25710 | 合格债券从发行算第10和30年到期可行，9和31年越界，外部期限上限未加入 | 只取整年，已满足发行和文书前提，另有冲突限制按本条排除
theorem bondTerm : elections 10 10 ∧ elections 30 30 ∧ ¬elections 9 9 ∧ ¬elections 31 31 := by decide
end MA.LocalBodies
#print axioms MA.LocalBodies.feasible
#print axioms MA.LocalBodies.travel
#print axioms MA.LocalBodies.fallback
#print axioms MA.LocalBodies.exactlyFour
#print axioms MA.LocalBodies.addingSigner
#print axioms MA.LocalBodies.equalGain
#print axioms MA.LocalBodies.beforeFour
#print axioms MA.LocalBodies.stationDifference
#print axioms MA.LocalBodies.newspaperRoute
#print axioms MA.LocalBodies.cycle
#print axioms MA.LocalBodies.aidEqual
#print axioms MA.LocalBodies.bondTerm
