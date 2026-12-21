import Std
namespace MA.AppealEffects

def cropStay (withinScope written resolved : Bool) (days : Nat) :=
 withinScope && written && decide (days ≤ 10) && !resolved
def elmStay (written hearingAsked resolved : Bool) (days : Nat) :=
 written && hearingAsked && decide (days ≤ 10) && !resolved
def remodelStay (courtAllowed : Bool) (days : Nat) := courtAllowed && decide (days ≤ 21)
--@ 28577 29109 34536 | 农业第16至31条和榆树命令两条书面上诉在审决前停止，家装仲裁重新审理的停工停付期限对照多第11至21日 | 只比较上诉触发时效；榆树已请求听证，家装已向指定法院起诉，停止对象各异
theorem stays (d : Nat) :
 (remodelStay true d ∧ ¬ cropStay true true false d ∧ ¬ elmStay true true false d) ↔
 10 < d ∧ d ≤ 21 := by simp [remodelStay,cropStay,elmStay]; omega
--@ 28577 29109 | 两种十日内暂停在听审决定后均不再基于此规则持续，榆树请求听证不能省略 | 区分行政决定是否终局和法院能否另行救济
theorem heard : cropStay true true false 10 ∧ elmStay true true false 10 ∧
 ¬ cropStay true true true 10 ∧ ¬ elmStay true true true 10 ∧ ¬ elmStay true false false 10 := by decide

def society (d : Nat) (final : Bool) := decide (d ≤ 10) && !final
def hmo (d : Nat) (final vacated : Bool) := decide (d ≤ 10) && !final && !vacated
--@ 39669 39424 | 互助社许可拒绝或撤销与医疗组织许可暂停或撤销在全庭审结前继续，后者明列专员撤销例外 | 假定对组织不利且已向全庭上诉，只比较明文延续条款
theorem commissioner (d : Nat) (f v : Bool) :
 (society d f ∧ ¬ hmo d f v) ↔ d ≤ 10 ∧ ¬ f ∧ v := by
 cases f <;> cases v <;> simp [society,hmo]
inductive Labor where | ch150A | ch150E | collective
def finalOrder (source : Labor) (receipt entry : Nat) (aggrieved final : Bool) :=
 match source with
 | .ch150A | .ch150E | .collective =>
  aggrieved && final && decide (receipt ≤ entry ∧ entry ≤ receipt+30)
def publicStay (receipt entry : Nat) (ordered : Bool) :=
 finalOrder .ch150E receipt entry true true && ordered
--@ 35373 35407 35428 | 三类劳动终局令从收到起三十日可提司法审查，签发后迟收会移动上界；150E启动审查本身不暂停执行 | 三类均假定适格且向上诉法院提出；仅150E在此推导有无特定法院命令的差别
theorem laborReceipt (issue receipt : Nat) (h : issue < receipt) :
 finalOrder .ch150A receipt (receipt+30) true true ∧ finalOrder .ch150E receipt (receipt+30) true true ∧
 finalOrder .collective receipt (receipt+30) true true ∧
 ¬ finalOrder .ch150A issue (receipt+30) true true ∧ ¬ publicStay receipt (receipt+30) false ∧
 publicStay receipt (receipt+30) true := by simp [publicStay,finalOrder]; omega
def tomb (sixMonths notice filed : Nat) (written : Bool) :=
 written && decide (notice+14 ≤ filed ∧ filed ≤ sixMonths)
def dam (threeMonths monthAfterNotice filed : Nat) (written specified : Bool) :=
 written && specified && decide (monthAfterNotice ≤ filed ∧ filed ≤ threeMonths)
--@ 32803 43488 | 墓地封闭命令与水坝分摊上诉各可找到满足先通知和末期限的日期，当且仅当各自最早可诉日不晚于最迟日 | 预告分别按至少14日与一个月；各月终点按日历外给；墓地令继续有效，水坝书面明确异议
theorem priorNotice (m n a b : Nat) :
 ((∃ t, tomb m n t true) ∧ (∃ t, dam a b t true true)) ↔ n+14 ≤ m ∧ b ≤ a := by
 simp [tomb,dam]
 constructor
 · rintro ⟨⟨x,h⟩,⟨y,k⟩⟩; omega
 · rintro ⟨h,k⟩; exact ⟨⟨m,h,by omega⟩,⟨a,k,by omega⟩⟩
def fence (notice : Nat) (affirmation : Option Nat) (today : Nat) :=
 decide (affirmation.getD notice + 60 < today)
--@ 27810 | 未履行围栏命令，改用维持决定书面通知后六十日，恰推后两次通知间隔 | 有上诉时只取已维持，未决和撤销不在模型；期限届满后首日为加61
theorem restart (n a t : Nat) :
 (fence n none t ∧ ¬ fence n (some a) t) ↔ n+60 < t ∧ t ≤ a+60 := by
 simp [fence]
def fund (assessment correct : Nat) (upheld : Bool) : Nat × Nat :=
 (assessment, if upheld then assessment-correct else 0)
--@ 19917 | 产生者对评估额上诉仍须先付并供基金使用；胜诉返还多缴后净额为正确金额 | 三十日内已申诉且只含多缴、不含利息，正确金额不大于原额
theorem generator (a c : Nat) (h : c ≤ a) :
 (fund a c true).1 = (fund a c false).1 ∧ (fund a c true).1 - (fund a c true).2 = c := by
 simp [fund]; omega
def suspension (age : Nat) (pending prosecuted : Bool) :=
 decide (age ≤ 20) && pending && prosecuted
def bakery (age : Nat) (_executed : Bool) := decide (age ≤ 30)
--@ 43099 31039 | 首项从收到备案通知二十日内且勤勉推进的待决上诉阻止后续程序；面包房关闭令执行前后均可在发出后三十日内提诉 | 前者限前条程序；后者只问可诉期限，不推定执行暂停
theorem executable (d : Nat) :
 (bakery d true ∧ bakery d false ∧ ¬ suspension d true true) ↔ 20 < d ∧ d ≤ 30 := by
 simp [suspension,bakery]; omega
inductive Path where | stay90 | facts | other deriving DecidableEq
def alternative (qualified agrees written judicialHearing : Bool) :=
 if qualified && agrees && written then (if judicialHearing then Path.facts else Path.stay90)
 else Path.other
--@ 45062 | 常规分流资格已具备且同意遵守计划时，书面同意与未选事实听审共同决定是否进入常规九十日中止路径 | 暂不判断不合格者获酌定机会、事实听审后续处理及最终决定救济
theorem consent (w h : Bool) :
 alternative true true w h = .stay90 ↔ w ∧ ¬ h := by cases w <;> cases h <;> decide
def mandated (governed party : Bool) (age : Nat) := !governed && party && decide (age ≤ 10)
def juvenile (before : Bool) (age : Nat) := before || decide (age ≤ 10)
--@ 41755 33139 | 遗嘱认证程序的请求逾十日转为裁量，儿童裁判中的事实和法律结论可事先提交，无需等当事人请求 | 只计前者不受民诉或相当家事规则支配、有上诉资格且收到通知；后者从裁判计
theorem findings (d : Nat) :
 (juvenile true d ∧ ¬ juvenile false d ∧ ¬ mandated false true d) ↔ 10 < d := by
 simp [juvenile,mandated]
def exam (exception66A : Bool) (attempts : Nat) := exception66A || decide (attempts ≤ 1)
def repeatLicense (same : Bool) (distance : Nat) := !same || decide (60 ≤ distance)
--@ 34743 | 考试上诉排除一次考试限制却不会取消同类新申请六十日间隔 | 按两次申请相距完整天数，例外本身不授予无限次考试
theorem operator (d : Nat) :
 (exam true 2 ∧ ¬ exam false 2 ∧ ¬ repeatLicense true d ∧ repeatLicense false d) ↔ d < 60 := by
 simp [exam,repeatLicense]

def rates (appealDelay hearingLead : Nat) (writtenBoth : Bool) :=
 decide (appealDelay ≤ 30 ∧ 10 ≤ hearingLead) && writtenBoth
def racing (hearingDelay : Nat) := decide (hearingDelay ≤ 10)
--@ 38207 38916 28683 | 两类保险费率复核书面听证预告至少十日，赛场排除救济听证最迟十日，同一间隔仅十日可兼合 | 保险均在书面通知三十日内上诉，十日预告双方收取；赛场从请求起算，取本库标示2027年12月15日前版本
theorem directions (a d : Nat) (h : a ≤ 30) :
 (rates a d true ∧ racing d) ↔ d = 10 := by simp [rates,racing,h]; omega



#print axioms MA.AppealEffects.stays
#print axioms MA.AppealEffects.heard
#print axioms MA.AppealEffects.commissioner
#print axioms MA.AppealEffects.laborReceipt
#print axioms MA.AppealEffects.priorNotice
#print axioms MA.AppealEffects.restart
#print axioms MA.AppealEffects.generator
#print axioms MA.AppealEffects.executable
#print axioms MA.AppealEffects.consent
#print axioms MA.AppealEffects.findings
#print axioms MA.AppealEffects.operator
#print axioms MA.AppealEffects.directions
end MA.AppealEffects
