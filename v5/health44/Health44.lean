import Std
namespace MA.Health44
-- Local governance. All facts other than the gates shown are fixed.
def cityChange (council mayor : Prop) := council ∧ mayor
def commissioner (degree : Prop) (years : Nat) :=
  (degree ∧ 2 ≤ years) ∨ 4 ≤ years

--@ 31595 31596 | 市议会表决获准却无市长批准时不能据此排除三人卫生委员会常制 | 城市无特别法且仅考虑采纳26A至E
theorem mayorStillNeeded (vote mayor : Prop) (h : vote) (n : ¬mayor) :
    ¬cityChange vote mayor ∧ vote := ⟨fun a => n a.2, h⟩

--@ 31597 | 有无公共卫生学位恰在满两年不足四年时改变任职资历结论 | 合格全职责任岗位年数，国籍医学院及注册资格已满足
theorem degreeWindow (y : Nat) :
    (commissioner True y ∧ ¬commissioner False y) ↔ 2 ≤ y ∧ y < 4 := by
  simp only [commissioner, true_and, false_and, false_or]
  omega

--@ 31596 31597 31599 | 市采纳替代制但首任人选仅三年又无公共卫生学位时不能据该人选资格触发旧职终止 | 无其他合格首任，限法定终止机制
theorem transitionGap : cityChange True True ∧ ¬commissioner False 3 := by
  simp [cityChange, commissioner]

--@ 31598 | 咨询会首届交错任期覆盖九席，名义任期席年少于九席全部三年 | 排除继任资格延迟与补缺
theorem staggeredSeats (one two three : Nat) (a : one = 3) (b : two = 3) (c : three = 3) :
    one + two + three = 9 ∧ one + 2*two + 3*three + 9 = 9*3 := by omega

--@ 31597 31600 | 明确兼职的助理和全职卫生专员可并存，但不能用助理例外免去专员全职要求 | 正常任命，仅考察工时条款
theorem staffHours (chief aid : Prop) :
    ((chief ∧ (aid ∨ True)) ∧ ¬(chief ∧ aid)) ↔ chief ∧ ¬aid := by grind

--@ 31601 | 单一适用基准下触发年度危险化学品名录的最小整数量为基准整除二再加一 | 已接受条款，统一整数精度，严格超过一半
theorem listingCut (level benchmark : Nat) :
    benchmark < 2*level ↔ benchmark / 2 + 1 ≤ level := by omega

--@ 31624 31625 3643 | 难以召集可支持委派却不足以启动卫生法典无事先听证的紧急令 | 委派合规，紧急状态与须免通常程序分列
theorem delegationGap (hard emergency dispense : Prop) (h : hard) (e : ¬emergency) :
    (emergency ∨ hard) ∧ ¬ (emergency ∧ dispense) := ⟨.inr h, fun x => e x.1⟩

--@ 31624 3643 | 同日采取紧急措施并送达，代理人按时报告而相对人末日申请时，两事件相差至少五天 | 已履行命令，连续日序，未设顺延
theorem reportLag (start report petition : Nat)
    (r : report ≤ start+2) (p : petition = start+7) : report+5 ≤ petition := by omega

def review (waived : Prop) (copy adopt : Nat) := copy ≤ adopt ∧ (waived ∨ copy+45 ≤ adopt)
def newspaper (first hearing : Nat) (weeks : Prop) := weeks ∧ first+14 ≤ hearing

--@ 31625 | 农委会过半豁免只在交付草案至未满45日区间改变审议时间门槛 | 有法定农委会及受影响事项，按完整保留审查期解释
theorem waiverWindow (copy adopt : Nat) :
    (review True copy adopt ∧ ¬review False copy adopt) ↔ copy ≤ adopt ∧ adopt < copy+45 := by
  simp [review]
  omega

--@ 31625 | 农业与地下排污规则重叠，同日交草案并首刊且最早听证时，未豁免审查仍需至少31日 | 连续两周登报，审查期完整保留，不排除听证后另需陈述或修订
theorem reviewTail (start hearing adopt : Nat) (h : hearing = start+14)
    (r : review False start adopt) : hearing+31 ≤ adopt := by
  simp [review] at r
  omega

--@ 31625 31628 | 适用同一报纸的排污和空气规则中，提前十四日仅一次刊登均不能满足双周条件 | 有符合两条要求报纸，限听证预告
theorem singleIssue (start hearing : Nat) (h : start+14 ≤ hearing) :
    start+14 ≤ hearing ∧ ¬newspaper start hearing False := ⟨h, fun x => x.1⟩

--@ 31625 31628 | 已作双周预告并开听证，空气规则即便获批也欠生效公告 | 有适格报纸，排污听证预告不替代空气规则最终公布
theorem approvalGap (d : Nat) (approved finalPublication : Prop) (ok : approved) :
    (newspaper d (d+14) True ∧ ¬(approved ∧ finalPublication)) ↔ ¬finalPublication := by
  simp [newspaper,ok]

def transport (exempt permit collected registered conforms : Prop) :=
  exempt ∨ permit ∨ (¬collected ∧ registered ∧ conforms)

--@ 31626 31627 | 普通车无证而登记并遵守过境规则时，只有本地收集才落入该无证处罚前提 | 固定一市，无车辆豁免，未评价其他违规
theorem throughOnly (localPickup : Prop) :
    ¬transport False False localPickup True True ↔ localPickup := by simp [transport]

--@ 31626 | 对非豁免本地收集者，跨年且未续证时登记和转让获准均不能延长原证 | 按公历年，无另证，比较作业年份
theorem annualExpiry (issued use : Nat) (h : issued < use) :
    ¬transport False (issued = use ∧ True) True True True := by
  simp [transport]; omega

--@ 31628 | 初犯与再犯的罚款区间仅在五千美元重合 | 按各一个违法日单独比较
theorem penaltyOverlap (fine : Nat) :
    ((1000 ≤ fine ∧ fine ≤ 5000) ∧ (5000 ≤ fine ∧ fine ≤ 10000)) ↔ fine = 5000 := by omega

--@ 31628 31627 | 跨两日的空气违规即便间断，两次罚款下限合计仍至少比单次垃圾违规上限多五千 | 一初犯一再犯，无其他处罚
theorem separateDays (first later refuse : Nat) (a : 1000 ≤ first)
    (b : 5000 ≤ later) (c : refuse ≤ 1000) : refuse+5000 ≤ first+later := by omega

-- Sanitary code, chapter I
def stricter (power necessary expressBar conflicts : Prop) :=
  power ∧ necessary ∧ ¬expressBar ∧ ¬conflicts

--@ 3640 3641 31367 | 州域适用与地方从严可并存，法典适用本身不排除地方自主权 | 未明示限域，地方确有权限并认定必要，无法律冲突或明示排除
theorem localRoom (limited : Prop) (h : ¬limited) :
    ¬limited ∧ stricter True True False False := by simp [stricter,h]

--@ 3641 31367 | 即使未明示禁止必要的更严措施，若与州法冲突仍不能过关 | 地方权限独立成立，不把更严自动视作冲突
theorem conflictBarrier (bar conflict : Prop) (h : conflict) :
    ¬stricter True True bar conflict := by simp [stricter,h]

--@ 31367 3640 | 州域内无范围限制仍不使指定迟延生效的程序于备案即适用 | 采用较晚指定日期且无其他效力依据，限州卫生法典
theorem deferredApplication (file later now : Nat) (a : file ≤ now) (b : now < later) :
    file ≤ now ∧ ¬(later ≤ now ∧ ¬False) := by simp; omega

--@ 3642 3648 | 获令未出示时仍可能存在阻挠检查，但不足以触发出示后阻挠的罚款条款 | 合法检查且确有阻挠，不预测法院是否颁令
theorem presentWarrant (obstruct got shown : Prop) (a : obstruct) (b : got) (c : ¬shown) :
    (obstruct ∧ got) ∧ ¬(obstruct ∧ got ∧ shown) := by grind

--@ 31392 3642 | 法典检查受阻不必然满足地方妨害令状的必要性与拒绝进入组合 | 法典检查有授权，阻挠但无拒绝进入，区分申请渠道
theorem interferenceOnly (blocked need refused : Prop) (a : blocked) (b : ¬refused) :
    blocked ∧ ¬(need ∧ refused) := by grind

def takeover (answer insufficient elapsed : Prop) := (¬answer ∨ (answer ∧ insufficient)) ∧ elapsed

--@ 3644 31367 | 州接管门槛未过而合理时间已过时，报告与未认定措施不足必须并存 | 限已正式通知的推定失败路径，非穷尽性
theorem responseTest (answer bad : Prop) :
    ¬takeover answer bad True ↔ answer ∧ ¬bad := by unfold takeover; grind

--@ 3644 | 未按请求书面报告虽可推定失败，却不能单独代替接管前合理时间 | 已触发书面报告义务，两个时间判断分开
theorem lapseIndependent (bad : Prop) : ¬takeover False bad False ∧ takeover False bad True := by
  simp [takeover]

def published (posted : Prop) (days : Nat) := posted ∧ 3 ≤ days ∧ days ≤ 5

--@ 3645 31362 | 双重适用且具备公告资格时，张贴后五日窗口内至多漏两日方满足两条公告频率 | 业主住址去向均不明，合格报纸，公告天数不按份数
theorem missedIssues (run missed : Nat) (h : run+missed = 5) :
    published True run ↔ missed ≤ 2 := by simp [published]; omega

--@ 3645 31362 | 州内已知相对人用仅认证邮件并请求回执可过法典默认邮寄门槛却不过妨害令挂号门槛 | 独立比较，排除其他送达，未判竞合效力
theorem certifiedGap (registered certified receipt : Prop) (r : receipt) :
    (((registered ∨ certified) ∧ receipt) ∧ ¬(registered ∧ receipt)) ↔
      certified ∧ ¬registered := by grind

def ordinary (served filed hearing : Nat) (extended : Prop) :=
  served ≤ filed ∧ filed ≤ served+7 ∧ filed ≤ hearing ∧ (hearing ≤ served+30 ∨ extended)
def emergency (served compliance filed hearing : Nat) :=
  served ≤ filed ∧ compliance ≤ filed ∧ filed ≤ served+7 ∧ filed ≤ hearing ∧ hearing ≤ filed+10

--@ 3637 3643 3646 | 合规紧急听证日程必过普通无延期时间筛选，且比普通最晚日期至少早十三日 | 已书面申请，第一章补充程序，紧急须尽快另审，日期按完整天，无其他特别条款
theorem accelerated (s c f h : Nat) (e : emergency s c f h) :
    ordinary s f h False ∧ h+13 ≤ s+30 := by
  unfold emergency at e
  simp [ordinary]; omega

--@ 3643 3646 | 末日申请且当日履行，普通日程可行而紧急不可行的听证日恰在送达后18至30日 | 无延期，申请当日先履行，限外部期限
theorem divergentDays (s h : Nat) :
    (ordinary s (s+7) h False ∧ ¬emergency s (s+7) (s+7) h) ↔
    s+18 ≤ h ∧ h ≤ s+30 := by
  simp [ordinary, emergency]; omega

--@ 3643 | 履行晚于送达后第七日则无同时满足履行前置和申请时限的日程 | 字面合取读法，不论其他救济
theorem lateCompliance (s c f h : Nat) (a : s+7 < c) : ¬emergency s c f h := by
  unfold emergency; omega

--@ 3646 | 超过普通三十日上限的有效日程要求获准延期且申请仍必须按期 | 延期含当事人申请、充分理由、委员会认可且时长合理
theorem extensionScope (s f h : Nat) (ok : Prop) (a : ordinary s f h ok)
    (b : s+30 < h) : ok ∧ f ≤ s+7 := by
  exact ⟨a.2.2.2.resolve_left (by omega), a.2.1⟩

--@ 3646 3647 | 听证后部分维持的终局命令可同时引出每日违反与司法救济路径 | 后续逐日未履行，受侵害者与有权法院，未假定自动中止
theorem courtAndDefault (petition sustained finalOrder aggrieved : Prop)
    (s : sustained) (f : finalOrder) (a : aggrieved) :
    (¬petition ∨ sustained) ∧ (finalOrder ∧ aggrieved) := by grind

--@ 3648 31367 | 普通卫生命令两日定罪罚金可超过一般单一违法的授权上限而两项均在界内 | 两个独立违法日，排除特别废物条款
theorem twoConvictions : ∃ x y : Nat, (10 ≤ x ∧ x ≤ 500) ∧ (10 ≤ y ∧ y ≤ 500) ∧ 500 < x+y :=
  ⟨250,251,by decide⟩

--@ 3648 31366 | 排水条例已有明确制裁时不可仅因金额也落入普通区间便套用法典兜底罚 | 假定同一法典违反另有该明确处罚，非命令不履行
theorem fallbackBlocked (x : Nat) (other : Prop) (h : 10 ≤ x) (j : x ≤ 100) :
    ((10 ≤ x ∧ x ≤ 500) ∧ ¬(¬other ∧ 10 ≤ x ∧ x ≤ 500)) ↔ other := by
  have b : x ≤ 500 := by omega
  simp [h,b]

--@ 3649 | 个案明显不公不足以突破最低标准精神，授予后公示副本与报备也不能弥补该冲突 | 限第一章，实体条件与文书义务分开
theorem varianceLimit (unjust clashes writing publicCopy filed : Prop) (h : clashes) :
    ¬((unjust ∧ ¬clashes) ∧ writing ∧ publicCopy ∧ filed) := by grind

--@ 3649 3645 3646 | 未在授予中保留变更条件时，只作合格公告送达仍缺听证机会 | 公告资格成立，拟撤销且无授予条款可依
theorem hearingStillNeeded (reserved heard : Prop) (days : Nat)
    (n : ¬reserved) (a : 3 ≤ days) (b : days ≤ 5) :
    ¬(reserved ∨ (published True days ∧ heard)) ↔ ¬heard := by
  simp [published,n,a,b]

def surviving (writtenRule invalidRule : Nat) (writing : Prop) :=
  writtenRule ≠ invalidRule → writing

--@ 3650 3649 | 单独撤掉另一条款不会自动取消个案变通的书面要求 | 假设仅不相干条款失效，限法典可分割文本
theorem severedWriting (writtenRule invalidRule : Nat) (writing : Prop)
    (other : writtenRule ≠ invalidRule) : surviving writtenRule invalidRule writing ↔ writing := by
  simp [surviving,other]

-- Nuisance and local administration
-- This tests only excluded activity and the pending-review stay, not authority to execute.
def activeFarmOrder (excluded filed : Prop) (day : Nat) :=
  ¬excluded ∧ ¬(filed ∧ day ≤ 10)

--@ 31359 31364 | 农场单独受保护的正常噪音不能借不提复审恢复一般妨害路径 | 无其他妨害事实，仅考察所列正常农作噪音
theorem farmExclusion (filed : Prop) (day : Nat) :
    ¬activeFarmOrder True filed day := by simp [activeFarmOrder]

--@ 31361 31364 | 普通默认一日已满但农场复审申请仍可中止的整数日恰为第二至第十日 | 同日收件且通知有效，无替代合理时限，未受保护事项，适格申请尚待裁定
theorem reviewSuspension (day : Nat) :
    (24 < day*24 ∧ ¬activeFarmOrder False True day) ↔ 2 ≤ day ∧ day ≤ 10 := by
  simp [activeFarmOrder]; omega

--@ 31362 31364 3646 | 同日合法送达后第八至第十日，农场特别司法审查与普通卫生法典听证申请出现时差 | 不合并两类程序，排除特别听证时限
theorem petitionDifference (day : Nat) :
    (¬activeFarmOrder False True day ∧ ¬ordinary 0 day day False) ↔
    8 ≤ day ∧ day ≤ 10 := by simp [activeFarmOrder,ordinary]; omega

def removalDebt (failed finished accounted : Prop) := failed ∧ finished ∧ accounted
--@ 31361 31363 | 已清除并交账的违反者有费用债务却未触发明知逐日罚的情形恰是缺少明知 | 限不遵令清除的实际费用与明知罚条件
theorem debtNotForfeit (failed knew : Prop) :
    (removalDebt failed True True ∧ ¬(failed ∧ knew)) ↔ failed ∧ ¬knew := by
  unfold removalDebt; grind

--@ 31363 | 明令后仍不履行且委员会已清除，但未向合格收件人交账时费用债务要件未齐 | 以完成和交账共同成立为界，无留置权判断
theorem accountDate (finish bill now : Nat) (h : finish ≤ now) (b : now < bill) :
    ¬removalDebt True (finish ≤ now) (bill ≤ now) ∧
      removalDebt True (finish ≤ bill) (bill ≤ bill) := by
  simp [removalDebt]; omega

--@ 31360 | 已按业主选项另供合格水源而未停用时，不能按两项均须满足的读法认定故意不履行 | 有效书面命令，二择一解释，未评价继续用水的其他限制
theorem waterOptions (stop safe : Prop) :
    ((stop ∨ safe) ∧ ¬(stop ∧ safe) ∧ ¬stop) ↔ safe ∧ ¬stop := by grind

--@ 31365 31366 | 假设接受且恰千人的镇在相邻公用下水道情形仍可有排水规章权而未达到粪坑条款人口门槛 | 镇非城市，仅比较人口不推断能否有效接受，土地同时符合两项位置要求
theorem townPopulation (pop : Nat) (h : pop = 1000) (abuts : Prop) (a : abuts) :
    abuts ∧ ¬(abuts ∧ 1000 < pop) := by simp [a,h]

--@ 31366 | 持牌工匠与一般人都须遵守非资质排水规则，差别只在资质规则 | 持牌者属第142章两类之一，规章权及有效范围已成立
theorem plumberScope (qualification : Prop) :
    ((¬(False ∧ qualification)) ∧ ¬(¬(True ∧ qualification))) ↔ qualification := by simp

--@ 31368 | 在人工水域例外中，项目配备义务不触发但家长提供合格装置仍不得被拒 | 适格儿童项目及有风险未成年人，已批准型号一至三，不涉及水域安全建议
theorem parentSupply (artificial : Prop) (kind : Nat) (lo : 1 ≤ kind) (hi : kind ≤ 3) :
    (¬(¬artificial ∧ 1 ≤ kind ∧ kind ≤ 3) ∧ (1 ≤ kind ∧ kind ≤ 3)) ↔ artificial := by
  simp [lo,hi]

--@ 31602 | 兼任卫生委员会的镇行政机构中，涉案安装委员回避不足以让原委员会自行检查 | 接受条款，自己或列举关系人施工，两条外部替代路径均无
theorem recusalNotInspection (participates other special : Prop)
    (a : ¬participates) (b : ¬other) (c : ¬special) :
    ¬participates ∧ ¬(¬participates ∧ (other ∨ special)) := by grind

--@ 31595 31603 | 三人制城市委员会主席与另选书记员不可同人 | 主席由委员中选出，城市书记员不得为委员，无替代组织
theorem chairDistinct (member : Nat → Prop) (chair clerk : Nat)
    (h : member chair) (k : ¬member clerk) : chair ≠ clerk := by
  intro e; exact k (e ▸ h)

--@ 31604 | E型章程城市有出席多数却无全员多数的赞成票恰落入两种半数之间 | 非Barnstable，至少两地，其他表决齐备，比较票数非推定法定人数
theorem councilDenominator (present allSeats yes : Nat) :
    (present < 2*yes ∧ ¬allSeats < 2*yes) ↔
    present/2 < yes ∧ yes ≤ allSeats/2 := by omega

--@ 31604 31597 | 无公共卫生学位的医师可过跨市兼任经验门槛却不过专员年限的范围为满二不足四年 | 无研究生训练，书面许可及其他条件齐，无地区联盟且在适用地域，同一合格全职经历
theorem sharedOfficer (y : Nat) :
    (2 ≤ y ∧ ¬commissioner False y) ↔ y = 2 ∨ y = 3 := by
  simp [commissioner]; omega

-- Existence of an accelerated hearing schedule with additional preparation assumptions.
def feasible (s c prep : Nat) := ∃ f h, emergency s c f h ∧ f + prep ≤ h

--@ 3643 | 最早可履行日与申请后最短准备日共同决定紧急听证可排期性 | 连续日序且允许当天申请，用参数测试准备期，并非法定额外要求
theorem scheduleExists (s c prep : Nat) :
    feasible s c prep ↔ c ≤ s+7 ∧ prep ≤ 10 := by
  constructor
  · rintro ⟨f,h,e,b⟩
    unfold emergency at e
    omega
  · intro a
    refine ⟨s+7,s+7+prep,?_,Nat.le_refl _⟩
    unfold emergency
    omega

--@ 3646 | 把普通三十日误从申请起算会放宽普通上限，末日申请时多出的整日恰七个 | 无获准延期，比较送达与申请两个起点
theorem wrongOrigin (s h : Nat) :
    ((s+7 ≤ h ∧ h ≤ s+7+30) ∧ ¬ordinary s (s+7) h False) ↔
    s+31 ≤ h ∧ h ≤ s+37 := by simp [ordinary]; omega

--@ 3643 3646 | 末日申请，第十八日听证满足普通而不满足紧急听证期限 | 送达日计零且第七日先履行
theorem dayEighteen : ordinary 0 7 18 False ∧ ¬emergency 0 7 7 18 := by
  exact (divergentDays 0 18).mpr (by decide)

--@ 31625 | 只投赞成票的人恰占全体一半即使超过出席半数也不足豁免审查 | 按全体成员过半解释，未计特殊表决规则，草案已交且未满45日
theorem commissionTie (yes seats present copy adopt : Nat)
    (a : 2*yes = seats) (b : present < seats) (c : adopt < copy+45) :
    present < 2*yes ∧ ¬review (seats < 2*yes) copy adopt := by
  unfold review
  omega

--@ 31628 | 初日加两个后续日的合计严格高于任何单日处罚，包括单独再犯上界 | 分属三个违法日，按日计算，一初两后
theorem threeAirDays (first second third one : Nat)
    (x : 1000 ≤ first) (y : 5000 ≤ second) (z : 5000 ≤ third) (m : one ≤ 10000) :
    one + 1000 ≤ first + second + third := by omega

--@ 31361 3648 | 单日明知违反妨害令的上限等于两个普通法典命令违反日的罚金之和当且仅当两者封顶 | 独立假设，不假定两制度可并罚
theorem doubleCap (x y : Nat) (a : 10 ≤ x) (b : x ≤ 500) (c : 10 ≤ y) (d : y ≤ 500) :
    (x + y = 1000 ∧ 20 ≤ x+y) ↔ x = 500 ∧ y = 500 := by omega
end MA.Health44
#print axioms MA.Health44.mayorStillNeeded
#print axioms MA.Health44.degreeWindow
#print axioms MA.Health44.transitionGap
#print axioms MA.Health44.staggeredSeats
#print axioms MA.Health44.staffHours
#print axioms MA.Health44.listingCut
#print axioms MA.Health44.delegationGap
#print axioms MA.Health44.reportLag
#print axioms MA.Health44.waiverWindow
#print axioms MA.Health44.reviewTail
#print axioms MA.Health44.singleIssue
#print axioms MA.Health44.approvalGap
#print axioms MA.Health44.throughOnly
#print axioms MA.Health44.annualExpiry
#print axioms MA.Health44.penaltyOverlap
#print axioms MA.Health44.separateDays
#print axioms MA.Health44.localRoom
#print axioms MA.Health44.conflictBarrier
#print axioms MA.Health44.deferredApplication
#print axioms MA.Health44.presentWarrant
#print axioms MA.Health44.interferenceOnly
#print axioms MA.Health44.responseTest
#print axioms MA.Health44.lapseIndependent
#print axioms MA.Health44.missedIssues
#print axioms MA.Health44.certifiedGap
#print axioms MA.Health44.accelerated
#print axioms MA.Health44.divergentDays
#print axioms MA.Health44.lateCompliance
#print axioms MA.Health44.extensionScope
#print axioms MA.Health44.courtAndDefault
#print axioms MA.Health44.twoConvictions
#print axioms MA.Health44.fallbackBlocked
#print axioms MA.Health44.varianceLimit
#print axioms MA.Health44.hearingStillNeeded
#print axioms MA.Health44.severedWriting
#print axioms MA.Health44.farmExclusion
#print axioms MA.Health44.reviewSuspension
#print axioms MA.Health44.petitionDifference
#print axioms MA.Health44.debtNotForfeit
#print axioms MA.Health44.accountDate
#print axioms MA.Health44.waterOptions
#print axioms MA.Health44.townPopulation
#print axioms MA.Health44.plumberScope
#print axioms MA.Health44.parentSupply
#print axioms MA.Health44.recusalNotInspection
#print axioms MA.Health44.chairDistinct
#print axioms MA.Health44.councilDenominator
#print axioms MA.Health44.sharedOfficer
#print axioms MA.Health44.scheduleExists
#print axioms MA.Health44.wrongOrigin
#print axioms MA.Health44.dayEighteen
#print axioms MA.Health44.commissionTie
#print axioms MA.Health44.threeAirDays
#print axioms MA.Health44.doubleCap
