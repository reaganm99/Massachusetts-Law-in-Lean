import Std
namespace MA.Education50.Equality
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter69/Section1D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71/Section1C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter71B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section12B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter76/Section9

-- Equal access, effective dates and distinct procedural safeguards
def refusal (written disciplineRelevant disciplineComplete : Bool) : Bool :=
  written && (!disciplineRelevant || disciplineComplete)
def postFive (date : Nat) : Bool := decide (20250805 ≤ date)
def listed (date : Nat) (oldGround newGround : Bool) : Bool :=
  oldGround || (postFive date && newGround)
def direct (date : Nat) (covered prior illicit : Bool) : Bool :=
  covered && listed date prior illicit

--@ 27372 | 2025年8月5日新增移民或公民身份和残障，前后两版特定排除恰在仅有新增原因时分叉 | 单独比较本节清单，既有原因与新增原因均要求因果，日期为有效公历
theorem newGrounds (covered old new : Bool) :
    direct 20250804 covered old new ≠ direct 20250805 covered old new ↔
    covered = true ∧ old = false ∧ new = true := by
  cases covered <;> cases old <;> cases new <;> decide
--@ 27122 27372 | 具备事先书面批准且已守适用处分程序仍不能排除残障原因的入学歧视 | 仅比较必要条件，预设两节范围均成立，未假设机关实会批准歧视
theorem approvalNoDefense :
    refusal true true true = true ∧ direct 20250805 true false true = true ∧
    refusal true true false = false ∧ refusal false false true = false := by decide

def misconductGate (student parent permanent misconduct : Bool) : Bool :=
  !(permanent && misconduct) || (student && parent)
--@ 27361 27122 | 以不当行为为由永久排除时，给学生及监护人听取机会不替代事先书面许可 | 限学校委员会排除，parent含父母或监护人，不包括法院另行变更安置
theorem opportunity :
    misconductGate true true true true = true ∧ refusal false true true = false ∧
    misconductGate true false true true = false ∧ misconductGate true false false true = true := by decide

def requestBy (age : Nat) (student responsible : Bool) : Bool :=
  if 18 ≤ age then student else responsible
--@ 27360 27372 | 申请书面理由的主体在十八岁切换，但申请主体变化不改变新版禁止歧视的清单 | 预设被拒入学，responsible限父母监护人或照管人，未推导侵权赔偿
theorem requester :
    requestBy 17 false true = true ∧ requestBy 18 false true = false ∧
    requestBy 18 true false = true ∧ direct 20250805 true true false = true := by decide

def scope (age : Nat) (diploma : Bool) : Bool := decide (3 ≤ age ∧ age ≤ 21) && !diploma
def eligible (age : Nat) (diploma impairment unable requiredRelated requiredSpecial : Bool) : Bool :=
  scope age diploma && impairment && unable && (requiredRelated || requiredSpecial)
--@ 27106 27122 | 需相关服务以进入普通课程者可仅因该服务满足服务门槛，二十二岁或已有同等学历不再满足本章学龄定义 | 其他法定障碍及不能进展条件分别认定，服务判定经本章程序
theorem ageBoundary :
    eligible 3 false true true true false = true ∧ eligible 21 false true true true false = true ∧
    eligible 22 false true true true false = false ∧ eligible 21 true true true true false = false := by decide

def testUse (approved exclusiveSelection : Bool) : Bool := approved && !exclusiveSelection
def barredBasis (onlyConduct onlyStateFailure : Bool) : Bool := onlyConduct || onlyStateFailure
--@ 27106 27130 27122 | 即使测验经认可，也不能单凭所列测验选择转介，州考单独未过也不产生强制转介或残障认定 | 只测禁止性依据，未据此禁止独立事实支持的转介
theorem examAlone :
    testUse true true = false ∧ barredBasis false true = true ∧
    barredBasis true false = true ∧ testUse true false = true := by decide

def learner (cannotSpeak otherNative cannotPerform : Bool) : Bool :=
  (cannotSpeak || otherNative) && cannotPerform
def altLearner (cannotSpeak otherNative cannotPerform : Bool) : Bool :=
  cannotSpeak || (otherNative && cannotPerform)
--@ 27096 27122 | 英语学习者定义中课堂能力条件的两个修饰范围仅在不能说英语但可完成英语课堂工作时异判 | 仅逻辑敏感性，主读法将能力门槛用于两支，不断言存在该个案
theorem syntaxRule (s n w : Bool) :
    learner s n w ≠ altLearner s n w ↔ s = true ∧ w = false := by
  cases s <;> cases n <;> cases w <;> decide

def participant (expert attended team guardian : Bool) (submitted meeting : Nat) : Bool :=
  expert && (attended || (team && guardian && decide (submitted < meeting)))
--@ 27122 27096 | 新增英语学习者个别化教育计划参会要求允许合资格者事前同时向团队和家长提交书面意见，恰在会议时不足 | 取一人集齐三项专业条件，guardian含法定收件人，会议及提交时间为精确时刻
theorem absentExpert (t m : Nat) :
    participant true false true true t m = true ↔ t < m := by simp [participant]
--@ 27122 27096 | 事前仅给团队、或写信者不具资格均不足，合资格到场是另一途径 | 限2025年8月5日起的特别参与分支，未判断会议其他要求
theorem bothRecipients :
    learner false true true = true ∧
    participant true false true false 1 2 = false ∧
    participant false false true true 1 2 = false ∧
    participant true true false false 2 2 = true := by decide

def evaluation (date : Nat) (el considered home bestFormat : Bool) : Bool :=
  !(postFive date && el) || (considered && home && bestFormat)
--@ 27122 27096 27372 | 2025同日两项修法的覆盖并不同，英语评估要求能独立于身份歧视发生 | 英语能力已考虑但评估未以学生主要语言提供施测，不以家庭通知语言代替，未判断旧法其他义务
theorem differentReach :
    evaluation 20250804 (learner false true true) true false true = true ∧
    evaluation 20250805 (learner false true true) true false true = false ∧
    direct 20250805 true false false = false := by decide

def sequence (notice evaluated : Nat) : Prop :=
  0 < notice ∧ notice ≤ 5 ∧ notice < evaluated ∧ evaluated ≤ notice + 30
--@ 27122 | 若转介后通知与通知后评估分别要求至少隔一天，存在可行通知的评估日恰为第二至三十五日 | 压力测试，外给同种日序，忽略其他同意和暂停规则，不宣称法定最短期
theorem evaluationWindow (e : Nat) :
    (∃ n, sequence n e) ↔ 2 ≤ e ∧ e ≤ 35 := by
  constructor
  · rintro ⟨n,h⟩; unfold sequence at h; omega
  · intro h
    refine ⟨min 5 (e-1),?_⟩
    unfold sequence
    omega

def initial (covered pattern substantial : Bool) : Bool := covered && pattern && substantial
def orderPlan (flag justified : Bool) : Bool := flag && !justified
def residentRoute (resident flag : Bool) (years : Nat) : Bool :=
  resident && flag && decide (2 ≤ years)
--@ 27129 27372 | 经济地位可引发特教分布初步否认程序却未在公校直接歧视清单明列，残障一项则反向 | 只按两节明列维度，不以统计差异证明直接歧视或代替显著性认定
theorem differentLists :
    initial true true true = true ∧ direct 20250805 true false false = false ∧
    initial false true true = false ∧ direct 20250805 true false true = true := by decide

--@ 27129 | 机关经听证未获必要性说明即可要求下一学年计划，居民独立诉权还需连续两年未消除 | 初步否认持续成立，年数为连续完整年，未将可起诉等同于胜诉
theorem residentDelay :
    orderPlan true false = true ∧ residentRoute true true 1 = false ∧
    residentRoute true true 2 = true ∧ residentRoute false true 2 = false ∧
    orderPlan true true = false := by decide

def eligiblePlan (notice failure inadequatePlan inadequateImplementation : Bool) : Bool :=
  notice && failure && (inadequatePlan || inadequateImplementation)
--@ 27129 | 计划不足或执行不足均可支持机关请求总检察长，首次显著失衡本身不足 | 已经宣告并责令提交计划，两个不足均由机关判断，非自动救济
theorem separateFailures :
    eligiblePlan true true false false = false ∧ eligiblePlan true true true false = true ∧
    eligiblePlan true true false true = true := by decide


-- Residence, other-town tuition and attendance
def hostMay (temporaryForSchool hostAuthorizes : Bool) : Bool := temporaryForSchool && hostAuthorizes
def publicRoute (sendingConsent otherPublic terms : Bool) : Bool := sendingConsent && otherPublic && terms
def parentClaim (approved sendingPays : Bool) (rate schoolAverage waiver : Nat) : Nat :=
  if approved && !sendingPays then min rate schoolAverage - waiver else 0
--@ 27372 27373 27349 27346 | 跨镇上学获准与家长付费可分开，原居地依第十二节负担时第六节家长途径归零 | 暂住纯为就学，假定两委员会已确定条件并实际适用受纳公校，未排除其他经费法
theorem shift (rate avg waiver : Nat) :
    parentClaim (hostMay true true) (publicRoute true true true) rate avg waiver = 0 ∧
    parentClaim (hostMay true true) (publicRoute false true true) rate avg waiver =
      min rate avg - waiver := by simp [parentClaim, hostMay, publicRoute]
--@ 27373 | 无第十二节付款时，减免后家长可追学费为正恰须减免额同时低于常规费率和同校生均费用 | 同一就读期间同货币单位，减免超额按全部免收处理，追索仍属裁量
theorem waiverEdge (rate avg w : Nat) :
    0 < parentClaim true false rate avg w ↔ w < rate ∧ w < avg := by
  simp [parentClaim]; omega

def substituted (daysMet approvedOtherTown experimental preapprovedInstruction : Bool) : Bool :=
  (daysMet && approvedOtherTown) || experimental || preapprovedInstruction
def transferCard (covered leaves intrastate : Bool) : Bool := covered && leaves && intrastate
--@ 27353 27346 27349 | 经准跨镇足日就学本身不触发迁居转学卡，因跨镇迁居离校则须交卡并即送副本 | 第一节儿童，leaves限因迁居离开原教育机构，未据外地上学推定迁居
theorem transfer :
    substituted true (publicRoute true true true) false false = true ∧
    transferCard true false true = false ∧ transferCard true true true = true ∧
    substituted false (publicRoute true true true) false false = false := by decide

def regional (affirmative members : Nat) : Bool :=
  decide (0 < members ∧ affirmative ≤ members ∧ 2 * members ≤ 3 * affirmative)
def telephone (accepted absent knownAtCutoff : Bool) : Bool := accepted && absent && !knownAtCutoff
def generalNotice (absent notifiedInThree : Bool) : Bool := absent && !notifiedInThree
--@ 27364 27365 | 区域六成员中四地多数赞成触发电话方案，三地不够，未采纳仍须有一般方案 | 每地多数通过单计，已过指定时点且家长已提供号码，三日是否来报单独核
theorem baseline :
    telephone (regional 4 6) true false = true ∧ telephone (regional 3 6) true false = false ∧
    generalNotice true false = true ∧ generalNotice true true = false := by decide
--@ 27364 27365 | 已采纳且缺席时，指定时点后但三日内来报正是电话已触发而三日分支未触发的情形 | 以两时点收讯事实为准，不要求指定时点等同第三日
theorem lateCall (early byThree : Bool) :
    (telephone true true early = true ∧ generalNotice true byThree = false) ↔
    early = false ∧ byThree = true := by cases early <;> cases byThree <;> decide

def cumulative (doublePeriods fullDays : Nat) : Bool := decide (5 ≤ doublePeriods ∨ 5 ≤ fullDays)
def seekMeeting (unexcused : Nat) : Bool := decide (5 ≤ unexcused)
--@ 27365 | 五个各漏至少两节的日期可触发政策，四个此类日与四个整日不能直接相加 | 同学年无正当理由，分列已去重日期，两类可重叠，面谈次数定义单独输入
theorem individualCounts (p f : Nat) :
    cumulative p f = false ↔ p ≤ 4 ∧ f ≤ 4 := by simp [cumulative]; omega
--@ 27365 27366 | 五整日缺课即须通知并合理努力面谈，仍达不到第二节七日投诉数字 | 限同学年同六个月内整日无故缺席，等值十个半日，未决其他责任
theorem fiveDays :
    cumulative 0 5 = true ∧ seekMeeting 5 = true ∧ 5 < 7 ∧ 2 * 5 < 14 := by decide

def mayExcuse (necessary authorized : Bool) (half : Nat) : Bool :=
  necessary && authorized && decide (half ≤ 14)
def threshold (complaint : Bool) (total excused : Nat) : Bool :=
  complaint && decide (14 ≤ total - excused)
--@ 27346 27366 | 六个月半日计数中一般必要缺席可准上限和未经准假时投诉门槛仅在十四相接 | 仅其他必要原因分支，实际准假从未履行出勤义务数扣除，未判抗辩
theorem touch (h : Nat) :
    (mayExcuse true true h = true ∧ threshold true h 0 = true) ↔ h = 14 := by
  simp [mayExcuse, threshold]; omega
--@ 27346 27366 | 十四个半日中有真实准假便达不到该投诉门槛，只有批准权限不等于已经准假 | 仅半日计数，投诉已提交，控制人对剩余缺席均未履行法定义务
theorem actuallyExcused (e : Nat) : threshold true 14 e = true ↔ e = 0 := by
  simp [threshold]; omega

def separate (inScope impractical privateDuringTerm monthFailure complaint : Bool) : Bool :=
  inScope && !impractical && !privateDuringTerm && monthFailure && complaint
--@ 27369 27366 | 听障专条按一月未履行另计，获准学期私人教学或其他条件导致不宜就学时不进入该分支 | 年龄与身份已核，未设月等于固定日数，未将普通出勤投诉等同专条
theorem monthRule :
    separate true false false true true = true ∧ separate true false true true true = false ∧
    separate true true false true true = false ∧ separate true false false false true = false ∧
    threshold true 14 0 = true := by decide

def induce (actual attempt : Bool) : Bool := actual || attempt
def inquireNumeric (sec : Nat) : Bool := decide (sec = 1 ∨ sec = 2 ∨ (4 ≤ sec ∧ sec ≤ 11) ∨ sec = 15)
--@ 27371 27367 27366 | 诱使未成年人违法缺课即使仅未遂也在第四节调查范围，控制人第二节的日数门槛不移植 | 仅本章明列整数节号，未评价插号、雇用窝藏、刑事罪责或处罚
theorem attemptOnly :
    induce false true = true ∧ inquireNumeric 4 = true ∧ threshold true 0 0 = false ∧
    inquireNumeric 2 = true ∧ inquireNumeric 12 = false := by decide

def leaving (graduate completed excused : Bool) (run : Nat) : Bool :=
  !graduate && !completed && !excused && decide (10 ≤ run)
def exitNotice (both english practical primary : Bool) (lag choices : Nat) : Bool :=
  both && english && (!practical || primary) && decide (lag ≤ 5 ∧ 2 ≤ choices)
--@ 27362 27365 | 五个无故旷课整日足以触发一般通知，十个连续缺席的离校程序另有豁免 | 限高中未毕业，连续段从首次缺席起计，不得据此认定已永久离校
theorem noDropout :
    cumulative 0 5 = true ∧ leaving false false false 5 = false ∧
    leaving false false false 10 = true ∧ leaving false false true 10 = false ∧
    leaving false true false 10 = false := by decide
--@ 27362 | 十连缺后第五日同时通知学生与家长并提供两档时间仍可能因可行而漏主语言不合要求 | 其他联系与共同定期要求已满足，英语恒需，主语言不同于英语
theorem languages (feasible included : Bool) :
    exitNotice true true feasible included 5 2 = false ↔ feasible = true ∧ included = false := by
  cases feasible <;> cases included <;> decide

def schedule (requested : Bool) (notice delay extension : Nat) : Prop :=
  notice ≤ 5 ∧ extension ≤ 14 ∧ (extension = 0 ∨ requested = true) ∧
  0 < delay ∧ delay ≤ 10 + extension
--@ 27362 | 十连缺后至面谈的二段窗口按单次展期读法最晚十五日或二十九日 | 允许同日发函，面谈至少次日，应请求可延不超过十四日且获准，未断言可反复延长
theorem lastDay (req : Bool) (n d e : Nat) (h : schedule req n d e) :
    n + d ≤ if req then 29 else 15 := by
  unfold schedule at h; cases req <;> simp at * <;> omega
--@ 27362 | 家长请求且批准一次十四日展期可触及二十九日，缺请求或第六日才发函均不能套用 | 仅时段，不替代面谈团队和善意纳入家长义务
theorem endpoints :
    schedule true 5 24 14 ∧ ¬schedule false 5 24 14 ∧ ¬schedule true 6 23 14 := by
  unfold schedule; decide

-- Participation and later habilitation are different rights.
def trial (minimumAttempts portfolios : Nat) : Bool :=
  decide (3 ≤ minimumAttempts ∨ 2 ≤ portfolios)
def ceremonies (covered completing passing standing : Bool)
    (priorAbs priorExcused fewest portfolios : Nat) : Bool :=
  covered && completing && !passing && standing &&
  decide (priorAbs - priorExcused ≤ 9) && trial fewest portfolios
--@ 27118 27106 | 180日学年中第十二年级前一年计入缺席至多九日与出勤至少百分之九十五等值 | 特教学龄残障儿童，按法条不计缺席全扣回，以固定180为分母
theorem attendanceExact (a e : Nat) (h : e ≤ a) (_h' : a ≤ 180) :
    (a - e ≤ 9) ↔ 95 * 180 ≤ 100 * (180 - (a-e)) := by omega
--@ 27118 | 三次按未通过科目逐科核，不能把强科次数移给弱科，两套替代作品集可独立满足 | 有两个未达科目，假定所有次数和作品集都符合本节种类
theorem weakSubject :
    trial (min 4 2) 1 = false ∧ trial (min 3 3) 1 = true ∧ trial (min 4 2) 2 = true := by decide
def degreeGate (certified completed extra : Bool) : Bool := certified && completed && extra
--@ 27118 26767 27106 | 未完成经认证课程但有两份替代作品集且符合其他条件者可参加典礼，仍未通过毕业能力条件 | 固定版第69章第1D节，以2023州考内容关联课程与额外领域为准，未处理替代认定
theorem ceremonyOnly :
    let cd := degreeGate true false true
    let pupil := eligible 18 false true true false true
    ceremonies pupil true cd true 10 1 2 2 = true ∧ cd = false ∧
    ceremonies pupil true cd true 10 0 2 2 = false ∧ pupil = true := by decide

def productive (hours : Nat) (cash kind excluded : Bool) : Bool :=
  decide (20 ≤ hours) && (cash || kind) && !excluded
def longTerm (death : Bool) (months : Nat) : Bool := death || decide (12 ≤ months)
def transitional (long medical unable barredPrevious : Bool) : Bool :=
  long && medical && unable && barredPrevious
--@ 27111 27113 | 成人衔接定义下每周二十小时的实物报酬可计入实质劳动，但受支持工作除外 | 按一项工作计，排除法定各类辅助劳动，是否有劳动能力另核
theorem kindPay :
    productive 19 false true false = false ∧ productive 20 false true false = true ∧
    productive 20 true true true = false := by decide
--@ 27106 27111 27113 | 学校残障身份不推出成人衔接定义，非预期致死且仅十一月的障碍即使满足其他项仍不过关 | 成人工作限制综合年龄教育经历，既往工作条件含无既往工作，未判个案
theorem twoDefinitions :
    eligible 20 false true true true false = true ∧
    transitional (longTerm false 11) true true true = false ∧
    transitional (longTerm false 12) true true true = true := by decide

def preNotice (age22 graduation sent : Nat) : Prop := sent + 24 ≤ min age22 graduation
def planDue (age22 graduation filed : Nat) : Prop := filed + 6 ≤ min age22 graduation
def horizon (age22 graduation now : Nat) : Prop := min age22 graduation ≤ now + 24
--@ 27112 27113 27111 | 未来终止时点是毕业和二十二岁较早者，提前至少两年通知与未来两年内委员会审查窗口同日成立只能在边界 | 精确整月周年坐标，含两年端点，已获同意，未要求审查与通知同日
theorem onlyJoin (a g n : Nat) :
    (preNotice a g n ∧ horizon a g n) ↔ n + 24 = min a g := by
  unfold preNotice horizon; omega
--@ 27113 | 最迟合法通知和最迟送审相隔十八整月，不能把六个月送审倒推成两年通知 | 仅两个最迟时点差，实际办理间隔可异，毕业时点已知
theorem lead (a g n f : Nat) (h : n + 24 = min a g) (k : f + 6 = min a g) :
    f = n + 18 ∧ planDue a g f ∧ ¬preNotice a g f := by
  unfold planDue preNotice; omega
def deliver (approved funded covered : Bool) (age22 graduation now : Nat) : Bool :=
  approved && funded && covered && decide (min age22 graduation ≤ now)
--@ 27113 27118 27106 | 仅参加不颁证典礼不自动提前毕业时点，仍须等待先到的实际终止事由且有拨款和批准 | 服务触发采用事件完成后时点，covered含成人资格与既往服务，未把所有年满者纳入
theorem noAcceleration :
    ceremonies true true false true 9 0 3 0 = true ∧
    deliver true true true 264 232 220 = false ∧ deliver true true true 264 232 232 = true ∧
    deliver true false true 264 232 232 = false := by decide

def parentPlans (willing objection : Bool) : Bool := willing && !objection
def copyParent (approved legalRecipient : Bool) : Bool := approved && legalRecipient
--@ 27113 | 本人反对家长参与制订并未在本节文字中删去向家长提供批准副本的独立指示 | 仅本节明文，有合法收件人，不处理隐私法冲突
theorem copies :
    parentPlans true true = false ∧ copyParent true true = true ∧ copyParent false true = false := by decide

def fullTimeOnly (number : Nat) (approvedJoint need : Bool) : Bool :=
  !approvedJoint && (decide (4000 ≤ number) || need)
def program (approved : Bool) (operators : Nat) (separateAccount : Bool) : Bool :=
  approved && decide (operators = 1) && separateAccount
--@ 27123 27124 | 联合提供项目的一个代理人和独立账户齐备不替代共同聘任批准，四千人起仍须专任 | 仅判断单独任命专职分支，联合任命自身工时未判
theorem distinctAgreements :
    program true 1 true = true ∧ program true 2 true = false ∧
    fullTimeOnly 4000 false false = true ∧ fullTimeOnly 4000 true false = false ∧
    fullTimeOnly 3999 false false = false ∧ fullTimeOnly 3999 false true = true := by decide
def localWorkshop (districtCount : Nat) (council requested supplied : Bool) : Bool :=
  decide (1 ≤ districtCount) && council && (!requested || supplied)
def stateCurriculum (advisory preparedAndSent : Bool) : Bool := advisory && preparedAndSent
--@ 27133 26895 | 州级咨询委员会协助并向每区交付课程不能替代学区年度本地讲习与应请求供给书面材料 | 课程讲习均涵盖州与联邦权利，advisory包括法定组成，合作方为本地家长委员会
theorem twoOffices :
    stateCurriculum true true = true ∧ localWorkshop 0 true false true = false ∧
    localWorkshop 1 true true false = false ∧ localWorkshop 1 true false false = true := by decide

def directedTransport (covered approved ordered : Bool) : Bool := covered && approved && ordered
def parental (covered approved outside voluntary programAdopted saves : Bool) : Bool :=
  covered && approved && outside && voluntary && programAdopted && saves
--@ 27131 27106 | 同镇经准学校可受命提供每日交通却不属自愿家长接送补偿分支，跨镇还须能证明节约 | 同一居住镇，学生在读，适用周末亦计，未将项目裁量变成必付
theorem transport :
    directedTransport true true true = true ∧ parental true true false true true true = false ∧
    parental true true true true true false = false ∧ parental true true true true true true = true := by decide

def countyDuty (county special : Bool) : Bool := county && special
def sharing (county authorized prompt : Bool) : Bool := county && authorized && prompt
--@ 27109 27106 | 县矫正所中特教供给义务与为及时取得服务而共享数据的许可分立，随意目的不通过 | 仅本节指定机构之间共享，不推导全面披露权或义务
theorem correction :
    countyDuty true (eligible 21 false true true true false) = true ∧
    sharing true true false = false ∧ sharing true false true = false ∧ sharing true true true = true := by decide

def schoolFloor (average transit : Nat) := average - transit
def localShare (comparable payment : Nat) : Prop := comparable ≤ payment
--@ 27110 27107 | 机构教育人均支出达到扣除交通后的州特教平均仍不能保证原学区缴费达到本区同龄平均下限 | 两个不同付款指标，机构学校、学生与原学区均合资格，不将本节套给所有收容机构
theorem distinctFloors (avg bus base : Nat) :
    ¬localShare base (schoolFloor avg bus) ↔ 0 < base ∧ avg < bus + base := by
  unfold localShare schoolFloor; omega

-- Costs are integers in a common unit. Compare exact scaled amounts before any rounding.
def ordinary4 (instruction transport thresholdCost : Nat) : Nat :=
  3 * (instruction + transport - thresholdCost)
def reimb4 (noParentOrGuardian agencyPlacement : Bool) (i t h : Nat) : Nat :=
  if noParentOrGuardian || agencyPlacement then 4 * (i + t - h) else ordinary4 i t h
--@ 27126 | 获准区外交通和教学费用合计越过门槛恰为全额档比普通档多付的条件 | 第五A节第三款拨款充足，四倍精确值，特档指州内无家长监护人或指定机关异地安置
theorem specialRate (i t h : Nat) :
    reimb4 false false i t h < reimb4 true false i t h ↔ h < i + t := by
  simp [reimb4, ordinary4]; omega
--@ 27126 27125 | 原学区依法承担必要交通费，不当然能将区内交通计入计划补偿；符合区外条件时可独立越过门槛 | 数值取2020财年法定基数作公式演算，非该年实付断言，不重复计作教学成本
theorem busDifference :
    ordinary4 45793 0 45793 = 0 ∧ ordinary4 45793 4 45793 = 12 ∧
    reimb4 false true 45793 4 45793 = 16 := by decide

def earliestReview (elapsed : Nat) : Prop := 30 ≤ elapsed
def reportChange (elapsed : Nat) : Prop := elapsed ≤ 30
--@ 27126 | 原文审批不早于提交后三十日，已批教学成本变动通知不晚于变动后三十日，同一经过日数同时满足仅第三十日 | 不混合两个起算事件，审批依原文字面，不补入惯常相反期限
theorem oppositeClocks (n : Nat) :
    earliestReview n ∧ reportChange n ↔ n = 30 := by
  unfold earliestReview reportChange; omega

def risk40 (actual priorSum : Nat) : Nat := 30 * actual - 11 * priorSum
def loan30 (expected priorSum premium priorPremiumSum : Nat) : Nat :=
  30 * (expected + premium) - 11 * (priorSum + priorPremiumSum)
--@ 27127 | 赔付上限乘四十等于三十倍本年费用扣十一倍前三年合计的非负部分，恰在超过三年均额百分之一百一十时为正 | 取教学及私校学费去重，交通不计，未调整或审批
theorem pooledThreshold (actual prev : Nat) :
    0 < risk40 actual prev ↔ 11 * prev < 30 * actual := by
  unfold risk40; omega
--@ 27127 27128 | 不含保费且预测等于实际时，正超额下贷款最高额严格高于风险池可请额 | 两者通分到一百二十倍，基数相同，未假定可重复领取
theorem ceilings (actual prev : Nat) :
    3 * risk40 actual prev < 4 * loan30 actual prev 0 0 ↔ 11 * prev < 30 * actual := by
  unfold risk40 loan30; omega
--@ 27127 27128 | 在相同基准且风险池上限为零时，贷款仍有额度当且仅当当期保费增量跨过三年含保费门槛 | 第五B费用只取明列教学及私校费，第五C另含实付保费，前期同口径
theorem premiumBreak (actual prev p oldP : Nat) (h : risk40 actual prev = 0) :
    0 < loan30 actual prev p oldP ↔ (11 * prev - 30 * actual) + 11 * oldP < 30 * p := by
  unfold risk40 at h; unfold loan30; omega
--@ 27127 27128 | 三年各百、本期一百一十时，本期同额保费若不及历史均保费的一点一倍仍可使贷款无额度 | 差异对照用本期保费一，历史和零或三，不对项目实际存续作结论
theorem premiumHistory :
    risk40 110 300 = 0 ∧ loan30 110 300 1 0 = 30 ∧ loan30 110 300 1 3 = 0 := by decide
def poolJoin (voted inTime : Bool) (years : Nat) := voted && inTime && decide (5 ≤ years)
def loanApply (voted : Bool) := voted
--@ 27127 27128 | 风险池投票须在期且承诺至少五年，贷款申请表决不附该加入期限，五年还款另计 | 限地方或区域学区申请门槛，未假设已获批准
theorem fiveYears :
    poolJoin true true 4 = false ∧ poolJoin true false 5 = false ∧
    poolJoin true true 5 = true ∧ loanApply true = true := by decide

def lateFiscal (monthDay : Nat) : Bool := decide (401 ≤ monthDay ∧ monthDay ≤ 630)
def carry (designated : Bool) (move : Nat) (followingYear : Bool) : Bool :=
  designated && (!followingYear || lateFiscal move)
def former (old revised : Nat) := min old revised
def incoming (old revised : Nat) := revised - old
--@ 27125 | 已核准私立日校或住宿安置迁区时，三月末与四月初的原区续付责任跨年不同 | 假定四月一日至六月三十日两端均含，日期均有效，原区现有安置且单次迁居
theorem april :
    carry true 331 false = true ∧ carry true 331 true = false ∧ carry true 401 true = true ∧
    carry true 630 true = true ∧ carry true 701 true = false := by decide
--@ 27125 | 续付期间经接收区复核引起变动，原区减不增与新区承担增量恰好分摊修正成本 | 单次复核，包含必要交通，结果未依其他项目冲抵，接收区即时监测和通知义务另在
theorem allocation (o r : Nat) :
    former o r + incoming o r = r ∧ former o r ≤ o ∧ (0 < incoming o r ↔ o < r) := by
  unfold former incoming; omega

def school7 (outOfTown care enrolled : Bool) := outOfTown && care && enrolled
def travel9 (placed noFourYear otherwiseEligible : Bool) := placed && noFourYear && otherwiseEligible
--@ 27374 27376 27126 | 儿童家庭部异地寄养且当地无四年高中可接续异地高中途径，特教超额全额档无四年高中要件 | 学校第七节安置与第五A节异区均另证，七十一章第六节外给，未叠加两项金额
theorem twoFunds :
    school7 true true true = true ∧ travel9 true true true = true ∧
    travel9 true false true = false ∧ reimb4 false true 8 2 6 = 16 := by decide
def institutional (qualifying : Bool) (cost cap : Nat) := if qualifying then min cost cap else 0
--@ 27348 27374 | 机构居民原非本区者第十一节直接追偿以第七节年均成本为顶，余款另循第七十章 | 成本已双方或遗嘱检验法院确定，不断言剩余额可重复领取
theorem schoolLimit (cost cap : Nat) :
    institutional true cost cap + (cost - cap) = cost ∧ institutional false cost cap = 0 := by
  simp [institutional]; omega
def settled (referenced : Bool) (elapsedMonths : Nat) := referenced && decide (elapsedMonths ≤ 3)
--@ 27347 27374 27376 27348 | 第十节七月一日年结后三个月内支付明列前三节账项，不能将第十一节追偿直接套进此窗口 | 限前三节产生的相关城镇账款，整月对应日含端点，不处理休假顺延
theorem paymentWindow :
    settled true 3 = true ∧ settled true 4 = false ∧ settled false 3 = false := by decide

-- Distinguish the plan, individual permission, implementation and payments.
def planAccess (sourceSchool properHost adopted approved : Bool) :=
  sourceSchool && properHost && adopted && approved
def implementation (approved agreement : Bool) := approved && agreement
--@ 27350 27372 | 经批准的种族失衡跨区计划可以满足学生层准入文字，同时在财政协议前接收区尚无实施义务 | 限原校有法定失衡且人校均符合计划，不主张已可强制入学，财政援助可约定放弃
theorem gap :
    planAccess true true true true = true ∧ implementation true false = false ∧
    planAccess false true true true = false ∧ implementation true true = true := by decide
def belowLimit (publicTotal choiceIncludingPlans onlyPlans : Nat) : Prop :=
  100 * (choiceIncludingPlans - onlyPlans) ≤ 2 * publicTotal
--@ 27350 27351 | 九七财年起排除消除种族失衡计划学生后，州内一千名公校生与二十五名含计划跨区者须排除至少五人方不超百分之二 | 只比较名额数字，计划项计入总学生但不计限额分子，未判分配顺序
theorem excludedPlan (p : Nat) :
    belowLimit 1000 25 p ↔ 5 ≤ p := by unfold belowLimit; omega

def withdrawn (resolution : Nat) (hearing reasonFiled : Bool) :=
  decide (resolution < 601) && hearing && reasonFiled
def enrollGate (available withdrew : Bool) := available && !withdrew
--@ 27351 27372 27349 | 明有空位且其他条件齐全时五月末决议与六月一日决议分叉，择校法不直接移用原居地同意 | 仅下一学年退出门槛，决议经先行听证并载明理由报备，未决既有生保护及校内分配
theorem withdrawalDate :
    enrollGate true (withdrawn 531 true true) = false ∧
    enrollGate true (withdrawn 601 true true) = true ∧ publicRoute false true true = false := by decide

def choice4 (special : Bool) (expense : Nat) :=
  if special then 4 * expense else min (3 * expense) 20000
--@ 27351 | 普通全年度择校学费四倍额以二万封顶，特教按对应类型生均费用，超过五千时仅后者可越顶 | 第十二B节f原文，费用为整数美元，未代入财年拨款调整和实际收费标准
theorem specialChoice (cost : Nat) :
    choice4 false cost ≤ 20000 ∧ (20000 < choice4 true cost ↔ 5000 < cost) := by
  simp [choice4]; omega
--@ 27351 | 以整数美元计，未封顶部分首次触及普通学费上限所需生均额为六千六百六十七 | 四倍精确值，未舍入
theorem capEntry (cost : Nat) :
    choice4 false cost = 20000 ↔ 6667 ≤ cost := by simp [choice4]; omega

def fund (tuition educationAid otherAid : Nat) :=
  min tuition educationAid + min (tuition - educationAid) otherAid +
  (tuition - (educationAid + otherAid))
--@ 27351 27352 | 先扣教育援助再扣其他援助并补足不足额，择校信托三项入账恰抵向接收区应付额 | 限未依第七十章第十四节豁免的普通学区，认证金额已核且补拨入账
theorem balance (t e o : Nat) : fund t e o = t := by unfold fund; omega

inductive Route where
  | unavailable | may | eligible
  deriving DecidableEq
def choiceTransport (funds lunch contiguous efficient : Bool) :=
  if !funds || !lunch then Route.unavailable else
  if contiguous then Route.eligible else if efficient then Route.may else Route.unavailable
--@ 27351 27131 | 择校交通相邻学区的资格、非相邻成本有效时的裁量，与特教自愿家长项目不等价 | 拨款、联邦餐费条件分别核，票据与年度封顶另行处理，未推导重复获偿
theorem adjacent :
    choiceTransport true true true false = .eligible ∧
    choiceTransport true true false true = .may ∧ choiceTransport true false true true = .unavailable ∧
    parental true true true true true true = true := by decide

def islands (schoolAge island noSchool localDuty : Bool) :=
  schoolAge && island && noSchool && !localDuty
--@ 27354 27131 | 无校海岛仅在无法定地方交通义务时开放州方代运或住宿途径，若特教命令形成地方义务则改变结果 | 预设州内居民与监护人同镇，且所核义务即同一路程，未推定机关必发命令
theorem boarding (ordered : Bool) :
    islands true true true (directedTransport true true ordered) = true ↔ ordered = false := by
  cases ordered <;> decide

def evening (minor belowGrade provided day approved harm : Bool) :=
  minor && belowGrade && provided && !day && !approved && !harm
def sessionCase (required complaint : Bool) (sessions : Nat) :=
  required && complaint && decide (6 ≤ sessions)
--@ 27370 27346 27366 | 十七岁未达六年级且当地设夜校时，经第一节认可的私校出席排除本项，夜校每月六次门槛独立 | 无就业地替代安排，控制人责任分支，未评价未成年人故意与法院程序
theorem eveningOnly :
    sessionCase (evening true true true false false false) true 6 = true ∧
    sessionCase (evening true true true false true false) true 6 = false ∧
    threshold true 6 0 = false := by decide

def proofWaived (declared written sincere : Bool) := !declared && written && sincere
def physicianRoute (exam certified annual disagreement : Bool) :=
  exam && certified && annual && !disagreement
--@ 27355 27346 | 声明紧急或疫情时宗教书面免证分支关闭，但经亲检按学年交证且无分歧的独立途径仍可用 | 限本节证明规则，不判临床事实或防疫限制，意见相左须转主管部门
theorem documentRoutes :
    proofWaived true true true = false ∧ proofWaived false true true = true ∧
    physicianRoute true true true false = true ∧ physicianRoute true true false false = false := by decide

def requiredScreen (identified publicSchool : Bool) := identified && publicSchool
def timelyScreen (before firstYear : Bool) := before || firstYear
--@ 27356 27357 | 经规则指定且就读公校的检验时间可在首年，市镇另设自愿筛查不由此变为人人强制 | 两节不同对象及项目，不推定主管机关现有指定，不提供医学判断
theorem firstYear :
    requiredScreen true true = true ∧ timelyScreen false true = true ∧
    requiredScreen false true = false ∧ timelyScreen false false = false := by decide
def underRecipient (age : Nat) := decide (age < 18)
def overRecipient (age : Nat) := decide (18 < age)
--@ 27357 | 志愿筛查结果通知的未满十八与超过十八两句按周岁整数读法留下恰十八空档 | 仅逐字比较结果通知，不混同档案查阅或集体统计用途，不主张已证明无法合法通知
theorem eighteenth (age : Nat) :
    (underRecipient age = false ∧ overRecipient age = false) ↔ age = 18 := by
  simp [underRecipient, overRecipient]; omega
def higher (age : Nat) (full healthScience contact : Bool) :=
  (full && decide (age < 30)) || (healthScience && contact)
def dorm (new full resident : Bool) := new && full && resident
--@ 27358 27359 | 三十岁全日制非医科新住宿生仍遇住宿条款，三十岁接触患者的兼读医科生反向 | 两者均为高等教育在读，住宿含认可集体住所，另条可覆盖中学
theorem populations :
    higher 30 true false false = false ∧ dorm true true true = true ∧
    higher 30 false true true = true ∧ dorm true false true = false := by decide
def lateHigher (elapsed : Nat) := decide (elapsed ≤ 10)
def lateDorm (elapsed : Nat) := decide (elapsed ≤ 30)
--@ 27358 27359 | 同时适用且仅依附条件登记时，同日完成两项行为，住宿证按时而普通免疫行为逾时恰在十一至三十日 | 一项为完成免疫一项为提供证明，未混同种类，排除其他免证途径
theorem dualRegistration (day : Nat) :
    (lateDorm day = true ∧ lateHigher day = false) ↔ 11 ≤ day ∧ day ≤ 30 := by
  simp [lateDorm, lateHigher]; omega

def accommodation (efforts recorded : Bool) := efforts && recorded
def referral (otherwiseAllowed : Bool) := otherwiseAllowed
def routeBureau (parties specialOrIDEA section504 : Bool) := parties && (specialOrIDEA || section504)
--@ 27120 27122 27121 | 普教支持记录未履行不得据此限制其他合法转介，独立的504争议也有特教申诉机关路线 | 只在明列当事人间，争议须属于法条列明事项，不断言所有歧视诉讼均须先行穷尽
theorem notCondition :
    accommodation true false = false ∧ referral true = true ∧ routeBureau true false true = true ∧
    routeBureau false true true = false := by decide
def requiredInput (mental developmental publicHealth : Bool) := mental && developmental && publicHealth
def jointRule (base family youth blind deaf : Bool) := base && family && youth && blind && deaf
--@ 27132 27120 | 班级标准的三个咨询机关全到不保证教育项目规则的联合制定机关齐备 | 区分教育部门咨询和董事会联合制定，后者base指同三部门共同制定已完成
theorem differentOfficials :
    requiredInput true true true = true ∧ jointRule true true true true false = false ∧
    jointRule true true true true true = true := by decide

def concurrent (age : Nat) (severe criterion delay : Bool) :=
  decide (18 ≤ age ∧ age ≤ 21) && severe && (criterion || delay)
def overAge (age : Nat) (severe failed limited support : Bool) :=
  decide (21 < age) && severe && failed && (!limited || support)
--@ 27119 26767 27106 | 二十一岁学龄者尚可依团队认定严重功能迟缓分支，二十二岁额外准入文字未列相同替代 | 令州考替代条件为否，超龄句按独立裁量读，旧州考措辞与改后毕业条件衔接保留
theorem overAgeClause :
    scope 21 false = true ∧ concurrent 21 true false true = true ∧
    scope 22 false = false ∧ overAge 22 true false false true = false ∧
    overAge 22 true true true false = false ∧ overAge 22 true true true true = true := by decide

-- Separate officials, discipline and service continuity.
def supervisor (age : Nat) (qualified appointed : Bool) :=
  decide (21 ≤ age) && qualified && appointed
def warrantless (absentee wandering : Bool) := absentee && wandering
--@ 27363 27367 27366 | 调查缺课投诉与无证带回学校的权限不同，年满二十一并合格获任不使普通投诉足以触发带回 | wandering限街道或公共场所游荡，absentee含逃学，未排除其他法律
theorem inquiry :
    supervisor 20 true true = false ∧ supervisor 21 true true = true ∧
    inquireNumeric 2 = true ∧ threshold true 14 0 = true ∧ warrantless true false = false := by decide
def servicePlan (expelled : Bool) (run : Nat) := expelled || decide (10 < run)
def continued (refusedOrRemoved alternativeApproved : Bool) := !refusedOrRemoved || alternativeApproved
--@ 27368 27122 | 十日和十一日停学在全校服务计划门槛分叉，但已属第三节所称拒收移除者均另须获准替代教育 | 限连续上课日无中断场景，十日内学业进展机会仍需提供，不称所有停学都触发第三节
theorem noVacuum :
    servicePlan false 10 = false ∧ servicePlan false 11 = true ∧ servicePlan true 1 = true ∧
    continued true false = false ∧ continued true true = true := by decide

def courtChange (pending showing : Bool) := pending && showing
--@ 27122 27361 | 程序待决且证明可造成重大伤害可能性时法院有变更安置权限，不据此满足委员会永久排除听取门槛 | 法院有管辖权，学校委员会完成法定举证，未将权限变成必须
theorem judicial :
    courtChange true true = true ∧ courtChange false true = false ∧
    misconductGate true false true true = false := by decide

def mayReferOutside (request recommendation approved adequateInState : Bool) :=
  request && recommendation && approved && !adequateInState
def grandfather (placed2000 aligned independent : Bool) := !placed2000 || (aligned && independent)
--@ 27107 27122 | 州内无适当机构是新跨州安置必要条件，2000年6月1日既在外州者不能仅凭本节强制转回 | 限按个别化计划满足州和联邦要求且家长申请与地方推荐等要件均成立，续期另核
theorem placement :
    mayReferOutside true true true true = false ∧ mayReferOutside true true true false = true ∧
    grandfather true true false = false ∧ grandfather true true true = true := by decide

def reasonRoute (age : Nat) (student representative : Bool) (wasExcluded unlawful : Bool) :=
  requestBy age student representative && wasExcluded && unlawful
--@ 27360 27372 27129 | 合法申请书面理由与排除违法分离，单有特教统计上的初步不平等不能补足第十六节违法前提 | 仅列本节文字顺序中的必要事实，不推定穷尽前置、损害或城镇赔偿
theorem notSameClaim :
    initial true true true = true ∧ requestBy 18 true false = true ∧
    reasonRoute 18 true false true false = false ∧ reasonRoute 18 true false true true = true := by decide

def protectedFive (race color sex gender religion national orientation immigration citizen disability : Bool) :=
  race || color || sex || gender || religion || national || orientation || immigration || citizen || disability
def coveredSix (race sex religion national economic : Bool) :=
  race || sex || religion || national || economic
--@ 27129 27372 | 在两清单共列四项均无时，分布维度与新版直接禁令的单向差恰为经济地位有且另六项均无 | 按明列名目匹配，未断言各项在现实中彼此独立或不能代理
theorem listedDifference (c g o i s d e : Bool) :
    (coveredSix false false false false e = true ∧
    protectedFive false c false g false false o i s d = false) ↔
    e = true ∧ c = false ∧ g = false ∧ o = false ∧ i = false ∧ s = false ∧ d = false := by
  simp [coveredSix, protectedFive, and_assoc]

end MA.Education50.Equality
#print axioms MA.Education50.Equality.newGrounds
#print axioms MA.Education50.Equality.approvalNoDefense
#print axioms MA.Education50.Equality.opportunity
#print axioms MA.Education50.Equality.requester
#print axioms MA.Education50.Equality.ageBoundary
#print axioms MA.Education50.Equality.examAlone
#print axioms MA.Education50.Equality.syntaxRule
#print axioms MA.Education50.Equality.absentExpert
#print axioms MA.Education50.Equality.bothRecipients
#print axioms MA.Education50.Equality.differentReach
#print axioms MA.Education50.Equality.evaluationWindow
#print axioms MA.Education50.Equality.differentLists
#print axioms MA.Education50.Equality.residentDelay
#print axioms MA.Education50.Equality.separateFailures
#print axioms MA.Education50.Equality.shift
#print axioms MA.Education50.Equality.waiverEdge
#print axioms MA.Education50.Equality.transfer
#print axioms MA.Education50.Equality.baseline
#print axioms MA.Education50.Equality.lateCall
#print axioms MA.Education50.Equality.individualCounts
#print axioms MA.Education50.Equality.fiveDays
#print axioms MA.Education50.Equality.touch
#print axioms MA.Education50.Equality.actuallyExcused
#print axioms MA.Education50.Equality.monthRule
#print axioms MA.Education50.Equality.attemptOnly
#print axioms MA.Education50.Equality.noDropout
#print axioms MA.Education50.Equality.languages
#print axioms MA.Education50.Equality.lastDay
#print axioms MA.Education50.Equality.endpoints
#print axioms MA.Education50.Equality.attendanceExact
#print axioms MA.Education50.Equality.weakSubject
#print axioms MA.Education50.Equality.ceremonyOnly
#print axioms MA.Education50.Equality.kindPay
#print axioms MA.Education50.Equality.twoDefinitions
#print axioms MA.Education50.Equality.onlyJoin
#print axioms MA.Education50.Equality.lead
#print axioms MA.Education50.Equality.noAcceleration
#print axioms MA.Education50.Equality.copies
#print axioms MA.Education50.Equality.distinctAgreements
#print axioms MA.Education50.Equality.twoOffices
#print axioms MA.Education50.Equality.transport
#print axioms MA.Education50.Equality.correction
#print axioms MA.Education50.Equality.distinctFloors
#print axioms MA.Education50.Equality.specialRate
#print axioms MA.Education50.Equality.busDifference
#print axioms MA.Education50.Equality.oppositeClocks
#print axioms MA.Education50.Equality.pooledThreshold
#print axioms MA.Education50.Equality.ceilings
#print axioms MA.Education50.Equality.premiumBreak
#print axioms MA.Education50.Equality.premiumHistory
#print axioms MA.Education50.Equality.fiveYears
#print axioms MA.Education50.Equality.april
#print axioms MA.Education50.Equality.allocation
#print axioms MA.Education50.Equality.twoFunds
#print axioms MA.Education50.Equality.schoolLimit
#print axioms MA.Education50.Equality.paymentWindow
#print axioms MA.Education50.Equality.gap
#print axioms MA.Education50.Equality.excludedPlan
#print axioms MA.Education50.Equality.withdrawalDate
#print axioms MA.Education50.Equality.specialChoice
#print axioms MA.Education50.Equality.capEntry
#print axioms MA.Education50.Equality.balance
#print axioms MA.Education50.Equality.adjacent
#print axioms MA.Education50.Equality.boarding
#print axioms MA.Education50.Equality.eveningOnly
#print axioms MA.Education50.Equality.documentRoutes
#print axioms MA.Education50.Equality.firstYear
#print axioms MA.Education50.Equality.eighteenth
#print axioms MA.Education50.Equality.populations
#print axioms MA.Education50.Equality.dualRegistration
#print axioms MA.Education50.Equality.notCondition
#print axioms MA.Education50.Equality.differentOfficials
#print axioms MA.Education50.Equality.overAgeClause
#print axioms MA.Education50.Equality.inquiry
#print axioms MA.Education50.Equality.noVacuum
#print axioms MA.Education50.Equality.judicial
#print axioms MA.Education50.Equality.placement
#print axioms MA.Education50.Equality.notSameClaim
#print axioms MA.Education50.Equality.listedDifference
