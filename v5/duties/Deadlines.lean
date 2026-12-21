import Std
namespace MA.Deadlines

-- Dates here are ordinals. Each deadline uses the legally relevant triggering event.
def roll (last next : Nat) (sunday holiday special exclusive : Bool) :=
 if (sunday || holiday) && !special && !exclusive then next else last
--@ 18700 | 普通授权周日或节日顺延到下一营业日，明确允许或要求当日办理、另有规定均排除本条替换 | 有特殊规则时返回原日期交其他规则另算；不引入普通周六
theorem rollover (last next : Nat) (h : last < next) (s l a b : Bool) :
 last < roll last next s l a b ↔ (s ∨ l) ∧ ¬ a ∧ ¬ b := by
 cases s <;> cases l <;> cases a <;> cases b <;> simp [roll,h]
def returnDay (monday : Nat) (holiday excluded : Bool) : Option Nat :=
 if excluded then none else some (if holiday then monday+1 else monday)
--@ 41690 18700 | 刑事具结与保证金诉讼的周一节日条款直指次日，若次日仍放假则与一般算法的日期不同 | 文字算法比较，下一营业日假定为周三；第119章52至63排除，未裁断适用优先性
theorem consecutive (m : Nat) :
 returnDay m true false = some (m+1) ∧ returnDay m true true = none ∧
 returnDay m true false ≠ some (roll m (m+2) false true false false) := by simp [roll,returnDay]

def taxDue (notice monthEnd : Nat) := max (notice+30) monthEnd
inductive Tax where | annual | conveyance | rollback
def taxRoute (kind : Tax) (notice monthEnd filed : Nat) (paid : Bool) :=
 decide (filed ≤ taxDue notice monthEnd) && match kind with
 | .annual => paid
 | .conveyance | .rollback => true
--@ 23217 23233 23255 | 林地、农业和休闲用地减免复审，三月终点晚于通知后三十日时存在只靠较晚期限可提的日期，年度普通财产税另须付款 | 申请后三个日历月到期日外给；有明确通知、已具备可上诉资格；无决定时另核
theorem land (n m : Nat) :
 (∃ t, n+30 < t ∧ taxRoute .rollback n m t false ∧ taxRoute .conveyance n m t false ∧
 ¬ taxRoute .annual n m t false ∧ taxRoute .annual n m t true) ↔ n+30 < m := by
 simp [taxRoute,taxDue]
 constructor
 · rintro ⟨t,h⟩; omega
 · intro h; exact ⟨m, by omega⟩
def revenue (notice : Option Nat) (sixMonths : Option Nat) (filed : Nat) :=
 notice.any (fun n => decide (filed ≤ n+60)) || sixMonths.any (fun m => decide (filed ≤ m))
--@ 23410 | 拒绝减退税后的六十日通知分支和视为拒绝后六个月分支均可用时，后一项单独补救的完整区间 | 仅在相应分支依法适用且已开始时提供其日期；未处理法院与税种差异
theorem abatement (n m t : Nat) :
 (revenue (some n) (some m) t ∧ ¬ revenue (some n) none t) ↔ n+60 < t ∧ t ≤ m := by
 simp [revenue]; omega
def permitEnd (last extension : Nat) := max last (180+extension) + 20
--@ 25552 | 许可最后决定日与延长期届满取较晚者再加二十日，延长只在新届满日越过最后决定时才会改变截止日 | 最后决定日期固定，起点定为零，仅法定正延长，尚未作假日调整
theorem extension (decision extra : Nat) (h : 0 < extra) :
 permitEnd decision 0 < permitEnd decision extra ↔ decision < 180+extra := by unfold permitEnd; omega
def grantStart (filed : Nat) := filed
def permitTimeline (administrativeAfterPermit : Bool) (long : Bool) : Option Nat :=
 if administrativeAfterPermit then none else some (if long then 210 else 180)
def plan (received filed : Nat) := decide (received ≤ filed ∧ filed ≤ received+20)
--@ 25573 24974 | 快速许可第3条授予以申请人提交通知日起算，发证后行政上诉不套180或210日；规划逾期不决的通知以书记收到时加二十日 | 后一制度中比较误用发送日起算；前一制度不填未列出的上诉期，长短时程依据另核
theorem receipt (sent received : Nat) (h : sent < received) :
 grantStart sent = sent ∧ permitTimeline true false = none ∧ permitTimeline true true = none ∧ plan received (received+20) ∧ ¬ plan sent (received+20) := by
 simp [grantStart,permitTimeline,plan]; omega
def zoning (filed : Option Nat) (elapsed appealDate : Nat) :=
 match filed with
 | none => decide (35 < elapsed)
 | some d => decide (d ≤ appealDate ∧ appealDate ≤ d+30)
--@ 24743 | 分区决定备案后的三十日和申请三十五日未决的视为拒绝是不同事件 | none 分支只标识期限已过仍未决定；明确决定按已备案处理，第8条另计
theorem zone : zoning (some 34) 64 64 ∧ ¬ zoning (some 34) 65 65 ∧
 ¬ zoning none 35 35 ∧ zoning none 36 36 := by decide

def aid (reject inactive emergency : Bool) (issued : Nat) :=
 decide (issued ≤ if reject || inactive || emergency then 45 else 90)
--@ 19439 20397 | 援助和紧急住房两制度，拒绝、未处理或紧急困难未援助任一出现时，通常期限下及时而特殊期限下逾期恰在第46至90日 | 以提出上诉到作出并发出决定计；仅裁决时限，未计给付维持
theorem hardship (r i e : Bool) (d : Nat) :
 (aid false false false d ∧ ¬ aid r i e d) ↔ (r ∨ i ∨ e) ∧ 45 < d ∧ d ≤ 90 := by
 cases r <;> cases i <;> cases e <;> simp [aid] <;> omega
def registryHold (working : Nat) (appealed affirmed sufficient : Bool) :=
 appealed && decide (working ≤ 10) && !(affirmed && sufficient)
--@ 19642 | 护理人员在十个工作日内上诉阻止登记，除非裁判确认且可登记虐待达到优势证据标准 | 只测此项禁止；禁止解除不等于必须登记；工作日计数另给
theorem registry (n : Nat) (a f : Bool) :
 (registryHold n true a f ≠ registryHold (n+1) true a f) ↔ n = 10 ∧ ¬(a ∧ f) := by
 cases a <;> cases f <;> simp [registryHold] <;> omega
def inForceDefault (appealBeforeExpiry : Bool) (day : Nat) :=
 !appealBeforeExpiry && decide (day ≤ 30)
--@ 29162 | 环保最终决定的三十日内生效规则在届满前已依法上诉时不适用 | 只证一般规则的适用，非自动停止执行或实际生效日
theorem environment (d : Nat) :
 (inForceDefault false d ≠ inForceDefault true d) ↔ d ≤ 30 := by simp [inForceDefault]

def tourism (assessment : Bool) (start appeal : Nat) :=
 if assessment then none else some (decide (start ≤ 30 ∧ appeal ≤ 30))
def forensic (appeal : Nat) := decide (appeal ≤ 30)
def summaryProcess (appeal : Nat) := decide (appeal ≤ 10)
--@ 25025 45232 43079 | 旅游区设立诉讼已及时且非金额争议时，判决后上诉完善和鉴定动议驳回通知的三十日期限，较简易程序通知多出第11到30日 | 各自判决登记起算，分别比较法定步骤；法院规则及保证金另审
theorem entry (d s : Nat) (h : s ≤ 30) :
 (tourism false s d = some true ∧ forensic d ∧ ¬ summaryProcess d) ↔ 10 < d ∧ d ≤ 30 := by
 simp [tourism,forensic,summaryProcess,h]; omega
theorem assessment : tourism true 30 30 = none ∧ tourism false 31 10 = some false := by decide
def orderPayment (affirmed : Bool) (expiry affirmedAt paid : Nat) :=
 if affirmed then paid ≤ affirmedAt + 30 else paid ≤ expiry + 30
--@ 42274 | 扣押担保的通常终局判决支付条件，维持原判日较迟时把上诉期满日误作起点会提前多少 | 限应付非零、上诉维持与无上诉两支；特别判决另核
theorem attachment (e a t : Nat) :
 (orderPayment true e a t ∧ ¬ orderPayment false e a t) ↔ e+30 < t ∧ t ≤ a+30 := by
 simp [orderPayment]; omega
def enforcement (appeal written resolved continues : Bool) (delay : Nat) :=
 continues && (resolved || !(appeal && written && decide (delay ≤ 90)))
--@ 31209 | 持续不合规时，收到通知后九十日内书面上诉且未审完，会排除未上诉直接评估处罚的入口 | 仅模拟仍未纠正且上诉手续齐备的情形；不推断自动处罚，按源标注2026年12月31日前版本
theorem manufacturer (d : Nat) :
 (¬ enforcement true true false true d ∧ enforcement true true true true d) ↔ d ≤ 90 := by
 simp [enforcement]


def application (age : Nat) := decide (age ≤ 180)
def response (age : Nat) (cured written : Bool) :=
 decide (age ≤ 90) && (cured || written)
--@ 31209 | 药品责任计划首次通知申请与不合规通知书面上诉，若用同一已计日数，前者尚及时而后者逾期正好第91至180日 | 仅比较各自通知后的日数，前者日历日，后者口径及纠正措施的期限修饰范围另核；2026年12月31日前版本
theorem twoNotices (d : Nat) :
 (application d ∧ ¬ response d false true) ↔ 90 < d ∧ d ≤ 180 := by
 simp [application,response]; omega

#print axioms MA.Deadlines.rollover
#print axioms MA.Deadlines.consecutive
#print axioms MA.Deadlines.land
#print axioms MA.Deadlines.abatement
#print axioms MA.Deadlines.extension
#print axioms MA.Deadlines.receipt
#print axioms MA.Deadlines.zone
#print axioms MA.Deadlines.hardship
#print axioms MA.Deadlines.registry
#print axioms MA.Deadlines.environment
#print axioms MA.Deadlines.entry
#print axioms MA.Deadlines.assessment
#print axioms MA.Deadlines.attachment
#print axioms MA.Deadlines.manufacturer
#print axioms MA.Deadlines.twoNotices
end MA.Deadlines
