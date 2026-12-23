import Std
namespace MA.Nomination47
-- Numbers are valid signatures or votes, not sheets. Calendar indices are supplied.
def townFloor (vote : Nat) := min 50 (max 20 ((vote+99)/100))
def primaryCert (lastYearOther newly : Prop) (days : Nat) :=
  ¬lastYearOther ∧ (newly ∨ 90 ≤ days)
def appearance (registered district rightParty duplicate : Prop) :=
  registered ∧ district ∧ rightParty ∧ ¬duplicate

--@ 26203 26135 | 镇职位和区域学校委员会全区直选的百分之一签名线受二十至五十双向限制 | 无特别规则，州长得票基数按法定选区，非整数向上取整假设
theorem floorRange (v : Nat) : 20 ≤ townFloor v ∧ townFloor v ≤ 50 := by
  unfold townFloor; omega

--@ 26203 26135 | 同一百分比读法下，最低二十签名恰延续至基数二千，五十签名于四千九百零一即达到 | 最低要求的两端，不等于禁止多签
theorem capTransitions (v : Nat) :
    (townFloor v = 20 ↔ v ≤ 2000) ∧ (townFloor v = 50 ↔ 4901 ≤ v) := by
  unfold townFloor; omega

--@ 26203 26135 | 在二十至四十九名合资格签名之间，是否达线等价于州长选票基数不超过签名数百倍 | 有效签名已查验，区校委候选人居住与登记条件另审
theorem intermediateNames (v names : Nat) (a : 20 ≤ names) (b : names < 50) :
    townFloor v ≤ names ↔ v ≤ 100*names := by unfold townFloor; omega

--@ 26203 26182 | 州初选法定名单人数受同职同区一般提名要求封顶，只有列举值较高时才严格下降 | 两个法定人数作外部输入，县别例外先处理
theorem sameDistrict (listed general : Nat) :
    (min listed general < listed ↔ general < listed) ∧ min listed general ≤ general := by omega

--@ 26203 26182 | 警长提名五百名县组与普通一千名县组的分歧窗口为五百至九百九十九 | 仅州初选及州选举该职位，排除Dukes与Nantucket
theorem countySignature (n : Nat) :
    (min 500 500 ≤ n ∧ ¬min 1000 1000 ≤ n) ↔ 500 ≤ n ∧ n ≤ 999 := by omega

--@ 26203 26233 26183 | 州长与副州长一般选举须同列两人，不能照搬州初选每张最多一人规则 | 只看列名数量，姓名地址及替补委员会另查
theorem combinedTicket (n : Nat) (h : 2 ≤ n) : ¬n ≤ 1 ∧ n ≠ 0 := by omega

--@ 26109 26233 26204 | 镇提名可跨职位列名但不能用另一个职位空余名额抵消本职位超额 | 两个职位均有名额，分别比较而非合计，另审政党提名上限
theorem officeSpecific (a b : Nat) (h : 1 ≤ b) :
    a+1+(b-1) = a+b ∧ ¬(a+1 ≤ a ∧ b-1 ≤ b) := by omega

--@ 26202 | 多区市级初选合计每区五名读法比逐区至少五名读法更宽 | 按总数解释，假定两区签名者均合格，未判实际分布要求
theorem aggregateWards : ∃ x y : Nat, 5*2 ≤ x+y ∧ ¬(5 ≤ x ∧ 5 ≤ y) :=
  ⟨4,6,by decide⟩

--@ 26202 26204 26183 | 市初选每张一人与镇同职可多人之间的差异限于两人至席位数 | 比较同一张纸同一职位，书面接受等其他条件齐
theorem namesPerSheet (n seats : Nat) :
    (n ≤ seats ∧ ¬n ≤ 1) ↔ 2 ≤ n ∧ n ≤ seats := by omega

--@ 26146 26179 | 不举办总统和州初选的政党登记人数严格低于百分之五，不含百分之五整 | 州委员会已按适用日期书面请求，最近登记总数正
theorem smallParty (enrolled total : Nat) (h : 0 < total) :
    20*enrolled < total ↔ enrolled ≤ (total-1)/20 := by omega

--@ 26199 26146 | 相同整数分母下地方延续初选请愿达到百分之五与州政党低于百分之五恰好互斥 | 两个不同制度的假想同基数，地方按达到至少百分之五读，未混用实际选民
theorem oppositeThresholds (n total : Nat) :
    (total+19)/20 ≤ n ↔ ¬20*n < total := by omega

-- Signature certification and proof of enrollment.
--@ 26210 17485 17486 | 认证州级提名时二成与四成增量不得混用，需求是五的倍数时两数之差为需求的五分之一 | 以地方初选或预选与普通州提名比较，仅核验工作量阈值
theorem extraNames (k : Nat) :
    5*k + (2*(5*k))/5 = 5*k + (5*k)/5 + k := by omega

--@ 26210 26184 26182 17486 | 州众议员150签名门槛对应含四成的210名核签量，180名只达到误用两成的量 | 非特别县例外，及时提交且均合资格，非候选人法定最低签名变为210
theorem representativeLoad (n : Nat) (a : n = 150) :
    n+2*n/5 = 210 ∧ n+n/5 = 180 ∧ n ≤ 180 ∧ 180 < n+2*n/5 := by omega

--@ 26232 26205 17486 | 城市预选和地方初选超额核签五分之一规则下，每五名门槛相当于六名免责线 | 依法适用特别程序且无其他规定，并非上限禁止认证
theorem localExcess (base groups : Nat) (a : base = 5*groups) :
    base + base/5 = 6*groups := by omega

--@ 26232 26205 | 首次未认证姓名不得在相同文书补认证，所以若首次有效数低于法定门槛，重复递同纸不能补足 | 固定同纸姓名，排除新纸与其他救济
theorem samePaper (first later need : Nat) (a : first < need) (b : later ≤ first) :
    later < need ∧ need-first ≤ need-later := by omega

--@ 26210 26184 26205 | 选区标注可在核签前更正但不能借更正更换职位，三份书面解释不补职位不一致 | 适用的到场、共同签注等已满足
theorem correctionLimit (copies oldOffice newOffice : Nat) (h : copies = 3) :
    ¬(copies = 3 ∧ oldOffice = newOffice) ↔ oldOffice ≠ newOffice := by grind

--@ 26210 17486 | 日期与时刻登记使同日提交的较早一份仍有认证顺序优先 | 两份不同收件时刻，序位唯一，单位为自午夜分钟
theorem submissionPriority (day first second i j : Nat)
    (a : first < second) (b : day*1440+first < day*1440+second → i < j) :
    i+1 ≤ j := by omega

--@ 26210 17487 | 同一候选人已核准的重复签名，即便现地址、选区和党籍均正确仍不能再次认证 | 同候选人或同一请愿，未把签其他候选人当重复
theorem duplicateGate (reg district party dup : Prop) (a : reg) (b : district) (c : party) :
    ¬appearance reg district party dup ↔ dup := by unfold appearance; grind

--@ 17486 17487 26210 | 仅查已截止旧名单可能漏掉后来在认证日前登记的选民 | 合格签名人，旧名单截止后至认证间新登记，无迁出或其他障碍
theorem recentRegistration (cutoff joined cert : Nat) :
    (joined ≤ cert ∧ ¬joined ≤ cutoff) ↔ cutoff+1 ≤ joined ∧ joined ≤ cert := by omega

--@ 17487 26210 | 中间首字母省略可视为实质相同，却不能克服街道门牌号不一致 | 唯一可认身份、同街道、无迁址例外，门牌整数
theorem houseNumber (listed signed : Nat) (identifiable : Prop) (h : identifiable) :
    ¬(identifiable ∧ listed = signed) ↔ listed ≠ signed := by grind

--@ 17487 26121 26210 | 仅有伪造指称不自动阻断认证，另提书面异议则不满足无异议推定 | 其他签名条件及形式均齐，异议后不推断必然无效
theorem objectionSeparate (alleged written : Prop) (h : alleged) :
    (appearance True True True False ∧ ¬(alleged ∧ ¬written)) ↔ written := by
  unfold appearance; grind

--@ 17487 26184 26178 | 未入党者可过初选提名签名的党籍条件，却不过政党初选重计请愿的党籍条件 | 截止登记日与认证日身份均未变化，限资格维度
theorem unenrolledSigner (proper independent : Prop) :
    ((proper ∨ independent) ∧ ¬proper) ↔ independent ∧ ¬proper := by grind

--@ 17486 26184 26186 | 规章每页三人签名和州初选多数签名同时适用时最低为三与全员半数向下取整加一之较大者 | 假定同一认证和同一签署主体，未判授权代办及规范优先
theorem simultaneousSignatures (board signed : Nat) :
    (3 ≤ signed ∧ board < 2*signed) ↔ max 3 (board/2+1) ≤ signed := by omega

--@ 17486 26184 | 多数签署与三人签署的最低人数仅在四人或五人委员会相等 | 算术比较，不断言其他委员会规模实际存在
theorem boardSize (board : Nat) :
    board/2+1 = 3 ↔ board = 4 ∨ board = 5 := by omega

--@ 17486 | 红墨水缺项与每页签名人数不足不能同样援用程序瑕疵不致无效条款 | 仅(7)例外，无安全条款不等同必然无效
theorem inkException (red : Prop) (signers : Nat) (a : ¬red) :
    ((¬red ∨ signers < 3) ∧ ¬signers < 3) ↔ 3 ≤ signers := by simp [a]

--@ 17488 17486 | 州级提名领回时可用原收据以外的身份凭据，获认可仍须签姓名地址 | 仅列明凭据，非穷尽且只测试身份与签领
theorem alternativePickup (receipt authorization phone known log : Prop) (a : ¬receipt) :
    ((receipt ∨ authorization ∨ phone ∨ known) ∧ log) ↔
    log ∧ (authorization ∨ phone ∨ known) := by grind

--@ 17487 26186 | 新登记例外只改变不足九十天且前一年无他党经历者的初选党籍证明结果 | 新登记按规章第九十日尚未在当地登记而后登记入党，连续日数外给
theorem newVoterWindow (other : Prop) (days : Nat) :
    (primaryCert other True days ∧ ¬primaryCert other False days) ↔ ¬other ∧ days < 90 := by
  unfold primaryCert; grind

--@ 26186 17487 26203 | 即使本党已连续九十天，前一年他党经历仍可挡住初选党籍证明，现属本党亦挡住一般无党派证明 | 同城镇记录，当前党籍在无党派检查期内
theorem neitherPath (other current : Prop) (days : Nat)
    (o : other) (c : current) (h : 90 ≤ days) :
    90 ≤ days ∧ ¬primaryCert other False days ∧ ¬(¬current) := by
  unfold primaryCert; grind

-- Time windows in whole days, with separate minute and weekday-hour tests.
def deadline (d minute last : Nat) := d < last ∨ (d = last ∧ minute < 1020)
def delivery (d minute last : Nat) := d < last ∨ (d = last ∧ minute ≤ 1020)

--@ 26110 26210 | 送核日允许下午五点整，最终提交日的五点之前不含五点整 | 各自末日作同钟对照，未认为两日相同，分钟单位
theorem lastMinute (m r f : Nat) :
    (delivery r m r ∧ ¬deadline f m f) ↔ m = 1020 := by
  unfold delivery deadline; omega

--@ 26110 26210 26232 | 普通镇选举与适用的市预选，最终交件提前35日再倒推送核14日，合计49日 | 无特别规则，各自选举为起点，无节假日调整
theorem fortyNine (vote file submit : Nat)
    (a : file+35 = vote) (b : submit+14 = file) : submit+49 = vote := by omega

--@ 26110 26210 | 现任镇民会议代表书面通知路径比普通送核末日早七日 | 相同最终时限，前者提前21日，后者14日，非两者都要
theorem incumbentRoute (file notice submit : Nat) (a : notice+21 = file) (b : submit+14 = file) :
    notice+7 = submit := by omega

--@ 26255 26140 26201 | 采用第9A节的地区即使由持签名授权者领取空白表，仍需候选人预先备案及至少48个平日小时提前量 | 以平日小时索引，非候选人本人
theorem blankForm (auth statement : Prop) (issue due : Nat) (a : auth) :
    ¬(auth ∧ statement ∧ issue+48 ≤ due) ↔ ¬statement ∨ due < issue+48 := by grind

--@ 26255 26203 | 采用第9A节且适用一般镇职位门槛，空白表签名容量上限介于一百和二百五十 | 按槽位计非按纸张数，不涉及已收有效签名
theorem blankCapacity (votes : Nat) :
    100 ≤ 5*townFloor votes ∧ 5*townFloor votes ≤ 250 := by
  have h := floorRange votes
  omega

--@ 26210 26184 | 非特别州选举普通候选人末日送核与核签完成外限之间有二十一日 | 非总统初选、党委员会等特款，无顺延
theorem certificationTime (file submit certified : Nat)
    (a : submit+28 = file) (b : submit ≤ certified) (c : certified+7 ≤ file) :
    certified-submit ≤ 21 ∧ certified+7 ≤ file := by omega

--@ 26184 26186 | 总统初选总统提名和党委员会提名的送核提前日数不同，但按各自末日送核至最晚完成均相隔七日 | 一月首周五与前一年十一月第三周二分别作基点，无顺延
theorem independentDates (pres committee p c x y : Nat)
    (a : p+14 = pres) (b : x+7 = pres) (u : c+11 = committee) (v : y+4 = committee) :
    x-p = y-c ∧ x-p = 7 := by omega

--@ 26210 26184 | 特别国会选举送核与普通特别州选举送核提前量相差七日 | 按各自最终日期倒推，不把72个平日小时折成自然日
theorem specialSubmission (lead : Nat) :
    (7 ≤ lead ∧ ¬14 ≤ lead) ↔ 7 ≤ lead ∧ lead ≤ 13 := by omega

--@ 26135 26203 | 区域校委全区直选第十一周二交件，送核再早28日，州务卿收名单外限在送核日后35日 | 连续倒数周二相隔七日，名册核签与实际收到另审
theorem schoolSequence (submit file list : Nat) (a : submit+28 = file) (b : file+7 = list) :
    submit+35 = list ∧ submit < file ∧ file < list := by omega

--@ 26176 26189 26110 | 代表选出四日后才可开大会且大会须提前四十八小时，两节点至少隔六日 | 各日同一时刻，按24小时计，无夏令时切换
theorem conventionGap (caucus convention filing : Nat)
    (a : caucus+4*24 ≤ convention) (b : convention+48 ≤ filing) :
    caucus+144 ≤ filing := by omega

--@ 26189 26110 26244 | 提名证书在会后七十二小时内仍须早于最终下午五点，冲突时取更早界限 | 时钟为整分钟，起点为会议终日17时，候选人接受等另审
theorem jointDeadline (origin file limit : Nat) :
    (file ≤ origin+72*60 ∧ file < limit) ↔ file < min (origin+4321) limit := by omega

--@ 26140 26185 | 一般与州初选空白表尺寸均不超过八点五乘十四英寸，仅比较面积可能误放过宽表 | 固定方向，半英寸单位，示例九乘十三
theorem paperDimensions : 18*26 ≤ (17*28:Nat) ∧ ¬(18 ≤ (17:Nat) ∧ 26 ≤ (28:Nat)) := by decide

--@ 26185 26186 | 常规州初选交件日是周二时，第十五个之前周二距交件105日 | 不含特殊选举，空白表最迟可用日期，按整周
theorem papersReady (forms file : Nat) (a : forms+15*7 ≤ file) :
    105 ≤ file-forms ∧ forms+90 < file := by omega

--@ 26205 26200 | 地方初选委员会参与意向通知最迟日比候选人交件最迟日晚五日 | 固定同一初选，通知义务人不同
theorem localNotice (vote filing notice : Nat) (a : filing+35 = vote) (b : notice+30 = vote) :
    filing+5 = notice := by omega

--@ 26205 26186 | 地方初选九十日党籍看送核截止，若错误改看十四日后的最终交件会放宽十四日 | 以持续入党至交件为模型，排除新登记例外，不混用州级时间基点
theorem enrollmentOrigin (submit file joined : Nat) (a : submit+14 = file) :
    (joined+90 ≤ file ∧ ¬joined+90 ≤ submit) ↔
    joined+76 ≤ submit ∧ submit < joined+90 := by omega

-- Withdrawal, replacement and acceptance.
def stateFiling (accepted ethics campaign statewide : Prop) :=
  accepted ∧ ethics ∧ (statewide → campaign)

--@ 26244 26189 | 州级民选公职提名纸附伦理收据及接受书仍不能替代竞选财务收据 | 第268B章覆盖且适用全州公职特款，非大会证书
theorem extraReceipt (accept ethics finance : Prop) (a : accept) (b : ethics) :
    (stateFiling accept ethics finance False ∧ ¬stateFiling accept ethics finance True) ↔
      ¬finance := by unfold stateFiling; grind

--@ 26189 26233 | 总统选举人大会议证书同时附接受书的例外并不取消政党主席另报签署接受及承诺的要求 | 区分两种文件，仅模拟后者接受与承诺缺口
theorem electoralAcceptance (signature pledge : Prop) :
    ((False → signature) ∧ ¬(signature ∧ pledge)) ↔ ¬signature ∨ ¬pledge := by grind

--@ 26121 26139 | 有书面异议不切断已提交提名文书的保存义务 | 形式合规文书，保存周年日外给，查阅另受适当规则限制
theorem preserveObjection (filed today anniversary : Nat) (objects : Prop)
    (a : filed ≤ today) (b : today < anniversary) :
    ((filed ≤ today ∧ today < anniversary) ∧ ¬(filed ≤ today ∧ ¬objects)) ↔ objects := by grind

--@ 26136 26154 26198 | 镇初选候选人撤回的48小时和地方预选提名后六日不是同一窗口 | 假设同起点作比较，实际以申报末日或预选当日计，非初选胜出后的撤回
theorem withdrawalPaths (elapsed : Nat) :
    (elapsed ≤ 6*24 ∧ ¬elapsed ≤ 48) ↔ 49 ≤ elapsed ∧ elapsed ≤ 144 := by omega

--@ 26136 26177 | 地方预选递补与无人印名初选均有以列名签名数为选票底线的条件 | 假设各自法定基数相同，地方章程无另规，下一高票与初选胜出资格分别给定
theorem minimumVotes (nextVotes writeVotes threshold : Nat) :
    (threshold ≤ nextVotes ∧ threshold ≤ writeVotes) ↔ threshold ≤ min nextVotes writeVotes := by omega

--@ 26137 26233 | 州长和副州长联名纸五人替补委员会全体多数至少三人，签名不足的失格除外 | 委员会在征签前列明，除不足签名外为适格原因
theorem fiveMembers (yes : Nat) (signatureFailure : Prop) :
    (5 < 2*yes ∧ ¬signatureFailure) ↔ 3 ≤ yes ∧ ¬signatureFailure := by grind

--@ 26137 | 跨市镇补缺代表每五百票或零数一人的最大数，不能拿整片票数替代法定部分选区 | 上届同党州长票，部分选区500票而全区501，候选代表须居住在区内
theorem partialDistrict : (500+499)/500 = (1:Nat) ∧ (501+499)/500 = (2:Nat) := by decide

--@ 26137 26138 26190 | 撤回导致的非原方式补缺证书在48个平日小时后至72个之间，州级期限可过而地方一般期限已过 | 从撤回末日17时起，已撤回并附接受书，非地方初选
theorem fillWindow (elapsed : Nat) :
    (elapsed ≤ 72 ∧ ¬elapsed ≤ 48) ↔ 49 ≤ elapsed ∧ elapsed ≤ 72 := by omega

--@ 26188 26190 26206 | 候选人撤回已备案仍有同党另一候选人时，不能单靠时间有效触发初选空缺补位 | 仅比较州及地方初选前撤回，非平票
theorem noVacancy (others : Nat) (filed : Prop) (a : filed) :
    ¬(filed ∧ others = 0) ↔ 0 < others := by simp [a]; omega

--@ 26202 26206 | 城市初选撤回补位48平日小时窗口和镇24平日小时窗口的分歧还须服从接受书要求 | 假设同一起算时刻，适格委员会双签，已撤回且无其他候选人
theorem municipalReplacement (accepted : Prop) (elapsed : Nat) :
    ((accepted ∧ elapsed ≤ 48) ∧ ¬(accepted ∧ elapsed ≤ 24)) ↔
    accepted ∧ 25 ≤ elapsed ∧ elapsed ≤ 48 := by grind

--@ 26159 26194 26198 | 未印名者依第3节接受提名后不得撤回，与通常初选后在异议期撤回的文字条件不同 | 两路径对照，不断言规范优先，书面认证及提交机关另审
theorem irrevocability (ordinary unprinted accepted : Prop) (h : accepted) :
    (ordinary ∧ ¬(ordinary ∧ ¬(unprinted ∧ accepted))) ↔ ordinary ∧ unprinted := by grind

--@ 26159 26168 26192 | 州初选书记员第四日最迟报送时，常规未印名接受外限距其九日，特别初选只有两日 | 相对日序，通知时间不重置接受期限，17时截止
theorem writeInTime (reported : Nat) (h : reported = 4) :
    13-reported = 9 ∧ 6-reported = 2 ∧ 6 < (13:Nat) := by omega

--@ 26159 26177 26182 | 州众议员初选无人印名时，150票恰达票数底线却会因缺伦理收据不能印到正式票 | 满足其他提名条件，按时书面接受，非例外选区
theorem writeInDocuments (votes : Nat) (receipt : Prop) (v : votes = 150) :
    (150 ≤ votes ∧ ¬(150 ≤ votes ∧ receipt)) ↔ ¬receipt := by grind

--@ 26141 26189 26233 | 获州委员会背书候选人最迟还有十日到提交日，但大会证书本身另有七十二小时约束 | 大会终日在截止前十日，两个时刻均17时，普通日
theorem endorsementGap (convention deadlineAt certified : Nat)
    (a : convention+240 = deadlineAt) (b : certified ≤ convention+72) :
    certified+168 ≤ deadlineAt := by omega

--@ 26141 | 首1500票以上的额外1500票按超过半数才算主要零数的读法，第二票从2251起 | 仅首个额外份额，恰半数是否计入作为解释参数
theorem majorFraction (votes : Nat) :
    (1500 < 2*(votes-1500)) ↔ 2251 ≤ votes := by omega

-- Public policy questions and town caucuses.
--@ 26145 26147 | 政策问题申请在200至1199名签署者之间只达到众议选区门槛 | 两个选区独立，合格签名按适用认证程序，门槛按至少解释
theorem instructions (count : Nat) :
    (200 ≤ count ∧ ¬1200 ≤ count) ↔ 200 ≤ count ∧ count < 1200 := by omega

--@ 26147 26148 | 政策问题末日为周三，之前第十五个周二与之相隔99天 | 从前一日周二算第一，无顺延，与州初选周二基点不同
theorem precedingTuesday (ready file : Nat) (a : ready+1+14*7 = file) :
    ready+99 = file ∧ ready+105 > file := by omega

--@ 26148 26145 | 最多三题和否决后三年禁期相互独立，年限满也不能让第四题占位 | 名次按可列入申请顺序，年数按满周年，不计撤回
theorem fourthQuestion (elapsed rank : Nat) (a : 3 ≤ elapsed) :
    ¬(3 ≤ elapsed ∧ rank ≤ 3) ↔ 4 ≤ rank := by omega

--@ 26149 26145 | 题目赞成多于反对仍可能不超过整场选举票数半数，差额不超过其余票时恰不达线 | 单题对应每张选票，其他票含该题空白，分母按全选举票文字读
theorem allVotes (yes no rest : Nat) (lead : no < yes) :
    ¬yes+no+rest < 2*yes ↔ yes-no ≤ rest := by omega

--@ 26129 26131 26133 | 十名在场者书面请求投票或保管材料所需人数不能代替二十五人参与并投票的有效性门槛 | 假设请求人均有权投票且实际投票，限第117节会议
theorem caucusQuorum (people : Nat) :
    (10 ≤ people ∧ ¬25 ≤ people) ↔ 10 ≤ people ∧ people ≤ 24 := by omega

--@ 26130 26134 | 已提前七日通知但只登报一次时，需依赖至少五处张贴及可行时各邮局张贴的替代渠道 | 第121节采纳镇依第118节召集，其他通知内容和签名齐全
theorem caucusPosting (places papers : Nat) (possible postOffices : Prop) (a : papers = 1) :
    ((5 ≤ places ∧ (possible → postOffices)) ∨ 2 ≤ papers) ↔
    5 ≤ places ∧ (¬possible ∨ postOffices) := by grind

--@ 26134 | 镇撤销采用大会方式的决定，即便已满三年也不能省去会前六十日提前量 | 已依法采纳，满周年由外部日历给定，限撤销制度本身
theorem rescind (third vote annual : Nat) :
    (∃ meeting, third ≤ meeting ∧ vote ≤ meeting ∧ meeting+60 ≤ annual) ↔
    max third vote + 60 ≤ annual := by
  constructor
  · rintro ⟨m,h⟩; omega
  · intro h; exact ⟨max third vote,by omega⟩

--@ 26134 | 八个百分点下限等价于二十五倍候选票不少于两倍法定分母 | 单席，分母按该职位投票人，未误取所有到会者
theorem eightPercent (votes electors : Nat) :
    8*electors ≤ 100*votes ↔ (2*electors+24)/25 ≤ votes := by omega

--@ 26134 | 单席末位两人同票且各达百分之八，可有三人列名超过通常两名 | 恰100名该项投票者，第一84票，其余各8票，三人均候选
theorem tiedAtFloor : ∃ x y z : Nat,
    x+y+z = 100 ∧ y = z ∧ y < x ∧ 8*100 ≤ 100*y ∧ 2*1 < (3:Nat) :=
  ⟨84,8,8,by decide⟩

--@ 26134 | 若同样末位同票但各七票，则二人均低于下限，只剩一人可列名 | 同样100名投票者，无其他候选，八个百分点排除条款同时适用
theorem tiedBelow : ∃ x y z : Nat,
    x+y+z = 100 ∧ y = z ∧ y < x ∧ 100*y < 8*100 ∧ 8*100 ≤ 100*x :=
  ⟨86,7,7,by decide⟩

-- Primary and presidential mechanics.
--@ 26181 26191 26179 | 州初选不得早于晚八点点票且开票所至少十三小时，因此最迟上午七点开门 | 分钟自午夜起，同时应用闭门上限与下限
theorem primaryHours (opens closes count : Nat)
    (a : 1200 ≤ closes) (b : closes ≤ 1200) (c : opens+780 ≤ closes) (d : closes ≤ count) :
    opens ≤ 420 ∧ 1200 ≤ count := by omega

--@ 26207 26181 26198 | 市初选至少九小时与镇至少四小时的达标差恰为四至不足九小时，均短于州初选下限 | 独立场景，以指定小时数为单位
theorem localPollHours (hours : Nat) :
    (4 ≤ hours ∧ ¬9 ≤ hours ∧ hours < 13) ↔ 4 ≤ hours ∧ hours ≤ 8 := by omega

--@ 26180 26186 | 若特别州初选日为周二，其提名提交在前第五周二，分区选择通知的二十一日提前截止比交件晚两周 | 通知仅适用实际作出分区决定的机关
theorem specialDistrictNotice (vote notice file : Nat)
    (a : file+5*7 = vote) (b : notice+21 = vote) : file+14 = notice := by omega

--@ 26166 26174 | 整组勾选已占部分名额，再投组外人超过剩余数才构成超额 | 同一党票，组内组外人选互异，组本身未超额
theorem groupChoice (chosen extra seats : Nat) (a : chosen ≤ seats) :
    seats < chosen+extra ↔ seats-chosen < extra := by omega

--@ 26167 26166 | 初选贴签即便表达选名意向也须另验半英寸宽与四点五英寸长 | 十分之一英寸，另有姓名地址字体限制，不推定票必无效
theorem stickerSize (width length : Nat) :
    ¬(width ≤ 5 ∧ length ≤ 45) ↔ 6 ≤ width ∨ 46 ≤ length := by omega

--@ 26193 26206 26217 | 同票人数超过可提名数才触发相应平票补缺，补缺选择限同票者 | 州初选及地方、总统初选对应补缺的共同限制，实际委员会分别判断
theorem tiedSelection (tied slots : Nat) (inTie : Prop) (a : slots < tied) :
    ¬(slots < tied ∧ inTie) ↔ ¬inTie := by grind

--@ 26214 26183 26218 | 总统初选镇区委员会提名纸可多人，州委员会八词陈述特权不能随多人例外移用 | 以规则相容为限，比较地方委员会多人与一般单人
theorem committeeNames (names : Nat) (ward : Prop) (a : 1 < names) :
    ((names ≤ 1 ∨ ward) ∧ ¬(¬ward ∧ names ≤ 1)) ↔ ward := by grind

--@ 26214 26215 | 镇区委员会同纸第三名会改变分组选序门槛，不改变至少五签名的要求 | 一至二人按字母排序，三人以上组间抽签，限签名与排序
theorem groupedPaper (names voters : Nat) (h : 5 ≤ voters) (a : 1 ≤ names) :
    ((5 ≤ voters ∧ 3 ≤ names) ↔ ¬(names = 1 ∨ names = 2)) := by omega

--@ 26215 26186 | 总统初选达不到2500签名仍可因全国媒体认定或州党主席名单进入初始列名路径 | 未申请移除，其他手续合规，首个周五期限另审
theorem presidentialRoutes (n : Nat) (media list : Prop) (a : n < 2500) :
    (media ∨ 2500 ≤ n ∨ list) ↔ media ∨ list := by grind

--@ 26215 26186 | 一月第一周五形成名单至第二周五宣誓移除末日恰隔一周，下午五点整仍可提交 | 名单当日形成，未用实际收信日重算
theorem removalAffidavit (first second : Nat) (a : second = first+7) :
    delivery (first+7) 1020 second ∧ ¬delivery (first+7) 1021 second := by
  unfold delivery; omega

--@ 26215 26166 26218 | 同标无偏好与一名写入候选人仍计候选人，机械视为两人超额会产生反例 | 总统偏好票，意向清楚且无印名候选人同时获选
theorem noPreference (written neutral : Nat) (w : written = 1) (n : neutral = 1) :
    1 < written+neutral ∧ written ≤ 1 := by omega

--@ 26212 26219 | 批准制选出的代表首轮受指示，候选人已释放或非首轮时不满足该特定约束 | 限全国大会点名投票，政党批准规则适用，不推断其他轮无党规
theorem firstRoll (round : Nat) (released : Prop) (a : 1 ≤ round) :
    ¬(round = 1 ∧ ¬released) ↔ 2 ≤ round ∨ released := by grind

--@ 26216 26192 26208 | 州初选与总统初选指定结果最迟四日报州，即便地方已确认结果仍不能以本地证明替代州级送报 | 比较需上报的两项，非镇区委员会地方决定，分开起算
theorem returnClocks (state president first second : Nat) (a : state ≤ first) (b : president ≤ second) :
    (first ≤ state+4 ∧ second ≤ president+4) ↔ max (first-state) (second-president) ≤ 4 := by omega

--@ 26138 26189 | 补缺证书仅有候选人书面接受且说明原人，并未满足事由和补缺经过两项必备要素 | 适用大会死亡或撤回或失格补缺，签署宣誓等均已核
theorem replacementRecord (accepted former cause procedure : Prop) (a : accepted) (b : former) :
    ¬(accepted ∧ former ∧ cause ∧ procedure) ↔ ¬cause ∨ ¬procedure := by grind

--@ 26139 26121 | 一年内保管已提交书面异议与开放查阅均有要求，仅保存原件不能代替查阅 | 仅测适当规则下第一年内，未假定其后可销毁
theorem filingAccess (file now anniversary : Nat) (kept inspect : Prop)
    (a : file ≤ now) (b : now < anniversary) (c : kept) :
    ¬((file ≤ now ∧ now < anniversary → kept) ∧ (file ≤ now → inspect)) ↔ ¬inspect := by grind

--@ 26212 26215 | 党内代表选任不列代表姓名，不能把总统候选偏好名单要求当代表本人列名要求 | 只比较名单身份，未建模委派公式
theorem delegateNames (preference delegates : Prop) (a : preference) :
    ¬(preference ∧ ¬delegates) ↔ delegates := by grind

--@ 26141 26214 26184 | 州委员会背书会议最迟在交件前十日，可能比委员会文书送核末日晚一天 | 仅比较两截止，不推断须先获背书或代替五十签名
theorem endorsementOrder (file submit convention : Nat)
    (a : submit+11 = file) (b : convention+10 = file) : convention = submit+1 := by omega

--@ 26141 26214 | 申请召集州委员会背书大会与州委员会提名纸均涉及五十人，但两份各自须达标，合计足一百并非充分 | 召集按该党区内登记成员，提名纸按合格选民，分别计
theorem independentGroups : ∃ a b : Nat, a+b = 100 ∧ 50 ≤ a ∧ b < 50 := ⟨51,49,by decide⟩

--@ 26134 | 末位同票且均达百分之八时，超过通常双倍人数的幅度等于同票组人数减去剩余名额 | 截止位置前各人达标，且同票组跨过末位
theorem overflowTie (seats prior tied : Nat) (a : prior < 2*seats)
    (b : 2*seats < prior+tied) :
    prior+tied-2*seats = tied-(2*seats-prior) ∧ 0 < tied-(2*seats-prior) := by omega

--@ 26135 | 学区书记员末日按时发出而州务卿次日才收到，登记手续不能消除收件阻断条件 | 以法定第十个周二计，排除实际同日收到其他副本
theorem schoolReceipt (due sent received : Nat) (a : sent = due) (b : sent < received) :
    sent ≤ due ∧ ¬received ≤ due := by omega
end MA.Nomination47
#print axioms MA.Nomination47.floorRange
#print axioms MA.Nomination47.capTransitions
#print axioms MA.Nomination47.intermediateNames
#print axioms MA.Nomination47.sameDistrict
#print axioms MA.Nomination47.countySignature
#print axioms MA.Nomination47.combinedTicket
#print axioms MA.Nomination47.officeSpecific
#print axioms MA.Nomination47.aggregateWards
#print axioms MA.Nomination47.namesPerSheet
#print axioms MA.Nomination47.smallParty
#print axioms MA.Nomination47.oppositeThresholds
#print axioms MA.Nomination47.extraNames
#print axioms MA.Nomination47.representativeLoad
#print axioms MA.Nomination47.localExcess
#print axioms MA.Nomination47.samePaper
#print axioms MA.Nomination47.correctionLimit
#print axioms MA.Nomination47.submissionPriority
#print axioms MA.Nomination47.duplicateGate
#print axioms MA.Nomination47.recentRegistration
#print axioms MA.Nomination47.houseNumber
#print axioms MA.Nomination47.objectionSeparate
#print axioms MA.Nomination47.unenrolledSigner
#print axioms MA.Nomination47.simultaneousSignatures
#print axioms MA.Nomination47.boardSize
#print axioms MA.Nomination47.inkException
#print axioms MA.Nomination47.alternativePickup
#print axioms MA.Nomination47.newVoterWindow
#print axioms MA.Nomination47.neitherPath
#print axioms MA.Nomination47.lastMinute
#print axioms MA.Nomination47.fortyNine
#print axioms MA.Nomination47.incumbentRoute
#print axioms MA.Nomination47.blankForm
#print axioms MA.Nomination47.blankCapacity
#print axioms MA.Nomination47.certificationTime
#print axioms MA.Nomination47.independentDates
#print axioms MA.Nomination47.specialSubmission
#print axioms MA.Nomination47.schoolSequence
#print axioms MA.Nomination47.conventionGap
#print axioms MA.Nomination47.jointDeadline
#print axioms MA.Nomination47.paperDimensions
#print axioms MA.Nomination47.papersReady
#print axioms MA.Nomination47.localNotice
#print axioms MA.Nomination47.enrollmentOrigin
#print axioms MA.Nomination47.extraReceipt
#print axioms MA.Nomination47.electoralAcceptance
#print axioms MA.Nomination47.preserveObjection
#print axioms MA.Nomination47.withdrawalPaths
#print axioms MA.Nomination47.minimumVotes
#print axioms MA.Nomination47.fiveMembers
#print axioms MA.Nomination47.partialDistrict
#print axioms MA.Nomination47.fillWindow
#print axioms MA.Nomination47.noVacancy
#print axioms MA.Nomination47.municipalReplacement
#print axioms MA.Nomination47.irrevocability
#print axioms MA.Nomination47.writeInTime
#print axioms MA.Nomination47.writeInDocuments
#print axioms MA.Nomination47.endorsementGap
#print axioms MA.Nomination47.majorFraction
#print axioms MA.Nomination47.instructions
#print axioms MA.Nomination47.precedingTuesday
#print axioms MA.Nomination47.fourthQuestion
#print axioms MA.Nomination47.allVotes
#print axioms MA.Nomination47.caucusQuorum
#print axioms MA.Nomination47.caucusPosting
#print axioms MA.Nomination47.rescind
#print axioms MA.Nomination47.eightPercent
#print axioms MA.Nomination47.tiedAtFloor
#print axioms MA.Nomination47.tiedBelow
#print axioms MA.Nomination47.primaryHours
#print axioms MA.Nomination47.localPollHours
#print axioms MA.Nomination47.specialDistrictNotice
#print axioms MA.Nomination47.groupChoice
#print axioms MA.Nomination47.stickerSize
#print axioms MA.Nomination47.tiedSelection
#print axioms MA.Nomination47.committeeNames
#print axioms MA.Nomination47.groupedPaper
#print axioms MA.Nomination47.presidentialRoutes
#print axioms MA.Nomination47.removalAffidavit
#print axioms MA.Nomination47.noPreference
#print axioms MA.Nomination47.firstRoll
#print axioms MA.Nomination47.returnClocks
#print axioms MA.Nomination47.replacementRecord
#print axioms MA.Nomination47.filingAccess
#print axioms MA.Nomination47.delegateNames
#print axioms MA.Nomination47.endorsementOrder
#print axioms MA.Nomination47.independentGroups
#print axioms MA.Nomination47.overflowTie
#print axioms MA.Nomination47.schoolReceipt
