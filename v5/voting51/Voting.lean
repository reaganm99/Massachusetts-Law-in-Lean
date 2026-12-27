import Std
namespace MA.Voting51

-- Versioned ordinary in-person registration. The fixed snapshot has the
-- 2022 amended §§26 and 28 and the earlier §34. Future comparison only:
-- https://malegislature.gov/Laws/SessionLaws/Acts/2026/Chapter282 §§1–7.
-- Minutes since midnight. A queue is modelled separately from office hours.
abbrev inQueue (arrival service cutoff : Nat) :=
  arrival ≤ cutoff ∧ cutoff < service

abbrev currentDayRule (arrival service : Nat) :=
  service ≤ 1020 ∨ inQueue arrival service 1200

abbrev revisedDayRule (arrival service : Nat) :=
  service ≤ 1020 ∨ inQueue arrival service 1020

--@ 26028 26031 26038 | 适用同日普通登记时，现行十七时截止与二十时排队例外按独立时点解释，会漏掉十七时在队而二十时以前已轮到的人 | 解释路径对照，给定持续排队、十七时后轮到；新时钟依2026年法第282章第五节自2028年起，仅比较普通末日，不含选举日登记
theorem queuedAtFive (arrival service : Nat) (h : arrival ≤ 1020) :
    (revisedDayRule arrival service ∧ ¬ currentDayRule arrival service)
      ↔ 1020 < service ∧ service ≤ 1200 := by
  unfold revisedDayRule currentDayRule inQueue
  omega




--@ 26028 26038 | 若把八点排队作为独立例外，改成五点不只可能扩大也可能缩小，反向差集要求五点后到且八点仍在队 | 只讨论字面触发，不能据此断言五点后可实际加入队列；无补充登记或其他例外
theorem lateQueue (arrival service : Nat) :
    (currentDayRule arrival service ∧ ¬ revisedDayRule arrival service) ↔
      1020 < arrival ∧ arrival ≤ 1200 ∧ 1200 < service := by
  unfold currentDayRule revisedDayRule inQueue
  omega


--@ 26028 26031 26038 | 限定五点前入队且五点后不再接纳入队者时，缩小路径消失，队列全部在五点前清空则两时钟相同 | 假定排队有序持续，仅验证普通末日的分类，不把拒绝或接受说成既成事实
theorem queueDomain (a b : Nat) (ha : a ≤ 1020) :
    (currentDayRule a b → revisedDayRule a b) ∧
    (b ≤ 1020 → (currentDayRule a b ↔ revisedDayRule a b)) := by
  unfold currentDayRule revisedDayRule inQueue
  omega


abbrev regularSlot (minute : Nat) := 540 ≤ minute ∧ minute < 1020
abbrev splitSlot (minute : Nat) := (540 ≤ minute ∧ minute < 660) ∨ (900 ≤ minute ∧ minute < 1020)
abbrev splitOption (town : Bool) (n : Nat) := town = true ∧ n < 1500
abbrev businessDuty (town : Bool) (n : Nat) := town = false ∨ 600 ≤ n

--@ 26028 26031 26036 | 同时允许分段值班又有通常营业时间受理义务的镇，恰在六百至一千四百九十九名登记选民之间 | 两条人数基数按相同登记选民计；分段许可不等于可以忽略营业时间义务，城市另算
theorem splitAndBusiness (t : Bool) (n : Nat) :
    (splitOption t n ∧ businessDuty t n) ↔ t = true ∧ 600 ≤ n ∧ n < 1500 := by
  cases t <;> simp [splitOption, businessDuty] <;> omega




--@ 26031 26035 26036 | 连续与分段两种末日时段差集为十一时至十五时，不能由已公告分段推出中午没有其他受理路径 | 半开时间段，仅考察时段内部，截止点另依第26条；未确定地方通常营业时间
theorem midday (m : Nat) :
    (regularSlot m ∧ ¬ splitSlot m) ↔ 660 ≤ m ∧ m < 900 := by
  unfold regularSlot splitSlot
  omega




def finalLead (sunday holiday : Bool) := if sunday || holiday then 11 else 10

--@ 26028 26034 26050 | 通常提前十日截止，若恰逢周日或假日再提前一日，残障到访申请须在调整后末日前至少三日 | 固定单一前移且前一日正常，无其他法定变更；到访指两名登记人员上门
theorem visitDeadline (s h : Bool) :
    (13 ≥ finalLead s h + 3 ↔ s = false ∧ h = false) ∧ 14 ≥ finalLead s h + 3 := by
  cases s <;> cases h <;> decide



--@ 26019 26028 26034 | 总统选举人专用申请与通常登记都写第十日十七时，若只对通常登记套前移条款则差异仅在前移日历 | §1F限未入册且经调查合格者；是否专门时点也随第31条前移待解释，2028年起§1F废止
theorem presidentialShift (s h : Bool) :
    (10 < finalLead s h ↔ s = true ∨ h = true) := by
  cases s <;> cases h <;> decide


def presidentialOnly (resident listed qualified appliedByFive : Bool) :=
  resident && !listed && qualified && appliedByFive

--@ 25998 26019 | 名字不在当前年度册的州内居民有总统选举人专用申请通道，不能自动扩至其他公职 | 2028年前的固定文本，假设资料完整、调查后资格成立及总统选举；非普通在册选民资格
theorem electorsOnly (listed : Bool) :
    presidentialOnly true listed true true = !listed ∧
    presidentialOnly true listed false true = false := by cases listed <;> decide



abbrev special (throughoutSeven newCitizen regular : Bool) (daysLeft minute : Nat) :=
  (throughoutSeven = true ∨ newCitizen = true) ∧ regular = true ∧
    (1 < daysLeft ∨ (daysLeft = 1 ∧ minute < 960)) ∧ daysLeft < 10

--@ 25988 26028 26073 | 补充登记两类资格为任选，选举前一日下午四点是严格界线 | 第十日通常截止未前移，给定合法居住并在法定地点营业时间内亲自到场，特别资格须连续七日，入籍须在截止后
theorem supplemental (s c : Bool) :
    (special s c true 1 959 ↔ s = true ∨ c = true) ∧ ¬ special s c true 1 960 := by
  cases s <;> cases c <;> decide



--@ 26028 26073 | 补充申请不从正式截止当晚立即开放，只能在末日之后的合格日期营业时间办理 | 固定提前十日的时钟；控制变量为日期和营业状态，不推断地方办公时间
theorem supplementalNextDay :
    ¬ special true false true 10 1030 ∧ special true false true 9 570 ∧
    ¬ special true false false 9 570 := by decide


def certificateAtPoll (entitled absent attached presented : Bool) :=
  entitled && (if absent then attached else presented)

--@ 26073 26074 26075 | 补充登记和保密登记都区分亲自出示与缺席附证，不要求两者兼备 | 已依分别的条款签发适当证书，仅证书路线，不排除其他补救
theorem alternativeEvidence (attached shown : Bool) :
    (certificateAtPoll true true attached shown ≠ certificateAtPoll true false attached shown)
      ↔ attached ≠ shown := by cases attached <;> cases shown <;> decide



def defaultPrecinctYear (year : Nat) (beforeJune : Bool) := if beforeJune then year - 1 else year

--@ 25998 26033 | 旧制六月一日改变选区居住基准年，州内迁居六个月保留的投票范围不由此扩大到地方职位 | 仅2028年前无书面变更的通常选区；六个月未届满按给定事实，选民另已合格
theorem twoTimeBases :
    let retained := fun (nationalState unexpired : Bool) => nationalState && unexpired
    defaultPrecinctYear 2026 true = 2025 ∧ defaultPrecinctYear 2026 false = 2026 ∧
      retained true true = true ∧ retained false true = false := by decide


def useNewName (chosen june personalBefore : Bool) := chosen && (june || personalBefore)
def useNewPrecinct (moved writtenByClose : Bool) := moved && writtenByClose

--@ 26020 26033 26028 | 提前更名要求截止前本人到场，跨选区书面申请可至截止时，恰在截止时两项输入不同 | 同城迁区、自愿更名尚未到次年六月一日；以严格先于和不迟于两种用语比较，不处理替代通道
theorem closeMinute (m : Nat) :
    (useNewPrecinct true (decide (m ≤ 1020)) = true ∧
      useNewName true false (decide (m < 1020)) = false) ↔ m = 1020 := by
  simp [useNewPrecinct, useNewName]; omega


--@ 26020 | 仅因结婚未选择改名，仍按原名登记 | 假设传送记录也没有显示后续姓名变更，未判定两条冲突时的先后
theorem marriageAlone (j p : Bool) : useNewName false j p = false := by
  simp [useNewName]


-- Day-indexed postmark and service. An exception for an unclear mark
-- does not automatically apply to a missing mark.
abbrev mailEffective (unclear : Bool) (mark received lastDay : Nat) :=
  if unclear then received ≤ lastDay + 5 else mark ≤ lastDay
def correctedDay (signature : Bool) (initial replacement : Nat) :=
  if signature then replacement else initial
abbrev correctable (notice cure : Nat) := notice ≤ cure ∧ cure ≤ notice + 20

--@ 26028 26056 26058 17497 | 末日邮戳清楚与不可辨时采用不同证据，不能一概令收件日取代邮戳日 | 完整邮寄申请，固定普通截止日，清晰邮戳在末日午夜前；排除没有邮戳、过选举期和特别程序
theorem unreadable (cut received : Nat) :
    (mailEffective false cut received cut ∧ ¬ mailEffective true cut received cut)
      ↔ cut + 5 < received := by
  simp [mailEffective]



--@ 26028 26058 17497 | 明确迟到的邮戳不会因五日内收件而获宽限，后续选举进入登记与本次有效分开 | 对照不可辨邮戳，排除其他资格问题，限固定文本
theorem lateReadable : ¬ mailEffective false 11 15 10 ∧ mailEffective true 11 15 10 ∧
    ¬ mailEffective true 11 16 10 := by decide


--@ 26028 26058 26060 26065 17497 | 同样及时补件，非签名缺失回溯原邮戳而漏签以新邮戳计，能否赶上本次恰在截止夹在两日期间分离 | 成年、原表与新表邮戳清楚、仅一处必填项，通知后二十日内有效补正，排除政党栏和预登记
theorem missingSignature (first notice replacement cutoff : Nat) :
    (correctable notice replacement ∧ correctedDay false first replacement ≤ cutoff ∧
       ¬ correctedDay true first replacement ≤ cutoff)
       ↔ notice ≤ replacement ∧ replacement ≤ notice + 20 ∧ first ≤ cutoff ∧ cutoff < replacement := by
  simp [correctable, correctedDay, and_assoc]




--@ 26028 26060 17497 | 原邮戳在末日，次日收通知，再次日补签；及时补正不保证本次登记生效 | 两种缺陷对照，假定通知与补件均妥善完成且早于选举
theorem cureExample :
    correctable 11 12 ∧ correctedDay false 10 12 = 10 ∧
      correctedDay true 10 12 = 12 ∧ ¬ mailEffective false 12 13 10 := by decide


--@ 26065 17497 17505 | 电子记录不完整时转用邮寄补正程序，二十日从发出相应通知起算而非缺陷文件最初日期 | 普通成年人的缺漏必填项，排除不能纠正的不存在地址及其他例外
theorem noticeLag (n f r : Nat) (h : f ≤ n) :
    (correctable n r ∧ ¬ correctable f r) ↔ n ≤ r ∧ f + 20 < r ∧ r ≤ n + 20 := by
  unfold correctable; omega


def terminalRejection (incomplete pre afterOpportunity stillDefect : Bool) :=
  incomplete && ((afterOpportunity && stillDefect) || pre)

--@ 26049 26065 26066 17497 | 不完整邮寄预登记直接退回的专款与一般补正机会存在文字差异，缺口限未实际提供改正机会的预登记者 | 比较1次退回流程，书面退件通知能否兼具合理补正机会另判，不能推出拒绝重新申请
theorem preregCure (pre inc : Bool) :
    (terminalRejection inc pre false true = true ∧
     terminalRejection inc false false true = false) ↔ inc = true ∧ pre = true := by
  cases pre <;> cases inc <;> decide



abbrev deemDay (agencyCompletion received cut : Nat) :=
  agencyCompletion ≤ cut ∧ cut < received ∧ received ≤ agencyCompletion + 5

--@ 26040 26056 26058 17498 | 机构当场签妥后五日内转送，生效赶上但收到已晚的全部可能范围 | 非自动机构，完成当日作为正确机构日期，排除日期误填与电子认证异常；五日只是最迟限制
theorem agencyBoundary (d c : Nat) :
    (∃ r, deemDay d r c) ↔ d ≤ c ∧ c < d + 5 := by
  constructor
  · rintro ⟨r,h⟩; unfold deemDay at h; omega
  · intro h; exact ⟨c+1, by unfold deemDay; omega⟩


--@ 26037 26058 17499 17501 | 网上完成或非自动车管局申请后的转送期限与办理时间不同，不能以第五日收到为当日完成 | 车管局路径，资格和签名齐备，限日期，非末日十七时后门户是否截止的判断
theorem transmissionBoundary (d : Nat) :
    deemDay d (d+5) d ∧ ¬ deemDay d (d+6) d ∧ ¬ deemDay d d d := by
  unfold deemDay; omega



def signedOnline (found complete : Bool) := found && complete

--@ 26028 26037 26056 17497 17501 | 缺车管局签名图像时填写在线表不等于电子完成，改走签名纸表的生效日由邮戳或提交决定 | 假定未通过其他电子方式完成，印出表格本身不构成邮寄
theorem printIsNotFiling :
    signedOnline false true = false ∧
    mailEffective false 10 12 10 ∧ ¬ mailEffective false 11 12 10 := by decide


--@ 26028 26037 17501 | 如果将法条十七时上限统一套给在线提交，与州选务网页末日二十三时五十九分口径的精确差集 | 仅比较两种解释，统一分钟，不断言网上五点后无效；第33A条保留截止规则，第57.08节确定完成时间
theorem onlineBoundary (m : Nat) :
    (m ≤ 1439 ∧ ¬ m ≤ 1020) ↔ 1021 ≤ m ∧ m ≤ 1439 := by omega


def preStatus (qualified : Bool) (age : Nat) := qualified && decide (16 ≤ age ∧ age < 18)
def votingAge (birthday pollDay : Nat) := decide (birthday ≤ pollDay)

--@ 25998 26049 26066 17495 | 十六和十七岁可预登记与实际投票分离，投票日满十八与翌日才满有别 | 年龄以周岁计，生日指第十八个生日；其他条件已满足且无法定另行许可
theorem preBand (a : Nat) :
    (preStatus true a = true ↔ a = 16 ∨ a = 17) ∧
      votingAge a a = true ∧ votingAge (a+1) a = false := by
  simp [preStatus, votingAge]; omega



--@ 25998 26066 17497 17498 17499 17500 17501 | 同一预登记人的五种办理通道都不能把未满年龄的申请日当作提前投票资格日 | 每一路均已完成，排除其他资格缺陷、投票日以前的特别许可、行政迟延
theorem laterEligibility (filing birthday day : Nat) (h : filing < birthday) :
    votingAge birthday filing = false ∧
      ((filing ≤ day ∧ votingAge birthday day = false) ↔ filing ≤ day ∧ day < birthday) := by
  simp [votingAge,h]


def campusDuty (adopted participates allLocations publicity annual outreach : Bool) :=
  allLocations && publicity && (!adopted || annual) && (!participates || outreach)
def regionalPermission (gathered localEligible : Bool) := gathered && localEligible

--@ 26029 26052 26053 26054 | 未采纳本地高中年度登记条款不取消学校供表义务，区域学校可举行与参与挑战计划的学校义务另行判断 | 设有定期聚集的合格人员且学校参加项目；分开地方采纳、举行权限及学校宣传供表
theorem campusRoutes (loc publicity outreach : Bool) :
    (regionalPermission true true = true ∧ campusDuty false true loc publicity false outreach = true) ↔
      loc = true ∧ publicity = true ∧ outreach = true := by
  cases loc <;> cases publicity <;> cases outreach <;> decide



def receive (session otherMunicipality registrar : Bool) :=
  session && otherMunicipality && registrar

--@ 26052 26055 26063 26065 | 校园登记会可收外市学生材料，一般条款另要求收取并转送，收件不保证资格合格 | 已适用第42C和42F条，合格登记官受理非本地学生，居住地另审，取不合格即行使拒绝裁量、无后续补正的分支
theorem forwardNotEnroll (complete qualified : Bool) :
    let forward := receive true true true && complete
    let enroll := complete && qualified
    (forward = true ∧ enroll = false) ↔ complete = true ∧ qualified = false := by
  cases complete <;> cases qualified <;> decide


def ordinaryAffidavit (complete qualified : Bool) := complete && qualified

--@ 26058 26063 26064 26065 | 既往在本州其他地区登记与已报外州住址分别触发副本去向，第47条例外可阻止这两条普通路径 | 每人仅有一个上次登记地，符合常规要求且无其他例外，未断言不合格即无补正机会
theorem destination (here : Bool) :
    let route := fun (accepted sameState : Bool) =>
      if !accepted then 0 else if sameState then 1 else 2
    route (ordinaryAffidavit true true) here ≠ 0 ∧
    route (ordinaryAffidavit false true) here = 0 ∧
    (route true here = 1 ↔ here = true) := by cases here <;> decide



-- Separate the listed grounds from conclusions under other enactments.
abbrev listed (order shelter police : Bool) :=
  order = true ∨ shelter = true ∨ police = true
abbrev broader (order shelter police program : Bool) :=
  listed order shelter police ∨ program = true
abbrev twoFacts (privateForm omitted : Prop) := privateForm ∧ omitted

--@ 17446 17447 17448 26041 | 法院路径由提交经认证的保护令副本触发，只有普通复印件不足以满足规章定义 | 固定有效保护令，排除庇护、警察及其他入口；这里只检规章证据，不向制定法添加文字
theorem copyAlone (delivered certified : Bool) :
    (delivered = true ∧ ¬ listed (delivered && certified) false false) ↔
      delivered = true ∧ certified = false := by
  cases delivered <;> cases certified <;> decide




--@ 26041 26045 26060 17447 | 街道清单与登记声明明列保护而年度名册三项未明列的恰是仅有地址保密计划资格者 | 仅比较列举文字，项目成员另受第9A章保护，不推论可公开或无权领证
theorem fourthRoute (c s k r : Bool) :
    (broader c s k r ∧ ¬ listed c s k) ↔
    r = true ∧ c = false ∧ s = false ∧ k = false := by
  cases c <;> cases s <;> cases k <;> cases r <;> decide


--@ 26075 26041 26060 17451 | 由两条列举分别推知声明非公开及年度名册省略，合取所得发证充分条件化简为传统三种证据任一 | 只求这两段直接给出的充分路径，持证人其余登记资格已具备，不穷尽法源
theorem directCertificate (c s k r : Bool) :
    twoFacts (broader c s k r) (listed c s k) ↔ listed c s k :=
  ⟨fun h => h.2, fun h => ⟨Or.inl h, h⟩⟩


--@ 26047 26060 17455 | 普通声明原件公开通则先扣大字版，再扣个别保密事由；独用通则的差集精确含非大字保密件 | 假定具体条文优先，仅考察公开性，不以保存义务推定可查阅；保密登记材料另卷
theorem publicDefault (large protectedFile : Bool) :
    (large = false ∧ ¬ (large = false ∧ protectedFile = false)) ↔
      large = false ∧ protectedFile = true := by
  cases large <;> cases protectedFile <;> decide


def orderRelease (age : Nat) (extended : Bool) :=
  let disclose := decide (60 ≤ age) && !extended
  (disclose, disclose, false)
def shelterRelease (sinceAnniversary : Nat) (renewed : Bool) :=
  (decide (60 < sinceAnniversary) && !renewed, false, false)
def policeRelease (signed beforeRegistrar everShelter : Bool) :=
  let release := signed && beforeRegistrar
  (release, release && !everShelter, false)

--@ 17448 17449 17454 | 在命令到期及庇护信周年两个各自起算点后第六十日，前者可转公开而后者仍在补信窗口 | 第六十日按命令届满后当日生效而信件按含末日建模，未续无其他保护，第三位证明文件不公开
theorem differentDeadlines :
    orderRelease 60 false = (true,true,false) ∧
    shelterRelease 60 false = (false,false,false) ∧
    shelterRelease 61 false = (true,false,false) := by decide




--@ 17448 17449 | 即使两路径姓名都恢复公开，庇护地址和原证明材料继续保密 | 两个单独当事人各自已超过宽限且未续，不能统一重置各字段
theorem fieldsAfterExpiry (n : Nat) (h : 60 < n) :
    orderRelease n false = (true,true,false) ∧
    shelterRelease n false = (true,false,false) := by
  simp [orderRelease,shelterRelease,h,Nat.le_of_lt h]


--@ 17450 17449 | 警察证明路径自愿退出后姓名恢复而地址仍保密恰为登记官在场签署且所涉地址曾为庇护所 | 无其他独立保护，签署的是明确退出书；不把经过若干天当作退出
theorem addressSurvives (sig present refuge : Bool) :
    policeRelease sig present refuge = (true,false,false) ↔
      sig = true ∧ present = true ∧ refuge = true := by
  cases sig <;> cases present <;> cases refuge <;> decide


abbrev signatures (size n : Nat) (needed affixed : Bool) :=
  size < 2 * n ∧ (needed = true → affixed = true)
--@ 26008 17452 | 书记员与另三人组成的一般登记委员会，证件需至少三签，适用时还须印章 | 排除特别委员会、缺额及第17条例外，签署按不同有效委员含许可印戳计
theorem majorityFour (n : Nat) (s : Bool) :
    signatures (1+3) n true s ↔ 3 ≤ n ∧ s = true := by
  simp [signatures]; omega


abbrev paperTrail (eligible affirmation receipt copy separate : Bool) :=
  (eligible = true → affirmation = true) ∧
  (affirmation = true → receipt = true ∧ copy = true) ∧ separate = true
--@ 17453 17454 17455 | 已认定符合保密资格，登记官确认、收据、规章副本以及单列保密卷缺一即不满足这组要求 | 合规义务闭包，假定办理完成，收据不替代选举证件
theorem endToEnd (a r c f : Bool) :
    paperTrail true a r c f ↔
      a = true ∧ r = true ∧ c = true ∧ f = true := by
  cases a <;> cases r <;> cases c <;> cases f <;> decide


--@ 17451 17458 | 申请早于或晚于倒数第28日的两段寄送指引均不覆盖的唯一日，正是通用证件寄送日 | 严格区分应当与建议，限合格保密缺席选民，非投票资格空缺，不推论重复寄件
theorem sameDay (lead : Nat) :
    (¬ (28 < lead ∨ lead < 28)) ↔ lead = 28 := by omega


--@ 17458 17455 17451 | 缺席投票申请保密归档且申请人名单不得列姓名地址，依建议填号码仍不允许保留姓名 | 仅取强制部分并假定另卷合格，号码及AV标注是建议
theorem absenteeLeak (number name address : Bool) :
    (number = true ∧ ¬ (name = false ∧ address = false)) ↔
    number = true ∧ (name = true ∨ address = true) := by
  cases number <;> cases name <;> cases address <;> decide


def locate (active inactive : Bool) := active || inactive
--@ 26080 26085 17456 | 仅检活动名单漏掉的正好是仅列非活动名单者，登记官查询或缺号程序不能提前触发 | 保密证件按号匹配；普通名单遗漏或笔误先查非活动名单，本文仅抽取共同检索结构
theorem inactiveOnly (a i : Bool) :
    (locate a i = true ∧ a = false) ↔ a = false ∧ i = true := by
  cases a <;> cases i <;> decide


def pollCheck (privateVoter suppliedName found : Bool) :=
  found && (privateVoter || suppliedName)
--@ 26424 17456 17451 | 保密按号可通过而普通按姓名未通过本项检查的精确条件是可匹配而未报姓名 | 两名其余条件相同的有效选民，普通按姓名、保密按号，假设检索状态相同且其他程序均满足；不把不建议宣读变成刑禁
theorem anonymousCheck (a i name : Bool) :
    (pollCheck true name (locate a i) = true ∧ pollCheck false name (locate a i) = false)
    ↔ (a = true ∨ i = true) ∧ name = false := by
  cases a <;> cases i <;> cases name <;> decide



abbrev registry (inScope : Bool) (enter : Bool) :=
  enter = true ∧ (inScope = true → enter = false)
--@ 17457 17504 | 全员录入姓名地址常规与特定对象不得录入若并行且指同一字段，可满足恰在未落入特定对象时 | 第49.14条对象自指未解，范围为参数；未区分屏蔽字段、内部表示或优先解释前不认定真实冲突
theorem registryTension (s : Bool) :
    (∃ e, registry s e) ↔ s = false := by
  cases s <;> simp [registry]


--@ 17503 17504 26080 | 在活动与非活动二分中，非活动仍属名单且增加停用日期字段，两种状态禁止混同 | 限已登记普通选民数据片段，固定其他字段有效，不把候审队列视作第三种已登记状态
theorem datedInactive (inactive date : Bool) :
    ((inactive = true ∨ inactive = false) ∧ (inactive = true → date = true))
      ↔ inactive = false ∨ date = true := by
  cases inactive <;> cases date <;> decide



-- Complaint timing and routes. All day indices are whole days.
abbrev complaint (city confidential : Bool) (lead : Nat) :=
  confidential = false ∧ (if city then 14 else 4) ≤ lead
abbrev serviceWindow (service hearing election : Nat) :=
  service + 2 ≤ hearing ∧ hearing ≤ service + 14 ∧ hearing < election

--@ 26069 17459 | 已宣誓且理由充分的一般选民投诉，镇能受理而市不能的提前日恰为四至十三日；保密登记走专门途径 | 只比较第48条投诉时限，不把登记官自行发动的程序归入相同时限
theorem cityTown (lead : Nat) (special : Bool) :
    (complaint false special lead ∧ ¬ complaint true special lead) ↔
    special = false ∧ 4 ≤ lead ∧ lead < 14 := by
  cases special <;> simp [complaint] <;> omega



--@ 26069 | 送达后存在至少两日、至多十四日且早于选举的出庭日，当且仅当送达至少早三日 | 假设任一日可办，送达方式与回证已满足，不判可否周末开庭
theorem hearingPossible (s e : Nat) :
    (∃ h, serviceWindow s h e) ↔ s + 3 ≤ e := by
  constructor
  · rintro ⟨h, h₁, _, h₂⟩; omega
  · intro h; exact ⟨s+2, by unfold serviceWindow; omega⟩


def ordinaryHearing (confidential cause initiate : Bool) :=
  !confidential && cause && initiate
def superiorRoute (confidential : Bool) (chapter : Nat) :=
  confidential && decide (50 ≤ chapter ∧ chapter ≤ 56)
--@ 26067 26069 26070 17459 26608 | 登记官有合理根据且选择启动时，通常传唤审查和保密登记异议的高等法院路径恰择一 | 固定第51章登记合法性争议，以49.16排除通常听证；未否定最高司法法院管辖或其他措施
theorem specialForum (c : Bool) :
    ordinaryHearing c true true = !superiorRoute c 51 := by
  cases c <;> decide


abbrev defaultStrike (served appears prima : Bool) :=
  served = true ∧ appears = false ∧ prima = true
abbrev reopen (served appears prima excuse : Bool) (late poll : Nat) :=
  defaultStrike served appears prima ∧ excuse = true ∧ late < poll
--@ 26070 26069 | 缺席注销不等于已不得重开，妥善传唤、初步证据、正当理由及选举前再到场共同决定重开 | 按已缺席情形，未推定重开后恢复资格
theorem beforePoll (s p x : Bool) (day poll : Nat) :
    (reopen s false p x day poll ∧ ¬ reopen s false p x (day+1) poll)
      ↔ s = true ∧ p = true ∧ x = true ∧ day+1 = poll := by
  unfold reopen defaultStrike
  cases s <;> cases p <;> cases x <;> simp <;> omega



def contestedBallot (special challenged counted dissatisfied : Bool) :=
  (special && challenged, special && challenged && counted && dissatisfied)
--@ 17460 17453 17459 | 保密选票遇质疑须出示确认，即使尚无准予计票决定或无人不满；这时尚未触发该项追诉许可 | 区分选票和登记异议，只算49.17路径，不判法院实体结果
theorem challengeStages (c d : Bool) :
    contestedBallot true true c d = (true,false) ↔ c = false ∨ d = false := by
  cases c <;> cases d <;> decide


abbrev inactiveEntry (missedYears : Nat) (voted : Bool) :=
  2 ≤ missedYears ∧ voted = false
abbrev strikeNonresponse (answered : Bool) (missed : Nat) :=
  answered = false ∧ 2 ≤ missed
abbrev exitInactive (missed : Nat) (mailedAfter : Bool) :=
  2 ≤ missed ∧ mailedAfter = true
--@ 26041 26042 26043 | 先发未入册通知且未回应，漏投其后两届可满足不回应除名例外，但仍欠非活动名单的事后邮件 | 固定已转入非活动、漏投连续双年州选举且两个计数起点一致，无其他除名事由；例外不等于必须删除
theorem secondLetter (m : Nat) (sent : Bool) :
    (strikeNonresponse false m ∧ ¬ exitInactive m sent)
      ↔ 2 ≤ m ∧ sent = false := by
  cases sent <;> simp [strikeNonresponse,exitInactive]


--@ 26042 26092 | 连续两年漏登且未投票者匹配到非活动记录时仍应获恢复提示；记录缺失同样触发提示 | 以转入后尚未退出为前提，查询键匹配只决定哪种说明，不展示其他个人信息
theorem portal (years : Nat) (voted found : Bool) :
    (¬ (found = false ∨ inactiveEntry years voted)) ↔
      found = true ∧ (years < 2 ∨ voted = true) := by
  cases voted <;> cases found <;> simp [inactiveEntry]


abbrev deathList (resident : Bool) (age : Nat) (monthStart twoBefore : Bool) :=
  resident = true ∧ 18 ≤ age ∧ (monthStart = true ∨ twoBefore = true)
--@ 26005 26043 | 固定成年居民死亡在上次清单后，遗漏选举前两日独立报送会漏掉非月初的除名触发 | 固定系在册已故选民，依法当日传达，无先行电子传达；只考察报送引发的强制路径
theorem extraTransmission (m e : Bool) (age : Nat) (h : 18 ≤ age) :
    (deathList true age m e ∧ ¬ deathList true age m false)
      ↔ m = false ∧ e = true := by
  cases m <;> cases e <;> simp [deathList,h]



abbrev provisionalCount (eligible offList sameCityOther sharedOffice : Bool) :=
  eligible = true ∨ (offList = true ∧ sameCityOther = true ∧ sharedOffice = true)
--@ 26427 | 不在全市镇名单而同市镇另一选区合格，临时票只在本人有权投的职位上挽回本区不合格的一般后果 | 已提交临时票、书记员已认定，排除预先改向、登记官更正及其他例外
theorem sharedContest (off other common : Bool) :
    provisionalCount false off other common ↔
    off = true ∧ other = true ∧ common = true := by
  simp [provisionalCount]


def countWindow (primary : Bool) := if primary then 3 else 12
def provisionalReport (primary : Bool) := if primary then 4 else 15
def signedReturn (primary : Bool) := if primary then 4 else 15
--@ 26427 17506 | 临时票核实的十七时节点到处置报告与签字邮戳末日，初选隔一日、州选举隔三日 | 只比日序，处置报告与选举结果是独立义务，未把过核实时点一概等同废票
theorem twoReports (p : Bool) :
    provisionalReport p = signedReturn p ∧
    signedReturn p - countWindow p = (if p then 1 else 3) := by
  cases p <;> decide


--@ 26427 17506 | 把报告日误作核实日会额外接受自正确日十七时至报告日十七时前这段核实时间 | 统一为选举日零时之后分钟，严格早于；仅针对普通方式计票的这一核实时点
theorem reportNotVerification (p : Bool) (m : Nat) :
    (m < 1440 * signedReturn p + 1020 ∧ ¬ m < 1440 * countWindow p + 1020) ↔
      (if p then 5340 ≤ m ∧ m < 6780 else 18300 ≤ m ∧ m < 22620) := by
  cases p <;> simp [signedReturn,countWindow] <;> omega




abbrev announced (post publish places hours : Bool) :=
  (post = true ∨ publish = true) ∧ places = true ∧ hours = true
--@ 26035 26031 | 每场含最后场次的公告，载齐地点时段时把张贴或刊登错为两者均需，恰在仅做一种时误报 | 固定及时且分段时段也完整列载，不判断何为及时
theorem oneChannel (p q : Bool) :
    (announced p q true true ∧ ¬ (p = true ∧ q = true)) ↔ p ≠ q := by
  cases p <;> cases q <;> decide


abbrev trustworthy (clear signed doc separable : Bool) :=
  clear = true ∧ (signed = true ∨ doc = true) ∧ separable = true
--@ 26057 | 可靠公民信息的材料两择一，误为两证齐全的差集还受表述清楚一致与可分离性限制 | 按两种证据均需可区分记录解释，仅限通常业务中的资料可靠性，不决定个人资格
theorem documentary (a b c d : Bool) :
    (trustworthy a b c d ∧ ¬ (b = true ∧ c = true)) ↔
    a = true ∧ d = true ∧ b ≠ c := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide


abbrev sendable (acp signature verified : Bool) :=
  acp = false ∧ signature = true ∧ verified = true
--@ 26057 26093 | 保密住址记录即使签名、核实名龄住址国籍均齐，仍被自动传送禁令排除 | 限第9A章第8条指定家庭地址的原记录，不排除其他安全登记方式
theorem protectedTransfer (s v : Bool) :
    (sendable false s v ∧ ¬ sendable true s v) ↔ s = true ∧ v = true := by
  cases s <;> cases v <;> decide



def allowImmediateDecline (medical federallyNecessary : Bool) :=
  medical && federallyNecessary
--@ 26057 17500 | 规章旧申请时退出选项在新式分流下仅在两个医疗机构且联邦合规必要时仍有明文许可 | medical指医疗援助部门或医保连接机构，不是车管局；许可非义务，不把旧表当现行实践
theorem atCounter (med fed : Bool) :
    (true ≠ allowImmediateDecline med fed) ↔ med = false ∨ fed = false := by
  cases med <;> cases fed <;> decide


abbrev eligibleTxn (qual declined : Bool) (txn poll : Nat) :=
  qual = true ∧ declined = false ∧ txn + 10 ≤ poll
abbrev elapsedOptOut (notice day : Nat) := notice + 21 < day
--@ 26057 26093 | 合格自动交易且未退出，选举日享有十日特别路径而通知后21日窗口尚未过的精确范围 | 交易后当日发通知，按自然日终了，最终也未拒绝；窗口非投票资格等待期
theorem overlap (d e : Nat) :
    (eligibleTxn true false d e ∧ ¬ elapsedOptOut d e) ↔
      d+10 ≤ e ∧ e ≤ d+21 := by
  simp [eligibleTxn,elapsedOptOut]



--@ 26057 26093 17500 | 交易早十日，核实后五日才传送且同日通知；用收到或登记簿写入日替代交易日会错误漏掉这条路径 | 合格且无退出，交易当天核实，五日用规章作情境参数，登记簿迟录不预判现场处理
theorem delayedRecord :
    eligibleTxn true false 0 10 ∧ ¬ eligibleTxn true false 5 10 ∧
    ¬ elapsedOptOut 5 10 ∧ elapsedOptOut 5 27 := by decide


def safeHarbors (asserted accepted : Bool) := (!asserted, !accepted)
--@ 26093 26613 | 不合格者被自动登记，单凭登记不能认定谎称公民与无过错两保护恰在主动声称和主动接受不同值时分离 | 只比较第65条两保护，不以保护缺失推定第56章第8条犯罪，明知虚假另查
theorem differentAssents (a b : Bool) :
    ((safeHarbors a b).1 ≠ (safeHarbors a b).2) ↔ a ≠ b := by
  cases a <;> cases b <;> decide


abbrev avrFalse (knowingly falseInfo : Bool) :=
  knowingly = true ∧ falseInfo = true
--@ 26093 26613 | 在无人提供虚假信息的自动错登下，无主动确认者享两项保护且不满足明知提供虚假信息分支 | 不排除其他独立行为，绝不由删去任一保护反推责任
theorem passiveError (k : Bool) :
    safeHarbors false false = (true,true) ∧ ¬ avrFalse k false := by
  simp [safeHarbors, avrFalse]


abbrev periodic (rmv designated : Bool) (months : Nat) :=
  (rmv = true ∨ designated = true) → months ≤ 2
--@ 26094 | 把车管局或指定机构的至少每两月电子报送频率扩至全部机构，误报恰在未指定的非车管局且间隔超过两月 | 按整月同日计算，已满足按需提供的一般义务；不由频率推论可发送保密资料
theorem designatedOnly (r d : Bool) (n : Nat) :
    (periodic r d n ∧ ¬ n ≤ 2) ↔ r = false ∧ d = false ∧ 2 < n := by
  cases r <;> cases d <;> simp [periodic]


abbrev coordinator (agency written : Bool) (workdays : Nat) :=
  workdays ≤ 15 ∧ (agency = true → written = true)
--@ 17496 | 同一补任日满足当地协调人而不满足机构协调人明示形式条件恰为十五工作日内未书面指定 | 仅比较本条形式与期限，其他任命和通报要求均满足
theorem appointment (w : Bool) (n : Nat) :
    (coordinator false w n ∧ ¬ coordinator true w n) ↔ n ≤ 15 ∧ w = false := by
  cases w <;> simp [coordinator]


abbrev noticeBoard (home s7 s8 s9 : Bool) :=
  home = true ∨ (s7 = true ∧ s8 = true ∧ s9 = true)
abbrev bipartisan (a b : Nat) := a+b = 2 ∧ a=b
--@ 26003 26050 | 特殊上门登记豁免三条张贴，但两人分属两党仍要求各一；普通登记办公室漏贴任一即不满足 | 固定第42A条已受理，通常办公室张贴应清晰显著，未判罚
theorem visitingPair (a b : Nat) (z : Bool) :
    (noticeBoard true true true z ∧ ¬ noticeBoard false true true z ∧ bipartisan a b)
    ↔ z = false ∧ a = 1 ∧ b = 1 := by
  cases z <;> simp [noticeBoard,bipartisan] <;> omega


abbrev aidFalse (aid knowing willful falseAff oath cert : Bool) :=
  aid = true ∧ (knowing = true ∨ willful = true) ∧
  (falseAff = true ∨ oath = true ∨ cert = true)
--@ 26612 26613 | 协助故意虚假资格宣誓不以协助者自己提供自动登记虚假资料为必要 | 固定主行为故意、协助与资格关联，后者仅取本人提供虚假资料的一个分支，不排其他共犯路径
theorem aidDistinct (aid k : Bool) :
    (aidFalse aid k true false true false ∧ ¬ avrFalse k false) ↔
      aid = true := by simp [aidFalse,avrFalse]


abbrev campaign (candidate agent solicit literature : Bool) :=
  (candidate = true ∨ agent = true) ∧ (solicit = true ∨ literature = true)
abbrev disturbance (defied interrupted : Bool) :=
  defied = true ∨ interrupted = true
--@ 26077 26614 | 登记办公室内受托者只散发竞选材料即可命中竞选禁令，未抗命也未干扰时不命中秩序条款 | 固定正在办理登记，未认定事实中的散发行为必属或必不属干扰
theorem quietLeaflet (a l : Bool) :
    (campaign false a false l ∧ ¬ disturbance false false)
      ↔ a = true ∧ l = true := by simp [campaign, disturbance]


abbrev jointPenalty (fine months : Nat) :=
  0 < fine ∧ fine ≤ 10000 ∧ 0 < months ∧ months ≤ 60
abbrev singlePenalty (cap term fine months : Nat) :=
  (0 < fine ∧ fine ≤ cap ∧ months = 0) ∨ (fine = 0 ∧ 0 < months ∧ months ≤ term)
--@ 26612 26613 26614 26077 | 在有明确并罚文字的第8条取罚金及监禁正值时，不能直接套用另三条单项模板 | 按第7条和第52A条或为单选作文本模型，第9条仅罚金；未推论量刑裁量、一般法或数罪并罚
theorem sanctionForms (f m : Nat) (h : jointPenalty f m) :
    ¬ singlePenalty 1000 12 f m ∧ ¬ singlePenalty 100 12 f m ∧ ¬ singlePenalty 100 0 f m := by
  unfold jointPenalty at h
  unfold singlePenalty
  omega




-- Later amendment as an external comparator, not a new snapshot record.
-- St. 2026 c.282 §§5–7. Hold identity, oath, location and hours fixed.
abbrev dayOption (live meeting photo other : Bool) :=
  live = true ∧ meeting = false ∧ (photo = true ∨ other = true)
abbrev revisedWithFallback (arrival service : Nat) (live meeting photo other : Bool) :=
  revisedDayRule arrival service ∨ dayOption live meeting photo other
--@ 26028 26038 | 新时钟与选举日补办路径叠加时，已于十七时排队者中旧式文义分类与新路径不同的恰为十七时之后至二十时轮到者 | 2028年外部对照，固定预先排队者确已获机会，能补办不改变该组新规则下本已可登记的结果；只算可行性
theorem redundantForQueue (a b : Nat) (h : a ≤ 1020) (meeting photo other : Bool) :
    (revisedWithFallback a b true meeting photo other ∧ ¬ currentDayRule a b)
    ↔ 1020 < b ∧ b ≤ 1200 := by
  have avail : revisedDayRule a b := by unfold revisedDayRule inQueue; omega
  simp only [revisedWithFallback, avail, true_or, true_and]
  unfold currentDayRule inQueue; omega



--@ 26028 26038 | 旧式晚队机会在新规则消失的条件还要排除可在选举日凭任一合适材料另办的情形 | 同一人可且会按正确选区到场并满足宣誓等条件，材料指足以证明住址者；年会和特别镇民大会排除，忽略临时票与其他通道
theorem rescuedLateQueue (a b : Nat) (meeting photo other : Bool) :
    (currentDayRule a b ∧ ¬ revisedWithFallback a b true meeting photo other)
    ↔ 1020 < a ∧ a ≤ 1200 ∧ 1200 < b ∧
      (meeting = true ∨ (photo = false ∧ other = false)) := by
  have k := lateQueue a b
  unfold revisedWithFallback
  rw [not_or, ← and_assoc, k]
  cases meeting <;> cases photo <;> cases other <;> simp [dayOption]


--@ 26028 26038 | 十八时二十分到、二十时十分轮到的假设晚队者，新式排队路径不再覆盖而选举日其他有效住址证明路径可覆盖 | 建模输入晚到、服务在晚八点之后，仅设普通选举，未断言现实会开门到八点
theorem restored :
    currentDayRule 1100 1210 ∧ ¬ revisedDayRule 1100 1210 ∧
    revisedWithFallback 1100 1210 true false false true ∧
    ¬ revisedWithFallback 1100 1210 true true false true := by decide

end MA.Voting51

#print axioms MA.Voting51.queuedAtFive
#print axioms MA.Voting51.lateQueue
#print axioms MA.Voting51.queueDomain
#print axioms MA.Voting51.splitAndBusiness
#print axioms MA.Voting51.midday
#print axioms MA.Voting51.visitDeadline
#print axioms MA.Voting51.presidentialShift
#print axioms MA.Voting51.electorsOnly
#print axioms MA.Voting51.supplemental
#print axioms MA.Voting51.supplementalNextDay
#print axioms MA.Voting51.alternativeEvidence
#print axioms MA.Voting51.twoTimeBases
#print axioms MA.Voting51.closeMinute
#print axioms MA.Voting51.marriageAlone
#print axioms MA.Voting51.unreadable
#print axioms MA.Voting51.lateReadable
#print axioms MA.Voting51.missingSignature
#print axioms MA.Voting51.cureExample
#print axioms MA.Voting51.noticeLag
#print axioms MA.Voting51.preregCure
#print axioms MA.Voting51.agencyBoundary
#print axioms MA.Voting51.transmissionBoundary
#print axioms MA.Voting51.printIsNotFiling
#print axioms MA.Voting51.onlineBoundary
#print axioms MA.Voting51.preBand
#print axioms MA.Voting51.laterEligibility
#print axioms MA.Voting51.campusRoutes
#print axioms MA.Voting51.forwardNotEnroll
#print axioms MA.Voting51.destination
#print axioms MA.Voting51.copyAlone
#print axioms MA.Voting51.fourthRoute
#print axioms MA.Voting51.directCertificate
#print axioms MA.Voting51.publicDefault
#print axioms MA.Voting51.differentDeadlines
#print axioms MA.Voting51.fieldsAfterExpiry
#print axioms MA.Voting51.addressSurvives
#print axioms MA.Voting51.majorityFour
#print axioms MA.Voting51.endToEnd
#print axioms MA.Voting51.sameDay
#print axioms MA.Voting51.absenteeLeak
#print axioms MA.Voting51.inactiveOnly
#print axioms MA.Voting51.anonymousCheck
#print axioms MA.Voting51.registryTension
#print axioms MA.Voting51.datedInactive
#print axioms MA.Voting51.cityTown
#print axioms MA.Voting51.hearingPossible
#print axioms MA.Voting51.specialForum
#print axioms MA.Voting51.beforePoll
#print axioms MA.Voting51.challengeStages
#print axioms MA.Voting51.secondLetter
#print axioms MA.Voting51.portal
#print axioms MA.Voting51.extraTransmission
#print axioms MA.Voting51.sharedContest
#print axioms MA.Voting51.twoReports
#print axioms MA.Voting51.reportNotVerification
#print axioms MA.Voting51.oneChannel
#print axioms MA.Voting51.documentary
#print axioms MA.Voting51.protectedTransfer
#print axioms MA.Voting51.atCounter
#print axioms MA.Voting51.overlap
#print axioms MA.Voting51.delayedRecord
#print axioms MA.Voting51.differentAssents
#print axioms MA.Voting51.passiveError
#print axioms MA.Voting51.designatedOnly
#print axioms MA.Voting51.appointment
#print axioms MA.Voting51.visitingPair
#print axioms MA.Voting51.aidDistinct
#print axioms MA.Voting51.quietLeaflet
#print axioms MA.Voting51.sanctionForms
#print axioms MA.Voting51.redundantForQueue
#print axioms MA.Voting51.rescuedLateQueue
#print axioms MA.Voting51.restored
