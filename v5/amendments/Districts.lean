import Std
namespace MA.Districts
-- Distinct snapshots, not simultaneously applied.
inductive Era where | original | voters | revision71 | revision92 | revision101
def splitBlocked (era : Era) (residents : Nat) (wardOrPrecinct : Bool) : Option Bool :=
 match era with
 | .original => none
 | .voters => some true
 | .revision71 => some (decide (residents < 12000) || wardOrPrecinct)
 | .revision92 => some (decide (residents < 6000))
 | .revision101 => some (decide (residents < 2500))
--@ 18389 18335 18361 18288 | 众院选区拆镇限制由一律禁止到一万二、六千、二千五百门槛，不拆选举小区时相邻版本分歧的完整区间 | 依次对照原XXI、LXXI、XCII、CI，一律禁止指原XXI城镇；通过单项限制不保证划分合宪
theorem thresholdHistory (p : Nat) :
 (splitBlocked .voters p false ≠ splitBlocked .revision71 p false ↔ 12000 ≤ p) ∧
 (splitBlocked .revision71 p false ≠ splitBlocked .revision92 p false ↔ 6000 ≤ p ∧ p < 12000) ∧
 (splitBlocked .revision92 p false ≠ splitBlocked .revision101 p false ↔ 2500 ≤ p ∧ p < 6000) := by
 simp [splitBlocked]; omega
--@ 18335 | 即便人口刚好一万二，切开该镇选举小区仍违反禁止拆分条件 | LXXI历史版本，按镇而非城市
theorem precinct : splitBlocked .revision71 12000 true = some true ∧
 splitBlocked .revision71 12000 false = some false := by decide
def seatLoad (era : Era) (house : Bool) :=
 match era with
 | .revision101 => if house then 160 else 40
 | .revision92 | .revision71 | .voters => if house then 240 else 40
 | .original => if house then 0 else 40
--@ 18361 18288 18390 18389 | 比较两院人数，原XXI与XXII和XCII的六比一到CI的四比一，众院少八十席，参院不变 | 只论议席总数，不要求每一参院区恰含若干完整众院区；原始制度不取固定众院数
theorem chamberRatio :
 seatLoad .voters true = 6*seatLoad .voters false ∧
 seatLoad .revision92 true = 6*seatLoad .revision92 false ∧
 seatLoad .revision101 true = 4*seatLoad .revision101 false ∧
 seatLoad .revision92 true = seatLoad .revision101 true+80 ∧
 seatLoad .revision92 false = seatLoad .revision101 false := by decide

def balance (voters : Bool) (p q v w : Nat) := if voters then v == w else p == q
--@ 18390 18335 18361 18288 | 按合格选民和按居民衡量，两参院区恰好等数可以双向分离 | 仅对照精确相等目标，未否定尽可能接近的合法安排；两个候选区均连通
theorem denominator :
 balance true 1000 1100 700 700 ∧ ¬ balance false 1000 1100 700 700 ∧
 balance false 1000 1000 700 680 ∧ ¬ balance true 1000 1000 700 680 := by decide
def townOf (usual : Nat) (exception : Option Nat) := exception.getD usual
def count (base town usual : Nat) (e : Option Nat) :=
 base + if townOf usual e == town then 1 else 0
--@ 18292 18288 | 普查通常居所和立法例外把一人从甲镇改归乙镇，在甲镇其余恰2499人时改变CI拆分禁令 | CIX文字与CI人口门槛的条件组合，明确给定有效例外且两镇不同，CXVII后续替代另核
theorem moved (n : Nat) :
 (splitBlocked .revision101 (count n 1 1 none) false = some false ∧
 splitBlocked .revision101 (count n 1 1 (some 2)) false = some true) ↔ n = 2499 := by
 simp [count,townOf,splitBlocked]; omega

def original (old : Bool) (polls : Nat) :=
 if polls < 150 then (if old then 1 else 0) else 1+(polls-150)/225
def underXII (polls : Nat) :=
 if polls < 300 then 10*polls/300 else
 10*(1+(polls-300)/450) + 10*((polls-300)%450)/450
def smallXIII (population : Nat) := population/160
--@ 18464 18370 | 旧有镇原始席额与第十二修正案十年折算相比，未满300计税人时原来每年可选、后来常规不足十次 | 原始150人以下已建制镇例外；只比较常规，不含财产估值年、联合选区等修正
theorem smallPolls (n : Nat) (h : n < 300) : original true n = 1 ∧ underXII n < 10 := by
 simp only [underXII,if_pos h]; unfold original; split <;> simp <;> omega
--@ 18464 18370 | 原始第三席在600出现，第十二修正案第二个完整常年席要到750，749仅有19个常规代表年 | 历史计税人数，不是总人口；不计特别选举
theorem thresholds : original false 599 = 2 ∧ original false 600 = 3 ∧
 underXII 749 = 19 ∧ underXII 750 = 20 ∧ original false 149 = 0 ∧ original true 149 = 1 := by decide
--@ 18371 | 第十三修正案起初小镇每160居民给一次常规机会，未满1200人口时恰七次的范围 | 历史初始门槛；估值年份额外机会及随后比例调整分开
theorem inhabitants (n : Nat) (h : n < 1200) :
 smallXIII n = 7 ↔ 1120 ≤ n ∧ n ≤ 1199 := by unfold smallXIII; omega
def joining (under13 : Bool) (month yesA allA yesB allB : Nat) :=
 decide (month < (if under13 then 8 else 7) ∧ allA < 2*yesA ∧ allB < 2*yesB)
--@ 18370 18371 | 两镇各过半同意组区时，两版大会日期窗口相差七月；合计过半不代替各镇过半 | 历史普查年内分别合法召集，输入为当场合格投票者与同意数，月份有效
theorem joiningGap (m : Nat) :
 ((joining true m 6 10 3 5 ∧ ¬ joining false m 6 10 3 5) ↔ m = 7) ∧
 ¬ joining true 6 9 10 2 5 ∧ 10+5 < 2*(9+2) := by simp [joining]; omega
def district (n largest : Nat) := decide (13 ≤ n ∧ largest ≤ 6)
def oldCap (districts seats : Nat) := decide (districts ≤ seats)
--@ 18451 18371 | 原始参议选举至少十三区、一区至多六席，后续第十三修正案每区至少一席使四十席制最多四十区 | 分开测试历史约束，不把人数下限视作充分条件，税额或人口比例另核
theorem districtCount : ¬ district 12 4 ∧ ¬ district 13 7 ∧ district 13 6 ∧
 oldCap 40 40 ∧ ¬ oldCap 41 40 := by decide
def senator (years : Nat) (inDistrict : Bool) := decide (years ≥ 5) && inDistrict
def representative (years : Nat) (written : Bool) := decide (years ≥ 1) && written
--@ 18456 18465 18390 18288 | 居州满五年且当时住选区不必在区满一年，反之在区满一年也未必居州满五年 | 参议与众议资格中的居住要件，众院假定书面投票；不同版本财产及其他要求另查
theorem intervals : senator 5 true ∧ ¬ representative 0 true ∧
 representative 1 true ∧ ¬ senator 1 true ∧ ¬ representative 1 false := by decide
def expense (annulled timely unauthorized : Bool) (trips : Nat) :=
 if annulled || !timely || unauthorized then 0 else min trips 1
--@ 18404 18464 | 原始每会期获准离席且及时出席者最多一次往返，XXXV删除这一宪法依据，差异恰在存在合格行程时 | 不否定其他成文法下的费用
theorem travel (t : Nat) (a b : Bool) :
 (expense true a b t ≠ expense false a b t) ↔ a ∧ ¬ b ∧ t > 0 := by
 cases a <;> cases b <;> simp [expense] <;> omega


#print axioms MA.Districts.thresholdHistory
#print axioms MA.Districts.precinct
#print axioms MA.Districts.chamberRatio
#print axioms MA.Districts.denominator
#print axioms MA.Districts.moved
#print axioms MA.Districts.smallPolls
#print axioms MA.Districts.thresholds
#print axioms MA.Districts.inhabitants
#print axioms MA.Districts.joiningGap
#print axioms MA.Districts.districtCount
#print axioms MA.Districts.intervals
#print axioms MA.Districts.travel
end MA.Districts
