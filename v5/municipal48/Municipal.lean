import Std
namespace MA.Municipal48.Municipal
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section1B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section23C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section54A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section61A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81AA
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81BB
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81EE
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81FF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81GG
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter41/Section81Z

/- Calendar inputs are independent elapsed day, month or year counts as
   tagged. Approval, eligibility, effective date and recording are separate. -/
def halfVote (eligible yes : Nat) := eligible < 2*yes
def twoThirds (eligible yes : Nat) := 2*eligible ≤ 3*yes
def compel (electors signed lead : Nat) :=
  100≤lead ∧ (200≤signed ∨ electors≤5*signed)

--@ 25043 | 选举委员空缺，登记人数不超一千时强制召集门槛等于五分之一向上取整并须提前百日 | §10实际空缺或未选出，书面请求合格；自愿召集另论
theorem integerPetition (n s d : Nat) (h : n≤1000) :
    compel n s d ↔ 100≤d ∧ (n+4)/5≤s := by unfold compel; omega

--@ 25043 | 超千人镇两百签名可不足五分之一仍触发，提前九十九日则不能强制 | 距下次年度选举日数，限剩余委员的法定义务
theorem cappedPetition (n : Nat) (h : 1000<n) :
    compel n 200 100 ∧ 5*200<n ∧ ¬compel n 200 99 := by unfold compel; omega

def warrant (voters signers lead : Nat) := voters≤10*signers ∧ 60≤lead

--@ 25043 25156 | 两千人以上镇，职责转移议题请愿与空缺补选请求所需签名在两千人相等，更多时前者较高 | 登记选民与合格选民人数假设相同，法定议题，两项分别提前一百日，非会议表决路径
theorem crossThreshold (n : Nat) (h : 2000≤n) :
    compel n 200 100 ∧ (warrant n 200 100 ↔ n=2000) := by
  unfold compel warrant; omega

def scheduled (filed effective notice nomination election : Nat) :=
  filed≤effective ∧ effective≤election ∧ notice+15≤nomination ∧ nomination≤election

--@ 25043 25083 | 已备案的定日辞任可预先排选，但投票日下界同时受辞任生效日及提名时序约束 | §109与10已认证，无初选，假定提名截止不晚于选举且公告距其至少十五日
theorem laterVacancy (f e n c poll : Nat) (hf : f≤e) (hn : n+15≤c) :
    scheduled f e n c poll ↔ max e c≤poll := by unfold scheduled; omega

--@ 25043 25083 | 已提前十五天公告仍不能在辞任生效前一日补选 | 镇书记已收件并认证未来空缺，具体相对日序
theorem premature :
    ¬scheduled 1 60 10 25 59 ∧ scheduled 1 60 10 25 60 := by
  unfold scheduled; omega

def jointFill (elapsedMonths noticeDays eligible yes : Nat) :=
  elapsedMonths≤1 ∧ 7≤noticeDays ∧ halfVote eligible yes

--@ 25085 25252 | 五人民选规划委员会缺一人，三名镇委员与余四人联合补缺至少四票 | §§11、81A 非比例代表，及时书面通知及一周预告、七人均有投票权，登记选民临时任至下次年选
theorem vacantPlanning (yes : Nat) :
    jointFill 1 7 (3+(5-1)) yes ↔ 4≤yes := by unfold jointFill halfVote; omega

def residencyGate (temporary registered resident : Prop) :=
  temporary ∨ (registered ∧ resident)

--@ 25085 25132 | 同为补缺，普通§11被任者须为本镇登记选民，临时书记明文免居住与登记 | 比较§11普通适格职位（本镇登记含居住）和§14正式委任临时书记，不推其他资格
theorem temporaryClerk (registered resident : Prop) :
    residencyGate True registered resident ∧ ¬residencyGate False registered resident ↔
    ¬registered ∨ ¬resident := by unfold residencyGate; grind

def withinTen (trigger filed : Nat) := trigger≤filed ∧ filed≤trigger+10

--@ 25125 25130 | 镇书记从当选、市书记从具备任职资格起十日缴保证，同日当选后延迟就任可仅符合市期限 | 非波士顿，假设同日选举，两职位比较，镇续保另算，市保证类型另核
theorem clerkBonds (e q : Nat) (h : e<q) :
    withinTen q (q+10) ∧ ¬withinTen e (q+10) := by unfold withinTen; omega

def oathFlow (sworn sent reported : Nat) :=
  sworn≤sent ∧ sent≤sworn+7 ∧ sworn≤reported ∧ reported≤sworn+7

--@ 25133 25135 | 治安法官主持镇警员宣誓，证书退回与书记对外报送若同日触发，不能相继各用七天 | 非萨福克县，任职资格同日完成，对外同时报法院书记及县警长
theorem parallelWeek (s : Nat) :
    oathFlow s (s+7) (s+7) ∧ ¬oathFlow s (s+7) (s+14) := by unfold oathFlow; omega

def contractCopies (clerk auditor : Nat) := clerk≤7 ∧ auditor≤7

--@ 25136 | 城市合同双报送以较迟者计，只有一处在一周内不足 | §17从执行日起，正文或副本，加项宣誓与半年索引另核
theorem bothOffices (c a : Nat) : contractCopies c a ↔ max c a≤7 := by
  unfold contractCopies; omega

--@ 25136 25172 | 违反城市合同归档与评估前未宣誓两罚额的正数交集为十至五十美元 | 独立违法情形，仅比较成文金额，非合并处罚
theorem fines (x : Nat) :
    (10≤x ∧ x≤100) ∧ (0<x ∧ x≤50) ↔ 10≤x ∧ x≤50 := by omega

def conversion (special : Prop) (lead meeting cast yes total : Nat) :=
  (special → 60≤lead) ∧ halfVote cast meeting ∧ halfVote total yes

--@ 25153 | 特别镇会恰提前六十日通过民选转任命，年选答案平票仍不能转换，空白票不入分母 | §1B适格职位，不含镇委员、学校委员会，两次多数分别计算，五十一票镇会中二十六赞成
theorem ballotTie (yes : Nat) :
    conversion True 60 26 51 yes 100 ↔ 51≤yes := by unfold conversion halfVote; omega

--@ 25154 25238 | 使用官方选票调整三人委员会至单一官员，六十日整符合一般提前量却不满足特别即时转换的严格大于 | §2末句与§7，假定年会和年选同日，不判延至哪一届
theorem strictSixty (lead : Nat) :
    60≤lead ∧ ¬(60<lead) ↔ lead=60 := by omega

--@ 25219 25238 | 会前至少三十日撤回官方选票制与改变官方选举职务的六十日门槛有三十日差 | 非年会本身，前者须三分之二票，假设三十人表决
theorem rescindBallots (d y : Nat) :
    (30≤d ∧ twoThirds 30 y) ∧ ¬(60≤d) ↔ 30≤d ∧ d≤59 ∧ 20≤y := by
  unfold twoThirds; omega

def reverseChoice (years lead : Nat) := 3≤years ∧ 60≤lead

--@ 25156 25159 | 已经§21转移的职责，重新选举原职位的撤回表决需同时满三年且领先年选六十日 | §23全部或部分撤回，原决议有效期间与年选日期分别算
theorem restoreElection :
    ¬reverseChoice 2 90 ∧ ¬reverseChoice 3 59 ∧ reverseChoice 3 60 := by
  unfold reverseChoice; omega

def policeHearing (accepted under21 removed notRenewed : Prop) :=
  accepted ∧ under21 ∧ (removed ∨ notRenewed)

--@ 25156 25157 25158 | 依§21委任的警察主管即便以不续任代免职，在采纳§21A处也须先听证 | 限§21A专门拟制，§22一般任至撤职，不推有固定任期
theorem nonrenewal (accept mode : Prop) :
    policeHearing accept mode False True ↔ accept ∧ mode := by simp [policeHearing]

def administrator (term : Nat) (elected consistent approved : Prop) :=
  (term=1 ∨ term=3) ∧ ¬elected ∧ consistent ∧ approved

--@ 25160 25162 | 镇行政主管任期不能在一至三年之间任选，兼任经许可相容委任职亦不得兼镇民选职 | 已由镇会授权镇委员任免，另职由其他机关委任且已获批准，不涉§23D特殊兼任
theorem dualOffice : administrator 3 False True True ∧
    ¬administrator 2 False True True ∧ ¬administrator 1 True True True := by
  simp [administrator]

def townAssessors (n : Nat) := n=1 ∨ n=3 ∨ n=5
def cityAssessors (n : Nat) := townAssessors n ∨ n=7 ∨ n=9
def under26 (n : Nat) := n=3 ∨ n=5

--@ 25164 25168 25156 | 镇一般评税人数与§21授权镇委员委任的评税委员会人数差集恰为一人 | §§24、26，仅职位数，非镇委员自行兼任
theorem boardCount (n : Nat) :
    townAssessors n ∧ ¬under26 n ↔ n=1 := by unfold townAssessors under26; omega

--@ 25164 | 非波士顿城市可比镇多选七人或九人规模，任一规模均未解除评税与收税兼任禁止 | §24限制也含副收税员，人数集合不适用波士顿
theorem citySizes (n : Nat) :
    cityAssessors n ∧ ¬townAssessors n ↔ n=7 ∨ n=9 := by unfold cityAssessors townAssessors; omega

def removal25 (cause hearing : Prop) := cause ∧ hearing

--@ 25166 25167 | 镇采纳任命评税员路径的明文有因听证条件不应与助理评税一年任期自动续任混用 | §25及25A非波士顿，分别审查前者撤职与后者届满前一个月无继任者且未提前免职
theorem distinctPosts (cause successor removedEarly : Prop) :
    ¬removal25 cause False ∧ (¬successor ∧ ¬removedEarly) ↔
    ¬(successor ∨ removedEarly) := by simp [removal25]

--@ 25155 25171 25172 | 镇委员兼行评税及协助估价者均须先完成评税誓言，已任职者原誓言时点不能替代 | 假定本人属§29估价参与者，时间戳，另核镇委员任职誓言
theorem assessorOath (general assessor work : Nat) (h : general<work) (k : work≤assessor) :
    general<work ∧ ¬(assessor<work) := by omega

def separateCounsel (maintains appropriated : Prop) :=
  ¬maintains ∨ appropriated

--@ 25169 | 已设镇法律顾问时，评税机关另聘代理参加58A程序须有专项涵盖拨款 | 仅镇案例，市不援用末句，沿用原顾问的费用另核
theorem counsel (p : Prop) : separateCounsel True p ↔ p := by simp [separateCounsel]

def newBoard (population : Nat) (existing : Prop) := 10000≤population ∧ ¬existing
def selectmenInstead (population : Nat) (authorized : Prop) := population<10000 ∧ authorized

--@ 25239 25252 | 无规划委员会的镇恰达一万人须建新制委员会，旧§70超过一万的措辞不能用来再设旧制机构 | 1936年12月31日后，§81A授权代行限不足一万
theorem population :
    newBoard 10000 False ∧ ¬selectmenInstead 10000 True ∧ ¬(10000<10000) := by
  simp [newBoard,selectmenInstead]

def legacy (created takeover now : Nat) := created≤19361231 ∧ now<takeover

--@ 25239 25252 25254 | 合格存续旧规划委员会至新制成员就职才移交，设立表决日可早于权力切换 | 日期YYYYMMDD，旧板在1936末存续、新板依法设立且无其他中止，§81B含待办事项
theorem handover (vote takes : Nat) (h : vote<takes) :
    legacy 19361231 takes vote ∧ ¬legacy 19361231 takes takes := by
  unfold legacy; omega

def boardSize (members : Nat) := 5≤members ∧ members≤9
def endorsed (members signed : Nat) (authorized : Prop) :=
  halfVote members signed ∨ authorized

--@ 25252 25270 25274 25282 | §81A规划委员会在法定五至九人内，五名成员签字总能过多数，四名在八九人板须另有合格授权 | §81L、P、X限签署，另行授权须经多数署名通知两登记机关
theorem fiveSign (n : Nat) (h : boardSize n) :
    endorsed n 5 False ∧ (¬endorsed n 4 False ↔ 8≤n) := by
  unfold boardSize at h; simp [endorsed,halfVote]; omega

def waitsForBoard (referred reported : Prop) (elapsed : Nat) :=
  referred ∧ (reported ∨ 45≤elapsed)
def wayGate (official consistent referred reported : Prop) (elapsed : Nat) :=
  (official ∧ consistent) ∨ waitsForBoard referred reported elapsed

--@ 25264 25267 | 已有官方图但拟变更不符图，与尚无官方图时公共道路事项同需转交并等报告或四十五日 | §81G与81I，§81A委员会，限公共道路法定行为，另守一般道路法
theorem offMap (r p : Prop) (d : Nat) :
    wayGate True False r p d ↔ wayGate False True r p d := by simp [wayGate]

--@ 25262 25264 25267 | 规划委员会三十日未报可免改图偏离方案的特别票数要求，但不足以通过道路事项四十五日等待 | 两项分别转交且同日起算，持续未报，无其他例外，不推改图程序全部完成
theorem mapLag (d : Nat) :
    30≤d ∧ ¬wayGate True False True False d ↔ 30≤d ∧ d<45 := by
  simp [wayGate,waitsForBoard]

--@ 25262 25283 | 改图偏离方案按全体市议员算三分之二，分区内未列道路例外按出席且投票者计，可得相反答案 | 非免除情形，同九席六人参投，独立程序
theorem differentElectorate (yes : Nat) :
    twoThirds 6 yes ∧ ¬twoThirds 9 yes ↔ 4≤yes ∧ yes≤5 := by
  unfold twoThirds; omega

def publication (newspaper : Prop) (lead posted : Nat) (twice : Prop) :=
  (newspaper ∧ twice ∧ 14≤lead) ∨ (¬newspaper ∧ 14≤posted)

--@ 25253 25275 25278 | 上诉委员会、分区规则和正式方案听证，有报纸时张贴十四日不替代连续两周各登一次 | §81AA、Q、T 共同比较，非合并听证，其他邮件通知另核
theorem news (lead : Nat) (twice : Prop) :
    publication True lead 14 twice ↔ twice ∧ 14≤lead := by simp [publication]

--@ 25262 25278 | 改图听证十日与正式分区方案听证十四日首次刊登的间隔差恰有四个整日值 | 假定报纸合格且正式案两周各登一次，其余程序已具
theorem shortPublication (lead : Nat) :
    10≤lead ∧ ¬publication True lead 0 True ↔ 10≤lead ∧ lead≤13 := by
  simp [publication]; omega

def oldSuspension (statement prior rules : Prop) :=
  ¬(statement ∨ prior) ∨ ¬rules

--@ 25261 25272 25265 | 1954年过渡中先前合法通知可替代生效声明，仍不能替代规则副本 | §81EE六十日届满后尚未补办，旧委员会具有控制权；只论历史过渡
theorem transition (rules : Prop) :
    oldSuspension False True rules ↔ ¬rules := by simp [oldSuspension]

def modernEffect (accepted register landCourt rules : Prop) :=
  accepted ∧ register ∧ landCourt ∧ rules

--@ 25252 25272 25275 | 1954年元旦时未生效的镇后来建板、接受并采规则，仅通知契据登记处仍不够 | §81N、Q 假设非波士顿、非过渡，通知项含认证决议和规则副本
theorem bothRegistries (court : Prop) :
    modernEffect True True court True ↔ court := by simp [modernEffect]

def front (localWidth : Option Nat) (width : Nat) :=
  localWidth.getD 20 ≤ width
def frontPair (localWidth : Option Nat) (first second : Nat) :=
  front localWidth first ∧ front localWidth second

--@ 25270 25273 | 无地方宽度要求时两地块均临合格公共道路，默认二十英尺须逐块满足，不能合计抵销 | §81L非分区判定及§81O已批地块变动共同数值测试，排除建筑物例外和豁免
theorem lotPair (x y : Nat) :
    (frontPair none x y ↔ 20≤min x y) ∧ ¬frontPair none 19 21 ∧ 40≤19+21 := by
  simp [frontPair,front]; omega

--@ 25270 25273 | 地方另定十五英尺时默认二十英尺不额外叠加 | 同一合格道路及建房用途，按整数英尺，不判其他建筑许可
theorem localDisplaces (w : Nat) :
    front (some 15) w ∧ ¬front none w ↔ 15≤w ∧ w≤19 := by
  simp [front]; omega

def initialWay (isPublic approved adequateOld : Prop) := isPublic ∨ approved ∨ adequateOld
def revisedWay (isPublic approved : Prop) := isPublic ∨ approved

--@ 25270 25273 25281 | 只有生效时已存在且规划委员会认可的合格旧路，可满足初始排除条件却不足以援用已批方案免行动地块变更 | 非公路非已批图道路，宽度满足，限两段列举条件，路本身改变另须§81W
theorem oldRoad (p a o : Prop) :
    initialWay p a o ∧ ¬revisedWay p a ↔ o ∧ ¬p ∧ ¬a := by
  unfold initialWay revisedWay; grind

def concession (interest consistent : Prop) := interest ∧ consistent
def conditionsMarked (plan instrument referenced : Prop) := plan ∨ (instrument ∧ referenced)

--@ 25276 25279 25263 | 附条件通行豁免或卫生限制用独立文件时仍需图上提及，注册土地另须带入登记载体 | §81R、U、FF，仅比较图上记载，豁免的公益与目的相符均具，另件适当附具
theorem attached (ref : Prop) :
    concession True True ∧ conditionsMarked False True ref ↔ ref := by
  simp [concession,conditionsMarked]

def anrFailure (action clerk applicant : Nat) := 21 < max action (max clerk applicant)
def definitiveDefault (limit action certificate : Nat) := limit < max action certificate

--@ 25274 25278 | 申请无需批准认定须另书面通知书记；机关在二十一日决定仍可能因只通知一方及时而触发视为无需批准 | §81P与T，申请人提交和识别通知齐备，机关原拟要求批准，按日序
theorem anrClerk (d : Nat) :
    anrFailure 21 21 d ↔ 21<d := by unfold anrFailure; omega

--@ 25274 25279 25282 | 二十二日始行动对无需批准案已迟，同日完成正式九十日案决定与备案则不逾期，登记所需文书亦不同 | 独立程序，前者不推正式批准；§81X登记另核文书
theorem twoDefaults (d : Nat) :
    anrFailure d d d ∧ ¬definitiveDefault 90 d d ↔ 22≤d ∧ d≤90 := by
  unfold anrFailure definitiveDefault; omega

def residentialClock (matured : Bool) := if matured then 90 else 135

--@ 25277 25279 | 住宅项目已提交且处理并满四十五日的初案与完全未提交初案相比，第九十一至一百三十五日间默认结果不同 | §81S、U 无延期，排除已处理未满四十五日等文字交叠路径，决定和备案同日
theorem housingWindow (d : Nat) :
    definitiveDefault (residentialClock true) d d ∧
    ¬ definitiveDefault (residentialClock false) d d ↔ 91≤d ∧ d≤135 := by
  simp [definitiveDefault,residentialClock]; omega

--@ 25277 25279 | 住宅先等四十五日再提交正式案，通常九十日加前段等于直接方案一百三十五日，等更久则全程更长 | 纯住宅，初案已充分处理且满期，由同一计划起始日比较，无额外延期
theorem sameElapsed (waitDays : Nat) (h : 45≤waitDays) :
    residentialClock false ≤ waitDays + residentialClock true ∧
    (waitDays+residentialClock true = residentialClock false ↔ waitDays=45) := by
  simp [residentialClock]; omega

--@ 25270 25273 25279 | 认证邮件等同挂号，正式方案从规划委员会收到时算，投邮后第九十一日完成不一定逾九十日 | §81O普通送达，假设非住宅初案已妥善处理并满期，首日为投邮，延迟不超九十一日，无延期
theorem receiptDay (delay : Nat) (h : delay≤91) :
    ¬definitiveDefault 90 (91-delay) (91-delay) ↔ 1≤delay := by
  unfold definitiveDefault; omega

def freezes (notice evolved : Prop) (months : Nat) := notice ∧ evolved ∧ months≤7

--@ 25275 25277 25278 25279 | 正式方案来自已通知初案且在七个月内提交，方走初案规则锁定；超过七个月仍可能享有成熟初案九十日决策期 | 分别核相同项目，第八个月已实际处理满四十五日，无延期，正式方案通知合格
theorem ruleClock :
    freezes True True 7 ∧ ¬freezes True True 8 ∧ definitiveDefault (residentialClock true) 91 91 := by
  simp [freezes,definitiveDefault,residentialClock]

def healthStage (heard reported : Prop) (elapsed : Nat) :=
  heard ∧ (reported ∨ 45≤elapsed)

--@ 25278 25279 | 卫生机关四十五日未报的视为批准不代替正式听证，亦不当然成为单户污水施工许可 | 已向卫生机关交副本，未规划公共或社区污水设施，只测试规划决策前程序
theorem hearing (held : Prop) :
    (healthStage held False 45 ↔ held) ∧ ¬healthStage True False 44 := by
  simp [healthStage]

--@ 25279 | 假定卫生机关与规划委员会同日收件，卫生满四十五日视为批准后，九十日期限只余四十五日 | 成熟初案路径，听证已毕，正式决定、备案同日，无延期
theorem remaining (day : Nat) (h : 45≤day) :
    ¬ definitiveDefault 90 day day ↔ day-45≤45 := by unfold definitiveDefault; omega

--@ 25279 | 即使决定日合格，书记备案迟一天也触发正式案视为批准 | 九十日路径，无书面延长期，尚须另核上诉与登记
theorem lateCertificate (decision : Nat) (h : decision≤90) :
    ¬definitiveDefault 90 decision 90 ∧ definitiveDefault 90 decision 91 := by
  unfold definitiveDefault; omega

def courtDeadline (base filing received : Nat) :=
  base≤filing ∧ base≤received ∧ filing≤base+20 ∧ received≤base+20

--@ 25255 25279 25280 | 九十日届满不行动视为批准，第二十日入法院并通知书记及时，次日才收到通知则未过双条件 | 无延期，书记收到与送出分开，假设适格受损申请者，逾期证书另核
theorem courtClock (sent : Nat) :
    courtDeadline 90 110 110 ∧ ¬courtDeadline 90 110 111 ∧
    (courtDeadline 90 110 (110+sent) ↔ sent=0) := by unfold courtDeadline; omega

def certificateAfter (base today : Nat) (noticed certifiedFinal : Prop) :=
  (base+20<today ∧ ¬noticed) ∨ (noticed ∧ certifiedFinal)

--@ 25255 25280 25282 | 默认批准已过二十日但曾上诉时，未收到终局认证记录仍不能依该路径出证供登记 | §81V书记证书，不适用主动批准背书，假设确有适时上诉
theorem contested (d : Nat) (cert : Prop) :
    certificateAfter 90 d True cert ↔ cert := by simp [certificateAfter]

def appellantBond (municipal bad malice : Prop) (amount : Nat) :=
  ¬municipal ∧ (bad ∨ malice) ∧ 2000≤amount ∧ amount≤15000

--@ 25255 | 非市政上诉人无恶意动机但法院认定不诚信，批准方案上诉担保额上下端均在范围 | 仅针对批准决定，坏信与恶意任一，非向委员会判费用测试
theorem bondRange (x : Nat) :
    appellantBond False True False x ↔ 2000≤x ∧ x≤15000 := by simp [appellantBond]

def freshness (months days : Nat) (unchanged : Prop) :=
  months≤6 ∨ (unchanged ∧ days≤30)

--@ 25282 | 已批方案背书逾六个月，附未修改认证且距登记三十日仍可过时效项，三十一日不行 | §81X已批准案，另证妥善背书或登记引用，非免批或测绘例外
theorem stale (m : Nat) (h : 6<m) :
    freshness m 30 True ∧ ¬freshness m 31 True ∧ ¬freshness m 1 False := by
  simp [freshness,Nat.not_le.mpr h]

def vacantBuild (recordable access cleared extraDwelling consent : Prop) :=
  recordable ∧ access ∧ cleared ∧ (extraDwelling → consent)

--@ 25275 25282 25283 | 已具登记资格与合规通路并清除附条件，地方一地一住宅建筑规则仍可要求第二栋另获同意 | §81Q、X、Y，区内有核证机关，无困难特许，不要求已实际登记
theorem secondHouse (consent : Prop) :
    vacantBuild True True True True consent ↔ consent := by simp [vacantBuild]

def challenge (elapsed release : Nat) := elapsed<release ∧ elapsed≤36

--@ 25279 | 违反土地契约交付的契据撤销权以解除前且契据后三年以内为限，解除同日不算在前 | 月序同历日且同一时刻，普通违反转让、受让人主张，排除抵押等列举例外
theorem covenant (release : Nat) :
    challenge 36 release ↔ 36<release := by simp [challenge]

def applyDeposit (deposit reasonable : Nat) := min deposit reasonable
def withoutAppropriation (funds : Nat) (council accepted approved : Prop) :=
  ¬council ∧ accepted ∧ approved ∧ funds≤100000

--@ 25279 | 镇保证金处置可动用十万正好达到免专项拨款上限，镇有议会即不能走该项 | 非市，镇已采纳且委员批准，违约、保证金全额十万，合理完成成本不低于十万
theorem deposit (cost : Nat) (h : 100000≤cost) :
    withoutAppropriation (applyDeposit 100000 cost) False True True ∧
    ¬withoutAppropriation 100000 True True True := by
  simp [withoutAppropriation,applyDeposit,Nat.min_eq_left h]

--@ 25270 25279 | 完工声明分送书记与规划委员会，机关不履行通知时四十五日届满点从书记收到算 | 认证邮件、合格书面声明，保证金路径，无合规欠缺通知或解除，非贷款留置
theorem releaseClock (board clerk : Nat) :
    (∃ day : Nat, board+45<day ∧ day≤clerk+45) ↔ board<clerk := by
  constructor
  · rintro ⟨day,h,k⟩; omega
  · intro h; exact ⟨board+46,by omega,by omega⟩

def unregisteredChange (filed marked indexed : Prop) := filed ∧ marked ∧ indexed
def lotProtection (goodValue bulk owner mortgagee : Prop) :=
  goodValue ∧ ¬bulk ∧ ¬(owner ∧ mortgagee)

--@ 25281 25282 | 修改未登记土地方案，已有表决及图上注明仍须让与人索引；登记通知另须含不影响受保护地块声明 | §81W、X 无受保护转让，假设文书齐备，仅核程序门槛
theorem indexRequired (idx statement : Prop) :
    unregisteredChange True True idx ∧ statement ↔ idx ∧ statement := by
  simp [unregisteredChange]

--@ 25281 | 善意有偿取得且设押地块受保护时所有人单独同意不够，整体售予单一受让人另论 | 批准后，单抵押权人，bulk含全部未解除地块，单核同意屏障
theorem ownerAlone (bulk : Prop) : lotProtection True bulk True False ↔ ¬bulk := by
  simp [lotProtection]

def alterationClaim (consent relied misrep : Prop) := ¬consent ∧ relied ∧ ¬misrep

--@ 25259 25281 | 批准被修改且已依赖支出、未书面同意，若原批准源自重大失实仍排除该项损害赔偿 | §81DD、W 有财产损害，重大失实不限故意，赔偿不超信赖部分
theorem reliance (misrep : Prop) : alterationClaim False True misrep ↔ ¬misrep := by
  simp [alterationClaim]

--@ 25253 25283 25284 | 五人新上诉委员会以三票可达困难建房许可的全员多数，仍需公开听证并给利害人陈述机会 | 合法任命，确有困难或不必要困苦且无需关联列明道路，非规划板兼任的分区上诉板
theorem permitVote (heard : Prop) :
    (3≤5 ∧ halfVote 5 3 ∧ heard) ↔ heard := by simp [halfVote]

def ordinaryAudit (count reconciled : Prop) := count ∧ reconciled
def trustAudit (bank count reconciled : Prop) := (bank ∨ count) ∧ reconciled

--@ 25208 25211 25214 | 镇会计承接审计职责时，银行受托人可免实点现金却仍应核对银行余额 | §§50、53、55两种审计对照，仅年度现金核验，不免宣誓报告
theorem auditException (b c r : Prop) :
    trustAudit b c r ∧ ¬ordinaryAudit c r ↔ b ∧ ¬c ∧ r := by
  unfold trustAudit ordinaryAudit; grind

--@ 25209 | 先付超出最终欠额的部分须无息返还，剩余欠额与返还额不可同时为正 | §51镇审计已通知指定部分，限本金，不推拒付时免息
theorem overpay (part debt : Nat) :
    ¬(0<part-debt ∧ 0<debt-part) ∧ part-(part-debt) = min part debt := by omega

def treasury (ordinaryApproval disallowed warrant authorized : Prop) :=
  ordinaryApproval ∧ ¬disallowed ∧ warrant ∧ authorized

--@ 25210 25215 | 一人获授权批准账单不替代会计签发付款令及委员批准，适格会计拒付亦阻断付款 | §§52、56普通镇账单，非学校预付等例外，书面拒绝理由已备，事后报告不消除其余委员责任
theorem warrantRequired (ok refusal drawn : Prop) :
    treasury True refusal drawn ok ↔ drawn ∧ ok ∧ ¬refusal := by
  unfold treasury; grind

def freeze (budget spent liability : Nat) :=
  budget≤spent ∨ budget-spent<liability

--@ 25216 25217 | 已支出与负债合计恰等于拨款时，已耗尽和仅剩已承诺余额的立即停支条件不同 | §57账簿金额，§58假定会计判断恰取所示负债，无额外超支风险且未另筹
theorem equalBalance (b s l : Nat) (h : s+l=b) :
    freeze b s l ↔ l=0 := by unfold freeze; omega

def estimateDeadline (endDay meeting : Nat) := max (endDay-10) (meeting-90)

--@ 25218 | 年会在历年末之后超过八十日才令九十日倒推点晚于年末前十日 | §59按同一日序，两倒推点不截断
theorem estimateCut (e m : Nat) (h : 10≤e) (k : 90≤m) :
    e-10<estimateDeadline e m ↔ e+80<m := by unfold estimateDeadline; omega

--@ 25218 25220 | 年会距历年末超过九十日时，部门估算最晚提交点可晚于年末，存在年末立即制表的协调问题 | §§59、60适用镇会计，形式化比较年末边界，不把立即解释为具体小时或认定违法
theorem yearClash (e m : Nat) :
    e<estimateDeadline e m ↔ e+90<m := by unfold estimateDeadline; omega

--@ 25213 25221 | 年报收入总额含受托基金，与八月一日前通知评税员的剔除税、借款及信托后的合计可不同 | 两类口径，单一年度只考虑普通收入和受托收入，其他剔除项为零
theorem trustReceipts (base trust : Nat) :
    base<base+trust ↔ 0<trust := by omega

def interim (term oath bond : Nat) := term≤60 ∧ max oath bond≤10

--@ 25222 25125 | 市临时财务官任六十日且宣誓及时但第十一日才缴保证须撤换，镇书记超十日仅授权宣告空缺 | §§61A及13不同职位对照，各自从任命与选举起算，另假设原任未复职，无其他例外
theorem lateBond (taken : Nat) (h : taken≤10) :
    interim 60 taken 10 ∧ ¬interim 60 taken 11 ∧ ¬withinTen 0 11 := by
  unfold interim withinTen; omega

def roadSewers (road sewer : Prop) := road ∧ ¬sewer

--@ 25223 25224 25225 25226 | 道路委员当选消灭公路测量员职位，排水专权仍由是否另选排水委员分流 | §§62至65已合法选道路委员会，无相反特法，限两会之间
theorem sewerChoice (sewer : Prop) :
    (roadSewers True sewer ∨ sewer) ∧ ¬(roadSewers True sewer ∧ sewer) := by
  unfold roadSewers; grind

--@ 25195 25196 25136 | 薪单漏列雇用日期达到§43故意要件时，与城市合同归档处罚同样最高一百，最低额相差十五 | §42所列必要信息与§43罚额，对照§17，独立行为无竞合推论
theorem payrollFine (x : Nat) :
    (10≤x ∧ x≤100) ∧ ¬(25≤x ∧ x≤100) ↔ 10≤x ∧ x≤24 := by omega

def residentialText (acted : Prop) (elapsed : Nat) :=
  (acted ∨ 45≤elapsed) ∧ (¬acted ∨ elapsed<45)

--@ 25277 25279 | 住宅初案已提前处理但未满四十五日，或已满而未处理时，两段文字按分别析取读法可能重叠 | §81U仅测试已有初案的句法模型，把“没有已提交且获处理的初案”在已提交前提下简化为未处理；不在两期限间裁判
theorem overlap (acted : Prop) (elapsed : Nat) :
    residentialText acted elapsed ↔
    (acted ∧ elapsed<45) ∨ (¬acted ∧ 45≤elapsed) := by
  unfold residentialText; grind

--@ 25279 | 已提出的住宅初案在第四十日处理并于第四十一日提交正式案，按两期限假说第一百日给出不同默认结果 | 纯文字歧义见证，不定法，假设两项行动均在正式案提交后第一百日，无书面延期
theorem unresolved :
    residentialText True 41 ∧ definitiveDefault 90 100 100 ∧
    ¬definitiveDefault 135 100 100 := by simp [residentialText,definitiveDefault]

end MA.Municipal48.Municipal
#print axioms MA.Municipal48.Municipal.integerPetition
#print axioms MA.Municipal48.Municipal.cappedPetition
#print axioms MA.Municipal48.Municipal.crossThreshold
#print axioms MA.Municipal48.Municipal.laterVacancy
#print axioms MA.Municipal48.Municipal.premature
#print axioms MA.Municipal48.Municipal.vacantPlanning
#print axioms MA.Municipal48.Municipal.temporaryClerk
#print axioms MA.Municipal48.Municipal.clerkBonds
#print axioms MA.Municipal48.Municipal.parallelWeek
#print axioms MA.Municipal48.Municipal.bothOffices
#print axioms MA.Municipal48.Municipal.fines
#print axioms MA.Municipal48.Municipal.ballotTie
#print axioms MA.Municipal48.Municipal.strictSixty
#print axioms MA.Municipal48.Municipal.rescindBallots
#print axioms MA.Municipal48.Municipal.restoreElection
#print axioms MA.Municipal48.Municipal.nonrenewal
#print axioms MA.Municipal48.Municipal.dualOffice
#print axioms MA.Municipal48.Municipal.boardCount
#print axioms MA.Municipal48.Municipal.citySizes
#print axioms MA.Municipal48.Municipal.distinctPosts
#print axioms MA.Municipal48.Municipal.assessorOath
#print axioms MA.Municipal48.Municipal.counsel
#print axioms MA.Municipal48.Municipal.population
#print axioms MA.Municipal48.Municipal.handover
#print axioms MA.Municipal48.Municipal.fiveSign
#print axioms MA.Municipal48.Municipal.offMap
#print axioms MA.Municipal48.Municipal.mapLag
#print axioms MA.Municipal48.Municipal.differentElectorate
#print axioms MA.Municipal48.Municipal.news
#print axioms MA.Municipal48.Municipal.shortPublication
#print axioms MA.Municipal48.Municipal.transition
#print axioms MA.Municipal48.Municipal.bothRegistries
#print axioms MA.Municipal48.Municipal.lotPair
#print axioms MA.Municipal48.Municipal.localDisplaces
#print axioms MA.Municipal48.Municipal.oldRoad
#print axioms MA.Municipal48.Municipal.attached
#print axioms MA.Municipal48.Municipal.anrClerk
#print axioms MA.Municipal48.Municipal.twoDefaults
#print axioms MA.Municipal48.Municipal.housingWindow
#print axioms MA.Municipal48.Municipal.sameElapsed
#print axioms MA.Municipal48.Municipal.receiptDay
#print axioms MA.Municipal48.Municipal.ruleClock
#print axioms MA.Municipal48.Municipal.hearing
#print axioms MA.Municipal48.Municipal.remaining
#print axioms MA.Municipal48.Municipal.lateCertificate
#print axioms MA.Municipal48.Municipal.courtClock
#print axioms MA.Municipal48.Municipal.contested
#print axioms MA.Municipal48.Municipal.bondRange
#print axioms MA.Municipal48.Municipal.stale
#print axioms MA.Municipal48.Municipal.secondHouse
#print axioms MA.Municipal48.Municipal.covenant
#print axioms MA.Municipal48.Municipal.deposit
#print axioms MA.Municipal48.Municipal.releaseClock
#print axioms MA.Municipal48.Municipal.indexRequired
#print axioms MA.Municipal48.Municipal.ownerAlone
#print axioms MA.Municipal48.Municipal.reliance
#print axioms MA.Municipal48.Municipal.permitVote
#print axioms MA.Municipal48.Municipal.auditException
#print axioms MA.Municipal48.Municipal.overpay
#print axioms MA.Municipal48.Municipal.warrantRequired
#print axioms MA.Municipal48.Municipal.equalBalance
#print axioms MA.Municipal48.Municipal.estimateCut
#print axioms MA.Municipal48.Municipal.yearClash
#print axioms MA.Municipal48.Municipal.trustReceipts
#print axioms MA.Municipal48.Municipal.lateBond
#print axioms MA.Municipal48.Municipal.sewerChoice
#print axioms MA.Municipal48.Municipal.payrollFine
#print axioms MA.Municipal48.Municipal.overlap
#print axioms MA.Municipal48.Municipal.unresolved
