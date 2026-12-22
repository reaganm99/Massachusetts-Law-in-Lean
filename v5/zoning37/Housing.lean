import Std
namespace MA.Housing37

-- GL 40B §20 and 760 CMR 56.03(3). Acreage variables are hundredths
-- of an acre. Denominator is net of exclusions, counted only once.
def glLand (site total : Nat) := 200*site ≥ 3*total
def regLand (site total : Nat) := 200*site > 3*total
def annual (start total : Nat) := start>1000 ∧ 1000*start>3*total
def stock (eligible census : Nat) := 10*eligible > census
def statutory (s t a e n : Nat) := glLand s t ∨ annual a t ∨ stock e n
def regulatory (s t a e n : Nat) := regLand s t ∨ annual a t ∨ stock e n

--@ 24775 15694 | 在三条量化路径中，州法满足而规章逐字不满足恰为一般土地等于1.5%且其余两条均未超过各自上限 | 同一合格面积及全年普查口径，净面积正且以百分之一英亩计，未纳入规划认证等其他理由，不是最终裁断
theorem delta (s t a e n : Nat) :
 (statutory s t a e n ∧ ¬regulatory s t a e n) ↔
  200*s=3*t ∧ (a≤1000 ∨ 1000*a≤3*t) ∧ 10*e≤n := by
 unfold statutory regulatory glLand regLand annual stock; omega

--@ 24775 15694 | 分母每200个最小面积单位才有一次精确等值，故仅比较显示为1.50%的经舍入报告不足以定位分歧 | 固定净分母和同一分子，证明精确整点条件，未将实测地块限定为整数英亩
theorem grid (t : Nat) :
 (∃ s, glLand s t ∧ ¬regLand s t) ↔ t%200=0 := by
 constructor
 · rintro ⟨s,h,k⟩
   unfold glLand at h; unfold regLand at k
   have eq : t = 200*(67*s-t) := by omega
   omega
 · intro h; exact ⟨3*(t/200), by unfold glLand regLand;omega⟩

--@ 24775 15694 | 年度门槛的最小整数面积为十英亩与净面积千分之三向下取整中较大者再加一个计量单位 | 单位百分之一英亩，同一开工日历年，其他项目已于初次送件前终批且计数资格齐备，未舍入原比率
theorem nextAnnual (start total : Nat) :
 annual start total ↔ 1+max 1000 (3*total/1000) ≤ start := by
 unfold annual;omega

def yearAreas (own other approval filed : Nat) :=
 own + if approval<filed then other else 0
--@ 15694 24775 | 他项终批在本案初次送件当日，把严格在先误作不晚于会翻转年度门槛，恰在两项合并超过而本项未过时 | 同年开工，假设其余在册、许可、善意推进等条件已满足；仅隔离补助机构终批时间
theorem sameDay (own other d total : Nat) :
 (annual (own+other) total ∧ ¬annual (yearAreas own other d d) total) ↔
  own ≤ max 1000 (3*total/1000) ∧ max 1000 (3*total/1000)<own+other := by
 simp only [nextAnnual,yearAreas];split <;> omega

-- A qualifying housing authority parcel is added to the denominator
-- together with the share occupied by eligible units. Baseline at equality.
--@ 15694 24775 | 原净地正好等于州法一般土地界值时，加入住房局地块后规章严格门槛是否满足，完全取决于新增地块自身合格占比 | 不推断住房局土地在州法下分类，只比较规章要求加入的地块与排除后的精确基线，附属景观已按比例计入
theorem authority (s t parcel share : Nat) (h : 200*s=3*t) :
 regLand (s+share) (t+parcel) ↔ regLand share parcel := by
 unfold regLand;omega

--@ 15694 | 一块湿地与政府土地排除范围重叠时，重复扣减使规章地积测试误过的精确区间 | t为依法只扣一次后的净地，重叠不大于净地，湿地有禁建令且不含住房局例外，分子不变
theorem duplication (s t overlap : Nat) (h : overlap≤t) :
 (regLand s (t-overlap) ∧ ¬regLand s t) ↔
  200*s≤3*t ∧ 3*t<200*s+3*overlap := by
 unfold regLand;omega

def generalGround (stockOnly land other : Bool) := stockOnly || land || other
def listedUphold (denial units land other proved : Bool) :=
 proved && (denial || land) && generalGround units land other
def conclusive (units land other proved : Bool) :=
 proved && generalGround units land other
--@ 15694 15698 | 若56.07(2)(b)1的任何案件涵盖附条件批准，而56.03(1)括号限两类土地，则宽读单独命中恰在已举证非土地理由而未过土地门槛的附条件案件 | 仅比较充分理由的列举范围，已履行56.03(8)，未将一方沉默解释为禁止维持
theorem parenthesis (d u l o p : Bool) :
 (conclusive u l o p=true ∧ listedUphold d u l o p=false) ↔
 d=false ∧ l=false ∧ p=true ∧ (u=true ∨ o=true) := by
 cases d <;> cases u <;> cases l <;> cases o <;> cases p <;> decide

def nonprofitLoss (margin first second : Nat) := margin<first+second
--@ 24775 15693 15698 24777 | 非营利申请人两条件各自均可承受，合并却触发不经济上诉条件，当且仅当最大单项成本不超余量而合计超过 | 固定可实现最大余量，成本独立可加，无替代方案；非营利非限息主体，排除对非住宅部分的特别处理
theorem cumulative (m a b : Nat) :
 (¬nonprofitLoss m a 0 ∧ ¬nonprofitLoss m 0 b ∧ nonprofitLoss m a b) ↔
 max a b≤m ∧ m<a+b := by unfold nonprofitLoss;omega

def excludedLoss (loss nonres byRight : Bool) := loss && !(nonres && !byRight)
--@ 15696 15693 24777 | 单一条件移除非当然许可的非住宅部分时，单看财务亏损与按56.05(8)(d)限定后判断上诉前提发生差异的完整条件 | 只比较Uneconomic分类；无其他条件、非拒绝，不否认其他程序救济
theorem carveOut (loss n r : Bool) :
 (loss ≠ excludedLoss loss n r) ↔ loss=true ∧ n=true ∧ r=false := by
 cases loss <;> cases n <;> cases r <;> decide

-- In a conditional approval compare one proposed modification. Both safety
-- floors are assumed to refer to the same assisting agency.
structure Record where
 loss : Bool
 consistent : Bool
 restores : Bool
 protects : Bool
 safe : Bool

def mustDirect (r : Record) :=
 r.loss && r.consistent && r.restores && r.protects && r.safe
def glBlocks (r : Record) := r.consistent || !r.safe
--@ 24775 15694 24778 | 2000英亩既有30英亩、年新增10英亩、千户恰百户时，只有州法一般土地触发；若因此认定一致，第23条阻止修改，即使项目不经济 | 综合听证后，程序完备，各口径一致，无其他理由；只判州法充分保护，规章数值失败不推出撤销
theorem threeEqual :
 statutory 3000 200000 1000 100 1000 ∧ ¬regulatory 3000 200000 1000 100 1000 ∧
 (∀ r : Record, r.loss=true → (r.consistent=true ↔ statutory 3000 200000 1000 100 1000) → glBlocks r=true) := by
 have s : statutory 3000 200000 1000 100 1000 := by unfold statutory glLand annual stock;omega
 exact ⟨s,by unfold regulatory regLand annual stock;omega, fun r _ h => by simp [glBlocks,h.mpr s]⟩

def permittedPair (r : Record) (direct modify : Bool) :=
 (mustDirect r=true → direct=true) ∧ (glBlocks r=true → modify=false)
--@ 24778 15698 | 一致但不经济条件可安全调整并保护全部地方利益时，若委员会指令地方委员会修改等同委员会自己修改，同一行为无法同时满足禁止与命令 | 两侧采用同一条件、认定、主体归属及安全标准，只测56.07(5)(a)3与第23条末句；原条件已加，不预断规则效力
theorem imputed (r : Record) :
 (¬∃ act, permittedPair r act act) ↔
 r.loss=true ∧ r.consistent=true ∧ r.restores=true ∧ r.protects=true ∧ r.safe=true := by
 rcases r with ⟨a,b,c,d,e⟩
 cases a <;> cases b <;> cases c <;> cases d <;> cases e <;>
  simp [permittedPair,glBlocks,mustDirect]

--@ 24778 15698 | 分开记录委员会发令与委员会直接改变条件则任意事实组合均有相容赋值 | 只测试窄读，另由地方执行；未断言指令不属间接修改，亦未排除其他款要求
theorem differentiated (r : Record) :
 ∃ direct modify, permittedPair r direct modify := by
 exact ⟨true,false,fun _ => rfl,fun _ => rfl⟩

def canWaive (barred hardship defeats conflicts : Bool) :=
 !barred && hardship && defeats && !conflicts
--@ 15699 15698 24778 | 未被排除的一般条款在双重困难目的条件下可考虑豁免，而56.07(5)(a)3的修改张力即使在相同事实下也不能经此消除 | 仅56.08(2)授权，不裁效力；第三款义务与禁止同归于委员会，原条件不合法亦假定已实际附加
theorem fixed (r : Record) (h : mustDirect r=true) :
 (¬∃ a, permittedPair r a a) ∧
 (∀ conflict, canWaive true true true conflict=false) ∧
 canWaive false true true false=true := by
 rw [imputed]
 exact ⟨by simpa [mustDirect,and_assoc] using h,fun _ => rfl,rfl⟩

--@ 15696 15698 24778 | 若把地方不得附不经济条件当作所有实际决定均遵守的事实假设，上述修改争点消失 | 以56.05(8)(d)合规为前提，不能将此假设用于排除实际申诉
theorem compliance (r : Record) (complied : r.loss=false) :
 ∃ a, permittedPair r a a := by
 exact ⟨false,by simp [permittedPair,mustDirect,complied]⟩

def glVacate (reasonable consistent : Bool) := !reasonable && !consistent
def regVacate (consistent : Bool) := !consistent
--@ 24778 15698 24775 | 对拒绝的撤销，若合理性与地方需求一致性独立，规章比州法额外触发恰为合理但不一致 | 对比明文命令，未认定存在该类事实；合理性若必然蕴含一致性则无差
theorem denial (reasonable consistent : Bool) :
 (glVacate reasonable consistent ≠ regVacate consistent) ↔
 reasonable=true ∧ consistent=false := by
 cases reasonable <;> cases consistent <;> decide

def deemed (days : Nat) (done alternative : Bool) :=
 30<days ∧ done=false ∧ alternative=false
--@ 24778 15698 | 规章第六款未重述请愿人同意另案的例外；若机械忽略则在满30天未履行且同意另案时提前推定原令为地方行为 | days为命令登录后届满整日数，取第31日起，假定无中止；沉默可由州法补充
theorem enforcement (days : Nat) (done alt : Bool) :
 (deemed days done false ∧ ¬deemed days done alt) ↔
 31≤days ∧ done=false ∧ alt=true := by
 cases alt <;> simp [deemed] <;> omega

-- All day offsets below are measured from filing/receipt of a complete
-- application unless the theorem identifies a different reference event.
def localClock (opening _span post : Nat) := opening≤30 ∧ post≤40
def extendedClock (opening span post toll : Nat) (consent : Bool) :=
 opening≤30 ∧ post≤40 ∧ (span≤180+toll ∨ consent=true)
--@ 24776 15696 15698 15694 | 已按州法期限开听并决定，仍可能触发委员会审理推定批准动议的新增事由，恰在实际听证超出180日加停算期且没有书面同意 | 提交及时，未延期、无过渡例外；仅计56.03(8)停算且取已确认天数，须动议和听证，未主张自动胜诉
theorem extraGround (o s p t : Nat) (c : Bool) :
 (localClock o s p ∧ ¬extendedClock o s p t c) ↔
 o≤30 ∧ p≤40 ∧ 180+t<s ∧ c=false := by
 cases c <;> simp [localClock,extendedClock] <;> omega

--@ 24776 15696 15694 | 开听、审理、决定均按时的总耗时上界为250日加停算，恰取上界要求三个阶段均耗尽额度 | 无书面延长，扣除合法停算，假设末日均营业，从完整收件计至决定不含备案
theorem ceiling (o s p t : Nat) (h : extendedClock o s p t false) :
 o+s+p≤250+t ∧ (o+s+p=250+t ↔ o=30 ∧ s=180+t ∧ p=40) := by
 simp [extendedClock] at h;omega

--@ 15696 15694 | 5000户城镇三案各不超过大型项目门槛，在审总数仍可触发第四案暂缓，其最小最大项目规模为67户 | 三项已同时听证，各自有1至200户，超过200户即可考虑暂缓；仅证明规章授权门槛，不裁30日州法是否停算
theorem concurrent :
 (∀ x y z : Nat, x+y+z>200 → 67≤max x (max y z)) ∧
 (67:Nat)+67+67>200 ∧ (67:Nat)≤200 := by
 constructor
 · intro x y z h;omega
 · decide

def timely (start day limit : Nat) := start≤day ∧ day≤start+limit
--@ 24776 15696 15697 | 听证结束后决定与备案各自及时，却超过规章无书面备案的40日触发线，当且仅当决定在第27至40日且备案延迟超过剩余额度 | 取决定当天为备案计时起点，书面备案可晚14天；56.06(4)(g)另行上诉入口，不等于州法推定批准
theorem filing (vote lag : Nat) (h : vote≤40) (k : lag≤14) :
 (40<vote+lag) ↔ 27≤vote ∧ vote≤40 ∧ 40-vote<lag := by omega

--@ 24777 15697 | 通知晚于备案时，按州法通知日起算尚及时而按规章备案日起算逾期的实际收到日区间 | 假设两者相距至多20天，普通拒绝，无延展或末日闭门；通知日期不当然等于实际知悉日
theorem noticeLag (filed notice received : Nat)
 (h : filed≤notice) (k : notice≤filed+20) :
 (timely notice received 20 ∧ ¬timely filed received 20) ↔
 filed+20<received ∧ received≤notice+20 := by unfold timely;omega

--@ 24777 15697 | 决定备案后第三日发通知，申请人从通知起第20天寄到，按通知读法及时但按备案读法已过3天 | 实收日为备案后第23日，费用和申请齐备，无延长；不裁法定通知是否等同备案
theorem sample : timely 3 23 20 ∧ ¬timely 0 23 20 := by unfold timely;omega

def deemedPlan (receipt mailed : Nat) := mailed>receipt+90
def compliantReview (complete decision : Nat) := timely complete decision 90
--@ 15694 | 住房生产计划收件完整性审核耗时不超过30天时，完整后90天内决定仍可能已触发初收后90天未邮寄的视为批准，区间长度恰等于完整审核时长 | 假定完整可审、决定即寄出；不把两处起点强行统一，不主张实际双重决定
theorem plan (receipt complete mailed : Nat) (h : receipt≤complete)
 (k : complete≤receipt+30) :
 (deemedPlan receipt mailed ∧ compliantReview complete mailed ↔
 receipt+90<mailed ∧ mailed≤complete+90) ∧
 (complete+90)-(receipt+90)=complete-receipt := by
 unfold deemedPlan compliantReview timely;omega

def timelyBoard (days : Nat) (docs : Bool) := days≤15 ∧ docs=true
def municipality (days review : Nat) (docs favor : Bool) :=
 timelyBoard days docs ∧ (review>30 ∨ favor=true)
--@ 15694 15696 15699 | 对已经受理的异议，部门逾期推定有利地方不能补救地方自身第16日才主张理由的失权，且该程序不可依通常困难条款豁免 | 56.08过渡排除不适用，申请人及时异议，天数分别从当地开听与部门收齐材料起算；不排除中间上诉
theorem lost (delay : Nat) (h : 30<delay) :
 municipality 15 delay true false ∧ ¬municipality 16 delay true false ∧
 canWaive true true true false=false := by
 simp [municipality,timelyBoard,canWaive,h]

--@ 15694 | 同为15日挑战期，若申请人晚收书面通知，按地方发信日起算会错排一段本可提出异议的日期 | 地方及时主张，送达不晚于发出后15天，异议手续完整；失权仅指本程序
theorem response (sent actual reply : Nat) (h : sent≤actual) (k : actual≤sent+15) :
 (timely actual reply 15 ∧ ¬timely sent reply 15) ↔
 sent+15<reply ∧ reply≤actual+15 := by unfold timely;omega

--@ 15698 24776 | 上诉中认定实质变更发回地方后，30日重开与终结后40日决定并不推出发回起70日完成 | 假设只审变更关联部分，听证持续一天，未将示例性超过10%标准当作不可反驳认定
theorem remand : localClock 30 1 40 ∧ (30:Nat)+1+40>70 := by
 unfold localClock;omega
-- When all other reasons for consistency are fixed, does the precise
-- comparator alter the *statutory* duty to vacate an unreasonable denial?
def vacate (minimum other unreasonable : Prop) :=
 unreasonable ∧ ¬(minimum ∨ other)
--@ 24775 24778 15694 15698 | 将土地等号分歧传递到拒绝撤销义务后，规章数值替代州法可翻转结果，当且仅当拒绝不合理、无其他一致理由、土地精确等值且其余量化路径未达 | 已完备主张举证程序，比较同一第23条裁判公式代入两套数值；其他涵盖全部独立理由，未主张有权改写州法
theorem decisive (s t a e n : Nat) (other unreasonable : Prop) :
 (vacate (regulatory s t a e n) other unreasonable ∧
  ¬vacate (statutory s t a e n) other unreasonable) ↔
 unreasonable ∧ ¬other ∧ 200*s=3*t ∧ (a≤1000 ∨ 1000*a≤3*t) ∧ 10*e≤n := by
 classical
 rw [← delta]
 unfold vacate
 constructor
 · rintro ⟨⟨u,np⟩,no⟩
   exact ⟨u,fun h => np (.inr h),Classical.byContradiction fun h =>
    no ⟨u,fun f => f.elim h (fun o => np (.inr o))⟩,fun h => np (.inl h)⟩
 · rintro ⟨u,no,h,nr⟩
   exact ⟨⟨u,fun p => p.elim nr no⟩,fun p => p.2 (.inl h)⟩

--@ 24775 24778 15694 15698 | 无其他依据的合成反例在既有30英亩时翻转，增加百分之一英亩后不再翻转 | 仅对照数值代入撤销命令；2000净英亩，年度合格用地1英亩，万户中900户，假设拒绝不合理且程序完整
theorem witness :
 vacate (regulatory 3000 200000 100 900 10000) False True ∧
 ¬vacate (statutory 3000 200000 100 900 10000) False True ∧
 ¬vacate (regulatory 3001 200000 100 900 10000) False True := by
 unfold vacate statutory regulatory glLand regLand annual stock
 decide
end MA.Housing37
#print axioms MA.Housing37.delta
#print axioms MA.Housing37.grid
#print axioms MA.Housing37.nextAnnual
#print axioms MA.Housing37.sameDay
#print axioms MA.Housing37.authority
#print axioms MA.Housing37.duplication
#print axioms MA.Housing37.parenthesis
#print axioms MA.Housing37.cumulative
#print axioms MA.Housing37.carveOut
#print axioms MA.Housing37.threeEqual
#print axioms MA.Housing37.imputed
#print axioms MA.Housing37.differentiated
#print axioms MA.Housing37.fixed
#print axioms MA.Housing37.compliance
#print axioms MA.Housing37.denial
#print axioms MA.Housing37.enforcement
#print axioms MA.Housing37.extraGround
#print axioms MA.Housing37.ceiling
#print axioms MA.Housing37.concurrent
#print axioms MA.Housing37.filing
#print axioms MA.Housing37.noticeLag
#print axioms MA.Housing37.sample
#print axioms MA.Housing37.plan
#print axioms MA.Housing37.lost
#print axioms MA.Housing37.response
#print axioms MA.Housing37.remand
#print axioms MA.Housing37.decisive
#print axioms MA.Housing37.witness
