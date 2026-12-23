import Std
namespace MA.Estate42.Administration
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1001
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1003
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1004
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1005
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1006
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-103
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-104
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-108
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-109
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1201
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1202
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1203
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1204
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-302
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-304
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-307
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-311
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-501
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-502
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-503
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-504
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-505
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-601
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-603
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-604
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-605
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-607
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-608
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-609
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-610
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-611
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-612
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-613
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-614
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-615
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-617
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-618
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-701
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-702
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-706
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-707
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-709
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-712
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-713
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-714
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-716
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-717
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-718
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-719
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-720
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-802
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-803
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-804
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-805
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-806
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-807
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-808
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-809
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-810
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-811
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-812
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-813
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-814
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-815
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-816
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-901
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-902
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-903
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-904
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-906
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-907
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-908
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-909
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-912
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-914
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-917

/- Time coordinates are months unless identified as days or years. An
   externally determined deadline does not decide service or tolling. -/
def contestEnd (death informal : Nat) := max (death+36) (informal+12)
def recoveryBar (death distribution : Nat) := max (death+36) (distribution+12)

--@ 40466 | 死后超过二十四个月才非正式认证时，争议期限才会晚于死亡后三年 | §108(3) 限争议非正式遗嘱并成功时申请优先任命，月序同日，非失踪等例外
theorem contestExtension (d i : Nat) :
    d+36 < contestEnd d i ↔ d+24 < i := by
  unfold contestEnd
  omega

--@ 40457 40466 | 非正式认证及分配均在死亡两年后时，非债权继受人的不当分配追索界点与争议界点之差等于两事件间隔 | §§108(3)、1006 无欺诈、既判或其他阻却，分配不早于认证，分别比较时点
theorem parallelPeriods (d i x : Nat) (h : d+24 ≤ i) (k : i ≤ x) :
    recoveryBar d x-contestEnd d i=x-i := by
  unfold recoveryBar contestEnd
  omega

--@ 40455 40457 | 死后三十个月分配时一般继承人追索至第四十二月界点，死者债权人不得套用同一较晚界点 | §§1004、1006 无欺诈、既判及另行例外，债权人特别一年阻却
theorem differentClaimants (d : Nat) :
    recoveryBar d (d+30)=d+42 ∧ d+12<d+30 := by
  unfold recoveryBar
  omega

def causeDeadline (death ordinary : Nat) := max ordinary (death+4)
def waived (insolvent consent : Prop) := ¬insolvent ∧ consent

--@ 40467 40550 | 死者享有的存续诉权原余两个月时延到四个月，资不抵债遗产即使全体同意也不满足放弃时效抗辩的权限 | §§109、802 区分遗产主动诉权和他人请求，无中止，死亡时主动诉权尚存
theorem incomingOutgoing (d : Nat) :
    causeDeadline d (d+2)=d+4 ∧ ¬waived True True := by
  simp [causeDeadline, waived]

def unprobatedEvidence (prior possess nobody : Prop) := ¬prior ∧ (possess ∨ nobody)
def proofOfTitle (ownership death relationship : Prop) := ownership ∧ death ∧ relationship

--@ 40460 40565 | 无遗产管理且无既往程序时，未认证遗嘱的占有例外可以满足，但法定继承人仍缺亲属证据 | §§102、901 假定遗嘱有效签署未撤销、占有符合条款，排除§1201，分别比较证据路径
theorem titleEvidence :
    unprobatedEvidence False True False ∧ ¬proofOfTitle True True False := by
  simp [unprobatedEvidence, proofOfTitle]

def ordinaryClaim (death filed completed : Nat) (hand accepted register : Prop) :=
  filed ≤ death+12 ∧ completed < death+12 ∧ (hand ∨ accepted ∨ register)
def insuranceRoute (death accrual filed : Nat) :=
  death+12 < filed ∧ filed ≤ accrual+36

--@ 40551 40552 | 一年内起诉并不替代期限届满前送达、接受送达或登记通知，其他追加期限也要独立核该步骤 | §§803(a)、804(1) 普通债权，双方期满点假设相同，未涉既有待决案件
theorem filedNotEnough (d : Nat) :
    ¬ordinaryClaim d (d+10) (d+12) True False False ∧
    ordinaryClaim d (d+10) (d+11) False False True := by
  simp [ordinaryClaim]

--@ 40551 | 人身伤亡保险路径存在死亡一年后且发生后三年内的起诉时点，当且仅当发生后三年晚于死亡一年 | §803(d)(2) 同日月序，限保险或保证金，不从一般遗产执行，诉讼及送达另核
theorem injuryInterval (d accrue : Nat) :
    (∃ f, insuranceRoute d accrue f) ↔ d+12 < accrue+36 := by
  constructor
  · rintro ⟨f,h,k⟩
    omega
  · intro h
    exact ⟨accrue+36,h,by omega⟩

--@ 40551 | 死亡时诉因已经发生满两年，保险例外不再提供晚于一年界点的月份 | §803(d)(2) 无中止，严格晚于一年
theorem earlierInjury (d a f : Nat) (h : a+24 ≤ d) :
    ¬insuranceRoute d a f := by
  unfold insuranceRoute
  omega

def requiresAppointment (security deficiency : Prop) := ¬security ∨ deficiency
def exceptionToLevyBar (security appropriate : Prop) := security ∧ appropriate

--@ 40462 40551 40560 | 适格担保物执行可独立于通常任命和一般判决查封限制，追不足额则重新遇到任命条件 | §§104、803(d)(1)、812 限直接担保物执行，不据此核定追偿额
theorem deficiencySeparate :
    ¬requiresAppointment True False ∧ requiresAppointment True True ∧
    exceptionToLevyBar True True ∧ ¬exceptionToLevyBar False True := by
  simp [requiresAppointment, exceptionToLevyBar]

def specialStay (appointed substituted : Prop) := ¬(appointed ∧ substituted)
def preserved (served timely : Prop) := served ∧ timely

--@ 40522 40552 | 已向原代表及时送达可保全既有地位，但针对特别代表诉讼在普通代表任命后仍须替换被告才解除本项中止 | §§613、804(3) 原代表离任，继任者已任命且具备资格，其他程序另计
theorem substitutionMatters (replaced : Prop) :
    preserved True True ∧ (specialStay True replaced ↔ ¬replaced) := by
  simp [preserved, specialStay]

def safePayment (death paid notice : Nat) (warning : Prop) :=
  ¬warning ∧ death+6 < paid ∧ paid < notice

--@ 40551 40555 | 第七月给付可早于一年债权期满而仍通过特定保护条件 | §§803(a)、807(c) 六月内无足以申报资不抵债的通知，清偿应付债务，另一债权第八月通知
theorem beforeClaimBar (d : Nat) :
    safePayment d (d+7) (d+8) False ∧ d+7<d+12 ∧
    ¬safePayment d (d+6) (d+8) False := by
  simp [safePayment]

def lateRecovery (assets paid demand : Nat) := min (assets-paid) demand

--@ 40555 | 合格早付后余额不足时，后到单一需求不能收回的部分等于总需求超过原资产的差额 | §807(e) 符合(c)、无其他请求、已付不超原资产，未评价其他责任
theorem shortfall (e paid demand : Nat) (h : paid≤e) :
    demand - lateRecovery e paid demand = paid+demand-e := by
  unfold lateRecovery
  omega

def unsecured (assets reserve admin funeral federal medical state assistance : Nat) :=
  assets-reserve-admin-funeral-federal-medical-state-assistance
def tier (cash higher demand : Nat) := min demand (cash-higher)

--@ 40553 40555 | 先预留家庭及未决请求等，再按六级优先项目支付后，普通债权可用资金为正恰需资产严格超过其合计 | §§805、807(a) 不足清偿全部，预留与已知项目不重复，不含其他独立担保
theorem seventhTier (e r a f u m s h : Nat) :
    0<unsecured e r a f u m s h ↔ r+a+f+u+m+s+h<e := by
  unfold unsecured
  omega

--@ 40553 | 支付管理费和合理丧葬费后的联邦优先债务未获足额时，末次疾病医疗层已无余额 | §805(a) 仅同一可分池，预留已扣
theorem federalBeforeMedical (cash a f federal m : Nat)
    (short : tier cash (a+f) federal < federal) :
    tier cash (a+f+federal) m=0 := by
  unfold tier at *
  omega

def sameTreatment (established certainBefore : Prop) := established ∧ certainBefore
def compromise (presented best : Prop) := presented ∧ best

--@ 40553 40558 40561 | 或有请求已提出且和解有利时，即便尚未确定，仍可通过和解门槛，不因此取得同级现到期支付待遇 | §§805(b)、810、813 只比较同级支付与和解路径，非禁止未来安排
theorem contingentSettlement :
    compromise True True ∧ ¬sameTreatment True False ∧ sameTreatment True True := by
  simp [compromise, sameTreatment]

def securedBase (allowed value : Nat) (surrender : Bool) :=
  if surrender then allowed else allowed-value

--@ 40557 | 交出担保与保留后依法估价两种付款基础的差额最多为已核准债权额 | §809 不计利息，非负给付截断，排除其他法律限制
theorem surrenderDelta (a v : Nat) :
    securedBase a v true - securedBase a v false=min a v := by
  simp [securedBase]
  omega

def netJudgment (claim counter : Nat) := (claim-counter,counter-claim)

--@ 40559 | 法院抵销后债权人受偿和反向判决不可能同时为正，净差守恒 | §811 两额同尺度，均已确定，允许不同交易
theorem counterBalance (c k : Nat) :
    let pair := netJudgment c k
    (pair.1=0 ∨ pair.2=0) ∧ pair.1+k=pair.2+c := by
  simp only [netJudgment]
  omega

--@ 40557 40559 | 若先经法院抵销确定核准额再对未交担保扣值，付款基数正好是原额扣去两项合计后的非负余额 | §§809、811 仅假定已按此顺序且担保价值未提前抵扣，无双扣
theorem noDoubleRecovery (c k v : Nat) :
    securedBase (netJudgment c k).1 v false=c-(k+v) := by
  simp [securedBase, netJudgment, Nat.sub_sub]

def encumberedAction (secured best : Prop) := secured ∧ best

--@ 40561 40562 | 普通和解路径要求已提出，但为遗产利益处置担保财产不以持有人提出请求为先决 | §§813、814 担保有效，不推导受领份额自动增加
theorem securityUnpresented :
    ¬compromise False True ∧ encumberedAction True True := by
  simp [compromise, encumberedAction]

--@ 40563 | 异地专享担保利益先从债权扣除后按相同比例受偿，同额原债权的本地两笔给付之比可变为一比二 | §815(b) 原额各一百，甲异地已获五十利益，预留后池九十，无其他给付
theorem interstateDividends (x y : Nat) (pool : x+y=90)
    (ratio : 100*x=(100-50)*y) : x=30 ∧ y=60 := by omega

def passHome (willing localLaw unaware order : Prop) :=
  willing ∧ ¬localLaw ∧ ¬unaware ∧ ¬order

--@ 40564 40452 | 非居民住所地代表虽愿接收，正式结案法院另有命令时仍不能套用默认移交 | §816(3) 命令已在§1001适格程序作出，其余例外排除
theorem finalDirection (order : Prop) :
    passHome True False False order ↔ ¬order := by
  simp [passHome]

def specificCut (need intestate residual general specific : Nat) :=
  min specific (need-intestate-residual-general)

--@ 40566 | 特定遗赠有正扣减恰需特定项非零且待扣额超过法定、剩余和一般三层合计 | §902(a) 无另定、计划落空或配偶选择例外，非优先遗赠物已售场景
theorem lastClass (n i r g s : Nat) :
    0<specificCut n i r g s ↔ 0<s ∧ i+r+g<n := by
  unfold specificCut
  omega

--@ 40566 | 一般遗赠指定特定基金承担，特定层与一般层切分合计等于原额，基金充足时一般层为零 | §902(a) 基金价值已确定，排除(b)
theorem chargedFund (gift fund : Nat) :
    min gift fund + (gift-fund) = gift ∧ (gift-fund=0 ↔ gift≤fund) := by omega

--@ 40566 | 同一层两个原额一比三的遗赠合计减四十，较小者减十、较大者减三十 | §902(a) 合计原额足够，无优先于同层者
theorem withinClass (x y : Nat) (h : x+y=40) (k : 3*x=y) :
    x=10 ∧ y=30 := by omega

def retainedShare (gross face present : Nat) (due : Bool) :=
  gross-(if due then face else present)

--@ 40567 | 继承人非或有负债未到期时按现值抵扣，若份额足额则比扣面额保留更多且差恰等于折价 | §903 现值严格较低，抗辩已处理
theorem discountedRetainer (g face pv : Nat) (h : face≤g) (p : pv<face) :
    retainedShare g face pv false - retainedShare g face pv true=face-pv ∧
    retainedShare g face pv true < retainedShare g face pv false := by
  simp [retainedShare]
  omega

def legacyStart (death : Nat) := death+12

--@ 40551 40554 40568 | 一般金钱遗赠默认起息点为一年普通债权期限届满，早于此的已判普通债权可更早起息 | §§803(a)、806(b)、904 无合同、判决或文书另定，未计算实际利率
theorem differentInterestDates (d j : Nat) (h : d≤j) (k : j<d+12) :
    0 < legacyStart d-j ∧ legacyStart d-j≤12 := by
  unfold legacyStart
  omega

def objection (proposal receipt : Nat) (written waivedEarlier : Prop) :=
  written ∧ ¬waivedEarlier ∧ receipt ≤ proposal+30

--@ 40570 | 第二十九天寄出的书面分配异议若两天后才到达仍过期，一天后到达则及时 | §906(b) 无事先书面放弃，合格方案已送，异议仅涉及种类或价值，按日
theorem receiptControls (p : Nat) :
    ¬objection p (p+29+2) True False ∧ objection p (p+29+1) True False := by
  simp [objection]

def successionEvidence (inKind deed cash : Prop) := (inKind ∧ deed) ∨ cash
def returnable (improper adjudicated estopped expired : Prop) :=
  improper ∧ ¬(adjudicated ∨ estopped ∨ expired)

--@ 40571 40572 40573 | 实物分配文书已收且可证明承继，仍可因不当分配进入返还路径 | §§907–909 文书由代表依法制作交付，无裁判、禁止反言及期限阻却
theorem evidenceNotImmunity :
    successionEvidence True True False ∧ returnable True False False False := by
  simp [successionEvidence, returnable]

def noLongerHeld (disposition income gain : Nat) := disposition+income+gain

--@ 40573 40457 | 不当分配物已售，未遭期间阻却时处分日价值之外仍须并计收益和所得 | §§909、1006 非欺诈继承人请求，时间在分配后十一个月，无其他阻却，收入与利得不重叠
theorem disposal (d x v i g : Nat) :
    x+11 < recoveryBar d x ∧ noLongerHeld v i g-v=i+g := by
  unfold recoveryBar noLongerHeld
  omega

def agreement (competent written allAffected : Prop) := competent ∧ written ∧ allAffected
def partialOrder (safe creditors notice : Prop) := safe ∧ creditors ∧ notice

--@ 40575 40580 | 全体受影响继受人书面同意改变份额不当然满足部分分配令对债权人的限制 | §§912、917 能力齐、无损及通知成立，债权人权利须另保留
theorem rightsReserved (protectedCreditors : Prop) :
    agreement True True True ∧ (partialOrder True protectedCreditors True ↔ protectedCreditors) := by
  simp [agreement, partialOrder]

--@ 40577 | 失踪后第五周年起可申请，推定分配采用第五周年而非更晚申请日 | §914(b) 按年，死亡未依§1-107前三项确定，未推定法院已准许
theorem absentee (lost filed : Nat) (h : lost+5<filed) :
    lost+5 ≤ filed ∧ filed-(lost+5)>0 := by omega

def petitionReady (appointment : Nat) (rep : Prop) (atMonth : Nat) :=
  rep ∨ appointment+12<atMonth
def entertain (claimsExpired validPetition : Prop) :=
  claimsExpired ∧ validPetition
def ordinaryClose (appointment filed : Nat) (expired supervised prohibited : Prop) :=
  appointment+6≤filed ∧ expired ∧ ¬supervised ∧ ¬prohibited

--@ 40452 40454 | 代表可早提正式结案申请仍受债权期满的审理限制，即使已达到宣誓结案的任命后六个月门槛 | §§1001、1003 非监督、无禁令，普通债权期尚未过
theorem petitionVsHearing (a : Nat) :
    petitionReady a True (a+6) ∧ ¬entertain False (petitionReady a True (a+6)) ∧
    ¬ordinaryClose a (a+6) False False False := by
  simp [petitionReady, entertain, ordinaryClose]

--@ 40454 40551 | 普通一年债权期与任命后半年双重下限，两者较晚者取决于任命是否晚于死亡半年 | §§803(a)、1003 同日月序，只计算下限，其他结案确认另核
theorem filingFloor (d a : Nat) :
    max (d+12) (a+6)=a+6 ↔ d+6 ≤ a := by omega

def fiduciaryWindow (file nowMonth : Nat) (special : Prop) :=
  nowMonth ≤ file+6 ∨ special

--@ 40454 40456 | 宣誓结案后第七月普通受信义务诉已过半年，尚未到一年无待决的异议界点，欺诈等仍例外 | §§1003(b)、1005 无此前裁判、声明保留或其他期限，区分两个程序
theorem sixVsTwelve (f : Nat) :
    ¬fiduciaryWindow f (f+7) False ∧ f+7 < f+12 ∧ fiduciaryWindow f (f+7) True := by
  simp [fiduciaryWindow]

def voluntary (days other : Nat) (localLaw personal petition : Prop) :=
  30<days ∧ other≤25000 ∧ localLaw ∧ personal ∧ ¬petition
def summaryEstate (gross liens allowance exempt admin funeral medical : Nat) :=
  gross-liens ≤ allowance+exempt+admin+funeral+medical

--@ 40471 40473 | 一辆自有汽车另加二万五动产可过自愿管理数值门槛，净值高于列举开支合计仍不过简易分配条件 | §§1201、1203 三十一日、麻州住所、无任命申请，仅车一万及另项，无负担
theorem carOutsideCap :
    voluntary 31 25000 True True False ∧
    ¬summaryEstate 35000 0 10000 10000 1000 3000 2000 := by
  simp [voluntary, summaryEstate]

--@ 40471 40473 | 简易分配按扣负担后净值，三万非车辆动产减负担一万可恰到开支和，仍超自愿管理金额 | §§1201、1203 按申报动产总价、无车辆，列明开支均合理合格
theorem converseSmallEstate :
    summaryEstate 30000 10000 5000 10000 1000 3000 1000 ∧
    ¬voluntary 31 30000 True True False := by
  simp [voluntary, summaryEstate]

def summaryClose (distributed verified supervision bar : Prop) :=
  distributed ∧ verified ∧ ¬supervision ∧ ¬bar

--@ 40454 40473 40474 | 简易分配完成并满足声明要求后可在任命后三个月走特别结案，普通结案仍未满六个月 | §§1003、1203、1204 假定债权期已过，未监督且无禁令，费用刚覆盖净额
theorem summaryEarlier (a : Nat) :
    summaryEstate 10000 0 0 9000 1000 0 0 ∧ summaryClose True True False False ∧
    ¬ordinaryClose a (a+3) True False False := by
  simp [summaryEstate, summaryClose, ordinaryClose]

def affidavitRoles (lawfulPayment superior representative : Prop) :=
  (lawfulPayment, superior ∨ representative)

--@ 40471 40472 | 依法按声明交付的付款人免于追查用途，不能据此排除受领人对优先权利人责任 | §§1201、1202 假定合格声明及依法交付，优先权利人独立确定
theorem releaseIsPersonal (betterRight : Prop) :
    let roles := affidavitRoles (voluntary 31 1000 True True False) betterRight False
    roles.1 ∧ (roles.2 ↔ betterRight) := by
  simp [voluntary, affidavitRoles]

def qualified (accepted bond : Prop) := accepted ∧ bond
def adminPower (appointed ready letters : Prop) := appointed ∧ ready ∧ letters
def sureties (willWaiver allWaive bank court : Prop) :=
  ¬(willWaiver ∨ allWaive ∨ bank ∨ court)

--@ 40461 40510 40512 | 遗嘱免保证人不能以此代替任命接受、提交保证书和获发委任书 | §§103、601、603(a) 一般本州任命，无另行要求、非银行，不适用第四篇
theorem bondVsSurety :
    ¬sureties True False False False ∧ ¬adminPower True (qualified True False) False ∧
    adminPower True (qualified True True) True := by
  simp [sureties, adminPower, qualified]

def amountBond (personal blocked : Nat) := personal-blocked
def demand (interest claim : Nat) := 5000<interest ∨ 5000<claim

--@ 40513 40514 | 受控存款获准降低保证书金额至五千不改变另一个五千零一债权人的请求资格 | §§604、605 无预定金额，法院准足额扣减，书面及通知另核
theorem separateThresholds :
    amountBond 12000 7000=5000 ∧ demand 0 5001 ∧ ¬demand 5000 5000 := by
  simp [amountBond, demand]

--@ 40514 40516 | 同日触发的临时限制听证安排十日界点早于保证人补足三十日界点二十日 | §§605、607 无另约、要求未消灭，未自动推定免职
theorem overlappingDeadlines (n : Nat) :
    n+10<n+30 ∧ n+30-(n+10)=20 := by omega

def interimCare (appointed ready : Prop) := ¬(appointed ∧ ready)

def resignation (notice filed : Nat) (appointed ready delivered : Prop) :=
  notice+15≤filed ∧ appointed ∧ ready ∧ delivered

--@ 40518 40519 | 继任人任命且合格可终止前代表死亡后的临时保护阶段，辞职无人及时申请分支另需移交 | §§609、610 两个场景，通知满十五天、书面提交、无人按通知期申请
theorem handover (d : Nat) (delivered : Prop) :
    ¬interimCare True True ∧ (resignation d (d+15) True True delivered ↔ delivered) := by
  simp [resignation, interimCare]

def specialTerm (initial extension : Nat) (extraordinary goodCause : Prop) :=
  (initial≤90 ∨ extraordinary) ∧ extension≤90 ∧ (0<extension → goodCause)

--@ 40526 40527 | 正常特别任命加一次延长最多一百八十日，普通代表若更早任命还会截短 | §§617、618 无非常情形，延长获准，无其他提前终止，日期相对起点
theorem earlyGeneral (i e g : Nat) (h : specialTerm i e False True) :
    min (i+e) g ≤ 180 ∧ min (i+e) g ≤ g := by
  simp [specialTerm] at h
  omega

--@ 40526 | 初次任命的非常情形例外不把一次延长上限也提高 | §617(a) 有充分延长理由，法院独立决定
theorem extraordinaryInitial :
    specialTerm 100 90 True True ∧ ¬specialTerm 90 100 True True := by
  simp [specialTerm]

def informalOrder (days : Nat) (resident domiciliary choosesMA : Prop) :=
  7≤days ∧ (resident ∨ domiciliary ∨ choosesMA ∨ 30≤days)

--@ 40481 40486 | 非居民无例外，死亡满七日但未满三十日可过非正式认证时限而仍不能过普通任命时限 | §§302、307 必需认定等另满足，非特别代表
theorem waitingGap (days : Nat) :
    (7≤days ∧ ¬informalOrder days False False False) ↔ 7≤days ∧ days<30 := by
  simp [informalOrder]
  omega

--@ 40486 | 住所地代表亲自申请可免三十日延迟，不能免除七日下限 | §307 无其他障碍
theorem foreignPetitioner :
    informalOrder 7 False True False ∧ ¬informalOrder 6 False True False := by
  simp [informalOrder]

def declineProbate (series codicils revokes : Prop) := series ∧ ¬codicils ∧ ¬revokes
def declineAppointment (possible relevant filed : Prop) := possible ∧ relevant ∧ ¬filed

--@ 40483 40490 | 遗嘱附补遗不触发多文书拒绝条款；另有可能未撤销且未提交的相关遗嘱足以阻却非正式任命 | §§304、311 两个不同案卷的拒绝条件，非正式路径
theorem codicilVsMissing :
    ¬declineProbate True True False ∧ declineAppointment True True False := by
  simp [declineProbate, declineAppointment]

def mustSupervise (directed changed unnecessary : Prop) :=
  directed ∧ ¬(changed ∧ unnecessary)
def mayDistribute (supervised priorOrder : Prop) := ¬supervised ∨ priorOrder

--@ 40505 40506 40508 | 遗嘱要求监督时仅情况变化而未认定无必要，监督指令仍适用，通常代表权限不能代替事前分配令 | §§501、502(1)、504 已通知，监督按要求裁定，无其他命令
theorem necessarySupervision :
    mustSupervise True True False ∧ ¬mayDistribute True False := by
  simp [mustSupervise, mayDistribute]

def pendingAdministration (pending notified otherRestriction : Prop) :=
  (pending, pending ∧ notified, otherRestriction)

--@ 40507 | 监督申请待决已使非正式申请暂停，已任代表收到通知前本条的分配禁止尚未触发，其他权限不自动冻结 | §503(a)(c) 未有独立限制命令
theorem stayBeforeNotice :
    (pendingAdministration True False False).1 ∧
    ¬(pendingAdministration True False False).2.1 ∧
    ¬(pendingAdministration True True False).2.2 := by
  simp [pendingAdministration]

--@ 40508 40509 40452 | 监督期间中间部分分配令可以满足事前命令关卡，不必等到正式终结可以审理时 | §§504、505、1001 假定适格申请、命令已经取得，债权期限尚未过，不裁定是否应当准许
theorem interimNotFinal :
    mayDistribute True True ∧ ¬entertain False (petitionReady 0 True 2) := by
  simp [mayDistribute, entertain, petitionReady]

def ordinaryPossession (tangible necessary : Prop) := ¬tangible ∨ necessary
def latePossession (ordinary confirmTitle : Prop) := ordinary ∧ confirmTitle

--@ 40466 40536 | 死后三年内无程序的迟延任命特殊路径，仅一般管理需要而非确认继受人产权不足以取得占有 | §§108(4)、709(a) 有形财产，遗嘱无相反条款，仅比较两种任命
theorem limitedPossession :
    ordinaryPossession True True ∧ ¬latePossession (ordinaryPossession True True) False := by
  simp [ordinaryPossession, latePossession]

def protectedThirdParty (goodFaith assists value : Prop) :=
  goodFaith ∧ (assists ∨ value)
def fiduciaryLoss (improper breach loss : Prop) := improper ∧ breach ∧ loss

--@ 40539 40541 | 善意有偿交易人可获保护，代表违反受信义务造成损失仍可能另负责任 | §§712、714 无已知限制、无背书限制、无利益冲突例外
theorem twoSidedConsequences :
    protectedThirdParty True False True ∧ fiduciaryLoss True True True := by
  simp [protectedThirdParty, fiduciaryLoss]

def voidable (conflict consent authority court : Prop) :=
  conflict ∧ ¬consent ∧ ¬authority ∧ ¬court

--@ 40540 | 充分披露后只有一位利害关系人同意，不消除另一人的可撤销路径 | §713 实质冲突，无遗嘱或合同明示授权，无通知后法院批准
theorem personalConsent :
    ¬voidable True True False False ∧ voidable True False False False := by
  simp [voidable]

def requireJoint (count : Nat) (receipt urgent cannotReach delegated : Prop) :=
  2≤count ∧ ¬(receipt ∨ (urgent ∧ cannotReach) ∨ delegated)

--@ 40544 40545 | 三人共同任职离任一人后仍须其余两人协同，减至一人时不再触发多人规则 | §§717、718 无遗嘱另定，无收讫、紧急、委托例外
theorem remainingPair :
    requireJoint (3-1) False False False False ∧
    ¬requireJoint (3-2) False False False False := by
  simp [requireJoint]

--@ 40544 | 仅情况紧急不够，须在合理时间内不易取得一致才解除本项共同限制 | §717 保护遗产所需，无收款或授权路径
theorem emergencyConcurrence (unavailable : Prop) :
    ¬requireJoint 2 False True unavailable False ↔ unavailable := by
  simp [requireJoint]

def successorPower (ordinary personal : Prop) := ordinary ∧ ¬personal
def valuationDate (death appointment : Nat) (successor : Bool) :=
  if successor then appointment else death

--@ 40522 40543 | 继任者一般延续前任权限，不包括遗嘱明定专属于指定执行人的权限 | §§613、716 合格继任，无另行裁令
theorem personalException (personal : Prop) :
    successorPower True personal ↔ ¬personal := by simp [successorPower]

--@ 40533 40534 | 继任者清单仍须三个月内准备，估值基期改为其任命日，单靠死亡日估价不对应新基期 | §§706、707 当月日对齐，原代表估价有合理疑问且可聘无利害专业人员
theorem inventoryDates (d a b : Nat) (h : d≤a) (k : a<b) :
    valuationDate d a false < valuationDate d b true ∧ (b+3)-(a+3)=b-a := by
  simp [valuationDate]
  omega

def specialCandidate (suitable necessary hearing notice urgent : Prop) :=
  suitable ∧ necessary ∧ hearing ∧ (notice ∨ urgent)

--@ 40523 40524 | 紧急情形可以无通知，不能以此替代特别代表适格要求 | §§614、615 适格申请、必要性及听证均假定成立
theorem emergencyNotice (suitable : Prop) :
    specialCandidate suitable True True False True ↔ suitable := by
  simp [specialCandidate]

def defenseCosts (appointed nominated goodFaith necessary : Prop) :=
  (appointed ∨ nominated) ∧ goodFaith ∧ necessary

--@ 40546 40547 | 仅获提名者也可在败诉时满足善意诉讼必要费用路径 | §§719、720 限提名人善意实际发生合理必要诉费，不核定任职报酬
theorem nomineeExpenses (good : Prop) :
    defenseCosts False True good True ↔ good := by simp [defenseCosts]

def liabilityTrigger (early secured negligent deprivation : Prop) :=
  (early ∧ ¬secured) ∨ (negligent ∧ deprivation)

--@ 40555 | 提前付款已索取足额返还担保也不能排除过失剥夺优先顺位这一独立触发项 | §807(g) 排除(c)至(f)，另一已核准请求确受损，过失成立，未合并故意分支
theorem refundSecurity (lostPriority : Prop) :
    liabilityTrigger True True True lostPriority ↔ lostPriority := by
  simp [liabilityTrigger]

def personalFault (tort personal : Prop) := tort ∧ personal
def estateSuit (tort contract obligation : Prop) := tort ∨ contract ∨ obligation

--@ 40556 | 管理过程侵权无代表个人过错时，个人责任必要条件不成立，仍可对代表以受信身份提起遗产请求 | §808(b)(c) 只比较可主张路径，不判遗产实体责任
theorem separateCapacities :
    ¬personalFault True False ∧ estateSuit True False False := by
  simp [personalFault, estateSuit]

def earlierActs (appointed beneficial ratified proper : Prop) :=
  (appointed ∧ beneficial) ∨ (ratified ∧ proper)
def mistakenLetters (goodFaith beforeNotice : Prop) := goodFaith ∧ beforeNotice

--@ 40528 40529 | 最终获任者事前有益行为可追溯，误发第二份委任书者即使善意，已知首次委任后仍不满足特别保护 | §§701、702 两个独立场景，首次委任未终止，未主张其他行为必无效
theorem separateTimingProtections :
    earlierActs True True False False ∧ ¬mistakenLetters True False := by
  simp [earlierActs, mistakenLetters]

def officeEnded (contraryOrder replaced : Prop) := contraryOrder ∨ replaced
def canRepresent (ended : Prop) := ¬ended

--@ 40517 40521 | 事后认证遗嘱本身不自动终止任命，依新依据任命合格者后原代表诉讼代理权终止 | §§608、612 无其他命令，原权限可能被缩减，既有责任不因此消灭
theorem replacementEndsAuthority :
    canRepresent (officeEnded False False) ∧ ¬canRepresent (officeEnded False True) := by
  simp [canRepresent, officeEnded]

--@ 40514 40520 | 书面要求保证人后持续不提供超过三十日形成免职事由，不能把未届满时已可能提出的其他事由混同 | §§605、611 已有效通知且要求持续，第二事由为无视法院命令，其他事由排除，免职仍需程序
theorem independentGround (received : Nat) (disobedience : Prop) :
    ((received+30<received+29 ∨ disobedience) ↔ disobedience) ∧
    (received+30<received+31 ∨ disobedience) := by
  simp

--@ 40553 40555 40566 | 预留及管理费耗尽现金时，若另有待由剩余遗产承担的短缺且超过前三层，正额特定遗赠必受减 | §§805、807、902 其他优先项目为零，独立给定短缺等于管理费及预留超过已有现金之数，遗赠为另外可变现来源，不重复计入
theorem cashGapAbatement (cash reserve costs i r g s : Nat) (p : 0<s)
    (gap : cash+i+r+g<reserve+costs) :
    unsecured cash reserve costs 0 0 0 0 0 = 0 ∧
    0 < specificCut (reserve+costs-cash) i r g s := by
  unfold unsecured specificCut
  omega

end MA.Estate42.Administration
#print axioms MA.Estate42.Administration.contestExtension
#print axioms MA.Estate42.Administration.parallelPeriods
#print axioms MA.Estate42.Administration.differentClaimants
#print axioms MA.Estate42.Administration.incomingOutgoing
#print axioms MA.Estate42.Administration.titleEvidence
#print axioms MA.Estate42.Administration.filedNotEnough
#print axioms MA.Estate42.Administration.injuryInterval
#print axioms MA.Estate42.Administration.earlierInjury
#print axioms MA.Estate42.Administration.deficiencySeparate
#print axioms MA.Estate42.Administration.substitutionMatters
#print axioms MA.Estate42.Administration.beforeClaimBar
#print axioms MA.Estate42.Administration.shortfall
#print axioms MA.Estate42.Administration.seventhTier
#print axioms MA.Estate42.Administration.federalBeforeMedical
#print axioms MA.Estate42.Administration.contingentSettlement
#print axioms MA.Estate42.Administration.surrenderDelta
#print axioms MA.Estate42.Administration.counterBalance
#print axioms MA.Estate42.Administration.noDoubleRecovery
#print axioms MA.Estate42.Administration.securityUnpresented
#print axioms MA.Estate42.Administration.interstateDividends
#print axioms MA.Estate42.Administration.finalDirection
#print axioms MA.Estate42.Administration.lastClass
#print axioms MA.Estate42.Administration.chargedFund
#print axioms MA.Estate42.Administration.withinClass
#print axioms MA.Estate42.Administration.discountedRetainer
#print axioms MA.Estate42.Administration.differentInterestDates
#print axioms MA.Estate42.Administration.receiptControls
#print axioms MA.Estate42.Administration.evidenceNotImmunity
#print axioms MA.Estate42.Administration.disposal
#print axioms MA.Estate42.Administration.rightsReserved
#print axioms MA.Estate42.Administration.absentee
#print axioms MA.Estate42.Administration.petitionVsHearing
#print axioms MA.Estate42.Administration.filingFloor
#print axioms MA.Estate42.Administration.sixVsTwelve
#print axioms MA.Estate42.Administration.carOutsideCap
#print axioms MA.Estate42.Administration.converseSmallEstate
#print axioms MA.Estate42.Administration.summaryEarlier
#print axioms MA.Estate42.Administration.releaseIsPersonal
#print axioms MA.Estate42.Administration.bondVsSurety
#print axioms MA.Estate42.Administration.separateThresholds
#print axioms MA.Estate42.Administration.overlappingDeadlines
#print axioms MA.Estate42.Administration.handover
#print axioms MA.Estate42.Administration.earlyGeneral
#print axioms MA.Estate42.Administration.extraordinaryInitial
#print axioms MA.Estate42.Administration.waitingGap
#print axioms MA.Estate42.Administration.foreignPetitioner
#print axioms MA.Estate42.Administration.codicilVsMissing
#print axioms MA.Estate42.Administration.necessarySupervision
#print axioms MA.Estate42.Administration.stayBeforeNotice
#print axioms MA.Estate42.Administration.interimNotFinal
#print axioms MA.Estate42.Administration.limitedPossession
#print axioms MA.Estate42.Administration.twoSidedConsequences
#print axioms MA.Estate42.Administration.personalConsent
#print axioms MA.Estate42.Administration.remainingPair
#print axioms MA.Estate42.Administration.emergencyConcurrence
#print axioms MA.Estate42.Administration.personalException
#print axioms MA.Estate42.Administration.inventoryDates
#print axioms MA.Estate42.Administration.emergencyNotice
#print axioms MA.Estate42.Administration.nomineeExpenses
#print axioms MA.Estate42.Administration.refundSecurity
#print axioms MA.Estate42.Administration.separateCapacities
#print axioms MA.Estate42.Administration.separateTimingProtections
#print axioms MA.Estate42.Administration.replacementEndsAuthority
#print axioms MA.Estate42.Administration.independentGround
#print axioms MA.Estate42.Administration.cashGapAbatement
