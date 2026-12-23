import Std
namespace MA.Ballot46
-- Ballot preparation, admission and polling times. Integer minutes after midnight.
def statewide (s e : Nat) := 345 ≤ s ∧ s ≤ 420 ∧ s+780 ≤ e ∧ 1200 ≤ e ∧ e ≤ 1200
def cityHours (s e : Nat) := 345 ≤ s ∧ s ≤ 600 ∧ s+600 ≤ e ∧ e ≤ 1200

--@ 26409 | 州选举最晚开门与至少十三小时在严格晚八点关门下等价 | 分钟整数，自午夜起，另保留最早开门
theorem stateSpan (s e : Nat) :
    statewide s e ↔ 345 ≤ s ∧ s ≤ 420 ∧ e = 1200 := by unfold statewide; omega

--@ 26409 | 市选举十点开门时，满足最短时长与关门上限的唯一时刻为晚八点 | 市职位，不混入镇级公告
theorem cityLastStart (e : Nat) : cityHours 600 e ↔ e = 1200 := by unfold cityHours; omega

--@ 26409 26417 | 州选举关门时已排队者，最后一人进入栏内后五分钟可越过晚八点而无需改变法定闭票时刻 | 仅建模队尾入栏后五分钟，无新来者
theorem queueTail (s e entry : Nat) (ok : statewide s e) (late : e ≤ entry) :
    e < entry+5 ∧ 1205 ≤ entry+5 := by unfold statewide at ok; omega

--@ 26417 26437 | 若将最后排队者入栏后五分钟和每人栏内十分钟同时视为上限，较早入栏超过五分钟者先遇个人上限 | 两钟比较，未断言法律覆盖或延长
theorem earlierVoter (entry last : Nat) :
    entry+10 < last+5 ↔ entry+5 < last := by omega

--@ 26405 26410 26409 | 若取州选举最早开门时刻，书记员同日交付与场内预贴均须早于第345分钟，公开拆包则在开门时 | 只考察州选举同日预贴情境
theorem preparation (delivery poster opened : Nat) (a : delivery < opened)
    (b : poster < opened) (c : opened = 345) :
    delivery ≤ 344 ∧ poster ≤ 344 ∧ statewide opened 1200 := by unfold statewide; omega

--@ 26410 | 州选举每百名选民至少一份资料，最低整数份数等价于向上取整 | 假设不足百人部分进一，按该处选民数
theorem voterPackets (voters stock : Nat) :
    voters ≤ 100*stock ↔ (voters+99)/100 ≤ stock := by omega

--@ 26410 | 禁止在一百五十英尺内的文字按含或不含端点解释时，差异恰在一百五十英尺 | 只比较场地外距离边界，另有非值勤警消特款，未裁定解释
theorem boundaryFeet (distance : Nat) :
    (distance ≤ 150 ∧ ¬distance < 150) ↔ distance = 150 := by omega

def replacement (absent destroyed stolen oath : Prop) := (absent ∨ destroyed ∨ stolen) ∧ oath
--@ 26406 26438 | 已送达后被毁的替补选票无通常背书时仍须附宣誓说明才可走替补例外 | 类似替代票已重制并收妥，只看背书例外
theorem substitution (endorsement oath : Prop) (h : ¬endorsement) :
    (endorsement ∨ replacement False True False oath) ↔ oath := by simp [h,replacement]

--@ 26411 | 满箱阻断投票时要求其他人员过半到场，高于一半且不足全员时不能据此满足一般压票的全员在场条件 | 仅比较两个分支的见证人数，主持人另计
theorem boxWitness (others present : Nat) (a : present ≤ others) :
    (others < 2*present ∧ present ≠ others) ↔ others/2+1 ≤ present ∧ present < others := by omega

--@ 26411 26271 | 州票箱不可用时依第66节合规替代投放可过计票的投放门槛，即使常规注销条件未满足 | 只测试必用州票箱时的替代分支，票种和可识别性另查
theorem depositAlternative (cancel substitute : Prop) :
    ((cancel ∨ substitute) ∧ ¬cancel) ↔ substitute ∧ ¬cancel := by grind

--@ 26412 26413 | 镇获准使用多票箱时，双名单各须按票箱数分段，不能仅以两表分段总数判断合规 | 两份名单同时使用，有镇授权，偏移一段的反例族
theorem splitLists (boxes : Nat) (b : 1 < boxes) :
    boxes-1+(boxes+1) = 2*boxes ∧ ¬(boxes-1 = boxes ∧ boxes+1 = boxes) := by omega

--@ 26412 26424 | 普通入口核名规则不能排除持登记证明或临时票者的特别路径 | 仅检验第67节名单障碍，不推导实际计票
theorem listExceptions (listed checked certificate provisional : Prop) (a : ¬listed) :
    ((listed ∧ checked) ∨ certificate ∨ provisional) ↔ certificate ∨ provisional := by simp [a]

--@ 26412 26438 | 取消出口名单不免除票箱负责人 | 市镇书记员合法选择单名单，入口已核
theorem checkout (usingList checked officer : Prop) (a : ¬usingList) :
    ((usingList → checked) ∧ officer) ↔ officer := by simp [a]

--@ 26415 26417 | 纸票栏内按选民人数而非全部在场者计上限时，已达隔间数加四仍可另有合规工作人员 | 工作人员在履职，非机器投票，仅比人数上限
theorem railStaff (booths voters staff : Nat) (v : voters = booths+4) (s : 0 < staff) :
    voters ≤ booths+4 ∧ booths+4 < voters+staff := by omega

--@ 26417 | 相同设备数量下，机器两倍人数上限小于纸票隔间加四的条件恰为少于四台 | 两类投票处独立对照，不叠加
theorem capacitySwitch (n : Nat) : 2*n < n+4 ↔ n < 4 := by omega

--@ 26437 | 占用隔间六至十分钟虽未越栏内总时限，但在全部占用且有人等待时越过专门限制 | 假设全程在隔间，另有不得无故延误
theorem compartmentRange (minutes : Nat) :
    (minutes ≤ 10 ∧ ¬minutes ≤ 5) ↔ 6 ≤ minutes ∧ minutes ≤ 10 := by omega

--@ 26428 26432 26437 | 一般单独标票与共同占用限制不能消除法定无法阅读者指定协助人的路径 | 已向主持人声明符合事由，指定者资格另审
theorem companion (alone declared designated : Prop) (h : ¬alone) :
    (alone ∨ (declared ∧ designated)) ↔ declared ∧ designated := by simp [h]

--@ 26424 26439 | 已核名普通选民首入资格与不得再次入栏可并存，不能反复用同一核名准入 | 投票进行中，非选务人员与监督员，已退出
theorem reentry (listed checked staff : Prop) (a : listed) (b : checked) :
    ((listed ∧ checked) ∧ ¬(checked ∧ ¬staff)) ↔ staff := by grind

--@ 26418 26419 26421 26422 | 在书记员监督下，主持人对拒绝遵守移除命令者可维持秩序，但拘留执行仍不能阻止本处选民投票 | 限选举期间合法命令，监督与投票保护分列，不推断实际拘留
theorem orderLimits (supervised refused voter blocked : Prop) (s : supervised)
    (r : refused) (v : voter) :
    (supervised ∧ refused ∧ ¬(voter ∧ blocked)) ↔ ¬blocked := by grind

-- Election records and counting
--@ 26268 26300 26423 | 票具不能使用而未附记录认证件，即便不因此使记录失效，仍会出现应报告的程序缺项 | 第104节适用，主持人已指示替代方式，限所列人员违规
theorem proceduralDefect (recorded copyAttached : Prop) :
    (recorded ∧ ¬(recorded ∧ copyAttached)) ↔ recorded ∧ ¬copyAttached := by grind

--@ 26269 26414 | 一项职位计毕允许提前公开分项结果的例外，书面授权与该项计毕缺一不可 | 限有资格书记员、非电子分支、非票箱读数询问
theorem officeRelease (authorized complete : Prop) :
    ¬(authorized ∧ complete) ↔ ¬authorized ∨ ¬complete := by grind

--@ 26269 26278 | 完成州选举中央速报后，另行要求的正式报表若遗漏仍有缺口 | 覆盖全州职位或国会议员结果，速报本身非正式
theorem centralReturn (quick formalReturn : Prop) (a : quick) :
    ¬(quick ∧ formalReturn) ↔ ¬formalReturn := by grind

--@ 26269 26270 26414 | 可以开票期间电子累加不等于可提前读取或披露候选人票数 | 限配备实时计数装置，非票箱登记数，严格比较闭票前
theorem liveCount (closeTime readAt publishAt : Nat) :
    ¬(closeTime ≤ readAt ∧ closeTime ≤ publishAt) ↔
    readAt < closeTime ∨ publishAt < closeTime := by omega

--@ 26270 26271 | 票面单独未超额但合并信封写入票超过席位时，手点触发不等于该职位可计入 | 标记为不同人，适用电子票信封程序
theorem envelopeOver (face envelope seats : Nat) (a : face ≤ seats) :
    seats < face+envelope ↔ seats-face < envelope := by omega

--@ 26270 | 外市汇总中心须待最后一箱到书记员处后方能转运，第一箱抵达不能单独决定时刻 | 两处箱且有严格先后，只比较必要时间顺序
theorem allArrived (first last depart : Nat) :
    ((first ≤ depart) ∧ ¬(first ≤ depart ∧ last ≤ depart)) ↔
    first ≤ depart ∧ depart < last := by omega

--@ 26270 26272 | 电子票须运至汇总中心时一般封装条文有明示例外，不能据此免去电子运输控制 | 仅一般条文的选票范围，专门运输及人员要求独立
theorem specialCustody (electronic transport control : Prop)
    (e : electronic) (t : transport) :
    ((¬(electronic ∧ transport) → control) ∧ ¬((electronic ∧ transport) → control)) ↔
    ¬control := by grind

--@ 26272 26273 | 书面请求后可走收费副本或免费监督自抄路径，但两条路径都须重新封存并证明名单同一性 | 第107节封装的已核名单，选后且合理时间内
theorem listCopy (paid supervised sealedAgain certified : Prop) :
    ((paid ∨ supervised) ∧ sealedAgain ∧ certified) ↔
    (paid ∧ sealedAgain ∧ certified) ∨ (supervised ∧ sealedAgain ∧ certified) := by grind

--@ 26295 26297 | 州众议员记录副本于第十五日寄送后若当日被命重作，替代本最迟可到第二十二日 | 同日发现错误并下令，无顺延，正确性另核
theorem newCopy (election order replacementAt : Nat) (a : order = election+15)
    (b : order ≤ replacementAt) (c : replacementAt ≤ order+7) :
    election+15 ≤ replacementAt ∧ replacementAt ≤ election+22 := by omega

--@ 26299 26300 | 未用文字写票数总计仍能查明真结果时，不能因该形式缺漏及指定计票操作违规本身推出无效 | 只考察列举的保全条款，不判断其他无效事由
theorem ascertainable (words trueResult listed : Prop) (h : ¬words) (v : listed) :
    ((words ∨ trueResult) ∧ listed) ↔ trueResult := by grind

-- Post-election audit. Sample is the least integer covering three percent.
def sample (total : Nat) := (3*total+99)/100
def inAudit (presidential selected listed : Prop) (candidates : Nat) (petition named : Prop) :=
  presidential ∧ selected ∧ listed ∧ 1 < candidates ∧ ¬(petition ∧ named)

--@ 26275 17408 | 全州选区总数的百分之三向上取整是满足覆盖比例的最小整数 | 只建模数量，随机公开非计算机抽签另审
theorem sampleMinimal (n k : Nat) :
    sample n ≤ k ↔ 3*n ≤ 100*k := by unfold sample; omega

--@ 26275 17408 | 样本首次从一区增为两区在总数34，单区样本的正数量范围为1至33 | 同步抽取前，未减重计申请覆盖区域
theorem firstJump (n : Nat) :
    (sample n = 1 ↔ 1 ≤ n ∧ n ≤ 33) ∧ sample 34 = 2 := by unfold sample; omega

--@ 17408 26275 | 总选区增一百时样本恰增加三，不受余数影响 | 同一全州口径对照，不对地方分别进位
theorem extraHundred (n : Nat) : sample (n+100) = sample n+3 := by unfold sample; omega

--@ 17408 26275 | 按市镇分别向上取整再加总可能多抽一区，两个区域合计最多多一 | 例为两地各十区，亦证明两地一般上界
theorem notLocalCeiling (a b : Nat) :
    sample (a+b) ≤ sample a+sample b ∧ sample a+sample b ≤ sample (a+b)+1 ∧
    sample (10+10) < sample 10+sample 10 := by unfold sample; omega

--@ 17406 17407 26275 | 总统大选入样且有竞争的列举职位只在有效申请覆盖该区该职位时退出通常审计路径 | 限选举日票，令申请变量代表该职位有效重计申请，非全州议题
theorem precinctExit (n : Nat) (petition named : Prop) (a : 2 ≤ n) :
    ¬inAudit True True True n petition named ↔ petition ∧ named := by
  have h : 1 < n := by omega
  simp [inAudit,h]

--@ 17407 26275 26304 | 两个入样区仅一区列入有效重计申请，则申请不能停止另一区同一职位的审计 | 同一竞争职位，排除后续申请，已启动时只判断当下停止
theorem otherPrecinct (n : Nat) (a : 1 < n) :
    ¬inAudit True True True n True True ∧ inAudit True True True n True False := by
  simp [inAudit,a]

--@ 17407 26275 | 全州问题多于一个时，只抽一个与审核所有问题恰在至少两个时产生数量差 | 固定入样并排除重计，不涉及抽签随机性
theorem oneQuestion (q : Nat) : (if 0 < q then 1 else 0) < q ↔ 2 ≤ q := by
  split <;> omega

--@ 17408 26275 | 抽签公告及统一培训材料各须至少提前十日，满足其中一项不补足另一项 | 选举日同一日序，网站与发送方式已满足
theorem trainingNotice (ad materials e : Nat) :
    (ad+10 ≤ e ∧ materials+10 ≤ e) ↔ max ad materials + 10 ≤ e := by omega

--@ 17409 17410 26275 | 审计地点时间双重预告至少二十四小时与抽签后两个工作日上限共同可行当且仅当较晚预告仍留足时间 | 给定第二个工作日末的小时位置，预告均在抽签后，只检时间外限
theorem auditFeasible (publicAt stateAt limit : Nat) :
    (∃ start, publicAt+24 ≤ start ∧ stateAt+24 ≤ start ∧ start ≤ limit) ↔
    max publicAt stateAt + 24 ≤ limit := by
  constructor
  · rintro ⟨start,h⟩; omega
  · intro h; exact ⟨limit,by omega⟩

--@ 17408 17409 17410 | 抽签恰在闭票后四十八小时且两项预告当时才发，开审最早为闭票后第七十二小时 | 给定工作日上限足够，不能把两个工作日换算成固定小时数
theorem startFloor (closed draw notice start : Nat) (a : draw = closed+48)
    (b : draw ≤ notice) (c : notice+24 ≤ start) : closed+72 ≤ start := by omega

--@ 17410 26435 | 双人审计中读票员即使只持红笔也不满足只有记票者可持笔的条件 | 角色分离，记录者确用红色工具，另与选区计票员限制比较
theorem tallyMarker (readerHas markerRed : Prop) (h : markerRed) :
    ¬(¬readerHas ∧ markerRed) ↔ readerHas := by grind

--@ 17410 | 每五十票一组，最后一组不足五十时，完整组和尾组可唯一确定 | 非空尾组按剩余处理的操作假设，不推断人员排班
theorem auditBlocks (n full tail : Nat) (a : n = 50*full+tail) (b : tail < 50) :
    full = n/50 ∧ tail = n%50 := by omega

--@ 17410 26271 | 若将规章多于一标记机械用于多席职位，可能与州法超席位门槛不同 | 条件反例，规章限列举竞选，未断言实际存在这种审计席位
theorem multipleSeats (seats marks : Nat) :
    ((1 < marks) ∧ ¬seats < marks) ↔ 2 ≤ marks ∧ marks ≤ seats := by omega

--@ 17410 26271 26275 | 选民意向清楚且符合基本规则时，单纯姓名拼写差错不等同超额选择 | 单席且一个标记，意向判定外给，非特殊不计条款
theorem discernibleName (intent compliant misspelt : Prop) (h : misspelt) :
    ((intent ∧ compliant) ∧ ¬(intent ∧ compliant ∧ ¬misspelt)) ↔ intent ∧ compliant := by grind

--@ 17411 26275 | 只在手点栏列超额票而在选夜栏省去该数，规章列举与州法选夜字段出现差异 | 只比较明列字段，未把规章未列误作禁止添加
theorem missingNightColumn (manual night basic : Prop) (m : manual) (b : basic) :
    ((basic ∧ manual) ∧ ¬(basic ∧ manual ∧ night)) ↔ ¬night := by grind

--@ 17411 26275 | 报表差异栏不列超额票，但同组选票总数固定且其余分类均一致时超额票也必一致 | 假设单席互斥完备分类，候选票合计与空票均一致
theorem recoverOver (votes blanks oldOver newOver total : Nat)
    (a : votes+blanks+oldOver = total) (b : votes+blanks+newOver = total) :
    oldOver = newOver := by omega

--@ 17411 17412 26275 | 两区同一候选人差异可互抵使全州入样合计无差，而分区仍须更正 | 数值反例，选夜与审计对应相同范围，未推断系统性问题
theorem offsettingCounts : ∃ x y u v : Nat, x+y = u+v ∧ x ≠ u ∧ y ≠ v ∧ u = x+1 :=
  ⟨20,30,21,29,by decide⟩

--@ 17412 17413 26275 | 手点与原报不一足以更正，扩大审计另需结果疑虑或系统性错误疑虑 | 仅触发条件，决定权仍属州务卿
theorem expandTest (old hand : Nat) (outcome systemic : Prop) (h : old ≠ hand) :
    (old ≠ hand ∧ ¬(old ≠ hand ∧ (outcome ∨ systemic))) ↔ ¬outcome ∧ ¬systemic := by grind

--@ 17411 17414 26275 | 按时交表且当天收到时，逐区公开不晚于选后第二十四日 | 无传递延迟，另受尽速和选举人最终确定前约束
theorem reportLimit (e received posted : Nat) (a : received ≤ e+14)
    (b : posted ≤ received+10) : posted ≤ e+24 := by omega

--@ 17414 26275 | 收件后第十日恰为选举人最终确定日时，等满十日公布已不符合严格先于要求 | 用不同整日比较，假定最终确定时刻与拟公布时刻相同
theorem strictElectors (received posted finalAt : Nat) (a : finalAt = received+10) :
    (posted ≤ received+10 ∧ ¬posted < finalAt) ↔ posted = finalAt := by omega

--@ 17414 26302 26275 | 年报即使早于二月一日亦可能迟于选举人确定，不能据此替代及时公布 | 年报日期与法定节点给定，允许另发可比较文件
theorem annualVsAudit (finalAt february : Nat) :
    (∃ annual, annual < february ∧ ¬annual < finalAt) ↔ finalAt < february := by
  constructor
  · rintro ⟨x,h⟩; omega
  · intro h; exact ⟨finalAt,by omega⟩

--@ 17411 26297 26301 | 州众议员记录及选民名单认证十五日内送出，若与审计表同日第十五日送则后者已迟 | 总统大选涉及该职位且入样，三件独立文书，附件要求另审
theorem returnsTogether (e day : Nat) :
    (day ≤ e+15 ∧ ¬day ≤ e+14) ↔ day = e+15 := by omega

-- Recount petitions. Absolute margin is supplied as a natural number.
def closeRace (margin total : Nat) := 200*margin ≤ total
def byFive (day minute last : Nat) := day < last ∨ (day = last ∧ minute ≤ 1020)

--@ 26304 | 全州重计半个百分点上限等价于票数整除二百，精确等号仍在范围内 | 法定分母与两领先者差额外给，非四舍五入
theorem closeCut (gap total : Nat) : closeRace gap total ↔ gap ≤ total/200 := by
  unfold closeRace; omega

--@ 26304 | 不足二百票的竞选只有零差额能过半个百分点门槛 | 正票数，限范围条件，签名及程序另审
theorem tinyRace (gap total : Nat) (h : 0 < total ∧ total < 200) :
    closeRace gap total ↔ gap = 0 := by unfold closeRace; omega

--@ 26304 | 同一两票差距在400票时不越线而399票时越线 | 比较两组合法票数，包含可能的第三候选人
theorem twoVoteEdge : closeRace 2 400 ∧ ¬closeRace 2 399 := by unfold closeRace; decide

--@ 26304 | 第十日地方申请和州级签名送核的下午五点界线含整点，止于下一分钟之前 | 普通选举，分钟从午夜计，无顺延
theorem minuteGate (m : Nat) : byFive 10 m 10 ↔ m < 1021 := by unfold byFive; omega

--@ 26304 | 初选地方申请与普通选举地方申请同日序的差异，跨越第六日下午五点之后至第十日下午五点 | 对照不同选举，非州级初选特别时限
theorem localWindows (d m : Nat) :
    (byFive d m 10 ∧ ¬byFive d m 6) ↔
    (d = 6 ∧ 1020 < m) ∨ (6 < d ∧ d < 10) ∨ (d = 10 ∧ m ≤ 1020) := by
  unfold byFive; omega

--@ 26304 17411 | 全州重计向州务卿提交的最后日期比审计报表截止日期晚一天 | 两类申请和表格分开，签名送核已按时，未将待官方汇总视为已有效
theorem statewideAfterAudit (d m : Nat) :
    (byFive d m 15 ∧ 14 < d) ↔ d = 15 ∧ m ≤ 1020 := by unfold byFive; omega

--@ 26304 | 选民数超过2500且分区投票的镇，两个申请区总签名够二十仍可有一区不足十 | 适格签名，非波士顿，分区门槛
theorem precinctSignatures : ∃ a b : Nat, 20 ≤ a+b ∧ ¬(10 ≤ a ∧ 10 ≤ b) :=
  ⟨9,11,by decide⟩

--@ 26304 | 波士顿一区五十人与一般十人门槛在登记员不必超额核签五分之一规则下分别对应六十与十二 | 仅给无需更多认证的数量，不是有效签名上限
theorem certification (boston ordinary : Nat) (a : boston = 50) (b : ordinary = 10) :
    boston+boston/5 = 60 ∧ ordinary+ordinary/5 = 12 := by omega

--@ 26304 | 州级初选若最后一天完成核签，则顺序合规的州务卿提交仅剩该日或次日 | 初选第六日核签，第三日前已送核，不额外假设下午五点
theorem primarySequence (cert file : Nat) (a : cert = 6) (b : cert ≤ file) (c : file ≤ 7) :
    file = 6 ∨ file = 7 := by omega

--@ 26304 | 适用地方普通重计十日排期上限和三日预告时，通知最晚在申请截止后第七日 | 排除全州职位和全州问题，按整日比较
theorem recountSchedule (cut notice date : Nat) (a : notice+3 ≤ date) (b : date ≤ cut+10) :
    notice ≤ cut+7 := by omega

--@ 26304 | 同一职位撤回请求后收到书面异议的七十二小时边界含第七十二小时 | 地方申请，按通知发出时刻起算，不推广全州联署撤回
theorem objectionLimit (sent received : Nat) (a : sent ≤ received) :
    received ≤ sent+72 ↔ received-sent ≤ 72 := by omega

--@ 26304 | 全州撤回的联署要求可覆盖第三名，第二名在界内不足以判断第三名是否须签 | 第三名距领先者恰半个百分点，与领先者及第二名均须参与
theorem thirdCandidate (total thirdGap secondGap : Nat) (a : 200*thirdGap = total)
    (b : secondGap ≤ thirdGap) : closeRace thirdGap total ∧ closeRace secondGap total := by
  unfold closeRace; omega

--@ 26303 26305 | 适格选举争议在第三十日送达而触发机器检查时，五日检查窗口可越过通常三十日封存节点 | 同日收到通知，常规选举，排除特殊临近初选，非延长封存的结论
theorem contestInspection (e n inspect : Nat) (a : n = e+30)
    (b : n ≤ inspect) (c : inspect ≤ n+5) : e+30 ≤ inspect ∧ inspect ≤ e+35 := by omega

--@ 26304 26305 | 登记员改判接纳的缺陷缺席票内封，普通重计开封与机器重计无令保持密封出现分支差异 | 仅对照两种程序，机器特别条文不自动套入普通纸票
theorem sealedDifference (accept court : Prop) :
    (accept ∧ ¬(accept ∧ court)) ↔ accept ∧ ¬court := by grind

--@ 26304 26306 17407 | 电子重计申请未指定手点时走程序测试过的计票设备，不能因原入样而要求继续该职位手点审计 | 有效申请覆盖本区，设备符合条件
theorem recountMethod (requestHand : Prop) (n : Nat) :
    (¬inAudit True True True n True True ∧ ¬requestHand) ↔ ¬requestHand := by
  simp [inAudit]

--@ 26307 26304 | 重计现场观察权不自动成为点票人员披露受质疑投票资料的法律要求 | 有权观察且无独立法律要求
theorem challengePrivacy (observe required : Prop) (h : observe) :
    (observe ∧ ¬(observe ∧ required)) ↔ ¬required := by grind

--@ 26308 26304 | 已提交市级重计申请时计毕尚未修正记录仍不足宣告，取得证书又是履职的独立条件 | 申请持续有效并正常完成，排除撤回
theorem authorityGap (counted amended certificate : Prop) (a : counted) :
    ¬(counted ∧ amended ∧ certificate) ↔ ¬amended ∨ ¬certificate := by grind

--@ 26304 | 全州至少一千签名与差额门槛为不同筛选项，恰越票差上限一票时增签无济 | 其他手续均齐，差额按官方汇总，非地方申请
theorem signaturesNotMargin (total signatures : Nat) (a : 1000 ≤ signatures) :
    1000 ≤ signatures ∧ ¬closeRace (total/200+1) total := by
  rw [closeCut]; omega

--@ 26304 | 选区级重计按初选提名人数四分之一作最低整数门槛时，不整除不能简单截尾 | 解释假设为至少四分之一，提名人数外给，不断言实际舍入法
theorem districtRounding (required : Nat) :
    (4*(required/4) < required) ↔ required%4 ≠ 0 := by omega

--@ 26304 26303 | 全州重计的六十日保管届满不消除仍待解决的独立选举争议保管事由 | 第三十日已合法送达，争议直到第六十日后才决，未撤回
theorem preserveContest (e endAt : Nat) (h : e+60 < endAt) :
    ∃ day, e+60 ≤ day ∧ e+30 ≤ day ∧ day < endAt := by
  exact ⟨e+60,by omega⟩

--@ 26304 26305 | 常规机器检查结束即释放机器不等于全州重计选票保管已届满 | 重计申请选后第十五日即转达登记员，五日内查毕，非特殊选举
theorem machineVsBallot (e received inspected : Nat) (a : received = e+15)
    (b : inspected ≤ received+5) : inspected+40 ≤ e+60 := by omega

--@ 26275 17414 | 审计结果公布的十日不能充当差异原因分析的一百八十日终点，若同日起算两个上限相差一百七十日 | 二者皆有义务，起点恰相同，另有尽快及选举人要求
theorem separateReports (day results findings : Nat) (a : results ≤ day+10)
    (b : findings = day+180) : results+170 ≤ findings := by omega

--@ 17409 17410 | 两个工作日截止若距抽签仅剩不足整二十四小时则双重预告无法在抽签后满足 | 条件不可满足测试，不断言存在这种实际日历
theorem impossibleNotice (draw limit ad stateNotice : Nat) (short : limit < draw+24)
    (a : draw ≤ ad) : ¬∃ start, ad+24 ≤ start ∧ stateNotice+24 ≤ start ∧ start ≤ limit := by
  rw [auditFeasible]; omega
end MA.Ballot46
#print axioms MA.Ballot46.stateSpan
#print axioms MA.Ballot46.cityLastStart
#print axioms MA.Ballot46.queueTail
#print axioms MA.Ballot46.earlierVoter
#print axioms MA.Ballot46.preparation
#print axioms MA.Ballot46.voterPackets
#print axioms MA.Ballot46.boundaryFeet
#print axioms MA.Ballot46.substitution
#print axioms MA.Ballot46.boxWitness
#print axioms MA.Ballot46.depositAlternative
#print axioms MA.Ballot46.splitLists
#print axioms MA.Ballot46.listExceptions
#print axioms MA.Ballot46.checkout
#print axioms MA.Ballot46.railStaff
#print axioms MA.Ballot46.capacitySwitch
#print axioms MA.Ballot46.compartmentRange
#print axioms MA.Ballot46.companion
#print axioms MA.Ballot46.reentry
#print axioms MA.Ballot46.orderLimits
#print axioms MA.Ballot46.proceduralDefect
#print axioms MA.Ballot46.officeRelease
#print axioms MA.Ballot46.centralReturn
#print axioms MA.Ballot46.liveCount
#print axioms MA.Ballot46.envelopeOver
#print axioms MA.Ballot46.allArrived
#print axioms MA.Ballot46.specialCustody
#print axioms MA.Ballot46.listCopy
#print axioms MA.Ballot46.newCopy
#print axioms MA.Ballot46.ascertainable
#print axioms MA.Ballot46.sampleMinimal
#print axioms MA.Ballot46.firstJump
#print axioms MA.Ballot46.extraHundred
#print axioms MA.Ballot46.notLocalCeiling
#print axioms MA.Ballot46.precinctExit
#print axioms MA.Ballot46.otherPrecinct
#print axioms MA.Ballot46.oneQuestion
#print axioms MA.Ballot46.trainingNotice
#print axioms MA.Ballot46.auditFeasible
#print axioms MA.Ballot46.startFloor
#print axioms MA.Ballot46.tallyMarker
#print axioms MA.Ballot46.auditBlocks
#print axioms MA.Ballot46.multipleSeats
#print axioms MA.Ballot46.discernibleName
#print axioms MA.Ballot46.missingNightColumn
#print axioms MA.Ballot46.recoverOver
#print axioms MA.Ballot46.offsettingCounts
#print axioms MA.Ballot46.expandTest
#print axioms MA.Ballot46.reportLimit
#print axioms MA.Ballot46.strictElectors
#print axioms MA.Ballot46.annualVsAudit
#print axioms MA.Ballot46.returnsTogether
#print axioms MA.Ballot46.closeCut
#print axioms MA.Ballot46.tinyRace
#print axioms MA.Ballot46.twoVoteEdge
#print axioms MA.Ballot46.minuteGate
#print axioms MA.Ballot46.localWindows
#print axioms MA.Ballot46.statewideAfterAudit
#print axioms MA.Ballot46.precinctSignatures
#print axioms MA.Ballot46.certification
#print axioms MA.Ballot46.primarySequence
#print axioms MA.Ballot46.recountSchedule
#print axioms MA.Ballot46.objectionLimit
#print axioms MA.Ballot46.thirdCandidate
#print axioms MA.Ballot46.contestInspection
#print axioms MA.Ballot46.sealedDifference
#print axioms MA.Ballot46.recountMethod
#print axioms MA.Ballot46.challengePrivacy
#print axioms MA.Ballot46.authorityGap
#print axioms MA.Ballot46.signaturesNotMargin
#print axioms MA.Ballot46.districtRounding
#print axioms MA.Ballot46.preserveContest
#print axioms MA.Ballot46.machineVsBallot
#print axioms MA.Ballot46.separateReports
#print axioms MA.Ballot46.impossibleNotice
