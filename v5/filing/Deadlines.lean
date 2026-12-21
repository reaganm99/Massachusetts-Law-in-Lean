import Std
namespace MA.Filing
def send (expiry mail : Nat) (firstClass : Bool) : Prop :=
 firstClass ∧ mail + 14 ≤ expiry ∧ expiry ≤ mail + 30
--@ 21801 | 州秘书寄送的任命届满通知如改迟一天寄出，原本合规而变迟的充要条件是原用一等邮件且恰提前十四日 | 已确定收件人是治安法官或公证人，比较发信日，不推断收件日
theorem lastMail (e m : Nat) (f : Bool) :
 (send e m f ∧ ¬send e (m+1) f) ↔ f ∧ e = m + 14 := by
 cases f <;> simp [send] <;> omega
def sale (prior days : Nat) (postedHereNow : Bool) :=
 decide (prior = 0 ∧ days ≤ 3) && postedHereNow
--@ 23086 | 第一次延期三日并立即在拍卖处张贴符合所列条件；分两次共三日的第二次不能借未用天数取得资格；不张贴未完成义务 | 已有本章拍卖，结合延期权限和通知履行，不推断效力
theorem noCarry : sale 0 3 true ∧ ¬sale 1 1 true ∧ ¬sale 0 3 false := by decide
def land (resolved : Bool) (day : Nat) (council feeTaking : Bool) : Option Bool :=
 if resolved then some (decide (day ≤ 10) && council && feeTaking) else none
--@ 25746 | 依前条作成决议后第十日适格机关须下令取得完整产权，只有意向或迟一日均不能通过；未有决议时本测试未触发 | 假设行政机关为条文列举者，征收程序另核第79章
theorem taking : land true 10 true true = some true ∧ land true 10 true false = some false ∧
 land true 11 true true = some false ∧ land false 11 true true = none := by decide
def papers (weekdays minute : Nat) := decide (7 < weekdays ∨ (weekdays = 7 ∧ minute < 17*60))
--@ 26113 | 提名材料在最后一个合格日16时59分递交通过，17时整不通过；多提前一个工作日则本项最后日时点不限制 | 假设已确定工作日序号和当地时间，递交人为委员会秘书，收件人为市镇书记员
theorem closing : papers 7 1019 ∧ ¬papers 7 1020 ∧ papers 8 1020 ∧ ¬papers 6 600 := by decide
def organizationVoid (trueCopyToSecretary : Bool) (elapsed : Nat) :=
 !(trueCopyToSecretary && decide (elapsed ≤ 10))
--@ 26676 | 组织会议记录真实副本向州秘书报送的十日期限与组织无效后果相连；第十一日补交无法通过原期限 | 单次报送，无补正或救济规则介入；仅测本款无效事由
theorem consequence : ¬organizationVoid true 10 ∧ organizationVoid true 11 ∧ organizationVoid false 9 := by decide
def disclosure (days : Nat) (allPublic easilySearchable : Bool) :=
 decide (days ≤ 90) && allPublic && easilySearchable
--@ 32086 | 部门网站在收件九十日内公开全部披露数据仍需易于搜索；第九十一日才同时满足已过期限 | 自收到秘书交来的资料计日，只测年报中已披露部分
theorem publication : disclosure 90 true true ∧ ¬disclosure 89 true false ∧ ¬disclosure 91 true true := by decide
def account (day : Nat) (approvedDetailed obtainable attached : Bool) :=
 decide (day ≤ 30) && approvedDetailed && (!obtainable || attached)
--@ 33612 | 仅当凭证可取得时缺附才会单独阻断符合其他要求的预付款报账，批准和三十日期限仍然适用 | 假定已向县财务官报送前次结算后支出明细，批准来自县委员
theorem vouchers (d : Nat) (a b : Bool) :
 (account d a b true ∧ ¬ account d a b false) ↔ d ≤ 30 ∧ a ∧ b := by
 cases a <;> cases b <;> simp [account]
def filings (subjectTo164 swornClerk : Bool) (state department : Nat) :=
 swornClerk && decide (state ≤ 30) && (!subjectTo164 || decide (department ≤ 30))
--@ 36488 | 缩股决议副本已向州秘书及时备案时，适用第164章的公司仍可能因另一机关第31日才收到而不通过双备案要求 | 两份文件均由书记员签署宣誓，日序为表决后有效备案时间，不处理机构沿革
theorem dual (s d : Nat) :
 (filings false true s d ∧ ¬ filings true true s d) ↔ s ≤ 30 ∧ 30 < d := by
 simp [filings]; omega
def enterDefault (notice appeared : Bool) (day : Nat) :=
 notice && (!appeared || decide (21 < day))
--@ 42440 | 已通知且期限届满时，指定日后第21日出庭与第22日才出庭分属缺席处理两侧，无所需通知时本推论不触发 | 仅问届满时进入缺席处理的前提，判决内容另见第一条，无中止
theorem defaultGate : ¬enterDefault true true 21 ∧ enterDefault true true 22 ∧ enterDefault true false 0 ∧ ¬enterDefault false false 0 := by decide
def writ (paid tendered : Bool) (day : Nat) : Option Bool :=
 if paid || tendered then some (decide (day ≤ 5)) else none
--@ 43345 | 应收执行费已提出给付即可触发返还要求；收令后第六日才返还仍超过五日 | 日数从收令起算，假定应收额明确且给付或合法提出给付在五日内；未触发不免除接收义务
theorem tender : writ false true 5 = some true ∧ writ false true 6 = some false ∧
 writ true false 6 = some false ∧ writ false false 6 = none := by decide
def seizure (days : Nat) (superior district briefCause asksForfeiture : Bool) :=
 decide (days ≤ 14) && (superior || district) && briefCause && asksForfeiture
--@ 43758 | 扣押后十四日两类法院均可受理所列申请；按时简述事由但漏列没收请求不满足内容要求 | 假定扣押人提起，只审列明的法院、时间和申请内容，不推断没收成立
theorem venues : seizure 14 true false true true ∧ seizure 14 false true true true ∧
 ¬seizure 14 true false true false ∧ ¬seizure 15 true true true true := by decide
end MA.Filing
#print axioms MA.Filing.lastMail
#print axioms MA.Filing.noCarry
#print axioms MA.Filing.taking
#print axioms MA.Filing.closing
#print axioms MA.Filing.consequence
#print axioms MA.Filing.publication
#print axioms MA.Filing.vouchers
#print axioms MA.Filing.dual
#print axioms MA.Filing.defaultGate
#print axioms MA.Filing.tender
#print axioms MA.Filing.venues

namespace MA.Calendar
def timely (receipt extension issue : Nat) : Prop :=
 60 ≤ issue ∧ receipt ≤ issue ∧ issue ≤ receipt + 30 + extension
--@ 11863 12092 | 以提请日为零，若末日依法顺延若干日，存在同时满足提前60日和收建议后30日两个计时要求的决定日当且仅当收件日序加顺延日数至少30 | 假定同一决定，次日起算，无特别命令或草案程序；只延展30日最迟日，60日为最小间隔，顺延量由实际办公日历确定，未另限制签发日
theorem feasible (a e : Nat) :
 (∃ d, timely a e d) ↔ 30 ≤ a + e := by
 constructor
 · rintro ⟨d,h⟩
   unfold timely at h
   omega
 · intro h
   exact ⟨a+30+e, by unfold timely; omega⟩
def weekendLag (weekday : Nat) :=
 if weekday % 7 = 5 then 2 else if weekday % 7 = 6 then 1 else 0
--@ 11863 12092 | 两例皆第29日收到建议，周四提请时第59日为周日，顺延后唯一可行日期为第60日；周一提请时第59日为周四而无解 | 周一为零，假设只有周末闭门且周一开放，第60日分别为周一及周五，无草案或相反规定，仅测试两个时限
theorem weekendChanges (d : Nat) :
 (timely 29 (weekendLag (3+29+30)) d ↔ d = 60) ∧
 ¬timely 29 (weekendLag (0+29+30)) d := by
 change (timely 29 1 d ↔ d = 60) ∧ ¬timely 29 0 d
 unfold timely
 omega
end MA.Calendar
#print axioms MA.Calendar.feasible
#print axioms MA.Calendar.weekendChanges

namespace MA.Holidays
inductive Day | march17 | may20 | june17 | ordinary deriving DecidableEq
open Day
def closure (kind : Day) (legalHoliday suffolk sunday : Bool) : Option Nat :=
 match kind with
 | march17 | june17 => if suffolk then some (if sunday then 1 else 0) else none
 | may20 => none
 | ordinary => if legalHoliday then some 0 else none
--@ 33881 | 萨福克县三月十七与六月十七日遇周日，本款特别闭门日移到次日；五月二十不在该县特别恢复名单 | 只判本条对该节日单独产生的闭门要求，none不等于必须办公；其他节日、周日规则与现行假日清单另核
theorem county (s : Bool) :
 closure march17 true true s = some (if s then 1 else 0) ∧
 closure june17 true true s = some (if s then 1 else 0) ∧
 closure may20 true true s = none ∧ closure march17 true false s = none ∧
 closure ordinary true false s = some 0 := by cases s <;> decide
end MA.Holidays
#print axioms MA.Holidays.county
