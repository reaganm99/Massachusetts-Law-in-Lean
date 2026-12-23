import Std
namespace MA.Guardian47.Guardian
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-101
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-103
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-105
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-106
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-107
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-201
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-202
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-203
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-204
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-206
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-207
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-208
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-209
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-210
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-212
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-301
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-303
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-304
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-305
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-306
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-306A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-307
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-308
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-309
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-310
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-311
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-313
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-401
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-402
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-404
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-405
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-407
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-408
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-409
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-410
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-411
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-412
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-412A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-413
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-415
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-416
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-417
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-418
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-419
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-420
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-421
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-422
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-423
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-423A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-424
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-425
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-426
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-427
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-428
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-429
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-430
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-431
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-501
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-502
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-503
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-504
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-505
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-506
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5-507

/- Time points use a common day index within each example, unless explicitly
   expressed in years or months. "may" predicates test a specified route. -/
def minor (age : Nat) := age<18
def olderChild (age : Nat) := minor age ∧ 14≤age
def direct (age prior amount : Nat) (knowsAppointed knowsPending : Prop) :=
  minor age ∧ prior+amount≤5000 ∧ ¬(knowsAppointed ∨ knowsPending)

--@ 40594 40595 | 本年度已支付三千二百美元，未成年人本人直接收款的本条通道最多剩一千八百美元 | §5-101(13)、102(a)(b)同一义务人，未获知财产管理人任命或在办程序，限简易履行
theorem annualLimit (age amount : Nat) :
    direct age 3200 amount False False ↔ age<18 ∧ amount≤1800 := by
  simp [direct, minor]; omega

--@ 40595 | 任命尚未完成而付款人已知申请在办，哪怕只一美元也不能依简易路径交给本人 | §5-102(b)只排除此收款路径，不推款项已到期或可向未任命者支付
theorem pending : direct 17 0 1 False False ∧ ¬direct 17 0 1 False True := by
  simp [direct, minor]

def reimbursement (received spent paidSelf : Nat) := paidSelf≤spent ∧ paidSelf≤received

--@ 40595 | 同住照护人仅报销必要垫款且不另支出，成年时未用余额至少为所收款扣合格垫款 | §5-102(a)(2)(c)仅本笔款，垫款实际且必要，不含个人报酬
theorem carry (r s p : Nat) (h : reimbursement r s p) :
    r-s ≤ r-p ∧ p+(r-p)=r := by unfold reimbursement at h; omega

def delegate (days witnesses : Nat) (outsideCustody otherReady agreement nondelegable : Prop) :=
  days≤60 ∧ 2≤witnesses ∧ ¬outsideCustody ∧ (otherReady → agreement) ∧ ¬nondelegable

--@ 40594 40596 | 父母临时授权恰六十日、两名合格见证时，另一方健在可定位且愿意并能照护，就须其书面同意 | 有效父母身份、合法签署与代理人书面承诺，见证满十八且非代理人，无他人监护裁定，普通可委权限
theorem coParent (written : Prop) :
    delegate 60 2 False True written False ↔ written := by simp [delegate]

--@ 40596 40609 | 即使监护人本有相应同意权，也不能依临时授权把未成年人收养同意交代理人 | §5-209(c)(4)与103(a)，只论本条权限，不推收养程序有效
theorem withheld (n : Nat) (consent : Prop) :
    ¬delegate 1 n False False consent True := by simp [delegate]

def delegateTerm (days : Nat) := days≤60
def interimTerm (days : Nat) (extraordinary fixed : Prop) :=
  days≤90 ∨ (extraordinary ∧ fixed)

--@ 40596 40604 40621 40639 | 家庭临时代理期限不足而三种司法临时任命均能过通常期限门槛的区间为第六十一至九十日 | 未成年人、无行为能力人监护和财产管理仅比较首次期间，不含续期和特别认定
theorem differentClocks (days : Nat) :
    ¬delegateTerm days ∧ interimTerm days False False ↔ 61≤days ∧ days≤90 := by
  simp [delegateTerm, interimTerm]; omega

--@ 40604 40621 40639 | 超过九十日的单次首次任命只认定特别情形而未明确截止日期仍不够 | 三类临时令共同期限测试，特别情形须载于命令，另有充分理由续期分开处理
theorem longerTerm (d : Nat) (h : 90<d) (extra fixed : Prop) :
    interimTerm d extra fixed ↔ extra ∧ fixed := by
  simp [interimTerm, Nat.not_le.mpr h]

def juvenileSite (underlyingHere : Prop) (age : Nat) := minor age ∧ underlyingHere

--@ 40594 40598 40601 | 少年法院已受理基础案的未成年人监护地点不因未成年人随后迁居而换成新住所地 | §§5-101(3)、105(a)(1)、201 假设司法权限另具，两地仅原地有基础案，监护未终止
theorem juvenile (age : Nat) (h : age<18) :
    juvenileSite True age ∧ ¬juvenileSite False age := by simp [juvenileSite, minor,h]

def counselChoice (age : Nat) (requested inadequate : Prop) :=
  (requested ∨ inadequate) ∧ 14≤age
def childAttendance (age : Nat) (adverseWritten : Prop) :=
  olderChild age ∧ ¬adverseWritten

--@ 40599 40594 | 满十四岁未成年受监护人应考虑其律师选择，并不排除法院以书面最佳利益认定限制其本人出席 | §5-106一般听证，已请求指派，不涉及替代判断听证
theorem counselApart (age : Nat) (h : olderChild age) :
    counselChoice age True False ∧ ¬childAttendance age True := by
  exact ⟨⟨Or.inl trivial,h.2⟩,fun ha => ha.2 trivial⟩

def disqualified (assault serious neglect : Prop) :=
  (assault ∧ serious) ∨ neglect

--@ 40600 40607 | 获十四岁未成年人提名仍不能绕过正在调查的疏忽事由，疏忽分支不要求严重伤害 | §5-107、207 申请人本人、指定对象、调查或指控尚未终结，无另行例外
theorem veto (serious : Prop) :
    olderChild 14 ∧ disqualified False serious True ∧ ¬disqualified True False False := by
  simp [olderChild, minor, disqualified]

def startAt (death finding medical : Nat) := min death (min finding medical)
def filings (effective accepted confirm : Nat) (already : Prop) :=
  effective≤accepted ∧ accepted≤effective+30 ∧
  (already ∨ (effective≤confirm ∧ confirm≤effective+30))

--@ 40602 | 父母指定的三项生效事件中医生书面认定最早，若等较晚死亡后三十日再提交则超期 | §5-202(d)(e)无第三人照护法定例外及有效异议，医生已检查，三个事件均发生
theorem firstEvent (death finding med petition : Nat) (h : med<death) (k : med≤finding) :
    startAt death finding med = med ∧
    ¬filings (startAt death finding med) (death+30) petition True := by
  simp [filings,startAt]; omega

--@ 40602 40603 | 生效后三十日完成接受、次日才申请确认，预先确认同时改变申请要求和亲属异议路径 | §5-202(c)(e)与203，预确认时法院已终止异议权，其他登记齐全
theorem priorConfirmation (d : Nat) (pre : Prop) :
    filings d (d+30) (d+31) pre ∧ ¬(¬pre ∧ olderChild 16) ↔ pre := by
  simp [filings,olderChild,minor]

def objectAfter (age elapsed : Nat) (confirmed : Prop) :=
  olderChild age ∧ ¬confirmed ∧ elapsed≤30

--@ 40602 40603 40604 | 指定接受后三十日的异议从收到接受通知算，若收到较晚可落在生效后三十日之外并影响指定优先 | 已及时接受，无预确认；十四岁本人在正确法院提书面异议且未撤回，另行法院任命仍可能
theorem objectionClock (effective received : Nat) (h : effective<received) :
    objectAfter 14 ((received+30)-received) False ∧ effective+30 < received+30 := by
  simp [objectAfter, olderChild, minor]; omega

def initialNotice (age : Nat) (selfPetitioner : Prop) := olderChild age ∧ ¬selfPetitioner
def nomineeNotice (age : Nat) (nominated : Prop) := olderChild age ∧ nominated

--@ 40606 40607 | 十四岁未成年人自行申请不必再通知其本人，提名人的通知与最佳利益例外仍各自审查 | §5-206(b)(1)(5)与207(a)，假设本人已提名，反最佳利益仅影响强制任命
theorem ownPetition (contrary : Prop) :
    ¬initialNotice 14 True ∧ nomineeNotice 14 True ∧
    ((olderChild 14 ∧ ¬contrary) ↔ ¬contrary) := by
  simp [initialNotice, nomineeNotice, olderChild, minor]

def ordinaryMinor (grounds venue notified qualified best : Prop) :=
  grounds ∧ venue ∧ notified ∧ qualified ∧ best
def urgentMinor (pendingPetition hasGuardian likelyHarm otherPower : Prop) :=
  pendingPetition ∧ ¬hasGuardian ∧ likelyHarm ∧ ¬otherPower

--@ 40604 40606 | 常规父母条件未证立不当然排除临时监护，已有监护人则不能走同一临时分支 | §5-204(a)(b)、206(c)适当动议宣誓且回期前重大危害，特别监护另核
theorem temporaryOnly :
    ¬ordinaryMinor False True True True True ∧ urgentMinor True False True False ∧
    ¬urgentMinor True True True False := by simp [ordinaryMinor, urgentMinor]

--@ 40604 40621 40639 | 紧急缩短通知后的证明书若任命后第八日才提交，即使原听证前已提前七天通知也超出后置期限 | 三类临时任命对照，假定适用紧急条款并且作了必要前后通知，撤销属裁量
theorem secondSeven (notice order hearing : Nat) (h : hearing≤order) (k : notice+7≤hearing) :
    (order+8)>order+7 ∧ (order+8)-notice ≥ 15 := by omega

def primaryLawyer (prior during : Nat) (significant : Prop) :=
  24≤prior+during ∨ significant

--@ 40612 | 撤换程序的主要照护两年可合并任前任内，未满两年仍有显著期间替代 | §5-212(d)连续不重叠月份，法院认定，另核贫困指派
theorem caretaker (s : Prop) : primaryLawyer 10 14 False ∧ (primaryLawyer 10 13 s ↔ s) := by
  simp [primaryLawyer]

def resignationEnds (petition accepted : Prop) := petition ∧ accepted

--@ 40610 40612 40623 40624 | 仅递交辞任请求不能终止任一类监护；依法批准辞任也不消灭既有账务义务 | 两类分别按各自程序，限辞任原因，原本有账务义务
theorem resignation (due : Prop) (h : due) :
    ¬resignationEnds True False ∧ (resignationEnds True True ∧ due) := by
  simp [resignationEnds,h]

def filingOK (age : Nat) (impossible proof waived : Prop) :=
  age≤30 ∨ (impossible ∧ proof ∧ waived)
def hearingOK (age delay : Nat) := age+delay≤30

--@ 40615 40618 | 申请时医疗证明日期合格、检查同日，至听证合格的最长间隔为三十日减已用天数 | §5-303(b)(11)、306(b)(4)证书与检查先于申请，未免除，其他条件另核
theorem certificateDelay (a d : Nat) (h : a≤30) :
    filingOK a False False False ∧ (hearingOK a d ↔ d≤30-a) := by
  simp [filingOK,hearingOK,h]; omega

--@ 40615 40618 40630 40633 | 两类程序临床小组报告与检查均距提交一百八十天时，后续听证延期不改变这项提交基准 | 报告路径适用、检查与签发同日、非仅未成年保护，无豁免，不推医生证书也同样
theorem clinicalClock (exam delay : Nat) (h : 0<delay) :
    (exam+180)-exam≤180 ∧ ¬((exam+180+delay)-exam≤180) ∧ ¬hearingOK 30 delay := by
  unfold hearingOK; omega

--@ 40615 40630 | 不能取得医疗证明且有合规宣誓书仍需法院行使免交或延期裁量 | 两类申请均核程序路径，假定无合格证书，用超三十日代表不合格，非单纯未成年
theorem postponed (decision : Prop) : filingOK 31 True True decision ↔ decision := by
  simp [filingOK]

def nonHospital (days excluded : Nat) := days-excluded≤60

--@ 40615 40616 40606 | 七十五日前同住者若区间有十五日住院，成人申请列名和通知的六十日窗口可覆盖，普通未成年监护文字窗口不覆盖 | 仅以共同居住为依据，非寄养亲，住院日全在区间，无其他资格
theorem lookback (x : Nat) (h : x≤75) :
    nonHospital 75 x ∧ ¬(75≤60) ∧ x≤75 ↔ 15≤x := by unfold nonHospital; omega

def protectiveService (impossible personal petition citation : Prop) :=
  (¬impossible ∧ personal) ∨ (impossible ∧ petition ∧ citation)

--@ 40616 40631 40628 | 保护程序失踪致亲送不可行时只留申请副本缺传票，不足以据此启动送达后的专属权限 | §5-405(a)、304、402 假定最后通常住所，未终结，不把本人放弃当作送达
theorem citationNeeded (c : Prop) :
    protectiveService True False True c ↔ c := by simp [protectiveService]

--@ 40606 40616 40631 | 未成年人财产保护须叠加两组通知，已满足一般通知仍可能漏掉十四岁本人提名的监护人 | §5-405(a)(ii)，该提名人无其他通知身份，非本人申请，其他送达已齐
theorem cumulativeNotice (nomineeServed : Prop) :
    (protectiveService False True False False ∧
      (nomineeNotice 14 True → nomineeServed)) ↔ nomineeServed := by
  simp [protectiveService, nomineeNotice, olderChild, minor]

def caregivingBasis (diagnosed functionalFailure sufficientTech : Prop) :=
  diagnosed ∧ functionalFailure ∧ ¬sufficientTech
def estateBasis (impaired detained risk need necessary : Prop) :=
  (impaired ∨ detained) ∧ (risk ∨ (need ∧ necessary))

--@ 40594 40618 40627 40633 | 被拘留致不能管理财务且有耗散风险可构成财产保护根据，仍不能据此确定人身照护失能 | §5-401(c)、407(f)与101(9)、306分立，非未成年人，无另行临床诊断，其他任命条件另审
theorem detentionOnly : estateBasis False True True False False ∧
    ¬caregivingBasis False False False := by simp [estateBasis, caregivingBasis]

--@ 40627 40633 40634 | 仅有扶养资金需求且无耗散风险时，非未成年人的单笔保护交易仍需必要或可取的保护根据，未必任命管理人 | §5-408(b)请求、送达、听证、最佳利益、407(e)因素审查均具，无法管理已确定
theorem singleDeal (necessary appointed : Prop) :
    (estateBasis True False False True necessary ∧ ¬appointed) ↔
    necessary ∧ ¬appointed := by simp [estateBasis]

def guardianshipPath (ground need noLess : Prop) := ground ∧ need ∧ noLess

--@ 40618 40633 | 人身与财产两类需要可由不同替代手段满足，一类无较小限制办法不推出另一类同样 | 两类各自根据、持续性必要或可取及程序均假定，仅核(8)
theorem leastRestrictive (careAlternative estateAlternative : Prop) :
    guardianshipPath True True (¬careAlternative) ∧
    ¬guardianshipPath True True (¬estateAlternative) ↔
    ¬careAlternative ∧ estateAlternative := by simp [guardianshipPath]

def nominatedChild (married belief : Prop) (witnesses : Nat) :=
  ¬married ∧ belief ∧ 2≤witnesses

--@ 40613 40617 | 父母为未婚成年子女书面提名的两名见证条件满足，仍可因本人较新有效持久授权提名而不享首选 | §5-301(a)、305(b)(c)假定适当签署、本人另提名合格，保留正当反因变量
theorem competing (latest goodCause : Prop) (h : latest) :
    nominatedChild False True 2 ∧
      ((nominatedChild False True 2 ∧ ¬(latest ∧ ¬goodCause)) ↔ goodCause) := by
  simp [nominatedChild,h]

def objectBar (paidCare related : Prop) := paidCare ∧ ¬related
def preference (age : Nat) (capacity : Prop) := 14≤age ∧ capacity

--@ 40630 40635 | 十四岁起已知的被提名人应列入财产管理申请，但本人选择缺足够能力时没有该顺位 | §5-404(c)(2)、409(a)(3)所列提名仅此一种，非最终任命
theorem listNotPriority (a : Nat) (h : 14≤a) :
    14≤a ∧ ¬preference a False := by simp [preference,h]

--@ 40635 40662 | 最新持久授权的提名也不能使无亲属关系的有偿照护者越过禁止 | §5-409(c)、503(b)限法定血亲婚姻收养例外，不推有亲属即任命
theorem paidNominee (related : Prop) :
    (True ∧ ¬objectBar True related) ↔ related := by simp [objectBar]

def statutoryRelief (priority express contraryOrder : Prop) :=
  priority ∧ express ∧ ¬contraryOrder
def guardianSurety (courtWaiver : Prop) := ¬courtWaiver

--@ 40620 40635 40636 40642 | 最新授权中明确免保证人的合格财产管理人有法定豁免，人身监护授权文字仅当作请求 | §5-307、409、410及415 无相反后令，法院未另准行使裁量，比较不同职位
theorem suretySplit :
    statutoryRelief True True False ∧ guardianSurety False ∧
    ¬statutoryRelief True True True := by simp [statutoryRelief,guardianSurety]

def beforeLetters (file issued : Nat) (acceptance : Prop) := file<issued ∧ acceptance

--@ 40608 40620 40636 40638 | 即使法院免除保证人，未成年及失能监护与财产管理在收任命文书前仍须提交含承诺的保证书 | 时间戳同一时刻不算先行，各条不同职位对照，无其他例外
theorem bondFirst (d : Nat) :
    ¬guardianSurety True ∧ ¬ beforeLetters d d True ∧ beforeLetters d (d+1) True := by
  simp [guardianSurety,beforeLetters]

def priorSurety (appointed breach changed : Nat) (barred : Prop) :=
  appointed≤breach ∧ breach<changed ∧ ¬barred

--@ 40608 40637 | 更换保证书时旧保证人期间不含任前行为或新书批准提交后的行为，主债已不得诉也阻却程序 | §5-208(c)引411，假定批准提交同时，时间点为行为和违约同刻，其他条件另核
theorem oldSurety (a b c : Nat) (h : priorSurety a b c False) :
    a<c ∧ ¬priorSurety a b c True := by simp [priorSurety] at *; omega

--@ 40637 | 首次成功追索不当然耗尽，第二次拟全额追索在剩余额内恰对应两笔不超保证限额 | §5-411(a)(5)同一保证书，已付不超面额，另核每笔可诉性
theorem remainingPenalty (cap paid next : Nat) (h : paid≤cap) :
    next≤cap-paid ↔ paid+next≤cap := by omega

def nursing (institution excluded : Prop) := institution ∧ ¬excluded
def shortStay (days : Nat) (recommended objection notice lawyer : Prop) :=
  days≤60 ∧ recommended ∧ ¬objection ∧ notice ∧ lawyer

--@ 40594 40622 | 护理设施短期入住恰六十日，其他手续齐全时反对意见足以阻断免专项裁定路径 | §5-101(15)、309(g)普通合格机构，无最佳利益专项认定，及时提交并亲送及交机构，律师到位
theorem objection (opposed : Prop) :
    nursing True False ∧ shortStay 60 True opposed True True ↔ ¬opposed := by
  simp [nursing,shortStay]

--@ 40594 40622 | 六十一日普通护理设施不满足短期例外；法定持证辅助生活住所的安置则先排除于此定义 | 仅比较特定安置条款，不给其他机构入住授权
theorem assistedLiving :
    nursing True False ∧ ¬shortStay 61 True False True True ∧ ¬nursing True True := by
  simp [nursing,shortStay]

def generalConsent (orderedConsistently proxyPrevails substituted : Prop) :=
  orderedConsistently ∧ ¬proxyPrevails ∧ ¬substituted
def judgePlan (hearing wouldConsent endorsed : Prop) := hearing ∧ wouldConsent ∧ endorsed

--@ 40609 40619 40622 | 无有效医疗代理冲突仍不等于监护人可自行同意须替代判断的治疗，法院须另作认定并批准计划 | 普通程序，无紧急令，贫困律师等条件已满足，限同意权限
theorem substituted (would endorsed : Prop) :
    ¬generalConsent True False True ∧ (judgePlan True would endorsed ↔ would ∧ endorsed) := by
  simp [generalConsent,judgePlan]

--@ 40599 40619 | 替代判断听证年满十四岁未成年人须出席，例外取决于特别情形而非仅一般最佳利益书面判断 | §5-106(c)一般听证与306A(d)特殊听证对照，无特别情形，非律师代到
theorem mandatory (age : Nat) (h : olderChild age) :
    ¬childAttendance age True ∧ (olderChild age ∧ ¬False) := by
  simp [childAttendance,h]

--@ 40619 | 规定年审并不替代到期日，未延长即使刚完成年审仍可期满失效 | 假设第十二月审查、第十三月到期，无中间变更，按月序
theorem review (now : Nat) (h : 13<now) (k : now≤23) :
    now-12<12 ∧ ¬(now≤13) := by omega

def reportOnTime (appointment filing : Nat) := appointment≤filing ∧ filing≤appointment+60
def inventoryOnTime (qualified filing : Nat) := qualified≤filing ∧ filing≤qualified+90

--@ 40622 40644 | 监护任命和财产管理资格同日起算，第六十一至九十日同交时清册仍及时而初报已迟 | §5-309(b)、417(a)，同日分别起算，两人均持续任职，无更早法院令
theorem inventoryGap (start filing : Nat) :
    inventoryOnTime start filing ∧ ¬reportOnTime start filing ↔
    start+60<filing ∧ filing≤start+90 := by unfold inventoryOnTime reportOnTime; omega

--@ 40609 40622 40644 | 财产管理资格比监护晚取得时，两项首次期限相差三十日再加起点差，不能仅按一般年报处理 | §5-209(b)(6)一般年报对照，无更早法院命令，日期索引
theorem stagger (appointed qualified : Nat) (h : appointed≤qualified) :
    (qualified+90)-(appointed+60)=30+(qualified-appointed) := by omega

def independentApproval (court separate affiliated : Prop) :=
  court ∨ (separate ∧ ¬affiliated)

--@ 40609 40622 40640 | 监护报酬若只靠有关联的财产管理人同意，仍不满足无令支付例外；不能套用财产保护程序的独立报酬规定 | §5-209(d)经309(a)引入；假定普通监护非413保护程序任命、合理且从本人财产支付
theorem feeApproval (linked : Prop) :
    independentApproval False True linked ↔ ¬linked := by simp [independentApproval]

--@ 40640 | 法院事后裁定保护程序报酬或开支过量，应返还两项不当部分，余下恰为认可金额 | 已由财产支付，无另行报酬，仅核本金，不含法院可加利息费用
theorem repay (fee cost allowed valid : Nat) (h : allowed≤fee) (k : valid≤cost) :
    fee+cost-((fee-allowed)+(cost-valid)) = allowed+valid := by omega

def accountGAL (missed onlyAccountant : Prop) := missed ∨ onlyAccountant
def guardianStatus (qualified solelyGAL : Prop) := qualified ∧ ¬solelyGAL

--@ 40594 40599 40645 | 账目审查未漏通知但受限利益仅由报账人代表仍触发诉讼监护人，不因其任命成为一般监护人 | §5-418(d)、106(b)、101(6)，特定脆弱方、仅任诉讼监护
theorem reviewOfficer (only : Prop) :
    accountGAL False only ∧ ¬guardianStatus False True ↔ only := by simp [accountGAL,guardianStatus]

def approvalShield (decree fraud manifest : Prop) := decree ∧ ¬(fraud ∨ manifest)

--@ 40645 40637 | 最终免责裁定保护列明责任下管理人与保证人，但以明显错误成功弹劾账目可排除该保护 | §5-418(e)，不自动判保证人负责，另核§411范围及程序时效
theorem impeached (error : Prop) :
    approvalShield True False error ↔ ¬error := by simp [approvalShield]

def includedAsset (allAssets listed : Prop) := allAssets ∨ listed
def needsEndorsement (partialTitle limitedPower : Prop) := partialTitle ∨ limitedPower

--@ 40646 40647 40653 | 仅部分财产权属交管理人时，即使没有另一权限限制也须注明，未列资产不因持有文书而一并转移 | §§419、420、425 订单与文书记载一致，后取得资产也按范围判断，地产登记另核
theorem assetScope (listed : Prop) :
    needsEndorsement True False ∧ (includedAsset False listed ↔ listed) := by
  simp [includedAsset,needsEndorsement]

def outsider (good value orderRequired endorsedLimit : Prop) :=
  good ∧ value ∧ ¬orderRequired ∧ ¬endorsedLimit
def conflict (relatedOrConflict approvedAfterNotice : Prop) :=
  relatedOrConflict ∧ ¬approvedAfterNotice

--@ 40649 40653 | 善意有偿第三人仍受文书背书限制约束，不因签发程序另有瑕疵而消去该限制 | §5-422、425，假定限制直接禁止交易，非407需命令交易
theorem letterControl (limit : Prop) :
    outsider True True False limit ↔ ¬limit := by simp [outsider]

--@ 40648 40650 | 动产一般出售权不能排除向管理人配偶出售的可撤销性 | §5-423(c)(7)、421，无其他限制，核法院按指示通知后批准，不推自动无效或第三人救济
theorem spouseSale (approved : Prop) :
    conflict True approved ↔ ¬approved := by simp [conflict]

def prudentDelegate (entire prudent selection terms monitor : Prop) :=
  ¬entire ∧ prudent ∧ selection ∧ terms ∧ monitor

--@ 40650 40651 | 可聘投资顾问不免除受托委派的定期复查义务，整项管理不得委派 | §5-423(c)(25)、423A(a)(b)(d)，前者为咨询，后者为交管理，不满足免责不推当然赔偿
theorem supervise (monitor : Prop) :
    (prudentDelegate False True True True monitor ↔ monitor) ∧
    ¬prudentDelegate True True True True monitor := by simp [prudentDelegate]

def spending (limited planConflict : Prop) := ¬limited ∧ ¬planConflict

--@ 40643 40652 40653 | 已提交计划相冲突可独立阻却无令支出，文书未载限制不足以确认该路径 | §5-416(c)、424(a)、425，仅核两项阻碍，合理支持支出及其他原则另满足
theorem plan (against : Prop) : spending False against ↔ ¬against := by simp [spending]

def gift (age income prior amount : Nat) (ample intended : Prop) :=
  ¬minor age ∧ ample ∧ intended ∧ 10*(prior+amount)≤income

--@ 40594 40652 | 非未成年人管理财产的年度赠与可用金额，为该年收益一成扣已用，不以本金为基数 | §5-424(b)自有权限，资力充分且有受益意图，整数单位不向上取整，其他限制另核
theorem giftRoom (income prior amount : Nat) (h : 10*prior≤income) :
    gift 25 income prior amount True True ↔ amount≤income/10-prior := by
  simp [gift,minor]; omega

--@ 40633 40652 40654 | 满一成后再多一单位即超管理人自主赠与额，即使遗产规划一致，另有法院权力须分开 | 非未成年，考虑已知计划，§5-407(d)(e)法院完整听证与判断不在本数值测试
theorem extraGift (k : Nat) :
    gift 20 (10*k) 0 k True True ∧ ¬gift 20 (10*k) k 1 True True := by
  simp [gift,minor]

--@ 40594 40633 40652 40657 | 纯未成年管理一般至十八岁结束，法院另设可延续到成年的合规信托不必同日终止 | 未提前解放且无其他失能，§407(c)五条件已满足，例设信托至二十一岁，另核债务清偿与交付
theorem trustTail (age : Nat) : ¬minor age ∧ age<21 ↔ 18≤age ∧ age≤20 := by
  unfold minor; omega

def prRequest (elapsed : Nat) (appointed pendingCase : Prop) :=
  40≤elapsed ∧ ¬appointed ∧ ¬pendingCase

--@ 40652 40657 | 死亡终止财产管理后仍有收尾事项，第四十日可申请遗产代理权与否还取决于他人任命和在办申请 | 假设死亡后两条件一直不变，§5-424(e)仅申请，另待通知、无异议与裁定
theorem postmortem (app pendingCase : Prop) :
    ¬prRequest 39 app pendingCase ∧ (prRequest 40 app pendingCase ↔ ¬app ∧ ¬pendingCase) := by
  simp [prRequest]

--@ 40657 | 死后最终账目及免职申请从分配后三十日起限，超过死亡后三十日不等于逾期 | §5-429(e)分配正延后，同日两件申报，日期索引
theorem finalAccount (death distribution : Nat) (h : death<distribution) :
    death+30<distribution+30 ∧ distribution+30-distribution=30 := by omega

--@ 40657 | 禁止无特别许可申请恢复能力的有效最低期间不能跨过六个月，较短期间可先届满 | §5-429(b)仅申请限制，完整月序，不推恢复能力事实
theorem leave (period passed : Nat) (h : period≤6) (k : passed<period) :
    passed<6 ∧ ¬(6<period) := by omega

def tortRoutes (adminTort fault : Prop) :=
  (adminTort ∧ ¬fault) ∧ adminTort

--@ 40594 40655 40656 | 管理中侵权无本人过错可排除个人责任，仍能以其受托身份向财产请求 | §§5-101(1)、427、428(b)(c)，债权是否实际成立及应否支付另核
theorem noFault (fault : Prop) :
    tortRoutes True fault ↔ ¬fault := by simp [tortRoutes]

def foreignPower (localCase localOfficer authenticated : Prop) :=
  ¬localCase ∧ ¬localOfficer ∧ authenticated
def foreignDischarge (proof affidavit aware : Prop) := proof ∧ affidavit ∧ ¬aware

--@ 40658 40659 | 向外州受任人付款的债务解除不等同其已在本州备案取得财产管理权限 | 未成年人居住州法院任命，已付款、证明宣誓书完备，本州无在办或任命，未递交认证文书
theorem payNotFile :
    foreignDischarge True True False ∧ ¬foreignPower False False False := by
  simp [foreignDischarge,foreignPower]

def durable (springing disabled expires : Prop) := (springing → disabled) ∧ ¬expires

--@ 40660 40661 40664 | 约定失能时生效的持久授权不因经过时间自然消失，但明定到期仍优先于关于不知撤销的宣誓书 | 有效书面授权，已满足失能条件，无其他事件，§5-505不改变明示时间届满
theorem expiration (ended : Prop) :
    durable True True ended ↔ ¬ended := by simp [durable]

def ordinaryGoodFaith (knows honest : Prop) := ¬knows ∧ honest

--@ 40661 40663 | 已知本人失能时，非持久书面授权不能援引不知情保护，已生效未到期的持久授权仍可依授权范围行动 | 本人健在，善意，限失能单一事由，无其他无效因素
theorem knowledge : durable False True False ∧ ¬ordinaryGoodFaith True True := by
  simp [durable,ordinaryGoodFaith]

def writtenNotice (signed received land recorded : Prop) :=
  signed ∧ (received ∨ (land ∧ recorded))

--@ 40663 | 代理人以外第三人未实际收到法定书面撤销时，不动产交易的适格登记与普通交易分开 | §5-504(c)仅测试可认实际知情的必要书面条件，不反推知情事实
theorem recording (land recorded : Prop) :
    writtenNotice True False land recorded ↔ land ∧ recorded := by simp [writtenNotice]

def action (valid unreasonable : Prop) := valid ∧ unreasonable
def reliance (acted honest : Prop) := acted ∧ honest

--@ 40665 40666 | 无理拒绝承认有效持久授权的损害诉权与第三人善意依赖行为免责针对不同事件 | 假定确有无理拒绝且无实际依赖行为，仅论可起诉，不推胜诉
theorem refusal (honest : Prop) : action True True ∧ ¬reliance False honest := by
  simp [action,reliance]

def limitedDecision (necessary valuesConsidered protectsReligion : Prop) :=
  necessary ∧ valuesConsidered ∧ protectsReligion

--@ 40622 40626 | 已考虑已知价值观且决定确有必要，仍不能省略宗教实践自由保护 | §§5-309(a)、313，确属监护权限内，仅核列明义务，是否侵犯由外部判断
theorem religion (protectedRight : Prop) :
    limitedDecision True True protectedRight ↔ protectedRight := by simp [limitedDecision]

def relatedAct (eligible accepted event : Nat) (beneficial timely : Prop) :=
  timely ∧ beneficial ∧ eligible≤event ∧ event<accepted

--@ 40602 | 事后及时接受所覆盖的先行有益行为窗口，最多延伸至生效后第三十日之前 | §5-202(e)(g)，假定生效即有资格、其余登记要件已足、当日按整日先后且行为在接受日前，无异议
theorem backEffect (effective accepted event petition : Nat) (confirmed : Prop)
    (h : relatedAct effective accepted event True (filings effective accepted petition confirmed)) :
    effective≤event ∧ event-effective<30 := by
  unfold relatedAct filings at h; omega

def specialRoute (hasIncumbent ineffective immediate : Prop) :=
  hasIncumbent ∧ ineffective ∧ immediate
def substituteRoute (hasIncumbent authorityElsewhere harm : Prop) :=
  ¬hasIncumbent ∧ ¬authorityElsewhere ∧ harm

--@ 40604 40621 40639 | 司法任命在位但无效履职时，特别替代路线与要求职位空缺的临时路线不能同一时点兼具 | 三类司法任命分别适用，同一职位，事由及适当动议另核，特别任命暂时中止原权力
theorem specialNotTemporary (incumbent bad urgent other harm : Prop)
    (h : specialRoute incumbent bad urgent) : ¬substituteRoute incumbent other harm := by
  exact fun s => s.1 h.1

def discharge (approved otherConditions : Prop) := approved ∧ otherConditions
def terminated (died courtOrder : Prop) := died ∨ courtOrder

--@ 40645 40657 | 本人死亡即可终止管理而未必解除账务责任，最终账目获批后还须符合其余解除条件 | §5-429(d)(e)(h)(i)及418，终止不当然等于免责终局判令，欺诈或明显错误另核
theorem endBeforeDischarge (approved conditions : Prop) :
    terminated True False ∧ ¬discharge approved conditions ↔ ¬approved ∨ ¬conditions := by
  unfold terminated discharge; grind

def aggregateFunds (guardianHasFunds namedConservator : Prop) (months : Nat) :=
  (guardianHasFunds ∧ namedConservator) → months≤3

--@ 40609 40622 | 财产管理人已任命且有待保存余款时，按年提交监护报告无法替代至少逐季转款 | §5-209(b)(5)(6)经309(a)引入，假定每季初新余款及整季周期，年报期不含首次报告
theorem remittance (months : Nat) (h : 3<months) (k : months≤12) :
    months≤12 ∧ ¬aggregateFunds True True months := by
  simp [aggregateFunds,k]; omega

--@ 40644 40635 | 十四岁起应向本人提供财产清册副本，即便未有作明智选择能力而不能凭本人提名取得该顺位 | §5-417(a)、409(a)(3)，仅比较两项门槛
theorem inventoryCopy (age : Nat) (capacity : Prop) :
    14≤age ∧ ¬ preference age capacity ↔ 14≤age ∧ ¬capacity := by
  unfold preference; grind

end MA.Guardian47.Guardian
#print axioms MA.Guardian47.Guardian.annualLimit
#print axioms MA.Guardian47.Guardian.pending
#print axioms MA.Guardian47.Guardian.carry
#print axioms MA.Guardian47.Guardian.coParent
#print axioms MA.Guardian47.Guardian.withheld
#print axioms MA.Guardian47.Guardian.differentClocks
#print axioms MA.Guardian47.Guardian.longerTerm
#print axioms MA.Guardian47.Guardian.juvenile
#print axioms MA.Guardian47.Guardian.counselApart
#print axioms MA.Guardian47.Guardian.veto
#print axioms MA.Guardian47.Guardian.firstEvent
#print axioms MA.Guardian47.Guardian.priorConfirmation
#print axioms MA.Guardian47.Guardian.objectionClock
#print axioms MA.Guardian47.Guardian.ownPetition
#print axioms MA.Guardian47.Guardian.temporaryOnly
#print axioms MA.Guardian47.Guardian.secondSeven
#print axioms MA.Guardian47.Guardian.caretaker
#print axioms MA.Guardian47.Guardian.resignation
#print axioms MA.Guardian47.Guardian.certificateDelay
#print axioms MA.Guardian47.Guardian.clinicalClock
#print axioms MA.Guardian47.Guardian.postponed
#print axioms MA.Guardian47.Guardian.lookback
#print axioms MA.Guardian47.Guardian.citationNeeded
#print axioms MA.Guardian47.Guardian.cumulativeNotice
#print axioms MA.Guardian47.Guardian.detentionOnly
#print axioms MA.Guardian47.Guardian.singleDeal
#print axioms MA.Guardian47.Guardian.leastRestrictive
#print axioms MA.Guardian47.Guardian.competing
#print axioms MA.Guardian47.Guardian.listNotPriority
#print axioms MA.Guardian47.Guardian.paidNominee
#print axioms MA.Guardian47.Guardian.suretySplit
#print axioms MA.Guardian47.Guardian.bondFirst
#print axioms MA.Guardian47.Guardian.oldSurety
#print axioms MA.Guardian47.Guardian.remainingPenalty
#print axioms MA.Guardian47.Guardian.objection
#print axioms MA.Guardian47.Guardian.assistedLiving
#print axioms MA.Guardian47.Guardian.substituted
#print axioms MA.Guardian47.Guardian.mandatory
#print axioms MA.Guardian47.Guardian.review
#print axioms MA.Guardian47.Guardian.inventoryGap
#print axioms MA.Guardian47.Guardian.stagger
#print axioms MA.Guardian47.Guardian.feeApproval
#print axioms MA.Guardian47.Guardian.repay
#print axioms MA.Guardian47.Guardian.reviewOfficer
#print axioms MA.Guardian47.Guardian.impeached
#print axioms MA.Guardian47.Guardian.assetScope
#print axioms MA.Guardian47.Guardian.letterControl
#print axioms MA.Guardian47.Guardian.spouseSale
#print axioms MA.Guardian47.Guardian.supervise
#print axioms MA.Guardian47.Guardian.plan
#print axioms MA.Guardian47.Guardian.giftRoom
#print axioms MA.Guardian47.Guardian.extraGift
#print axioms MA.Guardian47.Guardian.trustTail
#print axioms MA.Guardian47.Guardian.postmortem
#print axioms MA.Guardian47.Guardian.finalAccount
#print axioms MA.Guardian47.Guardian.leave
#print axioms MA.Guardian47.Guardian.noFault
#print axioms MA.Guardian47.Guardian.payNotFile
#print axioms MA.Guardian47.Guardian.expiration
#print axioms MA.Guardian47.Guardian.knowledge
#print axioms MA.Guardian47.Guardian.recording
#print axioms MA.Guardian47.Guardian.refusal
#print axioms MA.Guardian47.Guardian.religion
#print axioms MA.Guardian47.Guardian.backEffect
#print axioms MA.Guardian47.Guardian.specialNotTemporary
#print axioms MA.Guardian47.Guardian.endBeforeDischarge
#print axioms MA.Guardian47.Guardian.remittance
#print axioms MA.Guardian47.Guardian.inventoryCopy
