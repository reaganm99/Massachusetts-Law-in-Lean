import Std
namespace MA.Amend28
-- Separate budget coverage, regular session, and the express exception for additional meetings.
def budget72 (adoption year : Nat) := decide (year = adoption ∨ year = adoption+1)
def meeting72 (sinceFirst : Nat) (necessary called : Bool) :=
  decide (sinceFirst%2 = 0) || necessary || called
--@ 18336|次年属于两年预算期，虽非定期开会年仍可应州长召集，第三年不在该预算内|历史LXXII已被LXXV废止，假定首期定会时通过预算，不将召集视为例行|+A(x>=0,y==x+1,(y-x)%2!=0,a,O((y-x)%2==0,a))
theorem budgetGap (y : Nat) :
    budget72 y (y+1) ∧ ¬ budget72 y (y+2) ∧ ¬ meeting72 1 false false ∧
    meeting72 1 false true := by simp [budget72,meeting72]

-- The charter's date of grant controls, not the later date it is pleaded.
def premature (grant conviction plea : Nat) (_particular : Bool) :=
  decide (grant < conviction ∧ grant ≤ plea)
--@ 18337|赦免书在定罪前已签发则后来定罪再援用也不能补救，措辞具体与否均同|LXXIII替换旧州长赦免条款，仅判提前签发抗辩障碍，合法职权及其余要件另判|-A(x<y,y<=t,N(A(x<y,x<=t)))
theorem nonRetroactive (g c p : Nat) (h : g < c) (k : c ≤ p) :
    premature g c p false ∧ premature g c p true := by simp [premature,h];omega

def signatures74 (aug sep dec ag original supplement : Nat) (certified : Bool) :=
  certified && decide (ag ≤ aug ∧ sep ≤ original ∧ original ≤ supplement ∧ supplement ≤ dec)
--@ 18338|动议交总检察长、首十签备案及追加签名三项时限分别含界；追加及时不能补救首次备案过早|LXXIV第1项，八九十二月首周三用当地日序，首十签齐备且认证先行。CVIII另改选民信息|-A(x<y,y<t,u<y,v<=t,A(y<=u,u<=v))
theorem earlyFiling (a s d : Nat) (h : a < s) (j : s ≤ d) :
    signatures74 a s d a s d true ∧ ¬ signatures74 a s d a a d true ∧
    ¬ signatures74 a s d (a+1) s d true := by simp [signatures74];omega

def replacement (failure death joint sameRoom _topTwo : Bool) (firstWed chosen : Nat) :=
  (failure || death) && joint && sameRoom && decide (chosen ≤ firstWed+14)
--@ 18339|十一月未选出或候任人其间死亡时，次年一月第三周三截止，同室联票不再限原前二名|LXXIX改XVII第三句，限首分句，候选人其他资格及日期先后外给|+A(a,b,c,N(d),x>=1,x<=7,y==x+14)
theorem generalPool (w : Nat) :
    replacement true false true true false w (w+14) ∧
    ¬ replacement false true true true true w (w+15) ∧
    ¬ replacement true true true false true w w := by simp [replacement]

-- Model several independently affected clauses in a finite index, not a mere annual timetable.
def restore (prior during impact : Bool) := if impact then prior else during
--@ 18340|恢复效力包括仅受影响而未被直接废止的条款；没有受影响的独立改动不由本项倒回|LXXV撤销LXXII的历史反事实，prior指若未通过LXXII的状态，不等于冻结原始文本|-z.Xor(z.If(a,b,c)!=c,A(a,b!=c))
theorem restoration (p d i : Bool) : restore p d i ≠ d ↔ i ∧ p ≠ d := by cases i <;> simp [restore]

inductive Ballot where | officer | question
def absent76 (q away disability unable : Bool) (_subject : Ballot) :=
  q && (away || (disability && unable))
--@ 18341|不离开所在市镇时，残障本身不足，还需因之不能现场投票，选人和议题相同|历史LXXVI替换XLV后为CV取代，仅列举授权，unable指因身体残障不能投票|-z.Xor(A(a,O(False,A(b,c))),A(a,b,c))
theorem causal (q d u : Bool) :
    absent76 q false d u .officer = absent76 q false d u .question ∧
    (absent76 q false d u .question ↔ q ∧ d ∧ u) := by simp [absent76]

-- Textually distinct modal formulations. No inference that one right receives lower protection.
def clauses (pressRestraint speechAbridged : Bool) := (pressRestraint,speechAbridged)
--@ 18342|新闻限制与言论削减分列两句，合并为单一是否受影响会丢失被触及的条款信息|LXXVII替换权利宣言XVI，独立事实假设，不判两权强弱或具体案件合宪性|+A(a,N(b),N(c),d,O(a,b)==O(c,d),a!=c)
theorem lossOfAttribution : clauses true false ≠ clauses false true ∧
    ((clauses true false).1 || (clauses true false).2) =
    ((clauses false true).1 || (clauses false true).2) := by decide

def proceeds78 (covered inLieu lawfulPurpose directed : Bool) :=
  covered && !inLieu && !(lawfulPurpose && directed)
--@ 18343|指定公路收入的法定用途与议会指定方式须同时满足，退款调整不因非工程支出自动失败|历史LXXVIII已由CIV废止，替代地方财产税的特定消费税不在范围，directed含无违反指示|+A(a,N(b),c,N(d),A(a,N(b),N(A(c,d))))
theorem methodConstraint : ¬ proceeds78 true false true true ∧ proceeds78 true false true false ∧
    proceeds78 true false false true := by decide

-- Third Wednesday vs first Wednesday + 1. Noon not rounded into the third Wednesday.
def startCouncil (first : Nat) := (first+1,12)
def startAuditor (first : Nat) := first+14
def holdAuditor (nominal : Nat) (chosen qualified : Nat) := max nominal (max chosen qualified)
--@ 18344|旧顾问与审计长法定起始日期相隔十三日，审计长继任者虽已选但尚未具资格时可超名义终点|历史LXXX已由LXXXII取代，仅日序比较，审计长无其他离职原因，两条件取较晚时间|-A(x>=0,y<=x,t>x,mx(x,mx(y,t))!=t)
theorem delayedQualification (w endDay chosen qualified : Nat) (h : chosen ≤ endDay) (j : endDay < qualified) :
    startAuditor w - (startCouncil w).1 = 13 ∧ holdAuditor endDay chosen qualified = qualified := by
  simp [startAuditor,startCouncil,holdAuditor];omega

-- Amendments to initiative statutes, not signature rules for constitutional amendments.
def passLaw (allVotes onQuestion yes : Nat) :=
  decide (2*yes > onQuestion ∧ 10*yes ≥ 3*allVotes)
--@ 18345|创制法律获该题全部投票者支持仍需总票三成，任意票型下存在可通过支持数当且仅当该题投票率至少三成|LXXXI第2项，正的总票数，假定合法提案已上票，只论表决|-A(x>0,y>=0,y<=x,z.Xor(z.Exists([t],A(t>=0,t<=y,2*t>y,10*t>=3*x)),10*y>=3*x))
theorem possibleLaw (total participating : Nat) (ht : 0 < total) :
    (∃ yes, yes ≤ participating ∧ passLaw total participating yes) ↔ 3*total ≤ 10*participating := by
  constructor
  · rintro ⟨y,h,k⟩; simp [passLaw] at k;omega
  · intro h; exact ⟨participating,Nat.le_refl _,by simp [passLaw];omega⟩

def dualYear (y firstMonday : Nat) :=
  if y < 1966 then none else some (decide ((y-1966)%4 = 0),firstMonday+1)
--@ 18346|行政长官周期锚定1966，2000年以后世纪内尾数模4为2的年份才属例行选年，投票日最迟十一月八日|LXXXII第3项，公历年份及11月第一周一日号外给，不含特别选举|-A(x>=2000,z.Xor((x-1966)%4==0,x%4==2))
theorem civilYear (y m : Nat) (h : 2000 ≤ y) (w : m ≤ 7) :
    dualYear y m = some (decide (y%4 = 2),m+1) ∧ m+1 ≤ 8 := by
  have hn : ¬ y < 1966 := by omega
  have eq : (y-1966)%4 = 0 ↔ y%4 = 2 := by omega
  simp [dualYear,hn,eq,w]

def continuity (enemy emergency necessary proper subdivision : Bool) :=
  (enemy && emergency && necessary && proper, subdivision)
--@ 18347|紧急延续政府的其他措施须必要且适当，州与其政治分支并列，不局限于临时接任|LXXXIII第二路径，按共用敌袭灾害背景解释，不推定实际已采取措施|-A(a,b,c,N(d),A(a,b,c,d))
theorem localContinuity : continuity true true true false true = (false,true) ∧
    continuity true true true true true = (true,true) ∧ continuity true true true true false = (true,false) := by decide

def credit (yes no : Nat) := decide (2*(yes+no) ≤ 3*yes)
--@ 18348|州信用表决分母按出席并表决，反对票固定时赞成至少两倍；一名弃权改投反对可能恰使原过关失效|LXXXIV替换LXII第1节，单院有法定人数且已点名，另院和受益人限制另审|-A(x>=0,y>=0,z.Xor(A(3*x>=2*(x+y),3*x<2*(x+y+1)),O(x==2*y,x==2*y+1)))
theorem abstention (yes no : Nat) :
    (credit yes no ∧ ¬ credit yes (no+1)) ↔ yes = 2*no ∨ yes = 2*no+1 := by simp [credit];omega
-- Ordered event times are the legally applicable first Wednesdays.
def cure (majority : Nat) (certified : Bool) (fileAmend june : Nat) :=
  decide (6 ≤ majority ∧ majority ≤ 10 ∧ fileAmend < june) && certified
def completed (collected mayDay fileExtra june july votes signatures : Nat) :=
  decide (mayDay < collected ∧ collected ≤ fileExtra ∧ june ≤ fileExtra ∧ fileExtra ≤ july ∧
    votes ≤ 200*signatures)
--@ 18345|同次递交修正稿与追加签名无解：前者须早于六月首周三，后者最早当日。前日和当日分开可行|LXXXI第3项，针对议会未及时通过及提案人拟修正，0.5%门槛以此前全州州长总票算，未经修改路径不受此限制|-A(x<y,y<=x)
theorem separateFilings (day june mayDay july voters extra signers : Nat) (cert : Bool) :
    ¬ (cure signers cert day june ∧ completed day mayDay day june july voters extra) ∧
    cure 6 true 34 35 ∧ completed 31 7 35 35 63 10001 51 ∧
    ¬ completed 31 7 35 35 63 10001 50 := by
  simp [cure,completed];omega

def suspensive (signatureCount base elapsed : Nat) :=
  decide (base ≤ 50*signatureCount ∧ elapsed ≤ 90)
def ordinary (signatureCount base elapsed : Nat) :=
  decide (3*base ≤ 200*signatureCount ∧ elapsed ≤ 90)
def nextElection (interval : Nat) := decide (60 ≤ interval)
--@ 18345|第90日仍可完成两类复决请愿，在上一届州长票10001时151至200签只过非暂停路线数量门槛，距选举59日不足|LXXXI第4和5项替换后文本，路径分别假定适格，不推定自动转换，署名与期间已核准|-A(x>=0,z.Xor(A(200*x>=30003,50*x<10001),A(x>=151,x<=200)))
theorem separateThresholds (n : Nat) :
    ((ordinary n 10001 90 ∧ ¬ suspensive n 10001 90) ↔ 151 ≤ n ∧ n ≤ 200) ∧
    ¬ ordinary n 10001 91 ∧ nextElection 60 ∧ ¬ nextElection 59 := by
  simp [ordinary,suspensive,nextElection];omega
end MA.Amend28
#print axioms MA.Amend28.budgetGap
#print axioms MA.Amend28.nonRetroactive
#print axioms MA.Amend28.earlyFiling
#print axioms MA.Amend28.generalPool
#print axioms MA.Amend28.restoration
#print axioms MA.Amend28.causal
#print axioms MA.Amend28.lossOfAttribution
#print axioms MA.Amend28.methodConstraint
#print axioms MA.Amend28.delayedQualification
#print axioms MA.Amend28.possibleLaw
#print axioms MA.Amend28.civilYear
#print axioms MA.Amend28.localContinuity
#print axioms MA.Amend28.abstention
#print axioms MA.Amend28.separateFilings
#print axioms MA.Amend28.separateThresholds
