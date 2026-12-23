import Std
namespace MA.Deeds41.Conveyance
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section28A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section28B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section28C
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section63B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section6B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section6C
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section6D
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section17B1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section23C
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section23D
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter184/Section8A

/- Clock indices are measured from an external origin. Strict inequalities
   model acts before expiry. A gate is confined to the rule named in its tag. -/
def initialDeed (authority signed delivered : Prop) := authority ∧ signed ∧ delivered
def againstOutsider (excluded actual filed : Prop) := excluded ∨ actual ∨ filed

--@ 39891 39917 39928 | 有权人签署交付的书面完全所有权契据可满足形式，仍无法对抗无实际通知的普通第三人 | §§1、3、4 没有任何合格登记，非出让人或其继承及受遗人，非依法直接移转
theorem conveyanceVsOpposability :
    initialDeed True True True ∧ ¬againstOutsider False False False := by
  simp [initialDeed, againstOutsider]

def deedRecording (federal ack proof : Prop) := federal ∨ ack ∨ proof
def unsealedValid (otherwiseValid : Prop) (_sealed : Bool) := otherwiseValid

--@ 39902 39916 | 未加印本身不使契据无效，但普通契据既无承认也无适当签署证明证书仍不得登记 | §1A、29 联邦出让例外仅就§29
theorem sealVsCertificate :
    unsealedValid True false ∧ ¬deedRecording False False False ∧
      deedRecording True False False := by
  simp [unsealedValid, deedRecording]

def longLease (made starts term : Nat) := made+7 < starts+term
def leaseNotice (parties date description duration start renewals : Prop) :=
  parties ∧ date ∧ description ∧ duration ∧ start ∧ renewals

--@ 39928 | 七年租约若签订次年才起租已跨过从订约起算的七年门槛，替代通知不能漏续约权 | §4 同月日整年，非例外第三人，有续约权，未判断选择权是否计入期限
theorem deferredLease (m : Nat) :
    ¬longLease m m 7 ∧ longLease m (m+1) 7 ∧
    ¬leaseNotice True True True True True False := by
  simp [longLease, leaseNotice]

def conclusiveDelivery (proper value noNotice claiming : Prop) :=
  proper ∧ value ∧ noNotice ∧ claiming

--@ 39928 39939 | 已妥为证明且登记时，对价买受人的交付终局证据保护另要求无通知，登记对抗门槛本身不要求 | §§4、5 据此取得，未判其他证据或优先权
theorem noticeAsymmetry (clean : Prop) :
    againstOutsider False False True ∧ (conclusiveDelivery True True clean True ↔ clean) := by
  simp [againstOutsider, conclusiveDelivery]

--@ 39928 39943 | 表面绝对的契据已登记，另件解除条件未登记，对非双方例外人的效力可分离 | §§4、53 同一第三人无该解除条件的实际通知，不是解除文书制作者或继承受遗人
theorem unrecordedDefeasance (notice : Prop) :
    (againstOutsider False False True ∧ ¬againstOutsider False notice False) ↔ ¬notice := by
  simp [againstOutsider]

def formalRecital (price recited : Nat) (identity : Prop) := price=recited ∧ identity
def landReference (prior unchanged oldPlan currentPlan : Prop) :=
  prior ∨ unchanged ∨ oldPlan ∨ currentPlan

--@ 39956 39969 | 总价中含正额承接留置权，净额填写导致登记对价不足，即使载明不设新界已满足土地指引 | §§6、6A 未注册土地、特定货币对价，买受人信息齐，两缺项均不单独决定效力
theorem netIsNotPrice (cash lien : Nat) (h : 0<lien) :
    ¬formalRecital (cash+lien) cash True ∧ landReference False True False False := by
  simp [formalRecital, landReference, Nat.ne_of_gt h]

def mortgageAddress (natural residence post business mail : Prop) :=
  (natural ∧ residence ∧ post) ∨ (¬natural ∧ (business ∨ mail ∨ post))
def brokerData (brokerInfo originator originatorInfo : Prop) :=
  brokerInfo ∧ (originator → originatorInfo)

--@ 39971 39972 | 仅邮局地址足以满足机构抵押权人地址项，不能替代涉及经纪人的住宅抵押里适用的发起人资料 | §§6C、6D 经纪人字段齐、发起人适用，自然人另需住所
theorem separateEndorsements :
    mortgageAddress False False True False False ∧
    ¬mortgageAddress True False True False False ∧ ¬brokerData True True False := by
  simp [mortgageAddress, brokerData]

def recordIntact (otherDefect : Prop) (_margin _address _broker : Bool) := ¬otherDefect

--@ 39970 39971 39972 | 漏适用的街址边注、抵押权人地址及经纪资料不当然损害既有登记效力，抵押权人地址项仍是受理关卡 | §§6B至6D 已被登记且无其他瑕疵，不从事后效力推出可受理
theorem acceptedInError :
    recordIntact False false false false ∧ ¬mortgageAddress True False False False False := by
  simp [recordIntact, mortgageAddress]

def allBurdens (form shorthand : Prop) := form ∨ shorthand
def limitedBurdens (form shorthand made : Prop) := (form ∨ shorthand) ∧ made

--@ 39892 39893 39898 39899 | 抵押由前手设置时，标准保证契及保证简语均覆盖，标准有限保证契及有限简语均不按本人设负承担 | §§10、11、16、17 只比较交付时无负担条款，无排除，非抗辩义务
theorem predecessorMortgage :
    allBurdens True False ∧ allBurdens False True ∧
    ¬limitedBurdens True False False ∧ ¬limitedBurdens False True False := by
  simp [allBurdens, limitedBurdens]

def feeDefault (different : Prop) := ¬different
def includedRight (appurtenant excluded : Prop) := appurtenant ∧ ¬excluded

--@ 39894 39895 39897 | 仅用grant且无相反意思，默认完全所有权并及附随地役权，但没有自动保证条款 | §§12、13、15 省略继承术语、未列举地役权，无标准保证形式或另约
theorem wordsAndRights :
    feeDefault False ∧ includedRight True False ∧ ¬allBurdens False False := by
  simp [feeDefault, includedRight, allBurdens]

def disclosure (known : Prop) (notice paid : Nat) := known → notice < paid
def removalClaim (general publicRecord loss : Prop) := general ∧ publicRecord ∧ loss

--@ 39892 40098 40099 | 公共记录显示的出让人不知的负担可无已知负担披露问题但产生概括保证解除损害请求 | c.184 §§21–22、c.183 §10 无例外、实际花费解除、标准保证契
theorem unknownBurden :
    disclosure False 10 5 ∧ removalClaim (allBurdens True False) True True := by
  simp [disclosure, removalClaim, allBurdens]

--@ 39893 40098 | 有限担保不覆盖前手设负也不免除付款前披露已知负担，付款同时才告知不满足先后顺序 | c.184 §21 仅该阶段、无更早披露
theorem disclosureIndependent (p : Nat) :
    ¬limitedBurdens True False False ∧ ¬disclosure True p p := by
  simp [limitedBurdens, disclosure]

def recover (entryRight peaceful process : Prop) := entryRight ∧ peaceful ∧ process

--@ 39973 40094 | 失占土地有效移转所带的进入及诉权不能授权强行自夺，和平也不能替代法定收回程序 | c.183 §7、c.184 §18 假定出让人仍有产权，行为旨在收回占有
theorem entryNeedsProcess (peace legal : Prop) :
    recover True peace legal ↔ peace ∧ legal := by simp [recover]

def officerCert (state clerk sealed authorized familiar genuine : Prop) :=
  (state ∨ clerk) ∧ sealed ∧ authorized ∧ familiar ∧ genuine
def interstateAck (listed authorized certificate : Prop) :=
  listed ∨ (authorized ∧ certificate)
def interstateProof (listed authorized certificate : Prop) :=
  (listed ∨ authorized) ∧ certificate

--@ 39918 39921 39930 | 美国另一州列名公证人无授权证书仍可作承认，但签署证明路径还须该证书 | §§30(b)、33、41 州外美国境内，书记官和州务卿两个来源都缺
theorem acknowledgmentVsProof :
    interstateAck True True False ∧
    ¬interstateProof True True (officerCert False False True True True True) := by
  simp [interstateAck, interstateProof, officerCert]

--@ 39918 39920 39921 | 转让授权书适用契据规则，其他获授权州外官员即使附盖印证书，缺熟悉笔迹陈述仍不满足该路径 | §§30(b)、32、33 非列名官员，其他字段齐
theorem officialHandwriting (knows : Prop) :
    interstateAck False True (officerCert True False True True knows True) ↔ knows := by
  simp [interstateAck, officerCert]

def hands (grantor witness : Prop) := grantor ∧ witness
def ordinaryProof (liveEvidence unavailable bothHands : Prop) :=
  liveEvidence ∨ (unavailable ∧ bothHands)
def summons (served hearing : Nat) (copyAttached : Prop) :=
  served+7 ≤ hearing ∧ copyAttached

--@ 39922 39923 | 出让人死亡未承认且全体见证人死亡或离州时，欠一方笔迹不足以满足替代证明路径 | §§34–35 本州有记录法院，无见证证言
theorem unavailableWitness (w : Prop) :
    ordinaryProof False True (hands True w) ↔ w := by simp [ordinaryProof, hands]

--@ 39923 39924 39925 | 拒绝承认与死亡场景同有全部见证人不在及两方笔迹，前者仍须带副本提前至少七日传唤 | §§35–37 只比较明列要件，送达后六日开庭不足
theorem refusalNeedsSummons (s : Nat) :
    ordinaryProof False True (hands True True) ∧ ¬summons s (s+6) True ∧
    summons s (s+7) True := by simp [ordinaryProof, hands, summons]

def copyEnd (file finish : Nat) (pending : Bool) :=
  if pending then finish+7 else file+30

--@ 39924 39926 | 仅走三十日内完成证明登记路径，拒绝者被送达不得晚于提交核对副本后二十三日 | §§36、38 副本已附且听证不晚于登记，排除第三十日仍待决分支
theorem serviceCutoff (file serve hearing recorded : Nat)
    (notice : summons serve hearing True) (ordered : hearing ≤ recorded)
    (done : recorded ≤ copyEnd file 0 false) : serve ≤ file+23 := by
  have := notice.1
  simp [copyEnd] at done
  omega

--@ 39926 | 第三十日届满仍待决时，副本效力延长天数等于超过原期限的程序天数加七 | §38 程序终结晚于三十日，外部已确定届满时待决
theorem pendingTail (f e : Nat) (h : f+30<e) :
    copyEnd f e true - copyEnd f e false = e-(f+30)+7 := by
  simp [copyEnd]
  omega

--@ 39916 39929 | 证明证书须交代出让人是否到场，明确写未到场与漏写该项有别 | §§29、40 假定其他签署证明完备，非联邦出让，没有承认证书
theorem recordedAbsence :
    deedRecording False False ((some false : Option Bool).isSome=true) ∧
    ¬deedRecording False False ((none : Option Bool).isSome=true) := by
  simp [deedRecording]

def vestByOrder (deadline observed : Nat) (performed : Prop) :=
  deadline < observed ∧ ¬performed
def orderRecorded (vested certified filed : Prop) := vested ∧ certified ∧ filed

--@ 39932 39933 | 终局衡平命令逾期未履行产生移转，登记等效仍须经证明的副本入册 | §§43–44 法定法院命令，唯一移转途径，未外推第三人权利
theorem vestBeforeRecording (d : Nat) (filed : Prop) :
    vestByOrder d (d+1) False ∧
    (orderRecorded (vestByOrder d (d+1) False) True filed ↔ filed) := by
  simp [vestByOrder, orderRecorded]

def saleSurplus (price current future expenses : Nat) := price-(current+future+expenses)

--@ 39911 | 拍卖价足额时把已担保但未到期金额遗漏会高估应返余额，恰高估该未到期金额 | §27 法定出售权、无相反约定，费用均合格且不重复
theorem futureDebt (p c f e : Nat) (h : c+f+e ≤ p) :
    saleSurplus p c 0 e = saleSurplus p c f e + f := by
  unfold saleSurplus
  omega

--@ 39911 | 拍卖后迟延收款使书面分项结算截止相对出售日后六十日顺延，迟延超过六十日则原假想截止在收款前 | §27 无后续诉讼暂停，起算事件是实际收款
theorem proceedsClock (sale receipt : Nat) (h : sale+60 < receipt) :
    receipt+60-(sale+60)=receipt-sale ∧ sale+60<receipt+60 := by omega

def repairRank (cap balance advance : Nat) := min advance (cap-balance)
def creditRank (cap principal : Nat) := min principal cap

--@ 39913 | 维修垫款与原债同顺位的本金和恰为原担保上限与实际合计中较小者 | §28A 登记后合格垫款，原余额不超上限，无未同意的原借款人或历史权利问题
theorem headroom (cap bal adv : Nat) (h : bal ≤ cap) :
    bal + repairRank cap bal adv = min cap (bal+adv) := by
  unfold repairRank
  omega

--@ 39913 39914 | 同一最高额下，维修垫款可获同顺位的增量等于开放抵押优先本金的增量 | §§28A、28B 独立比较，本金余额不超上限，开放抵押在生效后登记，无增额修订，排除利费
theorem priorityProjection (cap bal adv : Nat) (h : bal ≤ cap) :
    repairRank cap bal adv = creditRank cap (bal+adv) - creditRank cap bal := by
  unfold repairRank creditRank
  omega

--@ 39914 | 提高开放抵押上限后超原上限部分按修订日定顺位，新增优先本金不会超过修订增量 | §28B 生效后抵押，相同未偿本金，区分两个登记时点
theorem amendmentSlice (old inc principal : Nat) :
    creditRank (old+inc) principal-creditRank old principal = min inc (principal-old) := by
  unfold creditRank
  omega

def twoFactors (newPay prior cash costs : Nat) :=
  newPay < prior ∧ costs < cash

--@ 39915 | 新月供降低且已考虑费用仍可能因现金等于费用未同时呈现两项有利因素 | §28C(a)(1)(3) 只比较两项，无自动借款人利益结论
theorem independentFactors (pay cash fee : Nat) :
    twoFactors pay (pay+1) cash fee ↔ fee < cash := by
  simp [twoFactors]

def prepay (month balance three : Nat) (refinance : Bool) :=
  if 36 < month then 0 else if refinance then three else min balance three

--@ 39950 | 满三十六月后全额清偿无罚款，早期转至他行再融资的三个月上限与通常数额之差是其超过首年剩余利息部分 | §56 早期在36个月内，排除联邦保险补偿、额外还本
theorem refinanceDifference (m b t : Nat) (h : m<36) :
    prepay m b t true-prepay m b t false=t-b ∧ prepay 37 b t true=0 := by
  simp [prepay, Nat.not_lt.mpr (Nat.le_of_lt h)]
  omega

def takingBan (families : Nat) (first occupied publicTaking : Prop) :=
  families ≤ 3 ∧ first ∧ occupied ∧ publicTaking

--@ 39950 39951 | 三户自住首押公共征收提前清偿时，一般金额公式即使为正也受禁止执行条款约束，四户不满足专门户数条件 | §§56、57 仅比较条文，未推定四户必能收费
theorem takingOverride :
    prepay 4 800 300 false=300 ∧ takingBan 3 True True True ∧
    ¬takingBan 4 True True True := by
  simp [prepay, takingBan]

def grace (biweekly : Bool) : Nat := if biweekly then 10 else 15
def lateGate (days : Nat) (biweekly : Bool) (authorized repeatFee cascade : Prop) :=
  authorized ∧ grace biweekly < days ∧ ¬repeatFee ∧ ¬cascade

--@ 39953 | 同等有效授权下双周已过宽限而普通付款仍在宽限恰为逾期十一至十五日 | §59 合格住宅、无重复或连锁迟付
theorem graceDifference (days : Nat) :
    (lateGate days true True False False ∧ ¬lateGate days false True False False) ↔
    11 ≤ days ∧ days ≤ 15 := by
  simp [lateGate, grace]
  omega

--@ 39953 | 即使逾期超十五日且合同授权，重复收费或前次费用扣减单独造成的连锁迟付均会阻断 | §59 连锁原因已独立查明
theorem cascadeBar (duplicate induced : Prop) :
    ¬lateGate 16 false True duplicate induced ↔ duplicate ∨ induced := by
  simp [lateGate, grace]
  grind

--@ 39953 | 将预估税款并入逾期本息会高估罚金上限，放大百倍的差额是税款三倍 | §59 仅算百分之三上限，不推定可收
theorem excludedTax (pi tax : Nat) : 3*(pi+tax)-3*pi=3*tax := by omega

def escrowRemit (tax paid : Nat) := min tax paid
def interestDuty (first : Prop) (homes : Nat) (occupied exempted : Prop) :=
  first ∧ homes≤4 ∧ occupied ∧ ¬exempted

--@ 39958 39959 | 次顺位虽不触发首押计息门槛，强制预交且未交足时仍须向地方转交全部已收税款 | §§61、62 麻州住宅，仅两项义务，不推断其他计息责任
theorem partialTax (amount paid : Nat) (h : paid<amount) :
    ¬interestDuty False 4 True False ∧ escrowRemit amount paid=paid := by
  simp [interestDuty, escrowRemit, Nat.le_of_lt h]

def pointsOK (disclosed : Prop) (charged amount : Nat) :=
  disclosed ∧ charged ≤ amount
def closingFunds (required paid transfer recordingDelivery : Nat) :=
  required ≤ paid ∧ transfer < recordingDelivery

--@ 39960 39962 | 收费已披露且在披露额内仍不能替代送登记前的放款，同一时点不满足先后关系 | §§63、63B 合格自住四户内、本州私人放贷、合格转账路径，按约应先付金额
theorem disclosureNotFunding (a d : Nat) :
    pointsOK True a a ∧ ¬closingFunds a a d d := by
  simp [pointsOK, closingFunds]

def binderDuty (loans days years : Nat) := 5<loans ∧ days≤30 ∧ 1≤years

--@ 39964 39965 | 年六笔且备忘录后三十日签发一年保单满足收保凭证数值条件，不能要求超过重置成本的灾险 | §§65、66 合格持牌来源、未取消、同一适用机构
theorem insuranceLimits (replacement : Nat) :
    binderDuty 6 30 1 ∧ ¬binderDuty 5 30 1 ∧ ¬replacement+1 ≤ replacement := by
  simp [binderDuty]

def font (base first second : Nat) := base+2 ≤ first ∧ base+2 ≤ second
def optIn (written counseling proofByClosing : Prop) :=
  written ∧ counseling ∧ proofByClosing

--@ 40091 40092 | 律师声明两行均大两点且有书面选择不能替代首次借款人浮动次贷的合格当面咨询 | c.184 §§17B、17B½ 业主自住，本州一至四户，申请与成交不同阶段
theorem printedNotCounseled (base : Nat) :
    font base (base+2) (base+2) ∧ ¬optIn True False False := by
  simp [font, optIn]

--@ 40092 | 违规浮动次贷剩余期可收利率相对当前调整利率的削减恰为高出原始折扣利率的部分 | §17B½ 违规已确定，利率同尺度，含原折扣
theorem resetLimit (initial current : Nat) :
    current - min initial current = current-initial := by omega

def saleEffect (due recordedExtension extended : Nat) :=
  if recordedExtension ≤ due+90 then extended+90 else due+90
def enforcementPair (filing memo deadline : Nat) := filing < deadline ∧ memo < deadline

--@ 40090 | 延期书迟于原交契日九十日才登记，纵使约定大幅改期也不重置对外期间 | c.184 §17A 唯一延期，原协议已登记，卖方承认，无诉讼及备忘录保全
theorem lateExtension (due proposed : Nat) (h : due<proposed) :
    saleEffect due (due+91) proposed = due+90 ∧
    saleEffect due (due+89) proposed > due+90 := by
  simp [saleEffect, h]

--@ 40090 | 期限届满前起诉但备忘录恰在届满点登记，欠缺两项均提前的条件 | §17A 以精确时间点先于届满解释，未断定当日办事时刻
theorem twoDeadlines (due : Nat) :
    ¬enforcementPair (due+89) (due+90) (due+90) ∧
    enforcementPair (due+89) (due+89) (due+90) := by
  simp [enforcementPair]

--@ 40090 40125 | 同日收到法院托管交款令与估价员书面请求，第六日仍在默认交款期却超过业主资料回复期 | §17A、8A 两项独立，法院无另定，地方已采纳且通知条件满足
theorem responseWindows (d : Nat) : d+6 ≤ d+10 ∧ ¬d+6 ≤ d+5 := by omega

def covered (leaseOrSecurity oldTaking special indexed described : Prop) :=
  ¬leaseOrSecurity ∧ ¬oldTaking ∧ ¬(special ∧ indexed ∧ described)
def standing (party successor owner adjacent namedBenefit : Prop) :=
  party ∨ successor ∨ (owner ∧ (adjacent ∨ namedBenefit))

--@ 40107 40108 | 有关记录及界址齐全的政府持有限制在§26(c)排除，不能只由相邻受益地权益推出进入§27 | 1961年底后，非租约或担保、非旧征收，已查明政府身份
theorem excludedDespiteAdjacency :
    standing False False True True False ∧ ¬covered False False True True True := by
  simp [standing, covered]

--@ 40107 | 按§26(c)的列举特殊限制，登记索引齐全但无符合要求的界址描述不足以排除 | 仅比较(c)，其余本属运行于土地的限制，无法定其他例外
theorem incompleteCarveout (described : Prop) :
    covered False False True True described ↔ ¬described := by
  simp [covered]

--@ 40108 | 受益地无相邻关系时，非原利益当事人或继受者仅持有该地权益还需文书描述并明示受益 | §27(a) 非相邻按寻求执行时判断
theorem nonadjacentStanding (listed stated : Prop) :
    standing False False True False (listed ∧ stated) ↔ listed ∧ stated := by
  simp [standing]

def scheme (parcels support area years : Nat) :=
  4 ≤ parcels ∧ area ≤ 2*support ∧ years ≤ 20
def firstExtension (start earlier recorded : Nat) :=
  recorded < min (start+30) earlier

--@ 40108 | 四宗共同方案按受限面积而非人数，单户持一半可过而三户合计不足一半未过 | §27(b)(1) 两种不同面积配置，连片、在册、延长授权与其他手续合格
theorem areaBeatsCount :
    scheme 4 50 100 20 ∧ ¬scheme 4 49 100 20 ∧ ¬scheme 4 80 100 21 := by
  simp [scheme]

--@ 40108 | 文书早于三十年终止时，必须先于较早终止日完成首次共同方案延长登记 | §27(b)(1) 只比较两个时限
theorem earlierTermination (s e r : Nat) (h : e<s+30) :
    firstExtension s e r ↔ r<e := by
  unfold firstExtension
  omega

def inChain (initial notice trial : Nat) :=
  notice < initial+30 ∧ trial < notice+20

--@ 40108 | 单次普通通知在原三十年前且未续登，无法把时间条件支撑至原始时点后第五十年 | §27(b)(2) 假定非共同延长期、限制本身仍存续
theorem singleNoticeHorizon (s r t : Nat) (h : inChain s r t) :
    t<s+50 := by
  unfold inChain at h
  omega

--@ 40100 40108 | 无期限私人限制即使二十九年时登记通知，第四十年仍在通知后二十年内却超过独立三十年期限 | §§23、27 两时间测试分离，1961年后普通无期限契据，无公共宗教慈善等例外，通知非重新设限
theorem independentDuration (s : Nat) :
    inChain s (s+29) (s+40) ∧ s+30<s+40 := by
  unfold inChain
  omega

def oldDeadline (year : Nat) := max (year+50) 1964

--@ 40109 | 旧限制首次通知时限的1964年元旦兜底只对早于1914年元旦设定者延长 | §28 年份值均指元旦，设定早于1962，登记必须在界点前
theorem oldGrace (y : Nat) :
    y+50 < oldDeadline y ↔ y<1914 := by
  unfold oldDeadline
  omega

--@ 40108 40109 | 1961年元旦设限的五十年界点反比1962年元旦设限的三十年界点晚十九年 | §§27、28 对比首次通知最迟界点，假定固定较长有效期限
theorem historicalJump :
    oldDeadline 1961-(1962+30)=19 := by
  unfold oldDeadline
  decide

def noticeIndex (registered cert grantor registry margin will probate : Prop) :=
  (registered ∧ cert) ∨ (¬registered ∧ grantor ∧ (registry → margin) ∧ (will → probate))

--@ 40110 | 非注册地若设限遗嘱亦在契据登记处入册，普通索引和边注不能代替认证档案中的副本 | §29 常规通知，另行假设其他要件满足
theorem cumulativeFiling (copy : Prop) :
    noticeIndex False False True True True True copy ↔ copy := by
  simp [noticeIndex]

--@ 40109 40110 | 旧共同方案按§28(b)特别路径办理，即使注册地已注证书仍须专门索引 | §29 假定街道等特别通知字段齐全，四宗以上连片
theorem specialIndex (special : Prop) :
    (noticeIndex True True False False False False False ∧ special) ↔ special := by
  simp [noticeIndex]

def presumption (population : Nat) (gift comparable relatedScheme contiguous : Prop) :=
  100000 < population ∧ ¬gift ∧ ¬comparable ∧ ¬relatedScheme ∧ ¬contiguous
def finalEquity (benefit moneyOnly : Prop) := benefit ∧ ¬moneyOnly
def damages (benefit appropriate : Prop) (completed sued : Nat) :=
  benefit ∧ appropriate ∧ sued ≤ completed+6

--@ 40112 | 无列举例外时人口刚过十万才启动不具实际重大利益推定，符合相邻出让人土地例外则不启动 | §30 推定不等于终局认定
theorem populationSwitch :
    ¬presumption 100000 False False False False ∧
    presumption 100001 False False False False ∧
    ¬presumption 100001 False False False True := by
  simp [presumption]

--@ 40101 40112 | 私人退界限制确有重大利益但只能考虑金钱救济，完工七年才诉又失六年金钱窗口 | §§23A、30 仅终局命令及损害两路径，不排除临时禁令
theorem remediesClose (f : Nat) :
    ¬finalEquity True True ∧ ¬damages True True f (f+7) := by
  simp [finalEquity, damages]

--@ 40101 | 若税册证明完工不迟于估税年元旦并获采信，超过该日六年才诉必超过实际完工后六年 | §23A 仅覆盖列明施工，不把初步证据当不可反驳
theorem assessmentBound (completed jan filing : Nat) (h : completed ≤ jan)
    (late : jan+6<filing) : ¬damages True True completed filing := by
  simp [damages]
  omega

def occupancyVoid (religion protectedInstitution otherGround : Prop) :=
  otherGround ∨ (religion ∧ ¬protectedInstitution)
def solarVoid (ban unreasonable : Prop) := ban ∨ unreasonable
def communityVoid (residential prohibit : Prop) := residential ∧ prohibit

--@ 40102 | 符合宗教机构条件只排除第二句宗教使用限制这一分支，不覆盖独立的种族占用限制 | §23B 仅第二句，两个不同限制基础
theorem religionLimited :
    ¬occupancyVoid True True False ∧ occupancyVoid True True True := by
  simp [occupancyVoid]

--@ 40103 40104 | 无明禁的太阳能不合理限制和允许居住却排除残障人士社区住所的契约可各自触发无效规则 | §§23C、23D 同一契约两个条款，后者只在禁止范围内无效，事实外给
theorem parallelInvalidity (residential : Prop) :
    solarVoid False True ∧ (communityVoid residential True ↔ residential) := by
  simp [solarVoid, communityVoid]

def cured (years : Nat) (sued notice relief : Prop) :=
  10 ≤ years ∧ ¬(sued ∧ notice ∧ relief)
def barred (years : Nat) (notice : Prop) := 10<years ∧ ¬notice

--@ 40105 39945 | 两个十年规则下，单有合格通知可避夫妻共同抵押解除的执行禁止，却不能在没有瑕疵诉讼救济时阻止另一文书补正 | c.184 §24与c.183 §54A 独立登记；前者签署索引未注册地且限定缺陷，后者仅一方签解除、另一方按期通知
theorem tenYearContrast :
    cured 11 True True False ∧ ¬barred 11 True ∧ barred 11 False := by
  simp [cured, barred]

def indefinite (terms link place : Prop) := ¬(terms ∨ (link ∧ place))
def overcomeConflict (recorded linked : Prop) := ¬(recorded ∧ linked)

--@ 40106 40117 | 信托本身已登记但链上未指明登记处所，在无直接条款时可仍属不确定指示，善意交易人仍可对抗冲突条款 | §§25(3)、34(a) 非遗嘱信托、在册受托人、无其他链上指示或通知，排除保证执行
theorem missingTrustLink :
    indefinite False True False ∧ overcomeConflict True False := by
  simp [indefinite, overcomeConflict]

def controlling (old fresh : Nat) (v1 v2 : Bool) :=
  if old<fresh then v2 else v1

--@ 40106 40118 | 两份受托权限证明内容反转，以较晚登记证明为准，不能只看契据中笼统受托人称谓 | §§25、35 同处登记、非遗嘱、善意信赖，资格及宣誓齐备，无同时登记
theorem laterTrustCertificate (a b : Nat) (h : a<b) :
    indefinite False False False ∧ controlling a b true false=false := by
  simp [indefinite, controlling, h]

inductive Form where | common | joint | entirety deriving DecidableEq
def selfTransfer (married entirety joint : Bool) : Form :=
  if entirety then (if married then .entirety else .joint)
  else if joint then .joint else .common

--@ 40123 40124 | 向自己及另一人明确以夫妻整体共有方式转让，结婚与否区分夫妻整体共有与联权共有，配偶仅明示联权亦得联权 | §§7、8 两名受让人，非担保或信托，无相反意思
theorem coTenancy :
    selfTransfer true true false=.entirety ∧ selfTransfer false true false=.joint ∧
    selfTransfer true false true=.joint ∧ selfTransfer true false false=.common := by
  decide

def successive (start first second trial : Nat) :=
  start ≤ first ∧ first < start+30 ∧ first ≤ second ∧ second < first+20 ∧
  second ≤ trial ∧ trial < second+20

--@ 40108 | 第二次通知在原始起点满四十年时或其后登记，首次登记不能太早，必须晚于第二次前二十年且早于初始三十年界点 | §27(b)(2) 两份通知有效、审理时距第二次不足二十年，长期固定期限
theorem firstWindow (s a b t : Nat) (late : s+40 ≤ b)
    (order : b ≤ t) (fresh : t < b+20) :
    successive s a b t ↔ b-20 < a ∧ a < s+30 := by
  unfold successive
  omega

--@ 40108 | 第一份通知登记稍晚反可使第二次登记赶在首次失效前，第二次之后再审仍在有效期内 | §27(b)(2) 先后十年与二十五年两个首次登记方案，均无其他续登
theorem noticeTimingTrap (s : Nat) :
    ¬successive s (s+10) (s+35) (s+50) ∧
    successive s (s+25) (s+35) (s+50) := by
  unfold successive
  omega

def standingAfterNotice (atRecord claimant successor proper : Prop) :=
  atRecord ∧ (claimant ∨ successor) ∧ proper

--@ 40108 40110 | 受益相邻土地权利人虽过一般主体门槛，却不能单靠他人或非其前手的通知延续执行 | §§27(a)、29 通知在有效期内且手续齐备，普通通知、权利人未共同签发
theorem noticeNotCollective (succ : Prop) :
    standing False False True True False ∧
    (standingAfterNotice True False succ True ↔ succ) := by
  simp [standing, standingAfterNotice]

--@ 40108 40110 40112 | 通知时间链和登记主体条件都满足时，仍须程序时实际重大利益且不受只给金钱救济的限制才能过终局非金钱门槛 | §§27至30 普通限制、同一通知人，不裁定临时禁令或实际裁量结果
theorem finalScreen (actual limited : Prop) :
    (successive 0 25 35 50 ∧ standingAfterNotice True True False True ∧
    finalEquity actual limited) ↔ (actual ∧ ¬limited) := by
  simp [successive, standingAfterNotice, finalEquity]

--@ 39924 39926 | 拒绝承认案第二十四日送达可满足提前七日，却须依届满仍待决的延续分支才足以在终结后第七日保留副本效力 | §§36、38 适时提交并经核对，程序在听证当日终结，七日用到期时点比较
theorem pendingExample (f : Nat) :
    summons (f+24) (f+31) True ∧ copyEnd f (f+31) false < f+31 ∧
    copyEnd f (f+31) true = f+38 := by
  simp [summons, copyEnd]

def centerDepth (owned halfWidth : Nat) := min owned halfWidth

--@ 39952 | 对面延长界线内仍保留土地，移转深度按中线并受有权范围限制，较无保留路径减量等于超过半宽的部分 | §58(a)(ii) 直路正交截面，从转让侧连续拥有，无同侧保留或明示例外
theorem roadDepth (owned halfWidth : Nat) :
    owned-centerDepth owned halfWidth=owned-halfWidth := by
  unfold centerDepth
  omega

end MA.Deeds41.Conveyance
#print axioms MA.Deeds41.Conveyance.conveyanceVsOpposability
#print axioms MA.Deeds41.Conveyance.sealVsCertificate
#print axioms MA.Deeds41.Conveyance.deferredLease
#print axioms MA.Deeds41.Conveyance.noticeAsymmetry
#print axioms MA.Deeds41.Conveyance.unrecordedDefeasance
#print axioms MA.Deeds41.Conveyance.netIsNotPrice
#print axioms MA.Deeds41.Conveyance.separateEndorsements
#print axioms MA.Deeds41.Conveyance.acceptedInError
#print axioms MA.Deeds41.Conveyance.predecessorMortgage
#print axioms MA.Deeds41.Conveyance.wordsAndRights
#print axioms MA.Deeds41.Conveyance.unknownBurden
#print axioms MA.Deeds41.Conveyance.disclosureIndependent
#print axioms MA.Deeds41.Conveyance.entryNeedsProcess
#print axioms MA.Deeds41.Conveyance.acknowledgmentVsProof
#print axioms MA.Deeds41.Conveyance.officialHandwriting
#print axioms MA.Deeds41.Conveyance.unavailableWitness
#print axioms MA.Deeds41.Conveyance.refusalNeedsSummons
#print axioms MA.Deeds41.Conveyance.serviceCutoff
#print axioms MA.Deeds41.Conveyance.pendingTail
#print axioms MA.Deeds41.Conveyance.recordedAbsence
#print axioms MA.Deeds41.Conveyance.vestBeforeRecording
#print axioms MA.Deeds41.Conveyance.futureDebt
#print axioms MA.Deeds41.Conveyance.proceedsClock
#print axioms MA.Deeds41.Conveyance.headroom
#print axioms MA.Deeds41.Conveyance.priorityProjection
#print axioms MA.Deeds41.Conveyance.amendmentSlice
#print axioms MA.Deeds41.Conveyance.independentFactors
#print axioms MA.Deeds41.Conveyance.refinanceDifference
#print axioms MA.Deeds41.Conveyance.takingOverride
#print axioms MA.Deeds41.Conveyance.graceDifference
#print axioms MA.Deeds41.Conveyance.cascadeBar
#print axioms MA.Deeds41.Conveyance.excludedTax
#print axioms MA.Deeds41.Conveyance.partialTax
#print axioms MA.Deeds41.Conveyance.disclosureNotFunding
#print axioms MA.Deeds41.Conveyance.insuranceLimits
#print axioms MA.Deeds41.Conveyance.printedNotCounseled
#print axioms MA.Deeds41.Conveyance.resetLimit
#print axioms MA.Deeds41.Conveyance.lateExtension
#print axioms MA.Deeds41.Conveyance.twoDeadlines
#print axioms MA.Deeds41.Conveyance.responseWindows
#print axioms MA.Deeds41.Conveyance.excludedDespiteAdjacency
#print axioms MA.Deeds41.Conveyance.incompleteCarveout
#print axioms MA.Deeds41.Conveyance.nonadjacentStanding
#print axioms MA.Deeds41.Conveyance.areaBeatsCount
#print axioms MA.Deeds41.Conveyance.earlierTermination
#print axioms MA.Deeds41.Conveyance.singleNoticeHorizon
#print axioms MA.Deeds41.Conveyance.independentDuration
#print axioms MA.Deeds41.Conveyance.oldGrace
#print axioms MA.Deeds41.Conveyance.historicalJump
#print axioms MA.Deeds41.Conveyance.cumulativeFiling
#print axioms MA.Deeds41.Conveyance.specialIndex
#print axioms MA.Deeds41.Conveyance.populationSwitch
#print axioms MA.Deeds41.Conveyance.remediesClose
#print axioms MA.Deeds41.Conveyance.assessmentBound
#print axioms MA.Deeds41.Conveyance.religionLimited
#print axioms MA.Deeds41.Conveyance.parallelInvalidity
#print axioms MA.Deeds41.Conveyance.tenYearContrast
#print axioms MA.Deeds41.Conveyance.missingTrustLink
#print axioms MA.Deeds41.Conveyance.laterTrustCertificate
#print axioms MA.Deeds41.Conveyance.coTenancy
#print axioms MA.Deeds41.Conveyance.firstWindow
#print axioms MA.Deeds41.Conveyance.noticeTimingTrap
#print axioms MA.Deeds41.Conveyance.noticeNotCollective
#print axioms MA.Deeds41.Conveyance.finalScreen
#print axioms MA.Deeds41.Conveyance.pendingExample
#print axioms MA.Deeds41.Conveyance.roadDepth
