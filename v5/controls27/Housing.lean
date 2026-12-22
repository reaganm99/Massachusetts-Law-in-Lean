import Std
namespace MA.Controls27
-- Ambiguous parenthetical in 18.05, distinguish baseline HIF/CIPF requirements.
def cipf (subsetReading first : Bool) (total reserved veryLow years : Nat) :=
  decide (0 < total ∧ reserved ≤ total ∧ veryLow ≤ reserved ∧
    (if first then 30 else 40) ≤ years ∧ total ≤ 2*reserved ∧
    (if subsetReading then reserved ≤ 10*veryLow else total ≤ 20*veryLow))
--@ 15546|of such reserved units|CIPF极低收入名额按预留量10%推出总量5%，反向不成立，括注在预留过半时可能放宽|基准比例，假设无更严格监管，I为30年，II及121G为40年，不裁定括注效力|+A(x>0,y<=x,w<=y,w>=0,x<=2*y,x<=20*w,y>10*w)
theorem parenthetical (i : Bool) (t r v y : Nat) (h : cipf true i t r v y) :
    cipf false i t r v y ∧ cipf false false 20 11 1 40 ∧ ¬ cipf true false 20 11 1 40 ∧
    cipf true true 20 10 1 30 ∧ ¬ cipf true false 20 10 1 30 := by
  simp [cipf] at *;omega

def loan (chapter121E shelter : Bool) (cost amount : Nat) : Option Bool :=
  if chapter121E then none else
  if shelter then some (decide (5*amount ≤ 4*cost ∧ amount ≤ 2500000))
  else some (decide (2*amount ≤ cost))
--@ 15560|a shelter for survivors|HIF IV和V家庭暴力幸存者庇护所例外的80%与250万美元双上限在整美元下当且仅当成本至少5000002时才会排除某个符合通常50%上限的金额|按美元整数，例外作替代上限，排除121E及其他指南限额|-A(x>=0,z.Xor(z.Exists([y],A(y>=0,2*y<=x,O(y>2500000,5*y>4*x))),x>=5000002))
theorem lowerShelterCap (cost : Nat) :
    (∃ amount, loan false false cost amount = some true ∧ loan false true cost amount = some false)
      ↔ 5000002 ≤ cost := by
  constructor
  · rintro ⟨a,h,k⟩
    simp [loan] at h k
    omega
  · intro h
    exact ⟨2500001,by simp [loan,h]⟩

def demolish (vacant abandoned uninhabitable taxTaken uneconomical plan : Bool) :=
  vacant && abandoned && uninhabitable && taxTaken && uneconomical && plan
--@ 15568|taken by the city|私有建筑空置弃置且无法居住又无修复经济性仍须因税接收且符合已批准复兴计划|只核第1项列举门槛，非一般拆除许可|+A(a,b,c,N(d),e,f,N(A(a,b,c,d,e,f)))
theorem taxTaking : demolish true true true true true true ∧ ¬ demolish true true true false true true ∧
    ¬ demolish true true true true true false := by decide
def opportunity (senior forwarded replacement notified : Bool) :=
  senior && forwarded && (!replacement || notified)
--@ 15617|a new EO Officer|地方住房局应指定高层平等机会官并报姓名，新任还须履行更换通知|只核两项事实，同一函件允许满足两项|+A(a,b,c,N(d),N(O(N(c),d)))
theorem predecessor : opportunity true true false false ∧ ¬ opportunity true true true false := by decide
def voucher (accBoth paymentBoth prescribedLease addendum : Bool) :=
  accBoth && paymentBoth && (prescribedLease || addendum)
--@ 15647|Lease Addendum|MRVP规定租约与房主租约附规定补充协议可替代，不能代替双方签付款合同或拨款合同|两签名均指法定主体签署，仅前三类材料|-A(a,N(b),c,d,A(a,b,O(c,d)))
theorem documentAlternatives : voucher true true false true ∧ voucher true true true false ∧ ¬ voucher true false true true := by decide
def waiting (inactive : Bool) (oldPosition : Nat) (contactLHA contactCSO loggedIn : Bool) :=
  if !inactive || contactLHA || contactCSO || loggedIn then some oldPosition else none
def mailStep (years : Nat) (emailResponse : Bool) := decide (2 ≤ years) && !emailResponse
--@ 15665|in the same position|两年沉寂邮件无回复后再邮寄，未回应转为不活跃后仅登录即可恢复原位|沉寂指无联系且未登录，不活跃状态另依30日程序判断|+A(x>=2,N(a),b,N(c),N(d),e,O(c,d,e))
theorem restored (p : Nat) : mailStep 2 false ∧ ¬ mailStep 2 true ∧
    waiting true p false false true = some p ∧ waiting true p false false false = none := by
  simp [waiting,mailStep]
def zoning (n : Nat) := if n ≤ 20 then 10000 else if n ≤ 100 then 75000
  else if n ≤ 200 then 200000 else if n ≤ 500 then 350000 else 600000
--@ 15731|Incentive Units Payment|同批相邻区酌情合算可能使奖励增加也可能减少，20加1与100加1及500加1落在不同阶梯|美元，完整批准且未预付，按列举表，无撤销或暂停|+A(x>=1,x<=20,y>=1,y<=20,x+y>20,75000>2*10000)
theorem aggregation : zoning (20+1) > zoning 20 + zoning 1 ∧ zoning (100+1) > zoning 100 + zoning 1 ∧
    zoning (300+200) < zoning 300 + zoning 200 ∧ zoning 501 = 600000 := by decide
def eligibleProject (area transit close standing : Bool) (units joint : Nat) :=
  (area || (transit && close)) && standing && decide (units ≤ 2*joint)
--@ 15759|occupied by and affordable|交通导向项目还须邻近节点或位于商业区，入住且可负担单元需同时过半含本数|合格住宅，joint为两项交集，主办人良好，其他指南另核|+A(x==5,y==2,a,b,c,d,x>2*y)
theorem oddUnits (n : Nat) : ¬ eligibleProject false true true true (2*n+1) n ∧
    eligibleProject false true true true (2*n+1) (n+1) ∧
    ¬ eligibleProject false true false true (2*n+1) (n+1) := by simp [eligibleProject];omega
def july (day : Nat) (monday both reports : Bool) :=
  monday && both && reports && decide (1 ≤ day ∧ day ≤ 7)
--@ 15769|first Monday in July|两项目参与报告须七月首个周一向两院财政及联合住房委员会呈交，八日周一过期|日期与星期有效，both指PHID与RPHI，reports为全体收件方|-A(x>=8,x<=7,a,b,c)
theorem calendar : july 7 true true true ∧ ¬ july 8 true true true ∧ ¬ july 1 true false true := by decide
def stable (arrears damage arrearsCurrent damageCurrent : Bool) :=
  (!arrears || arrearsCurrent) && (!damage || damageCurrent)
--@ 15785|Repay Arrearages|稳定计划中租金拖欠和损害或空置损失分列，前项如约不免后项|current含计划列明的全额分期协议及持续履行，仅a和b|+A(a,b,c,N(d),O(N(a),c),N(O(N(b),d)))
theorem separateDebts : stable true false true false ∧ ¬ stable true true true false ∧ stable true true true true := by decide
def bonus (total existing : Nat) := 3000*(total-existing)
--@ 15822|subtracting Existing Zoned Units|一次性生产奖金应扣既有规划单元，新增一套同时既有基数也增一套则总额不变|美元，假定其余均合格且建筑许可已发，拨款及附款书件齐备，未重复领|-(3000*(x+1-(y+1))!=3000*(x-y))
theorem baseline (t b : Nat) : bonus (t+1) (b+1) = bonus t b ∧ bonus b b = 0 := by simp [bonus]
def adu (applied denied requested : Bool) := (applied || denied, (applied || denied) && requested)
--@ 15833|approved denied|ADU被拒也须留档，EOHLC提出请求才触发本条提供义务|限已申请或被拒场景，内容项外审|+A(a,b,N(c),O(a,b),N(A(O(a,b),c)))
theorem noPermit : adu true true false = (true,false) ∧ adu true true true = (true,true) := by decide
def density (roundDown : Bool) (hundredths ordinary _protected : Nat) :=
  if roundDown then decide (hundredths/25 ≤ ordinary) else decide (hundredths ≤ 25*ordinary)
--@ 15875|nearest quarter acre|剩余地产按百分之一英亩离散计量，允许向下取四分一英亩只在余数非零且一般单元恰达下取整时改变结果，受保护ADU不补足|面积含水体路权，普通套数为依法须许可口径，正面积，其他规划细项另判|-A(x>=0,y>=0,z.Xor(A(x/25<=y,x>25*y),A(x%25!=0,y==x/25)))
theorem quarter (a n p : Nat) :
    (density true a n p ∧ ¬ density false a n p) ↔ a%25 ≠ 0 ∧ n = a/25 := by
  simp [density];omega
end MA.Controls27
#print axioms MA.Controls27.parenthetical
#print axioms MA.Controls27.lowerShelterCap
#print axioms MA.Controls27.taxTaking
#print axioms MA.Controls27.predecessor
#print axioms MA.Controls27.documentAlternatives
#print axioms MA.Controls27.restored
#print axioms MA.Controls27.aggregation
#print axioms MA.Controls27.oddUnits
#print axioms MA.Controls27.calendar
#print axioms MA.Controls27.separateDebts
#print axioms MA.Controls27.baseline
#print axioms MA.Controls27.noPermit
#print axioms MA.Controls27.quarter
