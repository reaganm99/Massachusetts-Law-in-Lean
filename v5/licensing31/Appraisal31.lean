import Std
namespace MA.Appraisal31
-- https://www.mass.gov/doc/264-cmr-chapter-2-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-3-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-4-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-6-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-7-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-8-updated-0/download
-- https://www.mass.gov/doc/264-cmr-chapter-9-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-11-updated/download
-- https://www.mass.gov/doc/264-cmr-chapter-12-updated/download
-- https://www.mass.gov/doc/264-cmr-13/download

def supervisor (massYears otherYears : Nat) (certified standing : Prop) :=
 (certified ∧ standing ∧ massYears ≥ 3, massYears + otherYears)
--% m264-53 | 264 CMR 2.03 | 总年数达到三年仍未必够麻州监管估价师的本地年限，精确缺口由外州经历填平 | 限州认证综合或住宅估价师，持续良好状态，未核纪律限制
theorem localYears (m o : Nat) :
 (supervisor m o True True).2 ≥ 3 ∧ ¬(supervisor m o True True).1 ↔
 m < 3 ∧ 3-m ≤ o := by simp [supervisor]; omega

def reconsider (denial request : Nat) := denial ≤ request ∧ request ≤ denial+6
--% m264-54 | 264 CMR 3.01(7) | 以第二次拒绝重置六个月会额外开放原截止后的一段 | 限经历审查被拒，复议再拒原则须重新申请缴费，按整月比较
theorem resetError (d again t : Nat) (h : d ≤ again) (k : again ≤ d+6) :
 reconsider again t ∧ ¬reconsider d t ↔ d+6 < t ∧ t ≤ again+6 := by
 unfold reconsider; omega

def needHours (beyondTwoYears : Nat) := 28 + if 185 < beyondTwoYears then 14 else 0
--% m264-55 | 264 CMR 4.01(3)–(4) | 实习生首证超过两年185日的次日，二十八至四十一学时的续期结果会改变 | 按本文最低数，课程类型合格，排除AQB优先及延期
theorem thresholdDay (h : Nat) :
 needHours 185 ≤ h ∧ h < needHours 186 ↔ 28 ≤ h ∧ h ≤ 41 := by
 simp [needHours]; omega
--% m264-55 | 264 CMR 4.01(2) | 到期前30日倒推的最迟送件日不能用自然数截断造出负日前的可行日 | 零日为可首次送件日，完整材料和费用已具备
theorem shortWindow (expiry : Nat) : (∃ day : Nat, day + 30 ≤ expiry) ↔ 30 ≤ expiry := by
 constructor
 · rintro ⟨d,h⟩; omega
 · intro h; exact ⟨0,h⟩

def residential (complex : Bool) (units amount : Nat) :=
 1 ≤ units ∧ units ≤ 4 ∧ amount < if complex then 250000 else 1000000
--% m264-57 | 264 CMR 6.01(2)(a)1 | 复杂性单独改变州持牌住宅估价路径的完整金额区间 | 美元整数，仅一至四户住宅第一路径，不排除独立联邦授权
theorem complexity (n a : Nat) :
 residential false n a ∧ ¬residential true n a ↔
 1 ≤ n ∧ n ≤ 4 ∧ 250000 ≤ a ∧ a < 1000000 := by
 unfold residential; simp; omega
def temporary (assigned level : Prop) (finished suspended revoked : Nat) (now : Nat) :=
 assigned ∧ level ∧ now < finished ∧ now < suspended ∧ now < revoked
--% m264-58 | 264 CMR 7.02(3)–(4) | 指定项目权限止于完工、基础执照暂停或撤销中最早时点，恢复执照不把原临时登记复活 | 假定初始合格，取首次发生时点，未发生事件放在观察期之后；仅原登记
theorem earliest (a b c t : Nat) :
 temporary True True a b c t ↔ t < min a (min b c) := by
 simp [temporary]; omega
--% m264-58 | 264 CMR 7.02(3)–(4) | 先暂停后恢复且仍未完工，原登记不能按目前执照状态继续使用 | 一次暂停即自动期满，不讨论重新申请
theorem suspendedOnce (s resume finish : Nat) (h : s < resume) (k : resume < finish) :
 ¬temporary True True finish s finish resume ∧ resume < finish := by unfold temporary; grind

def direct (trainee valid compliant comparable : Prop) :=
 ¬trainee ∧ valid ∧ compliant ∧ comparable
--% m264-59 | 264 CMR 8.01(1)–(4) | 来源州合规与要求等价均满足也不能使实习生经直接互认路径取得资格 | 只验直接路径；补充考试经历课程经审查另论
theorem endorsement (t : Prop) : direct t True True True ↔ ¬t := by simp [direct]

def narrow (practice degree teaching audit equivalent : Prop) :=
 practice ∨ degree ∨ (teaching ∧ audit) ∨ equivalent
def broad (practice degree teaching audit equivalent : Prop) :=
 ((practice ∨ degree ∨ teaching) ∧ audit) ∨ equivalent
--% m264-60 | 264 CMR 9.04(1) | 旁听或合授仅约束教学经历还是也约束学历与实务，分歧恰在有实务或学历、无旁听合授且无等效资格 | 普通讲师，实务满二年或相关学士、授课一年分别外给，排除USPAP
theorem qualification (p d t a e : Prop) :
 narrow p d t a e ∧ ¬broad p d t a e ↔ (p ∨ d) ∧ ¬a ∧ ¬e := by
 unfold narrow broad; grind

--% m264-61 | 264 CMR 11.01(6) | 从收件而非发件算答复期产生的误放区间长度为递送延迟 | 十日从寄往最后已知地址起算，无正当理由延期；首日计入时两边同减一
theorem transit (sent received : Nat) (h : sent ≤ received) :
 received + 10 - (sent + 10) = received - sent ∧
 (sent+10 < received+10 ↔ sent < received) := by omega
def reviewExemption (qualified forBoard member agent advisory : Prop) :=
 qualified ∧ forBoard ∧ (member ∨ agent ∨ advisory)
--% m264-62 | 264 CMR 12.03 | 执照合格但非委员的志愿者仅代表委员会工作时可走本项审查豁免 | 将A至C作可替代身份，限估价审查的USPAP要求
theorem volunteer (forBoard : Prop) :
 reviewExemption True forBoard False True False ↔ forBoard := by simp [reviewExemption]

def amc (localCount allCount states : Nat) (internalOnly : Prop) :=
 ¬internalOnly ∧ (16 ≤ localCount ∨ (25 ≤ allCount ∧ 2 ≤ states))
--% m264-63 | 264 CMR 13.01(2) | 本州不足16人而仍达到跨州门槛的充要条件及内部专用例外 | 同12个月的合格人数、其他业务要件齐备，仅定义不判注册义务
theorem multiState (m n s : Nat) (self : Prop) (h : m < 16) :
 amc m n s self ↔ ¬self ∧ n ≥ 25 ∧ s ≥ 2 := by unfold amc; grind
--% m264-63 | 264 CMR 13.01(2) | 同为25人，单一外州面板与两个州的面板可出现相反结果 | 无麻州成员且无内设部门例外
theorem spread : ¬amc 0 25 1 False ∧ amc 0 25 2 False ∧ ¬amc 0 25 2 True := by simp [amc]

end MA.Appraisal31
#print axioms MA.Appraisal31.localYears
#print axioms MA.Appraisal31.resetError
#print axioms MA.Appraisal31.thresholdDay
#print axioms MA.Appraisal31.shortWindow
#print axioms MA.Appraisal31.complexity
#print axioms MA.Appraisal31.earliest
#print axioms MA.Appraisal31.suspendedOnce
#print axioms MA.Appraisal31.endorsement
#print axioms MA.Appraisal31.qualification
#print axioms MA.Appraisal31.transit
#print axioms MA.Appraisal31.volunteer
#print axioms MA.Appraisal31.multiState
#print axioms MA.Appraisal31.spread
