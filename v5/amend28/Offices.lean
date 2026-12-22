import Std
namespace MA.Amend28
inductive Requester where | governor | council | senate | house | individual | privateParty
def qualifiedRequester : Requester → Bool
  | .individual | .privateParty => false
  | _ => true
def advisory (who : Requester) (law important solemn : Bool) :=
  qualifiedRequester who && law && important && solemn
--@ 18350|两院各自可作为机构请求意见，单个议员不能仅凭成员身份行使该权；纯事实问题即使重大也不足|LXXXV替换第三章第二条，仅审列名主体和法律问题性质，不决定法院答复义务|+A(a,b,c,N(d),A(a,b,c),N(A(d,b,c)))
theorem memberNotChamber : advisory .senate true true true ∧ ¬ advisory .individual true true true ∧
    ¬ advisory .council false true true := by decide

-- Ballot-level constraints cannot be checked from aggregate equality alone.
def grouped (governor deputy : Bool) := governor == deputy
def combinedCount (first second : Bool) := first.toNat + second.toNat
--@ 18351|两张单选票互相抵消可产生州长副州长相同总票数，汇总相同不足证明逐票联选合规|LXXXVI固定同一政党组合，仅看不得单投，双空表示该组未投，未判整张票作废|+A(a!=b,c!=d,z.If(a,1,0)+z.If(c,1,0)==z.If(b,1,0)+z.If(d,1,0))
theorem cancellation : combinedCount true false = combinedCount false true ∧
    ¬ grouped true false ∧ ¬ grouped false true ∧
    grouped true true ∧ grouped false false := by decide

def committee (present hearing report : Nat) :=
  decide (present ≤ hearing ∧ hearing ≤ present+30 ∧ hearing ≤ report ∧ report ≤ hearing+10)
--@ 18352|重组方案委员会30日听证和随后10日报告合成最迟第40日，第40日合法报告必对应第30日听证|LXXXVII第2节，前两项与60日均按同一日序推论，不以报告替代议院表决|-A(x<=y,y<=x+30,y<=t,t<=y+10,O(t>x+40,A(t==x+40,y!=x+30)))
theorem latestReport (p h r : Nat) (ok : committee p h r) :
    r ≤ p+40 ∧ (r = p+40 → h = p+30) ∧ committee p (p+30) (p+40) := by
  simp [committee] at *;omega

inductive Provider where | state | city | town | outsider
def listed : Provider → Bool
  | .outsider => false
  | _ => true
def development (p : Provider) (municipal purposeConforms : Bool) :=
  (municipal,listed p && municipal && purposeConforms)
--@ 18353|工商业发展目的的公共属性与直接供给主体区分，市镇和州并列，私人主体不能仅凭公共属性主张本条明列权力|LXXXVIII仅核直接列举，不排除其他法律委托，方式须符合议会决定|+A(a,b,N(c),N(A(a,b,c)))
theorem publicFunction : development .outsider true true = (true,false) ∧
    development .town true true = (true,true) ∧ development .state true false = (true,false) := by decide

-- V is a historical participation rule, not a current test for militia personnel.
inductive Rank where | captain | subaltern | other
def companyVote (memberOf : Nat) (electionOf : Nat) (rank : Rank) :=
  match rank with
  | .other => false
  | _ => decide (memberOf = electionOf)
--@ 18354|同连选举尉官的参加权不延及另一连，即使同一人具有普通民兵身份|历史V已由LIII废止，限给定成员所属单连，其他军阶不推断|-A(x!=y,x==y)
theorem respectiveCompany (m n : Nat) (h : m ≠ n) :
    companyVote m m .captain ∧ ¬ companyVote m n .captain ∧
    companyVote m m .subaltern ∧ ¬ companyVote m n .subaltern := by simp [companyVote,h]

def beforeDuty (taken signed entered : Nat) (_appointed _military : Bool) :=
  decide (max taken signed < entered)
--@ 18355|效忠誓言既须作出又须签署，任一晚于履职即不满足；任命的军职同样适用|VI限普通誓言，时点为严格先后事件，非仅同日，替代确认另判|-A(x<t,y>=t,mx(x,y)<t)
theorem lastStep (taken signed entered : Nat) (x y : Bool) :
    beforeDuty taken signed entered x y ↔ taken < entered ∧ signed < entered := by
  simp [beforeDuty];omega

inductive Qualification where | allegiance | office | otherOath | declaration | subscription | outside
def prohibited (enumeratedOffice forEntry : Bool) (item : Qualification) :=
  enumeratedOffice && forEntry && match item with
  | .otherOath | .declaration | .subscription => true
  | _ => false
--@ 18356|附加签署即使没有附加宣誓仍落入本条资格禁令，非入职目的不由本条判断|VII对象限五类列举职务，outside仅表示本条未列，无授权推论|+A(a,b,c,N(d),A(a,b,O(c,d)))
theorem signatureOnly : prohibited true true .subscription ∧ ¬ prohibited true false .subscription ∧
    ¬ prohibited true true .office ∧ ¬ prohibited false true .declaration := by decide

def dissolves (firstWednesday day : Nat) (_proclamation : Bool) :=
  decide (day+1 = firstWednesday)
--@ 18358|一月首周三前一日自动解散不依州长公告，若首日即周三则解散在前一历年|X首段历史日序，零为上年末日，非已由XV替换的十一月选举安排|-A(x>=1,x<=7,y>=0,y+1==x,z.Xor(y==0,x==1))
theorem december (wed day : Nat) (p : Bool) (h : dissolves wed day p) :
    (day = 0 ↔ wed = 1) ∧ dissolves wed day (!p) := by
  simp [dissolves] at *;omega

def enactedAgain (recommend timely origin reenacted _changed : Bool) :=
  recommend && timely && origin && reenacted
--@ 18359|建议修正程序下重订后的法案须再交州长，即使议会未按建议改变内容|XC第3节替换LVI，限有效首次退回原院且十日内，未推定州长批准|+A(a,b,c,d,N(e),A(a,b,c,d))
theorem freshPresentment : enactedAgain true true true true false ∧
    ¬ enactedAgain true true true false true ∧ enactedAgain true true true true true := by decide

def districtResidence (stateMonths districtMonths : Nat) (residentAtElection : Bool) :=
  (decide (12 ≤ districtMonths),decide (60 ≤ stateMonths) && residentAtElection)
--@ 18361|众院连续居区一年与参院连续居州五年且当选时在区可双向分离|历史XCII由CI废止，只证明选前住所差异，周年整月，选后失州籍另判|+A(x>=60,y<12,y>=0,a,b,t>=12,t<=u,u<60)
theorem crossedResidency :
    districtResidence 60 1 true = (false,true) ∧ districtResidence 59 12 true = (true,false) ∧
    districtResidence 60 0 false = (false,false) := by decide

-- Elimination of the one-year conjunct is not elimination of the remaining predicates.
def residenceScreen (months : Nat) (others : Bool) := others && decide (12 ≤ months)
--@ 18362|删除一年州内居住条件恰使其余门槛均过且州内不足一年者改变结果，其他条件未过仍不过|XCIII局部删改的投影，其余要求固定，按连续整历月，非登记结论|-A(x>=0,z.Xor(A(a,x>=12)!=a,A(a,x<12)))
theorem changedOnly (m : Nat) (others : Bool) :
    residenceScreen m others ≠ others ↔ others ∧ m < 12 := by cases others <;> simp [residenceScreen]

def qualifyingAge (birthday cutoff : Nat) := birthday+19 ≤ cutoff
--@ 18363|按周年序号若新旧年龄门槛发生分歧，则只能介于第十九与第二十一次生日之间，两个周年边界均可分辨|XCIV用19替换21的历史窗口，后由C改18，出生与考察时点按同一周年刻度|-A(x>=0,y>=0,z.Xor(A(x+19<=y,x+21>y),O(y==x+19,y==x+20)))
theorem intermediateYears (born atYear : Nat) :
    (qualifyingAge born atYear ∧ ¬ born+21 ≤ atYear) ↔
      atYear = born+19 ∨ atYear = born+20 := by unfold qualifyingAge;omega

def belowMarketBar (hundredths fullYears assessed market : Nat) :=
  decide ((hundredths < 500 ∨ fullYears < 2) ∧ assessed < market)
--@ 18364|不足五英亩或活跃使用未满两年只触发不低于市价的限制，按市价并不违反该下限|XCIX限农园用途，本条并不保证达到门槛就享受折价，面积按百分之一英亩|-A(x>=0,y>=0,t>0,z.Xor(A(O(x<500,y<2),t-1<t),O(x<500,y<2)))
theorem valuation (a y m : Nat) (small : a < 500 ∨ y < 2) :
    ¬ belowMarketBar a y m m ∧ (belowMarketBar a y (m-1) m ↔ 0 < m) := by
  simp [belowMarketBar,small];omega

end MA.Amend28
#print axioms MA.Amend28.memberNotChamber
#print axioms MA.Amend28.cancellation
#print axioms MA.Amend28.latestReport
#print axioms MA.Amend28.publicFunction
#print axioms MA.Amend28.respectiveCompany
#print axioms MA.Amend28.lastStep
#print axioms MA.Amend28.signatureOnly
#print axioms MA.Amend28.december
#print axioms MA.Amend28.freshPresentment
#print axioms MA.Amend28.crossedResidency
#print axioms MA.Amend28.changedOnly
#print axioms MA.Amend28.intermediateYears
#print axioms MA.Amend28.valuation
