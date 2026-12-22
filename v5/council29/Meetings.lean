import Std
namespace MA.Meetings29
/- Keep quorum separate from the denominator. "If" in 15.08(1) is not
   silently converted to "only if". The stronger reading is a separate test. -/
structure Ballot where
  yes : Nat
  no : Nat
  abstain : Nat
  deriving Repr
def cast (b : Ballot) := b.yes + b.no
def present (b : Ballot) := cast b + b.abstain
def quorum (b : Ballot) := 7 ≤ present b
def draftMajority (b : Ballot) := cast b < 2*b.yes
def roomMajority (b : Ballot) := present b < 2*b.yes

--@ 5630 5634 | 规章制定表决与一般表决按两种分母计算，达全体在场多数必达投票者多数 | 弃权者计入出席而不计投票，暂不处理利益回避
theorem implication (b : Ballot) (h : roomMajority b) : draftMajority b := by
  unfold roomMajority present at h; unfold draftMajority; omega

--@ 5630 5634 | 即使七人以上到场，两多数测试也恰在赞成超过反对且净优势不大于弃权人数时分开 | 只比较触发门槛，未裁定一般条款是必要条件
theorem exactDisagreement (b : Ballot) :
    quorum b ∧ draftMajority b ∧ ¬roomMajority b ↔
    7 ≤ b.yes + b.no + b.abstain ∧ b.no < b.yes ∧ b.yes - b.no ≤ b.abstain := by
  unfold quorum draftMajority roomMajority present cast; omega

--@ 5630 5634 | 对任意达到人数门槛的分歧，至少一人弃权，且一人弃权时到场必为偶数 | 所有出席者均归入赞成、反对、弃权三类
theorem minimumAbstentions (b : Ballot)
    (h : quorum b ∧ draftMajority b ∧ ¬roomMajority b) :
    1 ≤ b.abstain ∧ (b.abstain = 1 → ∃ k, present b = 2*k) := by
  rw [exactDisagreement] at h
  refine ⟨by omega, fun ha => ⟨b.yes, ?_⟩⟩
  unfold present cast; omega

--@ 5630 5634 | 七人出席至少两人弃权才可分歧，三赞成二反对二弃权取到下界 | 假定均有资格，出席人数不包含非委员
theorem smallestRoom :
    (∀ b, present b = 7 → draftMajority b → ¬roomMajority b → 2 ≤ b.abstain) ∧
    (quorum ⟨3,2,2⟩ ∧ draftMajority ⟨3,2,2⟩ ∧ ¬roomMajority ⟨3,2,2⟩) := by
  constructor
  · intro b h d n
    unfold roomMajority present cast at n
    unfold draftMajority cast at d
    unfold present cast at h; omega
  · simp [quorum,present,cast,draftMajority,roomMajority]

--@ 5630 5634 | 一个弃权者时最小分歧为八人，四赞成三反对 | 均为有表决资格成员
theorem smallestAbstention :
    (∀ b, quorum b → draftMajority b → ¬roomMajority b → b.abstain = 1 → 8 ≤ present b) ∧
    (quorum ⟨4,3,1⟩ ∧ draftMajority ⟨4,3,1⟩ ∧ ¬roomMajority ⟨4,3,1⟩) := by
  constructor
  · intro b h d n a
    obtain ⟨k,hk⟩ := (minimumAbstentions b ⟨h,d,n⟩).2 a
    unfold quorum at h; omega
  · simp [quorum,present,cast,draftMajority,roomMajority]

def common (b : Ballot) (adopted : Prop) :=
  (adopted → quorum b ∧ draftMajority b) ∧
  (quorum b ∧ roomMajority b → adopted)
--@ 5630 5634 | 若一般条仅给充分条件且专条给必要条件，分歧样本的通过和不通过都与两项蕴含相容 | 不将满足票数等同最终生效；审批与报送另需满足
theorem undetermined (b : Ballot) :
    common b True ∧ common b False ↔ quorum b ∧ draftMajority b ∧ ¬roomMajority b := by
  unfold common; grind

--@ 5630 5634 | 一般条只作充分条件时，要求两项表决标准本身永不产生逻辑矛盾 | 以在场多数加法定人数构造满足蕴含的选择，不断言它是唯一法律规则
theorem alwaysConsistent (b : Ballot) : ∃ decision : Prop, common b decision := by
  refine ⟨quorum b ∧ roomMajority b, ?_⟩
  exact ⟨fun h => ⟨h.1, implication b h.2⟩,fun h => h⟩

--@ 5630 5634 | 若强将两标准都读成充要条件，则不存在共同结果的情形与票数分歧完全等价 | 增强读法的条件反例，不宣称条文本身矛盾
theorem strictReadings (b : Ballot) :
    (¬∃ d : Prop, (d ↔ quorum b ∧ draftMajority b) ∧ (d ↔ quorum b ∧ roomMajority b)) ↔
    quorum b ∧ draftMajority b ∧ ¬roomMajority b := by
  constructor
  · intro h
    have sub := implication b
    by_cases g : quorum b ∧ draftMajority b ∧ ¬roomMajority b
    · exact g
    · exact False.elim (h ⟨quorum b ∧ draftMajority b,Iff.rfl,by grind⟩)
  · rintro ⟨q,d,n⟩ ⟨r,h,k⟩
    exact n (k.mp (h.mpr ⟨q,d⟩)).2

def timelyApprovals (prior adopt sent received decision : Nat) :=
  prior < adopt ∧ adopt ≤ sent ∧ sent ≤ adopt+3 ∧ sent ≤ received ∧
  received ≤ decision ∧ decision ≤ received+30
--@ 5630 | 若事前书面许可和收到副本后决定被强行视为同一事件，两阶段时序无解 | 假设事前为严格早于，后段从收到起算
theorem separateActs (p a s r d : Nat) (h : timelyApprovals p a s r d) :
    p < d ∧ d ≤ a + 33 + (r-s) := by unfold timelyApprovals at h; omega
--@ 5630 | 转送耗时不受限则不能推出固定33日期限，滞后一日即可到第34日 | 三日内发出按发出算，专员从收到起算；另读未决
theorem transit : timelyApprovals 0 1 4 5 35 ∧ 1+33 < (35:Nat) := by simp [timelyApprovals]

def regularTest (regular special : Nat) := 4 ≤ regular + special
--@ 19504 5633 | 一年四次会议不保证四次例会，误判恰在例会数不足而特别会议补足之时 | 同一年度，不计主席额外要求和召集义务
theorem wrongKind (r s : Nat) :
    regularTest r s ∧ ¬4 ≤ r ↔ r < 4 ∧ 4-r ≤ s := by unfold regularTest; omega
--@ 19504 5633 | 三次例会一次特别会议通过规章次数单项，仍差一次法定例会 | 可以增开例会同时满足，不是冲突
theorem fourth : regularTest 3 1 ∧ ¬4 ≤ (3:Nat) ∧ regularTest 4 1 := by simp [regularTest]
def notices (regular : Bool) (filing delivery : Nat) :=
  2 ≤ filing ∧ (if regular then 10 else 3) ≤ delivery
--@ 5633 | 对外备案与内部书面通知分开，特别会议和例会在提前三至九日出现单项差异 | 提前量按整日，内容、送达、公开会议法未整体核
theorem advance (f d : Nat) :
    notices false f d ∧ ¬notices true f d ↔ f ≥ 2 ∧ 3 ≤ d ∧ d ≤ 9 := by
  simp [notices]; omega

def presiding (meeting previous : Nat) (secret briefed : Prop) :=
  1 ≤ meeting ∧ meeting ≤ 2 ∧ previous < 2 ∧ secret ∧ briefed
--@ 5631 | 第二次例会无记名且先介绍资格仍不足以连任第三个完整主席年度 | 按例会顺次举行选举，previous仅计此前连续完整任期
theorem officer (n : Nat) : presiding 2 n True True ↔ n ≤ 1 := by
  simp [presiding]; omega

def statutoryPeriod (months : Nat) := months ≤ 3
def vacancyPeriod (months selectedAt : Nat) := months ≤ selectedAt
--@ 19504 5635 | 延至继任者选定与最多三月两种期限同时适用时，连续代理的上限为较早者 | 只核一次任命，时间按完整月，未推导必须保持代理状态
theorem outerBound (t s : Nat) :
    statutoryPeriod t ∧ vacancyPeriod t s ↔ t ≤ min 3 s := by
  unfold statutoryPeriod vacancyPeriod; omega
--@ 19504 5635 | 要求同一代理人一直任至继任者选定，恰在选定晚于三个月时与成文法不容 | 额外连续性假设不由规章可授权用语必然导出
theorem continuous (s : Nat) :
    (¬∃ t, statutoryPeriod t ∧ vacancyPeriod t s ∧ s ≤ t) ↔ 3 < s := by
  constructor
  · intro h
    apply Nat.lt_of_not_ge
    intro hs
    exact h ⟨s,hs,Nat.le_refl _,Nat.le_refl _⟩
  · rintro h ⟨t,ht,_,st⟩
    unfold statutoryPeriod at ht; omega

def plan (reviewed approved directorFinal certificateYes : Prop) :=
  reviewed ∧ (certificateYes ↔ approved) ∧ directorFinal
--@ 19504 5637 | 按委员会负审查职责但不强制赞成的读法，主管最终决定与如实报告未通过可并存 | 已完成书面修订建议及协商，未确认主管能否单方使计划生效
theorem dissent : plan True False True False ∧ ¬plan True False True True := by simp [plan]

def ethics (interest commissioner commission tookPart voted requestWritten soughtRuling : Prop) :=
  (interest → commissioner ∧ commission ∧ ¬tookPart ∧ ¬voted) ∧
  (requestWritten → soughtRuling)
--@ 5643 | 双重书面告知和不参与仍不能替代部门书面指出潜在冲突后申请伦理意见 | 已假定本人或直系家庭财务利害，立即告知，另有部门书面判断；不判自动免职
theorem ruling (r : Prop) : ethics True True True False False True r ↔ r := by simp [ethics]
--@ 5643 | 获意见也不能令有利害关系成员参加议事，单纯弃票不足 | 只核第2和5项明示要求，不推导回避者在法定人数中的处理
theorem abstaining : ¬ethics True True True True False True True := by simp [ethics]
end MA.Meetings29
#print axioms MA.Meetings29.implication
#print axioms MA.Meetings29.exactDisagreement
#print axioms MA.Meetings29.minimumAbstentions
#print axioms MA.Meetings29.smallestRoom
#print axioms MA.Meetings29.smallestAbstention
#print axioms MA.Meetings29.undetermined
#print axioms MA.Meetings29.alwaysConsistent
#print axioms MA.Meetings29.strictReadings
#print axioms MA.Meetings29.separateActs
#print axioms MA.Meetings29.transit
#print axioms MA.Meetings29.wrongKind
#print axioms MA.Meetings29.fourth
#print axioms MA.Meetings29.advance
#print axioms MA.Meetings29.officer
#print axioms MA.Meetings29.outerBound
#print axioms MA.Meetings29.continuous
#print axioms MA.Meetings29.dissent
#print axioms MA.Meetings29.ruling
#print axioms MA.Meetings29.abstaining
