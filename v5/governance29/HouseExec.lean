import Std
namespace Governance29

def shortAdjournments : List Nat → Prop
 | [] => True
 | d :: ds => d≤2 ∧ shortAdjournments ds
--@ 18470|众院逐次休会每次上限两日，任意次数的合计不超过次数两倍；中间确有复会时两次合计可超两日|仅本院休会且人数等其他条件具备，不适用于两院共同休会
theorem separateSessions (days : List Nat) (h : shortAdjournments days) :
 days.sum ≤ 2*days.length ∧ shortAdjournments [2,2] ∧ [2,2].sum>2 := by
 refine ⟨?_,by simp [shortAdjournments]⟩
 induction days with
 | nil => simp
 | cons x xs ih =>
   simp only [shortAdjournments] at h
   have tail := ih h.2
   simp only [List.sum_cons,List.length_cons]
   omega

abbrev originalHouse (present : Nat) := 60≤present
--@ 18471|历史六十人议事门槛下，原已足数时至少须离席原人数减五十九人方失足数，不能把减六十当作临界|仅原文普通议事，XXXIII多数制取代；未将该值当作赞成票要求
theorem quorumLoss (initial left : Nat) (h : originalHouse initial) :
 ¬originalHouse (initial-left) ↔ left≥initial-59 := by unfold originalHouse at *;omega

def processProtection (member going returning attending : Bool) :=
 member && (going || returning || attending)
def witnessBranch (outsider ordered going returning assault arrest : Bool) :=
 outsider && ordered && (going || returning) && (assault || arrest)
--@ 18472|对受命到场者的去返途中行为与对议员的中间程序拘捕保护时间不重合；只在会中时前一项不触发，返程即使仅拘捕也触发|假定行为人非议员，分别测试两类受保护人；不推断刑事拘捕及其他处罚分支
theorem protectedTravel : processProtection true false false true ∧
 ¬witnessBranch true true false false false true ∧ witnessBranch true true false true false true ∧
 ¬witnessBranch true false false true false true := by decide

def chamberReview (privilege constitutional byCommittee ownMembers : Bool) :=
 privilege && constitutional && (!byCommittee || ownMembers)
--@ 18473|两院采内部委员会议决时，涉及自身特权仍须有宪法审判权限；改用其他方式也不能补足所缺权限|仅本条授权，其他方式假定本院认可，不把外部委员会直接归入内部委员会
theorem proceduralChoice (committee own : Bool) :
 ¬chamberReview true false committee own ∧ chamberReview true true false false ∧
 ¬chamberReview true true true false := by simp [chamberReview]

/-- A witness must satisfy both prescriptions for the same office. -/
structure OfficeEntry where
 chief : Bool
 governorStyle : Bool
 excellency : Bool
def matchesOffice (entries : List OfficeEntry) :=
 ∃ e ∈ entries, e.chief=true ∧ e.governorStyle=true ∧ e.excellency=true
--@ 18476|同一最高行政长官须兼有指定职名与尊称，名录分别在两个条目找出职名和尊称不足以见证该规定|仅正文见证关系，指定职名与尊称按文本匹配，不判断一般公文效力或代理权
theorem splitDesignation :
 let xs : List OfficeEntry := [⟨true,true,false⟩,⟨false,false,true⟩]
 (∃ e ∈ xs, e.chief=true ∧ e.governorStyle=true) ∧ (∃ e ∈ xs, e.excellency=true) ∧ ¬matchesOffice xs := by
 simp [matchesOffice]

abbrev precedingSeven (returnYear election : Nat) := returnYear+7≤election
--@ 18477|曾中断州内居民资格者即使累计住满七年，仍可能在选举时不足连续七年，过一年再判才跨线|选举周年同月同日抽象，中断指法律身份中断；不推短期出行即失居民身份，过时财产宗教条件不计
theorem consecutive (back former : Nat) (years : former>0) :
 former+6≥7 ∧ ¬precedingSeven back (back+6) ∧ precedingSeven back (back+7) := by
 unfold precedingSeven;omega

def returnRecord (openCount recordBooks publicDeclaration sealBeforePeople clerkAttests selectmenAttest : Bool) :=
 openCount && recordBooks && publicDeclaration && sealBeforePeople && clerkAttests && selectmenAttest
--@ 18478|原镇会议制中公开计票与当众封缄不能替代当场宣布，镇书记单独证明也不能补选务委员证明|历史条文手续子集，假设主持、名册等齐备，不判现行选举有效性
theorem recordDefects :
 ¬returnRecord true true false true true true ∧ ¬returnRecord true true true true true false ∧
 returnRecord true true true true true true := by decide

abbrev mayHoldCouncil (governor : Bool) (assembled : Nat) := governor=true ∧ assembled≥5
--@ 18479|召集与举行分开，在已召集且州长参与时要保证缺席任意一人仍可举行，至少须先有六名顾问|仅法定人数容错，非召集前置要求；不计州长，参会资格已确认
theorem oneAbsence (n : Nat) : mayHoldCouncil true (n-1) ↔ n≥6 := by simp [mayHoldCouncil];omega

inductive PardonWords where | general | particular deriving DecidableEq
def priorCharterBar (byGovernor advised : Bool) (grant conviction : Nat) (_words : PardonWords) :=
 byGovernor && advised && decide (grant<conviction)
--@ 18483|旧赦免状不论用概括或具体措辞，只要在定罪前签发，即便定罪后才援引也不能消除时间障碍，不能以抗辩日代签发日|原条被LXXIII替代；仅前置签发障碍，不评价同刻或之后签发的其他要件
theorem laterPlea (words : PardonWords) (g c plea : Nat) (early : g<c) (late : c<plea) :
 priorCharterBar true true g c words ∧ ¬priorCharterBar true true plea c words := by
 simp [priorCharterBar];omega

abbrev judicialAppointment (nomination appointment : Nat) (advice consent : Bool) :=
 nomination+7≤appointment ∧ advice=true ∧ consent=true
--@ 18484|州长对两位法官同日任命且均获建议同意时，最迟提名日决定共同最早任命日|仅司法官员，按经过日数，不含另改选举职务或计算节假日
theorem joinedAppointment (a b day : Nat) :
 judicialAppointment a day true true ∧ judicialAppointment b day true true ↔ max a b + 7 ≤ day := by
 simp [judicialAppointment];omega

def substituteOfficer (properNotice neglect refusal advised suitable : Bool) :=
 properNotice && (neglect || refusal) && advised && suitable
--@ 18486|原选民拒选与怠于选举均可进入替补路径；无人当选若欠法定通知，即使顾问同意和人选合宜也不足|仅旧制列举选任职务的州长补缺，LIII已整体替代
theorem noticeFailure (neglect refusal : Bool) :
 ¬substituteOfficer false neglect refusal true true ∧ substituteOfficer true false true true true ∧
 substituteOfficer true true false true true := by simp [substituteOfficer]

def instrumentException (appropriated billOrNote redemption relatedInterest : Bool) :=
 appropriated && billOrNote && (redemption || relatedInterest)
--@ 18487|偿还列明票据本金和支付相应利息是并列用途，已拨款的其他债息和未拨款的列明债息均不入本例外|仅国库发款令例外，不将例外解释为支出授权；相关性与拨款用途另查
theorem interestIsLimited : instrumentException true true false true ∧
 ¬instrumentException true false false true ∧ ¬instrumentException false true false true ∧
 ¬instrumentException true true false false := by decide

end Governance29
#print axioms Governance29.separateSessions
#print axioms Governance29.quorumLoss
#print axioms Governance29.protectedTravel
#print axioms Governance29.proceduralChoice
#print axioms Governance29.splitDesignation
#print axioms Governance29.consecutive
#print axioms Governance29.recordDefects
#print axioms Governance29.oneAbsence
#print axioms Governance29.laterPlea
#print axioms Governance29.joinedAppointment
#print axioms Governance29.noticeFailure
#print axioms Governance29.interestIsLimited
