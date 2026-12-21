import Std
namespace MA.QuorumExceptions
def appointment (registered allNotified agenda : Bool) (lead cast yes : Nat) :=
 registered && allNotified && agenda && decide (21 ≤ lead ∧ 3 ≤ yes ∧ yes ≤ cast)
def general (stewardship : Bool) (count : Nat) := decide ((if stewardship then 6 else 4) ≤ count)
--@ 19728 28962 | 特定任免均要求挂号书面逐人通知、列明议程、至少21日及至少三票。三人全赞成时普通开会最低人数仍不同 | 只证列出的必要条件，未认定三人即可完成任免或取代其他程序
theorem parallel (lead : Nat) :
 (appointment true true true lead 3 3 ∧ ¬ general true 3 ∧ ¬ general false 3) ↔ 21 ≤ lead := by
 simp [appointment,general]
theorem notices : ¬ appointment false true true 21 6 6 ∧ ¬ appointment true false true 21 6 6 ∧
 ¬ appointment true true false 21 6 6 := by decide
def tankBoard (reimbursement : Bool) (n : Nat) := decide ((if reimbursement then 5 else 7) ≤ n)
--@ 20065 | 储油罐赔付审批与普通会议人数结论分歧仅在5人或6人 | 不推出赞成票数
theorem tankBand (n : Nat) : (tankBoard true n ≠ tankBoard false n) ↔ n = 5 ∨ n = 6 := by
 simp [tankBoard]; omega
def vet (revocation : Bool) (n : Nat) := decide ((if revocation then 4 else 3) ≤ n)
--@ 32479 | 兽医执照撤销会议比普通事务要求多一人，恰三人时不同 | 仅撤销执照，暂扣等其他程序未判断
theorem vetGap (n : Nat) : (vet true n ≠ vet false n) ↔ n = 3 := by
 simp [vet]; omega

def joint (officers yes : Nat) (contraryContext : Bool) : Option Bool :=
 if officers < 3 || contraryContext then none else some (decide (yes ≤ officers ∧ officers < 2*yes))
def conflictingDelegation (conflicting expressMention : Bool) := conflicting && !expressMention
--@ 18696 | 三人以上共同权限在无相反语境时严格多数，普通规则授权不足以改变该规则 | 只处理第五与第十款，不把共同权限自动等同于开会法定人数
theorem jointPower (k : Nat) (h : 2 ≤ k) : joint (2*k) k false = some false ∧
 joint (2*k) (k+1) false = some true ∧ conflictingDelegation true false := by
 simp [joint,conflictingDelegation]; omega
def quorum (total present : Nat) (explicitThreshold : Option Nat) :=
 decide (present ≤ total ∧ explicitThreshold.getD (total / 2 + 1) ≤ present)
def deliberate (n present : Nat) (limit : Option Nat) (business distributedOnly opinion : Bool) :=
 quorum n present limit && business && (!distributedOnly || opinion)
--@ 22327 | 达法定人数、职权内事项且仅分发列举材料时，是否表达成员意见决定能否适用分发排除 | 限通信的定义，未判断会议合法性，特别法人数优先
theorem deliberation (n p : Nat) (k : Option Nat) (h : quorum n p k) (op : Bool) :
 deliberate n p k true true op = op := by simp [deliberate,h]
def compact (states represented bylaw : Nat) :=
 decide (represented ≤ states ∧ states < 2*represented ∧ bylaw ≤ represented)
--@ 19381 33297 33697 | 教育、未成年人和成人跨州协定各以州为单位；章程调高人数才可排除本来达到多数的出席组合 | 每州至多一票，不计无表决权成员，章程强制人数须有效
theorem compactThreshold (n r k : Nat) :
 (compact n r 0 ∧ ¬ compact n r k) ↔ r ≤ n ∧ n < 2*r ∧ r < k := by
 simp [compact]; omega
def county (excluded : Bool) (total represented : Nat) : Option Bool :=
 if excluded then none else some (decide (represented ≤ total ∧ total < 2*represented))
--@ 24364 | 县支出咨询委员会按总权重而非人数判定，少数代表可带来过半权重 | 除Suffolk和Nantucket，权重外给，不说明后续多数如何计算
theorem weighted : county false 100 51 = some true ∧ county false 100 49 = some false ∧
 county true 100 51 = none ∧ ¬ quorum 3 1 none ∧ quorum 3 2 none := by decide
def district (named attending : Nat) (called continueOnly : Bool) :=
 called && decide (0 < attending ∧ attending ≤ named) && (continueOnly || decide (named ≤ 4*attending))
--@ 24788 | 地区规划委员会人数不足四分之一时，正式召集会议仍可处理续会动议 | 出席按正副代表不重复计席，未判断动议表决程序
theorem quarter (n p : Nat) :
 (district n p true true ∧ ¬ district n p true false) ↔ 0 < p ∧ 4*p < n := by
 simp [district]; omega
def adjourn (total present : Nat) (ending : Bool) :=
 decide (0 < present ∧ present ≤ total) && (ending || quorum total present none)
--@ 20237 34655 | 消防及建筑法规机关的少数成员可休会，人数不足不能处理一般事项 | 只比较人数门槛，不认定召集有效
theorem minority (n p : Nat) :
 (adjourn n p true ∧ ¬ adjourn n p false) ↔ 0 < p ∧ 2*p ≤ n := by
 simp [adjourn,quorum]; omega
def town (lawMinimum present : Nat) (exclusiveElection adjournOnly : Bool) : Option Bool :=
 if exclusiveElection then none else some (decide (present > 0) && (adjournOnly || present ≥ lawMinimum))
--@ 24520 | 城镇会议不足地方所定人数可休会；专选镇官员时本条不适用 | 外给合法地方门槛
theorem election : town 10 7 false true = some true ∧ town 10 7 false false = some false ∧
 town 10 7 true true = none := by decide

def assessor (value : Nat) (bothWritten : Bool) :=
 decide (value ≤ 500000) || (decide (value ≤ 750000) && bothWritten)
def tempCanVote (specific assigned : Bool) := specific && assigned
def tempQuorum (regular regularPresent _tempPresent : Nat) := quorum regular regularPresent none
--@ 22890 | 评估上诉单委员通道中，双方书面同意恰在50万以上至75万有效改变条件 | 仅普通评估上诉前两项，用整数美元，不含非正式和小额途径
theorem consent (d : Nat) : (assessor d true ≠ assessor d false) ↔ 500000 < d ∧ d ≤ 750000 := by
 simp [assessor]; omega
theorem temporary : ¬ tempQuorum 5 2 3 ∧ tempCanVote true true ∧ ¬ tempCanVote true false := by decide
def division (interlocutory118A : Bool) (n : Nat) :=
 decide (2 ≤ n) || (interlocutory118A && n == 1)
def appeals (n : Nat) := decide (3 ≤ n)
def fullCourt (n : Nat) := decide (4 ≤ n)
--@ 41553 41588 | 两法院按各自通常最低人数衡量，恰三人时达到上诉法院门槛但达不到最高法院全庭门槛 | 无首席法官另行扩大合议庭命令，法院各管各案
theorem courts (n : Nat) : (appeals n ∧ ¬ fullCourt n) ↔ n = 3 := by
 simp [appeals,fullCourt]; omega
--@ 42503 | 地区法院上诉分庭一般二人门槛与可单人处理的中间命令差异恰为一人 | 是否属于118A由外部确定
theorem single (n : Nat) : (division true n ≠ division false n) ↔ n = 1 := by
 simp [division]; omega
def sentencingPanel (selected ownSentences : Nat) :=
 decide (ownSentences ≤ selected ∧ 2 ≤ selected-ownSentences)
--@ 45198 | 量刑上诉原裁判者不得参与，三人中排除一人后仍可有两人 | 每名排除一次，假设未替补
theorem disqualified : sentencingPanel 3 1 ∧ ¬ sentencingPanel 2 1 ∧ ¬ sentencingPanel 3 2 := by decide
def shares (entitled interested disinterestedYes : Nat) :=
 decide (interested ≤ entitled ∧ disinterestedYes ≤ entitled-interested ∧
 entitled-interested < 2*disinterestedYes)
--@ 30235 30243 | 两章控制权收购授权都排除利害关系股份，用全数作分母会错过哪些结果 | 固定无利害关系赞成票，按一般董事选举有权股份，不推断转让后果
theorem interestedShares (e i y : Nat) :
 (shares e i y ∧ ¬ shares e 0 y) ↔ i ≤ e ∧ y ≤ e-i ∧ e-i < 2*y ∧ 2*y ≤ e := by
 simp [shares]; omega

#print axioms MA.QuorumExceptions.parallel
#print axioms MA.QuorumExceptions.notices
#print axioms MA.QuorumExceptions.tankBand
#print axioms MA.QuorumExceptions.vetGap
#print axioms MA.QuorumExceptions.jointPower
#print axioms MA.QuorumExceptions.deliberation
#print axioms MA.QuorumExceptions.compactThreshold
#print axioms MA.QuorumExceptions.weighted
#print axioms MA.QuorumExceptions.quarter
#print axioms MA.QuorumExceptions.minority
#print axioms MA.QuorumExceptions.election
#print axioms MA.QuorumExceptions.consent
#print axioms MA.QuorumExceptions.temporary
#print axioms MA.QuorumExceptions.courts
#print axioms MA.QuorumExceptions.single
#print axioms MA.QuorumExceptions.disqualified
#print axioms MA.QuorumExceptions.interestedShares
end MA.QuorumExceptions
