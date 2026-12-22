import Std
namespace MA.Amend28
-- XLIII price floors on separate disposals. The unit of sale is an express hypothesis.
def sale (price cost : Nat) := cost ≤ price
--@ 18377|两宗分别受成本底线约束的出售，总价恰好抵总成本时两宗均达标当且仅当各自平价|XLIII限缓解人口拥挤及公民住宅用途，假设分宗审查及各宗成本已确定，未裁断打包交易|-A(x+y==t+u,z.Xor(A(x>=t,y>=u),A(x==t,y==u)))
theorem crossSubsidy (p q c d : Nat) (breakEven : p+q = c+d) :
    (sale p c ∧ sale q d ↔ p=c ∧ q=d) := by unfold sale;omega
--@ 18377|合并平价不能弥补某一宗低于成本，正差额可构造一整族反例|XLIII只审分别销售价格，不推定捆绑出售可行|+A(x>0,y>=0,t>=0,x+y+t==y+t+x,y<y+x)
theorem splitSale (a b gap : Nat) (h : 0 < gap) :
    sale (a+(b+gap)) ((a+gap)+b) ∧ ¬ sale a (a+gap) ∧ sale (b+gap) b := by
  unfold sale;omega

def taxDiscretion (incomeTaxed exemptChosen : Bool) :=
  (incomeTaxed,incomeTaxed && exemptChosen)
--@ 18378|依本条课征某类财产收入税后可选择豁免该类原财产税，不会自动发生，也不扩及另一未课税类|XLIV局部授权及行使区分，CXXI后附加税另审，非实际税额|+A(a,N(b),N(A(a,b)))
theorem exemptionChoice : taxDiscretion true false = (true,false) ∧
    taxDiscretion true true = (true,true) ∧ taxDiscretion false true = (false,false) := by decide

inductive Interest where | land | easement | mineral | water | unsupported
def historicalTaking (kind : Interest) (conservation authorized paid : Bool) :=
  let listed := match kind with | .unsupported => false | _ => true
  (listed && conservation,listed && conservation && authorized && paid)
--@ 18379|旧自然资源条款把水权矿权也纳入可征利益，公共用途成立不免立法及公正补偿条件|历史XLIX已由XCVII替换，限本条目的与列举权益，不判补偿数额|+A(a,b,N(c),A(a,b),N(A(a,b,c)))
theorem separateInterests :
    historicalTaking .mineral true true false = (true,false) ∧
    historicalTaking .water true true true = (true,true) ∧
    historicalTaking .easement true false true = (true,false) := by decide

def electionAway (qualified _awayWhenApplying awayAtElection : Bool) :=
  qualified && awayAtElection
--@ 18380|按选举时点判断是否离开居住市镇，以申请时点替代会双向误分；合格选民只有时点状态改变才发生分歧|历史XLV已由LXXVI及CV替换，仅明示立法授权，未推定无其他投票路径|-z.Xor(A(a,b)!=A(a,c),A(a,b!=c))
theorem travelDate (q early later : Bool) :
    electionAway q early later ≠ electionAway q later early ↔ q ∧ early ≠ later := by
  cases q <;> cases early <;> cases later <;> decide

def carePayment (covered delivered unable : Bool) (paid ordinary reasonable : Nat) :=
  covered && delivered && unable && decide (paid ≤ ordinary ∧ paid ≤ reasonable)
--@ 18381|私人医院等实际照护部分或全部不能自理者，若普通与合理各有独立上限，最高共同允许额为两者较低值|XLVI第3节，按双上限解释，仅本条不予禁止的范围，非支付义务。第2节后改另审|-A(x>=0,y>=0,t>=0,z.Xor(A(x<=y,x<=t),x<=mn(y,t)))
theorem dualCeiling (x y : Nat) :
    carePayment true true true (min x y) x y ∧
    ¬ carePayment true true true (min x y + 1) x y ∧
    ¬ carePayment true false true 0 x y := by simp [carePayment];omega

def provisions (crisis inhabitants manner adequate reasonable : Bool) :=
  let base := crisis && inhabitants && manner
  (base && adequate && reasonable,base)
--@ 18382|危机救济的食物等生活必需品按供应充分与费率合理双审查，按收容另列的语法读法二者可分离|XLVII限法定公共主体为本地居民且按议会方式，第二输出不判实际收容收费标准|+A(a,b,c,N(d),e,A(a,b,c),N(A(a,b,c,d,e)))
theorem shelterReading (crisis residents approved adequate rates : Bool) :
    provisions crisis residents approved adequate rates = (false,true) ↔
      crisis ∧ residents ∧ approved ∧ (¬ adequate ∨ ¬ rates) := by
  cases crisis <;> cases residents <;> cases approved <;> cases adequate <;> cases rates <;>
    decide
end MA.Amend28
#print axioms MA.Amend28.crossSubsidy
#print axioms MA.Amend28.splitSale
#print axioms MA.Amend28.exemptionChoice
#print axioms MA.Amend28.separateInterests
#print axioms MA.Amend28.travelDate
#print axioms MA.Amend28.dualCeiling
#print axioms MA.Amend28.shelterReading
