import Std
namespace MA.Review31
-- https://www.mass.gov/regulations/452-CMR-600-utilization-review-and-quality-assessment
-- https://www.mass.gov/regulations/452-CMR-700-practices-by-insurers
-- https://www.mass.gov/regulations/452-CMR-800-office-of-investigations
-- https://www.mass.gov/regulations/452-CMR-900-other-agency-administrative-proceedings

def concurrent (leadBusiness : Option Nat) (fromRequestBusiness : Nat) (noticeBeforeStart : Bool) :=
 match leadBusiness with
 | some days => if days≥3 then noticeBeforeStart else decide (fromRequestBusiness≤5)
 | none => decide (fromRequestBusiness≤5)
--% m452-54 | 452 CMR 6.04(5)(b) | 同步审查中恰在治疗前三工作日联系时，不能再以五工作日内决定替代至少提前一日书面告知；无开始日期改用五日规则 | 提前一日用独立时序事实，未把自然日和工作日等同，假定已受理且无补件
theorem leadTransition (elapsed : Nat) (h : elapsed≤5) :
 ¬concurrent (some 3) elapsed false ∧ concurrent (some 2) elapsed false ∧
 concurrent none elapsed false := by simp [concurrent,h]

abbrev expedited (differentPeriod : Option Nat) (businessElapsed : Nat) :=
 businessElapsed≤differentPeriod.getD 2
--% m452-54 | 452 CMR 6.04(5)(d) | 已及时提起的加急申诉若医嘱提供者同意更长审理期，只有超过两工作日至新期限之间的决定才改变时限结论 | 限事前或同步不利决定，另定时段按工作日表示，申诉三十日期限另计
theorem agreedReview (days limit : Nat) :
 (expedited (some limit) days ∧ ¬expedited none days) ↔ 2<days ∧ days≤limit := by
 simp [expedited];omega

abbrev emergencyWindow (granted : Nat) := 24≤granted
--% m452-54 | 452 CMR 6.04(5)(i) | 紧急诊疗通知时间是机构至少须允许的窗口，不能把第二十五小时一律视为逾期 | 只查机构给定窗口和通知时间，单位小时，非自动批准或付款
theorem minimumWindow (elapsed : Nat) :
 ((∀ grant, emergencyWindow grant → elapsed≤grant) ↔ elapsed≤24) ∧
 (∃ grant, emergencyWindow grant ∧ 25≤grant) := by
 constructor
 · constructor
   · intro h;exact h 24 (Nat.le_refl 24)
   · intro h g ok;exact Nat.le_trans h ok
 · exact ⟨26,by decide⟩

inductive Recipient where | director | commissioner deriving DecidableEq
def route (openActive selfInsured certifiedRehab approvedReview : Bool) : Option Recipient :=
 if openActive then none else if selfInsured || certifiedRehab || approvedReview then some .director else some .commissioner
--% m452-55 | 452 CMR 7.04(1)–(2) | 涉及获批利用审查机构的调查发现改送部门主任，但争议解决处活跃未结案优先排除此受理路径 | 仅书面指控表式合格，主任含被指定人，结果仍通知双方；三十日为回应机会
theorem activePriority (a b c : Bool) :
 route true a b c=none ∧ route false false false true=some .director ∧
 route false false false false=some .commissioner := by simp [route]

def belowRate (negotiated : Bool) (paid prescribed : Nat) := paid<prescribed ∧ negotiated=false
def reportLapse (trigger report : Nat) := report>trigger+60
--% m452-55 | 452 CMR 7.04(3)(g),(k),(4) | 合法议定的低费率不触发低付项，仍可能另因统计报告迟报被列入可疑理赔手法 | §13有效议价，已发生列举触发事件，只判列举迹象不推自动认定或制裁
theorem negotiatedRate (rate paid d : Nat) (h : paid<rate) :
 ¬belowRate true paid rate ∧ belowRate false paid rate ∧ reportLapse d (d+61) := by
 simp [belowRate,reportLapse,h]

abbrev appeal (aggrieved written : Bool) (served filed : Nat) :=
 aggrieved=true ∧ written=true ∧ served≤filed ∧ filed≤served+10
def mayOperate (appealed final : Bool) := appealed && !final
def fineBar (properService levied : Bool) := properService && levied
--% m452-56 | 452 CMR 8.03–8.05 | 送达较签发晚时，送达第十日仍可及时申诉停工令；待终局期间可营业与已处罚款不属本项复核范围可以并存 | 有效送达，雇主已提出适格书面申诉；仅规章文字，未审司法救济和上位法
theorem orderVsFine (issued served : Nat) (h : issued<served) :
 appeal true true served (served+10) ∧ ¬appeal true true issued (served+10) ∧
 mayOperate true false ∧ fineBar true true := by simp [appeal,mayOperate,fineBar];omega

def formalities (named eligible signed : Nat) (matchesRecord : Bool) :=
 named=eligible ∧ named≤4 ∧ signed=named ∧ matchesRecord=true
--% m452-56 | 452 CMR 8.06(1)–(4) | 全部符合资格者都须签名，选择不豁免者也不能漏签；两人均签且一人勾选不豁免时仍留一人须投保 | 按同一合格人员集合计数，持股至少25%，登记信息一致且符合其余条件，按第3款限定第4款的一般措辞
theorem signatureNotWaiver (n optOut : Nat) (positive : 0<optOut) (h : optOut≤n) (lim : n≤4) :
 formalities n n n true ∧ ¬formalities n n (n-optOut) true ∧ n-(n-optOut)=optOut := by
 simp [formalities];omega

abbrev requestReview (issued request : Nat) := issued≤request ∧ request≤issued+30
abbrev finding (received made : Nat) := received≤made ∧ made≤received+30
--% m452-57 | 452 CMR 9.02(1)–(3) | 雇主及时请求加行政主管及时认定仍不保证自罚款发出六十日内认定，两次收发之间的延迟可打破合并上限 | 假设书面请求已依法通知而完备文件收讫另计，若同一事件取延迟零；同一工伤仅一次复核
theorem transit (issued delay : Nat) :
 requestReview issued (issued+30) ∧ finding (issued+30+delay) (issued+60+delay) ∧
 (issued+60+delay>issued+60 ↔ delay>0) := by unfold requestReview finding;omega

def doctorFine (notice report : Nat) (vaConflict agreed necessary unpaid45 : Bool) :=
 if notice+14<report ∧ vaConflict=false ∧ (agreed && necessary && unpaid45)=false then 25 else 0
--% m452-57 | 452 CMR 9.03(1)(a)–(b) | 医生超过部门催交通知十四日才交报告，约定补偿和合理必要治疗同时具备时，账单四十五日内未获合理付款可阻断该项罚款 | 按一次催告，VA联邦冲突独立排除；不免检查完成后的原始报告义务
theorem lateBill (n d : Nat) (h : d>n+14) :
 doctorFine n d false true true true=0 ∧ doctorFine n d false true true false=25 ∧
 doctorFine n d true false false false=0 := by simp [doctorFine,h]


def switchDate (receipt nextEffective : Nat) (midtermWritten : Bool) :=
 if midtermWritten then receipt+1 else nextEffective
--% m452-56 | 452 CMR 8.06(4) | 保单中途变更的书面请求只有在下个保单生效日晚于收件次日时才会带来更早生效日，表格早先批准日期不决定变更日 | 审批已成，保险人收到批准表格时附书面请求；日按原文次日，非工作日推算
theorem midtermGain (receipt next : Nat) (after : receipt<next) :
 (switchDate receipt next true < switchDate receipt next false ↔ receipt+1<next) ∧
 switchDate receipt next false - switchDate receipt next true + 1=next-receipt := by
 unfold switchDate;simp;omega

end MA.Review31
#print axioms MA.Review31.leadTransition
#print axioms MA.Review31.agreedReview
#print axioms MA.Review31.minimumWindow
#print axioms MA.Review31.activePriority
#print axioms MA.Review31.negotiatedRate
#print axioms MA.Review31.orderVsFine
#print axioms MA.Review31.signatureNotWaiver
#print axioms MA.Review31.transit
#print axioms MA.Review31.lateBill
#print axioms MA.Review31.midtermGain
