import Std
namespace MA.Franchise29

def propertyBlock (ownLocal : Nat) (annulled : Bool) : Bool :=
  !annulled && decide (ownLocal < 1000)
--@ 18402|同一财产总额可在旧制下有相反结果，删除后不再由此分流|XXXIV只撤销州内本人自有自由保有地产限制，按千镑下限读法，其他资产不计|+A(x>=0,x<1000,y>0,x+y==1000)
theorem wealth (x y : Nat) (h : x+y=1000) (k : 0<y) :
    propertyBlock x false = true ∧ propertyBlock (x+y) false = false ∧
    propertyBlock x true = false ∧ propertyBlock (x+y) true = false := by
  simp [propertyBlock,h]
  omega

def excessPower (special named : Bool) (need total lotCap : Nat) :=
  special && named && decide (need < total ∧ total ≤ lotCap)
def dispose (power appropriated saleAuthorized forValue : Bool) :=
  power && appropriated && saleAuthorized && forValue
--@ 18403|把适宜两侧建地上限只用在余地会放宽征收权，差异可在超限一个单位时出现|XXXIX特定主体道路目的及完全产权假定，按指定总面积读，未裁定土地适宜性|+A(x>0,x<=y,t==y+1,t-x>0,t-x<=y,t>y)
theorem lots (need cap : Nat) (pos : 0 < need) (fit : need ≤ cap) :
    0 < cap+1-need ∧ cap+1-need ≤ cap ∧ excessPower true true need (cap+1) cap = false ∧
      dispose true false true true = false := by
  simp [excessPower,dispose]
  omega

def paidRounds (timely noUnauthorizedExit : Bool) (n : Nat) : Nat :=
  if timely && noUnauthorizedExit then min 1 n else 0
--@ 18404|跨两个符合条件的会期各有往返时合并计数将少计一次，擅离则所在会期无给付|XXXV已取消的旅费原句，及时性由众院判断，计往返非金额|-A(x>0,y>0,mn(1,x)+mn(1,y)!=mn(1,x+y)+1)
theorem sessions (n m : Nat) (a : n>0) (b : m>0) :
    paidRounds true true n + paidRounds true true m =
      paidRounds true true (n+m)+1 ∧ paidRounds true false m = 0 := by
  simp [paidRounds]
  omega

inductive Office | sheriff | probate | insolvency | clerk | districtAttorney deriving DecidableEq
open Office
def countyList : List Office := [sheriff,probate,insolvency,clerk]
def revised := countyList.erase insolvency
def electionBasis (otherLaw : Bool) (o : Office) :=
  revised.contains o || otherLaw
--@ 18405|删除破产委员后原县选清单仍有三项，独立选举依据有无导致相反结果|XXXVI修XIX，其他法源仅反事实假设，不断言设职或任命|+A(x==4,y==x-1,y==3,a,N(b),O(False,a),N(O(False,b)))
theorem preserved : revised = [sheriff,probate,clerk] ∧
    electionBasis true insolvency = true ∧ electionBasis false insolvency = false := by decide

inductive Post | peaceJustice | notary | other deriving DecidableEq
def removal (p : Post) (consent governorActs : Bool) :=
  decide (p ≠ .other) && consent && governorActs
--@ 18406|对两类职务，议事会同意改变结果当且仅当州长行使免职权，对其他职务本条无该效力|XXXVII孤立授权分析，未合并任期及其他免职途径|-z.Xor(z.Xor(A(a,True,b),A(a,False,b)),A(a,b))
theorem discretion (p : Post) (g : Bool) :
    removal p true g ≠ removal p false g ↔ p ≠ .other ∧ g=true := by
  cases p <;> cases g <;> decide

def observed (reg secretObserved : Bool) := reg && secretObserved
def machine (votingMachine mechanical rulesPreserved secretRight : Bool) :=
  (votingMachine || mechanical) && rulesPreserved && secretRight
--@ 18407|其他机械装置在规则合规时仍因秘密投票权是否受保障而分流，实际恰好保密不能替代权利|XXXVIII仅本条设备许可，假设有适用规则|+A(N(a),b,c,N(d),e,A(O(a,b),c,e),N(A(O(a,b),c,d)))
theorem secrecy (right : Bool) :
    machine false true true right = right ∧ machine false true false right = false ∧
    observed true true = true ∧ machine false true true false = false := by
  cases right <;> decide

def someFail (exist protect enjoy : Bool) := !(exist && protect && enjoy)
def noneMet (exist protect enjoy : Bool) := !(exist || protect || enjoy)
--@ 18408|变更政府权的任一目标落空与全落空读法恰在成败并存时不同|序言首段三个目标按并列计，不判断可诉性或实际正当性|-z.Xor(z.Xor(N(A(a,b,c)),N(O(a,b,c))),A(O(a,b,c),O(N(a),N(b),N(c))))
theorem mixed (p q r : Bool) :
    someFail p q r ≠ noneMet p q r ↔
    (p=true ∨ q=true ∨ r=true) ∧ (p=false ∨ q=false ∨ r=false) := by
  cases p <;> cases q <;> cases r <;> decide

def rightsGap (resident qualified voteEqual candidacyEqual : Bool) :=
  resident && qualified && !(voteEqual && candidacyEqual)
--@ 18409|只检测选举权将漏掉全部具备资格且选举权平等但被选举权不平等者|权利宣言IX同一居民具备相应资格，非当选保证，不含所引后修|-z.Xor(z.Xor(A(a,b,N(A(c,d))),A(a,b,N(c))),A(a,b,c,N(d)))
theorem passive (a b c d : Bool) :
    rightsGap a b c d ≠ rightsGap a b c true ↔
      a=true ∧ b=true ∧ c=true ∧ d=false := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

--@ 18412|两次上调若各自按整盎司向上取整可能高估合并增量一盎司|第六章III历史，参XIII及XXXIV，每先令12便士，取整仅测试实现错误，条文无取整|-A(x>0,y>0,x+y<=80,(x+79)/80+(y+79)/80!=(x+y+79)/80+1)
theorem silverRaises (x y : Nat) (h : 0<x) (k : 0<y) (l : x+y≤80) :
    (x+79)/80 + (y+79)/80 = (x+y+79)/80+1 := by omega

def commission (named signed attested sealed : Bool) :=
  named && signed && attested && sealed
--@ 18413|两份任命书分别缺州长签名与大印，合并证据可能四项均全却无完整文书|第六章IV以份为单位，证明项指秘书或副手证明，仅形式|+A(a,N(b),c,d,e,N(f),N(A(a,b,c,d)),N(A(a,e,c,f)),A(a,O(b,e),c,O(d,f)))
theorem sameInstrument :
    commission true false true true = false ∧ commission true true true false = false ∧
    commission true (false || true) true (true || false) = true := by decide

def courtCheck (issue ret sealId test : Nat) (nonParty : Bool) :=
  decide (sealId=issue ∧ test=ret) && nonParty
--@ 18414|签发与交回法院不同时统一取签发法院会错置首席法官所属法院|第六章V以法院编号为参数，假设第一法官非当事人，书记员所属另议|-A(x!=y,x==x,x==y)
theorem distinctCourt (i r : Nat) (h : i ≠ r) :
    courtCheck i r i r true = true ∧ courtCheck i r i i true = false := by
  simp [courtCheck,h]

end MA.Franchise29
#print axioms MA.Franchise29.wealth
#print axioms MA.Franchise29.lots
#print axioms MA.Franchise29.sessions
#print axioms MA.Franchise29.preserved
#print axioms MA.Franchise29.discretion
#print axioms MA.Franchise29.secrecy
#print axioms MA.Franchise29.mixed
#print axioms MA.Franchise29.passive
#print axioms MA.Franchise29.silverRaises
#print axioms MA.Franchise29.sameInstrument
#print axioms MA.Franchise29.distinctCourt
