import Std
namespace MA.Elections
-- First Monday of November is a day number from 1 through 7.
def tenth (m : Nat) := (m+7,m+21)
def fifteenth (m : Nat) := (m+1,m+21)
--@ 18358 18384 | 第十与第十五修正案对十一月首次选举从第二个周一改到首周一后的周二，提前六日；补选仍在第四周一，间隔由14日增至20日 | 历史版本，假设首次未选齐众议员且须再开会，不混同逐日延会
theorem november (m : Nat) :
 (tenth m).1 = (fifteenth m).1+6 ∧ (tenth m).2 = (fifteenth m).2 ∧
 (tenth m).2 - (tenth m).1 = 14 ∧ (fifteenth m).2 - (fifteenth m).1 = 20 := by
 unfold tenth fifteenth; simp
def may (day lastWednesday : Nat) := decide (day ≥ 1 ∧ day+10 ≤ lastWednesday)
--@ 18467 | 五月最后一个星期三可落25至31日，1至15日对所有这些日历都符合至少提前十日 | 仅历史众议选举日条件，不套用到十一月版本
theorem maySafe (day : Nat) :
 (∀ w : Nat, 25 ≤ w → w ≤ 31 → may day w) ↔ 1 ≤ day ∧ day ≤ 15 := by
 simp [may]; constructor
 · intro h; have t := h 25 (by decide) (by decide); omega
 · intros; omega
inductive Calendar where | annual | biennial | revised | split
def election (era : Calendar) (executive : Bool) (offset : Nat) :=
 let every := match era with
 | .annual => 1
 | .biennial | .revised => 2
 | .split => if executive then 4 else 2
 decide (offset%every = 0)
--@ 18462 18328 18344 18346 | 原始众议员年选改隔年；以各自首选年为零，LXXXII行政长官四年周期和立法两年周期仅在余二年份分离 | 分版本比较，行政长官只指州长而非顾问；偶年并非一概选州长
theorem cycle (n : Nat) :
 election .annual false 1 ∧ ¬ election .biennial false 1 ∧
 election .biennial true n = election .revised true n ∧
 ((election .split false n ∧ ¬ election .split true n) ↔ n%4=2) := by
 simp [election]; omega
def first (w : Nat) (noonThursday : Bool) := if noonThursday then w+1 else w
def hold (executive : Bool) (chosen qualified : Bool) :=
 !executive && !(chosen && qualified)
--@ 18328 18344 18346 | LXIV原州长起期为首周三，LXXX与LXXXII改为次日中午；LXXXII届满后立法席位有待继任者选出并合格条款，州长的固定终点无该附句 | 只识别本条明示延任，未裁定继任程序及具体时间争议
theorem terms (w : Nat) (c q : Bool) :
 first w true = first w false + 1 ∧ ((hold false c q ∧ ¬ hold true c q) ↔ ¬(c ∧ q)) := by
 cases c <;> cases q <;> simp [first,hold]
def succession (governorDied deputyDied qualified : Bool) :=
 if governorDied && deputyDied then 2 else if governorDied && qualified then 1 else 0
--@ 18344 18346 | 两版均将两位当选人去世转双空缺；仅州长当选人在副手具资格前死亡，副手具资格时升任 | 以死亡满足法定时间关系为输入，0仅指未触发两项，双空缺的LV后续另核
theorem successor : succession true true false = 2 ∧ succession true false false = 0 ∧
 succession true false true = 1 ∧ succession false true true = 0 := by decide
def treasury (old : Bool) (consecutiveUnits : Nat) :=
 if old then decide (consecutiveUnits ≤ 5) else decide (consecutiveUnits ≤ 3)
--@ 18504 18328 | 财政主管原五个连续年度与LXIV三届两年任期，连续六年在两个旧上限下结果相异 | 两种已替代制度，均取整届并包括拟任届；不据此主张仍有限任
theorem treasuryLimit (k : Nat) :
 (treasury false k ∧ ¬ treasury true (2*k)) ↔ k=3 := by simp [treasury]; omega
def houseChoice (votes : Nat) := min votes 4
def governor (votes : Nat) := min 2 (houseChoice votes)
def lieutenant (votes : Nat) := governor votes
def senateList (openSeats eligible : Nat) := min eligible (2*openSeats)
--@ 18478 18491 18455 | 未过半旧制中州长与副州长各先取至多四名再由众院选二名交参院；参院空缺按两倍空缺数选候选池，三席时可达六名 | 历史候选数与足额测试，不处理票数并列、无候选和后续修正
theorem runoff (n : Nat) (h : 6 ≤ n) :
 houseChoice n=4 ∧ governor n=2 ∧ lieutenant n=2 ∧ senateList 3 n=6 := by
 unfold lieutenant governor houseChoice senateList; omega
def viaSheriff (received sent : Nat) := decide (30 ≤ received ∧ 17 ≤ sent ∧ sent ≤ received)
def straight (lead : Nat) := decide (17 ≤ lead)
def summit (lead councillors : Nat) (firstYear former : Bool) :=
 decide (lead = 14 ∧ councillors = 5) && (firstYear == former)
--@ 18453 18454 18478 18491 | 原参议与正副州长选票转送两道最迟节点相差十三日；从直接送达的最晚日到参议召集日又有三日，首年审验机关不同 | 只核原五月时间表、五位顾问及新旧机关，送达封缄等其他手续合格
theorem returns (d : Nat) :
 (viaSheriff 30 (30-d) ↔ d ≤ 13) ∧ straight (14+3) ∧ ¬ straight (14+2) ∧
 summit 14 5 true true ∧ ¬ summit 14 5 true false ∧ summit 14 5 false false := by
 simp [viaSheriff,straight,summit]; omega

def replacement (session : Bool) (neglect : Nat) :=
 if neglect < 10 then none else some (if session then 1 else 2)
--@ 18386 | 州务卿等可履职后怠于具备资格满十日视为空缺，此时开会与休会两种填补途径分离 | 1为两院同室合投，2为州长经顾问建议同意任命；只读本修正案空缺条款，其他修正另计
theorem vacancy (d : Nat) :
 (replacement true d ≠ replacement false d) ↔ 10 ≤ d := by
 unfold replacement; split <;> simp_all <;> omega
def oldCouncil (senatorsAccepting : Nat) := (9-senatorsAccepting,40-senatorsAccepting)
def seats (revised : Bool) (n : Nat) := if revised then n==1 else decide (n ≤ 2)
def grouped (senate council perDistrict : Nat) (contiguous : Bool) :=
 decide (senate=40 ∧ council=8 ∧ perDistrict=5 ∧ council*perDistrict=senate) && contiguous
--@ 18497 18499 18385 | 原九席顾问由参院人选接受八席时还须外补一席，原一区可出两人；XVI改八区各一，四十参区条件下每五个相连参区一组 | 原四十人假设无人其他退出，新制只验数目与连通性，非实际分区方案
theorem council : oldCouncil 8 = (1,32) ∧ seats false 2 ∧ ¬ seats true 2 ∧
 grouped 40 8 5 true ∧ ¬ grouped 40 8 5 false ∧ ¬ grouped 40 8 4 true := by decide
inductive Turn where | senate | governors | council deriving DecidableEq
def next (vacant executiveUnchosen : Bool) :=
 if vacant then Turn.senate else if executiveUnchosen then Turn.governors else Turn.council
--@ 18502 | 两院旧选举顺序中，补参院空缺优先于未选出的州长与副手，前两事均无待办才进入顾问环节 | 历史文本，允许延日并不改变次序
theorem ordering (v g : Bool) :
 next true true = .senate ∧ next false true = .governors ∧
 (next v g = .council ↔ ¬v ∧ ¬g) := by cases v <;> cases g <;> decide
def delegates (june together signed stamped recalled : Bool) :=
 june && together && signed && stamped && !recalled
--@ 18512 | 旧邦联代表即使六月同室联选并取得签章，任内召回仍排除其继续任职 | 仅历史委任，首个十一月周一起的一年内；库注明联邦宪法采纳后废止
theorem recall : delegates true true true true false ∧ ¬ delegates true true true true true ∧
 ¬ delegates true true true false false := by decide


#print axioms MA.Elections.november
#print axioms MA.Elections.maySafe
#print axioms MA.Elections.cycle
#print axioms MA.Elections.terms
#print axioms MA.Elections.successor
#print axioms MA.Elections.treasuryLimit
#print axioms MA.Elections.runoff
#print axioms MA.Elections.returns
#print axioms MA.Elections.vacancy
#print axioms MA.Elections.council
#print axioms MA.Elections.ordering
#print axioms MA.Elections.recall
end MA.Elections
