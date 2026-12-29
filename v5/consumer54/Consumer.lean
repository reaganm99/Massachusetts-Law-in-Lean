import Std
namespace MA.Consumer54

/- I. Massachusetts information privacy. Distinguish covered records,
events, duties owed to particular people, and enforcement. -/
abbrev breachPI (surnameAndGivenOrInitial common otherState publicSource : Bool) :=
  surnameAndGivenOrInitial=true ∧ (common=true ∨ otherState=true) ∧ publicSource=false
abbrev disposalPI (surnameAndGivenOrInitial common biometric : Bool) :=
  surnameAndGivenOrInitial=true ∧ (common=true ∨ biometric=true)

--@ 30530 30537 | 姓名配单一生物指标落入处置法列项但不足触发泄露法个人信息定义；两章不能共用同一个识别开关 | 同一麻州居民、非公开来源，common仅取社保号、驾照、麻州证件或可访问账户号，排除其他证件差别
theorem biometricDifference (name common bio : Bool) :
    (disposalPI name common bio ∧ ¬breachPI name common false false ↔
      name=true ∧ bio=true ∧ common=false) ∧
    ¬breachPI true true false true ∧ disposalPI true true false := by
  cases name <;> cases common <;> cases bio <;> decide

abbrev breach (unauthorized materialRisk goodFaith laterMisuse furtherDisclosure : Bool) :=
  unauthorized=true ∧ materialRisk=true ∧
    ¬(goodFaith=true ∧ laterMisuse=false ∧ furtherDisclosure=false)
abbrev trigger (knownBreach knownUnauthorized : Bool) :=
  knownBreach=true ∨ knownUnauthorized=true

--@ 30530 30532 | 未加密资料遭无权者取得而未达重大风险时，泄露定义可不成立，通知的第二独立触发条件却可成立 | 私人所有者已知未经授权者取得，不属善意合法目的；另验善意取得但后续滥用分支，不扩张善意例外
theorem riskAndNotice :
    ¬breach true false false false false ∧ trigger false true ∧
    ¬breach true true true false false ∧ breach true true true true false ∧
    breach true true true false true ∧ ¬trigger false false := by decide

abbrev maySubstitute (dollars people : Nat) (insufficient : Bool) :=
  250000 < dollars ∨ 500000 < people ∨ insufficient=true
abbrev substituteContents (emailsAvailable website sentEmails homepage statewide : Bool) :=
  (emailsAvailable=true → sentEmails=true) ∧ (website=true → homepage=true) ∧ statewide=true

--@ 30530 | 书面通知成本恰二十五万美元及受影响者恰五十万均不足，联系信息不足独立开启替代路径；有网站与邮箱还需全州媒体 | 成本与人数已可证明，非强制使用替代方式，所要求明示程度与覆盖范围作为合格事实
theorem noticeChannel :
    ¬maySubstitute 250000 500000 false ∧ maySubstitute 250001 500000 false ∧
    maySubstitute 250000 500001 false ∧ maySubstitute 0 10 true ∧
    substituteContents false false false false true ∧
    ¬substituteContents true true true true false ∧ ¬substituteContents true true false true true := by decide

abbrev upstream (store ownOrLicense known : Bool) :=
  store=true ∧ ownOrLicense=false ∧ known=true
abbrev downstream (ownOrLicense known : Bool) := ownOrLicense=true ∧ known=true

--@ 30532 | 同一方同一批数据已知触发且实际保存时，§3(a)仅维护者上报与§3(b)所有或获许可者对外通知角色互斥 | 固定仅按本法规分工，合同义务及机关追加报告另查，不把规章中为安全管理而定义的所有概念挪到通知款
theorem roleSplit (own : Bool) :
    (upstream true own true ↔ ¬downstream own true) ∧
    ¬upstream false false true ∧ ¬downstream own false := by
  cases own <;> decide

abbrev officialFields (nature count : Bool) := nature=true ∧ count=true
abbrev residentFields (nature count : Bool) := nature=false ∧ count=false
abbrev paired (officialNature officialCount residentNature residentCount : Bool) :=
  officialFields officialNature officialCount ∧ residentFields residentNature residentCount

--@ 30532 | 同一事件给监管者与居民的两种通知，就事件性质与所涉人数四个位置仅有一种合格组合；共用未改文本必失败 | §3(b)仅比这两项，人数为通知时所知，不将送交监管者的居民通知样本等同监管主通知；不涉及判定总体合规
theorem oneTemplate (n k x y : Bool) :
    (paired n k x y ↔ n=true ∧ k=true ∧ x=false ∧ y=false) ∧
    ¬paired n k n k ∧ paired true true false false := by
  cases n <;> cases k <;> cases x <;> cases y <;> decide

abbrev released (lifts informsAgain : Bool) := lifts=true ∧ informsAgain=true
abbrev delayGround (risk writtenAG told lifts again : Bool) :=
  risk=true ∧ writtenAG=true ∧ told=true ∧ ¬released lifts again

--@ 30532 30534 | 人数未明本身不支持延迟。执法机关认定刑事调查受妨碍、书面告知检察长并告知义务人后可暂缓，解除并告知后恢复及时通知 | 仅测§4例外，假设已按此暂缓，原触发无争议；迟延合理性、合作及更新信息另核
theorem resumeNotice :
    ¬delayGround false false false false false ∧ ¬delayGround true false true false false ∧
    ¬delayGround true true false false false ∧ delayGround true true true false false ∧
    ¬delayGround true true true true true := by decide

abbrev federalRoute (compliant procedures residents ag director : Bool) :=
  compliant=true ∧ procedures=true ∧ residents=true ∧ ag=true ∧ director=true
abbrev posted (sample report : Nat) := sample≤1 ∧ report≤10

--@ 30535 30532 | 适用联邦程序并通知居民仍需及时通知州检察长和主任；办公室网站的样本一工作日与通报更新十工作日为不同外限 | §5当事人为person，主管机关通知含应有措施；§3(c)在另行收到样本与可核通报、无碍调查且可行时按收件计，及时要求另核
theorem officialSteps :
    ¬federalRoute true true true false true ∧ ¬federalRoute true true true true false ∧
    federalRoute true true true true true ∧ ¬federalRoute false true true true true ∧
    posted 1 10 ∧ ¬posted 2 10 ∧ ¬posted 1 11 := by decide

abbrev agNoticePath (breachViolation disposalViolation tro conference : Bool) (lead : Nat) :=
  (breachViolation=true ∨ disposalViolation=true) ∧
    (tro=true ∨ (conference=true ∧ 5 ≤ lead))

--@ 30536 30539 30466 | 两章均可转检察长依93A第4条执法；按该程序，处置违规单独成立也要查五天通知和商谈机会，寻求临时限制令除外 | 已另证对应违反以及其他起诉条件，只核§4程序门槛，不认定确有违反或得重复处罚
theorem lawSpecific :
    agNoticePath false true false true 5 ∧ ¬agNoticePath false true false true 4 ∧
    agNoticePath true false true false 0 ∧ ¬agNoticePath true true false false 7 ∧
    ¬agNoticePath false false true true 5 := by decide

abbrev safeguards (isPrivate covered written employeeAssigned : Bool) :=
  isPrivate=true ∧ covered=true ∧ ¬(written=true ∧ employeeAssigned=true)
abbrev computerScope (stores transmits : Bool) := stores=true ∨ transmits=true

--@ 30531 8051 8053 8054 | 私营持有者仅保纸档也须书面计划并指定维护员工，只有电子传输而不存储仍进入计算机安全条款 | §2(a)民间规制与(b)(c)公共机关路径分开，主体使用规章定义，技术要素以可行为限
theorem paperRecords :
    safeguards true true false true ∧ safeguards true true true false ∧
    ¬safeguards true true true true ∧ ¬safeguards false true false false ∧
    ¬computerScope false false ∧ computerScope false true ∧ computerScope true false := by decide

abbrev reviewRequired (annual materialImpact : Bool) :=
  annual=true ∨ materialImpact=true
abbrev contractGap (executed today : Nat) (hasTerm : Bool) :=
  20100301 ≤ today ∧ hasTerm=false ∧ ¬(executed ≤ 20100301 ∧ today < 20120301)

--@ 8053 8055 | 全面合规日与旧服务合同过渡期分离，2010年3月1日签约可享过渡，次日签则不可，2012年3月1日起不再依此 | 按until不含终日解读，日期码，限§17.03(2)(f)2；合理选择第三方及年度或重大变动复核另存
theorem grandfatheredServices :
    ¬contractGap 20100301 20120229 false ∧ contractGap 20100302 20120229 false ∧
    contractGap 20100301 20120301 false ∧ ¬contractGap 20100302 20120301 true ∧
    reviewRequired false true ∧ reviewRequired true false ∧ ¬reviewRequired false false := by decide


/- II. Student-loan servicing. An applicable federal requirement is
an input here. Its content is not inferred from the state section. -/
abbrev noPayServicing (records communicates facilitates ombudsman assistance : Bool) :=
  ((records=true ∧ communicates=true) ∨ facilitates=true) ∧
  ombudsman=false ∧ assistance=false
abbrev borrower (residentObligor sharesWithResident : Bool) :=
  residentObligor=true ∨ sharesWithResident=true
abbrev exemptServicer (bankOrUnion : Bool) (ownedPercent : Nat) (publicOrNonprofit : Bool) :=
  bankOrUnion=true ∨ ownedPercent=100 ∨ publicOrNonprofit=true

--@ 30546 30547 | 免还款期代持有人维持账户并联络仍可构成服务，与本州借款人共同负担者也入定义；银行持股99%本身不满足全资豁免 | §1两种公职行为排除，贷款主要用于法列教育支出，银行等持股用整百分数，院校仅合格公立或非营利高校
theorem noPayment :
    noPayServicing true true false false false ∧
    ¬noPayServicing true false false false false ∧
    ¬noPayServicing true true true true false ∧ ¬noPayServicing true true true false true ∧
    borrower false true ∧ ¬exemptServicer false 99 false ∧ exemptServicer false 100 false := by decide

abbrev serviceGate (ordinary automaticLicense stillUnderContract federalWork : Bool) :=
  ordinary=true ∨ (automaticLicense=true ∧ stillUnderContract=true ∧ federalWork=true)
abbrev terminationReport (elapsed : Nat) (written : Bool) :=
  elapsed ≤ 7 ∧ written=true

--@ 30547 | 持自动牌照不覆盖联邦合同外业务，停止该合同履行时立即失效，收到终止通知起七个工作日的报告期不延长牌照 | §2(a)(f)非豁免人、仅有一份合格联邦合同，终止与收到通知同日，普通许可其他要求另核
theorem noSevenDayGrace :
    serviceGate false true true true ∧ ¬serviceGate false true true false ∧
    ¬serviceGate false true false true ∧ terminationReport 7 true ∧
    ¬terminationReport 8 true ∧ serviceGate true false false false := by decide

abbrev promptRenewal (expiry filed : Nat) := filed+30 ≤ expiry
abbrev continuesPending (expiry filed : Nat) (resolved : Bool) :=
  filed ≤ expiry ∧ resolved=false

--@ 30547 | 普通牌照续展晚于提前三十日要求却仍在到期日内，恰是可面临迟延费但审查未决时旧证仍延续的区间 | 申请完整、普通(e)证未另受处分，未发新证或有理由拒绝通知；多州程序另定除外
theorem renewalOverlap (expiry filed : Nat) :
    (¬promptRenewal expiry filed ∧ continuesPending expiry filed false ↔
      filed ≤ expiry ∧ expiry < filed+30) ∧
    continuesPending expiry expiry false ∧ ¬continuesPending expiry expiry true := by
  unfold promptRenewal continuesPending
  simp
  omega

abbrev initialCosts (license investigation extra : Nat) := license + investigation + extra
abbrev managerReview (organization officeManager required : Bool) :=
  organization=true ∧ officeManager=true ∧ required=true

--@ 30547 30549 16013 | 收费表上普通初次一年与自动联邦各一次取证调查费用均1300美元，多州系统额外收费另交，办公室经理可依要求受查 | 801 CMR 4.02银行分部(47)至(50)快照，未计担保或其他费用；自动证取证后交款不等于年费，背景调查为裁量
theorem feesAndManagers (extra : Nat) :
    initialCosts 1000 300 extra = 1300+extra ∧
    (initialCosts 1000 300 extra = 1300 ↔ extra=0) ∧
    managerReview true true true ∧ ¬managerReview true true false := by
  simp [initialCosts, managerReview]

abbrev federalViolation (applies violation : Bool) := applies=true ∧ violation=true
abbrev suspension (ordinary : Bool) (count : Nat) := ordinary=true ∧ 1 ≤ count
abbrev revokeOrdinary (ordinary : Bool) (count : Nat) (recklessOrWillful publicInterest : Bool) :=
  ordinary=true ∧ (2 ≤ count ∨ recklessOrWillful=true ∨ publicInterest=true)

--@ 30551 30552 | 适用联邦服务要求的单次违反转入州章后可入普通牌照暂停条款，单凭一次不足达到撤销计次分支，鲁莽故意或公共利益另可 | §7(d)(e)限定§2(e)证和同一证期，计次输入含法列拒证事实，未据此排除(f)其他权力或调查权
theorem singleFederal (n : Nat) :
    federalViolation true true ∧ ¬federalViolation false true ∧
    (suspension true n ∧ ¬revokeOrdinary true n false false ↔ n=1) ∧
    revokeOrdinary true 1 true false ∧ revokeOrdinary true 1 false true ∧
    ¬revokeOrdinary false 2 false false := by
  simp [federalViolation, suspension, revokeOrdinary]
  omega

abbrev recordsAccess (necessary reasonableConcealmentRisk : Bool) :=
  necessary=true ∧ reasonableConcealmentRisk=false
abbrev payExam (invoice paid : Nat) := invoice ≤ paid ∧ paid ≤ invoice+30

--@ 30552 | 接受调查者日常营业所需访问在有合理掩盖篡毁风险时不再获该句保障，费用三十日从收到账单算 | §7(a)(b)专员调阅权限另存，费用含必要州外差旅，未将丧失保障读成必须拒绝
theorem examInvoice :
    recordsAccess true false ∧ ¬recordsAccess true true ∧ payExam 20 50 ∧
    ¬payExam 20 51 ∧ ¬payExam 0 50 := by decide

/- III. Consumers and repair businesses. No inference about the right to
open a safety-critical system, e.g. a security-module exception, is made. -/
abbrev threshold (pounds year : Nat) := (if 14000 < pounds then 2013 else 2002) ≤ year
abbrev independent (affiliated isDealer otherMake : Bool) :=
  affiliated=false ∨ (isDealer=true ∧ otherMake=true)
abbrev infoFloor (sameSystem secret franchiseOnly : Bool) :=
  sameSystem=true ∧ secret=false ∧ franchiseOnly=false

--@ 30540 30541 | 符合定义的普通车与重型车诊修信息门槛在2012车型年因额定总重是否超过14000磅而分开，经销商修其他品牌也可按独立机构处理 | §1及§2(a)，重型取专门年份，麻州销售、其余车辆条件齐，非安全例外，厂家经销网络同内容可付费取得
theorem heavyBoundary :
    threshold 14000 2012 ∧ ¬threshold 14001 2012 ∧ threshold 14001 2013 ∧
    ¬threshold 13999 2001 ∧ independent true true true ∧ ¬independent true true false := by decide

abbrev clauseVoid (franchise restrictCompliance : Bool) :=
  franchise=true ∧ restrictCompliance=true

--@ 30542 30543 30544 | 独立维修知情范围排除强制泄露商业秘密及纯非诊修信息，保护特许协议也不保留限缩厂家守法的合同条款 | §3至5只测本章强制范围，符合其他诊修信息条件，非诊修资料限定特许双方依约交换，不评价资料实际属性
theorem franchiseBoundary :
    infoFloor true false false ∧ ¬infoFloor true true false ∧ ¬infoFloor true false true ∧
    clauseVoid true true ∧ ¬clauseVoid true false ∧ ¬clauseVoid false true := by decide

abbrev dataPlatform (equipped : Bool) (year : Nat) := equipped=true ∧ 2022 ≤ year
abbrev noticeDealer (equipped saleOrLease : Bool) (classNo : Nat) :=
  equipped=true ∧ saleOrLease=true ∧ (classNo=1 ∨ classNo=2)
abbrev noticeDone (provided signed copy : Bool) := provided=true ∧ signed=true ∧ copy=true

--@ 30541 | §2(f)平台义务2022车型年起，(h)签收通知文字无同样年份限制，二类商租售配备系统的旧车型仍入通知筛选 | 按州文分支比对，给表、签名、交回签字复本均核，不处理联邦先占、诉讼状态或技术开放方案
theorem oldCarForm :
    ¬dataPlatform true 2021 ∧ noticeDealer true true 2 ∧
    ¬noticeDealer true false 2 ∧ dataPlatform true 2022 ∧
    ¬noticeDone true true false ∧ noticeDone true true true := by decide


/- IV. Advertising, distribution and dealer contracts. -/
abbrev billboardCourt (interested department city ag violation : Bool) :=
  violation=true ∧ (interested=true ∨ department=true ∨ city=true ∨ ag=true)
abbrev restAuthorization (infoCenter pamphlets : Bool) : Bool × Bool :=
  (infoCenter || pamphlets, infoCenter)

--@ 30497 | 高速公路户外广告的衡平制止入口包括利害关系人和市镇，无须均以检察长为申请人，仍以违反本章为条件 | 仅列明部分适格人，在最高司法法院或高等法院申请，未认定实体违反、管辖以外救济或机关改组
theorem petitioners :
    billboardCourt true false false false true ∧ billboardCourt false false true false true ∧
    ¬billboardCourt true false false false false ∧ ¬billboardCourt false false false false true := by decide

--@ 30498 30499 | 安全休息区资料中心既有部门设置权又有与联邦交通部长订约路径；单独提供广告册仅见前一授权 | 限§6和§7第二段所列活动，后项仅指资料中心协议，不判协议实已订立或其他订约授权
theorem restAreas :
    restAuthorization false true = (true,false) ∧ restAuthorization true false = (true,true) ∧
    restAuthorization false false = (false,false) := by decide

abbrev marketing (promise mark occupancy : Bool) :=
  promise=true ∨ mark=true ∨ occupancy=true
abbrev historyMonths (supplied : Nat) := min 36 supplied
abbrev allowedPromo (forced supplierPays dealerElectsOwn : Bool) :=
  forced=false ∧ (supplierPays=true ∨ dealerElectsOwn=true)

--@ 30500 30502 30503 | 具备经销商身份后仅授站址占用也可入营销约定，既往信息最多三年且须签约前书面交，供应商全额支付不当然授权强迫参加促销 | 经销商另有法定书面基础，§3取有记录的供货史与前任，§3A区分自愿选择，按不强迫解释
theorem petroleumHistory (m : Nat) :
    marketing false false true ∧ ¬marketing false false false ∧
    (historyMonths m = m ↔ m ≤ 36) ∧ historyMonths 60 = 36 ∧
    ¬allowedPromo true true false ∧ allowedPromo false false true ∧
    allowedPromo false true false := by
  simp [marketing, historyMonths, allowedPromo]
  omega

abbrev offerDue (merchantable source noOtherClaim : Bool) (elapsed : Nat) :=
  merchantable=true ∧ source=true ∧ noOtherClaim=true ∧ elapsed ≤ 30
abbrev depositInterest (months paymentDay : Nat) := 12 ≤ months ∧ paymentDay ≤ 30

--@ 30504 30505 | 终止后两项三十天的客体不同，有他人留置可排除库存善意回购要约，不能排除足一年的押金利息 | 取终止而非单独取消，适售商品向该供应商购买，年息6%自首日；未将作出要约等同完成支付
theorem inventoryAndDeposit :
    ¬offerDue true true false 30 ∧ offerDue true true true 30 ∧ ¬offerDue true true true 31 ∧
    depositInterest 12 30 ∧ ¬depositInterest 11 30 ∧ ¬depositInterest 12 31 := by decide

abbrev protectedHeir (months : Nat) (spouse adultChild designated qualified : Bool) :=
  36 ≤ months ∧ (spouse=true ∨ adultChild=true) ∧ designated=true ∧ qualified=true
abbrev unlawfulOnDeath (deathTerm : Bool) (protectedDealer : Prop) :=
  deathTerm=true ∧ protectedDealer
abbrev enforcementBlocked (violation : Prop) (suitOnTerm : Bool) := violation ∧ suitOnTerm=true
abbrev objection (election reply : Nat) := election ≤ reply ∧ reply ≤ election+21
abbrev challenge (received commenced : Nat) :=
  received ≤ commenced ∧ commenced ≤ received+90

--@ 30506 30507 30511 | 连续经营三年且生前指定合格成年子女时，违反§5A的死亡终止条款受§5和§7B限制；答复期从书面选择起九十日诉期从收到拒绝起 | 仅核州法文本，21日内有效选择且其余接手条件足，拒绝附理由，未判断联邦PMPA排除或整合同失效
theorem successorClock :
    enforcementBlocked (unlawfulOnDeath true (protectedHeir 36 false true true true)) true ∧
    ¬enforcementBlocked (unlawfulOnDeath false (protectedHeir 36 false true true true)) true ∧
    ¬protectedHeir 35 true false true true ∧
    ¬protectedHeir 40 false true true false ∧ objection 20 41 ∧ ¬objection 20 42 ∧
    challenge 43 133 ∧ ¬challenge 41 133 ∧ ¬challenge 43 134 := by decide

abbrev deemedApproval (elapsed : Nat) (answered : Bool) :=
  21 < elapsed ∧ answered=false
abbrev coercion (hinders threats preventJoining : Bool) :=
  (hinders=true ∨ threats=true) ∧ preventJoining=true
abbrev evidenceRoute (final listedProceeding federalCondition : Bool) :=
  final=true ∧ listedProceeding=true ∧ federalCondition=true
abbrev survivingClause (sameClause sameApplication : Bool) :=
  sameClause=false ∨ sameApplication=false

--@ 30507 | 供应商在继任人书面选择后二十一日内未答复期满视为同意，不能把沉默一律解作拒绝 | 已满足该条所有指定和接续条件，elapsed按整日经过，观察第22日
theorem silentSupplier :
    deemedApproval 22 false ∧ ¬deemedApproval 20 false ∧ ¬deemedApproval 22 true := by decide

--@ 30508 30510 30512 | 假设§5A某项失效仍须独立核查阻止入会的威胁，另案裁判作初步证据还需终局和联邦条件 | 对照局部适用无效的可分性，协会由经销商组成；§7A列举程序且15 USC 16条件作为外部输入
theorem independentRemedy :
    survivingClause false false ∧ ¬survivingClause true true ∧ coercion false true true ∧
    ¬coercion true true false ∧ evidenceRoute true true true ∧ ¬evidenceRoute true true false ∧
    ¬evidenceRoute false true true := by decide

abbrev screening (metro openToAll : Bool) (screen event : Nat) :=
  metro=true ∧ openToAll=true ∧ screen < event
abbrev blind (solicits : Bool) (screen event : Nat) :=
  solicits=true ∧ ¬screening true true screen event
abbrev invitationInfo (screened givesDate givesTime givesPlace : Bool) :=
  screened=true ∨ (givesDate=true ∧ givesTime=true ∧ givesPlace=true)

--@ 30515 30516 | 先发邀标、后行业放映、再收标时，列齐放映信息不能自动满足禁止盲标中的招揽时序 | 发行方书面邀标确有招揽，假设波士顿都会区向所有有意放映者开放，事件编号；分别考察信息条款和先后规则，不称法条冲突
theorem screeningOrder :
    invitationInfo false true true true ∧ blind true 3 1 ∧ screening true true 3 4 ∧
    ¬screening false true 3 4 ∧ ¬screening true false 3 4 ∧ ¬invitationInfo false true true false := by decide

/- V. Farm and other covered equipment. -/
abbrev singleLine (fromOne units salesThreeYears : Nat) :=
  0 < units ∧ 3*units ≤ 4*fromOne ∧ 60000000 < salesThreeYears
abbrev excludedDealer (single designatedIndustrialBusiness : Bool) :=
  single=true ∧ designatedIndustrialBusiness=true

--@ 30519 | 新产品存货单一来源达75%为含端点，三年年均销售额须严超二千万；单线还须主营指定行业才排除 | 统一口径的存货量，三年全辖区销售额之和为整美元，主营产业认定另作事实
theorem twoThresholds :
    ¬singleLine 75 100 60000000 ∧ singleLine 75 100 60000001 ∧
    ¬singleLine 74 100 70000000 ∧ ¬excludedDealer true false ∧ excludedDealer true true := by decide

abbrev normalTermination (notice : Nat) (noncompliance comparable : Bool) :=
  120 ≤ notice ∧ noncompliance=true ∧ comparable=true
abbrev immediateEnd (bankruptcy intentionalMaterial securedDefault : Bool) :=
  bankruptcy=true ∨ intentionalMaterial=true ∨ securedDefault=true
abbrev repurchaseDuty (requestDays : Nat) (voluntaryBankruptcy intentionalMaterial securedDefault : Bool) :=
  requestDays ≤ 30 ∧ voluntaryBankruptcy=false ∧ intentionalMaterial=false ∧ securedDefault=false

--@ 30522 30523 | 第三人提出破产申请可落入州文即时终止分支，库存回购除外项却仅写自愿申请，不能照搬全部触发项 | §2(b)和§3(a)有限文字对照，假设已有效终止、须备货、书面请求且无其他违约，未断言破产法下可实际终止
theorem involuntaryPetition :
    ¬normalTermination 119 true true ∧ normalTermination 120 true true ∧
    ¬normalTermination 120 true false ∧ immediateEnd true false false ∧
    repurchaseDuty 30 false false false ∧ ¬repurchaseDuty 30 true false false ∧
    ¬repurchaseDuty 31 false false false := by decide

abbrev eligiblePart (shortLife soldInSets keep lateOrder fromSupplier : Bool) :=
  shortLife=false ∧ soldInSets=false ∧ keep=false ∧ lateOrder=false ∧ fromSupplier=true
abbrev repurchaseCents (currentDollars : Nat) (obsolete : Bool) :=
  if obsolete then 85*currentDollars else 90*currentDollars

--@ 30524 30525 | 可回购的全新未损零件按普通与被替代分类每一美元现净价相差五美分，拆套单件、接通知后订货或非供应商来源可排除 | 仅比较§4(b)(2)(3)，无重新包装需要，obsolete指superseded而非non-current，§5独立核库存例外
theorem replacementDiscount (d : Nat) :
    repurchaseCents d false = repurchaseCents d true + 5*d ∧
    eligiblePart false false false false true ∧ ¬eligiblePart false true false false true ∧
    ¬eligiblePart false false false true true ∧ ¬eligiblePart false false false false false := by
  simp [repurchaseCents, eligiblePart]
  omega

abbrev payRepurchase (received paid : Nat) := received ≤ paid ∧ paid ≤ received+45
abbrev verifyEligible (request examines : Nat) := request ≤ examines ∧ examines ≤ request+90

--@ 30524 | 核查九十日与付清四十五日的起点不同，若到货晚于请求不到四十五日，核查最末日已超过付款外限 | 书面请求、实际收到库存分别编号，假设先请求后收货，无抵销，不裁定迟延罚金或核查是否可中止
theorem differentStarts (r a : Nat) (h : r ≤ a) :
    verifyEligible r (r+90) ∧ (¬payRepurchase a (r+90) ∧ a ≤ r+90 ↔ a < r+45) := by
  unfold verifyEligible payRepurchase
  omega

abbrev assigneeBound (assetPurchaser survivingEntity otherAssignment : Bool) :=
  assetPurchaser=true ∨ survivingEntity=true ∨ otherAssignment=true
abbrev securityPersists (perfected unrelatedRelease : Bool) :=
  perfected=true ∧ unrelatedRelease=false
abbrev prohibitedWaiver (required waives : Bool) :=
  required=true ∧ waives=true

--@ 30520 30521 30527 | 供应商资产买受者与合并存续者各可承继义务，不得强迫放弃法定保护；本章本身也不解除原已完善的担保权益 | 无独立解除事由，未判定担保权归属转移或清偿顺位，善意自愿和解另核
theorem continuation :
    assigneeBound true false false ∧ assigneeBound false true false ∧
    prohibitedWaiver true true ∧ ¬prohibitedWaiver false true ∧
    securityPersists true false ∧ ¬securityPersists true true := by decide

abbrev warrantyAccepted (decisionDay : Nat) (disapprovedInWriting : Bool) :=
  ¬(decisionDay ≤ 30 ∧ disapprovedInWriting=true)
abbrev arbitration (city county consistent : Bool) :=
  (city=true ∨ county=true) ∧ consistent=true

--@ 30528 30529 30520 | 约定仲裁可在经销商主要营业地所在县进行，但不得以此消除保修索赔三十日无书面拒绝的视同批准机制 | 约定含消费者保修，在州内，不论仲裁条款其他效力；次段付款起点取第30日视同批准
theorem warrantyArbitration :
    warrantyAccepted 31 true ∧ warrantyAccepted 20 false ∧ ¬warrantyAccepted 30 true ∧
    arbitration false true true ∧ ¬arbitration false true false ∧ ¬arbitration false false true ∧
    prohibitedWaiver true true := by decide


/- VI. Franchise disputes. Relative days refer to elapsed time from dispatch,
   not the date of the protest. Except where stated the parties are in
   the same franchise network and have received valid notices. -/
abbrev dealer (franchised classOne court publicOfficer : Bool) :=
  franchised=true ∧ classOne=true ∧ court=false ∧ publicOfficer=false
abbrev courtRoute (adContacts business properService : Bool) :=
  (adContacts=true ∨ business=true) ∧ properService=true
abbrev agreementRoute (dealerFacts : Prop) (related written oral : Bool) :=
  dealerFacts ∧ related=true ∧ (written=true ∨ oral=true)

--@ 30472 30474 30483 | 单有州内推销联系并已送达可满足§2文字门槛，不能补足特许经销商身份；既存经销关系下口头服务约定也可进入§11 | 通常业务销售新车或具此意，已成立有意接触，法院要求及联邦正当程序另论；不据此推出私人诉权
theorem franchiseScope :
    courtRoute true false true ∧ ¬courtRoute true true false ∧
    agreementRoute (dealer true true false false) true false true ∧
    ¬agreementRoute (dealer false true false false) true false true ∧
    ¬dealer true true true false ∧ ¬dealer true true false true := by decide

abbrev unfairMotorAct (arbitrary badFaith gross damage : Bool) :=
  (arbitrary=true ∨ badFaith=true ∨ gross=true) ∧ damage=true
abbrev privateDamages (chapterOffense : Prop) (causesPartyLoss : Bool) :=
  chapterOffense ∧ causesPartyLoss=true
abbrev agElection (eligible written : Bool) := eligible=true ∧ written=true

--@ 30484 30485 30478 30479 | 武断行为仅损害公众可落入§4(a)并依§3(a)违法，却不足以使无财产损失的经销商依§15(a)索赔；经销商书面请求仍可启动§14酌情途径 | 假设主体同属合同网络、无其他违法，仅比较请求条件，未认定检察长必诉或禁令
theorem publicOnly :
    unfairMotorAct true false false true ∧ ¬unfairMotorAct true false false false ∧
    ¬privateDamages (unfairMotorAct true false false true) false ∧
    privateDamages (unfairMotorAct false true false true) true ∧
    agElection true true ∧ ¬agElection true false := by decide

abbrev protectedAssociation (isDealer distributor fromManufacturer lawful : Bool) :=
  lawful=true ∧ (isDealer=true ∨ distributor=true ∨ fromManufacturer=true)
abbrev importedDealerRights (distributor buysNewFromOtherParty : Bool) :=
  distributor=true ∧ buysNewFromOtherParty=true
abbrev voidPractice (clauseOrPractice : Bool) (breach : Prop) :=
  clauseOrPractice=true ∧ breach

--@ 30477 30482 30480 | 分销商直接享有合法结社权，向制造商主张经销商同等权利还须有购新车关系；剥夺该结社权的特许条款在州文下无效 | 设对方也是列明行业主体，所涉条款全盘禁止合法结社，§16(a)只取违规条款
theorem distributorRights :
    protectedAssociation false true false true ∧ ¬protectedAssociation false true false false ∧
    ¬importedDealerRights true false ∧ importedDealerRights true true ∧
    voidPractice true (protectedAssociation false true false true) ∧
    ¬voidPractice false (protectedAssociation false true false true) := by decide

abbrev firstRefusal (notice exercise : Nat) (family coOwner approvedManager : Bool) :=
  notice ≤ 45 ∧ notice ≤ exercise ∧ exercise ≤ notice+30 ∧
    family=false ∧ coOwner=false ∧ approvedManager=false

--@ 30473 | 优先购买并非一律有七十五天，若第七十五天行权则通知必须恰在第四十五天，向共同所有人转让仍排除 | 约定权利系自愿，完成提案收到日为0，意向书发出日为通知日，成本及对价另满足
theorem firstRefusalWindow (n : Nat) :
    (firstRefusal n 75 false false false ↔ n=45) ∧
    ¬firstRefusal n 75 false true false ∧ ¬firstRefusal n 75 true false false := by
  simp [firstRefusal]
  omega

abbrev dealerTrial (endDay trial : Nat) :=
  endDay+90 ≤ trial ∧ trial ≤ endDay+120
abbrev motorProtest (objected filed : Nat) (conferred : Bool) :=
  objected ≤ 45 ∧ objected ≤ filed ∧ filed ≤ 90 ∧ conferred=true
abbrev statutoryTerm (closure duration : Nat) :=
  (if 7 < closure then 15 else 60) ≤ duration
abbrev terminationSuit (closure filed : Nat) (conferred : Bool) :=
  filed ≤ (if 7 < closure then 15 else 60) ∧ conferred=true
abbrev generalLimit (termination location : Bool) (years : Nat) :=
  termination=false ∧ location=false ∧ years ≤ 4

--@ 30488 30481 30479 | 新增经销点的抗议在第45日提出时，仍仅余45日内起诉，不能从抗议日重算90日，也不得套用一般四年；原定90日通知期满后另计审期 | §6(c)至(e)同品牌相关市场，排除§6(b)等，书面抗议在先，取恰90日通知期，无书面改期，协商义务单计
theorem protestClock (f : Nat) :
    (motorProtest 45 f true ↔ 45 ≤ f ∧ f ≤ 45+45) ∧
    ¬motorProtest 46 76 true ∧ ¬motorProtest 45 90 false ∧
    ¬generalLimit false true 1 ∧ (dealerTrial 90 f ↔ 180 ≤ f ∧ f ≤ 210) := by
  simp [motorProtest, generalLimit, dealerTrial]

--@ 30486 30481 30479 | 连续停业由七个营业日变八个，按最短合法通知时长起诉的合规性在第16至60日间发生变化；四年一般诉期不补救 | §5(d)(1)停止营业且无其他短期原因，按适用法定通知期，未认定实体终止事由，协商已履行
theorem closedDays (f : Nat) :
    (terminationSuit 7 f true ∧ ¬terminationSuit 8 f true ↔ 16 ≤ f ∧ f ≤ 60) ∧
    ¬statutoryTerm 7 15 ∧ statutoryTerm 8 15 ∧ ¬generalLimit true false 1 ∧
    ¬terminationSuit 7 10 false := by
  simp [terminationSuit, statutoryTerm, generalLimit]
  omega

abbrev salesDefault (power : Bool) (notice termination : Nat) :=
  (if power then 135 else 180) ≤ notice ∧ notice+60 ≤ termination

--@ 30486 | 单因销售业绩未达标而终止且普通通知期适用，在缺陷函后第195日终止仅动力运动类可排出两段合格日程 | 无其他提前终止依据，书面函齐备、合理标准、届期未治愈，不推断有正当理由
theorem twoNotices :
    (∃ n, salesDefault true n 195) ∧ ¬(∃ n, salesDefault false n 195) := by
  exact ⟨⟨135, by decide⟩, by rintro ⟨n,h⟩; unfold salesDefault at h; simp at h; omega⟩

abbrev indemnities (final manufacturerFault dealerFault : Bool) :=
  (final && manufacturerFault && !dealerFault, final && dealerFault && !manufacturerFault)
abbrev mustConfer (s8 : Bool) := s8=false
abbrev offerCap (day : Nat) (acceptedIn15 reasonable : Bool) :=
  day ≤ 30 ∧ acceptedIn15=false ∧ reasonable=true

--@ 30490 30479 | 共同过失不满足任一单方赔偿条件；§8诉前协商获例外，仍可因三十日内具体书面要约十五日未被接受且合理而限额 | 厂方过失指新车设计或制造，限法院终局归责，未比较承接抗辩时点和费用归属
theorem soleFault :
    indemnities true true false = (true,false) ∧ indemnities true false true = (false,true) ∧
    indemnities true true true = (false,false) ∧ indemnities false false true = (false,false) ∧
    ¬mustConfer true ∧ mustConfer false ∧ offerCap 30 false true ∧
    ¬offerCap 31 false true ∧ ¬offerCap 30 true true := by decide

abbrev rvFloor (wholesale freight compensation : Nat) :=
  130*wholesale + 100*freight ≤ 100*compensation

--@ 30491 | 休闲车保修材料最低补偿须在批发成本加三成后另计退运费，运费为正时把运费一并乘三成会抬高下限 | 比较精确比例，单位为分，忽略舍入；不含人工和检测
theorem freightBasis (c f : Nat) :
    130*c + 100*f < 130*(c+f) ↔ 0 < f := by omega

--@ 30491 | 批发100美元、退运10美元，保修材料付140美元恰踩下限，139.99美元不足 | 限休闲车且明定批发成本和退运费，按分
theorem freightExample :
    rvFloor 10000 1000 14000 ∧ ¬rvFloor 10000 1000 13999 := by decide

/- VII. Price advertising and repair authorization. -/
abbrev priceComplete (freight prep docs : Nat) (price list : Nat) :=
  price = list + freight + prep + docs
abbrev adWithin (inState sells intends : Bool) :=
  inState=true ∧ (sells=true ∨ intends=true)

--@ 30489 16746 | 州内投放且仅有向本州居民销售意图也触发广告规则；新车广告已包运费和整备费却漏不可选单证费时，两处全价规则不能以税费例外补救 | 经销商广告，无折扣与选项，计入全部必要通常项目，排除税和可选代办，不适用制造商另行规则
theorem priceDisclosure (f p d b : Nat) :
    adWithin true false true ∧ ¬adWithin false true true ∧
    (priceComplete f p d (b+f+p) b ↔ d=0) := by
  simp [adWithin, priceComplete]

abbrev manufacturerIncrease (requested notified : Nat) (lawChange currency : Bool) :=
  (56 < requested ∧ notified < requested) ∨ lawChange=true ∨ currency=true

--@ 16747 | 制造商接到书面订单后，恰八周交付不适用延期例外；多一天且提前通知可入例外，另有法定税率变更路径 | 原价格表已交，另满足书面告知，外汇项限外国车美元重估，不推至经销商向顾客涨价
theorem deferredDelivery :
    ¬manufacturerIncrease 56 55 false false ∧ manufacturerIncrease 57 56 false false ∧
    ¬manufacturerIncrease 57 57 false false ∧ manufacturerIncrease 56 55 true false := by decide

abbrev usedDisclosure (knows constructive : Bool) (mentions : Bool) :=
  (knows=false ∧ constructive=false) ∨ mentions=true
abbrev purchaseDisclosure (household knows constructive mentions : Bool) :=
  household=false ∨ usedDisclosure knows constructive mentions

--@ 16746 16748 | 应知前身为警车却遗漏说明时，特定二手车广告及家用车合同两环节均不合格；单改主要商用不能当然放宽广告 | 投放条件已齐，交易和广告各自评估合理注意；商用只排除5.04本项，不推断免责
theorem formerPolice :
    ¬usedDisclosure false true false ∧ ¬purchaseDisclosure true false true false ∧
    purchaseDisclosure false false true false ∧ ¬usedDisclosure true false false ∧
    usedDisclosure false true true := by decide

abbrev repairCharging (outside requestedOffsite signedPriced signedPosted
    cannotWrite informedConsent waiver : Bool) (amount cap : Nat) :=
  outside=true ∨ requestedOffsite=true ∨ signedPriced=true ∨ signedPosted=true ∨
  (cannotWrite=true ∧ informedConsent=true) ∨ (waiver=true ∧ amount ≤ cap)

--@ 16749 16750 | 仅凭有效放弃书在上限内可免逐项事先授权，超限一分不行；即使一人的放弃条款适用被否，另一人应要求场外修车的独立例外仍存 | 仅5.05(3)收费门槛，场外服务由客户要求，放弃书另签；可分性只看无效裁判本身
theorem separateRepairs (c : Nat) :
    repairCharging false false false false false false true c c ∧
    ¬repairCharging false false false false false false true (c+1) c ∧
    ¬repairCharging false false false false false true false c c ∧
    (survivingClause false false ∧ repairCharging false true false false false false false (c+1) c) := by
  simp [repairCharging, survivingClause]


/- VIII. Daily fantasy sports. Fixed Massachusetts Register 1310.
   Keep both readings of "three" while holding the experienced-player
   definition constant. Use a single operator, cumulative contests, and no
   earlier classification from elsewhere. -/
abbrev noviceLocal (games wins : Nat) := games < 51 ∧ wins < 3
abbrev experienced (games wins : Nat) := 1000 < games ∨ 3 < wins
abbrev noviceByReference (games wins : Nat) := games < 51 ∧ ¬experienced games wins
abbrev limitedAdmission (games wins sport prior : Nat) (allowed : Bool) :=
  ¬experienced games wins ∧ sport < 20 ∧ prior < 10 ∧ allowed=true
abbrev noviceGame (definition : Nat → Nat → Prop) (games wins sport prior : Nat) (allowed : Bool) :=
  definition games wins ∨ limitedAdmission games wins sport prior allowed

--@ 16693 16702 | 新手资格按三奖即排除或按资深定义回读，后者独能进新手赛当且仅当累计不足51场、获奖恰三次，且有限放行不适用 | 每奖至少1000美元，同一运营者无既往资深资格，逐项目的有限放行已计入，不断言主管机关取舍
theorem noviceFork (g w s p : Nat) (allowed : Bool) :
    (noviceGame noviceByReference g w s p allowed ∧
      ¬noviceGame noviceLocal g w s p allowed) ↔
    g < 51 ∧ w = 3 ∧ (20 ≤ s ∨ 10 ≤ p ∨ allowed=false) := by
  cases allowed <;> simp [noviceGame, limitedAdmission, noviceLocal, noviceByReference, experienced] <;> omega

--@ 16693 16702 | 同样三奖三十场，若该运动仅十九场、其中九场新手赛且愿放行，两种读法在准入上无差异；增加一场普通赛即分离 | 不改变奖次，下一场未计入历史，运营者愿用足例外；仅比较报名，不推断停号
theorem twentiethContest :
    noviceGame noviceLocal 30 3 19 9 true ∧ noviceGame noviceByReference 30 3 19 9 true ∧
    ¬noviceGame noviceLocal 31 3 20 9 true ∧ noviceGame noviceByReference 31 3 20 9 true ∧
    ¬noviceGame noviceByReference 31 4 19 9 true := by decide

--@ 16693 16702 | 在固定口径下存在全部比赛都属同一运动、无新手赛放行且两解释分离的玩家历史 | 每场至多一笔1000美元以上奖，限计数可行性，不推断实证发生
theorem sameSportWitness :
    ∃ g w : Nat, w ≤ g ∧ 20 ≤ g ∧ noviceGame noviceByReference g w g 0 false ∧
      ¬noviceGame noviceLocal g w g 0 false := by
  exact ⟨20,3,by decide⟩

abbrev dfsOperator (perMonth : Nat) (exemptOnly inMA : Bool) :=
  10 < perMonth ∧ exemptOnly=false ∧ inMA=true
abbrev seasonExempt (n : Nat) (whole pooled : Bool) :=
  150 ≤ n ∧ whole=true ∧ pooled=true
abbrev operatorScope (annualMinimum years : Nat) (segregated allCovered distinct noTargeting : Bool) :=
  1000 ≤ annualMinimum ∧ 2 ≤ years ∧ segregated=true ∧ allCovered=true ∧
    distinct=true ∧ noTargeting=true

--@ 16692 16693 16703 | 只办豁免赛的企业和兼办两类而可限于DFS业务的运营者应分开；十场月界、整季150场及连续两年各千场门槛不能互换 | 数字平台在州营业含本州居民，整季项奖金仅按参加者约定分清共同资金，后项另满足平台隔离、年龄验证和定向限制
theorem mixedEnterprise :
    ¬dfsOperator 10 false true ∧ dfsOperator 11 false true ∧ ¬dfsOperator 100 true true ∧
    ¬dfsOperator 11 false false ∧ seasonExempt 150 true true ∧ ¬seasonExempt 149 true true ∧
    operatorScope 1000 2 true true true true ∧ ¬operatorScope 999 2 true true true true ∧
    ¬operatorScope 1000 2 true true false true := by decide

abbrev youthRule (age : Nat) (residentUser present : Bool) :=
  age < 21 ∧ (residentUser=true ∨ present=true)
abbrev minorAwardRefusal (investigated misrepresented substituteWinner : Bool) :=
  investigated=true ∧ misrepresented=true ∧ substituteWinner=true
abbrev featuredPerson (age : Nat) (professional student : Bool) :=
  (21 ≤ age ∨ professional=true) ∧ student=false
abbrev mediaAudience (primarilyYouth school : Bool) :=
  primarilyYouth=false ∧ school=false

--@ 16693 16694 16697 16698 | 州内二十岁非学生职业球员可落入广告形象例外，不能据此参赛或向以未满21岁为主的媒体投放；拒奖须与返还存款分开 | 非居民在州内，参赛禁令含无奖场；特写、非校园，限年龄条件，拒奖假设经合理调查善意认定且改发应得者
theorem athleteSpotlight :
    youthRule 20 false true ∧ ¬youthRule 21 true true ∧ ¬youthRule 20 false false ∧
    featuredPerson 20 true false ∧ ¬featuredPerson 20 true true ∧
    ¬mediaAudience true false ∧ mediaAudience false false ∧
    minorAwardRefusal true true true ∧ ¬minorAwardRefusal true true false := by decide

abbrev withdrawDeadline (request taxes : Nat) := max (request+5) (taxes+10)
abbrev mayDelay (goodCause unresolvedReasonable notice : Bool) :=
  goodCause=true ∧ unresolvedReasonable=true ∧ notice=true

--@ 16695 | 有法定税表时提款以较迟期限为准，请求后五个营业日成为外限当且仅当税表至少早交五个营业日；善意调查仍须告知 | 按营业日编号，未启用暂缓时指运营者处理，第三方到账可迟；另测调查暂缓必要条件
theorem withdrawal (r t : Nat) :
    (withdrawDeadline r t = r+5 ↔ t+5 ≤ r) ∧
    mayDelay true true true ∧ ¬mayDelay true true false ∧ ¬mayDelay true false true := by
  simp [withdrawDeadline, mayDelay]
  omega

abbrev extraIdentity (users accounts : Nat) :=
  1 < users ∨ 1 < accounts
abbrev retentionAfterAttempt (keep : Nat) (investigated noCompetitiveIntent : Bool) :=
  keep=0 ∨ (keep=1 ∧ investigated=true ∧ noCompetitiveIntent=true)

--@ 16696 | 一户多用户名也触发处置程序；经调查善意认定无竞争获益意图方可保留一个，不能据此保留两个 | 多设或试图多设均触发，含借人代办，保留是许可非要求
theorem namesAndAccounts :
    extraIdentity 2 1 ∧ extraIdentity 1 2 ∧ ¬extraIdentity 1 1 ∧
    retentionAfterAttempt 1 true true ∧ ¬retentionAfterAttempt 1 false true ∧
    ¬retentionAfterAttempt 2 true true ∧ retentionAfterAttempt 0 false false := by decide

abbrev helpDisclosure (room helpDirectOrSource fallbackSite : Bool) :=
  helpDirectOrSource=true ∨ (room=false ∧ fallbackSite=true)
abbrev dfsPromo (atAd beforeValue : Bool) (delay : Nat) :=
  atAd=true ∧ beforeValue=true ∧ delay ≤ 90

--@ 16697 16699 | 篇幅有限可改指显著登有求助信息的网站，却不能把促销要件推迟到交付对价前才首次披露；新客九十日为履行上限 | 仅比较7(4)与9(2)(3)，无论参与量，求助信息另遵一般广告规则
theorem mediumLimits :
    helpDisclosure false false true ∧ ¬helpDisclosure true false false ∧
    ¬dfsPromo false true 10 ∧ dfsPromo true true 90 ∧ ¬dfsPromo true true 91 := by decide

abbrev extendCeiling (approved annual : Bool) (limit total : Nat) :=
  total ≤ 1000 ∨ (approved=true ∧ annual=true ∧ total ≤ limit)
abbrev fundedPlay (approved annual credit : Bool) (limit total : Nat) :=
  extendCeiling approved annual limit total ∧ credit=false

--@ 16700 16701 | 已获调高月存款上限且年度评估足以续期也不能允许运营者授信；缺评估不能续用较高额度 | 整美元，按日历月、消费者申请、合规披露及初次财力评估在先，只查续期而非首次审批
theorem raisedDeposits :
    fundedPlay true true false 1500 1001 ∧ ¬fundedPlay true true true 1500 1001 ∧
    ¬fundedPlay true false false 1500 1001 ∧ fundedPlay false false false 1000 1000 := by decide

abbrev cappedEntries (n entries : Nat) :=
  if n ≤ 12 then entries ≤ 1 else
  if n ≤ 36 then entries ≤ 2 else
  if n ≤ 100 then entries ≤ 3 else 100*entries ≤ 3*n ∧ entries ≤ 150
abbrev unlimited (special total fee : Nat) (clear : Bool) :=
  100*special < 2*total ∧ 50 ≤ fee ∧ clear=true

--@ 16702 | 普通赛第四份报名须至少134份总报名，150份个人上限不因总数增加而变；无限额赛1比50恰不满足低于2% | 报名份数为整数，比例按全部场次，例外还要明确披露与每份至少50美元
theorem entriesThreshold (n : Nat) :
    (cappedEntries n 4 ↔ 134 ≤ n) ∧ ¬cappedEntries n 151 ∧
    ¬unlimited 1 50 50 true ∧ unlimited 1 51 50 true ∧ ¬unlimited 1 51 49 true := by
  simp [cappedEntries, unlimited]
  omega

abbrev repeatTax (awardCents : Nat) := 60000 < awardCents
abbrev recordsReady (yearsFromContest yearsFromWithdrawal yearsFromLastAd : Nat) :=
  10 ≤ yearsFromContest ∧ 10 ≤ yearsFromWithdrawal ∧ 4 ≤ yearsFromLastAd

--@ 16704 16705 | 恰六百美元不触发颁奖时第二次税责提示，但获奖记录仍留十年；提款与广告保留时钟各自起算 | 入门提示另必需；按分与已届整年，不断言税款或期满即允许销毁
theorem reportingClocks :
    ¬repeatTax 60000 ∧ repeatTax 60001 ∧ recordsReady 10 10 4 ∧
    ¬recordsReady 9 10 4 ∧ ¬recordsReady 10 9 4 ∧ ¬recordsReady 10 10 3 := by decide

abbrev rollout (feasible implemented : Nat) :=
  implemented ≤ feasible ∧ implemented ≤ 20160701
abbrev distinctEnforcement (earlierBasis : Bool) (sameRule sameFacts : Bool) :=
  earlierBasis=true ∧ survivingClause sameRule sameFacts

--@ 16692 16707 16708 | 七月一日是最迟实施日，若六月一日已经可行则六月底仍迟；本规章个别规定无效或实施宽限均不当然消灭旧法独立请求 | 只取2016年固定本按年月日序数，4月8日前请求另有依据，未以新规追溯或推定其他行为合法
theorem implementation :
    rollout 20160601 20160601 ∧ ¬rollout 20160601 20160630 ∧ ¬rollout 20160703 20160702 ∧
    distinctEnforcement true false true ∧ ¬distinctEnforcement false false true := by decide


/- IX. Consumer instalment sales. Each amount is in cents unless
   expressly labeled. A threshold match alone is never an entitlement. -/
abbrev carGoods (privateUse highway excluded : Bool) :=
  privateUse=true ∧ highway=true ∧ excluded=false
abbrev instalmentAuto (goods : Prop) (steps : Nat) (maSigned security : Bool) :=
  goods ∧ 2 ≤ steps ∧ maSigned=true ∧ security=true
abbrev otherGoods (privateMovable : Bool) (motor : Prop) :=
  privateMovable=true ∧ ¬motor

--@ 43618 43672 | 私用普通轿车不因只有一次付款而自动转成255D商品；两期州内签署且担保的零售交易可进255B，个人家用普通家具另走255D | 商品分类与交易分类分开，非商业，不含客车等列举排除；假设合格零售双方
theorem goodsPartition :
    instalmentAuto (carGoods true true false) 2 true true ∧
    ¬instalmentAuto (carGoods true true false) 1 true true ∧
    ¬otherGoods true (carGoods true true false) ∧ otherGoods true (carGoods true false false) ∧
    ¬carGoods true true true := by decide

abbrev shield (threshold balance : Nat) (nonpossessory possession : Bool) :=
  nonpossessory=true ∧ possession=true ∧ balance ≤ threshold
abbrev deficiency (balance fair : Nat) := balance - fair
abbrev facialClaim (threshold defaultBalance current fair : Nat) (otherCompliance : Bool) :=
  threshold ≤ defaultBalance ∧ 0 < deficiency current fair ∧ otherCompliance=true
abbrev facialOverlap (threshold balance fair : Nat) :=
  shield threshold balance true true ∧ facialClaim threshold balance balance fair true
abbrev integratedClaim (threshold initial balance fair : Nat) (nonpossessory taken : Bool) :=
  facialClaim threshold initial balance fair true ∧ ¬shield threshold balance nonpossessory taken

--@ 43634 | 汽车回收时(d)免差额与(e)正差额的初步金额门槛同中，当且仅当余额恰2000美元且公允市价不足该额 | 消费品非占有担保、已取回，提前清偿口径从违约到回收未变，其他条件齐，先独立筛门槛，未判两项均可执行
theorem autoOverlap (b f : Nat) :
    facialOverlap 200000 b f ↔ b = 200000 ∧ f < 200000 := by
  simp [facialOverlap, shield, facialClaim, deficiency]
  omega

--@ 43690 43634 | 其他消费品的初步双中点在1000美元，不能与汽车门槛共用；同额同市价的两独立交易不会同时双中 | 按各章适格交易分开，不把一件商品虚构成受两章约束；余额从违约到收回不变
theorem distinctThresholds (b f : Nat) :
    (facialOverlap 100000 b f ↔ b=100000 ∧ f<100000) ∧
    ¬(facialOverlap 100000 b f ∧ facialOverlap 200000 b f) := by
  simp [facialOverlap, shield, facialClaim, deficiency]
  omega

--@ 43634 43690 | 若把(d)视作满足(e)全部规定的必要限制，固定余额下只余严格高于门槛且公允价低于余额才可能索取正差额 | 门槛参数按章取200000或100000分，取回及非占有担保均具备；仅给协调解释的条件结论，费用、保险、第三人另核
theorem harmonize (k b f : Nat) :
    integratedClaim k b b f true true ↔ k < b ∧ f < b := by
  simp [integratedClaim, facialClaim, deficiency, shield]
  omega

--@ 43634 | 存在违约时已超2000美元且市价不足的交易，若(d)时点改用回收余额，能否穿过协调解释门槛会变 | 余额在两时点间减少，固定(e)的违约门槛和差额基数，未裁定(d)时点；为排除纯端点效应取严格跨界
theorem changingBalance :
    ∃ d b f : Nat, 200000 < d ∧ b < 200000 ∧ f < b ∧
      integratedClaim 200000 d d f true true ∧ ¬integratedClaim 200000 d b f true true := by
  exact ⟨210000,180000,140000,by decide⟩

--@ 43634 | 违约与回收余额均为2000美元、公允价1500美元时，原始差额500美元；若以(d)限制(e)，不再允许索此差额 | 例示金额，不把拍卖成交价当法定公允价，不合计合理保管费等
theorem vehicleBoundary :
    facialOverlap 200000 200000 150000 ∧ deficiency 200000 150000=50000 ∧
    ¬integratedClaim 200000 200000 200000 150000 true true ∧
    integratedClaim 200000 200001 200001 150000 true true := by decide

abbrev timelyDefaultNotice (afterDefault : Nat) := 10 ≤ afterDefault
abbrev repeatedNoticeRequired (priorNotifiedCures : Nat) := priorNotifiedCures < 3
abbrev goodsNotice (mailed certified delivered : Bool) :=
  delivered=true ∨ mailed=true ∨ certified=true
abbrev blockAfterNotice (elapsed : Nat) := elapsed < 21
abbrev monetaryCure (accelerationNotified action againstCollateral allRequiredTendered : Bool) :=
  accelerationNotified=false ∧ action=false ∧ againstCollateral=false ∧ allRequiredTendered=true

--@ 43633 43689 43703 | 此前经通知补救两次时再次违约仍需通知，三次时例外；两章至少十日后发，255D违约专条普通邮寄至已知末址也有送达路径 | 一笔消费者信用交易内计数，普通寄送另满足§21(b)，§32给挂号认证邮寄路径，不推为唯一方式
theorem noticeAgain :
    repeatedNoticeRequired 2 ∧ ¬repeatedNoticeRequired 3 ∧
    ¬timelyDefaultNotice 9 ∧ timelyDefaultNotice 10 ∧
    goodsNotice true false false ∧ goodsNotice false true false ∧
    ¬goodsNotice false false false := by decide

--@ 43633 43689 | 通知后第二十二日虽超过禁止行动期，若此前未采取列明措施，金钱违约补救仍可能成立 | 以经过整日避开末日争议，前置金额及费用已全额提出；不等于诉期延长
theorem beyondStay :
    blockAfterNotice 20 ∧ ¬blockAfterNotice 22 ∧ monetaryCure false false false true ∧
    ¬monetaryCure true false false true ∧ ¬monetaryCure false true false true ∧
    ¬monetaryCure false false true true := by decide

abbrev selfHelp (material noForce peace privateSite consentNow : Bool) :=
  material=true ∧ noForce=true ∧ peace=true ∧ (privateSite=false ∨ consentNow=true)
abbrev unlawfulTerm (noDefaultAcceleration illegalEntry peaceBreach : Bool) :=
  noDefaultAcceleration=true ∨ illegalEntry=true ∨ peaceBreach=true
abbrev attemptedEntry (contemporaneous waiver : Bool) :=
  selfHelp true true true true contemporaneous ∧ waiver=true
abbrev policeNotice (minutes : Nat) (localDept description : Bool) :=
  minutes ≤ 60 ∧ localDept=true ∧ description=true

--@ 43632 43634 43635 43638 | 合同预先放弃不能授权违法入场，进入买方租地无听证取车还须当时同意；合法取得车后另须一小时内通知当地警察并描述车辆 | 物质性欠款且已过通知期，无强力或破坏安宁，事先承诺不等同当场同意；仅核明示条件
theorem takingCar :
    unlawfulTerm false true false ∧ ¬attemptedEntry false true ∧ ¬selfHelp true true true true false ∧
    selfHelp true true true true true ∧ ¬selfHelp true true false true true ∧
    policeNotice 60 true true ∧ ¬policeNotice 61 true true ∧ ¬policeNotice 60 false true := by decide

abbrev redemption (days : Nat) (sold contracted retainRight : Bool) :=
  days ≤ 20 ∨ (sold=false ∧ contracted=false ∧ retainRight=false)
abbrev hearingNotice (lead : Nat) (written opportunity : Bool) :=
  7 ≤ lead ∧ written=true ∧ opportunity=true

--@ 43690 | 普通商品取回后二十日不是一律届满，之后尚未处分、订约处分或取得留置抵债权仍可赎回；听证另需至少七日书面告知 | 非§22(a)的法院程序，假设已认定取回权，另满足付款要求；不推定可提前卖出
theorem goodsRedemption :
    hearingNotice 7 true true ∧ ¬hearingNotice 6 true true ∧
    redemption 21 false false false ∧ ¬redemption 21 false true false ∧
    ¬redemption 21 false false true := by decide

abbrev compliantBlanks (points : Nat) (deliveryLater idBlank otherBlank : Bool) :=
  8 ≤ points ∧ otherBlank=false ∧ (deliveryLater=true ∨ idBlank=false)
abbrev copyRefusal (sentOrGiven accepted : Bool) :=
  sentOrGiven=false ∧ accepted=false
abbrev barredAutoFees (sectionNo : Nat) :=
  (9 ≤ sectionNo ∧ sectionNo ≤ 14) ∨ (18 ≤ sectionNo ∧ sectionNo ≤ 20)

--@ 43647 43621 43622 43637 | 延后交车可留未获识别号但不放宽八点字号和其他实质空项；迟交签署副本后已经收车虽失本项取消权，§13违规的费用限制仍在 | 假设除识别号无可留白项，真实未寄未交且无受让人确认抗辩，只核整数条号，未计换入车款
theorem copyAfterDelivery :
    compliantBlanks 8 true true false ∧ ¬compliantBlanks 7 true true false ∧
    ¬compliantBlanks 8 false true false ∧ ¬compliantBlanks 8 true true true ∧
    copyRefusal false false ∧ ¬copyRefusal false true ∧ barredAutoFees 13 ∧ ¬barredAutoFees 15 := by decide

abbrev lateFee (amount fee days : Nat) := 15 ≤ days ∧ 20*fee ≤ amount ∧ fee ≤ 500
abbrev deferralFee (dollars months fee : Nat) (defaultPaid fullyRefunded : Bool) :=
  fee ≤ max 100 (dollars*months) ∧ (defaultPaid=false ∨ fullyRefunded=true)

--@ 43620 43627 | 单期迟付满十五日方可收取不超5%且不超5美元的费用；同一期改收延期费不能保留原违约费 | 合同有约，延期书面签署，延期本金为整美元，延期整月、费用以分计，低于一美元可按一美元，无附加保险
theorem deferralNotStacked (a : Nat) :
    (lateFee a 500 15 ↔ 10000 ≤ a) ∧ ¬lateFee a 501 20 ∧ ¬lateFee a 1 14 ∧
    deferralFee 50 1 100 true true ∧ ¬deferralFee 50 1 100 true false ∧
    ¬deferralFee 50 1 101 false false := by
  simp [lateFee, deferralFee]

abbrev annualRate (bp : Nat) := bp ≤ 2100
abbrev wholeMonth (days : Nat) := 15 < days
abbrev strongerDisclosure (chapterOK truthOK irreconcilable : Bool) :=
  truthOK=true ∧ (irreconcilable=true ∨ chapterOK=true)

--@ 43623 43675 | 汽车与普通零售分期两章在21%上限、残月须超过十五日才可按整月的端点相同 | 通常等额分期，年百分率按基点，暂不涉及不规则还款、特殊费用或其他法律更低上限
theorem sharedCap :
    annualRate 2100 ∧ ¬annualRate 2101 ∧ ¬wholeMonth 15 ∧ wholeMonth 16 := by decide

--@ 43640 43702 | 两章均附加140D，能并行时只满足140D不足；确有抵触且仅看冲突的同一事项时依140D | 是否真实冲突作外部输入，255D另及卖方和持有人，不主张21%上限已被排除
theorem disclosurePriority :
    ¬strongerDisclosure false true false ∧ strongerDisclosure false true true ∧
    ¬strongerDisclosure true false true ∧ strongerDisclosure true true false := by decide

abbrev refundDue (credit : Nat) := 100 ≤ credit
abbrev releaseAuto (paid : Bool) := paid=true
abbrev releaseGoods (paid filed requested : Bool) :=
  paid=true ∧ (filed=true ∨ requested=true)

--@ 43626 43625 43698 | 汽车提前结清不足一美元的退款可免，仍须邮寄清偿与解押文件；普通商品无登记且未请求时§28条件不同 | 退款为依精算法底线等规算出的金额，以分计，已付清全部，普通商品取有担保情况，文件寄至末址
theorem paidInFull :
    ¬refundDue 99 ∧ refundDue 100 ∧ releaseAuto true ∧
    ¬releaseGoods true false false ∧ releaseGoods true true false ∧ releaseGoods true false true := by decide

abbrev bindsAssignee (actual intended lastHolder : Bool) :=
  actual=false ∧ intended=false ∧ lastHolder=true
abbrev defenses (holder agent sellerDefense : Bool) :=
  (holder=true ∨ agent=true) ∧ sellerDefense=true
abbrev holderSubject (contract note : Bool) :=
  contract=true ∨ note=true

--@ 43628 43630 43657 | 汽车分期和保费融资在未获转让或拟转让通知时，向最后已知持有者付款均约束继受者；汽车卖方抗辩另可对抗代持有人行事者 | 只证这两条付款保护路径，反面不判付款无效，抗辩限实际存在者，不扩展到保费融资抗辩
theorem assignedDebt :
    bindsAssignee false false true ∧ ¬bindsAssignee false true true ∧
    ¬bindsAssignee true false true ∧ defenses false true true ∧ ¬defenses true false false := by decide

abbrev waiverMistake (holder agent existing signed : Bool) :=
  defenses holder agent existing ∧ signed=false

--@ 43693 43694 43695 | 普通分期票据持有人受本章约束，协议内试图放弃本章保护不能消除向协议持有人或其代理主张的卖方抗辩 | 票据持有人受章约束与§25A协议持有人抗辩分列，不据此判断纯票据抗辩或独立和解
theorem noContractWaiver :
    holderSubject false true ∧ holderSubject true false ∧ ¬holderSubject false false ∧
    defenses true false true ∧ defenses false true true ∧ ¬defenses false true false ∧
    ¬waiverMistake true false true true ∧ waiverMistake true false true false := by decide

abbrev instalmentStatements (prior : Nat) := if prior = 0 then 0 else 50
abbrev cashRule (creditRequired legalOffered accepts : Bool) :=
  creditRequired=false ∧ (legalOffered=false ∨ accepts=true)
abbrev evasionLoan (helps avoids : Bool) (used : Nat) :=
  helps=true ∧ avoids=true ∧ 0 < used

--@ 43629 | 固定六个月内先书面索取一次对账单免费，再取两次每次五十美分，不能按所有三份收费 | 取同一期间且此前无请求，现金付款收据另给
theorem statementTotal :
    instalmentStatements 0 + instalmentStatements 1 + instalmentStatements 2 = 100 := by decide

--@ 43674 43691 | 不强制信用仍可能因拒收法偿货币而违反现金规则；协办外部贷款用于一部分价款，有规避目的才中§22A | 固定适格零售商及当面交易，额正即含部分用途，无其他规避行为，非强制无条件售货
theorem cashAndEvasion :
    ¬cashRule false true false ∧ ¬cashRule true true true ∧ cashRule false true true ∧
    evasionLoan true true 1 ∧ ¬evasionLoan true false 1 ∧ ¬evasionLoan true true 0 := by decide

abbrev consolidationException (separate accurate voluntary : Bool) :=
  separate=true ∧ accurate=true ∧ voluntary=true
abbrev consolidationAmount (agreed charged initialTimesRate : Nat) :=
  max 50000 (2 * max agreed (max charged initialTimesRate))

--@ 43685 | 固定利率封闭式合并例外须另纸、准确、自愿签；排除例外后，按三基数最大值的两倍并保底500美元，恰得保底当且仅当三者均≤250美元 | 原协议一方或持有人违规，非§§16–18允许变更，第三项用初始实际本金非额度，均以分计
theorem consolidationFloor (a b c : Nat) :
    (consolidationAmount a b c=50000 ↔ a≤25000 ∧ b≤25000 ∧ c≤25000) ∧
    consolidationException true true true ∧ ¬consolidationException false true true := by
  simp [consolidationAmount, consolidationException]
  omega

abbrev autoPolicy (day : Nat) (policy : Bool) := day ≤ 30 ∧ policy=true
abbrev goodsPolicy (day : Nat) (policy certificate : Bool) :=
  day ≤ 30 ∧ (policy=true ∨ certificate=true)

--@ 43619 43696 | 持有人购买双重利益财产险，普通商品三十日内可交明示保障性质的证明，汽车相应文字要求保单副本 | 假设获准险人，按合同签署后日数，汽车仅比本款文义，无特别替代规则，不含信用人寿
theorem insuranceCopy :
    goodsPolicy 30 false true ∧ ¬autoPolicy 30 false ∧ autoPolicy 30 true ∧
    ¬goodsPolicy 31 true true := by decide

abbrev revolvingClauses (security offSite : Bool) (fourFive six : Bool) :=
  (security=false ∨ fourFive=true) ∧ (offSite=false ∨ six=true)
abbrev forfeiture (listed errorProved coveredError : Bool) :=
  listed=true ∧ ¬(errorProved=true ∧ coveredError=true)
abbrev generalSanction (dollars months : Nat) :=
  dollars≤500 ∧ months≤6 ∧ 0<dollars+months

--@ 43697 43699 43701 | 买方场外签署且无担保可略第4和5项但不能略第6项；§29(A)费用丧失的善意版式错误例外不等于§30刑罚文字设同一例外 | §27(A)通知结构，假设违规已定，错误须优势证据证明且在列举内；刑罚仅列上限组合，不认定追诉或责任
theorem revolvingNotice :
    revolvingClauses false true false true ∧ ¬revolvingClauses false true false false ∧
    ¬revolvingClauses true false false true ∧ ¬forfeiture true true true ∧
    forfeiture true true false ∧ generalSanction 500 6 ∧ ¬generalSanction 501 0 ∧
    ¬generalSanction 0 7 := by decide


/- X. Parallel licensing regimes and premium finance. -/
abbrev needAutoLicense (baseExempt outStateBank : Bool) :=
  baseExempt=false ∧ outStateBank=false
abbrev needGeneralLicense (baseExempt : Bool) := baseExempt=false

--@ 43631 43687 | 仅在外州设立且不属两章共同豁免类别的信用合作社，汽车章另有除外而一般分期章所列未给同一例外 | 分别假设从事相应融资业务，无其他联邦或州法豁免，未判断跨州执照互认
theorem outOfStateUnion :
    ¬needAutoLicense false true ∧ needGeneralLicense false ∧
    ¬needGeneralLicense true ∧ needAutoLicense false false := by decide

abbrev annualReportExposure (afterNotice : Nat) (justified wilful : Bool) :=
  if justified && !wilful then 0 else 50*(afterNotice-15)

--@ 43641 43668 43700 | 三类融资执照年报被要求更正后均有十五日窗口，正当理由和非故意须同时成立才落入明示例外 | 以完整迟延日计每日至多一份此类报告，每日50美元，假设持续未改，分别适用三章不叠加
theorem correctionDays (d : Nat) :
    (annualReportExposure d false false = 0 ↔ d ≤ 15) ∧
    annualReportExposure 17 true false = 0 ∧ annualReportExposure 17 true true = 100 ∧
    annualReportExposure 17 false false = 100 := by
  simp [annualReportExposure]
  omega

abbrev investigatoryBasis (unlicensed reason necessary : Bool) :=
  unlicensed=true ∧ reason=true ∧ necessary=true
abbrev refusalPenalty (required refuses justification : Bool) (dollars months : Nat) :=
  required=true ∧ refuses=true ∧ justification=false ∧ generalSanction dollars months

--@ 43642 43644 | 汽车融资疑似违规的非持牌人可被要求提供必要相关账册；持牌人合法传唤下无正当理由拒交可触及罚款及监禁组合 | 分开§6调查和§4拒绝程序，不将非持牌认定为自动违法，金额美元、刑期月
theorem autoInquiry :
    investigatoryBasis true true true ∧ ¬investigatoryBasis true false true ∧
    refusalPenalty true true false 500 6 ∧ ¬refusalPenalty true true true 500 6 ∧
    ¬refusalPenalty true true false 501 0 := by decide

abbrev chapter93AByRefusal (required refuses justification : Bool) :=
  required=true ∧ refuses=true ∧ justification=false

--@ 43704 43706 | 一般分期章持牌人无正当事由拒绝依法提交账册，可同时进入本章罚则与93A违规路径；单有非持牌调查理由不足 | 拒交成立作为输入，§6末句仅映射违规，未推私人原告有损害、因果或自动赔偿
theorem generalInquiry (lawful refused excused : Bool) :
    refusalPenalty true true false 0 6 ∧ ¬refusalPenalty true true false 0 7 ∧
    investigatoryBasis true true true ∧ ¬chapter93AByRefusal false true false ∧
    (chapter93AByRefusal lawful refused excused ↔
      ∃ f m, refusalPenalty lawful refused excused f m) := by
  refine ⟨by decide,by decide,by decide,by decide,?_⟩
  constructor
  · intro h
    exact ⟨500, 6, h.1, h.2.1, h.2.2, by decide⟩
  · rintro ⟨_,_,h⟩
    exact ⟨h.1,h.2.1,h.2.2.1⟩

abbrev disciplinaryGround (ordinary disqualifying general : Bool) :=
  ordinary=true ∨ (general=true ∧ disqualifying=true)
abbrev effectiveOrder (lead waitDays : Nat) (hearing entered : Bool) :=
  10 ≤ lead ∧ hearing=true ∧ entered=true ∧ 30 ≤ waitDays

--@ 43645 43707 | 两章均列重大申请虚述，一般商品章另列若申请当时存在显应拒照的事实，汽车章不能只靠这项新事实套用 | 仅比各§7列明理由，排除虚述等四项及其他撤证法源，不推实际撤照
theorem laterCondition :
    disciplinaryGround true false false ∧ disciplinaryGround true false true ∧
    disciplinaryGround false true true ∧ ¬disciplinaryGround false true false := by decide

--@ 43646 43708 | 两章停撤照的听证通知至少十日，记入命令后书面通知又须满三十日；不能用总日数抵扣前一窗口 | 通知均以挂号按法定地址发，按完整期间计，另有复审期且已取得合法合同不因此失效
theorem consecutiveWindows :
    effectiveOrder 10 30 true true ∧ ¬effectiveOrder 9 31 true true ∧
    ¬effectiveOrder 11 29 true true ∧ ¬effectiveOrder 10 31 false true := by decide

abbrev protectedRemnant (sameClause samePerson sameSituation : Bool) :=
  sameClause=false ∨ samePerson=false ∨ sameSituation=false

--@ 43639 43620 | 若迟付收费对一人特定场景被宣告违宪，其他人仍分别核十五日和双上限，不把前一裁判扩成全面失效 | 仅假设局部违宪而非条文本身违宪，不作真实判例陈述
theorem remnantFees :
    protectedRemnant true false true ∧ ¬protectedRemnant true true true ∧
    lateFee 8000 400 15 ∧ ¬lateFee 8000 401 15 := by decide

abbrev financeAgency (acquires licensedHolds propertyBroker own commercial : Bool) :=
  acquires=true ∨ licensedHolds=true ∨ (propertyBroker=true ∧ own=true ∧ commercial=true)
abbrev licenseExemption (institution propertyBroker own commercial : Bool) :=
  institution=true ∨ (propertyBroker=true ∧ own=true ∧ commercial=true)
abbrev outsidePremiumChapter (perHundred : Nat) (life annuity : Bool) :=
  perHundred ≤ 600 ∨ life=true ∨ annuity=true

--@ 43648 43660 43663 | 财产险经纪只为自己客户的纯商业险融资时，仍可属融资机构定义却免领照；年每百美元含费恰六美元则整章另有范围排除 | 不属保险公司或其他机构例外，费用用美分，保险类别及低费率排除独立判断，非分期货物售价附险
theorem licenseVsCoverage :
    financeAgency false false true true true ∧ licenseExemption false true true true ∧
    ¬licenseExemption false true true false ∧ ¬outsidePremiumChapter 601 false false ∧
    outsidePremiumChapter 600 false false ∧ outsidePremiumChapter 800 true false := by decide

abbrev moveApplication (notice reasons fee approval : Bool) :=
  notice=true ∧ reasons=true ∧ fee=true ∧ approval=true
abbrev endorsement (authorized attached : Bool) (charge : Nat) :=
  authorized=true ∧ attached=true ∧ charge=0

--@ 43660 43666 | 办公地变更的调查费与批准后签注免费分属两环，批准本身不能代替附在执照的签注 | 通常一照一处，书面附理由，多州系统另订条件未用
theorem relocationCosts :
    moveApplication true true true true ∧ ¬moveApplication true true false true ∧
    endorsement true true 0 ∧ ¬endorsement true true 1 ∧ ¬endorsement true false 0 := by decide

abbrev applicationCredit (approved ownName : Bool) (investigation : Nat) :=
  if approved && ownName then investigation else 0
abbrev notifyApplicant (days : Nat) := days ≤ 90

--@ 43650 43665 | 以本名经营的经纪申请保费融资执照获批可抵调查费，拒绝不返，通知九十日与实际发照缴费另计 | 仅§11专门抵扣，未对一般§3推导抵扣，排除子公司和多州不同标准
theorem investigationCredit (fee : Nat) :
    applicationCredit true true fee = fee ∧ applicationCredit false true fee=0 ∧
    notifyApplicant 90 ∧ ¬notifyApplicant 91 := by simp [applicationCredit, notifyApplicant]

abbrev giftArticle (ad merchandise : Bool) (cents : Nat) :=
  ad=true ∧ merchandise=true ∧ cents ≤ 100

--@ 43651 | 融资业务诱因的例外是带本机构广告且不超过一美元的商品，等额现金、无广告物品或超一分都不满足 | 只核非返利诱因，禁止涵盖要约，不把返利算作商品
theorem nominalArticle :
    giftArticle true true 100 ∧ ¬giftArticle false true 100 ∧
    ¬giftArticle true false 100 ∧ ¬giftArticle true true 101 := by decide

abbrev premiumForm (written approved noDefault arbitrary confession release : Bool) :=
  written=true ∧ approved=true ∧ ¬(noDefault=true ∧ arbitrary=true) ∧ confession=false ∧ release=false

--@ 43652 43656 | 采用获批书面表格仍不能载入无违约时任意无因加速或本州认诺判决授权，免除救济责任条款也独立失败 | 仅三项内容禁止，未推发生违约即当然可加速
theorem prohibitedForm :
    premiumForm true true true false false false ∧ ¬premiumForm true false true false false false ∧
    ¬premiumForm true true true true false false ∧ ¬premiumForm true true false false true false ∧
    ¬premiumForm true true false false false true := by decide

abbrev rateBoard (ag insurance banking hearing : Bool) :=
  ag=true ∧ insurance=true ∧ banking=true ∧ hearing=true
abbrev premiumStart (paidWhenDue effective : Nat) := min paidWhenDue effective
abbrev dishonorFee (provided returned : Bool) (cents : Nat) :=
  provided=true ∧ returned=true ∧ cents ≤ 1000

--@ 38463 43653 43655 | 家用险一般费率由三方或代表经公开听证制定，融资收费自应付实付同日与保单生效日较早者起；退票费另有十美元上限 | 个人险经纪保费票据且非§22排除，无其他法律特别规定，未给定现行费率数值
theorem premiumCharges (paid effective : Nat) :
    rateBoard true true true true ∧ ¬rateBoard true true true false ∧
    (premiumStart paid effective = paid ↔ paid ≤ effective) ∧
    dishonorFee true true 1000 ∧ ¬dishonorFee true true 1001 ∧ ¬dishonorFee false true 100 := by
  simp [premiumStart, rateBoard, dishonorFee]
  omega

abbrev creditLife (scheduled actual face tariff charged : Nat) :=
  face ≤ max scheduled actual ∧ charged ≤ tariff

--@ 43654 43653 | 附属信用寿险以扣未赚融资费后计划和实欠较高额为保额上限，合格保费不迳作一般超收；保费另受备案价约束 | §14A所引特定团险随合格协议收取，非为寿险保单本身融资，不推及失业险
theorem largerBalance :
    creditLife 900 1000 1000 50 50 ∧ creditLife 1000 900 1000 50 50 ∧
    ¬creditLife 900 1000 1001 50 50 ∧ ¬creditLife 900 1000 1000 50 51 := by decide

abbrev statementRight (months prior charge : Nat) :=
  months ≤ 12 ∧ charge ≤ (if prior=0 then 0 else 100)

--@ 43658 43629 | 保费融资清偿一年内仍可书面索取账单，同年第二份最多一美元；汽车同一半年第二份只收五十美分 | 整月按周年，无先前未计入申请；现金收据不算账单
theorem afterPayoff :
    statementRight 12 0 0 ∧ ¬statementRight 12 0 1 ∧ statementRight 12 1 100 ∧
    ¬statementRight 12 1 101 ∧ ¬statementRight 13 0 0 ∧ instalmentStatements 1 = 50 := by decide

abbrev premiumDeferral (dollars months fee : Nat) (old rebated : Bool) :=
  fee ≤ dollars*months ∧ (old=false ∨ rebated=true)
abbrev combinedRefund (actuarial unused : Nat) :=
  (if refundDue actuarial then actuarial else 0) + unused

--@ 43659 43661 43627 | 保费融资延期本息规则无汽车章一美元最低项；延期中提前全清，精算退费不足一美元仍须另退未届月份延期费 | 书面签署、整数月和整美元本金，费用美分，退费额已按最近期日确定，排除等距及部分还款，未主张未满一月也退
theorem addedDeferralRefund (unused : Nat) :
    deferralFee 50 1 100 false false ∧ ¬premiumDeferral 50 1 100 false false ∧
    premiumDeferral 50 1 50 true true ∧ ¬premiumDeferral 50 1 50 true false ∧
    combinedRefund 99 unused = unused ∧ combinedRefund 100 unused = 100+unused := by
  simp [combinedRefund, refundDue, deferralFee, premiumDeferral]

abbrev intentStrict (days : Nat) (tracked returnRequested : Bool) :=
  10 ≤ days ∧ tracked=true ∧ returnRequested=true
abbrev intentExpanded (days : Nat) (tracked returnRequested firstClass : Bool) :=
  intentStrict days tracked returnRequested ∨ (10 ≤ days ∧ firstClass=true)
abbrev mailedCancellation (firstClass certificate : Bool) :=
  firstClass=true ∧ certificate=true
abbrev revocationBindingGate (written : Bool) (lead : Nat) :=
  written=true ∧ 3 ≤ lead

--@ 28002 43662 | 若把保费融资专条一等邮件读为另一路径，预告形式结论仅在满十日、一等邮件且欠挂号或回执请求时分离；实际注销通知另有寄件证明条件 | 使用授权书注销车险，tracked指registered或certified；对照专条例外与累计解释，未裁定一般一等邮件必足
theorem noticeModes (d : Nat) (t r f : Bool) :
    (intentExpanded d t r f ∧ ¬intentStrict d t r ↔
      10 ≤ d ∧ f=true ∧ (t=false ∨ r=false)) ∧
    ¬mailedCancellation true false ∧ mailedCancellation true true := by
  cases t <;> cases r <;> cases f <;> simp [intentExpanded, intentStrict, mailedCancellation]

--@ 43662 | 授权注销通知后全清应立即通知撤回，但对保险人有约束的必要条件还看书面且收到距生效至少三天 | 以收到而非发出计算，限本款适格机动车责任险及已发合法通知，不推知实收以外事实
theorem revocationTiming :
    revocationBindingGate true 3 ∧ ¬revocationBindingGate true 2 ∧
    ¬revocationBindingGate false 5 := by decide

abbrev refundPremium (received debt : Nat) := received-debt
abbrev timelyPremium (days : Nat) (assignee informed : Bool) :=
  days ≤ 30 ∧ (assignee=false ∨ informed=true)
abbrev premiumDiscipline (hearing : Bool) (due paid : Nat) :=
  hearing=true ∧ paid < due

--@ 38521 43667 | 车险退回保费抵欠后只须交净余，净余足额不因低于毛额而触发欠退停照事由；交受让人另须立即告知 | 融资机构选择足额抵扣，收到后三十日，限§5未足额退还事由且经听证，不排除其他监管事由
theorem netReturn (r d : Nat) :
    ¬premiumDiscipline true (refundPremium r d) (r-d) ∧
    (premiumDiscipline true (refundPremium r d) 0 ↔ d < r) ∧
    timelyPremium 30 true true ∧ ¬timelyPremium 30 true false ∧ ¬timelyPremium 31 false false := by
  simp [premiumDiscipline, refundPremium, timelyPremium]
  omega

abbrev depositionRoute (authorized proceeding nonresident civilForm : Bool) :=
  authorized=true ∧ proceeding=true ∧ nonresident=true ∧ civilForm=true
abbrev doubleCharges (paid allowed months : Nat) :=
  if allowed < paid ∧ months ≤ 24 then 2*paid else 0

--@ 43670 43671 | 在州外证人可按民事方式取证，拒绝法定调查另有罚则；已付超额费用两年内民事追偿取全部费用双倍而非仅超收部分双倍 | 调查人员有权且程序合法，示例以整周年月计，假设适格付款人起诉，非无效本金或法院当然没收
theorem overchargeAction :
    depositionRoute true true true true ∧ ¬depositionRoute true true true false ∧
    generalSanction 500 6 ∧ doubleCharges 110 100 24 = 220 ∧ doubleCharges 110 100 25 = 0 ∧
    doubleCharges 100 100 5 = 0 := by decide


/- XI. Consumer credit disclosures. These are state text screens,
   subject to applicable federal law, implementing regulations and waivers. -/
abbrev acceptedCard (requested received signed used authorized : Bool) :=
  (requested=true ∧ received=true) ∨ signed=true ∨ used=true ∨ authorized=true
abbrev issueCard (requested application replacement : Bool) (prior : Prop) :=
  requested=true ∨ application=true ∨ (replacement=true ∧ prior)

--@ 34440 34458 | 新卡没有另行申请时，替发先前已授权他人使用的卡可过发行门槛；仅曾请求旧卡却未收、未签且无人使用则不能据此前例替发 | 固定信用用途，renewal与substitution合并为replacement，旧卡请求与新卡申请分开
theorem replacementCard :
    issueCard false false true (acceptedCard false false false false true) ∧
    ¬issueCard false false true (acceptedCard true false false false false) ∧
    ¬issueCard false false false (acceptedCard true true true true true) ∧
    issueCard false true false (acceptedCard false false false false false) := by decide

abbrev waiverActive (conflict lessProtective written filed : Bool) (days : Nat) :=
  conflict=true ∧ lessProtective=false ∧ written=true ∧ filed=true ∧ 60 ≤ days
abbrev preserveDetermination (similar adequate : Bool) := similar=true ∧ adequate=true
abbrev billingCompliance (consistent requiredDone : Bool) := consistent=true ∧ requiredDone=true

--@ 34465 34472 34464 | 争取联邦实质类似性认定须兼有充分执行，不能代替州内书面豁免；通常豁免在备案后第六十日才生效，公平账单另核规则相容与履行 | §3(a)委员未认定联邦显著保护较弱，同时抄送已足，无特别生效日；§29仅限依规提供披露通知，§36不推认定已获
theorem waiverAndRecognition :
    preserveDetermination true true ∧ ¬preserveDetermination true false ∧
    ¬waiverActive true false true true 59 ∧ waiverActive true false true true 60 ∧
    ¬waiverActive true true true true 90 ∧ ¬waiverActive true false false true 90 ∧
    billingCompliance true true ∧ ¬billingCompliance true false := by decide

abbrev cashEquivalent (cash charge : Nat) (common : Bool) :=
  if common then cash+charge else cash
abbrev financed (price down trade additions prepaid : Nat) :=
  price-down-trade+additions-prepaid

--@ 34473 34443 | 同额费用若属可比现金交易也收的项目且由消费者融资则加入融资额，若属交割前已付信贷费用则扣除，两口径相差该费用两倍 | 同一无费现金基础价，附加项不与其重复，折抵和首付未超，差异来自两种另设交易，非可任选分类
theorem financedAmount (p d t c : Nat) (h : d+t+c ≤ p) :
    financed p d t (cashEquivalent 0 c true) 0 =
      financed p d t (cashEquivalent 0 c false) c + 2*c := by
  simp [financed, cashEquivalent]
  omega

abbrev tolerance (gap : Nat) := gap ≤ 125
abbrev administrativeCeiling (years gap : Nat) := gap ≤ (if years ≤ 10 then 250 else 125)

--@ 34474 34475 | 还款正好十年与超过十年时，行政调整所能采用的最大误差带分离于超过八分之一且至多四分之一个百分点 | 1982年4月1日以后，等额规则交易，差额单位千分之一百分点，无故意误导、授权扩大或额外舍入争议，最大容差非实际必用值
theorem toleranceBand (gap : Nat) :
    (administrativeCeiling 10 gap ∧ ¬administrativeCeiling 11 gap ↔
      125 < gap ∧ gap ≤ 250) ∧ (administrativeCeiling 11 gap ↔ tolerance gap) := by
  simp [administrativeCeiling, tolerance]
  omega

abbrev rescissionScope (dwelling purchase noAdvanceSame state preExisting : Bool) :=
  dwelling=true ∧ purchase=false ∧ noAdvanceSame=false ∧ state=false ∧ preExisting=false
abbrev lastBusinessDay (closing forms material : Nat) :=
  max closing (max forms material)+3
abbrev oneRecipient (primary : Bool) (rescission : Prop) := primary=true ∧ ¬rescission

--@ 34476 34441 | 多人负债时仅向一名主要义务人披露的简化规则不适用§10交易；同一债权人同房无新增款的指定再融资可落入例外 | 主居所设担保，purchase代表法定residential mortgage transaction，预存额度等例外另查，不推实际副本份数
theorem oneBorrower :
    ¬oneRecipient true (rescissionScope true false false false false) ∧
    oneRecipient true (rescissionScope true false true false false) ∧
    ¬oneRecipient false (rescissionScope true false true false false) ∧
    ¬rescissionScope true true false false false := by decide

--@ 34441 | 普通三营业日撤回期若只从交割算，漏失窗口恰为交割后三日之后至最后一项交付后三日止 | 无紧急放弃及其他例外，短期内未触及售出与四年外限，三项按营业日编号且实际通知在所示日午夜前
theorem delayedDisclosure (c f m n : Nat) :
    (n ≤ lastBusinessDay c f m ∧ ¬n ≤ c+3) ↔
     c+3 < n ∧ n ≤ max f m + 3 := by
  unfold lastBusinessDay
  omega

abbrev regularOuter (consummation sale : Nat) := min (consummation+4) sale
abbrev rescindAgainstAssignee (rightAlive assigned : Bool) :=
  rightAlive=true ∧ assigned=true
abbrev realtyAssignee (voluntary faceDiscrepancy wrongForm : Bool) :=
  voluntary=true ∧ (faceDiscrepancy=true ∨ wrongForm=true)

--@ 34441 34469 | 有效撤回可及受让人，不能直接套用不动产一般受让人诉讼的自愿转让与表面可见要件；转让也不自动重启四年外限 | §33(c)(d)分列，未交必需资料、无委员执法延长、事件同月同日按周年计，未主张过期撤回可借抗辩恢复
theorem assignmentRemedies (year : Nat) :
    rescindAgainstAssignee true true ∧ ¬realtyAssignee true false false ∧
    realtyAssignee true false true ∧ ¬realtyAssignee false true true ∧
    regularOuter year (year+7) = year+4 ∧ regularOuter year (year+2) = year+2 := by
  simp [rescindAgainstAssignee, realtyAssignee, regularOuter]

abbrev disclosureLayout (clear prominence separated : Bool) :=
  clear=true ∧ prominence=true ∧ separated=true
abbrev laterOnly (initialOK laterCause : Bool) := initialOK=true ∧ laterCause=true
abbrev modelProtection (appropriate numeric permittedEdit meaning : Bool) :=
  appropriate=true ∧ numeric=false ∧ permittedEdit=true ∧ meaning=true

--@ 34477 34443 34450 34478 | 样表仅作允许的删排且保留含义可保非数值披露，不能代替数值准确；后发事件免责要求初始合规，不能补混排缺陷 | 封闭式信贷，APR和融资费突出比较排除债权人身份，隔离项不含身份，§18取末句路径，未宣称必须采用样表
theorem laterChange :
    modelProtection true false true true ∧ ¬modelProtection true true true true ∧
    ¬modelProtection true false true false ∧ ¬disclosureLayout true true false ∧
    disclosureLayout true true true ∧ laterOnly true true ∧ ¬laterOnly false true := by decide

abbrev openAd (specific minDisclosed periodic apr : Bool) :=
  specific=false ∨ (minDisclosed=true ∧ (periodic=false ∨ apr=true))
abbrev closedAd (residential regulation statesInstallment down terms apr : Bool) :=
  (residential=true ∧ regulation=false) ∨ statesInstallment=false ∨
    (down=true ∧ terms=true ∧ apr=true)
abbrev mediaShield (mediumRoleOnly : Bool) := mediumRoleOnly=true

--@ 34445 34446 34448 | 具体开放式条件触发最低额和适用周期率年化披露；封闭式广告单列期款也须给还款条件及年率，住宅不动产有规章保留，媒体身份限制另计 | 只核存在最低额、首付的适用广告，媒体须仅以传播者身份，本章外责任未定
theorem adChannels :
    ¬openAd true true true false ∧ openAd true true false false ∧
    ¬closedAd false false true true false true ∧ closedAd true false true false false false ∧
    ¬closedAd true true true false false false ∧ mediaShield true ∧ ¬mediaShield false := by decide

abbrev solicitation (date : Nat) (resident issuer variableRate warning : Bool) :=
  date < 19880701 ∨ resident=false ∨ issuer=false ∨ variableRate=false ∨ warning=true
abbrev oralRates (apr extraPeriodic openPlan extraSimple majorSimple : Bool) :=
  apr=true ∧ (extraPeriodic=false ∨ openPlan=true) ∧
    (extraSimple=false ∨ (openPlan=false ∧ majorSimple=true))

--@ 34447 34449 | 1988年7月1日起寄给州内居民的开放式办卡材料须披露可变率相关条件；口头询价可补报周期率却不能仅报周期率 | 办卡材料由发卡方或代表寄发，warning含上升条件限制和影响，APR可事先确定，无口头规章例外
theorem variableCard :
    solicitation 19880630 true true true false ∧ ¬solicitation 19880701 true true true false ∧
    solicitation 19880701 true true true true ∧ oralRates true true true false false ∧
    ¬oralRates false true true false false ∧ oralRates true false false true true ∧
    ¬oralRates true false true true true := by decide

abbrev statementRequired (balance charge : Nat) := 0 < balance ∨ 0 < charge
abbrev statementTimely (sent nextEnd due : Nat) (excused : Bool) :=
  excused=true ∨ sent+14 ≤ min nextEnd due
abbrev refundByCycle (cycles : Nat) := cycles ≤ 2

--@ 34442 34451 | 期末零余额但本期收融资费仍需账单；按下期末和到期日较早者倒推十四日，迟发且不当收费后退款另有两周期 | 开放式，委员认定正当延迟另排除；只及基于上期余额的下一期费用，不判断联邦更长时限
theorem earlyBilling (s e d : Nat) :
    statementRequired 0 1 ∧ ¬statementRequired 0 0 ∧
    (statementTimely s e d false ↔ s+14≤e ∧ s+14≤d) ∧
    statementTimely 18 32 30 true ∧ ¬statementTimely 18 32 30 false ∧
    refundByCycle 2 ∧ ¬refundByCycle 3 := by
  simp [statementRequired, statementTimely, refundByCycle]
  omega

abbrev noNewSaleCharge (starting payments applicableCredits : Nat) (onlyPriorCharge : Bool) :=
  starting=0 ∨ onlyPriorCharge=true ∨ starting≤payments+applicableCredits

--@ 34453 | 本期付款与可归期初余额的贷记合计达旧余额时，不可对首次入账的新销售计费；仅旧融资费余额亦独立排除 | 信用卡零售开放式账户，贷记不含本期新销售，未对余下情况授权收费
theorem protectedSales (s p c : Nat) :
    (noNewSaleCharge s p c false ↔ s≤p+c) ∧ noNewSaleCharge s 0 0 true := by
  simp [noNewSaleCharge]
  omega

abbrev cardDebit (signed conspicuous disputed stop : Bool) :=
  signed=true ∧ conspicuous=true ∧ ¬(disputed=true ∧ stop=true)
abbrev bankNoticeOnly (cardPlan priorNotice : Bool) :=
  cardPlan=false ∧ priorNotice=true
abbrev guarantyGate (underPlan advance : Bool) := underPlan=true ∨ advance=true

--@ 34454 34456 34457 | 对适用§21的开放式卡债，仅贷前告知不能代替单签扣款授权，争议并请求停止时授权亦不足；计划外保证义务另须预告 | 区别发卡人从存款定期扣款、银行违约划转与保证人责任；必要门槛外不判可扣款
theorem separateAuthority :
    bankNoticeOnly false true ∧ ¬bankNoticeOnly true true ∧ ¬cardDebit false true false false ∧
    cardDebit true true true false ∧ ¬cardDebit true true true true ∧
    ¬guarantyGate false false ∧ guarantyGate false true := by decide

abbrev refundEffort (cents : Nat) (known traceable : Bool) :=
  100 ≤ cents ∧ (known=true ∨ traceable=true)
abbrev discloseFutureRefund (cents : Nat) (charged requested : Bool) :=
  100 < cents ∧ charged=false ∧ requested=false

--@ 34455 | 恰一美元的贷方余额在持续六个月以上时仍可触发善意退款努力，但末段(d)披露将退款的金额文字要求超过一美元 | 余额始终不变、无请求或使用，已知位置，区分实际努力和对未来行为的说明，不推一美元免退
theorem exactDollar (c : Nat) :
    (refundEffort c true false ∧ ¬discloseFutureRefund c false false ↔ c=100) ∧
    ¬refundEffort 120 false false ∧ refundEffort 120 false true := by
  simp [refundEffort, discloseFutureRefund]
  omega

abbrev ordinaryAggregate (dollars : Nat) (knowing : Bool) := knowing=true ∧ 1000 ≤ dollars
abbrev transportTickets (dollars : Nat) (knowing : Bool) := knowing=true ∧ 500 ≤ dollars

--@ 34460 | 一年内明知接受特定非法卡所得的跨州交通票，特殊金额门槛独过而一般物品门槛未过的区间为500至999美元 | 限(d)(e)整美元总额及其主观要件，不扩及其他行为类型或裁判刑责
theorem ticketBand (v : Nat) :
    (transportTickets v true ∧ ¬ordinaryAggregate v true ↔ 500≤v ∧ v<1000) ∧
    ¬transportTickets v false := by simp [transportTickets, ordinaryAggregate]

abbrev discountSafe (allBuyers clear : Bool) := allBuyers=true ∧ clear=true
abbrev issuerCondition (barsDiscount forcedAccount tiedService : Bool) :=
  barsDiscount=true ∨ forcedAccount=true ∨ tiedService=true

--@ 34462 34463 | 对第三方卖家，发卡方既不能封锁现金折扣，也不能强绑开户或服务；卖家折扣不计融资费的路径另要人人可得且清晰披露 | 折扣从通常价格扣减，非刷卡加价，绑售限发卡方、子公司或代理，未判支付中介费用
theorem discounts :
    issuerCondition true false false ∧ issuerCondition false true false ∧
    issuerCondition false false true ∧ ¬issuerCondition false false false ∧
    discountSafe true true ∧ ¬discountSafe false true ∧ ¬discountSafe true false := by decide

abbrev inspectionRefused (directed authorized relevant refused : Bool) :=
  directed=true ∧ authorized=true ∧ relevant=true ∧ refused=true
abbrev creditConsequences (violation : Prop) (willful knowing : Bool) :=
  violation ∧ willful=true ∧ knowing=true

--@ 34466 34467 34470 | 指令下拒绝授权检查相关资料可构成本章并转93A违规；§31(3)刑罚门槛另要故意且明知 | 假设债权人无其他抗辩，单纯转引不推93A赔偿，排除§32(b)纠正情形及其他法律
theorem inspectionState :
    inspectionRefused true true true true ∧ ¬inspectionRefused true true false true ∧
    ¬creditConsequences (inspectionRefused true true true true) true false ∧
    creditConsequences (inspectionRefused true true true true) true true := by decide

abbrev adjustment (discovered corrected amount disclosed equivalent : Nat) :=
  discovered ≤ corrected ∧ corrected ≤ discovered+60 ∧ amount ≤ min disclosed equivalent
abbrev correctionShield (d c amount disclosed equivalent suit written : Nat) :=
  adjustment d c amount disclosed equivalent ∧ c < suit ∧ c < written

--@ 34475 34468 | 第六十日纠正且调整到两种披露折算较低值，可满足§6(4)；若已有书面异议或诉讼，则未达§32(b)的附加时序条件 | 同日通知并调整，整数事件日，无同日先后争议，起诉日与收到异议日分别给定
theorem cureBeforeSuit (d : Nat) :
    adjustment d (d+60) 80 90 80 ∧
    ¬correctionShield d (d+60) 80 90 80 (d+90) (d+55) ∧
    correctionShield d (d+60) 80 90 80 (d+70) (d+90) ∧
    ¬adjustment d (d+60) 81 90 80 ∧ ¬adjustment d (d+61) 80 90 80 := by
  simp [adjustment, correctionShield]

abbrev classCap (netWorthDollars : Nat) := min 50000000 netWorthDollars
abbrev historicalRelief (closing deviation : Nat) (earlyAction earlyNotice : Bool) :=
  closing < 19950930 ∧ deviation ≤ 20000 ∧ earlyAction=false ∧ earlyNotice=false

--@ 34468 | 同一债权人同一违规的集体法定金额上限等于五十万美元当且仅当净值至少五千万美元 | 净值为非负整数美元，上限输出美分，不含实际损害、费用或个人行动，也不表示全额授予
theorem netWorthBreakpoint (n : Nat) :
    classCap n = 50000000 ↔ 50000000 ≤ n := by
  unfold classCap
  omega

--@ 34471 | 1995年9月30日前的融资费偏差不超二百美元路径，在9月29日可过，但6月1日前已提个人诉讼或及时撤回通知则排除 | 只取§35(a)(3)(i)、(b)部分，排除集体诉讼，金额美分，未判其他免责
theorem historicalLimit :
    historicalRelief 19950929 20000 false false ∧ ¬historicalRelief 19950930 20000 false false ∧
    ¬historicalRelief 19950929 20001 false false ∧ ¬historicalRelief 19950929 20000 true false ∧
    ¬historicalRelief 19950929 20000 false true := by decide


/- XII. Residential contractor fund. Units are dollars, comparing only
   the amount ceilings, not payment probabilities or actual decisions.
   Historical constants are a separate comparator in README, not new IDs.
   Zero includes the possibility of no award to that claimant. -/
abbrev awardPair (individual aggregate prior lossA lossB x y : Nat) :=
  x ≤ min individual lossA ∧ y ≤ min individual lossB ∧ prior+x+y ≤ aggregate
abbrev formerPair (prior x y : Nat) :=
  awardPair 10000 75000 prior 10000 10000 x y
abbrev revisedPair (prior x y : Nat) :=
  awardPair 25000 150000 prior 10000 10000 x y

--@ 34539 8039 8020 | 固定两名业主损失各一万、同承包商另已用六万五，两版金额筛选的两个单人投影逐一相同，均为零至一万 | 美元，一次请求、十二个月同窗，无偿还或有因放宽；旧限额为外部历史对照，不以2025规章回溯，不推实际拨款
theorem unchangedProjections (x : Nat) :
    ((∃ y, formerPair 65000 x y) ↔ x ≤ 10000) ∧
    ((∃ y, revisedPair 65000 x y) ↔ x ≤ 10000) ∧
    ((∃ y, formerPair 65000 y x) ↔ x ≤ 10000) ∧
    ((∃ y, revisedPair 65000 y x) ↔ x ≤ 10000) := by
  simp only [formerPair, revisedPair, awardPair]
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  all_goals first | rintro ⟨y,h⟩; omega | intro h; exact ⟨0, by omega⟩

--@ 34539 8039 | 在相同事实下，新版独有的金额对恰为每人不超过一万美元而两人合计严格超过一万美元 | 修法前后只替换个人与合计限额，历史参数另见说明，未假设基金必须支付任意低于上限的款项
theorem newJointRegion (x y : Nat) :
    (revisedPair 65000 x y ∧ ¬formerPair 65000 x y ↔
      x≤10000 ∧ y≤10000 ∧ 10000<x+y) ∧
    (formerPair 65000 x y → revisedPair 65000 x y) := by
  unfold formerPair revisedPair awardPair
  omega

--@ 34539 8039 | 同一窗口中，旧版两业主各自可足额、却只有新版可共同足额，恰当且仅当其他已用额超过五万五且不超过六万五 | 不改变其余额度，均属同一注册承包商，实际损失各一万，不含例外，非实证数据
theorem hiddenWindow (prior : Nat) :
    (formerPair prior 10000 0 ∧ formerPair prior 0 10000 ∧
     ¬formerPair prior 10000 10000 ∧ revisedPair prior 10000 10000) ↔
    55000 < prior ∧ prior ≤ 65000 := by
  unfold formerPair revisedPair awardPair
  omega

--@ 34539 8039 | 其他已用额不超过旧总额时，两个金额域完全相同当且仅当已用额至多五万五 | 任取两人整美元，固定实际损失各一万，排除免限及还款，见证取两人均一万
theorem reformInert (prior : Nat) (h : prior ≤ 75000) :
    (∀ x y, formerPair prior x y ↔ revisedPair prior x y) ↔ prior ≤ 55000 := by
  unfold formerPair revisedPair awardPair
  constructor
  · intro same
    specialize same 10000 10000
    omega
  · intro bound x y
    omega

--@ 34539 8039 | 若旧版合计上限已获有因豁免且个人损失仍至多一万，则对这里的两业主金额域，旧上限不再排斥此前举出的组合 | 固定六万五在先，豁免仅撤除旧合计限制，未假设必授，也未改变个人上限
theorem oldWaiver (x y : Nat) :
    (x ≤ min 10000 10000 ∧ y ≤ min 10000 10000) ↔ revisedPair 65000 x y := by
  unfold revisedPair awardPair
  omega

abbrev householdClaim (units : Nat) (ownerResident written registeredAtSigning : Bool) :=
  1 ≤ units ∧ units ≤ 4 ∧ ownerResident=true ∧ written=true ∧ registeredAtSigning=true
abbrev permitGate (ownerPulled informed : Bool) := ownerPulled=false ∨ informed=false
abbrev actualLoss (didWork : Bool) (paid completion repair unpaid : Nat) :=
  if didWork then completion+repair-unpaid else paid

--@ 34521 8019 8020 8039 | 自住业主四户楼、书面合同须看签约日登记；业主自办许可通常排除基金，承包商未告知排除后果时例外 | 已有住房装修，非承租人或信托，另有合格裁决与申请；不把未办许可本身读成获准
theorem whenRegistered :
    householdClaim 4 true true true ∧ ¬householdClaim 5 true true true ∧
    ¬householdClaim 1 true true false ∧ ¬householdClaim 1 true false true ∧
    ¬permitGate true true ∧ permitGate true false ∧ permitGate false true := by decide

abbrev initialPayment (price special deposit : Nat) :=
  3*deposit ≤ price ∨ deposit ≤ special
abbrev mustWrite (price : Nat) := 1000 < price

--@ 34532 8032 | 三万元合同无定制材料，预付一万恰合三分之一上限，完全未开工即弃工的实际损失为一万；部分履行须扣未付合同价 | 对比定制材料须预订且必要的例外，排除严重低估，假定部分履行例的补完与修复和大于未付款
theorem lossConstruction :
    mustWrite 30000 ∧ ¬mustWrite 1000 ∧ initialPayment 30000 0 10000 ∧
    ¬initialPayment 30000 0 10001 ∧ initialPayment 30000 12000 12000 ∧
    actualLoss false 10000 0 0 20000=10000 ∧
    actualLoss true 10000 24500 1500 20000=6000 := by decide

abbrev arbitrationRoute (owner approved registered : Bool) :=
  owner=true ∧ approved=true ∧ registered=true
abbrev writtenHearing (claim counter : Nat) (request necessity : Bool) :=
  max claim counter ≤ 25000 ∧ request=false ∧ necessity=false

--@ 34535 8022 8025 | 业主另选批准仲裁后，书面审理推定逐方而非相加，两方各两万五仍可推定，及时请求口头审理则不同 | 已立案私仲裁，扣除利息和仲裁费等，未处理反诉另行起算和仲裁员决定实体
theorem writtenProcedure :
    arbitrationRoute true true true ∧ ¬arbitrationRoute true false true ∧
    writtenHearing 25000 25000 false false ∧ ¬writtenHearing 25001 1 false false ∧
    ¬writtenHearing 20000 3000 true false ∧ ¬writtenHearing 20000 3000 false true := by decide

abbrev attributable (scope separate : Bool) := scope=true ∧ separate=false
abbrev fundGate (years : Nat) (finding unpaid collection : Bool) :=
  years ≤ 7 ∧ finding=true ∧ unpaid=true ∧ collection=true

--@ 34537 34539 8036 | 分包人本约内违规可归入注册方，另约追加工作不得照搬；基金申请七年从合同起，裁判未付仍需已合理追偿 | 有资质法院或仲裁员认定法列事由，按完整周年，限新法，另满足§3，不替代查验申请附件
theorem adjudicatedClaim :
    attributable true false ∧ ¬attributable false true ∧
    fundGate 7 true true true ∧ ¬fundGate 8 true true true ∧
    ¬fundGate 5 true true false ∧ ¬fundGate 4 false true true := by decide

abbrev waiverGate (publicInterest purpose conflicts : Bool) :=
  publicInterest=true ∧ purpose=true ∧ conflicts=false
abbrev settlementDefense (fullClaim repaid : Bool) :=
  fullClaim=true ∧ repaid=true

--@ 8040 34539 | §14.22一般规章豁免受成文法限制；全额索赔也要承包商偿还基金才出现和解抗辩路径 | 仅界定裁量必要条件，不混同§7明示有因放宽合计上限，也不推阻断所有其他救济
theorem settlementAfterRepayment :
    waiverGate true true false ∧ ¬waiverGate true true true ∧
    ¬settlementDefense true false ∧ ¬settlementDefense false true ∧
    settlementDefense true true := by decide

abbrev subrogation (paid original : Nat) := min paid original
abbrev reimbursement (advance afterPaid : Nat) (notification installments : Bool) :=
  30≤advance ∧ notification=true ∧ (afterPaid ≤ 30 ∨ installments=true)

--@ 34540 8038 | 基金代位不超实际支付，预告三十日与支付后通知起三十日全退的起点分开；另订有效分期可改变后项 | 非破产，按日历日，支付时再次通知，假设分期已合规履行，追偿利息及司法程序另计
theorem reimburseClock :
    subrogation 8000 10000=8000 ∧ reimbursement 30 30 true false ∧
    ¬reimbursement 29 10 true false ∧ ¬reimbursement 35 31 true false ∧
    reimbursement 35 31 true true ∧ ¬reimbursement 35 31 false true := by decide

abbrev fundFee (workers : Nat) := if workers<4 then 100 else
  if workers≤10 then 200 else if workers≤30 then 300 else 500
abbrev reassess (months initial newFee : Nat) (shortfall hearing : Bool) :=
  months≥12 ∧ newFee ≤ initial ∧ shortfall=true ∧ hearing=true

--@ 34523 8037 | 雇员数四、十一、三十一分别进入更高基金缴费档；确认短缺后听证再征不得超原额或十二个月内重征 | 初次申请按当时雇员数，另有登记费，重征协商等满足，按整月时点
theorem contributionSteps :
    fundFee 3=100 ∧ fundFee 4=200 ∧ fundFee 10=200 ∧ fundFee 11=300 ∧
    fundFee 30=300 ∧ fundFee 31=500 ∧ reassess 12 200 200 true true ∧
    ¬reassess 11 200 150 true true ∧ ¬reassess 14 200 201 true true := by decide

abbrev applicationItem (sworn street corporation filingAdequate listProvided : Bool) :=
  sworn=true ∧ street=true ∧ (corporation=false ∨ filingAdequate=true ∨ listProvided=true)
abbrev reconsideration (request response : Nat) :=
  request ≤ 10 ∧ request ≤ response ∧ response ≤ request+60

--@ 34522 34524 | 公司可用准确备案节选替代相应公司信息但不能只交邮政信箱；拒登复议十日从寄出，决定最迟在请求后六十日 | 仅核部分申请项及拒后期间，起始日零，合理期可能更短
theorem filedData (r : Nat) :
    applicationItem true true true true false ∧ ¬applicationItem true false true true false ∧
    (reconsideration r 70 ↔ r=10) := by
  simp [applicationItem, reconsideration]
  omega

abbrev smallProject (a b : Nat) (evades : Bool) := a+b < 500 ∧ evades=false
abbrev registrationBar (exempt registered offers : Bool) :=
  exempt=false ∧ registered=false ∧ offers=true
abbrev contractorPenalty (registered required : Bool) (count amount : Nat) :=
  (registered=true ∨ required=true) ∧ amount ≤ 2000*count

--@ 34526 34541 34530 | 同一项目两份各250美元合同合计已非低于500，未登记即要约也可被禁止；应登未登不当然逃脱每次两千行政罚上限 | 排除其他职业、非全时及项目例外，金额整美元，是否及如何处罚由主管部门另权衡
theorem splitWork :
    smallProject 249 250 false ∧ ¬smallProject 249 250 true ∧ ¬smallProject 250 250 false ∧
    registrationBar false false true ∧ ¬registrationBar true false true ∧
    contractorPenalty false true 2 4000 ∧ ¬contractorPenalty false true 2 4001 := by decide

abbrev badAd (number falseMessage : Bool) := number=false ∨ falseMessage=true
abbrev agencyAssumption (registrationOnly otherBasis : Bool) :=
  registrationOnly=false ∧ otherBasis=true

--@ 34525 34529 34534 | 登记号缺失与陈述虚假任一可使家装广告不合规，发证本身不使州承受登记人的责任 | 登记人广告，州责任仅排除基于发证本身，未判断其他责任根据
theorem contractorAdvertising (number lie : Bool) :
    (¬badAd number lie ↔ number=true ∧ lie=false) ∧ ¬agencyAssumption true false := by
  cases number <;> cases lie <;> decide

abbrev noBond (registered substantial irreparable : Bool) :=
  registered=false ∧ (substantial=true ∨ irreparable=true)
abbrev ruleProcess (notice hearing : Bool) := notice=true ∧ hearing=true
abbrev educationAllocation (interest portion : Nat) := 0<portion ∧ portion ≤ interest

--@ 34533 | 持续行为可能造成重大损害或不可弥补损害任一即开禁令申请门径；无需担保明文限对未登记人 | 主管认定本州居民受害，另有适格法院，只核免担保范围，不推已登记人必须提供担保
theorem injunctionException :
    noBond false true false ∧ noBond false false true ∧ ¬noBond true true true ∧
    ¬noBond false false false := by decide

--@ 34528 34537 34538 | 基金规章的修订与一般规章同样先公告并公开听证；教育专款从投资利息中分出，不能把本金也当作可分利息 | 限有正投资利息、管理者选择部分额度，未推其必须订特定教育比例或得挪作一般管理
theorem fundAdministration :
    ruleProcess true true ∧ ¬ruleProcess false true ∧ ¬ruleProcess true false ∧
    educationAllocation 1000 100 ∧ ¬educationAllocation 1000 1100 := by decide

/- Additional cross-check of the supplier-source exception. -/
abbrev qualifiedPurchase (inventory supplier otherQualified : Bool) :=
  (supplier=true ∨ otherQualified=true) ∧ ¬(inventory=true ∧ supplier=false)

--@ 30519 30524 30525 | 外部合格商购入的维修件虽满足§4(a)来源文字，作为存货受§5(6)排除；该来源例外不能照搬到非存货的指定标牌 | 确认前者属于库存定义，后者另满足§4(b)(6)，终止时在手，未推一般第三方均属合格
theorem equipmentVendor (inventory supplier qualified : Bool) :
    qualifiedPurchase inventory supplier qualified ↔
      supplier=true ∨ (inventory=false ∧ qualified=true) := by
  cases inventory <;> cases supplier <;> cases qualified <;> decide

end MA.Consumer54
#print axioms MA.Consumer54.biometricDifference
#print axioms MA.Consumer54.riskAndNotice
#print axioms MA.Consumer54.noticeChannel
#print axioms MA.Consumer54.roleSplit
#print axioms MA.Consumer54.oneTemplate
#print axioms MA.Consumer54.resumeNotice
#print axioms MA.Consumer54.officialSteps
#print axioms MA.Consumer54.lawSpecific
#print axioms MA.Consumer54.paperRecords
#print axioms MA.Consumer54.grandfatheredServices
#print axioms MA.Consumer54.noPayment
#print axioms MA.Consumer54.noSevenDayGrace
#print axioms MA.Consumer54.renewalOverlap
#print axioms MA.Consumer54.feesAndManagers
#print axioms MA.Consumer54.singleFederal
#print axioms MA.Consumer54.examInvoice
#print axioms MA.Consumer54.heavyBoundary
#print axioms MA.Consumer54.franchiseBoundary
#print axioms MA.Consumer54.oldCarForm
#print axioms MA.Consumer54.petitioners
#print axioms MA.Consumer54.restAreas
#print axioms MA.Consumer54.petroleumHistory
#print axioms MA.Consumer54.inventoryAndDeposit
#print axioms MA.Consumer54.successorClock
#print axioms MA.Consumer54.silentSupplier
#print axioms MA.Consumer54.independentRemedy
#print axioms MA.Consumer54.screeningOrder
#print axioms MA.Consumer54.twoThresholds
#print axioms MA.Consumer54.involuntaryPetition
#print axioms MA.Consumer54.replacementDiscount
#print axioms MA.Consumer54.differentStarts
#print axioms MA.Consumer54.continuation
#print axioms MA.Consumer54.warrantyArbitration
#print axioms MA.Consumer54.franchiseScope
#print axioms MA.Consumer54.publicOnly
#print axioms MA.Consumer54.distributorRights
#print axioms MA.Consumer54.firstRefusalWindow
#print axioms MA.Consumer54.protestClock
#print axioms MA.Consumer54.closedDays
#print axioms MA.Consumer54.twoNotices
#print axioms MA.Consumer54.soleFault
#print axioms MA.Consumer54.freightBasis
#print axioms MA.Consumer54.freightExample
#print axioms MA.Consumer54.priceDisclosure
#print axioms MA.Consumer54.deferredDelivery
#print axioms MA.Consumer54.formerPolice
#print axioms MA.Consumer54.separateRepairs
#print axioms MA.Consumer54.noviceFork
#print axioms MA.Consumer54.twentiethContest
#print axioms MA.Consumer54.sameSportWitness
#print axioms MA.Consumer54.mixedEnterprise
#print axioms MA.Consumer54.athleteSpotlight
#print axioms MA.Consumer54.withdrawal
#print axioms MA.Consumer54.namesAndAccounts
#print axioms MA.Consumer54.mediumLimits
#print axioms MA.Consumer54.raisedDeposits
#print axioms MA.Consumer54.entriesThreshold
#print axioms MA.Consumer54.reportingClocks
#print axioms MA.Consumer54.implementation
#print axioms MA.Consumer54.goodsPartition
#print axioms MA.Consumer54.autoOverlap
#print axioms MA.Consumer54.distinctThresholds
#print axioms MA.Consumer54.harmonize
#print axioms MA.Consumer54.changingBalance
#print axioms MA.Consumer54.vehicleBoundary
#print axioms MA.Consumer54.noticeAgain
#print axioms MA.Consumer54.beyondStay
#print axioms MA.Consumer54.takingCar
#print axioms MA.Consumer54.goodsRedemption
#print axioms MA.Consumer54.copyAfterDelivery
#print axioms MA.Consumer54.deferralNotStacked
#print axioms MA.Consumer54.sharedCap
#print axioms MA.Consumer54.disclosurePriority
#print axioms MA.Consumer54.paidInFull
#print axioms MA.Consumer54.assignedDebt
#print axioms MA.Consumer54.noContractWaiver
#print axioms MA.Consumer54.statementTotal
#print axioms MA.Consumer54.cashAndEvasion
#print axioms MA.Consumer54.consolidationFloor
#print axioms MA.Consumer54.insuranceCopy
#print axioms MA.Consumer54.revolvingNotice
#print axioms MA.Consumer54.outOfStateUnion
#print axioms MA.Consumer54.correctionDays
#print axioms MA.Consumer54.autoInquiry
#print axioms MA.Consumer54.generalInquiry
#print axioms MA.Consumer54.laterCondition
#print axioms MA.Consumer54.consecutiveWindows
#print axioms MA.Consumer54.remnantFees
#print axioms MA.Consumer54.licenseVsCoverage
#print axioms MA.Consumer54.relocationCosts
#print axioms MA.Consumer54.investigationCredit
#print axioms MA.Consumer54.nominalArticle
#print axioms MA.Consumer54.prohibitedForm
#print axioms MA.Consumer54.premiumCharges
#print axioms MA.Consumer54.largerBalance
#print axioms MA.Consumer54.afterPayoff
#print axioms MA.Consumer54.addedDeferralRefund
#print axioms MA.Consumer54.noticeModes
#print axioms MA.Consumer54.revocationTiming
#print axioms MA.Consumer54.netReturn
#print axioms MA.Consumer54.overchargeAction
#print axioms MA.Consumer54.replacementCard
#print axioms MA.Consumer54.waiverAndRecognition
#print axioms MA.Consumer54.financedAmount
#print axioms MA.Consumer54.toleranceBand
#print axioms MA.Consumer54.oneBorrower
#print axioms MA.Consumer54.delayedDisclosure
#print axioms MA.Consumer54.assignmentRemedies
#print axioms MA.Consumer54.laterChange
#print axioms MA.Consumer54.adChannels
#print axioms MA.Consumer54.variableCard
#print axioms MA.Consumer54.earlyBilling
#print axioms MA.Consumer54.protectedSales
#print axioms MA.Consumer54.separateAuthority
#print axioms MA.Consumer54.exactDollar
#print axioms MA.Consumer54.ticketBand
#print axioms MA.Consumer54.discounts
#print axioms MA.Consumer54.inspectionState
#print axioms MA.Consumer54.cureBeforeSuit
#print axioms MA.Consumer54.netWorthBreakpoint
#print axioms MA.Consumer54.historicalLimit
#print axioms MA.Consumer54.unchangedProjections
#print axioms MA.Consumer54.newJointRegion
#print axioms MA.Consumer54.hiddenWindow
#print axioms MA.Consumer54.reformInert
#print axioms MA.Consumer54.oldWaiver
#print axioms MA.Consumer54.whenRegistered
#print axioms MA.Consumer54.lossConstruction
#print axioms MA.Consumer54.writtenProcedure
#print axioms MA.Consumer54.adjudicatedClaim
#print axioms MA.Consumer54.settlementAfterRepayment
#print axioms MA.Consumer54.reimburseClock
#print axioms MA.Consumer54.contributionSteps
#print axioms MA.Consumer54.filedData
#print axioms MA.Consumer54.splitWork
#print axioms MA.Consumer54.contractorAdvertising
#print axioms MA.Consumer54.injunctionException
#print axioms MA.Consumer54.fundAdministration
#print axioms MA.Consumer54.equipmentVendor
