import Std
namespace Public26

/- 15 §18. A payroll appropriation is tested on its sum. -/
def payrollOK (approved : Bool) (pay : List Nat) (annual : Nat) :=
  approved && decide (pay.sum ≤ annual)
--@ 19179|每笔薪酬都低于董事会年预算仍可合计超支|仅教师退休委员会执行主任所雇其他人员
theorem payrollCounter :
    payrollOK true [60] 100 ∧ payrollOK true [50] 100 ∧ ¬payrollOK true [60,50] 100 := by decide
--@ 19179|增聘后仍符合总额则原工资也未超过同一预算|同年且审批前提相同
theorem payrollPrefix (x : Nat) (rest : List Nat) (b : Nat) (a : Bool)
    (ok : payrollOK a (x :: rest) b = true) : payrollOK a rest b = true := by
  simp [payrollOK] at *
  exact ⟨ok.1, by omega⟩

/- 18B §13 and 110 CMR 15.01, .02, .03. Count occupied seats only
   where the board is treated as a complete, fully appointed board.
   None of the tests infer that a suspended qualification overrides a statute. -/
structure BoardContext where
  isDepartmentAreaBoard : Bool
  fullComposition : Bool
  statuteApplicable : Bool
  regulationApplicable : Bool
  numberSuspended : Bool
  seats : Nat
  deriving Repr

def statCount (x : BoardContext) := !(x.isDepartmentAreaBoard && x.fullComposition &&
    x.statuteApplicable) || decide (x.seats = 23)
def regulationCount (x : BoardContext) := !(x.isDepartmentAreaBoard && x.fullComposition &&
    x.regulationApplicable && !x.numberSuspended) || decide (x.seats = 21)

--@ 19502 5627 5628 5629|同一完整地区委员会同时适用法条及规章且人数条款未暂停时，无人数同时满足两条|仅并行履行测试，未裁判效力或认定现实有违规
theorem fullBoardCollision (seats : Nat) :
    let b := BoardContext.mk true true true true false seats
    ¬ (statCount b = true ∧ regulationCount b = true) := by
  simp [statCount, regulationCount]
  omega

--@ 19502 5627 5628 5629|优先适用成文法排除抵触数字或假设主管另准暂停该数字时23人可通过人数测试|15.03第6项是否涵盖席位总数未决，不能自动推定暂停
theorem distinctResolutionPaths :
    let b := BoardContext.mk true true true true false 23
    statCount b ∧ ¬regulationCount b ∧ regulationCount { b with regulationApplicable := false } ∧
    regulationCount { b with numberSuspended := true } := by decide

def suspendPredicate (ceased notified authorized withinPeriod scopeCoversCount : Bool) :=
  ceased && notified && authorized && withinPeriod && scopeCoversCount
--@ 5629|报告不再满足资格不等于取得专员限时授权|按完整合规路径测试，持续补救义务未判
theorem noticeAloneInsufficient (withinWindow inScope : Bool) :
    suspendPredicate true true false withinWindow inScope = false := by
  simp [suspendPredicate]

def exactRatio (total tally : Nat) := decide (3*tally = 2*total)
def floorRatio (total tally : Nat) := decide (2*total ≤ 3*tally ∧ tally ≤ total)
--@ 19502|23名成员下两个三分之二名额均不能恰好取整|严格相等为待检读法，非断言机关须取等
theorem exactRatioImpossible (count : Nat) : exactRatio 23 count = false := by
  simp [exactRatio]
  omega

--@ 19502|如取最低比例则各至少16名，最多7名不属相应类别|仅非公共雇员、居住者分别计数，允许交叠
theorem floorRatioExact (count : Nat) :
    floorRatio 23 count = true ↔ 16 ≤ count ∧ count ≤ 23 := by
  simp [floorRatio]
  omega

--@ 19502 5628|成文法23席非公共雇员至少三分之二的读法推出规章同样的公共雇员七人上限|限公共与非公共雇员恰好二分，不表示两总人数相容
theorem commonPublicCap (gov other : Nat) (whole : gov + other = 23) :
    floorRatio 23 other = true ↔ gov ≤ 7 := by
  rw [floorRatioExact]
  omega

--@ 19502 5628 5629|若消费者四人读作精确同一身份数则不能兼具至少六人，若作最低数则六人满足两下限|限无临时替代或暂停且消费者口径完全重合
theorem consumerReadings :
    (¬ ∃ n : Nat, n = 4 ∧ 6 ≤ n) ∧ (∃ n : Nat, 4 ≤ n ∧ 6 ≤ n) := by
  constructor
  · rintro ⟨n,a,b⟩
    omega
  · exact ⟨6,by decide⟩

--@ 19502 5629|规章连续满三年任期至多两届蕴含法条三届上限，反向不成立|只比较完整连续届，不把上限视为任职权
theorem narrowerTerms : (∀ n : Nat, n ≤ 2 → n ≤ 3) ∧ (∃ n : Nat, n ≤ 3 ∧ 2 < n) := by
  exact ⟨fun _ h => by omega,3,by decide⟩

def selectionPath (day names : Nat) (allAccepted : Bool) :=
  decide (day ≤ 30 ∧ names ≤ 50) && allAccepted
--@ 19502 19503|若及时合格名单全部获认可并恰选21人，则组成23人完整委员会需另两席|其余两席可由何途径产生未获授权结论
theorem selectedGap (day names chosen others : Nat)
    (_path : selectionPath day names true = true) (_enough : 21 ≤ names)
    (listRule : chosen = 21) (whole : chosen + others = 23) :
    others = 2 ∧ others ≠ 0 := by omega

--@ 19503|30日及50人上限本身不足保证可选21人|人数反例未假设20人名单必符合第13节全部要求
theorem nominationShort : selectionPath 30 20 true ∧ ¬ (21 ≤ (20:Nat)) := by decide

def voteCarried (present yesVotes : Nat) := decide (7 ≤ present ∧ yesVotes ≤ present ∧ present < 2*yesVotes)
--@ 5634 5628 19502|表决门槛取在场人数多数且至少七人到场，不因总额差异改变七到四赞成的局部数值结果|不判断组织不合法对表决效力的影响
theorem quorumLocal : voteCarried 7 4 ∧ ¬voteCarried 6 6 ∧ ¬voteCarried 8 4 := by decide

/- 21E §22. Earlier dam contamination and later environmental duties. -/
def dam (publicAcquirer definedDam handlingActivity : Bool) (occurred acquired : Nat) :=
  (publicAcquirer && definedDam && decide (occurred < acquired),
   publicAcquirer && definedDam && handlingActivity)
--@ 19965|坝取得前污染豁免与后续处置守法义务可并存，同日事件不属先前|限合定义水坝及法定主体，污染与活动关联外定
theorem damBoundary : dam true true true 4 5 = (true,true) ∧
    dam true true true 5 5 = (false,true) := by decide

def hearingTimely (requests : List Nat) := requests.any (fun d => decide (d ≤ 21))
--@ 19990|单个合格受影响人及时请求即排除无人及时申请时视为同意|合格听证事项及有效通知，起算外定，受理处理不等于批准
theorem oneRequest (days : List Nat) (d : Nat) (h : d ≤ 21) :
    hearingTimely (d :: days) = true := by simp [hearingTimely,h]

def reportingThreshold (manufactureOrProcess high : Bool) (federal : Option Nat) :=
  let initial := if high then 1000 else if manufactureOrProcess then 25000 else 10000
  min initial (federal.getD initial)
--@ 20052|较低联邦阈值替代初始阈值，较高联邦值不抬高高危阈值|按单物质单设施每年磅数，仅A至C，D项另行下调未并入
theorem thresholdPaths :
    reportingThreshold true false (some 12000) = 12000 ∧
    reportingThreshold false false (some 12000) = 10000 ∧
    reportingThreshold true true (some 12000) = 1000 := by decide

def claimPenalty (insufficient supplementaryNegative frivolous : Bool) :=
  (insufficient || supplementaryNegative) && frivolous
--@ 20042|专员认定主张明显无据仍须初始说明不足或补充后不成立才触发逐项民罚|限C，非A的逐日或B的故意违法处罚
theorem frivolityAlone : ¬claimPenalty false false true ∧
    claimPenalty true false true ∧ ¬claimPenalty false true false := by decide

def riskCap (covered culpable substantial organization prior : Bool) (dollars : Nat) : Option Nat :=
  if covered && culpable && substantial && decide (25000 < dollars) then
    some (if organization then (if prior then 500000 else 250000) else 100000) else none
--@ 20076 20079|列举环境法违法明知或鲁莽引发法定重大损害风险须超过25000美元，组织后犯上限50万|限第4节b，主体、因果及风险对象已核，对f项三倍另判
theorem riskBoundary :
    riskCap true true true true true 25000 = none ∧
    riskCap true true true true true 25001 = some 500000 ∧
    riskCap true true true false true 25001 = some 100000 := by decide

def treble (coveredVessel spillBay chapterViolation notice escort pilotRequested : Bool)
    (barrels : Nat) :=
  coveredVessel && spillBay && chapterViolation && decide (6000 ≤ barrels) &&
    (!notice || (!escort && notice && !pilotRequested))
--@ 20076 20079|油轮6000桶起两种通知情形与违反本章相结合才触发本模型的三倍因子|第4节f中iii按共同条件读，区域、油量、船东经营者和通知合法性外定
theorem escortDifference :
    treble true true true true false false 6000 ∧
    ¬treble true true true true true false 6000 ∧
    ¬treble true true true false false false 5999 := by decide

def displaced (unpaidYears difficult familyLost aidLost supportedParent nearMajority notOrUnder : Bool) :=
  unpaidYears && difficult && (familyLost || aidLost || (supportedParent && nearMajority)) && notOrUnder
--@ 20424|受支持家长路径还需子女临近成年，其他支持丧失路径无需该项，但仍需无业或就业不足|仅第27至29节定义，临近两年、长期无酬及困难等事实外定
theorem supportAlternatives :
    displaced true true true false false false true ∧
    ¬displaced true true false false true false true ∧
    ¬displaced true true true true true true false := by decide

def topFreezer (volumeTenths : Nat) (ac doors integral excludedSale homeAtBuild rv : Bool) :=
  ac && doors && integral && !(excludedSale || homeAtBuild || rv) &&
    decide (166 ≤ volumeTenths ∧ volumeTenths ≤ 390)
def applianceBan (covered newInState meets : Bool) (date : Nat) :=
  covered && newInState && !meets && decide (19880101 ≤ date)
--@ 20754 20755|上置冷冻室冰箱16.6至39立方英尺含两端，达到1988日期的新州内低效交易仍须排除制造住宅施工时安装|十分之一立方英尺，交流有门且一体，州外销售相关例外已合并，未裁判联邦优先
theorem fridgeBoundary :
    let active := fun n home => applianceBan (topFreezer n true true true false home false) true false 19880101
    active 166 false ∧ active 390 false ∧ ¬active 165 false ∧ ¬active 166 true := by decide

def petitionDuty (supersede petitionNotice need noBurden stricter : Bool) :=
  (supersede || petitionNotice) && need && noBurden && stricter
--@ 20760|收到能源部申请通知也能触发评估，三项认定齐备才须请求维持州要求|未判能源部裁定，第二段历史标准另计
theorem petitionConditional : petitionDuty false true true true true ∧
    ¬petitionDuty true false true true false := by decide

def rentScope (belowMarket ancillary publiclyOwned subsidized federal mobile : Bool) :=
  (belowMarket || ancillary) && !(publiclyOwned || subsidized || federal || mobile)
def rentException (accepted adjunct afterInitial voluntary freeDecline generalFunds : Bool)
    (units market controlled compensation : Nat) :=
  accepted && !adjunct && (!afterInitial || (voluntary && freeDecline)) && generalFunds &&
    decide (10 ≤ units ∧ market ≤ 400 ∧ controlled < market ∧ compensation = market - controlled)
--@ 24965 24966|公有或补贴等排除优先，私人十户业主市租400美元单元的例外仍需差额补偿与自愿条件|适用条例后六个月以首次采用为锚，限低于市租单位，金额整美元
theorem rentBoundary :
    ¬rentScope true true false true false false ∧
    rentException true false true true true true 10 400 350 50 ∧
    ¬rentException true false true true true true 10 401 350 51 ∧
    ¬rentException true false true false true true 10 400 350 50 := by decide
--@ 24966|例外成立必有受控租金加市普通基金补偿恰等于市租|只证明所定单位必要条件
theorem reimbursement (a b c d e f : Bool) (n m r x : Nat)
    (h : rentException a b c d e f n m r x = true) : r+x=m := by
  simp [rentException] at h
  omega

def drawFromSinking (balance debt transfer : Nat) := decide (debt + transfer ≤ balance)
def endReserve (sinking project debtAnticipated costsAnticipated : Nat) :=
  decide (debtAnticipated ≤ sinking ∧ costsAnticipated ≤ project)
--@ 24970|偿债账户足供当年义务才可按本项调出，停止预留另须足供两个账户预计责任|限已选留税增额，按两账户分别覆盖读法，不处理余款返还竞合
theorem priorityDifferent :
    drawFromSinking 110 100 10 ∧ ¬drawFromSinking 110 100 11 ∧
    ¬endReserve 110 90 100 100 := by decide

def revokeStarter (municipalFault zoningFault reduced fiveElapsed permitWithin heard writtenWaiver : Bool) :=
  (municipalFault || zoningFault || reduced || (fiveElapsed && !permitWithin)) &&
    (heard || writtenWaiver)
--@ 25040|审批五年内无许可可构成撤销事由，仍需听证或地方书面放弃|只判可撤销，不使地方条例失效，实际撤销后返款另审
theorem starterWaiver :
    ¬revokeStarter false false false true false false false ∧
    revokeStarter false false false true false false true ∧
    ¬revokeStarter false false false true true true true := by decide

def charter (failed priorResubmission : Bool) (yes voters signatures registered : Nat) :=
  failed && !priorResubmission && decide (35*voters ≤ 100*yes ∧ registered ≤ 10*signatures)
--@ 25519|未获批宪章35%按该问题投票者，联署10%按登记者，错误分母可逆转结论|合法选举正分母，以达到联署比例读，最迟原提交后第二年内常规选举再提一次
theorem charterBases : charter true false 35 100 20 200 ∧
    ¬charter true false 35 100 10 200 ∧ ¬charter true true 35 100 20 200 := by decide

def committeeFiled (ward threeOffices cityChair finance : Bool) (days : Nat) :=
  threeOffices && (!ward || cityChair) && finance && decide (days ≤ 10)
--@ 26104|组织后十日内共同三处及选举财务机关报备外，市内选区还须向市委主席交副本|仅首次名单及职员地址合规，财政负责人书面接受另判
theorem wardExtra : committeeFiled false true false true 10 ∧
    ¬committeeFiled true true false true 10 ∧ committeeFiled true true true true 10 := by decide

def emergencyRelease (medical treating requested emergency precludes access ended : Bool) :=
  let allowed := medical && treating && requested && emergency && precludes
  (allowed, allowed && access && ended)
--@ 26656|医疗资料急症阻却同意且治疗医师请求时可取，实际取用后急症结束须通知|限c的急症单独路径，不把不适用等同其他法源均禁止
theorem emergencyNotice :
    emergencyRelease true true true true true true false = (true,false) ∧
    emergencyRelease true true true true true true true = (true,true) ∧
    emergencyRelease true true true true false true true = (false,false) := by decide

def durationBar (ministryEnded society episcopal vestry : Bool) :=
  ministryEnded && !(society || (episcopal && vestry))
--@ 26746|牧职终止后土地让与存续受限，圣公会牧师可另凭堂区理事会同意排除|限承继持地，该例外不证明其他有效条件
theorem vestryAlternative : durationBar true false false true ∧
    ¬durationBar true false true true ∧ ¬durationBar true true false false := by decide

def assessment (cost total parcel : Nat) :=
  if total ≤ cost then (parcel,1) else (cost * parcel,total)
--@ 27527|超成本时按比例缩减的两个地块分子之和恰足成本乘共同分母|权利已立且两地块涵盖全部，精确分数未作货币舍入
theorem proportionalConserves (cost a b : Nat) (high : cost < a+b) :
    (assessment cost (a+b) a).1 + (assessment cost (a+b) b).1 = cost * (a+b) := by
  simp [assessment,Nat.not_le.mpr high,Nat.mul_add]
--@ 27527|成本一单位两等额受益地块不能既均分整数又总和守恒|离散单位假设，法条未给舍入方法
theorem noIntegerSplit (a b : Nat) (equal : a = b) : a+b ≠ 1 := by omega

def encroach (written persists residential : Bool) (elapsed : Nat) :=
  let due := written && persists && decide (14 < elapsed)
  (due, due && !residential)
--@ 27555|书面通知14日未清除后住宅建筑排除移往养护区路径，不当然排除移回邻地|按住宅例外修饰第二路径，未判断销毁
theorem residencePaths :
    encroach true true true 15 = (true,false) ∧ encroach true true false 15 = (true,true) ∧
    encroach true true false 14 = (false,false) := by decide

def appointedRoles (labor others remaining : Nat) :=
  decide (labor = 2 ∧ others = 6 ∧ labor + others + remaining = 11)
--@ 28153|若八个指定代表席位分别占用，则州长十一任命席位尚余三个|六个单席类别加两个劳方席位，未证明兼任被禁止
theorem unspecifiedSeats (a b c : Nat) (h : appointedRoles a b c = true) : c = 3 := by
  simp [appointedRoles] at h
  omega

def watershedPlan (elapsedYears : Nat) (heard forester advisory forestry yieldEnhance recreation : Bool) :=
  decide (elapsedYears ≤ 5) && heard && forester && advisory && forestry && yieldEnhance && recreation
--@ 28505|每五年至少一次的流域管理规划即使听证完备仍需专业林务与咨询委员会参与|周年取样，三项最低内容齐备，未审林业活动另法
theorem adviserRequired :
    watershedPlan 5 true true true true true true ∧
    ¬watershedPlan 5 true true false true true true ∧
    ¬watershedPlan 6 true true true true true true := by decide

def interest (otherLaw agreed written : Bool) (basisPoints : Nat) :=
  (!otherLaw && !agreed, decide (600 < basisPoints) && !written)
--@ 30014|无异率法律时口头异率约定可排除默认年息6%而超过6%的诉讼追偿仍缺书面条件|只比较默认与书面门槛，排除第140章特别情形及其他上限
theorem oralAgreement :
    interest false true false 700 = (false,true) ∧
    interest false true true 700 = (false,false) ∧ interest false false false 600 = (true,false) := by decide

def securitiesReview (aggrieved finalDecision adjudicatory commenced ordered : Bool) :=
  let right := aggrieved && finalDecision && adjudicatory
  (right, right && commenced && ordered)
--@ 30211|受不利终局裁决者可申请司法审查，启动本身无停止执行效果|仅本节程序及法院特别命令
theorem noAutomaticStay : securitiesReview true true true true false = (true,false) ∧
    securitiesReview true true true true true = (true,true) := by decide

def bid (owned issued : Nat) (recent timelyPublic fairPrivate : Bool) :=
  let trigger := decide (5 * issued ≤ 100 * owned) && recent
  (trigger && (!timelyPublic || !fairPrivate), trigger && !(timelyPublic || fairPrivate))
--@ 30224|同类权益合计达5%且一年内有购买时，仅及时公告会使两种披露逻辑分歧|按任一失败或两种均失败对照，时限依购买前与法生效后第30日较晚者外定，效力未审
theorem bidReadings : bid 5 100 true true false = (true,false) ∧
    bid 4 100 true false false = (false,false) ∧ bid 5 100 false false false = (false,false) := by decide
--@ 30224|在持股及购买前提下，两读法差异当且仅当两披露事实相异|输入分别为及时公告与公平充分有效披露
theorem bidExactly (a b : Bool) :
    (bid 5 100 true a b).1 ≠ (bid 5 100 true a b).2 ↔ a ≠ b := by
  cases a <;> cases b <;> decide

def franchise (periodic goodCause equalTerms noticeFutureNonviability : Bool) :=
  (periodic && !goodCause && !equalTerms,noticeFutureNonviability)
--@ 30475|定期续约有正当理由可区别条款，未来市场不可行通知仍不可执行|仅制造或分销商届期续约与此类通知
theorem independentNotice :
    franchise true true false true = (false,true) ∧
    franchise true false false false = (true,false) := by decide

def denialAward (owner authorizedFacility coveredDenial : Bool) (harm : Nat) :=
  if (owner || authorizedFacility) && coveredDenial then some (max 10000 (3 * harm)) else none
def ordinaryCure (received cured : Nat) (compliantNotice : Bool) :=
  compliantNotice && decide (received ≤ cured ∧ cured ≤ received + 30)
--@ 30545|特定机械资料拒绝访问可绕过普通补救程序，按每次三倍或一万取高，普通补救从收悉计|限第2节d1或f已认定违反，整数美元，实际可执行性及其他争议另审
theorem repairRoutes :
    denialAward false true true 3333 = some 10000 ∧
    denialAward true false true 3334 = some 10002 ∧
    denialAward false false true 8000 = none ∧ ordinaryCure 10 40 true ∧ ¬ordinaryCure 10 41 true := by decide
--@ 30545|两次独立拒绝逐次取高不低于合并后取高，零损失也会出现严格差距|仅比较e计量，损失额非负且可相加
theorem splitAwards (a b : Nat) :
    max 10000 (3*(a+b)) ≤ max 10000 (3*a) + max 10000 (3*b) ∧
    max 10000 (3*0) < (max 10000 (3*0) + max 10000 (3*0) : Nat) := by omega

def defenses (goodFaith requested refusal usSender signedNamedGuarantee exportMarked
    purchaserSpec usLaw destinationLaw : Bool) :=
  (goodFaith && !(requested && refusal),
   goodFaith && usSender && signedNamedGuarantee,
   exportMarked && purchaserSpec && (usLaw || destinationLaw))
def sanction94B (repeatOffense excluded : Bool) (fine jail : Option Nat) :=
  !excluded && (fine.isSome || jail.isSome) &&
    fine.all (fun f => if repeatOffense then decide (600 ≤ f ∧ f ≤ 3000) else decide (100 ≤ f ∧ f ≤ 500)) &&
    jail.all (fun j => decide (0 < j ∧ j ≤ if repeatOffense then 1 else 90))
--@ 31076|第3节c善意例外可因合法索取遭拒而失，d具名保证与a出口标签是另两条独立路径|依次为c、d、a且只取实际分项，索取主体资料及保证内容满足原文，出口已核
theorem separateDefenses :
    defenses true true true true true true true false true = (false,true,true) ∧
    defenses true false false false false false true true false = (true,false,false) := by decide
--@ 31076|初犯可罚款与90日监禁并处，后犯600美元起并可一年监禁，有例外则阻断|先认定第3节违反，初犯以日后犯整年取样，不折算一年日数
theorem alternativePunishment :
    sanction94B false false (some 500) (some 90) ∧
    ¬sanction94B true false (some 500) none ∧
    sanction94B true false (some 600) (some 1) ∧
    ¬sanction94B true true (some 600) (some 1) := by decide

def programGate (physician hazard asthmaSevere unresponsive severeEffects writtenInformed
    possibleBenefit guidelines : Bool) :=
  physician && (hazard || asthmaSevere) && (unresponsive || severeEffects) &&
    writtenInformed && possibleBenefit && guidelines
--@ 31171 31172 31173|研究计划按累计读法仅医师认为可能有益不足，仍须第2节所列条件、书面知情同意及指南|持证医师须就列举事实认证，生命或视力风险及哮喘路径外定，非医疗建议
theorem integratedApproval :
    ¬programGate true false false true true true true true ∧
    ¬programGate true true false false true false true true ∧
    programGate true false true true false true true true := by decide

def escrowPercent (knowing : Bool) (days : Nat) :=
  if knowing then min 300 (15 * days) else min 100 (5 * days)
--@ 31175|同一未缴基数下明知与普通违约两档每日上限同时在20日触顶且最高比例恒三倍|限第2节b4法院可处罚上限，明知档作特别档不叠加
theorem escrowRatio (d : Nat) :
    escrowPercent true d = 3 * escrowPercent false d ∧
    (escrowPercent true d = 300 ↔ 20 ≤ d) := by
  simp [escrowPercent]
  omega

def feeRevision (date : Nat) (establishedClass costsAndNeutral : Bool) :=
  (decide (20260419 ≤ date) && establishedClass && costsAndNeutral,
   decide (20260419 ≤ date))
--@ 31218|2026年4月19日起按已设类别差异收费的明示路径与新增参与促进规章义务同时出现|第一位仅新明示路径，第二位末段应当制定规章，不倒推旧法禁止或误作已出台
theorem amendmentCutover :
    feeRevision 20260418 true true = (false,false) ∧
    feeRevision 20260419 false true = (false,true) ∧
    feeRevision 20260419 true true = (true,true) := by decide

def stoneMeasure (caratNumerator denominator milligrams : Nat) :=
  decide (0 < denominator ∧ denominator * milligrams = 200 * caratNumerator)
--@ 31317|一般准用公制不排除宝石克拉专门换算，半克拉须为100毫克|整数毫克与正分母有理克拉，不推定合同整体无效
theorem halfCarat (m : Nat) : stoneMeasure 1 2 m = true ↔ m = 100 := by
  simp [stoneMeasure]
  omega

def wicTarget (eligible served : Nat) := decide (served ≤ eligible ∧ 17 * eligible ≤ 20 * served)
def wicExact (eligible served : Nat) := decide (17 * eligible = 20 * served)
--@ 32037|把全体按法定85%目标下限理解时最少服务人数为17N除以20向上取整|按联邦合资格人数整体计算，含1994年意图句，四舍五入规则未明
theorem wicMinimum (n s : Nat) :
    wicTarget n s = true ↔ (17*n + 19)/20 ≤ s ∧ s ≤ n := by
  simp [wicTarget]
  omega
--@ 32037|若精确限定85%则可取整人数当且仅当联邦合资格总人数为20倍数|精确值读法压力测试，不据此允许排斥个体
theorem wicDivisibility (n : Nat) :
    (∃ s : Nat, wicExact n s = true) ↔ n % 20 = 0 := by
  constructor
  · rintro ⟨s,h⟩
    simp [wicExact] at h
    omega
  · intro h
    refine ⟨(17*n)/20, ?_⟩
    simp [wicExact]
    omega
--@ 32037|若将85%改按每地区分别上取整，两个各十人地区所需18人高于合计口径17人|仅演示拆分影响，不主张另有地区比例义务
theorem wicSplit :
    wicTarget 20 17 ∧ ¬wicTarget 10 8 ∧ wicTarget 10 9 ∧ (17 < 9+9 : Prop) := by decide

end Public26
#print axioms Public26.payrollCounter
#print axioms Public26.payrollPrefix
#print axioms Public26.fullBoardCollision
#print axioms Public26.distinctResolutionPaths
#print axioms Public26.noticeAloneInsufficient
#print axioms Public26.exactRatioImpossible
#print axioms Public26.floorRatioExact
#print axioms Public26.commonPublicCap
#print axioms Public26.consumerReadings
#print axioms Public26.narrowerTerms
#print axioms Public26.selectedGap
#print axioms Public26.nominationShort
#print axioms Public26.quorumLocal
#print axioms Public26.damBoundary
#print axioms Public26.oneRequest
#print axioms Public26.thresholdPaths
#print axioms Public26.frivolityAlone
#print axioms Public26.riskBoundary
#print axioms Public26.escortDifference
#print axioms Public26.supportAlternatives
#print axioms Public26.fridgeBoundary
#print axioms Public26.petitionConditional
#print axioms Public26.rentBoundary
#print axioms Public26.reimbursement
#print axioms Public26.priorityDifferent
#print axioms Public26.starterWaiver
#print axioms Public26.charterBases
#print axioms Public26.wardExtra
#print axioms Public26.emergencyNotice
#print axioms Public26.vestryAlternative
#print axioms Public26.proportionalConserves
#print axioms Public26.noIntegerSplit
#print axioms Public26.residencePaths
#print axioms Public26.unspecifiedSeats
#print axioms Public26.adviserRequired
#print axioms Public26.oralAgreement
#print axioms Public26.noAutomaticStay
#print axioms Public26.bidReadings
#print axioms Public26.bidExactly
#print axioms Public26.independentNotice
#print axioms Public26.repairRoutes
#print axioms Public26.splitAwards
#print axioms Public26.separateDefenses
#print axioms Public26.alternativePunishment
#print axioms Public26.integratedApproval
#print axioms Public26.escrowRatio
#print axioms Public26.amendmentCutover
#print axioms Public26.halfCarat
#print axioms Public26.wicMinimum
#print axioms Public26.wicDivisibility
#print axioms Public26.wicSplit
