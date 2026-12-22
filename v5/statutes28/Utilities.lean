import Std
namespace Statutes28

abbrev cashStage (percentage paid par : Nat) := 100*paid ≥ percentage*par
--@ 37117 37054 37050|同一股份实缴达到票面一半可过筹设和施工的实缴门槛但不能发行股票凭证；合计过半也不能替代逐股过半|限实缴现金条件，假设每股票面100且分别如实认证，签名和报送另审
theorem subscription : cashStage 10 50 100 ∧ cashStage 50 50 100 ∧ ¬cashStage 100 50 100 ∧
 cashStage 50 (51+49) 200 ∧ ¬cashStage 50 49 100 := by decide

def utilityNotify (fileRequired ended : Bool) (actual : Nat) (express : Option Nat) :=
 fileRequired && ended && (express != some actual)
--@ 37540|燃气电力合同明确载有到期日仍可能触发即刻通知义务，提前终止时不能仅凭载有日期就豁免|须按94条备案，实际终止时间与明示时点比较
theorem earlyTermination (actual planned : Nat) (h : actual<planned) :
 utilityNotify true true actual (some planned) ∧ ¬utilityNotify true true planned (some planned) := by
 simp [utilityNotify];omega

abbrev partitionShield (jointUtility ma : Bool) (waiver useful : Nat) :=
 jointUtility=true ∧ ma=true ∧ waiver≤useful
--@ 37575|期限恰好覆盖设施有用期的分割权放弃受保护，延长一期就不能再依此条排除期限抗辩|合格公用事业按份共有权益，同起点；仅期限或不当限制转让理由，未推整体无效
theorem waiverLimit (n : Nat) :
 partitionShield true true n n ∧ ¬partitionShield true true (n+1) n := by simp [partitionShield]

abbrev contractWindow (dissolved accrued filed : Nat) :=
 (dissolved≤filed ∧ filed≤dissolved+6) ∨ (accrued≤filed ∧ filed≤accrued+6)
--@ 37605|解散后才发生诉因，起诉时两个时点均已过去时，单从解散起算会缩短合同诉讼窗口|该类法人及解散时股东，尚未履行完毕，同月日整年，按或分别起算
theorem dualWindow (d a f : Nat) (h : d<a) (l : a≤f) :
 (contractWindow d a f ↔ f≤a+6) ∧ contractWindow d a (a+6) ∧ a+6>d+6 := by
 unfold contractWindow;omega

abbrev relay (received sent : Nat) := received≤sent ∧ sent≤received+10
--@ 37701|有线电视书面投诉合并转交时最早一件的期限控制共同发件日；即使当年已报告也可能逾时|两件同机关收讫，另方向相同，日数不替代年度持证人报告
theorem bundledRelay (a b s : Nat) (ord : a≤b) (both : b≤s) :
 relay a s ∧ relay b s ↔ s≤a+10 := by unfold relay;omega

def mortgageTiming (first owner financing : Bool) (homes months notice explanation : Nat) :=
 !(first && owner && financing && decide (homes≤4)) ||
 decide (months≥6 ∧ notice≥30 ∧ explanation≥30)
--@ 37901|四户自住首留置权购房贷款相隔六月调息且提前三十日通知，迟一日解释仍未过关；反之解释及时也不能补间隔|浮息连续调整，仅明定两项时限，五户情形不推定其余法规许可
theorem advanceExplanation :
 ¬mortgageTiming true true true 4 6 30 29 ∧ ¬mortgageTiming true true true 4 5 30 30 ∧
 mortgageTiming true true true 4 6 30 30 ∧ mortgageTiming true true true 5 5 30 29 := by decide

def reportCopy (lawEnforcement requested officialDuty : Bool) := lawEnforcement && requested && officialDuty
--@ 38029|执法机关的公务请求只打开专门副本许可，私下请求不能靠保存记录满三年取得该许可|年度报告对外提供，仅局长许可，保存义务针对基础账册
theorem reportPrivacy (years : Nat) (h : years≥3) :
 years≥3 ∧ ¬reportCopy true true false ∧ reportCopy true true true := by exact ⟨h,by decide⟩


def certificateConsequences (contrary provedDissentBefore everApproved : Bool) :=
 (contrary, contrary && !(provedDissentBefore && !everApproved))
--@ 37069|发行违法时事前备案书面异议且从未投赞成票能解除董事千元罚责，不能使股票凭证恢复效力|限36条违法，异议证据成立且已交书记；首项无效次项该罚责
theorem directorDefense : certificateConsequences true true false = (true,false) ∧
 certificateConsequences true true true = (true,true) ∧
 certificateConsequences true false false = (true,true) := by decide

end Statutes28
#print axioms Statutes28.subscription
#print axioms Statutes28.earlyTermination
#print axioms Statutes28.waiverLimit
#print axioms Statutes28.dualWindow
#print axioms Statutes28.bundledRelay
#print axioms Statutes28.advanceExplanation
#print axioms Statutes28.reportPrivacy
#print axioms Statutes28.directorDefense
