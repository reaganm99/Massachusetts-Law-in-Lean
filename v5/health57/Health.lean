import Std
namespace MA.Health57.Health
-- https://www.mass.gov/regulations/130-CMR-408000-adult-foster-care
-- https://www.mass.gov/regulations/130-CMR-409000-durable-medical-equipment-services
-- https://www.mass.gov/regulations/130-CMR-419000-day-habilitation-center-services
-- https://www.mass.gov/regulations/130-CMR-422000-personal-care-attendant-services
-- https://www.mass.gov/regulations/130-CMR-437000-hospice-services
-- https://www.mass.gov/regulations/130-CMR-450000-administrative-and-billing-regulations
-- https://www.mass.gov/regulations/130-CMR-456000-long-term-care-services
-- https://www.mass.gov/regulations/130-CMR-484000-abortion-clinic-services
-- https://www.mass.gov/regulations/130-CMR-485000-sterilization-clinic
-- https://www.mass.gov/regulations/130-CMR-508000-masshealth-managed-care-requirements
-- https://www.mass.gov/regulations/130-CMR-630000-home-and-community-based-services-waiver-services


def providerNF (inState dph other shared Medicare inspections paid pact : Bool) :=
  (if inState then dph else other) && shared && Medicare && inspections && paid && pact
def conditionalNF (changed license number : Bool) := changed && license && number
def caseGate (provider member covered billingRules : Bool) := provider && member && covered && billingRules
--@ 7557 7559 7560 7561 | 州内看卫生厅、州外看当地许可及各自认证，普通机构仍须检查和协议，会员及项目涵盖不免通用账务规则 | 各自许可含适当机关，shared为相应持续Medicaid认证，Medicare取.406所需，paid为收足约定，固定一般会员非EAEDC，未推最终给付
theorem twoProviderRoutes :
    providerNF true true false true true true true true = true ∧
    providerNF false true false true true true true true = false ∧
    providerNF false false true true true true true true = true ∧
    providerNF false false true true true false true true = false ∧
    caseGate true true true false = false ∧ caseGate true true false true = false ∧ caseGate true false true true = false := by decide

def certificationDays (months : Nat) (certByNine proof : Bool) :=
  (proof, decide (9 ≤ months) && !certByNine && !proof)
--@ 7560 7561 | 新业主继受原Medicare编号不替代州内外适用许可，限期仍未认证才进停付分支，收到充分认证证明转全额登记 | 新申请经.406(C)可获附条件登记，固定九个月批准期，九月为期满，及时认证但证明迟交另属未决
theorem sellerNumber :
    conditionalNF true false true = false ∧ conditionalNF true true false = false ∧
    conditionalNF true true true = true ∧ certificationDays 8 false false = (false,false) ∧
    certificationDays 9 false false = (false,true) ∧ certificationDays 10 false true = (true,false) ∧
    certificationDays 9 true false = (false,false) := by decide

def moved (sameBuilding sameCertification institutionalChange medAway refused : Bool) :=
  (sameBuilding && !sameCertification || institutionalChange || medAway && refused)
def refusalDuties (inpatient observation ready refuses : Bool) :=
  let leave := inpatient || observation
  (leave && ready, leave && refuses)
def nfNotice (personal mail intelligible allInfo : Bool) (points : Nat) :=
  personal && mail && intelligible && allInfo && decide (12 ≤ points)
--@ 7558 7580 7605 7606 | 医疗离院含合规留观，拒收视转院或出院，决定时即通知而非另等三十日；同院同认证移床本身不触发 | 固定会员仍需护理且已通知可回，拒收后由去向决定分类，代理人已知，手递及邮寄，同院不同认证限.402列举组合，allInfo含适用残障倡导机关与申诉信息
theorem observationNotice :
    moved true true false false false = false ∧ moved true false false false false = true ∧
    refusalDuties false true true true = (true,true) ∧
    nfNotice true false true true 12 = false ∧ nfNotice true true true true 11 = false ∧
    nfNotice true true true false 12 = false ∧ nfNotice true true true true 12 = true := by decide

def stopGrounds (welfare unmet improved danger health unpaid paymentNotice closure : Bool) :=
  welfare && unmet || improved || danger || health || unpaid && paymentNotice || closure
def earlyNotice (stay : Nat) (danger doctor immediateImprovement urgent attending : Bool) :=
  danger && doctor || ((immediateImprovement || urgent) && attending) || decide (stay < 30)
--@ 7605 7606 | 住未满三十天可缩短通知但不产生转院理由，欠费经合理适当通知可成为理由但不当然缩短通知 | 排除医疗返院拒收，danger含健康安全，improved已无需服务，doctor与attending分别含.702指定医生或PCP记录，仍需尽早通知
theorem groundAndTiming :
    stopGrounds false false false false false false false false = false ∧
    earlyNotice 29 false false false false false = true ∧
    stopGrounds false false false false false true false false = false ∧
    stopGrounds false false false false false true true false = true ∧
    earlyNotice 30 false false false false false = false ∧
    earlyNotice 40 false true true false false = false ∧ earlyNotice 40 false false true false true = true := by decide

inductive NoticeRoute where
  | ordinary | missing | emergency | deniedReturn
  deriving DecidableEq
open NoticeRoute
def deadline (kind : NoticeRoute) : Nat :=
  match kind with
  | ordinary | missing => 30
  | emergency | deniedReturn => 14
def received (kind : NoticeRoute) (elapsed closed : Nat) (written : Bool) :=
  written && decide (elapsed ≤ deadline kind + closed)
def expedited (kind : NoticeRoute) := kind == emergency || kind == deniedReturn
def accessible (impairment unable : Bool) := impairment && unable
--@ 7606 7607 7609 | 送通知拒收或紧急情形可要求加速，书面到达十四日，无通知从行为起三十日，不能到场另有远程请求途径 | 四类按.703分开，elapsed自各自法定起点，closed为.610.015(C)闭厅顺延，普通通知不按邮寄日，辅助申请并非保证特定方式
theorem returnClock :
    received deniedReturn 14 0 true = true ∧ received deniedReturn 15 0 true = false ∧
    received emergency 15 1 true = true ∧ received missing 30 0 true = true ∧
    received ordinary 30 0 false = false ∧ expedited emergency = true ∧
    expedited deniedReturn = true ∧ expedited missing = false ∧
    accessible true false = false ∧ accessible true true = true := by decide

def nextBed (route : NoticeRoute) (elapsed : Nat) (written favorable : Bool) :=
  received route elapsed 0 written && route == deniedReturn && favorable
def copiedCategory (route : NoticeRoute) (elapsed : Nat) (written favorable : Bool) :=
  route == deniedReturn && route == emergency && received emergency elapsed 0 written && favorable
def copiedTime (route : NoticeRoute) (elapsed : Nat) (written favorable : Bool) :=
  route == deniedReturn && received emergency elapsed 0 written && favorable
--@ 7607 7608 | .704(D)指向(B)(3)的十四日与(B)(4)同数，若连紧急类别一起复制，非紧急且有通知的拒收在及时胜诉时漏掉下一床救济 | 固定四条互斥路径，已收有利决定，期限末日开厅，比较期限与连类别两读，不由此否定.429等其他权利
theorem copiedDeadline (d : Nat) (written favorable : Bool) :
    copiedTime deniedReturn d written favorable = nextBed deniedReturn d written favorable ∧
    ((nextBed deniedReturn d written favorable = true ∧ copiedCategory deniedReturn d written favorable = false) ↔
      d ≤ 14 ∧ written = true ∧ favorable = true) := by
  cases written <;> cases favorable <;> simp [copiedTime,nextBed,copiedCategory,received,deadline]

def literalStay (kind : NoticeRoute) (d : Nat) (before : Bool) : Nat :=
  if before && received kind d 0 true then
    if kind == ordinary then 30 else if kind == missing then 5 else 0
  else 0
def transferBar (stay : Nat) (determination : Bool) := decide (0 < stay) || !determination
--@ 7605 7606 7607 7608 7609 | 紧急短期入住情形第2日收到加速申请，.704(B)按现编号指无通知，不触该五日项；另有§70E独立禁止，不能推即可移出 | 固定老人院具§71许可、合法§48申请、转院前，0仅表示未触两项特定暂停；.704(A)普通仅取仍在通知期间
theorem emergencyAppeal :
    earlyNotice 12 false false false false false = true ∧
    stopGrounds true true false false false false false false = true ∧
    expedited emergency = true ∧ received emergency 2 0 true = true ∧
    literalStay emergency 2 true = 0 ∧ transferBar (literalStay emergency 2 true) false = true ∧
    literalStay ordinary 2 true = 30 ∧ literalStay missing 2 true = 5 := by decide


def requiredItems (ombudsman dev mental devAgency mentalAgency legalRights : Bool) :=
  ombudsman && (!dev || devAgency) && (!mental || mentalAgency) && legalRights
def refuseTime (determined notice : Nat) := decide (determined = notice)
--@ 7580 7605 7606 | 非可选的监察专员信息缺失不受住户残障身份影响，返院拒收通知另须决定当时发给 | 通知其余齐全，.701(C)(9)法律援助声明与建议地址分开，时标表示同一时刻；2610280仅作缺项对照
theorem missingAdvocate (dev mental : Bool) :
    nfNotice true true true (requiredItems false dev mental false false true) 12 = false ∧
    requiredItems true true false false true true = false ∧
    requiredItems true false false false false true = true ∧
    refuseTime 81 82 = false ∧ refuseTime 81 81 = true := by decide +revert

def legacyStay (emergencyNotice : Bool) (days : Nat) := emergencyNotice && decide (days ≤ 14)
def currentStay (unnoticed : Bool) (days : Nat) := unnoticed && decide (days ≤ 30)
--@ 7607 7608 | 书面申请已在转移前收到，按无通知类别与按紧急通知类别读取五日暂停入口，触发差异的两段精确范围 | 固定互斥两条路径、末日开厅，days自各自起算，后者为与2002年610.015旧编号对照的模拟，非声称现行.704必按旧法解释
theorem categoryShift (notice : Bool) (days : Nat) :
    (legacyStay notice days ≠ currentStay (!notice) days) ↔
      (notice = true ∧ days ≤ 14) ∨ (notice = false ∧ days ≤ 30) := by
  cases notice <;> simp [legacyStay,currentStay]


def clinical (age basic nursing : Nat) (daily condition team : Bool) :=
  (daily || (condition && decide (3 ≤ basic + nursing ∧ 0 < nursing))) && (decide (22 ≤ age) || team)
def regularPayment (managed authorized clinicallyNeeded alternativesUnavailable inappropriate pasrr : Bool) :=
  !managed && authorized && clinicallyNeeded && (alternativesUnavailable || inappropriate) && pasrr
--@ 7563 7564 7565 | 临床日需一项技能或因病需三种服务含一护理，未满22另过团队；社区照护不可得或不适宜不免书面授权和PASRR | 已满足其他给付条件；不适用.408(A)(B)的管理式仅排此路，计数限互异合资格项目，团队含.519.006规定
theorem alternativeCare :
    clinical 22 3 0 false true false = false ∧ clinical 22 2 1 false true false = true ∧
    clinical 21 0 0 true false false = false ∧ clinical 21 0 0 true false true = true ∧
    regularPayment false true true true false true = true ∧ regularPayment false true true false true true = true ∧
    regularPayment false false true true true true = false ∧ regularPayment false true true true true false = false ∧
    regularPayment true true true true true true = false := by decide

def starts (financial medical : Nat) := if medical ≤ financial then financial else medical
def newReview (different discharge : Bool) (months : Nat) :=
  different || discharge || decide (6 < months)
--@ 7563 7564 7579 | 普通连续资格支付起日为财务和医疗资格较迟者；原获批者同院住院返院超过六个月才由此另触授权 | 月数为完整整月住院例，其他条件如出院可能、异院入住独立触发，排除管理式
theorem laterStart (fin med : Nat) :
    starts fin med = max fin med ∧ newReview false false 6 = false ∧ newReview false false 7 = true ∧
    newReview true false 1 = true ∧ newReview false true 2 = true := by
  unfold starts
  split <;> simp [newReview] <;> omega

def firstLevel (id dd smi : Bool) := (id || dd, smi)
def secondLevel (authorized ddsNo dmhNo docs : Bool) := authorized && docs && !ddsNo && !dmhNo
def applicantRights (seeking resident : Bool) := seeking || resident
def appealLetter (elapsed : Nat) (written : Bool) := written && decide (elapsed ≤ 30)
--@ 7566 7568 7569 | 自付申请人仍有权利告知及一级筛查，两类嫌疑分别转介，任一法定不适宜决定优先于授权，书面质疑适用三十日 | 按.412(C)明确PASRR决定，法定日末开厅，未审普通给付拒绝的通用时限；docs含适宜及特殊服务需要证明
theorem overridesApproval :
    applicantRights true false = true ∧ firstLevel false true true = (true,true) ∧
    firstLevel true false false = (true,false) ∧ secondLevel true false true true = false ∧
    secondLevel true true false true = false ∧ secondLevel true false false false = false ∧
    appealLetter 30 true = true ∧ appealLetter 31 true = false ∧ appealLetter 5 false = false := by decide

def potential (quarter potentialRelease agencyNotice : Bool) :=
  (quarter && potentialRelease, potentialRelease, agencyNotice)
--@ 7563 7567 7605 | 季度复核发现出院可能应报并需临床授权，合作启动出院计划另看机关通知，均不单独赋予出院理由 | 固定.408(A)一般住户和主管机构正式通知不符付款，转出另适用联邦要求及.701至.704
theorem notAnEviction :
    potential true true false = (true,true,false) ∧ potential false true true = (false,true,true) ∧
    stopGrounds false false false false false false false false = false := by decide

def approvedMobility (plan custom hasBase supplies : Bool) :=
  (!plan && !(custom && hasBase), !plan && !(custom && supplies))
def extraCharge (requested disclosed covered barred : Bool) := requested && disclosed && !covered && !barred
--@ 7570 6758 7575 | 定制座椅采购500美元分担：有基座与实际提供基座两读差异仅在无书面出院方案、有而未供；院方不得转嫁轮椅费 | 固定实际提供蕴含可用库存，价格不少于500，成员专用且.415(A)(2)外；本项只问机构首款和向会员收费，给付转引另核
theorem inventoryGap (plan custom stock supplied : Bool) (h : supplied = true → stock = true) :
    ((approvedMobility plan custom stock supplied).1 ≠ (approvedMobility plan custom stock supplied).2 ↔
      plan = false ∧ custom = true ∧ stock = true ∧ supplied = false) ∧
      extraCharge true true false true = false ∧ extraCharge true false false false = false := by
  decide +revert

def equipment (member only included excluded : Bool) :=
  (member && only && !included, member && only && included && !excluded)
--@ 7570 6758 | 无出院计划且专用于居住期的必要设备，.414按字面排(A)(1)与.415(A)(1)(a)明确排(A)(2)出现不同筛选 | 必要移动系统且其余条件足，included指(A)(1)(a)所述正类，excluded指标准手动轮椅等，比较文字路径不主张最终拒付
theorem equipmentReferences :
    equipment true true true false = (false,true) ∧ equipment true true true true = (false,false) := by decide

def billedClass (facility audit : Nat) := if facility = audit then facility else audit
def reconsider (sent justified individual : Bool) (arrived : Nat) :=
  sent && justified && individual && decide (arrived ≤ 30)
--@ 7571 7572 | 审计分级不同时机构按审定级别计费，三十日内收到仍欠个人化材料则丧失本路径听证 | 固定机构评级未获支持且已通知，非自动处罚，复议合规尚待书面决定及.241另行申诉
theorem auditReview (facility audit : Nat) :
    billedClass facility audit = audit ∧ reconsider true true true 30 = true ∧
    reconsider true true false 30 = false ∧ reconsider true true true 31 = false := by
  simp [billedClass,reconsider]

def refund (amount dailyRate fullDays : Nat) := amount - dailyRate * fullDays
def transferBill (transfer : Bool) (amount dailyRate fullDays : Nat) :=
  (transfer, refund amount dailyRate fullDays)
--@ 7574 | 个人自付额付清完整在院日仍须报转出前索赔，差额给新院；回社区差额返本人 | 固定同一周期整美元，不含转院日，首位只取另院转入时原院专门申报，死亡分支除外
theorem noPaymentClaim :
    transferBill true 700 100 7 = (true,0) ∧ transferBill true 750 100 7 = (true,50) ∧
    transferBill false 750 100 7 = (false,50) := by decide

def absenceDay (start finish target : Nat) :=
  decide (start ≤ target ∧ target < finish ∧ target < start + 20)
def reservePay (eligible absent wishReturn empty estimate second notifiedLong : Bool) :=
  eligible && absent && wishReturn && empty && (estimate || !second) && !notifiedLong
--@ 7558 7576 7577 7578 | 转出留观当日计首日，返院当日不计，医院互转不重置二十日；第二工作日后缺估计或已收超期通知不能收费 | 起止为日序，second表示已过第二工作日，eligible已含其他条件，estimate指已获不超20日估计，wishReturn表示未书面拒返
theorem uninterruptedLeave (first switch last target : Nat)
    (h1 : first ≤ switch) (h2 : switch ≤ target) (h3 : target < last) :
    (absenceDay switch last target = true ∧ absenceDay first last target = false ↔
      first + 20 ≤ target ∧ target < switch + 20) ∧
    absenceDay 4 4 4 = false ∧ reservePay true true true true false true false = false ∧
    reservePay true true true true true false true = false := by
  simp [absenceDay,reservePay]
  omega

def returnBed (duration : Nat) (met needs : Bool) :=
  (needs && decide (duration ≤ 20), needs && (!met || decide (20 < duration)))
def leaveRecipient (elected inpatient qualifies : Bool) :=
  (!elected && qualifies, elected && qualifies && !inpatient)
--@ 7573 7576 7332 | 超二十日停止原床付费不当然消灭返院权，二十日内其他条件失败也可能转下一可用半私间；临终关怀改付费对象仍排住院喘息和普通住院日 | 指.437.426(B)所列临终关怀住院服务，固定仍需护理，临终选择有效且非终止日，返院两路径不互斥
theorem returnVsPay :
    returnBed 20 true true = (true,false) ∧ returnBed 20 false true = (true,true) ∧
    returnBed 21 true true = (false,true) ∧ returnBed 21 true false = (false,false) ∧
    leaveRecipient true false true = (false,true) ∧ leaveRecipient true true true = (false,false) ∧
    leaveRecipient false false true = (true,false) := by decide

def supportLeave (used hours : Nat) (request written same empty records authorized : Bool) :=
  if request && written && same && empty && records && authorized then min (10-used) (hours / 24) else 0
def supportFee (days leaveRate : Nat) := days * leaveRate
--@ 7581 7582 7583 7584 | 为社区融入保床给付按首次非医疗离院起十二个月合计十日，连续24小时为日，另须请求、书面授权、留空原床和完整记录，限离院费率 | 仅测少于24或整24小时段，不拼接分次短缺席，不把非授权不归视为机构强制出院，费率参数依101 CMR206.06
theorem tenDays :
    supportLeave 0 23 true true true true true true = 0 ∧
    supportFee (supportLeave 9 48 true true true true true true) 30 = 30 ∧
    supportLeave 0 24 true true true false true true = 0 ∧ supportLeave 0 24 true false true true true true = 0 ∧
    supportLeave 0 24 true true true true true false = 0 := by decide


def plannedExit (continued converted closing assessed : Bool) :=
  (continued || converted || closing, closing && !assessed)
def withdrawalNotice (lead : Nat) (provedEmergency email registered receipt : Bool) :=
  provedEmergency || (decide (90 ≤ lead) && (email || (registered && receipt)))
def exitNotice (sameDay resident rep destinationKnown written appeal : Bool) :=
  sameDay && resident && rep && (!destinationKnown || (written && appeal))
--@ 7585 7586 7587 | 转居住项目与继续营业也适用退出程序，关闭另须评估；挂号缺回执请求不够，居民含在外者及代表同日手递，去向确定还须书面载明申诉权 | 固定退出MassHealth，registered涵两种邮件，紧急例外由机构举证且只测对机关通知，written含新址机构名
theorem withdrawing :
    plannedExit false true false false = (true,false) ∧ plannedExit true false false false = (true,false) ∧
    plannedExit false false true false = (true,true) ∧ withdrawalNotice 89 false true false false = false ∧
    withdrawalNotice 90 false false true false = false ∧ withdrawalNotice 0 true false false false = true ∧
    withdrawalNotice 90 false true false false = true ∧
    exitNotice true true false false false false = false ∧ exitNotice true true true true true false = false ∧
    exitNotice true true true false false false = true := by decide

def newResidentBan (sent day : Nat) (newEligible hospital leave : Bool) :=
  decide (sent < day) && !(newEligible || hospital || leave)
def continuing (relocated servedAtExit : Bool) (violations : Nat) :=
  (!relocated,servedAtExit,violations * 1000)
def reentryBan (voluntary openStill necessary : Bool) (years selected : Nat) :=
  voluntary && openStill && !necessary && decide (years < min selected 5)
--@ 7586 7588 7589 | 发送后禁止新收不含既住转合资格、发送时住院或非医疗假，迁出前继续照护，每次医疗违规千元，生效时仍服务者保号，不等于整体可重入 | 数额为可能罚款，selected为已定禁入年数按通知起算最多五年，必要性由机关认定且只及所需范围，生效日义务按个别会员
theorem remainAndReturn :
    newResidentBan 10 10 false false false = false ∧ newResidentBan 10 11 false false false = true ∧
    newResidentBan 10 11 true false false = false ∧ newResidentBan 10 11 false true false = false ∧
    newResidentBan 10 11 false false true = false ∧ continuing false true 2 = (true,true,2000) ∧
    reentryBan true true false 4 5 = true ∧ reentryBan true true true 4 5 = false ∧
    reentryBan true true false 5 5 = false ∧ reentryBan true true false 4 3 = false := by decide

def pna (request selfSigned repSigned employed related forced : Bool) :=
  (request, selfSigned || (repSigned && !employed && !related), !forced)
def security (held bond kept lost stolen unclear : Bool) :=
  (held && (!bond || !kept),held && (lost || stolen || unclear))
--@ 7590 7591 7595 | 住民书面请求触发代管，员工亲属代理签名无效，强制缴存仍不许；保证债券须购并留院，无法清账单独触发返还 | 固定会员存款入账，自签代表签均存档，清偿分支已是受托人，债券为全部资金担保
theorem authorityAndRisk :
    pna true false true false true false = (true,false,true) ∧
    pna true true false false false true = (true,true,false) ∧
    security true true false false false false = (true,false) ∧
    security true true true false false true = (false,true) := by decide

def accountGates (dollars receiptAge : Nat) (charged collateral pooledOperating : Bool) :=
  (decide (50 < dollars),decide (30 < receiptAge),charged || collateral || pooledOperating)
def pettyCap (accounts : Nat) := min (accounts * 5) 250
--@ 7592 7593 7594 | 代管账户数五十时达到备用现金绝对上限；五十元特别门槛与已设PNA的全部收款三十日入账分开，禁收费借押混同营业款 | 整美元，receiptAge为代收后仍未存入的过日数，未断言小额免存，备用现金非必设，非全体住院人数
theorem pettyLimit (accounts : Nat) :
    (pettyCap accounts = 250 ↔ 50 ≤ accounts) ∧
    (pettyCap accounts < accounts * 5 ↔ 50 < accounts) ∧
    accountGates 50 31 false false false = (false,true,false) ∧
    accountGates 51 30 false true false = (true,false,true) ∧
    accountGates 50 30 true false true = (false,false,true) := by
  unfold pettyCap
  exact ⟨by omega, by omega, by decide⟩

def disburse (request medicare state check signed cannot employee : Bool) :=
  (request && !(medicare || state), !(check || signed), cannot && employee && !check)
def accessWindow (hours days : Nat) := decide (10 ≤ hours ∧ 3 ≤ days)
--@ 7593 7597 | 开放需每周十小时及三日，代付已覆服务不许，支票或签零用凭单免账簿签名，本人不能签现金可由员工见证 | 代付与直接领取分别考察；见证仅称收到现金，不授权支用，向成员开支票与签凭单各为独立例外
theorem pettyRelease :
    accessWindow 10 2 = false ∧ accessWindow 9 3 = false ∧ accessWindow 10 3 = true ∧
    disburse true true false false false false false = (false,true,false) ∧
    disburse true false true false false false false = (false,true,false) ∧
    disburse true false false true false false false = (true,false,false) ∧
    disburse true false false false true false false = (true,false,false) ∧
    disburse true false false false false true true = (true,true,true) := by decide

def records (managed onSite agencyRequest agencyAccess memberRequest : Bool) (workDays : Nat) :=
  (managed && (!onSite || (agencyRequest && !agencyAccess)),managed && memberRequest && decide (1 < workDays))
def annual (managed aggregate allFields statement noTrust : Bool) :=
  if managed then allFields && (!aggregate || statement) else noTrust
--@ 7593 7596 7599 7604 | 不代管虽免该账簿仍报年度零托管，合并账户另附对账单；住户查阅一个工作日与机关随请调阅分列 | 无历史留存负担另计，年度截止依EOHHS，allFields含所需补件，workDays为请求后仍未开放经过的工作日
theorem reportsAndAccess :
    annual false false false false false = false ∧ annual false false false false true = true ∧
    annual true true true false false = false ∧ annual true false true false false = true ∧
    records true true true false true 1 = (true,false) ∧ records true true false false true 2 = (false,true) ∧
    records true false false false false 0 = (true,false) := by decide

def assetAlert (prior balance total : Nat) :=
  (decide (prior < 1800 ∧ 1800 ≤ balance),decide (2000 < total), balance - 2000)
--@ 7598 | 到一千八百提示与可计资产超过两千的风险不是同一事件，机构余额超额可用于照护 | 仅按本条警告文字，prior原低于线，另有可计资产；不推自动失去资格
theorem warningNotLoss (assets : Nat) :
    (assetAlert 1799 1800 (1800+assets)).1 = true ∧
    ((assetAlert 1799 1800 (1800+assets)).2.1 = true ↔ 200 < assets) ∧
    assetAlert 1800 2001 2001 = (false,true,1) := by
  simp [assetAlert]
  omega

def redirect (moved hospitalExit sent : Nat) :=
  (decide (moved ≤ sent ∧ sent ≤ moved + 10), decide (hospitalExit ≤ sent ∧ sent ≤ hospitalExit + 10))
def toCommunity (cash bank check : Nat) (ledger book : Bool) := (ledger || book) && decide (check = cash + bank)
--@ 7600 7601 7602 | 另院转出十日起点与住院不返出院后十日起点不同，返社区交账册或存折且支票含现金和存款 | 另院为新护理机构收款，住院不返寄本人新址，三种路径对照非同时发生
theorem departing :
    redirect 2 9 13 = (false,true) ∧ redirect 2 9 19 = (false,true) ∧
    redirect 2 9 20 = (false,false) ∧ toCommunity 7 80 80 true false = false ∧
    toCommunity 7 80 87 false true = true ∧ toCommunity 7 80 87 false false = false := by decide

def estate (appointed : Bool) (whenAppointed afterFuneral : Nat) :=
  let estateRoute := appointed && decide (whenAppointed ≤ 30)
  (estateRoute && decide (0 < afterFuneral), !estateRoute && decide (0 < afterFuneral), decide (0 < afterFuneral))
--@ 7603 | 三十日内任命与逾期后仍有结余改变汇往遗产代理人或机关路径，零款免提交最终账目但留存继续 | 取死亡后满三十日清算，afterFuneral已减依明细可付丧葬费，及时任命时假定转账获正常执行，无逾留，迟任者另向机关申请
theorem estateRoute :
    estate true 30 70 = (true,false,true) ∧ estate true 31 70 = (false,true,true) ∧
    estate false 0 70 = (false,true,true) ∧ estate true 10 0 = (false,false,false) := by decide


def waiverGate (mass waiver billing cms approved paid : Bool) :=
  mass && waiver && billing && cms && approved && paid
def serviceLocation (residential shared24 sharedDay board : Bool) :=
  !board && (if residential then shared24 && !sharedDay else !shared24 && sharedDay)
def supports (people : Nat) (matched lives immediate familyApproved relief regular : Bool) :=
  decide (people ≤ 2) && matched && lives && (!immediate || familyApproved) && !(relief && regular)
--@ 7941 7943 7944 7945 7971 7972 | 具备教学与生活支持需求也要分居住与社区豁免，前者全天共同生活后者非全天同住，均不得超两人或同日叠报替代与通常日 | 比较两类共同居住服务，residential指ABI-RH或MFP-RS，board仅食宿，familyApproved含各自方案或所需事先批准，匹配含相应机构管理，固定照护者非法定责任人
theorem twoHomes :
    waiverGate true false true true true true = false ∧ waiverGate true true true false true true = false ∧
    waiverGate true true true true false true = false ∧ waiverGate true true true true true false = false ∧
    serviceLocation true true false false = true ∧ serviceLocation true false true false = false ∧
    serviceLocation false false true false = true ∧ serviceLocation false true false false = false ∧
    serviceLocation false false true true = false ∧ supports 2 true true true true true false = true ∧
    supports 2 true true true false false true = false ∧ supports 2 true true false false true true = false ∧
    supports 3 true true false false false true = false := by decide

def planGate (ready provided approved actual : Nat) (listed authorized self tele teleOK evvRequired verified : Bool) :=
  decide (ready ≤ provided ∧ actual ≤ approved) && listed && authorized && self &&
  (!tele || teleOK) && (!evvRequired || verified)
def hearingGate (pending : Nat) (denied modified acted : Bool) :=
  denied || modified || (!acted && decide (30 < pending))
--@ 7948 7949 | 计划不得回填，列明与获批不能替代要求的电子核验及远程许可；三十日届满仍不行动可申诉，非视为批准 | 完整天数31确保已超过30，申请时限另按610.015，EVV与远程范围由适用通告输入，self为指定受益人
theorem silenceNoFunding :
    hearingGate 31 false false false = true ∧ hearingGate 20 false true true = true ∧
    hearingGate 31 false false true = false ∧ planGate 31 30 1 1 true true true false false false false = false ∧
    planGate 30 30 1 2 true true true false false false false = false ∧
    planGate 30 30 1 1 true true true true false true true = false ∧
    planGate 30 30 1 1 true true true false false true false = false ∧
    planGate 30 30 1 1 true true true false false false false = true := by decide

def barred (spouse guardian duty duplicated : Bool) := spouse || guardian || duty || duplicated
def familyTeach (community cohabit unpaid hired familyHome visits proof : Bool) :=
  !hired && proof && visits && (if community then (cohabit || unpaid) && familyHome else unpaid)
--@ 7942 7948 7956 | 为参加者提供服务的法定责任人与培训接受者分开，社区家庭同住或无报酬照护，居住型要求无报酬，在指定场所还须规律外访 | 两例都规律探亲，另测缺失；社区按不住家或不规律访问即排除的文字，居住取所列场所，培训有受益记录，排有偿照护雇员
theorem careVsTrainee :
    barred true false false false = true ∧ barred false true false false = true ∧
    barred false false false true = true ∧ familyTeach true true false false true true true = true ∧
    familyTeach false true false false false true true = false ∧ familyTeach false false true false false true true = true ∧
    familyTeach true false true false false true true = false ∧ familyTeach true true true true true true true = false ∧
    familyTeach false false true false false false true = false := by decide

def plannedDay (interested ready structured : Bool) := structured && (!interested || !ready)
def overlapDay (full community employment prevoc : Bool) :=
  !(full && (community || employment || prevoc))
def dayHours (days community work vocational : Nat) (grant valid inPlan : Bool) :=
  decide (6 * days + community + work + vocational ≤ 156) || (grant && valid && inPlan)
--@ 7954 7957 7968 7975 | 日间整日服务同日排斥社区日间、支持就业或职前，部分日可同日；另算每整日六小时与另三项月合计156小时 | 固定结构化需要，partial只检同日不推小时折算，30日个别例外须获批在期且在方案内，不解除同日禁令
theorem fullNotPartial :
    plannedDay true false true = true ∧ plannedDay false true true = true ∧ plannedDay true true true = false ∧
    overlapDay true true false false = false ∧ overlapDay true false true false = false ∧
    overlapDay true false false true = false ∧ overlapDay false true false false = true ∧
    dayHours 20 20 10 6 false false false = true ∧ dayHours 20 20 10 7 true true false = false ∧
    dayHours 20 20 10 7 true false true = false ∧ dayHours 20 20 10 7 true true true = true := by decide

def prevoc (rehab explicit integrated documented : Bool) := rehab && !explicit && integrated && documented
def employ (sheltered disabilityNeeded normal incentive documented : Bool) :=
  !sheltered && disabilityNeeded && !normal && !incentive && documented
--@ 7968 7975 | 职前康复排直接就业训练，混合工作场所只付残障所需，常规督导和补贴排除，二者另存其他计划不可得证明 | documented同时排除Rehabilitation Act §110资金及IDEA计划，庇护工场为完全由残障者组成
theorem vocation :
    prevoc true true true true = false ∧ prevoc true false true false = false ∧
    prevoc true false true true = true ∧ employ true true false false true = false ∧
    employ false true true false true = false ∧ employ false true false true true = false ∧
    employ false true false false false = false ∧ employ false true false false true = true := by decide

def weekly (homemaker homeAide personal companion individual support : Nat) (exception : Bool) :=
  decide (homemaker + homeAide + personal + companion + individual + support ≤ 84) || exception
def individualOnly (homemaker homeAide personal companion individual support : Nat) :=
  homemaker ≤ 84 ∧ homeAide ≤ 84 ∧ personal ≤ 84 ∧ companion ≤ 84 ∧ individual ≤ 84 ∧ support ≤ 84
--@ 7950 7960 7961 7963 7967 7976 | 六类服务各自不过84仍合计超限的精确条件，逐项检查只会误放；有效例外另列 | 固定ABI-N或MFP-CL，独立时段、无重复服务、其他资格已足，例外为90日机制下获准覆盖该组合且列入照护计划
theorem jointBudget (h a p c i s : Nat) :
    (weekly h a p c i s false = true → individualOnly h a p c i s) ∧
    ((individualOnly h a p c i s ∧ weekly h a p c i s false = false) ↔
      individualOnly h a p c i s ∧ 84 < h+a+p+c+i+s) ∧
    weekly 18 22 10 14 10 10 false = true ∧ weekly 18 22 10 14 10 11 false = false ∧
    weekly 18 22 10 14 10 11 true = true := by
  simp [weekly,individualOnly]
  omega

def varyingTwo (x y : Nat) := weekly 0 x y 0 0 0 false = true
--@ 7960 7967 | 仅两种服务在无例外时，各轴可行投影均为零到84，但逐轴乘积会多接收共同过量方案 | 第二项为豁免个人照护，第一项为持证RN督导且超州计划的家庭助理；限定每对在该小时约束之外的门槛，未声称现实全部可同时授权
theorem sameProjections (n : Nat) :
    ((∃ y, varyingTwo n y) ↔ n ≤ 84) ∧ ((∃ x, varyingTwo x n) ↔ n ≤ 84) ∧
    varyingTwo 44 0 ∧ varyingTwo 0 41 ∧ ¬ varyingTwo 44 41 := by
  simp [varyingTwo,weekly]
  constructor
  · exact ⟨by rintro ⟨y,h⟩; omega, fun h => ⟨0,by omega⟩⟩
  · exact ⟨by rintro ⟨x,h⟩; omega, fun h => ⟨0,by omega⟩⟩

def hourException (purpose granted ninety written : Bool) := purpose && granted && ninety && written
def homeAide (rn exceeds : Bool) := rn && exceeds
def individualTraining (documented aroundClock : Bool) := documented && !aroundClock
def personalCare (adl duplicative : Bool) := adl && !duplicative
def companion (goal recreational : Bool) := goal && !recreational
--@ 7950 7960 7963 7967 | 90日例外需目的、批准、期间和计划，不会豁免陪伴非消遣、助理持证督导与超州计划、个人照护不重复、个别支持非全天 | 其余必要性与独立生活条件已足，purpose含等待转居住型，超州计划可为量时或范围任一
theorem capNotEligibility :
    hourException true false true true = false ∧ hourException true true false true = false ∧
    hourException true true true false = false ∧ hourException true true true true = true ∧
    companion true true = false ∧ homeAide false true = false ∧ homeAide true false = false ∧
    individualTraining true true = false ∧ personalCare true true = false := by decide

def domestic (rare unusual temporary absent capable leaseChecked rental : Bool) :=
  (!capable && rare && unusual && (!rental || leaseChecked),!capable && temporary && absent)
def laundry (needs atSameTime includesWash : Bool) := needs && !(atSameTime && includesWash)
def meals (privateHome storage : Bool) (mealsCount days : Nat) :=
  privateHome && decide (mealsCount ≤ days) && (decide (mealsCount ≤ 1) || storage)
--@ 7953 7959 7961 7964 | 租屋罕见杂务需审租约，短期家务另看通常负责人，重叠洗衣按同一时刻；私宅配送可合送但每日一份 | capable含可做或另有责任者，absent含负责者暂时不能，配送按所列不同供应日每日至多一份且未另供餐
theorem domesticCare :
    domestic true true true true false false true = (false,true) ∧
    domestic true true false true false true true = (true,false) ∧
    domestic true true true true true true true = (false,false) ∧
    laundry true true true = false ∧ laundry true false true = true ∧ laundry true true false = true ∧
    meals true true 2 2 = true ∧ meals true true 2 1 = false ∧ meals true false 2 2 = false ∧
    meals false true 1 1 = false := by decide

def indep (owner duplicate : Bool) := !owner && !duplicate
def supportAide (independent shared : Bool) := !independent && !shared
--@ 7962 7976 | 独立生活支持禁止服务者拥有楼宇或重复服务，支持型居家助理即使未超小时也不得叠独立或共同居家支持 | 前者已需间歇预定及非预定协助，后者满足ADL与IADL和相关照护需要
theorem homeRestrictions :
    indep true false = false ∧ indep false true = false ∧ indep false false = true ∧
    supportAide true false = false ∧ supportAide false true = false ∧ supportAide false false = true := by decide


structure Visit where
  rest : Bool
  anotherProgram : Bool
  otherPayerCare : Bool
  familyCare : Bool
  responsibleCare : Bool
  waiverDuplicate : Bool
  planDuplicate : Bool

def rejectedBefore (f : Visit) :=
  f.anotherProgram || f.otherPayerCare || f.familyCare || f.responsibleCare
def added (f : Visit) := f.waiverDuplicate || f.planDuplicate
def comparison (date : Nat) (f : Visit) :=
  f.rest && !rejectedBefore f && !(decide (20250101 ≤ date) && added f)
--@ 7948 | 仅插入.408(C)(5)后的结果变化充要条件，已被另一项目或其他支付来源、家庭、法定照护重复排除的申请不会再被改变 | 2022与2025历史文本按有效日期比较，rest为其他门槛固定的受控反事实，日期为有效日历码，不代投其他同期修订
theorem changedExactly (f : Visit) :
    (comparison 20241231 f ≠ comparison 20250101 f) ↔
      f.rest = true ∧ rejectedBefore f = false ∧ added f = true := by
  unfold comparison
  cases f.rest <;> cases rejectedBefore f <;> cases added f <;> decide

--@ 7948 | 任意申请域上结果全同恰当且仅当域中每项新增排除都被旧排除或其他门槛吸收 | 无需申请域有限，无需重复一词预设完全同义；不把同一豁免内重复自动当成正在接受另一个项目
theorem unchangedOn (domain : Visit → Prop) :
    (∀ f, domain f → comparison 20241231 f = comparison 20250101 f) ↔
      ∀ f, domain f → f.rest = true → added f = true → rejectedBefore f = true := by
  constructor
  · intro h f hf r a
    apply Classical.byContradiction
    intro hn
    exact (changedExactly f).mpr ⟨r, Bool.eq_false_iff.mpr hn, a⟩ (h f hf)
  · intro h f hf
    apply Classical.byContradiction
    intro hn
    obtain ⟨r,b,a⟩ := (changedExactly f).mp hn
    exact Bool.false_ne_true (b.symm.trans (h f hf r a))

--@ 7948 | 同一豁免内两项重复但无他源照护是可能区分点，州计划若已属其他支付方则无差；仅另一项目也已排除 | 构造布尔输入界定解释和数据清洗义务，未断言真有全过其他门槛的申请、历史上获付或存在违法
theorem oneSource :
    let same : Visit := ⟨true,false,false,false,false,true,false⟩
    let outside : Visit := ⟨true,false,true,false,false,false,true⟩
    let two : Visit := ⟨true,true,false,false,false,false,false⟩
    comparison 20241231 same = true ∧ comparison 20250101 same = false ∧
    comparison 20241231 outside = false ∧ comparison 20250101 outside = false ∧
    comparison 20241231 two = false ∧ comparison 20250101 two = false := by decide

def respite (unpaid paidStaff otherHelp : Bool) := unpaid && !paidStaff && !otherHelp
def transition (beforeDays : Nat) (necessary approved deposit monthlyRent : Bool) :=
  necessary && approved && deposit && !monthlyRent && decide (beforeDays ≤ 180)
def facilityException (key : Nat) (numeric least : Bool) :=
  least && (if numeric then decide (key = 427 ∨ key = 435) else decide (key = 430 ∨ key = 438))
--@ 7947 7948 7967 7970 7975 7978 | .407及.408(C)(4)按服务名称和只按旧号筛机构例外，喘息和过渡押金与个人护理、支持就业落在相反方向 | 仅比较住院排除的入口，不声称就业等在院可付，least为最低可比成本；过渡取出院前费用且无其他排除，押金为必要租赁保证金
theorem changedReferences :
    respite true false false = true ∧ respite true false true = false ∧ respite false true false = false ∧
    transition 180 true true true false = true ∧ transition 181 true true true false = false ∧
    transition 3 true true false true = false ∧ facilityException 430 false true = true ∧
    facilityException 430 true true = false ∧ facilityException 438 false true = true ∧
    facilityException 438 true true = false ∧ facilityException 427 true true = true ∧
    facilityException 427 false true = false ∧ facilityException 435 true true = true ∧
    facilityException 435 false true = false ∧ facilityException 438 false false = false := by decide

def depositPath (days : Nat) (base least numeric : Bool) :=
  base && transition days true true true false && facilityException 438 numeric least
--@ 7947 7948 7978 | 尚住护理院的过渡押金，按名称与机械查号的差异恰在最低成本、其余条件满足且离出院不超180日 | 仅比较院内排除的一处转引，固定必要已授权、有效事先计划、押金非租金、MRC为支付方，未推付款决定
theorem advanceRange (days : Nat) (base least : Bool) :
    (depositPath days base least false ≠ depositPath days base least true) ↔
     base = true ∧ least = true ∧ days ≤ 180 := by
  cases base <;> cases least <;> simp [depositPath,facilityException,transition]

def addition (essential independence code landlord group extra required : Bool) :=
  essential && independence && code && !landlord && !group && (!extra || required)
def improvement (key : Nat) (numeric : Bool) :=
  if numeric then decide (key = 417 ∨ key = 435) else decide (key = 418 ∨ key = 438)
--@ 7948 7958 | 住宅扩面为轮椅通行所必需仍须过建筑规范、房东责任与机构场所排除；改善一般排除中.417旧号与现.418错位 | 私宅改造，固定非普适维修且直接受益，非过渡费用，名称与编号只测.408(C)(9)入口
theorem bathroom :
    addition true true true false false true true = true ∧ addition true true true false false true false = false ∧
    addition true true true true false true true = false ∧ addition true true true false true true true = false ∧
    improvement 418 true = false ∧ improvement 418 false = true := by decide

def livingMix (assisted res shared : Bool) :=
  !(assisted && res || assisted && shared || res && shared)
def residentialCare (staffed family eligible approvedNeeded approved : Bool) :=
  staffed && (!family || eligible && (!approvedNeeded || approved))
def assistedCare (onSite skilled24 board : Bool) := onSite && !skilled24 && !board
--@ 7951 7969 7972 | 三类居住服务两两互斥，全天候应答不同于全天专业照护，直系亲属同住有各自资格与适用授权例外 | 居住训练为机构经营全天配员，直系亲属亦合资格，.429及.432相应提供者由DDS支付
theorem threeResidential :
    livingMix true true false = false ∧ livingMix false true true = false ∧ livingMix true false true = false ∧
    assistedCare true true false = false ∧ assistedCare true false false = true ∧
    residentialCare true true true false false = true ∧ residentialCare true true true true false = false ∧
    residentialCare true true false false false = false := by decide

def assistTech (internet recreation equipment transitionUsed : Bool) :=
  !internet && !recreation && !equipment && !transitionUsed
def medicalDevice (standard tested medical pharmacy durable medicare : Bool) :=
  standard && tested && medical && !(pharmacy || durable || medicare)
--@ 7952 7974 7978 | 远程所需设备与网络费分开，辅助技术设备不得与过渡及专门设备重复，后者排药房耐用设备与可得Medicare | 设备符合安装与适用认证，equipment和transitionUsed为同一设备，过渡项对已通过辅助技术取得者也有反向排除
theorem differentItems :
    assistTech false false false false = true ∧ assistTech true false false false = false ∧
    assistTech false false false true = false ∧ assistTech false false true false = false ∧
    medicalDevice true true true false false false = true ∧ medicalDevice true false true false false false = false ∧
    medicalDevice true true true true false false = false ∧ medicalDevice true true true false true false = false ∧
    medicalDevice true true true false false true = false := by decide

def navigation (need blocks detailed allUnits : Bool) := need && blocks && detailed && allUnits
def peer (hours : Nat) (teaches counseling skills recordBenefit : Bool) :=
  decide (hours ≤ 16) && teaches && !counseling && skills && recordBenefit
--@ 7955 7966 | 行为健康导航须需求影响获得基本医疗且留服务细目和单位，朋辈训练限周十六小时需受益记录、排咨询 | 分别测试支付及记录，不把记录缺项自动等同拒付，未将.441误当现版一般记录章
theorem supportDocumentation :
    navigation true false true true = false ∧ navigation true true true false = false ∧
    navigation true true true true = true ∧ peer 16 true false true true = true ∧
    peer 17 true false true true = false ∧ peer 16 true true true true = false ∧
    peer 16 true false true false = false := by decide

def ride (cap riders : Nat) (driver insured rmv appropriate access secured trained tripRecord : Bool) :=
  driver && insured && rmv && appropriate && (!access || (secured && trained)) &&
    decide (riders ≤ cap) && tripRecord
def orientation (impaired blind travelTime : Bool) := (impaired || blind) && !travelTime
def carChange (primary approved familyNew provider caregiver purchase : Bool) :=
  primary && approved && familyNew && !provider && !caregiver && !purchase
--@ 7965 7979 7980 7984 | 视障定向训练不含路途时间；运送另受载客、设备培训和逐趟里程等记录要求，新车本身与家庭新车适配分列 | 固定方案内活动及援助目的，适配已过金额上限审查，familyNew仅家庭购买租赁新车子集，approved为MRC批准
theorem accessibleTravel :
    orientation true false true = false ∧ orientation false true false = true ∧
    ride 4 4 true true true true true true true true = true ∧ ride 4 5 true true true true true true true true = false ∧
    ride 4 4 true true true true true true false true = false ∧ ride 4 4 true true true true false false false false = false ∧
    carChange true true true false false true = false ∧ carChange true true true false false false = true ∧
    carChange true true true false true false = false := by decide

def skilled (visits : Nat) (approved duplicate inScope : Bool) :=
  inScope && !duplicate && (decide (visits ≤ 1) || approved)
def occupation (needsSkill therapist assistant supervised direct alternative : Bool) :=
  needsSkill && (therapist || (assistant && supervised)) && direct && !alternative
--@ 7973 7977 | 专业护理周一次的临时例外不解重复限制，职业治疗可用受督导持证助手且其他指定项目不得已覆盖 | 临时例外为适用目的已授权，inScope含州执业规范，职业治疗固定维持功能所需、已列计划
theorem trainedCare :
    skilled 1 false false true = true ∧ skilled 2 false false true = false ∧
    skilled 2 true false true = true ∧ skilled 2 true true true = false ∧
    occupation true false true false true false = false ∧ occupation true false true true true false = true ∧
    occupation true true false false true true = false := by decide

def setting (dds integrated federal operated zoning : Bool) :=
  dds && integrated && federal && (!operated || zoning)
def hire (references experience checked assessed qualified : Bool) :=
  references && experience && checked && assessed && qualified
--@ 7981 7982 | 服务场地须社区融合及联邦标准，提供者拥有或运营场地另审区划；查犯罪记录还需判断是否不适任 | 取机构运营、有雇员的.404(D)提供者，人员任前审核的必要项，不推有记录即禁，不依.442首句将所有人视作运输者
theorem premisesAndStaff :
    setting true false true true true = false ∧ setting true true true true false = false ∧
    setting true true true true true = true ∧ hire true true true false true = false ∧
    hire true true false true true = false ∧ hire true true true true true = true := by decide

def hcbsExit (leadReceived : Nat) (registered receipt handSame : Bool) :=
  decide (90 ≤ leadReceived) && registered && receipt && handSame
def disaster (proven immediate : Bool) (followUp : Nat) := proven && immediate && decide (followUp ≤ 3)
--@ 7586 7983 | 寄出提前九十日但次日才收到，护理院与HCBS计划退出通知筛选不同，后者突发还须立即电话及三日书面 | 普通均挂号并请求回执，HCBS同日手递且其他关闭通知合规，只比通知条款，不替代协调转移
theorem sendOrReceive (lead transit : Nat) :
    (withdrawalNotice lead false false true true ≠ hcbsExit (lead-transit) true true true ↔
      90 ≤ lead ∧ lead < 90 + transit) ∧
    disaster true true 3 = true ∧ disaster true true 4 = false ∧ disaster true false 3 = false := by
  simp [withdrawalNotice,hcbsExit,disaster]
  omega


def hipaaRule (issued implementation applies contrary : Bool) :=
  issued && implementation && applies && contrary
def claimChannel (approved electronic designated : Bool) := designated && (approved || electronic)
--@ 7455 7456 7526 | 通用账务电子提交缺已准豁免时纸件被拒，HIPAA实施指引仅在实际发布且适用时才有专门冲突优先 | 后者只筛.103(B)的明示控制分支，非称存在抵触文件；其他联邦一致解释及具体行业规定仍须审查
theorem controllingGuide :
    claimChannel false false true = false ∧ claimChannel true false true = true ∧
    claimChannel true false false = false ∧ hipaaRule true false true true = false ∧
    hipaaRule true true false true = false ∧ hipaaRule true true true true = true := by decide

def parity (annual sub ceo cmo compliant explicit list remedy : Bool) :=
  annual && sub && ceo && cmo && explicit && (compliant || list && remedy)
def grievance (believes verbal written : Bool) := believes && (verbal || written)
def choice (native managed covered indian : Bool) := native && managed && covered && indian
def bhContractor (listedPlan excluded selected : Bool) := !listedPlan && (!excluded || selected)
--@ 7463 7466 7467 | 所列四类计划有原住民合资格机构选择支付与心理平等审查义务，排除.124承包人路径不消灭口头申诉 | 固定MCO等四类合同范围，sub含分包与管理，explicit依结论如实声明，违规须列措施，其他被排管理照护者另查是否参加行为合同
theorem healthParity :
    choice true true true true = true ∧ choice true true true false = false ∧
    bhContractor true false false = false ∧ bhContractor false true false = false ∧
    bhContractor false true true = true ∧ grievance true true false = true ∧
    parity true true true false true true false false = false ∧
    parity true true true true false true true false = false ∧
    parity true true true true false true true true = true ∧ parity true false true true true true false false = false := by decide

def imagingFree (aco circle advanced idtf : Bool) :=
  (aco && circle) || !(advanced || idtf)
def proceduralHearing (exhausted toldNotNeeded procedural disputedFact : Bool) :=
  (exhausted || toldNotNeeded) && (!procedural || disputedFact)
--@ 7464 7465 7792 | PCC与初级保健ACO的普通影像免转介不及MRI等和独立检测中心，ACO圈内另有例外；适用承包人付款程序拒绝若争事实可申请听证 | 仅比较各自合同路径，圈内取独立适用读法；听证另固定610.032(B)(4)给付范围争议和管理照护承包人的拒绝，非认定PCC即该承包人
theorem referralVsReview :
    imagingFree false false false false = true ∧ imagingFree false false true false = false ∧
    imagingFree true false false true = false ∧ imagingFree true true false false = true ∧
    proceduralHearing true false true false = false ∧ proceduralHearing true false true true = true ∧
    proceduralHearing false false true true = false ∧ proceduralHearing false true true true = true := by decide

def acuteReview (court aid other deniedBefore partBOnly : Bool) :=
  !(court || aid || other && !deniedBefore && !partBOnly)
def electiveScreen (applies elective : Bool) (days : Nat) (unable pre byFive reason : Bool) :=
  !applies || !elective || decide (7 ≤ days) || (unable && pre && byFive && reason)
def paymentReview (arrival moreArrival : Nat) (missing written full : Bool) (reconsiderDay : Nat) :=
  (decide (17 < arrival) || (missing && decide (17 < moreArrival)),
   written && full && decide (reconsiderDay ≤ 33))
--@ 7486 7487 7488 | 州外急症医院同受审查；他付方入院前已拒或仅Part B不走该豁免，择期不足七日须事前次日五点前说明，付款前病历与补件各17日，拒后复核33日 | 固定抽中，记录每次自请求标日，复核自拒付标日，首位仅程序拒付，第二位为若拒后可请求复核，其他授权不免
theorem inpatientClocks :
    acuteReview false false true false false = false ∧ acuteReview false false true true false = true ∧
    acuteReview false false true false true = true ∧ acuteReview true false false false false = false ∧
    electiveScreen true true 6 true true true true = true ∧ electiveScreen true true 6 true false true true = false ∧
    electiveScreen true true 6 true true false true = false ∧ electiveScreen true false 0 false false false false = true ∧
    paymentReview 17 18 true true true 33 = (true,true) ∧ paymentReview 18 0 false true true 34 = (true,false) ∧
    paymentReview 17 17 true true false 33 = (false,false) := by decide

def ownership (direct through inside : Nat) :=
  decide (500 ≤ 100 * direct + through * inside)
def disclose (omitted misstate contractInForce : Bool) :=
  (contractInForce && (omitted || misstate), omitted)
def groupApply (legal sole beneficial staff suspended exceptionAllowed : Bool) :=
  legal && !sole && (beneficial || staff) && (!suspended || exceptionAllowed)
def contractPath (complete eligible noBar : Bool) := complete && eligible && noBar
--@ 7490 7496 7497 7498 7501 | 间接比例相乘并合直接比例达5%，漏报可撤销及另有拒签解约裁量；集团须合法非独资及利益或人员条件，获准后才供合同 | 整数百分比，两级持有无其他归属，仅.221定义阈值；omitted限必披露，例外只对.212(A)(10)(c)且机关已行使裁量，合同生效另待双方签署
theorem disclosureChain :
    ownership 0 10 80 = true ∧ ownership 0 80 5 = false ∧ ownership 1 80 5 = true ∧
    disclose true false true = (true,true) ∧ disclose false true true = (true,false) ∧
    groupApply true true true true false false = false ∧ groupApply true false false true true false = false ∧
    groupApply true false true false true true = true ∧ contractPath true true false = false := by decide

def convictionGround (entered program integrity directRole linkedConvictedProvider : Bool) :=
  entered && (program || integrity) && (directRole || linkedConvictedProvider)
def changeBreach (days : Nat) (writing : Bool) := !(writing && decide (days ≤ 14))
--@ 7496 7498 7499 | 已入刑事有罪判决虽上诉仍计，特定代理人或与被判机构的既往身份可构成拒签依据；申请信息变化十四日书面另审 | entered含上诉待决，directRole包括被授权可约束机构的代理，linked指提供者本人等曾为被判机构代理等，integrity为机关判断，不推必然解约
theorem judgments :
    convictionGround true true false true false = true ∧ convictionGround true false true false true = true ∧
    convictionGround false true true true false = false ∧ convictionGround true false false true true = false ∧
    changeBreach 14 true = false ∧ changeBreach 14 false = true ∧ changeBreach 15 true = true := by decide

def eligibleClaim (approvedGroup practitionerMatched assignedSite notCompensated nobodyElse : Bool) :=
  approvedGroup && practitionerMatched && assignedSite && notCompensated && nobodyElse
def duplicateRisk (sameService singleRate split compensated : Bool) :=
  sameService || (singleRate && split) || compensated
--@ 7498 7500 7508 7525 7526 7529 | 多地点集团须实际执业者获准且号码匹配，另有报酬者个人不得报，跨提供者重复申报和拆分单价服务有违规风险 | 集团案件固定另有报酬及已报均无，仅比较号码和资格；个人案例另设且无特许，未识别超付也可处罚
theorem claimIdentity :
    eligibleClaim false true true true true = false ∧ eligibleClaim true false true true true = false ∧
    eligibleClaim true true false true true = false ∧ eligibleClaim true true true true true = true ∧
    duplicateRisk true false false false = true ∧ duplicateRisk false true true false = true ∧
    duplicateRisk false false false true = true ∧ duplicateRisk false false true false = false := by decide

def lateGoods (eligible : Bool) (orderDelay : Nat) (dates noOtherPay attempted : Bool) :=
  eligible && decide (orderDelay ≤ 7) && dates && noOtherPay && attempted
def npi (required shown enrolled : Bool) := !required || (shown && enrolled)
--@ 7502 | 定制品送达前失资格特别分支，最后访视后第七日订制须证双日期、试交且未收额外款；需要NPI另须列出且已登记 | 仅.231(B)特殊条件，不解(D)一般文字与失资格关系，不判当然给付，fabricated取必要访视后首项实质步骤
theorem fitting :
    lateGoods true 7 true true true = true ∧ lateGoods true 8 true true true = false ∧
    lateGoods true 7 false true true = false ∧ lateGoods true 7 true false true = false ∧
    lateGoods true 7 true true false = false ∧ npi true true false = false ∧ npi true false true = false := by decide

def hybridOutpatient (inState : Bool) (medicaid stateRate comparable median : Nat) :=
  if inState then median else min medicaid (min stateRate comparable)
def highVolume (discharges : Nat) := decide (100 ≤ discharges)
--@ 7503 7504 | 跨州慢性病等医院州外门诊取三率最低，州内门诊转相似医院州内成本收费比中位；州外急症另看百例门槛 | 仅比较相同计量比率示例，非住院，州外非急症已交现行表；百例为机关提前至少90日确定的最近完整联邦财年
theorem hybridRates :
    hybridOutpatient false 95 78 80 86 = 78 ∧ hybridOutpatient true 95 78 80 86 = 86 ∧
    hybridOutpatient false 65 78 80 86 = 65 ∧ highVolume 99 = false ∧ highVolume 100 = true := by decide

def sanctionable (current former breach : Bool) := (current || former) && breach
def exposure (instances days amount : Nat) := max (100*instances) (max (100*days) (3*amount))
def mitigate (same brief few clean : Bool) (total : Nat) :=
  same && brief && few && clean && decide (total < 1000)
def immediateSanction (danger integrity notice : Bool) := notice && (danger || integrity)
--@ 7454 7508 7509 7510 | 原参与者仍属.235至.240提供者，违规可独立罚，三项最大为上限，一千元恰不满足小额减轻；同时限制须另有危险或诚信风险 | 数额为整美元单一相关索赔可付额，不叠加；mitigate仅(B)(1)，不排其他酌情，notice已详载指控拟制裁，持续参与风险例仅现参与者
theorem fineBound (days amount : Nat) :
    (exposure 1 days amount = 3*amount ↔ 100 ≤ 3*amount ∧ 100*days ≤ 3*amount) ∧
    sanctionable false true true = true ∧ sanctionable false false true = false ∧
    exposure 1 4 120 = 400 ∧ exposure 1 1 150 = 450 ∧
    mitigate true true true true 999 = true ∧ mitigate true true true true 1000 = false ∧
    immediateSanction false false true = false ∧ immediateSanction false true true = true := by
  unfold exposure
  exact ⟨by omega, by decide⟩

def returnDue (identified costDue : Nat) (reconciled : Bool) :=
  if reconciled then max (identified + 60) costDue else identified + 60
def sampleReview (rateAdjustment representative valid : Bool) := !rateAdjustment && representative && valid
def recoup (rateChanged arranged : Bool) := rateChanged && !arranged
--@ 7505 7506 7507 7520 7521 | 识别超付六十日或适用成本报告较晚日；费率调整不按一般抽样追缴，书面异议不自动止付，无另订还款则未来款冲抵 | 一般返款同时书面说明，样本须统计有效且具代表，费率调整走.259，arranged须依.260(H)已达成
theorem correctProcedure (identified costDue : Nat) :
    (returnDue identified costDue true ≠ returnDue identified costDue false ↔ identified + 60 < costDue) ∧
    sampleReview true true true = false ∧ sampleReview false true false = false ∧
    sampleReview false true true = true ∧ recoup true false = true ∧ recoup true true = false := by
  simp [returnDue,sampleReview,recoup]
  omega

def dispute (days : Nat) (written detailed incentive sanction amount reasons : Bool) :=
  decide (days ≤ 30) && written && detailed && (!incentive || amount) && (!sanction || reasons)
def rateCorrection (sent reply : Nat) (detailed : Bool) :=
  (decide (sent ≤ 30) && detailed, decide (sent ≤ 30 ∧ 30 < reply) && detailed)
--@ 7489 7507 7510 7520 | 同为三十日，激励款须明列所争金额，制裁须解释异议，一般超付逐项答，费率更正后另起机关答复时钟 | 前三者自通知标日至收到，费率自汇款通知签发及时提交再自收件，其他必要文件齐全，第二项表示答复已逾
theorem disputeTracks :
    dispute 30 true true true false false true = false ∧ dispute 30 true true false true true false = false ∧
    dispute 30 true true false false false false = true ∧ dispute 31 true true false false true true = false ∧
    rateCorrection 30 31 true = (true,true) ∧ rateCorrection 31 31 true = (false,false) := by decide

def withhold (sameOwnerNow sameOwnerBefore notice believed : Bool) :=
  (sameOwnerNow || sameOwnerBefore) && notice && believed
def stillHeld (days : Nat) (over sanction finalDecision recovered : Bool) :=
  if over || sanction then !(finalDecision && recovered) else decide (days < 90)
def investigate (suspectEligibility card otherProvider request : Bool) :=
  (suspectEligibility || card || otherProvider, request)
--@ 7454 7519 7522 | 先后共同控制也可书面扣款，无两类通知九十日终止，有通知则终局及全部回收才止；疑卡冒用须及时报且配合调查 | .249(B)已实际扣款，over及sanction为届满前已发相应通知；.261独立，不将怀疑当作认定或自动扣款，索赔仍按时交
theorem withheld :
    withhold false true true true = true ∧ withhold true true false true = false ∧
    stillHeld 90 false false false false = false ∧ stillHeld 91 true false true false = true ∧
    stillHeld 91 false true true true = false ∧ investigate false true false false = (true,false) ∧
    investigate false false false true = (false,true) := by decide


def arranged (hardship request proof approval written : Bool) := hardship && request && proof && approval && written
--@ 7520 7521 | 困难证明及申请不足以停止未来款逐笔抵扣，机关同意书面安排后该默认路径让位 | 仅.259(B)费率调整与.260(H)，另约仍为全额偿还，不是免债
theorem installment :
    recoup true (arranged true true true false false) = true ∧
    recoup true (arranged true true true true true) = false := by decide

def claimsWaiver (totalTwelve outage : Nat) (natural noAccess : Bool) :=
  decide (totalTwelve < 12 * 20) || (natural && decide (5 ≤ outage)) || noAccess
def waiverSteps (pending lead : Nat) (first : Bool) :=
  (decide (30 < pending),decide (30 ≤ lead),!first)
--@ 7526 | 十二个月均量少于二十或特定停用达五营业日或无网络任一可进豁免，未补件三十日后拒绝，续请提前三十日与收费分列 | 其他申请理由固定无，nature含公用事业施工，已签发有效期十二个月，第三位仅可收费
theorem paperRequest :
    claimsWaiver 239 0 false false = true ∧ claimsWaiver 240 4 true false = false ∧
    claimsWaiver 240 5 true false = true ∧ claimsWaiver 240 0 false true = true ∧
    waiverSteps 30 29 true = (false,false,false) ∧ waiverSteps 31 30 false = (true,true,true) := by decide

def specialReview (description purchase invoice adequate : Bool) :=
  description && (!purchase || invoice) && adequate
def teaching (personal joint resident present student : Bool) :=
  personal || joint || (resident && present && !student)
--@ 7523 7524 | 个别审定的教学环境医师服务须有详报及足够材料，关键环节由教师、共同或教师在场的住院医完成，医学生不能替位 | 固定IC项目、教师实际认定关键环节、joint限合格住院医共同完成，非仅督导；另测采购项目需发票
theorem teachingRecord :
    teaching false false true true false = true ∧ teaching false false true false false = false ∧
    teaching false false false true true = false ∧ teaching false true false false false = true ∧
    specialReview true false false false = false ∧ specialReview true true false true = false ∧
    specialReview true true true true = true := by decide

def authorization (covered required specific : Bool) := if covered then required else specific
def incomplete (days : Nat) := decide (14 < days)
def standardRide (safe : Nat) := min 7 safe
def paDate (sent stated : Nat) (otherwiseSet : Bool) := if otherwiseSet then stated else sent
--@ 7527 | 无需事前许可或不承保且无特准不处理，标准运输依紧迫性缩短，补件十四日过后按现有材料决定，获准默认通知发出日 | 非急诊医院至后急性照护等特殊运输及加急另算，safe为避免严重迫近风险最长容许天数，非自动拒付
theorem priorRequest :
    authorization true false false = false ∧ authorization false true false = false ∧
    authorization false false true = true ∧ standardRide 2 = 2 ∧ standardRide 11 = 7 ∧
    incomplete 14 = false ∧ incomplete 15 = true ∧ paDate 14 18 false = 14 ∧ paDate 14 18 true = 18 := by decide

def clock (received last : Nat) := decide (last ≤ received ∧ received ≤ last + 90)
def outstateTimely (applied submitted : Nat) (medical approved : Bool) :=
  medical && approved && decide (applied ≤ 90 ∧ submitted ≤ 90)
def eligibleDelay (retro failed authorized : Bool) := retro || failed || authorized
--@ 7502 7530 | 连续服务从最后日计九十日，追溯资格可申请超期豁免；未登记州外例按服务至登记申请和批准通知至申报两段各九十日 | .109已符合作medical，非QMB，.231(D)日核验与其他要件另审，eligibleDelay不保证豁免
theorem twoNineties :
    clock 97 7 = true ∧ clock 97 6 = false ∧ eligibleDelay true false false = true ∧
    eligibleDelay false false false = false ∧ outstateTimely 90 90 true true = true ∧
    outstateTimely 91 1 true true = false ∧ outstateTimely 1 91 true true = false ∧
    outstateTimely 1 1 true false = false := by decide

def afterInsurer (sinceLatest months : Nat) := decide (sinceLatest ≤ 90 ∧ months ≤ 18)
def ordinaryPrevious (initial denial corrected : Bool) (months : Nat) :=
  initial && denial && corrected && decide (months ≤ 12)
def statuteScreen (months : Nat) := decide (months ≤ 12)
--@ 7530 7531 7532 | 他保最终处置后90日且服务后18月的及时入口可超过普通十二月筛选；若取服务月末同日历日首报，精确分歧区间为13至18月 | 取各月末、服务月末、整月观测，statuteScreen仅§38另有上限的一侧测试，非主张可获付；普通更正排.313及.323
theorem laterLimit (sinceLatest months : Nat) :
    (afterInsurer sinceLatest months = true ∧ statuteScreen months = false ↔
      sinceLatest ≤ 90 ∧ 13 ≤ months ∧ months ≤ 18) ∧
    afterInsurer 28 13 = true ∧ afterInsurer 91 13 = false ∧ afterInsurer 28 19 = false ∧
    ordinaryPrevious true true true 13 = false ∧ ordinaryPrevious true true true 12 = true := by
  simp [afterInsurer,statuteScreen,ordinaryPrevious]
  omega

def finalAppeal (months denialDays : Nat) (insurer firstTimely exhausted agencyError channel : Bool) :=
  firstTimely && exhausted && agencyError && channel &&
    decide ((if insurer then 18 else 12) < months ∧ months ≤ 36 ∧ denialDays ≤ 30)
def factual (material evidence needHearing : Bool) := material && evidence && needHearing
def hearingForm (chapter30 formal asModified : Bool) := chapter30 && formal && asModified
--@ 7516 7526 7532 7537 | 最终截止申诉限先按时申报已尽更正、已过12或18月但未过36月、首次该拒绝后30日及机关过错，听证另核事实与正式程序 | 申诉证据完备，channel含有效电子豁免，申诉机关依证据优势；事实争议只准请求，不保证召开，正式听证适用.244至.248
theorem finalAppealGate :
    finalAppeal 13 30 false true true true true = true ∧ finalAppeal 13 30 true true true true true = false ∧
    finalAppeal 36 30 true true true true (claimChannel true false true) = true ∧
    finalAppeal 37 30 true true true true true = false ∧ finalAppeal 36 31 true true true true true = false ∧
    finalAppeal 36 30 true true false true true = false ∧ finalAppeal 36 30 true true true false true = false ∧
    factual true true false = false ∧ factual true true true = true ∧ hearingForm true true false = false := by decide

def residual (liability charge maximum insurance : Nat) := min liability (min charge maximum - insurance)
def crossover (paid deductible assigned : Bool) := (paid || deductible) && assigned
def crossLimit (liability maximum rate : Nat) := min liability (min maximum rate)
def otherInsurer (diligent finalAll waiverApplies : Bool) := (diligent && finalAll) || waiverApplies
--@ 7533 7534 7535 7536 | 他保须尽力先索及每家最终处置，负担与较低收费扣保险后额再取小；Medicare仅核准计免赔额也可交叉，另受三重上限 | 固定保险赔付不超较低额，liability已按折价协议调整，交叉另符账单指令，waiverApplies只限.321获准经济追偿计划文件明确豁免两项，排联邦例外
theorem insuranceLimits :
    residual 80 120 100 30 = 70 ∧ residual 50 120 100 30 = 50 ∧ residual 50 60 90 30 = 30 ∧
    crossover false true true = true ∧ crossover true false false = false ∧ crossLimit 90 80 70 = 70 ∧
    otherInsurer true false false = false ∧ otherInsurer false true false = false ∧
    otherInsurer false false true = true := by decide

def agentCMS (selfSigned agentSigned accepted : Bool) := (selfSigned || agentSigned, accepted)
def remit (writing actual apparent : Bool) := (writing, actual || apparent)
def electronicPay (provider required chosen : Bool) := provider || required || chosen
--@ 7528 7538 7539 | CMS1500代理签可但收款仅推定授权，书面请求可向账务代理寄送不改变收款人，表见权限也归责 | 电子一般例外另限法定或裁量，不假设它推翻.331对账务代理的明确限制，指定收款人仅比较非代理
theorem signVsPay :
    agentCMS false true false = (true,false) ∧ agentCMS false false true = (false,true) ∧
    remit true false true = (true,true) ∧ remit false true false = (false,true) ∧
    electronicPay false false false = false ∧ electronicPay false true false = true := by decide


def firstBill (date : Nat) :=
  let stateCap := decide (date ≤ 20260131)
  let fedCap := decide (date ≤ 20260131)
  let timely := decide (20260228 ≤ date ∧ date ≤ 20260529 ∧ date ≤ 20260731)
  (timely, stateCap, fedCap)
def intersectClaim (days cap bill receipt : Nat) :=
  decide (days ≤ 90 ∧ bill ≤ cap ∧ receipt ≤ 18)
--@ 7530 7531 7532 | 2025年一月末服务，商业险次年二月末才处置，次年三月末首报合规章两时钟但超州法付款和联邦首报筛选；同一月尺度上再加18月何时全冗余 | 无其他权源、无Medicare、同日收件，cap和bill取服务月末后整月，单件不推出应付；第二式固定各月末服务起算，days自最终通知
theorem firstSubmission (cap : Nat) :
    firstBill 20260331 = (true,false,false) ∧ firstBill 20260529 = (true,false,false) ∧
    firstBill 20260530 = (false,false,false) ∧
    ((∀ d m, intersectClaim d cap m m = decide (d ≤ 90 ∧ m ≤ cap)) ↔ cap ≤ 18) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  constructor
  · intro h
    have a := h 0 cap
    simpa [intersectClaim] using a
  · intro h d m
    unfold intersectClaim
    congr 1
    exact propext (by omega)

def afcDaily (ordered physical cue entire : Bool) := ordered && (physical || cue && entire)
def spongeGate (group allAreas : Bool) := !group || allAreas
def groupEntry (age : Nat) (eligible clinicalOK evv : Bool) := decide (22 ≤ age) && eligible && clinicalOK && evv
--@ 6716 6721 6735 6738 6741 | 普通和团体成人寄养按各自临床章，口头提示还要全程监督，局部擦浴的可含与须含文字不同；团体另有22岁及照护员电子核验 | 固定每日单项需要、PCP已指令，擦浴仅比较列部位文字不推临床结论，团体取常规MassHealth会员和直接照护计费，.450仍适用
theorem spongeBath :
    afcDaily true false true false = false ∧ afcDaily true false true true = true ∧
    afcDaily false true false true = false ∧ spongeGate false false = true ∧ spongeGate true false = false ∧
    groupEntry 21 true true true = false ∧ groupEntry 22 true true true = true ∧ groupEntry 22 true true false = false := by decide

def changeTest (permanent review : Bool) (areas absent : Nat) (seeking : Bool) :=
  (permanent && review && decide (1 < areas), decide (90 ≤ absent) || seeking)
def reassess (first annual changed presumption upheld : Bool) :=
  first || annual || changed || (presumption && upheld)
--@ 6717 6722 6734 6739 | 两类重大变化分别测试永久、多领域和需会审或修订，停服九十日或申请变更另推定，首日之前、每年及重大变化重审重授权 | 已批准后停服，upheld为推定在该案成立，与定义本体分开；授权不替代财务资格
theorem significant :
    changeTest true true 1 89 false = (false,false) ∧ changeTest true true 2 89 false = (true,false) ∧
    changeTest false false 0 90 false = (false,true) ∧ changeTest false false 0 20 true = (false,true) ∧
    reassess false false false true false = false ∧ reassess false false false true true = true ∧
    reassess false false true false false = true ∧ reassess false true false false false = true := by decide

def afcLevels (physical : Nat) (cue behavior : Bool) :=
  (decide (1 ≤ physical ∧ physical ≤ 2) || cue,
   decide (3 ≤ physical) || (decide (2 ≤ physical) && behavior))
def levelAllowed (higher authorizedHigher : Bool) := higher == authorizedHigher
--@ 6721 6722 6724 | 两项身体协助且需频繁行为干预可同时满足两层文字，给付仍依获准等级；一般重叠充要条件 | 按合格ADL计，cue为至少一项全程提示监督，behavior限列项，固定授权明确指定等级，非双重报销
theorem literalLevels (n : Nat) (cue intervention : Bool) :
    ((afcLevels n cue intervention = (true,true)) ↔
      (n = 2 ∧ intervention = true) ∨ (3 ≤ n ∧ cue = true)) ∧
    afcLevels 2 false true = (true,true) ∧ levelAllowed false true = false ∧ levelAllowed true true = true := by
  refine ⟨?_, by decide⟩
  cases cue <;> cases intervention <;> simp [afcLevels] <;> omega

def officeStaff (accessible staffed tty cell voicemail data site : Bool) :=
  accessible && staffed && tty && !cell && voicemail && data && site
def staffClear (cori sori oig licenses : Bool) := cori && sori && oig && licenses
def fosterCapacity (age people high training emergency : Nat) :=
  decide (18 ≤ age ∧ people ≤ 3 ∧ high ≤ 2 ∧ 8 ≤ training ∧ 1 ≤ emergency)
--@ 6719 6723 6728 6736 6740 6745 | 成人寄养两类办公室须工作时间人工无障碍应答与全天语音并存，质量抽查须资料和到场，雇员另查CORI、SORI、OIG和证照 | 固定合约及其他条件，cell指营业时间替代公示线，质量调取已请求，仅任用前共同关口
theorem publicAccess :
    officeStaff true true true false true true true = true ∧ officeStaff true true true true true true true = false ∧
    officeStaff true true true false false true true = false ∧ officeStaff true true true false true false true = false ∧
    officeStaff true true true false true true false = false ∧ staffClear true false true true = false ∧
    staffClear true true false true = false ∧ staffClear true true true true = true := by decide

def specialist (high mdt consecutive : Bool) (number : Nat) :=
  mdt && !consecutive && decide (number ≤ if high then 6 else 3)
def normalVisits (high nurse manager nurseMonth : Bool) :=
  if high then nurse && manager else if nurseMonth then nurse else manager
--@ 6720 6729 6737 | 普通寄养护理员最多三人其中二名二级，年八小时培训内含一应急；普通二级月双访、团体常规交替，普通代护士十二月限三或六次且不连续 | 固定已过首月无加密需要，normalVisits取无替代，high=false用于普通一级或团体，specialist仅普通按团队核准
theorem visitsAndCapacity :
    fosterCapacity 18 3 2 8 1 = true ∧ fosterCapacity 18 3 3 8 1 = false ∧
    fosterCapacity 18 4 1 8 1 = false ∧ fosterCapacity 18 3 2 8 0 = false ∧
    normalVisits true true false true = false ∧ normalVisits false true false true = true ∧
    normalVisits false true false false = false ∧ specialist false true false 4 = false ∧
    specialist true true false 6 = true ∧ specialist true true true 2 = false := by decide

def planSchedule (working calendar : Nat) (signed : Bool) := signed && decide (working ≤ 5 ∧ calendar ≤ 30)
def firstVisit (group high nurse manager week2Nurse week2Manager : Bool) :=
  if group then nurse && week2Manager else if high then nurse && week2Nurse else nurse || manager
--@ 6725 6726 6742 6743 | 临时计划五工作日由注册护士签与正式三十日不同，普通一级首日可经理，二级首日及首月每周护士，团体前四周护士经理交替 | 只测首日与第二周所需人员，护士均含相应资质，时钟自加入，计划副本交付另审
theorem intakePlan :
    planSchedule 5 30 true = true ∧ planSchedule 6 30 true = false ∧ planSchedule 5 31 true = false ∧
    firstVisit false false false true false false = true ∧ firstVisit false true false true true false = false ∧
    firstVisit false true true false true false = true ∧ firstVisit true false true false true false = false ∧
    firstVisit true false true false false true = true := by decide

def leaveCounters (medical personal alternative : Nat) :=
  (40-medical,15-personal,14-alternative)
def facilityDay (group authorized personal aide nursing medicalLeave : Bool) :=
  authorized && !personal && !aide && (!nursing || (medicalLeave && !group))
--@ 6724 6732 6741 6747 | 普通医疗四十、非医疗十五、替代十四随人转移不互换，护理院医疗假例外不能移植给团体；另有家政护理或个人照护均排 | 固定同一日历年且.403的家庭健康助理，医疗假另满足资格，facilityDay只筛指定排除，团体无服务日不付
theorem separateLeaves :
    leaveCounters 40 0 14 = (0,15,0) ∧ leaveCounters 39 15 13 = (1,0,1) ∧
    facilityDay false true false false true true = true ∧ facilityDay true true false false true true = false ∧
    facilityDay false true true false false false = false ∧ facilityDay true true false true false false = false := by decide

def providerSwitch (approved newServing oldDischarged oldPaid : Bool) :=
  (!newServing,approved && newServing && oldDischarged && !oldPaid)
def dischargePlan (nurse manager member : Bool) (working : Nat) :=
  nurse && manager && member && decide (working ≤ 30)
--@ 6724 6727 6741 6744 | 换提供者须保持原服务至新方实际接收，原方未办转出或当日已付则新方不可再报，转出三签和三十工作日随访另计 | 固定新评估，approved为新授权，newServing含已入组已服务，随访为已通话
theorem switchingFoster :
    providerSwitch true false false false = (true,false) ∧ providerSwitch true true false false = (false,false) ∧
    providerSwitch true true true true = (false,false) ∧ providerSwitch true true true false = (false,true) ∧
    dischargePlan true true false 30 = false ∧ dischargePlan true true true 30 = true ∧
    dischargePlan true true true 31 = false := by decide

def fosterDisaster (group operations evacuation notify continuity : Bool) :=
  operations && (if group then notify && continuity else evacuation)
def emergencyExit (contact letter : Nat) (proof status : Bool) :=
  decide (contact ≤ 1 ∧ letter ≤ 3) && proof && status
--@ 6731 6733 6746 6748 | 普通寄养灾害计划测撤离、团体测迁居通知和连续性，突发退出另须一营业日联系、三营业日书面、举证和安置通知 | 固定其余书面应急清单及机关要求举证，operations含按DPH准则持续运营，计划与实际响应分开
theorem relocation :
    fosterDisaster false true true false false = true ∧ fosterDisaster true true true false true = false ∧
    fosterDisaster true true false true true = true ∧ emergencyExit 1 3 true true = true ∧
    emergencyExit 2 3 true true = false ∧ emergencyExit 1 4 true true = false ∧ emergencyExit 1 2 false true = false := by decide


def pcaCap (week : Nat) := if 20260703 ≤ week then 60 else 66
def proposal (week x y : Nat) (exceptionInputs : Bool) :=
  x + y ≤ pcaCap week ∧ (x + y ≤ 50 ∨ exceptionInputs = true)
def candidate (week x y : Nat) := x ≤ 31 ∧ y ≤ 30 ∧ proposal week x y true
def maySchedule (week x y : Nat) (firstOK secondOK : Bool) :=
  decide (x + y ≤ pcaCap week) && (decide (x+y ≤ 50) || (firstOK && secondOK))
--@ 7010 7016 7019 7021 7022 | 两个完整周比较同一助理的总工时筛选，新版删去且仅删去原属特别路径的61至66小时，无额外排班授权时仅一般服务PA不足 | 周日始周六终，PCA-26与27；例外输入固定其余要件均可满足，超50两位都须另获授权，不等于申请必批；两位均有排班且无其他消费者
theorem aggregateCut (x y : Nat) (ready : Bool) :
    (proposal 20260712 x y ready → proposal 20260621 x y ready) ∧
    ((proposal 20260621 x y ready ∧ ¬ proposal 20260712 x y ready) ↔
      ready = true ∧ 61 ≤ x+y ∧ x+y ≤ 66) ∧
    maySchedule 20260621 32 32 true true = true ∧ maySchedule 20260712 32 32 true true = false ∧
    maySchedule 20260712 30 30 false true = false ∧ maySchedule 20260712 30 30 true true = true ∧
    maySchedule 20260712 25 25 false false = true := by
  refine ⟨?_,?_,by decide⟩ <;> cases ready <;> simp [proposal,pcaCap] <;> omega

--@ 7010 7016 7021 7022 | 任意两人候选排班集合上数值修订完全无效，当且仅当没有满足其余例外条件且总量61至66的组合 | S为固定候选集合，ready仅筛非小时条件，未建模裁量及真实批复；固定同一排班助理和其他政策不变
theorem sameSchedules (S : Nat → Nat → Prop) (ready : Nat → Nat → Bool) :
    (∀ x y, S x y → (proposal 20260621 x y (ready x y) ↔ proposal 20260712 x y (ready x y))) ↔
      ¬ ∃ x y, S x y ∧ ready x y = true ∧ 61 ≤ x+y ∧ x+y ≤ 66 := by
  constructor
  · rintro h ⟨x,y,inS,r⟩
    obtain ⟨old,absent⟩ := (aggregateCut x y (ready x y)).2.1.mpr r
    exact absent ((h x y inS).mp old)
  · intro no x y inS
    refine ⟨fun old => ?_,(aggregateCut x y (ready x y)).1⟩
    apply Classical.byContradiction
    intro absent
    exact no ⟨x,y,inS,(aggregateCut x y (ready x y)).2.1.mp ⟨old,absent⟩⟩

--@ 7016 7021 7022 | A最多31、B最多30，各自整小时可行投影都未变，联合域只删去31与30同时出现的一格 | 仅数值必要条件，x和y是所选助理分担量，零即该人本周不用此助理，额外授权非小时条件在超50时另固定，未断言人员实际可替换
theorem invisibleCorner (x y : Nat) :
    ((∃ n, candidate 20260621 x n) ↔ x ≤ 31) ∧ ((∃ n, candidate 20260712 x n) ↔ x ≤ 31) ∧
    ((∃ n, candidate 20260621 n y) ↔ y ≤ 30) ∧ ((∃ n, candidate 20260712 n y) ↔ y ≤ 30) ∧
    ((candidate 20260621 x y ∧ ¬ candidate 20260712 x y) ↔ x = 31 ∧ y = 30) := by
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩,?_⟩
  · rintro ⟨_,a,_,_⟩; exact a
  · intro h; exact ⟨0,h,by decide,by simp [proposal,pcaCap]; omega⟩
  · rintro ⟨_,a,_,_⟩; exact a
  · intro h; exact ⟨0,h,by decide,by simp [proposal,pcaCap]; omega⟩
  · rintro ⟨_,_,a,_⟩; exact a
  · intro h; exact ⟨0,by decide,h,by simp [proposal,pcaCap]; omega⟩
  · rintro ⟨_,_,a,_⟩; exact a
  · intro h; exact ⟨0,by decide,h,by simp [proposal,pcaCap]; omega⟩
  · simp [candidate,proposal,pcaCap]
    omega

def overtimeGround (temp continuity emergency contacted listed form : Bool) :=
  (temp || continuity || emergency) && contacted && listed && form
def emergencyForm (immediate afterHours message : Bool) :=
  immediate && (!afterHours || message)
--@ 7019 7021 7022 7023 | 临时或长期连续照护或突发任一仍须联系全体在职和可用名单者，非营业突发立即告知全天留言；一般服务授权不替代 | 成功联系非必需，contacted与listed均为已尝试全体；固定出乎意料阻止常规照护者履职、急需当周替班，form含适用材料
theorem workAuthorization :
    overtimeGround true false false true false true = false ∧
    overtimeGround false true false true true true = true ∧
    overtimeGround false false true true true (emergencyForm true true false) = false ∧
    overtimeGround false false true true true (emergencyForm true true true) = true ∧
    maySchedule 20260712 31 20 false false = false := by decide

def familyExcluded (spouse minorParent legallyResponsible foster proxy : Bool) :=
  spouse || minorParent || legallyResponsible || foster || proxy
def helper (age : Nat) (work valid excluded family otherPay : Bool) :=
  decide (16 ≤ age) && work && valid && !(excluded || family || otherPay)
def task (evaluated approved physical active evvOK overlapping : Bool) :=
  evaluated && approved && physical && active && evvOK && !overlapping
--@ 7010 7012 7015 7016 | 满16仍须工作及号码合法、非排除名单，未成年子女的父母含收养人，寄养父母和代理另排；提示或与日间项目同段不付 | 固定受聘、能力及协议等其他条件；成年人的父母不当然在定义内，.412(F)为参与时间，evvOK含已认可例外
theorem pcaWork :
    familyExcluded false false false false false = false ∧ familyExcluded false true false false false = true ∧
    helper 16 true true false (familyExcluded false false false true false) false = false ∧
    helper 15 true true false false false = false ∧ helper 16 true true false false false = true ∧
    task true true false true true false = false ∧ task true true true true false false = false ∧
    task true true true true true true = false ∧ task true true true true true false = true := by decide

def firstAssessment (days : Nat) (bathe groom dress disability : Bool) :=
  decide (days ≤ 45) && disability && (bathe || groom) && dress
def foodHours (hours : Nat) (documented extra : Bool) := documented && (decide (hours ≤ 7) || extra)
--@ 7014 7019 | 洗浴和梳理只算同一个ADL，另须穿衣类才在三任务子域过初请两项；备餐七小时以上另证必要性 | 仅取三项身体协助，45日自收到PCP表，disability固定长期且其他材料足，备餐取非合住，均须按格式证明
theorem categories :
    firstAssessment 45 true true false true = false ∧ firstAssessment 45 false true true true = true ∧
    firstAssessment 46 true false true true = false ∧ foodHours 7 true false = true ∧
    foodHours 8 true false = false ∧ foodHours 8 true true = true ∧ foodHours 7 false false = false := by decide

def complexNeed (one two : Bool) := one || two
def differential (need authorized completed exempt activity : Bool) :=
  need && authorized && (completed || exempt) && activity
def renewal (lead : Nat) (complex form emr : Bool) :=
  decide (21 ≤ lead) && (form || (!complex && emr))
--@ 7017 7018 7019 7021 | 两项复杂照护需求任一可进，已授权且入职培训完成或豁免才对服务活动加给，续批提前21日且复杂需求不能只交电子病历 | 两项为评估表明的特定肠道照护或管饲，排差旅陪审培训报酬，lead自机关收到至届满，其他材料固定
theorem addOn :
    differential (complexNeed true false) true false true true = true ∧
    differential (complexNeed false true) true true false true = true ∧
    differential true false true false true = false ∧ differential true true true false false = false ∧
    renewal 21 false false true = true ∧ renewal 21 true false true = false ∧ renewal 20 true true false = false := by decide

def pcaHearing (denied modified recent : Bool) (previous current : Nat) :=
  denied || modified || (recent && decide (current < previous))
def extended (age : Nat) (past future increase : Bool) :=
  decide (22 ≤ age) && !(past || future || increase)
--@ 7020 7025 | 即使批准PCA也可因较近前期减时申诉，稳定满22未请求增加可酌延授权 | previous为上一次且recent为审批前一年内结束，续评延长非自动，书面与续给另审
theorem fewerHours :
    pcaHearing false false true 20 18 = true ∧ pcaHearing false false false 20 18 = false ∧
    pcaHearing false false true 20 20 = false ∧ pcaHearing true false false 0 0 = true ∧
    extended 22 false false false = true ∧ extended 22 false true false = false ∧ extended 22 false false true = false := by decide

def assignment (unavailable unwilling noncompliant : Bool) := unavailable || unwilling || noncompliant
def pcmStart (reply assess : Nat) (inPerson signed role proxy : Bool) :=
  decide (reply ≤ 3 ∧ assess ≤ 10) && inPerson && signed && (!proxy || role)
--@ 7013 7023 7024 7026 | 自选签约机构不可用、不愿履职或违约可被改派；普通初询三营业日答和十营业日面评，开办前面对面协议列代理职责并签消费者文件 | 固定无既有授权及代理如适用，inPerson含双方协议和面评，signed为消费者协议与雇用表签妥，不用此免除机构全天沟通
theorem intakePCM :
    assignment false true false = true ∧ assignment false false false = false ∧
    pcmStart 3 10 true true true true = true ∧ pcmStart 4 10 true true true false = false ∧
    pcmStart 3 11 true true true false = false ∧ pcmStart 3 10 true true false true = false ∧
    pcmStart 3 10 true false true false = false := by decide

def livingPaper (independent proxy assessed evaluated signed sole : Bool) :=
  (independent || proxy) && assessed && evaluated && signed && (proxy || sole)
def tlNotices (member provider reason appeal : Bool) := member && provider && reason && appeal
--@ 7027 7028 7034 7035 | 过渡生活不能独立管理又无代理应转介，独立无代理须写独责；评估评价及协议双签送审，拒绝双通知及申诉信息 | 无代理指替代人及行政代理均无，独立无代理路径，签名为会员与主管，未替代其他付款条件
theorem livingPA :
    livingPaper false false true true true false = false ∧ livingPaper true false true true true false = false ∧
    livingPaper true false true true true true = true ∧ livingPaper false true true true false false = false ∧
    tlNotices true false true true = false ∧ tlNotices true true true true = true := by decide

def staying (finished noHome docs : Bool) := finished && noHome && docs
def livingLeave (episode1 episode2 used request : Nat) :=
  (min episode1 13 + min episode2 13, min (10-used) request)
--@ 7030 7031 | 过渡生活计划结业无适居处的行政日费需规定材料；未结业期间住院按每次十三日，非医疗整段累计十日 | 分别比较，不叠付，行政日费覆盖管理与个人护理
theorem absenceCaps :
    staying true true false = false ∧ staying true true true = true ∧
    livingLeave 14 14 9 3 = (26,1) ∧ livingLeave 28 0 10 1 = (13,0) := by decide

def livingSite (director rn : Nat) (supervised training driver transitAvailable : Bool) :=
  (decide (20 ≤ director ∧ 15 ≤ rn) && supervised && training && driver,!transitAvailable)
def livingSafety (approved eachRoom allKnow drill assisted : Bool) :=
  approved && eachRoom && allKnow && drill && assisted
--@ 7029 7032 7033 7036 7037 | 每处主任二十小时和护士十五小时另督导，训练四项与司机，公共交通不可得提供就医交通，卧室逐间呼叫及全员撤离演练 | 每周现场时数，driver为合资格持证兼职，固定协议有需要、其他人员就绪、approved含使用前检查，assisted含不能自主离开者
theorem tlFacility :
    livingSite 20 15 true true true false = (true,true) ∧ livingSite 19 16 true true true true = (false,false) ∧
    livingSite 21 14 true true true false = (false,true) ∧ livingSite 20 15 true false true false = (false,true) ∧
    livingSafety true false true true true = false ∧ livingSafety true true true true false = false ∧
    livingSafety true true true true true = true := by decide

def accountPCA (attendant transition billing common authorization : Bool) (years : Nat) :=
  ((attendant || billing) && common,authorization && decide (4 ≤ years),if transition then 4 else 309)
--@ 7009 7038 7039 7040 | PCA免本条直接账单职责不排通用规范，四年记录含书面批准，过渡与PCA的费率转引不同 | 仅.446最低值，通用较长留存另审；末项是114.5 CMR 4.00或101 CMR 309.03文字路由，不主张老费表仍有效
theorem billingRoute :
    accountPCA true false false true true 3 = (true,false,309) ∧
    accountPCA true false false false true 4 = (false,true,309) ∧
    accountPCA false true false true true 4 = (false,true,4) ∧ accountPCA false false true true false 4 = (true,false,309) := by decide


def projectedLoad (limit scale x y : Nat) (ready : Bool) :=
  x + y ≤ limit * scale ∧ (x + y ≤ 50 * scale ∨ ready = true)
--@ 7016 7021 7022 | 改用任意正整数份每小时并允许矩形内所有组合，两制全同当且仅当不开放额外授权或两上界合计不超60小时 | 非小时条件按域一致；单位精细度为模型输入，非指定报账单位，旧66与新60仅比较排班上限
theorem rectangleCut (a b k : Nat) (pos : 0 < k) (ready : Bool) :
    (∀ x y, x ≤ a → y ≤ b →
      (projectedLoad 66 k x y ready ↔ projectedLoad 60 k x y ready)) ↔
      (ready = false ∨ a + b ≤ 60*k) := by
  constructor
  · intro h
    have h0 := h (min a (60*k+1)) (60*k+1 - min a (60*k+1)) (by omega)
    cases ready <;> simp [projectedLoad] at h0 ⊢ <;> omega
  · intro h x y hx hy
    cases ready <;> simp [projectedLoad] at * <;> omega

def overtimePeriod (temporaryWeeks : Nat) (clinicalCurrent requestWeek : Bool) :=
  (decide (temporaryWeeks ≤ 12),clinicalCurrent,requestWeek)
--@ 7019 7021 | 临时许可最久十二周、长期以临床PA日期对齐、紧急许可限请求工作周；普通授权不能跨用 | 三种分别已授且其余条件持续，首位仅上界不推授权满十二周，续请另审
theorem threeDurations :
    overtimePeriod 12 true false = (true,true,false) ∧
    overtimePeriod 13 false true = (false,false,true) ∧
    maySchedule 20260712 26 26 true false = false := by decide


def outHospice (cert ownMedicaid licensingDue licensed emergency dangerous localPractice moreAvailable : Bool) :=
  cert && ownMedicaid && (!licensingDue || licensed) && (emergency || dangerous || localPractice || moreAvailable)
def hospiceGate (eligible plan contracted managed general : Bool) :=
  eligible && plan && (!managed || contracted) && general
--@ 7318 7320 7321 7322 7326 | 州外安宁照护须Medicare认证及所在州Medicaid、适用许可，另过.109任一路径；服务当日参与、会员类别、管理式合同与通用条件仍独立 | 普通会员非EAEDC，限另一州；危险指需服务而返麻危险，可得性由机关依医学意见判断；managed取规定MCO或ACO
theorem otherState :
    outHospice true true true true false false true false = true ∧
    outHospice true true false false false true false false = true ∧
    outHospice true false true true true false false false = false ∧
    outHospice true true true false false false true true = false ∧
    outHospice true true true true false false false false = false ∧
    hospiceGate true true false true true = false ∧ hospiceGate true true false false true = true ∧
    hospiceGate true false true true true = false ∧ hospiceGate true true true true false = false := by decide

def periods (prior : Nat) := if prior < 2 then 90 else 60
def remainingElection (months : Nat) (certified retained revoked : Bool) :=
  decide (months ≤ 6) && certified && retained && !revoked
def hospiceChange (used : Nat) (revoke : Bool) :=
  (!revoke && decide (used = 0),revoke)
--@ 7319 7324 7326 | 预计正常病程余命至多六个月与可选期不同，前两期各90后每期60不限次数，每期换一次不等于撤销 | 月数为已评估的整数，持续满足认证及其他条件；撤销复原被放弃待遇，余期可再选不重置已用期
theorem renewalBeyondPrognosis (prior : Nat) (h : 2 ≤ prior) :
    periods prior = 60 ∧ periods 0 = 90 ∧ periods 1 = 90 ∧
    remainingElection 6 true true false = true ∧ remainingElection 7 true true false = false ∧
    hospiceChange 0 false = (true,false) ∧ hospiceChange 1 false = (false,false) ∧
    hospiceChange 1 true = (false,true) := by
  simp [periods,remainingElection,hospiceChange,Nat.not_lt_of_ge h]

def paYouth (epsdt necessary permitted : Bool) := epsdt && necessary && permitted
def curativePlan (age : Nat) (receiving : Bool) :=
  (decide (age < 21),receiving && decide (age < 21))
def hospiceDH (written unrelated distinct : Bool) := written && unrelated && distinct
--@ 7323 7326 7329 6936 6940 | 未满21保留根治治疗且正在接受须写入计划，日间康复另要求院方书面不相关且不重复；EPSDT超服务限制仍先授权 | 依.412(A)(2)取有资格项目，.406(C)另审安宁方书面，两个EPSDT限各自服务限制，不推临床要件全免
theorem concurrentCare :
    curativePlan 20 true = (true,true) ∧ curativePlan 21 true = (false,false) ∧
    curativePlan 20 false = (true,false) ∧ hospiceDH false true true = false ∧
    hospiceDH true true false = false ∧ hospiceDH true true true = true ∧
    paYouth true true false = false ∧ paYouth true true true = true := by decide

def hospiceClocks (initial assessment update plan aide : Nat) :=
  (decide (initial ≤ 48 ∧ assessment ≤ 5),decide (update ≤ 15 ∧ plan ≤ 15),decide (aide ≤ 14))
def personalHospice (familyExtent coordinated : Bool) := familyExtent && coordinated
--@ 7326 7327 7328 7329 7330 | 选后注册护士48小时与团队五日；十五日更新计划与综合评估仍可能漏助理护理十四日上门；叠个人照护限家庭替代且协调 | 固定居家有助理，无需更早更新，首位小时其余日，个人照护非另属临终疾病治疗且不推其他项目必付
theorem clockSeparation :
    hospiceClocks 48 5 15 15 15 = (true,true,false) ∧ hospiceClocks 49 5 15 15 14 = (false,true,true) ∧
    hospiceClocks 48 6 15 15 14 = (false,true,true) ∧ hospiceClocks 48 5 16 15 14 = (true,false,true) ∧
    personalHospice true false = false ∧ personalHospice false true = false ∧ personalHospice true true = true := by decide

def electionNotice (signature effective agency filed : Nat) (problem documented promptly : Bool) :=
  (decide (signature ≤ effective), decide (effective ≤ agency ∧ agency ≤ effective+14),
   problem && documented && promptly && decide (filed ≤ 90))
--@ 7326 | 生效不得早于签署，十四日通知从生效起，追溯资格等例外申请另自选举日起九十日且尽快举证 | 第三位仅能请求例外非当然准予；filed为自选举日数，agency普通通知日序，例外另以无法按时报为前提
theorem requestExceptions :
    electionNotice 3 2 16 91 false false false = (false,true,false) ∧
    electionNotice 3 5 19 91 false false false = (true,true,false) ∧
    electionNotice 3 5 20 90 true true true = (true,false,true) ∧
    electionNotice 3 5 20 91 true true true = (true,false,false) := by decide

def marketing (known steer inducement fee deception : Bool) :=
  known && steer || inducement || fee || deception
def hospiceFiles (inspection payroll contract proof asked sound : Bool) :=
  inspection && payroll && contract && proof && (!asked || sound)
--@ 7334 | 安宁照护诱导退出按人头付费项目须知情，回扣或招揽利益另可独立禁止 | steer为合理预期引导退出以留用按项收费，fee为转介回扣，仅测所列条件
theorem providerIntegrity :
    marketing false true false false false = false ∧ marketing true true false false false = true ∧
    marketing false false false true false = true ∧ marketing false false true false false = true := by decide

--@ 7331 7333 | 现场记录与按要求提交财务健全证明分开，必要工资资料缺失不因另有财务证明豁免 | contract含监督说明，proof为按时审计材料，sound含财力充分的支持性文件
theorem auditHospice :
    hospiceFiles true true true true false false = true ∧ hospiceFiles true true true true true false = false ∧
    hospiceFiles true false true true true true = false := by decide

def developmental (manifest areas : Nat) (persists evidence : Bool) :=
  decide (manifest < 22 ∧ 3 ≤ areas) && persists && evidence
def dayClinical (nf pcp skills specialized : Bool) :=
  if nf then specialized else pcp && skills
def fourthLevel (nf levelII ownSixHrs oneToOne : Bool) :=
  (nf && levelII) || (ownSixHrs && !oneToOne)
--@ 6932 6936 6939 | 发育障碍须22岁前显现且至少三领域等；在护理院另由DDS二级评估定特殊服务，合格者归四级，独立连续专属护士不计 | DD其余定义及证据固定，非护理院须PCP认证及能力需求，四级仅测特殊入口，服务方自供六小时有记录
theorem specialized :
    developmental 21 3 true true = true ∧ developmental 22 3 true true = false ∧
    developmental 20 2 true true = false ∧ dayClinical true true true false = false ∧
    dayClinical false true false true = false ∧ dayClinical true false false true = true ∧
    fourthLevel true true false false = true ∧ fourthLevel false false true false = true ∧
    fourthLevel false false true true = false := by decide

def dhClock (lag finish : Nat) := decide (finish ≤ 60 ∧ lag + finish ≤ 90)
def renewDH (initial : Nat) (twoYears changed : Bool) := (decide (initial ≤ 5),twoYears || changed)
--@ 6937 6943 6949 | 护理院转介至入组不超过30日时入组起60日计划不违转介90日限，超过时恰有分歧方案，五营业日临案另立 | 假定转介先行、DDS适用、评估计划同日完成并转交；正式均日历日，更新为满两年或重大变化
theorem intersectPlans (lag : Nat) :
    ((∀ f, f ≤ 60 → dhClock lag f = true) ↔ lag ≤ 30) ∧
    dhClock 31 59 = true ∧ dhClock 31 60 = false ∧
    renewDH 6 false true = (false,true) ∧ renewDH 5 true false = (true,true) := by
  refine ⟨?_,by decide⟩
  simp only [dhClock,decide_eq_true_eq]
  constructor
  · intro h
    have := h 60 (by decide)
    omega
  · intro h f hf
    omega

def dhSite (common inMA certified nurse supervisor : Bool) (response : Nat) :=
  common && inMA && certified && nurse && supervisor && decide (response ≤ 30)
def accessFiles (director dated : Bool) (years : Nat) (access data : Bool) :=
  director && dated && decide (6 ≤ years) && access && data
--@ 6931 6934 6935 6942 | 麻州日间康复认证及一般账务并行，现场护理与核心时段三十分钟可到另列 | 另有服务时RN主管全程可用，未用三十分钟替代现场，尚须其他人员与许可
theorem dhOffice :
    dhSite true true true true true 30 = true ∧ dhSite true false true true true 30 = false ∧
    dhSite true true true false true 20 = false ∧ dhSite true true true true true 31 = false ∧
    dhSite false true true true true 20 = false := by decide

--@ 6938 6944 | 主任签日的离组计划至少六年并可供调阅，另须开放质量检查及必要材料 | access覆盖现场核查和档案，data为质量抽查所需
theorem dhAudit :
    accessFiles true true 5 true true = false ∧
    accessFiles true true 6 true false = false ∧ accessFiles true true 6 true true = true := by decide

def programArea (general nurse kitchen : Nat) (used activity : Bool) :=
  general + (if used then nurse else 0) + (if activity then kitchen else 0)
def dhRooms (people area billed approved : Nat) (site : Bool) :=
  site && decide (people * 50 ≤ area ∧ billed ≤ approved)
def transportDH (regular documented rmv : Bool) := (!regular || documented) && rmv
--@ 6947 6948 | 每人五十平方英尺适格空间可含治疗用护士室和另做活动的厨房，但不能替代核准人数 | 核准场地及人数独立，非活动厨房此例不计
theorem areaAndCensus :
    programArea 400 25 75 true true = 500 ∧ programArea 400 25 75 false true = 475 ∧
    dhRooms 10 500 10 9 true = false ∧ dhRooms 10 500 10 10 true = true ∧ dhRooms 10 475 10 10 true = false := by decide

def driverScreen (license cori sori registry excluded impaired : Bool) :=
  license && cori && sori && registry && !(excluded || impaired)
--@ 6941 6945 | 规律接送须档案计划，家属分包仍引新雇员第b至e项审查，处方药导致不适驾也禁 | rmv含车辆许可，registry为按文字查询，固定已查LEIE，独测.411(E)不推一般(D)其余要件免除
theorem transportation :
    driverScreen true true true true false true = false ∧ driverScreen true true true true true false = false ∧
    driverScreen true true true true false false = true ∧ driverScreen true true false true false false = false ∧
    transportDH true false true = false ∧ transportDH false false true = true ∧ transportDH true true false = false := by decide

def safetyDH (cori sori registry excluded quarterly allStaff documented : Bool) :=
  cori && sori && registry && !excluded && quarterly && allStaff && documented
def closingDH (lead : Nat) (dds members reps copy reasonable : Bool) :=
  decide (90 ≤ lead) && dds && members && reps && copy && reasonable
--@ 6945 6946 | 员工入职性犯罪与犯罪记录及虐待登记另查，LEIE列名不可聘；季度全员疏散演练与记录不互替 | 固定其他资格和审查均通过，registry只表示查询，季度为最低，非全年四次可任意集中
theorem safetyCycle :
    safetyDH true true true true true true true = false ∧ safetyDH true true false false true true true = false ∧
    safetyDH true true true false false true true = false ∧ safetyDH true true true false true true false = false ∧
    safetyDH true true true false true true true = true := by decide

--@ 6950 7587 | 日间康复退出机关提前90日并另通知DDS，服务转移通知可合理稍后且送机关副本，与护理院同日手递不同 | 关闭日期的另份书面提前通知已满足，合理性为外给，含在院及休假住民代表
theorem handNotice :
    closingDH 90 true true true true true = true ∧ closingDH 89 true true true true true = false ∧
    closingDH 90 false true true true true = false ∧ closingDH 90 true true true false true = false ∧
    exitNotice false true true false false false = false := by decide


def informedPolicy (coerced misleading : Bool) := !coerced && !misleading
def protectedRefusal (agent moral religious reported after : Bool) :=
  agent && (moral || religious) && reported && after
--@ 7702 7703 7715 | 两类生育服务都禁提供者强迫及误导福利得失，机关人员道德或宗教异议经上报后的拒绝另受保护 | 保护仅.484.003信息协助活动且限据此惩戒，未扩大到所有从业者，不由拒绝推得有权误导
theorem conscience :
    protectedRefusal true true false true true = true ∧ protectedRefusal true false true true true = true ∧
    protectedRefusal true true false false true = false ∧ protectedRefusal false true false true true = false ∧
    informedPolicy true false = false ∧ informedPolicy false true = false ∧ informedPolicy false false = true := by decide

def clinicServices (licensed enrolled payable conjunction rho form category : Bool) :=
  (licensed && enrolled && payable && conjunction && !rho,form && category)
def certification (attending second firstClean secondClean : Bool) :=
  attending && second && (firstClean || secondClean)
--@ 7704 7705 7706 7708 7709 | 持证参保门诊随可付项目提供的附带服务通常打包但Rho(D)例外，类别费表及正确表格另审，严重持久身体损害路径两人证明且至少一位无利益 | 仅.006(A)(2)固定材料留档，clean为已证明不具列明利害；第一位为打包判别，不将例外当拒付或直接推定联邦分担
theorem clinicForms :
    clinicServices true true true true false true true = (true,true) ∧
    clinicServices true true true true true true true = (false,true) ∧
    clinicServices true false true true false false true = (false,false) ∧
    clinicServices true true true true false true false = (true,false) ∧
    certification true true false true = true ∧ certification true true true false = true ∧
    certification true true false false = false ∧ certification true false true false = false := by decide

def borderPA (licensed providerNum emergency near listed unavailable granted numberOnBill : Bool)
    (distance closest : Nat) :=
  licensed && providerNum && (emergency || (near && listed && decide (distance < closest)) ||
    (unavailable && granted && numberOnBill))
--@ 7707 | 非紧急州外一般须麻州不可得且审批号入单，指定邻州边境另取严格更近例外，不免当地执照和州提供者号码 | 固定其余给付门槛，closest为最近适格同等麻州机构，比较距离时存在适格对照；只测本条授权例外
theorem acrossBorder (distance closest : Nat) :
    (borderPA true true false true true false false false distance closest = true ↔ distance < closest) ∧
    borderPA false true false true true false false false 5 10 = false ∧
    borderPA true true false false true true true false 5 10 = false ∧
    borderPA true true false false true true true true 5 10 = true := by
  simp [borderPA]

def clinicBill (member covered participated licensed outside medicaid physician clinic common : Bool) :=
  member && covered && participated && licensed && (!outside || medicaid) && physician && clinic && common
--@ 7710 7712 7713 7717 7721 | 绝育诊所服务支付须适格会员类别、当日参加、持证医师在诊所，州外另看所在州Medicaid或同等项目与一般账务条件 | 仅按诊所申报及101 CMR 313费表的必要门槛，非其他项目或手术一般合法性
theorem clinicProvider :
    clinicBill true true true true false false true true true = true ∧
    clinicBill true true true true true false true true true = false ∧
    clinicBill true true false true false false true true true = false ∧
    clinicBill true true true true true true false true true = false ∧
    clinicBill true false true true true true true true true = false ∧
    clinicBill true true true true true true true true false = false := by decide

def consentStatus (incapacity competentSpecific detained voluntaryPsych : Bool) :=
  !((incapacity && !competentSpecific) || detained || voluntaryPsych)
def qualifying (age : Nat) (status voluntary documented : Bool) :=
  decide (18 ≤ age) && status && voluntary && documented
def formNumber (age : Nat) : Nat := if age < 18 then 0 else if age < 21 then 18 else 21
--@ 7711 7714 7716 7720 | 追溯资格不免同意时满18及资格门槛，18到20与21以上表格分流，特定能力另有裁定仍独立看收治 | 限.402界定收治及法院裁定，未满18用0表示无此路径，表格取同意时年龄且跨期无年龄变化，记录另核.410及.411
theorem ageForms (age : Nat) :
    ((qualifying age true true true = true ∧ formNumber age ≠ 21) ↔ 18 ≤ age ∧ age < 21) ∧
    consentStatus true true false false = true ∧ consentStatus true false false false = false ∧
    consentStatus true true false true = false ∧ consentStatus false false true false = false ∧
    qualifying 20 true true false = false := by
  refine ⟨?_,by decide⟩
  simp [qualifying,formNumber]
  split
  · omega
  · split <;> omega

def accessibleConsent (writtenLanguage spokenLanguage interpreter signed accessible witness : Bool) :=
  ((writtenLanguage && spokenLanguage) || (interpreter && signed)) && accessible && witness
def retention (years : Nat) (copy1 copy2 onFile previous continuity : Bool) :=
  (copy1 && copy2 && onFile && decide (6 ≤ years),previous && continuity)
--@ 7718 7720 7722 | 书面或口头任一不理解均须翻译并同意时签日，障碍沟通安排与允许见证并存，两家申报各附副本，诊所记录六年且连续旧资料可不重填 | 固定其他口头告知、时限、术后签名及原件交付已足，第二位仅旧基础信息重复录入的免除，不免永久档案副本
theorem languageAccess :
    accessibleConsent true false false false true true = false ∧
    accessibleConsent false true true false true true = false ∧
    accessibleConsent false true true true true true = true ∧
    accessibleConsent true true false false false true = false ∧
    retention 6 true false true true true = (false,true) ∧
    retention 6 true true true true false = (true,false) ∧ retention 5 true true true true true = (false,true) := by decide


--@ 7010 7016 7021 7022 | 两人均正工时的两档子域也只删一格，旧30或31配29或30均可，新各自最高可与另一低档并存 | 两档为指定助理分担量、无其他消费者，两方均通过非数量门槛，maySchedule另作两方批准必要性的反事实核对
theorem fourSchedules :
    maySchedule 20260621 30 29 true true = true ∧ maySchedule 20260621 30 30 true true = true ∧
    maySchedule 20260621 31 29 true true = true ∧ maySchedule 20260621 31 30 true true = true ∧
    maySchedule 20260712 30 29 true true = true ∧ maySchedule 20260712 30 30 true true = true ∧
    maySchedule 20260712 31 29 true true = true ∧ maySchedule 20260712 31 30 true true = false ∧
    maySchedule 20260621 31 30 false true = false ∧ maySchedule 20260621 31 30 true false = false := by decide

def externalFinding (noticed disputedExistence disputedAmount : Bool) :=
  (noticed && disputedExistence,noticed && disputedAmount)
--@ 7505 7507 | 其他联邦或州机关认定超付且通知载明时，只能争有无该认定，不得在本程序争其金额或依据 | 第一位为可争范围，第二位为越界的金额争执；不限制对原机关的其他救济
theorem narrowDispute :
    externalFinding true true false = (true,false) ∧ externalFinding true false true = (false,true) ∧
    externalFinding true true true = (true,true) ∧ externalFinding false true true = (false,false) := by decide
end MA.Health57.Health
#print axioms MA.Health57.Health.twoProviderRoutes
#print axioms MA.Health57.Health.sellerNumber
#print axioms MA.Health57.Health.observationNotice
#print axioms MA.Health57.Health.groundAndTiming
#print axioms MA.Health57.Health.returnClock
#print axioms MA.Health57.Health.copiedDeadline
#print axioms MA.Health57.Health.emergencyAppeal
#print axioms MA.Health57.Health.missingAdvocate
#print axioms MA.Health57.Health.categoryShift
#print axioms MA.Health57.Health.alternativeCare
#print axioms MA.Health57.Health.laterStart
#print axioms MA.Health57.Health.overridesApproval
#print axioms MA.Health57.Health.notAnEviction
#print axioms MA.Health57.Health.inventoryGap
#print axioms MA.Health57.Health.equipmentReferences
#print axioms MA.Health57.Health.auditReview
#print axioms MA.Health57.Health.noPaymentClaim
#print axioms MA.Health57.Health.uninterruptedLeave
#print axioms MA.Health57.Health.returnVsPay
#print axioms MA.Health57.Health.tenDays
#print axioms MA.Health57.Health.withdrawing
#print axioms MA.Health57.Health.remainAndReturn
#print axioms MA.Health57.Health.authorityAndRisk
#print axioms MA.Health57.Health.pettyLimit
#print axioms MA.Health57.Health.pettyRelease
#print axioms MA.Health57.Health.reportsAndAccess
#print axioms MA.Health57.Health.warningNotLoss
#print axioms MA.Health57.Health.departing
#print axioms MA.Health57.Health.estateRoute
#print axioms MA.Health57.Health.twoHomes
#print axioms MA.Health57.Health.silenceNoFunding
#print axioms MA.Health57.Health.careVsTrainee
#print axioms MA.Health57.Health.fullNotPartial
#print axioms MA.Health57.Health.vocation
#print axioms MA.Health57.Health.jointBudget
#print axioms MA.Health57.Health.sameProjections
#print axioms MA.Health57.Health.capNotEligibility
#print axioms MA.Health57.Health.domesticCare
#print axioms MA.Health57.Health.homeRestrictions
#print axioms MA.Health57.Health.changedExactly
#print axioms MA.Health57.Health.unchangedOn
#print axioms MA.Health57.Health.oneSource
#print axioms MA.Health57.Health.changedReferences
#print axioms MA.Health57.Health.advanceRange
#print axioms MA.Health57.Health.bathroom
#print axioms MA.Health57.Health.threeResidential
#print axioms MA.Health57.Health.differentItems
#print axioms MA.Health57.Health.supportDocumentation
#print axioms MA.Health57.Health.accessibleTravel
#print axioms MA.Health57.Health.trainedCare
#print axioms MA.Health57.Health.premisesAndStaff
#print axioms MA.Health57.Health.sendOrReceive
#print axioms MA.Health57.Health.controllingGuide
#print axioms MA.Health57.Health.healthParity
#print axioms MA.Health57.Health.referralVsReview
#print axioms MA.Health57.Health.inpatientClocks
#print axioms MA.Health57.Health.disclosureChain
#print axioms MA.Health57.Health.judgments
#print axioms MA.Health57.Health.claimIdentity
#print axioms MA.Health57.Health.fitting
#print axioms MA.Health57.Health.hybridRates
#print axioms MA.Health57.Health.fineBound
#print axioms MA.Health57.Health.correctProcedure
#print axioms MA.Health57.Health.disputeTracks
#print axioms MA.Health57.Health.withheld
#print axioms MA.Health57.Health.installment
#print axioms MA.Health57.Health.paperRequest
#print axioms MA.Health57.Health.teachingRecord
#print axioms MA.Health57.Health.priorRequest
#print axioms MA.Health57.Health.twoNineties
#print axioms MA.Health57.Health.laterLimit
#print axioms MA.Health57.Health.finalAppealGate
#print axioms MA.Health57.Health.insuranceLimits
#print axioms MA.Health57.Health.signVsPay
#print axioms MA.Health57.Health.firstSubmission
#print axioms MA.Health57.Health.spongeBath
#print axioms MA.Health57.Health.significant
#print axioms MA.Health57.Health.literalLevels
#print axioms MA.Health57.Health.publicAccess
#print axioms MA.Health57.Health.visitsAndCapacity
#print axioms MA.Health57.Health.intakePlan
#print axioms MA.Health57.Health.separateLeaves
#print axioms MA.Health57.Health.switchingFoster
#print axioms MA.Health57.Health.relocation
#print axioms MA.Health57.Health.aggregateCut
#print axioms MA.Health57.Health.sameSchedules
#print axioms MA.Health57.Health.invisibleCorner
#print axioms MA.Health57.Health.workAuthorization
#print axioms MA.Health57.Health.pcaWork
#print axioms MA.Health57.Health.categories
#print axioms MA.Health57.Health.addOn
#print axioms MA.Health57.Health.fewerHours
#print axioms MA.Health57.Health.intakePCM
#print axioms MA.Health57.Health.livingPA
#print axioms MA.Health57.Health.absenceCaps
#print axioms MA.Health57.Health.tlFacility
#print axioms MA.Health57.Health.billingRoute
#print axioms MA.Health57.Health.rectangleCut
#print axioms MA.Health57.Health.threeDurations
#print axioms MA.Health57.Health.otherState
#print axioms MA.Health57.Health.renewalBeyondPrognosis
#print axioms MA.Health57.Health.concurrentCare
#print axioms MA.Health57.Health.clockSeparation
#print axioms MA.Health57.Health.requestExceptions
#print axioms MA.Health57.Health.providerIntegrity
#print axioms MA.Health57.Health.auditHospice
#print axioms MA.Health57.Health.specialized
#print axioms MA.Health57.Health.intersectPlans
#print axioms MA.Health57.Health.dhOffice
#print axioms MA.Health57.Health.dhAudit
#print axioms MA.Health57.Health.areaAndCensus
#print axioms MA.Health57.Health.transportation
#print axioms MA.Health57.Health.safetyCycle
#print axioms MA.Health57.Health.handNotice
#print axioms MA.Health57.Health.conscience
#print axioms MA.Health57.Health.clinicForms
#print axioms MA.Health57.Health.acrossBorder
#print axioms MA.Health57.Health.clinicProvider
#print axioms MA.Health57.Health.ageForms
#print axioms MA.Health57.Health.languageAccess
#print axioms MA.Health57.Health.fourSchedules
#print axioms MA.Health57.Health.narrowDispute
