import Std
namespace MAEligibility

def familyClosed (age : Nat) (currentGap : Option Nat) (closed : Bool) :=
  closed && decide (21 ≤ age) && currentGap.all (· > 30)
-- @ 7725|Family Assistance对受限成人封闭期间，新申请与失格超过30日者被挡，恰好30日不触发本款|none为新申请，是否已实施限制外给
theorem enrollmentPause :
    familyClosed 21 none true = true ∧ familyClosed 21 (some 30) true = false ∧
    familyClosed 21 (some 31) false = false := by decide

inductive Verification where | pending | redetermine | loss | reserved
  deriving DecidableEq
def missing (elapsed : Nat) (electronic excepted : Bool) : Verification :=
  if elapsed ≤ 90 then .pending else if electronic then .redetermine
  else if excepted then .reserved else .loss
-- @ 7739|502普通核验收件逾90日有电子资料先重审，无资料拒绝或终止受502.001(D)(1)至(4)例外限制|仅未提交时的分流，不断言重审结果或后续恢复日期
theorem electronicBranch :
    missing 91 true false = .redetermine ∧ missing 91 false true = .reserved ∧
    missing 91 false false = .loss := by decide

def adultResident (age : Nat) (living intends job seeks incapable : Bool) :=
  decide (age ≥ 21) && living && (intends || job || seeks || incapable)
-- @ 7749|居住本州的21岁以上者求职可独立满足成年居民分支，不能表意者也可，不要求固定住址|只测503.002(A)(1)(2)，排除特殊情形
theorem jobSearch :
    adultResident 21 true false false true false = true ∧ adultResident 21 true false false false true = true ∧
    adultResident 30 false true true true false = false := by decide

def identity (age : Nat) (childRecord : Bool) (corroborating : Nat) :=
  (childRecord && decide (age < 19)) || decide (corroborating ≥ 2)
-- @ 7760|19岁生日后不能仅用儿童学校记录路径，另两份相符佐证仍可|限身份而非国籍，其他证件路径未列
theorem childEvidence :
    identity 18 true 0 = true ∧ identity 19 true 0 = false ∧ identity 19 false 2 = true := by decide

def infant (months pct : Nat) (coveredAtBirth immigration onBirthdayStillAdmitted : Bool) :=
  (decide (months < 12) && (coveredAtBirth || (immigration && decide (pct ≤ 200)))) ||
    (decide (months ≥ 12) && onBirthdayStillAdmitted)
-- @ 7763|出生时母方参保独立于普通200%及身份路径，一周岁当天Standard住院者资格延至本次住院结束|只测婴儿与生日延续分支，输入生日已具Standard且同次尚住院
theorem birthdayStay :
    infant 11 230 true false false = true ∧ infant 12 230 true false false = false ∧
    infant 13 230 true false true = true := by decide

def attested (self standard : Nat) (data : Option Nat) (withinTen : Bool) : Option Nat :=
  match data with
  | none => none
  | some x => if self > standard || x ≤ standard || withinTen then some self else none
-- @ 7774|跨收入门槛的合理相容性不对称，申报偏高仍采自报，申报偏低且偏差超过10%须纸证|差额比例为外部判定，none代表纸证路径
theorem mismatch (low std high : Nat) (a : low ≤ std) (b : std < high) :
    attested low std (some high) false = none ∧ attested high std (some low) false = some high := by
  simp [attested,a,b,Nat.not_le_of_lt b,Nat.not_lt_of_ge a]

def oneCare (age : Nat) (existing eligible chooses : Bool) :=
  eligible && ((decide (21 ≤ age ∧ age < 65)) || (existing && chooses && decide (age ≥ 65)))
-- @ 7789|One Care自愿新参加者须21至64岁，达到65岁已参保且符合Standard或CommonHealth者可选择保留|只测年龄与保留，其他Medicare及服务区条件预设
theorem retention :
    oneCare 65 false true true = false ∧ oneCare 65 true true true = true ∧ oneCare 65 true false true = false := by decide

def waitList (age : Nat) (closed determined : Bool) (queue : List Nat) (id : Nat) :=
  if closed && determined && age ≥ 65 then queue ++ [id] else queue
-- @ 7799|受限制的65岁以上新申请核定合资格后排队，原队首保持优先|id为申请编号，限封闭中等候，不将入列当作给付起算
theorem olderQueue (a b : Nat) (xs : List Nat) :
    (waitList 65 true true (a::xs) b).head? = some a ∧ waitList 65 true true [] b = [b] := by simp [waitList]

def deadline516 (opportunity : Bool) := if opportunity then 90 else 30
-- @ 7813 7739|自各自收到通知后第31至90天，516普通核验已超期，但该章身份合理机会与502普通核验尚未超期|假设同时收件，合理机会适用须电子核验不能确认身份
theorem threeClocks (n : Nat) :
    (deadline516 false < n ∧ n ≤ deadline516 true ∧ missing n false false = .pending) ↔
      31 ≤ n ∧ n ≤ 90 := by
  unfold deadline516 missing
  split <;> simp_all <;> omega

def imd (age : Nat) (turnedHere disabled enteringAcute otherwiseEligible : Bool) :=
  decide (age < 18 ∨ 65 ≤ age) || (turnedHere && disabled && decide (age < 22)) ||
    (enteringAcute && otherwiseEligible)
-- @ 7825|精神疾病机构内满18岁且Title XVI残障可延至未满22岁，转入急性医院另有可能资格|结果只指排除条款未挡，类别和财务另核
theorem institutionException :
    imd 21 true true false true = true ∧ imd 22 true true false true = false ∧
    imd 22 true true true true = true := by decide

def citizenshipFallback (days : Nat) (cmsp pregnantQualified : Bool) :=
  if days > 90 then some (cmsp,pregnantQualified) else none
-- @ 7836|按518.004未交公民证明逾90日后仅剩合资格CMSP及孕期Standard分支|分别以类别和财务已满足为输入，未交移民证明另论
theorem lateEvidence :
    citizenshipFallback 90 false true = none ∧ citizenshipFallback 91 false true = some (false,true) := by decide

def pickle (aboveFpl own spouse history wouldQualify married : Bool) (assets : Nat) :=
  aboveFpl && (own || spouse) && history && wouldQualify && decide (assets ≤ if married then 3000 else 2000)
-- @ 7841|Pickle路径配偶领取RSDI即可满足领取项，夫妇资产3000美元为含端点上限|1977年4月后SSI经历、扣合格生活成本增长后SSI反事实均外给
theorem spouseRSDI :
    pickle true false true true true true 3000 = true ∧ pickle true false true true false true 0 = false ∧
    pickle true false true true true true 3001 = false := by decide

def assetsOK (couple : Bool) (dollars : Nat) := decide (dollars ≤ if couple then 3000 else 2000)
-- @ 7854|个人资产门槛与社区同住且有经济责任配偶门槛差集为超过2000至3000美元|只含Standard、Family Assistance及Limited，整美元可计资产
theorem assetGap (x : Nat) :
    (assetsOK true x && !assetsOK false x) = true ↔ 2000 < x ∧ x ≤ 3000 := by simp [assetsOK,and_comm]

inductive Other where | none | limited | regular
  deriving DecidableEq
def cms (age : Nat) (resident : Bool) (other : Other) (administrative unpaid refusedEmployer uninsured : Bool) :=
  decide (age < 19) && resident && other != .regular && !administrative && !unpaid && !refusedEmployer && uninsured
-- @ 7891|CMSP未满19岁无保险居民可兼Limited，Family Assistance欠费失格仍排除|uninsured包括排除期及保险终止，其他资格和行政不合规为输入
theorem limitedCompatible :
    cms 18 true .limited false false false true = true ∧ cms 18 true .none false true false true = false ∧
    cms 19 true .none false false false true = false := by decide

def generalAppeal (mailToBOH : Nat) (counterReceipt : Option Nat) :=
  let received := counterReceipt.getD 5
  decide (received ≤ mailToBOH ∧ mailToBOH ≤ received + 60)
def psychiatricNotice (noticeToAppeal : Nat) := decide (noticeToAppeal ≤ 30)
-- @ 7901 7275|若通知出具与寄出同日、无反证且同一拒绝同时适用两条，BOH第31至65日收书面件仅满足一般听证时钟|条件性文本差异，未决优先关系、具体适用版本和期限顺延
theorem twoDeadlines (n : Nat) :
    (generalAppeal n none && !psychiatricNotice n) = true ↔ 31 ≤ n ∧ n ≤ 65 := by
  simp [generalAppeal,psychiatricNotice];omega
-- @ 7901|书面通知第五日收到推定可被实际到达证据改变|普通60日申请，排除无通知和不作为
theorem receiptProof :
    generalAppeal 66 none = false ∧ generalAppeal 66 (some 6) = true := by decide

def hcbs (enrolled needed authorized inPlan provider tele allowed evvRequired used : Bool) :=
  enrolled && needed && authorized && inPlan && provider && (!tele || allowed) && (!evvRequired || used)
-- @ 7946|HCBS豁免服务远程另需公告授权，适用EVV时远程许可不能替代电子核验|服务日参保、适切性及合格主体外给，仅630.406(C)
theorem waiverPlan :
    hcbs true true true true true true true true false = false ∧
    hcbs true true true true true true true false false = true ∧
    hcbs true true true false true false false false false = false := by decide
end MAEligibility

#print axioms MAEligibility.enrollmentPause
#print axioms MAEligibility.electronicBranch
#print axioms MAEligibility.jobSearch
#print axioms MAEligibility.childEvidence
#print axioms MAEligibility.birthdayStay
#print axioms MAEligibility.mismatch
#print axioms MAEligibility.retention
#print axioms MAEligibility.olderQueue
#print axioms MAEligibility.threeClocks
#print axioms MAEligibility.institutionException
#print axioms MAEligibility.lateEvidence
#print axioms MAEligibility.spouseRSDI
#print axioms MAEligibility.assetGap
#print axioms MAEligibility.limitedCompatible
#print axioms MAEligibility.twoDeadlines
#print axioms MAEligibility.receiptProof
#print axioms MAEligibility.waiverPlan
