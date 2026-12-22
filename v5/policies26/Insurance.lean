import Std
namespace Policies26
/-- §7(a)(4) once a listed licence event occurs. Clock units are business days.
Immediate cessation and proof of notice have distinct actors. -/
def suspension (stoppedNow allListedNotified : Bool) (proofDay : Nat) :=
 (stoppedNow, allListedNotified && decide (proofDay ≤ 5))
--@ 38048|停牌等事件后五工作日内向主管提交全部列名代理已获通知的证明，不给代理五日宽限|2026年1月1日起；第一分量指适用代理即时停止，第二分量指持证人证明
theorem noGrace : suspension false true 5 = (false,true) ∧ suspension true true 6 = (true,false) := by decide

structure Remit where
  written : Bool
  forwarded10 : Bool
  committed10 : Bool
  agreedDelayedAndHonored : Bool
  reasonableOffenseHold : Bool
  senderIdentified : Bool
  multiple : Bool
  transactionIdentified : Bool
  victimOnly : Bool
def mustRefund (m : Remit) :=
 m.written && !m.forwarded10 && !m.committed10 && !m.agreedDelayedAndHonored &&
 !m.reasonableOffenseHold && m.senderIdentified && (!m.multiple || m.transactionIdentified)
def needForward (m : Remit) := !m.victimOnly && !m.reasonableOffenseHold
--@ 38049|只合理怀疑汇款人为受骗者可免按约转汇，但退款例外另查犯罪违法理由等，不自动免退款|2026年起个人用途且非联邦B款、非代收；受骗与违法为独立证据谓词，不断言事实独立
theorem asymmetric : ∃ m, needForward m = false ∧ mustRefund m = true := by
  exact ⟨⟨true,false,false,false,false,true,false,false,true⟩,rfl,rfl⟩
--@ 38049|多笔未决汇款仅能识别本人而不能定位该笔，不触发本款退款要求|依b2v逐项识别，延迟汇款仅在已依约转出时用例外
theorem multiple (m : Remit) (h : m.multiple) (hi : m.transactionIdentified = false) :
    mustRefund m = false := by simp [mustRefund,h,hi]

abbrev assets (equity parentEquity : Nat) := equity ≥ 30000000 ∨ parentEquity ≥ 30000000
def directInsurance (hasPolicy performedWithin60 : Bool) (elapsed : Nat) :=
 hasPolicy && !performedWithin60 && decide (elapsed>60)
--@ 38239 38240|仅凭母公司净值达三千万可过财务保障项，但逾60日未履行也不产生本款直接向保险人请求权|假定选择净值且未投保，付款或服务请求有效
theorem noInsurer (n : Nat) (h : n>60) :
 assets 0 30000000 ∧ ¬directInsurance false false n ∧ directInsurance true false n := by
  exact ⟨Or.inr (Nat.le_refl _), by simp [directInsurance], by simp [directInsurance,h]⟩
--@ 38239 38240|保险路径中逾期可直接请求还以未按期履行为必要条件|其他后续救济不在模型，按第60日终了后判断
theorem performance (p : Bool) (d : Nat) : ¬directInsurance p true d := by simp [directInsurance]

/-- Conditional dollar bounds only. No inference that a fee must be awarded. -/
abbrev allowedFee (recovery fee : Nat) := 2500 ≤ fee ∧ 8*fee ≤ recovery
--@ 38941|未授权保险人诉讼律师费同时满足25美元下限和12.5%上限当且仅当可偿金额至少200美元|美分；假设本章适用、诉前催告后30日未付且法院认定无理拒付；尚有合理性和裁量
theorem feeFeasibility (recovery : Nat) : (∃ f, allowedFee recovery f) ↔ 20000 ≤ recovery := by
  constructor
  · rintro ⟨f,h⟩; unfold allowedFee at h;omega
  · intro h;exact ⟨2500,by unfold allowedFee;omega⟩
def feeResult (conditions grant : Bool) (award fee : Nat) :=
 if grant then conditions && decide (2500 ≤ fee ∧ 8*fee ≤ award) else decide (fee=0)
--@ 38941|金额低于200美元只排除同时满足两界的正额律师费，法院仍可不授予|不出庭抗辩只是初步证据，法律解释留待复核
theorem noAward (x : Nat) (h : x<20000) (fee : Nat) :
 feeResult true false x 0 ∧ ¬feeResult true true x fee := by
 simp [feeResult]
 omega

def payOption (day : Nat) (highNet qualifying insolventInsured insolventInsurer : Bool) :=
 highNet && qualifying && (if day < 20250701 then insolventInsured else insolventInsurer)
--@ 38954|旧版和2025年7月1日起新版酌付路径仅在高净值及指定第三方理赔成立且被保险人与保险人资不抵债状态不同时有差异|有效日前后相邻日文字对照，旧版按insured字面读，不推义务或溯及适用
theorem changeParty (h q insured insurer : Bool) :
 payOption 20250630 h q insured insurer ≠ payOption 20250701 h q insured insurer ↔
 h = true ∧ q = true ∧ insured ≠ insurer := by
 cases h <;> cases q <;> cases insured <;> cases insurer <;> decide
def noDutyGround (first receiver petition creditorOrder : Bool) :=
 first || !(receiver || petition || creditorOrder)
--@ 38954|高净值被保人已自行申请破产排除第三方通常抗辩而不排除第一方抗辩|仅a与b1，第三方系针对该被保人，不能推出基金必赔
theorem bankruptcy (r c : Bool) : noDutyGround true r true c ∧ ¬noDutyGround false r true c := by
 simp [noDutyGround]
def provisional (proper available refused suppliedLater : Bool) := proper && available && refused && !suppliedLater
--@ 38954|拒绝提供可得财务资料后若已补交，临时视作高净值授权不再适用|e款已按获批程序提示后果，f款诉讼举证另计
theorem laterProvided (p a r : Bool) : ¬ provisional p a r true := by simp [provisional]

abbrev criminalCash (violatingPolicies totalFine : Nat) := totalFine ≤ 10000*violatingPolicies
abbrev civilCash (violatingPolicies totalFine : Nat) := totalFine ≤ 1000*violatingPolicies
--@ 38960|每份独立违法保单各计一次时刑事罚金上界为民事十倍，统一按民事上限会漏掉可选刑罚金额|仅总额上界，刑事监禁可替代或并处；不叠加同单签发和谈判
theorem penalties (n : Nat) (h : n>0) :
 criminalCash n (10000*n) ∧ ¬civilCash n (10000*n) ∧ (∀ x, civilCash n x → criminalCash n x) := by
 unfold criminalCash civilCash
 constructor
 · omega
 constructor
 · omega
 · intro x hv;omega

def pause (already : Bool) (projectedGross expectedOut actual : Nat) :=
 if already then decide (actual ≥ 25000000) else decide (projectedGross > 25000000+expectedOut)
--@ 38993|污染再保险特别账户净预测和实额相同且未扣支出时，是否已停收仅在2500万整改变结果|固定法条明示线；暂停后按实额低于恢复，五年调整和同日多事件另核
theorem exactHistory (balance : Nat) :
 pause true balance 0 balance ≠ pause false balance 0 balance ↔ balance = 25000000 := by
 unfold pause
 simp
 omega
--@ 38993|预测总额超过门槛不足以停收，还须扣减预计支出|未停收，预计净额恰整
theorem netForecast (expense : Nat) : ¬pause false (25000000+expense) expense 0 := by simp [pause]

def prohibitedCertificate (known misleading purportsToChange : Bool) := (known && misleading) || purportsToChange
def voidDocument (localRisk finding violation : Bool) := localRisk && finding && violation
def extraNoticeRight (policy endorsement _certificateOnly : Bool) := policy || endorsement
--@ 39054 39055 39056|州内风险凭证即使无明知虚假也可能因声称更改保单受禁，主管认定违规后无效且不能独创通知权|按3a两支分别读；右项仅政策权利来源，非全体无效原因
theorem invalidChange : voidDocument true true (prohibitedCertificate false false true) ∧
 ¬voidDocument true false (prohibitedCertificate false false true) ∧ ¬extraNoticeRight false false true := by decide

def medicalPay (office trustee director priorVote : Bool) (annual : Nat) :=
 (office || trustee || director || decide (annual>5000)) && !priorVote
def agreementDefect (office trustee employee : Bool) (months : Nat) :=
 (office || trustee || employee) && decide (months>36)
--@ 39341|医疗服务公司普通雇员年薪恰五千不触发本款事先表决门槛，超过三年薪酬承诺仍被禁止|同意报酬期间从签约起，普通雇员不兼职其他列举职位
theorem independentRestriction :
 ¬medicalPay false false false false 5000 ∧ agreementDefect false false true 37 ∧
 medicalPay false false true false 5000 := by decide
--@ 39341 39390|医疗和验光公司相同年度门槛都不能改按每笔五千检查|无其他身份，两次付款本年度合计，重点第二笔的事先授权
theorem splitPayment (x y : Nat) (a : x ≤ 5000) (b : y ≤ 5000) (c : x+y > 5000) :
 ¬medicalPay false false false false x ∧ ¬medicalPay false false false false y ∧
 medicalPay false false false false (x+y) := by simp [medicalPay,a,b,c]

abbrev optometry (dispute submitted decision equity : Nat) :=
 dispute ≤ submitted ∧ submitted ≤ dispute+30 ∧ submitted ≤ decision ∧ decision ≤ equity ∧ equity ≤ decision+10
--@ 39391|验光争议三十日提交与公布后十日司法审查不产生争议起四十日的固定总期限|适格当事人且向指定Suffolk法院提出，不设委员会处理天数上限
theorem laterPetition (d : Nat) : optometry d (d+30) (d+31) (d+41) := by unfold optometry;omega

abbrev hearing (received notice held : Nat) := received ≤ notice ∧ notice+15 ≤ held ∧ held ≤ received+30
--@ 39500 39504|法律服务两种听证若收请求后才发书面通知，能同时满足两项期限当且仅当通知至迟在收到后十五日|申请期限分别为15日和30日，假定已及时提出；无额外送达耗时
theorem hearingWindow (r n : Nat) (h : r ≤ n) : (∃ d, hearing r n d) ↔ n ≤ r+15 := by
 constructor
 · rintro ⟨d,ok⟩;unfold hearing at ok;omega
 · intro ok;exact ⟨n+15,by unfold hearing;omega⟩
def servicePlan (participating advanceWritten : Bool) := participating || advanceWritten
--@ 39510|服务型法律保险下选非参与律师并预先书面通知可触发直接向律师支付|已选律师且服务属承保范围，非补偿型
theorem chosenCounsel : servicePlan false true ∧ ¬servicePlan false false := by decide
end Policies26
#print axioms Policies26.noGrace
#print axioms Policies26.asymmetric
#print axioms Policies26.multiple
#print axioms Policies26.noInsurer
#print axioms Policies26.performance
#print axioms Policies26.feeFeasibility
#print axioms Policies26.noAward
#print axioms Policies26.changeParty
#print axioms Policies26.bankruptcy
#print axioms Policies26.laterProvided
#print axioms Policies26.penalties
#print axioms Policies26.exactHistory
#print axioms Policies26.netForecast
#print axioms Policies26.invalidChange
#print axioms Policies26.independentRestriction
#print axioms Policies26.splitPayment
#print axioms Policies26.laterPetition
#print axioms Policies26.hearingWindow
#print axioms Policies26.chosenCounsel
