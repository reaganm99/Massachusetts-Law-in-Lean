import Std
namespace MA.Benefit45

def grantStart (file determination : Nat) := min determination (file+30)

--@ 32922 32925 4688 | 资格决定与正式通知同日，仍在45日内却已触发30日未通知听证事由的日期精确为第31至45日 | 同日签完收件且无较早通知，适用§3且非六岁以下家庭豁免，期限末开放，不推定资格
theorem noticeGap (f decision : Nat) :
    (decision ≤ f+45 ∧ f+30 < decision ∧ grantStart f decision < decision) ↔
    f+31 ≤ decision ∧ decision ≤ f+45 := by unfold grantStart;omega

--@ 32922 32925 | 最迟第45日肯定决定与起算日最多相差15日，等号有唯一位置 | 适用§3决定期限，签完收件日与申请日一致，起算非到账
theorem lag (f approved : Nat) (h : approved ≤ f+45) :
    approved - grantStart f approved ≤ 15 ∧
      (approved - grantStart f approved = 15 ↔ approved = f+45) := by unfold grantStart;omega

--@ 32915 32925 | 以整日先后计求职材料在批准日前交且批准不晚于45日则材料至迟第44日 | 建模严格早一日，同日有时刻顺序另论，非豁免成年申请人，无正当理由，含合格中心证明
theorem searchFeasible (f evidence : Nat) :
    (evidence ≤ f+60 ∧ ∃ approve, evidence < approve ∧ approve ≤ f+45) ↔
      evidence ≤ f+44 := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨by omega,evidence+1,by omega⟩

--@ 32915 32925 | 申请后第46至60日交求职资料虽在60日之内，已无法赶上45日内批准 | 仅同时满足批准与交件的时序，允许同日先交；不妨碍按期拒绝、临时援助或豁免
theorem searchCounter (f e : Nat) :
    (e ≤ f+60 ∧ ¬∃ a, e ≤ a ∧ a ≤ f+45) ↔ f+46 ≤ e ∧ e ≤ f+60 := by
  constructor
  · rintro ⟨h,k⟩;have : ¬e ≤ f+45 := fun m => k ⟨e,by omega⟩;omega
  · rintro ⟨_,_⟩;exact ⟨by omega,fun ⟨_,_,_⟩ => by omega⟩

--@ 32915 32917 32925 | 每周求职证明违规与重申请未尽善意努力均不能单凭该项把全部成人及子女补助归零 | 各自适用且保留正额未成年子女部分，单独考察条内保护，不保证延长、不排除独立失格
theorem protectedChild (adult child : Nat) (h : child>0) :
    (adult+child)-adult = child ∧ 0 < (adult+child)-adult := by omega

--@ 32918 | 未获批准提款按月扣回，前两期未超额时最后一期扣足且不超的金额唯一 | 仍领取，整额输入且第三期余额够扣，未假定法定月扣率
theorem escrow (used a b final : Nat) (h : a+b ≤ used) :
    a+b+final=used ↔ final=used-a-b := by omega

--@ 32922 32931 | 特定波士顿收容所收费上限确保扣费后保留非食宿部分 | New Chardon临居家庭仍合格，忽略项目外收入，只作算术剩余，不授权直接扣款
theorem shelter (foodHousing other fee : Nat) (h : fee ≤ foodHousing) :
    other ≤ foodHousing+other-fee ∧
    (foodHousing+other-fee=other ↔ fee=foodHousing) := by omega

--@ 32922 | 丧葬总费在3500美元以内且资源不足时，1100美元付款上限恰在缺口超过该额时无法补齐 | 直接支付给殡葬机构，给付属裁量，不计后续遗产追偿
theorem funeral (bill assets : Nat) (h : bill ≤ 3500) :
    (bill ≤ 3500 ∧ ∃ pay, pay ≤ 1100 ∧ assets+pay=bill) ↔
      assets ≤ bill ∧ bill ≤ assets+1100 := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨h,bill-assets,by omega⟩

--@ 32913 32922 | 机构照护可追溯上界与普通现金起算最晚日期间至多60日 | 机构确实提供服务且在申请前30日内，规则另限合理期；两类时钟并列，非连续给付
theorem institution (care filed approved : Nat) (h : filed ≤ care+30) :
    grantStart filed approved ≤ care+60 := by unfold grantStart;omega

--@ 32916 5047 | 双亲不同起月取最早者后，共同60个月终点恰为原两终点之较早者 | 同一援助单元，月序按半开区间，不另给个人60个月
theorem sharedWindow (x y : Nat) :
    min x y+60 = min (x+60) (y+60) := by omega

--@ 5047 32916 | 在固定60月内，累计24月首尾两段间的暂停最多36月，不能暂停60月钟 | 一次整单元停领或豁免后恢复，其余月份全计，无延长
theorem pauseRoom (before after pause : Nat) (h : before+after=24) :
    before+pause+after ≤ 60 ↔ pause ≤ 36 := by omega

--@ 5047 5048 | 仅个别成员受制裁仍累计，改成全单元失格则暂停，恰在原有21个月时改变第22月延期申请窗口 | 新增一个月，非豁免受领人，假设仍处同一连续期且无其他停计
theorem sanctionScope (used : Nat) :
    (22 ≤ used+1 ∧ ¬22 ≤ used) ↔ used=21 := by omega

--@ 5047 5048 32917 | 完成22个月即可请求且尚有普通累计余额的情形恰为22或23个月 | 同一连续期内，非豁免，不等于批准或免除首次24个月目标
theorem beforeLimit (n : Nat) :
    (22 ≤ n ∧ 0 < 24-n) ↔ n=22 ∨ n=23 := by omega

--@ 5048 | 两次获准培训延期若均取足最多覆盖六个月，所需七个月不能由这两次覆盖 | 仅特定教育培训条款的两次，通用延期无总次数上限
theorem twoExtensions (need : Nat) :
    (∃ a b, a ≤ 3 ∧ b ≤ 3 ∧ need ≤ a+b) ↔ need ≤ 6 := by
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _;exact ⟨3,3,by omega⟩

--@ 5048 4712 | 每周35小时且其余条件满足的延期申请与听证推翻拒绝的权限仍分开 | 已提出请求且对应固定版343.610(D)，只检验推翻所需滥用裁量认定，不自动推断滥用
theorem reviewLimit (hours : Nat) (qualified abuse : Prop) :
    ((hours=35 ∧ qualified) ∧ ¬((hours=35 ∧ qualified) ∧ abuse)) ↔
      hours=35 ∧ qualified ∧ ¬abuse := by grind

--@ 32922 5063 32921 5054 5056 | 固定版120日一般预产门槛与无此日数的医学验证分支恰在超过120日且非青少年出勤特例时分离 | 仅比较版本文字，其他要件满足且已医学验证；203旧号另核，不作为现行拒付依据
theorem dueDateText (days : Nat) (teen meets : Prop) :
    ¬(days ≤ 120 ∨ (teen ∧ meets)) ↔ 121 ≤ days ∧ (¬teen ∨ ¬meets) := by grind

--@ 32911 5062 5065 | 十八岁学生已满足全日制时，预计毕业日恰逢十九岁生日会被严格早于条件排掉 | 其余学段及证明满足，只比预计毕业门槛，非已毕业月末待遇
theorem birthday (grad birth : Nat) :
    (grad ≤ birth ∧ ¬grad < birth) ↔ grad=birth := by omega

--@ 5065 5064 | 学校自行认定全日制可补足每周不足30小时，不能补足预计毕业过迟 | 18岁接续分支，合格学校或同等职业课程，未满18岁出勤规则另核
theorem schoolSchedule (hours grad birthday : Nat) (school : Prop) :
    (((30 ≤ hours ∨ school) ∧ grad < birthday) ∧ ¬(30 ≤ hours ∧ grad < birthday)) ↔
      hours < 30 ∧ school ∧ grad < birthday := by grind

--@ 5065 | 在学成绩单超过45日不当然允许自行声明，全套证明不可得且补充联系失败才进入该路径 | 仅当期成绩单，无其他相关材料，已检查暑期替代，书面预计毕业日期另需
theorem declaration (age : Nat) (collateral : Prop) :
    ¬(age ≤ 45 ∨ collateral) ↔ 46 ≤ age ∧ ¬collateral := by grind

--@ 5064 5052 5062 | 不到十八岁且已过强制出勤年龄界线的16与17岁仍有不在校时ESP要求 | 固定版非青少年父母，未对课程豁免作结论
theorem youth (age : Nat) :
    (age < 18 ∧ ¬ age < 16) ↔ age=16 ∨ age=17 := by omega

--@ 5052 | 季度九次无故缺勤足以进入观察，但分布为每月三次时未越月度制裁线 | 三个上课月、资料按时，月度制裁限已在观察期，比较数值不追溯处罚
theorem attendance (a b c : Nat) :
    (a ≤ 3 ∧ b ≤ 3 ∧ c ≤ 3 ∧ 8 < a+b+c) ↔ a=3 ∧ b=3 ∧ c=3 := by omega

--@ 5052 | 满六个月后滚动六校月超过十次仍会阻止退出，最早退出取决于新旧月份差 | 依固定版观察，已满最低期，旧窗总数含离窗月，连续更新一次
theorem rolling (total leaving incoming : Nat) (h : leaving ≤ total) :
    total-leaving+incoming ≤ 10 ↔ total+incoming ≤ 10+leaving := by omega


def responsible (age : Nat) (childRelative unmarriedOther : Prop) :=
  20 ≤ age ∧ childRelative ∧ ¬unmarriedOther
--@ 5053 5055 5067 5068 | 已成立亲子关系且达到20岁也可能被未婚另一家长排除，书面居住证明不能补救 | 只按子女亲属同住分支，亲子经裁判及文书确认，无其他监护、独立或项目路径
theorem parentRoute (age : Nat) (other : Prop) (h : 20 ≤ age) :
    ¬responsible age True other ↔ other := by simp [responsible,h]

--@ 5054 5056 | 结构化居住项目内取得高中或同等证书免去入学进度要求，不免生活及育儿等其他课程 | 已持证，非产后三个月，其他条件独立满足，另列课程作为合取项
theorem shelterClasses (enrolled diploma other : Prop) (h : diploma) :
    ((diploma ∨ enrolled) ∧ other) ↔ other := by simp [h]

--@ 5054 5053 | 青少年家长无正当理由首次出勤违约持续至第31日才越过仅减本人份额阶段 | 已超产后三个月，有可用托育，非再次违约，只有该亲子二人，首日记1
theorem attendancePenalty (days adult child : Nat) (h : child>0) :
    (0 < (if 30 < days then 0 else adult+child-adult)) ↔ days ≤ 30 := by split <;> omega

def away (expected : Nat) (removed good : Prop) := ¬removed ∧ (expected ≤ 120 ∨ good)
--@ 5069 5072 32930 | 州外一次短访中共同居住仍可按临时离家满足，但州居住出现可反驳推定，交集为31到120日 | 本年无其他离境，预期与实际相同，无移除及额外事由，已履行访前访后通知，不推定停发
theorem absenceBand (days : Nat) :
    (away days False False ∧ (30 < days ∨ 90 < days)) ↔
      31 ≤ days ∧ days ≤ 120 := by simp [away];omega

--@ 5069 5072 | 四次均不超过30日的短访可以仅因年度累计超过90日触及州居住推定，三次不能 | 同一自然年、旅行互不重叠，按严格超过90日，固定版文字有歧义，不判断是否反驳成功
theorem fourTrips (a b c : Nat) (ha : a ≤ 30) (hb : b ≤ 30) (hc : c ≤ 30) :
    a+b+c ≤ 90 ∧ 90 < 30+30+30+1 := by omega

--@ 5069 5072 | 知悉将离家超过120日后五日通知与离州最初30日通知上界相交时，知悉过晚会丧失同日报送方案 | 两项同时适用，整日差，另有保留居住意图证明，未预先报备，仍可走听证
theorem lateKnowledge (left knew : Nat) :
    (∃ sent, knew ≤ sent ∧ sent ≤ knew+5 ∧ sent ≤ left+30) ↔ knew ≤ left+30 := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨knew,by omega⟩

--@ 32930 5071 32922 | 永久迁出后普通居住条件不满足，法定过渡授权若已实施，逾三个月还须不超过新州待遇 | 仅本州与新州互惠且仍在合理必要过渡期，检验授权边界，不声称已有实施规则
theorem reciprocal (months proposed other : Nat) (agreement : Prop) (h : 3 < months) :
    (agreement ∧ (3 < months → proposed ≤ other)) ↔ agreement ∧ proposed ≤ other := by simp [h]

--@ 5070 32919 | 无固定住址者可用联系证明或签名声明核居住，仍未交身份信息时收入资产证明缺一不可 | 无家可归且文件不可得，已有定居意图，为受扶养人申请，未交公民或移民身份资料
theorem homeless (contact signed income assets : Prop) (ok : contact ∨ signed) :
    ¬((contact ∨ signed) ∧ income ∧ assets) ↔ ¬income ∨ ¬assets := by grind

--@ 5082 5083 5085 5086 | 转送后可信主张需进一步调查时即使未取得列举证据，执行暂停与本项待遇保护仍可同时成立 | 已告知事实并主张正当理由，决定未作，排除其他停发事由
theorem pending (pendingDecision evidence credible : Prop) :
    ((pendingDecision ∧ (evidence ∨ credible)) ∧ ¬evidence) ↔
      pendingDecision ∧ credible ∧ ¬evidence := by grind

--@ 5083 5088 | 收养咨询超过三个月就不能仅依咨询取得正当理由，但法院收养程序未决可独立支持 | 两项均具相应证明，普通资格复核时，无其他豁免，复核不当然要求重交
theorem adoption (months : Nat) (caseOpen : Prop) :
    ((months ≤ 3 ∨ caseOpen) ∧ ¬ months ≤ 3) ↔ 3 < months ∧ caseOpen := by grind

--@ 5082 5084 5085 | 亲自合作会造成规定伤害与不需参与的执行安全可以并存，前者不当然阻止继续执行 | 已充分评估并认定正当理由，已书面告知，未撤回，独立安全认定输入
theorem separateRisk (participantHarm safe : Prop) (h : participantHarm) :
    (participantHarm ∧ safe) ↔ safe := by simp [h]

--@ 5085 5086 | 未记载补证延期时，在通常30日期限内提出的待决保护最迟可至决定日，逾期不等于决定 | 只检验日序，保护持续至决定前，窗口采用决定前整日
theorem hold (claim day : Nat) :
    (∃ decideDay, day < decideDay ∧ decideDay ≤ claim+30) ↔ day < claim+30 := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro _;exact ⟨claim+30,by omega⟩

--@ 5087 5047 | 受制裁人签意愿书到推定配合的最晚日差随非工作日增加，不能固定为73日 | 三工作日内寄出，沉默70日从寄出算，未有新缺席决定，单成员制裁不暂停普通计月
theorem deemed (signed sent off : Nat) (h : sent ≤ signed+3+off) :
    sent+70 ≤ signed+73+off ∧ (signed+73 < sent+70 ↔ signed+3 < sent) := by omega

--@ 4676 4682 4688 4690 4691 | 普通书面措施90日与未发书面通知120日分支给出差异的区间是第91至120日 | TAFDC同日起算反事实对照，DOH实收，非税款、非SNAP、无豁免，末日开放
theorem appealWindows (origin filed : Nat) :
    (¬filed ≤ origin+90 ∧ filed ≤ origin+120) ↔ origin+91 ≤ filed ∧ filed ≤ origin+120 := by omega

--@ 4677 4682 4685 4686 | 可免提前通知的减停仍须最迟措施当日发充分通知，比常规十日提前要求宽出的区间为零至九日 | 有明确签字自愿停止，通知内容完整，非月报分支，日历日
theorem sameDay (sent action : Nat) :
    (sent ≤ action ∧ ¬sent+10 ≤ action) ↔ sent ≤ action ∧ action-sent ≤ 9 := by omega

--@ 4685 4687 5087 | 抚养费不合作制裁的专项通知齐备不等于减额通知通用项齐备 | 假定专项项及代理权书面说明满足，通用项还须引据、申请期限与继续给付说明，非自动调整
theorem sanctionNotice (citation deadline pendingAid : Prop) :
    ¬(citation ∧ deadline ∧ pendingAid) ↔ ¬citation ∨ ¬deadline ∨ ¬pendingAid := by grind

--@ 4677 4682 4692 | 在十日提前期结束后但仍在九十日申请窗内，单靠及时申诉不能取得继续给付 | 明确十日通知，排除推定资格撤销及后续变动，跳过第十日边界，末日开放
theorem continuedAid (mailed filed : Nat) (h : mailed+10 < filed) :
    (filed ≤ mailed+90 ∧ ¬filed ≤ mailed+10) ↔ filed-mailed ≤ 90 := by omega

--@ 4682 4693 4694 | 45日决定案件按普通十日预告，发听证通知最迟请求后第35日才存在如期安排 | 不请求缩短，允许听证当日决定，末日开放，无延长，只看时间可行性
theorem calendar (requested mailed : Nat) :
    (∃ heard ruled, mailed+10 ≤ heard ∧ heard ≤ ruled ∧ ruled ≤ requested+45) ↔
    mailed ≤ requested+35 := by
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _;exact ⟨mailed+10,mailed+10,by omega⟩

--@ 4682 4716 4688 | 未处理申请案件在45日决定及30日执行均遵守时给付至迟请求后75日，等号迫使两段都取满 | 有待遇应付，非纯不当行为，未延长且各末日开放
theorem payment (req ruled paid : Nat) (h : ruled ≤ req+45) (k : paid ≤ ruled+30) :
    paid ≤ req+75 ∧ (paid=req+75 ↔ ruled=req+45 ∧ paid=ruled+30) := by omega

--@ 4682 4690 | 顺延增加的受理范围精确由名义末日至下一开放日的日差决定 | 提交日按实收，名义末日及其后连续关闭天数外生，90日正常上诉
theorem closure (notice received closed : Nat) :
    (received ≤ notice+90+closed ∧ ¬received ≤ notice+90) ↔
      0 < received-(notice+90) ∧ received-(notice+90) ≤ closed := by omega


--@ 4683 4684 4677 4704 | 听障当事人自带翻译可免指定翻译，但双语书面授权也无法让该人兼任代表 | 当事人确有听障，区分免指定与兼任，不排除其他辅助
theorem dualRole (hearingImpaired own waiver signed : Prop) (h : own) (k : signed) :
    (¬(hearingImpaired ∧ ¬own ∧ ¬waiver) ∧ ¬(signed ∧ ¬hearingImpaired)) ↔ hearingImpaired := by grind

--@ 4680 4694 4693 | 因残障不能到指定地点时，即便可申请电话方式，普通十日预告仍独立 | 假设已获电话安排，未申请缩短，距听证不足十日
theorem remote (mailed heard : Nat) (h : mailed ≤ heard) :
    ¬mailed+10 ≤ heard ↔ heard-mailed < 10 := by omega

--@ 4695 4703 4689 | 被控工作人员未到场申请重开的五日与申请人未出席通知后十日改期窗口不同 | 同日发缺席通知的两案，排除闭门顺延，各有正当理由，重开仍属裁量
theorem nonappearance (hearing request : Nat) :
    (¬request ≤ hearing+5 ∧ request ≤ hearing+10) ↔
      hearing+6 ≤ request ∧ request ≤ hearing+10 := by omega

--@ 4695 4691 | 申请撤销缺席驳回时，及时签字且缺席有正当理由仍不足以豁免事前未通知的说明 | 仅343.320(C)，两个理由均须被认可，十日期满开放
theorem vacate (dismissal filed : Nat) (missed noNotice : Prop) (a : missed) :
    (filed ≤ dismissal+10 ∧ missed ∧ noNotice) ↔ filed ≤ dismissal+10 ∧ noNotice := by simp [a]

--@ 4696 4694 | 未推进申诉的说明令裁断权仅在已排期兼已指定听证官时移交 | 说明令已发，排期本身不足，未推定必须驳回
theorem prosecution (scheduled officer : Prop) :
    (scheduled ∧ ¬(scheduled ∧ officer)) ↔ scheduled ∧ ¬officer := by grind

--@ 4697 4700 4701 4693 | 听证当场可阅卷无法补足事前预约查阅机会，告知查阅权也不能替代该机会 | 限允许查阅的案卷，当事人要求阅览，未另有保密限制
theorem inspect (advance during notified : Prop) (d : during) (n : notified) :
    ¬(notified ∧ advance ∧ during) ↔ ¬advance := by grind

--@ 4698 4691 4689 | 不当行为和解需要三方参与，双方同意不能消除员工异议，且考虑调整本身不允许延期 | 无申请人延迟请求，未正式撤回，区分和解与撤回
theorem settlement (agency appellant worker : Prop) :
    ((agency ∧ appellant) ∧ ¬(agency ∧ appellant ∧ worker)) ↔ agency ∧ appellant ∧ ¬worker := by grind

--@ 4699 4704 4703 | DOH两工作日内签发传票并不保证留足合理准备期 | 书面申请、非公证签发，假设个案需三工作日，听证在请求后第四工作日，撤改仍裁量
theorem subpoena (request issued : Nat) :
    (issued ≤ request+2 ∧ request+4 < issued+3) ↔ issued=request+2 := by omega

--@ 4705 4710 4711 4712 | 仅重开记录不等于重开听证，若无回应协议或放弃，事后材料仍受决定依据排除文字限制 | 对照343.600和610(A)，只比较书面条件，未裁断两条应否合并解释
theorem recordOnly (recordOpened hearingOpened stip waiver : Prop) :
    ((recordOpened ∨ hearingOpened) ∧ ¬(hearingOpened ∨ stip ∨ waiver)) ↔
    recordOpened ∧ ¬hearingOpened ∧ ¬stip ∧ ¬waiver := by grind

--@ 4706 4710 4704 | 已命令的独立医疗检查即使计入案卷仍须部门负担，不能以当事人承担录音副本费用抵充 | 仅分配检查和主动申请副本两笔费用，均已发生
theorem assessmentCost (exam copyCost : Nat) :
    (exam+copyCost=copyCost) ↔ exam=0 := by omega

--@ 4707 4709 4691 4712 | 合并听证的法律或政策条件不意味着必属纯合法性争议或自动调整驳回事由 | 无事实争议且仅政策解释，政策未被挑战合法性、非自动调整，合并属裁量
theorem grouping (policy legality automatic disputed : Prop) :
    (((policy ∨ legality) ∧ ¬disputed) ∧ ¬(legality ∨ automatic)) ↔
      policy ∧ ¬disputed ∧ ¬legality ∧ ¬automatic := by grind

--@ 4708 4711 4704 | 闭会后重开须在七日内发通知，不能把七日当作最少提前通知期 | 仅比较重开发信与提前量，若另要求提前十天且第七天发，最早第十七天，非单纯续会
theorem reopen (ordered mailed hearing : Nat) (h : mailed=ordered+7) :
    (mailed ≤ ordered+7 ∧ mailed+10 ≤ hearing) ↔ ordered+17 ≤ hearing := by omega

--@ 4713 4714 4718 | 请求翻译员收决定副本并未以此替代对本人和授权代表的书面司法复核告知 | 已有代表且请求副本，分别计当事人与代表的告知，未要求翻译员也获独立告知
theorem service (copies party rep : Prop) (h : copies) :
    ¬(copies ∧ party ∧ rep) ↔ ¬party ∨ ¬rep := by grind

--@ 4679 4715 4717 4718 | 发回请求从签发起14日，通常司法复核从收到起30日，两名义末日差为16日加送达延迟 | 未实际申请发回的比较，期限末开放，发回还需总法律顾问建议与充分理由
theorem reviewGap (issue received : Nat) (h : issue ≤ received) :
    received+30-(issue+14)=16+(received-issue) := by omega

--@ 4716 4717 4718 | 发回被拒后司法复核以最终行动为基点，若拒绝晚于原收件则新名义末日晚于通常复核末日 | 合格发回申请，30日均无顺延，未假设申请当然停止原执行
theorem denialReset (issued received denied : Nat) (h : issued ≤ received) :
    (received+30 < denied+30 ∧ issued+30 < denied+30) ↔ received < denied := by omega

--@ 4719 4710 4681 | 去标识公开决定与诉后案卷查阅的资料范围不同，单给决定没有提供录音及全部书证 | 已提司法复核，采用查阅和听取的提供方式，非要求免费转录
theorem access (decision documentary audio : Prop) (h : decision) :
    (decision ∧ ¬(documentary ∧ audio)) ↔ ¬documentary ∨ ¬audio := by grind



--@ 4689 4703 4695 4716 | 被控雇员有权答辩但受通知后不到场不阻止裁断，若仅有不当行为认定，纪律时钟与给付时钟分开 | 仅计裁定需采取的纪律行动，未决定开除，换经办人另须履行
theorem employeeOnly (issued personnel paymentDate : Nat)
    (h : personnel ≤ issued+30) (late : issued+30 < paymentDate) :
    personnel < paymentDate ∧ ¬(personnel ≤ issued+30 ∧ paymentDate ≤ issued+30) := by omega

--@ 4682 4690 4689 | 不当行为申诉于通常120日最后一日到达，若当日通知补充场所等资料，补正期可到第130日 | 已有书面请求，缺要素须通知补交，假设独立十日自该通知算，无顺延或宣誓延期
theorem correction (incident filed supplied : Nat) (h : filed=incident+120) :
    (incident+120 < supplied ∧ supplied ≤ filed+10) ↔
    incident+121 ≤ supplied ∧ supplied ≤ incident+130 := by omega

--@ 4705 32922 4713 | 追溯调整按全部条件具备日而非证据提交日，和初次起算公式相同只在两分支各自对应的日期 | 非SNAP，比较不同程序的文字时点，不认定两条同时适用，亦不更改资格事实
theorem effective (file decision eligible proof : Nat) (h : eligible < proof) :
    (grantStart file decision=eligible ∧ proof ≠ eligible) ↔
      (decision ≤ file+30 ∧ eligible=decision) ∨ (file+30 ≤ decision ∧ eligible=file+30) := by
  unfold grantStart;omega

--@ 4691 4709 4707 | 仅自动调整法规且无个案事实争议时，若另争计算正确性，则该项法定驳回事由不成立 | 假定计算问题为共同法律解释，仍须检验合并其他条件，非纯合法性争议
theorem computationDispute (automatic math individualFact : Prop) :
    ((automatic ∧ ¬individualFact) ∧ ¬(automatic ∧ ¬math)) ↔
      automatic ∧ math ∧ ¬individualFact := by grind

--@ 4711 4682 4693 | 同时按重开通知七日、普通听证提前十日及请求后45日裁决时，若通知用满七日，重开决定最迟在第28日 | 同时采用普通预告是条件假设，末日开放，未延期，允许复会当日裁决
theorem reopeningBudget (request reopened : Nat) :
    (∃ hearing, reopened+7+10 ≤ hearing ∧ hearing ≤ request+45) ↔ reopened ≤ request+28 := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro _;exact ⟨request+45,by omega⟩


end MA.Benefit45
#print axioms MA.Benefit45.noticeGap
#print axioms MA.Benefit45.lag
#print axioms MA.Benefit45.searchFeasible
#print axioms MA.Benefit45.searchCounter
#print axioms MA.Benefit45.protectedChild
#print axioms MA.Benefit45.escrow
#print axioms MA.Benefit45.shelter
#print axioms MA.Benefit45.funeral
#print axioms MA.Benefit45.institution
#print axioms MA.Benefit45.sharedWindow
#print axioms MA.Benefit45.pauseRoom
#print axioms MA.Benefit45.sanctionScope
#print axioms MA.Benefit45.beforeLimit
#print axioms MA.Benefit45.twoExtensions
#print axioms MA.Benefit45.reviewLimit
#print axioms MA.Benefit45.dueDateText
#print axioms MA.Benefit45.birthday
#print axioms MA.Benefit45.schoolSchedule
#print axioms MA.Benefit45.declaration
#print axioms MA.Benefit45.youth
#print axioms MA.Benefit45.attendance
#print axioms MA.Benefit45.rolling
#print axioms MA.Benefit45.parentRoute
#print axioms MA.Benefit45.shelterClasses
#print axioms MA.Benefit45.attendancePenalty
#print axioms MA.Benefit45.absenceBand
#print axioms MA.Benefit45.fourTrips
#print axioms MA.Benefit45.lateKnowledge
#print axioms MA.Benefit45.reciprocal
#print axioms MA.Benefit45.homeless
#print axioms MA.Benefit45.pending
#print axioms MA.Benefit45.adoption
#print axioms MA.Benefit45.separateRisk
#print axioms MA.Benefit45.hold
#print axioms MA.Benefit45.deemed
#print axioms MA.Benefit45.appealWindows
#print axioms MA.Benefit45.sameDay
#print axioms MA.Benefit45.sanctionNotice
#print axioms MA.Benefit45.continuedAid
#print axioms MA.Benefit45.calendar
#print axioms MA.Benefit45.payment
#print axioms MA.Benefit45.closure
#print axioms MA.Benefit45.dualRole
#print axioms MA.Benefit45.remote
#print axioms MA.Benefit45.nonappearance
#print axioms MA.Benefit45.vacate
#print axioms MA.Benefit45.prosecution
#print axioms MA.Benefit45.inspect
#print axioms MA.Benefit45.settlement
#print axioms MA.Benefit45.subpoena
#print axioms MA.Benefit45.recordOnly
#print axioms MA.Benefit45.assessmentCost
#print axioms MA.Benefit45.grouping
#print axioms MA.Benefit45.reopen
#print axioms MA.Benefit45.service
#print axioms MA.Benefit45.reviewGap
#print axioms MA.Benefit45.denialReset
#print axioms MA.Benefit45.access
#print axioms MA.Benefit45.employeeOnly
#print axioms MA.Benefit45.correction
#print axioms MA.Benefit45.effective
#print axioms MA.Benefit45.computationDispute
#print axioms MA.Benefit45.reopeningBudget
