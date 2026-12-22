import Std
namespace MA.Franchise29

def retry (firstMonday : Nat) (representativesChosen : Bool) : Option Nat :=
  if representativesChosen then none else some (firstMonday + 21)
--@ 18384|代表未选出则再会最早22日至迟28日，已选出者无此再会|XV旧文，参LXIV及LXXX，仅代表补会|-A(x>=1,x<=7,O(x+21<22,x+21>28))
theorem fourth (m : Nat) (h : 1 ≤ m) (k : m ≤ 7) :
    (∃ n, retry m false = some n ∧ 22 ≤ n ∧ n ≤ 28) ∧ retry m true = none :=
  ⟨⟨m+21,rfl,by omega,by omega⟩,rfl⟩

--@ 18385|召集令日期与次年首周三相隔十日，唯一可能为十二月22至28日|XVI按连续日计，限表面当选者，后修XXV LXIV LXXX另查|-A(x>=1,x<=7,y+10==31+x,O(y!=21+x,y<22,y>28))
theorem summons (wed issue : Nat) (h : wed ≥ 1) (k : wed ≤ 7) :
    issue + 10 = 31 + wed ↔ issue = wed + 21 ∧ 22 ≤ issue ∧ issue ≤ 28 := by omega

def school (town state lawful : Bool) (control spend : Nat) :=
  (town || state) && lawful && decide (control = spend)
--@ 18387|两项资金并存仍不能补正支出地与监管机关属地不符|XVIII旧文已取代，仅支出必要条件，控制指命令及监督|-A(x!=y,O(A(O(a,b),x==y),z.Xor(A(O(a,b),y==y),O(a,b)),A(O(a,b),False,y==y)))
theorem wrongTown (x y : Nat) (h : x ≠ y) (town state : Bool) :
    school town state true x y = false ∧
    school town state true y y = (town || state) ∧
    school town state false y y = false := by
  simp [school,h]

--@ 18389|240席在每区一到三席时至少80区，等号排除一席区及二席区|XXI历史，后XXXIII LXXI CI CIX，不保证地理可行|-A(x>=0,y>=0,t>=0,x+2*y+3*t==240,O(x+y+t<80,A(x+y+t==80,x+y>0)))
theorem districts (one two three : Nat) (h : one+2*two+3*three=240) :
    80 ≤ one+two+three ∧ (one+two+three = 80 ↔ one=0 ∧ two=0) := by omega

def survey (year : Nat) := year = 1857 ∨ ∃ k : Nat, year = 1865+10*k
--@ 18390|1857选民普查八年后开始居民普查周期，按首年直接加十将漏算|XXII历史后经XXXIII LXXI XCII CI CIX，限年份|-A(x>=0,1867==1865+10*x)
theorem census : survey 1857 ∧ survey 1865 ∧ ¬survey 1867 := by
  refine ⟨Or.inl rfl,Or.inr ⟨0,rfl⟩,?_⟩
  rintro (h|⟨k,h⟩) <;> omega

def obstacle (prior child : Bool) (postYears : Nat) :=
  !prior && !child && decide (postYears < 2)
--@ 18391|原有选举权受保护不能自动豁免新任职权的归化后居住限制|XXIII已被XXVI撤销，外国出生其他条件具备，按权利分别解读，整年|+A(x>=0,x<2,a,N(b),N(c),N(A(N(a),N(c),x<2)),A(N(b),N(c),x<2))
theorem vested (y : Nat) (h : y<2) :
    obstacle true false y = false ∧ obstacle false false y = true ∧
    obstacle false true y = false ∧ obstacle false false 2 = false := by
  simp [obstacle,h]

def interim (recess adviceConsent eligible localResident requireLocal : Bool) :=
  recess && adviceConsent && eligible && (!requireLocal || localResident)
--@ 18394|闭会任命若继受第一句属地限制，两读法仅在其他条件齐而非当地人时分叉|XXV假设闭会时出现空缺，资格输入除争议条件，不裁断|-z.Xor(z.Xor(A(a,b,c),A(a,b,c,d)),A(a,b,c,N(d)))
theorem locality (a b c d : Bool) :
    interim a b c d false ≠ interim a b c d true ↔
      a=true ∧ b=true ∧ c=true ∧ d=false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

inductive Clause | vote | office | saving | child | external deriving DecidableEq
open Clause
def retained (cs : List Clause) := cs.filter (· == external)
--@ 18395|全文撤销同步消除两限制和两但书，独立法源保留，不能从引文复活但书|XXVI仅处理XXIII效力，不假定溯及或创设权利|-A(N(a),O(A(a,b),A(a,c),A(a,d),A(a,e)))
theorem quoted (xs : List Clause) :
    retained ([vote,office,saving,child] ++ xs) = retained xs ∧
    retained [external,office] = [external] := by simp [retained]

def barred (faculty sheriff : Bool) (after : Bool) := sheriff || (faculty && !after)
--@ 18396|哈佛列举职务者若兼任警长，删除前后仍有同时占席障碍|XXVII限第六章第二条并职，非接受新职后的辞席效果|-A(b,N(O(b,A(a,N(c)))))
theorem remaining (faculty after : Bool) : barred faculty true after = true := by
  simp [barred]

def unlinked (w h u v : Bool) := (w || u) && (h || v)
def matched (war1 honor1 war2 honor2 : Bool) := (war1 && honor1) || (war2 && honor2)
--@ 18397|不同役期分散满足战时服役与荣退不满足同一役期关联|XXVIII原文后经XXXI，假设两次美军海陆役且其他资格齐|+A(a,N(b),N(c),d,O(a,c),O(b,d),N(O(A(a,b),A(c,d))))
theorem separateTours (a b c d : Bool) :
    (unlinked a b c d ≠ matched a b c d ↔
    (a=true ∧ b=false ∧ c=false ∧ d=true) ∨
    (a=false ∧ b=true ∧ c=true ∧ d=false)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def aidShield (warHonor otherwiseOk current past : Bool) :=
  warHonor && otherwiseOk && (current || past)
--@ 18399|只识别当前市镇救助会遗漏恰好合格且仅曾受助的一组|XXXI改写XXVIII，限该项拒票理由，不推出现行投票资格|-z.Xor(z.Xor(A(a,b,O(c,d)),A(a,b,c)),A(a,b,N(c),d))
theorem earlierAid (a b c d : Bool) :
    aidShield a b c d ≠ aidShield a b c false ↔
    a=true ∧ b=true ∧ c=false ∧ d=true := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

def oldTax (exempt listedPaid assessedInWindow : Bool) :=
  exempt || (listedPaid && assessedInWindow)
--@ 18400|被删文字限制评税期，付款及时不能补正过早评税，法定免税另有路径|XXXII撤销引文，历史且假定其他资格及税种地区满足|-z.Xor(z.Xor(O(a,A(b,c)),O(a,b)),A(N(a),b,N(c)))
theorem assessment (ex paid time : Bool) :
    oldTax ex paid time ≠ oldTax ex paid true ↔
      ex=false ∧ paid=true ∧ time=false := by
  cases ex <;> cases paid <;> cases time <;> decide

--@ 18401|两院都过半须合计多出至少两票差，合计过半仍可一院不足|XXXIII按各院全员计算，仅办理业务，例用40与160|-A(2*x>t,2*y>u,2*(x+y)<t+u+2)
theorem pooling (s h seats members : Nat) (hs : 2*s>seats) (hh : 2*h>members) :
    2*(s+h)≥seats+members+2 ∧ 2*(20+100)>40+160 ∧ ¬2*20>40 := by omega

end MA.Franchise29
#print axioms MA.Franchise29.fourth
#print axioms MA.Franchise29.summons
#print axioms MA.Franchise29.wrongTown
#print axioms MA.Franchise29.districts
#print axioms MA.Franchise29.census
#print axioms MA.Franchise29.vested
#print axioms MA.Franchise29.locality
#print axioms MA.Franchise29.quoted
#print axioms MA.Franchise29.remaining
#print axioms MA.Franchise29.separateTours
#print axioms MA.Franchise29.earlierAid
#print axioms MA.Franchise29.assessment
#print axioms MA.Franchise29.pooling
