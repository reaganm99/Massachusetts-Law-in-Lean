import Std
namespace MA.School43
-- M.G.L. c.71 with c.76 §§16 and 21. Whole-day differences unless noted.
-- Review models test only the cited conditions. No criminal adjudication is inferred.
def specialAppeal (expelled : Bool) (request hearing decision : Nat) :=
  request ≤ 5 ∧ request ≤ hearing ∧
  hearing ≤ (if expelled then 0 else request) + 3 ∧
  hearing ≤ decision ∧ decision ≤ hearing+5

--@ 26947 | §37H1/2开除款按开除日起三日举行听证，若听证不得早于申请，则可排期的申请日恰为第0至3日 | 文字模型，开除及生效同日，允许申请当日听证，不裁定救济
theorem expulsionFeasible (r : Nat) :
    (∃ h d, specialAppeal true r h d) ↔ r≤3 := by
  constructor
  · rintro ⟨h,d,ok⟩
    simp [specialAppeal] at ok
    omega
  · intro early
    refine ⟨r,r,?_⟩
    simp [specialAppeal]
    omega
--@ 26947 | 同节停学款明确按申请日起三日，五日内每种申请日均存在完整排期 | 生效日为0，按日历日，听证后五日内决定
theorem suspensionFeasible (r : Nat) :
    (∃ h d, specialAppeal false r h d) ↔ r≤5 := by
  constructor
  · rintro ⟨h,d,ok⟩
    exact ok.1
  · intro timely
    refine ⟨r+3,r+8,?_⟩
    simp [specialAppeal]
    omega
--@ 26947 | 同为五日内及时申请但只有停学款可排期的差集恰为第4和第5日 | 比对两款不同起算点，不据此改写开除条文
theorem timelyButImpossible (r : Nat) :
    ((∃ h d, specialAppeal false r h d) ∧ ¬(∃ h d, specialAppeal true r h d)) ↔
    r=4 ∨ r=5 := by
  rw [suspensionFeasible,expulsionFeasible]
  omega
--@ 26947 | 第5日申请、第8日听证、第13日决定满足停学款，开除款按同一起点无法安排任何不先于申请的听证 | 假设对应各款的不同事实门槛已具备，仅比较程序
theorem fifthDay :
    specialAppeal false 5 8 13 ∧ ¬(∃ h d, specialAppeal true 5 h d) := by
  rw [expulsionFeasible]
  simp [specialAppeal]
--@ 26947 | 如果要求申请次日或更晚才听证，开除款可排期最迟申请日将缩至第2日 | 额外延迟为敏感性假设，法条未规定最短准备期
theorem strictSequence (r : Nat) :
    (∃ h d, specialAppeal true r h d ∧ r<h) ↔ r≤2 := by
  constructor
  · rintro ⟨h,d,ok,strict⟩
    simp [specialAppeal] at ok
    omega
  · intro early
    refine ⟨r+1,r+2,?_⟩
    simp [specialAppeal]
    omega
--@ 26947 | 文字上可行的开除上诉时间线最迟第8日完成决定，停学款最迟第13日 | 同日起算，忽略时分及其他法源
theorem specialBound (e : Bool) (r h d : Nat) (ok : specialAppeal e r h d) :
    d ≤ if e then 8 else 13 := by
  cases e <;> simp [specialAppeal] at ok ⊢ <;> omega

def ordinary (weaponOrDrug staffAssault felony : Prop) :=
  ¬(weaponOrDrug ∨ staffAssault ∨ felony)
--@ 26946 26947 26948 | 已受校内特定事由指控或重罪指控时，不能仅依一般处分节推导九十日上限 | §37H3/4(a)只辨适用范围，不推断特殊情形无限期
theorem routeExclusion (w s f : Prop) (special : w ∨ s ∨ f) :
    ¬ordinary w s f := fun h => h special
--@ 26946 26947 | 学区开除按§37H规定十日通知上诉，按重罪款仅五个日历日 | 只比申请时长，假定开除与生效同日且十日按日历日，无竞合结论
theorem filingDifference (r : Nat) : r≤10 ∧ ¬r≤5 ↔ 6≤r ∧ r≤10 := by omega
--@ 26947 27075 27077 | 即使当地接受非校方活动行为保护，重罪专条仍明列排除§84，单有指控不够作停学决定 | 限已发重罪控告，另需校长认定对整体福祉有重大不利影响
theorem complaintOnly (charge detriment : Prop) (filed : charge) :
    ¬(charge ∧ detriment) ↔ ¬detriment := by simp [filed]
--@ 26947 | 仅有重罪控告和危害认定能跨过停学事实门槛，但不能替代开除所需定罪或法庭认罪等 | 未判断裁量或书面通知，罪责判定作为独立输入
theorem distinctFindings (complaint guilt harm : Prop) (c : complaint)
    (h : harm) (no : ¬guilt) : (complaint ∧ harm) ∧ ¬(guilt ∧ harm) :=
  ⟨⟨c,h⟩,fun q => no q.1⟩

def ordinaryAppeal (prior current : Nat) :=
  10<current ∨ 10<prior+current
def serviceList (expelled exempt : Prop) (duration : Nat) :=
  ¬exempt ∧ (expelled ∨ 10<duration)
--@ 26948 27368 | 分次停学累计达一般上诉门槛却未达这一次连续超过十日替代教育清单门槛的充要条件 | 同学年不同事件，中间确有返校，非开除且无就学豁免，按超过十日严格读
theorem cumulativeNotConsecutive (past current : Nat) :
    (ordinaryAppeal past current ∧ ¬serviceList False False current) ↔
    current≤10 ∧ 11≤past+current := by
  simp only [ordinaryAppeal,serviceList,not_false_eq_true,true_and,false_or]
  omega
--@ 26948 27368 | 先六后五个上课日且中断，累计可触发上诉，但本段未触发连续长停学清单 | 短期仍有学业进步和补作业机会
theorem sixPlusFive :
    ordinaryAppeal 6 5 ∧ ¬serviceList False False 5 := by simp [ordinaryAppeal,serviceList]
--@ 27368 26948 | 非豁免学生若按开除分支触发替代教育清单，无须先跨过一般十日上诉门槛 | 仅§76第21节清单句的文字条件，不主张短期开除在其他规则下可用
theorem expulsionList (n : Nat) (short : n≤10) :
    serviceList True False n ∧ ¬ordinaryAppeal 0 n := by
  simp [ordinaryAppeal,serviceList,short]
--@ 27368 26946 26947 | 转入学区接收或者提供教育计划的两择义务不能以单纯迁出原学区替代 | 两种特殊处分期间迁居，非豁免，是否服务适足另核
theorem transferDuty (admit plan : Prop) (refuse : ¬admit) :
    (admit ∨ plan) ↔ plan := by simp [refuse]
--@ 26948 | 一段连续处分从首个移除日计入时，第九十日是起点序号加89而非加90 | 连续上课日闭区间，单一处分
theorem inclusiveNinety (first last : Nat) (ordered : first≤last) :
    last-first+1≤90 ↔ last≤first+89 := by omega
--@ 26948 | 幼儿园至三年级校外停学即使不足上诉阈值也可须事前书面告知学监 | 幼儿园为零，按整日，首次校外移除且符合定义
theorem earlyGrade (grade days : Nat) (g : grade≤3) (positive : 1≤days) (short : days≤10) :
    (grade≤3 ∧ 1≤days) ∧ ¬ordinaryAppeal 0 days := by
  unfold ordinaryAppeal
  omega
--@ 26948 | 一般处分申请获最长七日延长后，新增及时区间为第6至12日 | 已合规请求并实际获满额延长，日历日，仅申诉窗口
theorem extendedFiling (r : Nat) : r≤5+7 ∧ ¬r≤5 ↔ 6≤r ∧ r≤12 := by omega
--@ 26948 26947 | 申请后隔两个非上课日再于第三个上课日听证，可以满足一般款但不满足特殊停学三日历日窗 | 假定第三上课日恰为第五个日历日，均无延期
theorem schoolCalendar (r : Nat) (ok : r≤5) :
    (r+5)-r-2=3 ∧ ¬specialAppeal false r (r+5) (r+6) ∧ r≤5 := by
  simp only [specialAppeal,Bool.false_eq_true,if_false]
  omega
--@ 26948 | 家长未到会时，初次会谈与上诉听证适用的努力条件不能仅从家长缺席推定 | 分别为有记录的合理努力和善意努力
theorem absentParent (parent documented goodFaith : Prop) (away : ¬parent) :
    ((parent ∨ documented) ∧ (parent ∨ goodFaith)) ↔ documented ∧ goodFaith := by simp [away]

def remedies (direct documented unsuitable serious : Prop) :=
  (direct ∧ documented) ∨ (unsuitable ∧ serious)
--@ 26948 | 全校模式不算直接针对个案的替代措施，若没有个案措施则依合取解释须兼有不适合理由和严重危害条件 | §37H3/4(b)例外的合取读法，理由有记录、危害具体可记录
theorem modelsAlone (documents unsuitable serious : Prop) :
    remedies False documents unsuitable serious ↔ unsuitable ∧ serious := by simp [remedies]
--@ 26948 | 将两项例外条件分别理解为独立理由，与合取读法的差异恰是仅满足其一 | 无已实施并记录的个案措施，比较候选解释
theorem alternativeReading (u h : Prop) :
    ((u ∨ h) ∧ ¬remedies False False u h) ↔ ((u ∧ ¬h) ∨ (h ∧ ¬u)) := by
  unfold remedies
  grind

def transcriptCap (original : Bool) (pages : Nat) :=
  if original then 0 else min pages 5
--@ 26927 | 成绩单副本按页一美元、整份五美元双上限，达到整份上限须至少五页 | 仅§34A请求，费用为上限而非应收
theorem feePlateau (n : Nat) : transcriptCap false n=5 ↔ 5≤n := by
  simp only [transcriptCap,Bool.false_eq_true,if_false]
  omega
--@ 26927 | 首份免费和副本收费并存，不能逐页分段后叠加两个整份上限 | 同一份八页副本，比较误分为两个四页片段
theorem splitCharge :
    transcriptCap true 8=0 ∧ transcriptCap false 8 <
      transcriptCap false 4 + transcriptCap false 4 := by simp [transcriptCap]
def transcriptPetition (days : Nat) (unfulfilled residence institution suffolk : Prop) :=
  30≤days ∧ unfulfilled ∧ (residence ∨ institution ∨ suffolk)
--@ 26927 26928 | 拒绝或怠于提供满30日即使教育机构及义务人均不在萨福克，仍有该县法院选项 | 时间为已届满日数，不推定费用裁判或藐视
theorem suffolk (d : Nat) :
    transcriptPetition d True False False True ↔ 30≤d := by simp [transcriptPetition]
--@ 26927 26928 | 请求满30日尚未履行可以出现申请法院救济的条件，但没有法院命令时不存在违反该命令前提 | 诉权人与地域合格，藐视属另行裁量
theorem orderFirst (issued disobey : Prop) (no : ¬issued) :
    transcriptPetition 30 True True False False ∧ ¬(issued ∧ disobey) :=
  ⟨by simp [transcriptPetition],fun h => no h.1⟩
--@ 26930 26931 26934 | 学生已满18岁触发本人完整查阅，不因年龄当然消灭家长一般查阅条款 | 仅州法所列年龄条件，家长请求且资格无争议，另受保密规范
theorem parallelAccess (age : Nat) (eligibleParent : Prop) (adult : 18≤age) :
    (eligibleParent ∧ 18≤age) ↔ eligibleParent := by simp [adult]
--@ 26931 27360 | 在排除就学后申请书面理由的家长路径有未满18岁条件，一般家长查阅条款无该年龄限制 | 限家长申请且其他条件具备，排除专条另作规定情形
theorem parentAge (age : Nat) (parent : Prop) (p : parent) :
    (parent ∧ ¬(parent ∧ age<18)) ↔ 18≤age := by simp [p]
--@ 26933 26952 | 私校停办且学生转入地方系统，转校记录应去新学校，不能用送教育部门的限量成绩单替代 | 仅覆盖至十二年级的私校及实际转学
theorem transferRecipient (transferring school department : Prop) (move : transferring) :
    ((transferring → school) ∧ (¬transferring → department)) ↔ school := by simp [move]

def parentEligible (noContact accessExpress deniedVisit safetyFinding : Prop) :=
  ¬(noContact ∧ ¬accessExpress) ∧ ¬deniedVisit ∧ ¬safetyFinding
def disclosure (day : Nat) (eligible written stopOrder : Prop) :=
  21<day ∧ eligible ∧ written ∧ ¬stopOrder
--@ 26934 | 保护令明确准许查阅仅消除该项禁止，另有探视被拒或明确安全限制仍会阻断 | 非实际监护家长，安全限制指条文列明且令状载明的威胁条件
theorem expressException (denied danger : Prop) :
    parentEligible True True denied danger ↔ ¬denied ∧ ¬danger := by simp [parentEligible]
--@ 26934 | 已过等待期仍须在收到家事法院禁止分发令后立即停止，不因请求合格继续发放 | 等待终了后收到禁令，另须通知申请人
theorem laterStop (d : Nat) (elapsed : 21<d) :
    disclosure d True True False ∧ ¬disclosure d True True True := by simp [disclosure,elapsed]
--@ 26934 | 双邮件方式与双语言须同时满足，只做挂函及英语通知不够 | 监护家长主要语言非英语，按组合要件，未规定信封数
theorem dualMail (first primary : Prop) :
    (True ∧ first ∧ True ∧ primary) ↔ first ∧ primary := by simp
--@ 26934 27078 | 若按整日读等待21日后才给资料，学年末须晚于第22日才存在学年结束前交付日 | 团体智力测验分数年底移除，申请本身是否触发其他保存义务未判定
theorem yearEnd (endDay : Nat) :
    (∃ d, disclosure d True True False ∧ d<endDay) ↔ 22<endDay := by
  constructor
  · rintro ⟨d,ok,h⟩
    have later := ok.1
    omega
  · intro h
    exact ⟨22,by simp [disclosure],h⟩
--@ 26934 26930 | 获准向非实际监护家长提供资料不等于允许保留监护方住宅或工作联系方式 | 电话、电子、邮政联系信息均列入删除对象
theorem contactRedaction (eligible home office : Prop) (ok : eligible) :
    (eligible ∧ ¬(home ∨ office)) ↔ ¬home ∧ ¬office := by simp [ok]

def expressionScope (secondary accepted : Prop) (number : Nat) :=
  secondary ∧ (number=82 ∨ (83≤number ∧ number≤85 ∧ accepted))
--@ 27073 27074 27075 27076 27077 | 当地未接受时仅§82仍在第82至85节的本地适用筛选内 | 限公立中学学生，§86仅列83到85
theorem localAcceptance (n : Nat) :
    expressionScope True False n ↔ n=82 := by simp [expressionScope]
--@ 27073 | 在通常上课时间计划和平集会，未造成扰乱仍须预先获准时间地点 | 校地内中学生集会，非所有表达形式
theorem peacefulAssembly (schoolHours disorder approval : Prop)
    (scheduled : schoolHours) (calm : ¬disorder) :
    (¬disorder ∧ (schoolHours → approval)) ↔ approval := by simp [scheduled,calm]
--@ 26896 27074 27077 | 即使未接受§83，独立的历史种族关联发型政策禁令仍约束公立学校 | 单看§1D，关联事实另核，非审查具体个人
theorem hairPolicy (impairs prohibits : Prop) (effect : impairs ∨ prohibits) :
    ¬expressionScope True False 83 ∧ ¬(¬impairs ∧ ¬prohibits) :=
  ⟨by simp [expressionScope],fun h => effect.elim h.1 h.2⟩
--@ 27075 27076 27077 | 已接受的地区须先通知学生并听取意见再制定规则，紧急行动后的请愿听证不能替代前置程序 | 仅制定阶段与后续请求的区分
theorem studentHearing (notice prior later : Prop) (post : later) :
    (notice ∧ prior ∧ later) ↔ notice ∧ prior := by simp [post]

--@ 26945 26946 | 学生袭击引发的必要合理防护不等于体罚权，袭击本身仍触发校长书面详报 | 学校场所，袭击已发生，不判断武力事实或建议措施
theorem protectionOnly (assault reasonable necessary corporal report : Prop)
    (present : assault) (r : reasonable) (n : necessary) :
    (reasonable ∧ necessary ∧ ¬corporal ∧ (assault → report)) ↔ ¬corporal ∧ report := by
  simp [present,r,n]
--@ 26946 26952 | 校外校方相关活动持危险武器可进§37H事由，未必满足§37L校址内事件条件 | 假设活动不属校园，未否定其他报告规范
theorem offCampus (premises event weapon : Prop) (away : ¬premises)
    (related : event) (has : weapon) :
    ((premises ∨ event) ∧ weapon) ∧ ¬(premises ∧ weapon) :=
  ⟨⟨Or.inr related,has⟩,fun h => away h.1⟩
--@ 26952 | 向警察局长提交法定武器报告的例外不扩大为一般执法数据库共享许可 | 披露列举敏感字段，其他法定例外、关联违法事项均排除
theorem limitedPolice (toChief forWeapon germane other : Prop)
    (weapon : forWeapon) (none : ¬other) (no : ¬germane) :
    ((toChief ∧ forWeapon) ∨ germane ∨ other) ↔ toChief := by
  simp [weapon,none,no]
--@ 26955 26946 | 匿名欺凌报告可以引发调查但不能单独作为惩处学生依据 | 限只有匿名材料，不推定已查实
theorem anonymous (anonymousOnly reported : Prop) (received : reported)
    (alone : anonymousOnly) : reported ∧ ¬(reported ∧ ¬anonymousOnly) :=
  ⟨received,fun h => h.2 alone⟩
--@ 26955 26946 | 查实欺凌后通知家长与通知执法机关的条件不同，后者还要求认为可能刑事追诉 | 假设已查实，另核保密义务
theorem notifyAfterFinding (confirmed criminal : Prop) (found : confirmed) :
    confirmed ∧ ¬(confirmed ∧ criminal) ↔ ¬criminal := by simp [found]
--@ 26955 | 在四年间隔边界实施一次匿名调查并不履行每年欺凌数据报告要求 | 同一适用公立学区、连续四完整年度，一年一份报告
theorem surveyVsReports (reports : Nat) (annual : 4≤reports) : 1<reports := by omega
--@ 26915 26946 | 校外学校主办活动亦在烟草使用禁令内，不能只读学区政策所列建筑场地校车范围 | 假定属于法定烟草产品和适格学校
theorem tobaccoEvent (building grounds bus event : Prop) (sponsored : event) :
    (building ∨ grounds ∨ bus ∨ event) ∧ ¬(building ∨ grounds ∨ bus) ↔
    ¬building ∧ ¬grounds ∧ ¬bus := by simp [sponsored]
--@ 27084 27087 | 公校不提供学生电脑时，互联网政策触发条件可缺失，物质滥用预防政策和网上公布仍独立 | 限两节各自的家长通知、网站发布，不讨论其他网络义务
theorem independentPolicies (computers internetNotice preventionNotice posted : Prop)
    (none : ¬computers) :
    ((computers → internetNotice) ∧ preventionNotice ∧ posted) ↔ preventionNotice ∧ posted := by
  simp [none]
--@ 26957 26958 | 心理健康计划包括获准私立日校，紧急双向通信设备条款的列举学校范围不同 | 假设私校不兼具其他列名身份，设备另受拨款限制
theorem schoolCoverage (common privateSchool funded : Prop)
    (privateOnly : privateSchool ∧ ¬common) :
    (common ∨ privateSchool) ∧ ¬(common ∧ funded) :=
  ⟨Or.inr privateOnly.1,fun h => privateOnly.2 h.1⟩

def planThreshold (students learners : Nat) :=
  10 ≤ learners ∨ students ≤ 20*learners
--@ 27032 | 在校人数不超过200时，学校改进计划中的英语学习者方案说明取百分之五门槛 | 总人数为正，按精确比例不作四舍五入
theorem smallSchool (n e : Nat) (small : n≤200) :
    planThreshold n e ↔ (n+19)/20≤e := by unfold planThreshold; omega
--@ 27032 | 在校人数至少200时，十名英语学习者即为充要触发人数 | 只核§59C学校年度改进计划附加说明
theorem largeSchool (n e : Nat) (large : 200≤n) :
    planThreshold n e ↔ 10≤e := by unfold planThreshold; omega
--@ 27032 | 九名英语学习者且总人数从180增至181，说明义务的比例门槛由满足变为不满足 | 人数不变的对照情景
theorem enrollmentEdge :
    planThreshold 180 9 ∧ ¬planThreshold 181 9 := by simp [planThreshold]
def council (parents staff pupils outside : Nat) (upper : Prop) :=
  parents=staff ∧ (upper → 1≤pupils) ∧ 2*outside ≤ parents+staff+pupils+outside
--@ 27032 | 家长与专业人员等额且设一名高中生时，校外成员人数上限为专业人员两倍加一 | 假设内部成员只由这三组互斥构成，含九至十二任一年级
theorem externalSeats (staff people : Nat) :
    council staff staff 1 people True ↔ people≤2*staff+1 := by
  simp [council]
  omega
--@ 27032 26979 | 课程适应计划的校务理事会建议不替代学区采纳及实施义务 | 严格区分学校建议与全学区行动
theorem districtPlan (recommended adopted implemented : Prop) (advice : recommended) :
    (recommended ∧ adopted ∧ implemented) ↔ adopted ∧ implemented := by simp [advice]
--@ 27032 27081 | 新生同年入学首日起14日内多胞胎分班请求，可能晚于学校理事会首次开会期限 | 多胞胎同校同年级，学年中第50日首次入学
theorem transferTiming :
    40<(60:Nat) ∧ 60≤50+14 ∧ ¬60≤(0:Nat)+14 := by decide
--@ 26953 | 已接受条款的市镇合并行政职能需双方通过，但撤销只需任一方，差集恰为单方通过 | 机关同意代表法定多数及所需市长批准，撤销假定已合法合并
theorem reversal (board town : Prop) :
    (board ∨ town) ∧ ¬(board ∧ town) ↔ (board ∧ ¬town) ∨ (town ∧ ¬board) := by grind
--@ 26954 | 非过夜校方行程只要计划覆盖午夜至六点时段也在出行政策范围内 | 时段交叠事实由外部提供，政策不等同于准许出行
theorem travel (overnight night : Prop) (dayTrip : ¬overnight) :
    (overnight ∨ night) ↔ night := by simp [dayTrip]
--@ 26935 26937 | 首次当选日起一年培训与市议会同步上任并非同一起算，迟上任不能自动重启培训年 | 无章程特别条款，假设同长度周年按序号平移
theorem orientationClock (chosen office year : Nat) (later : chosen<office) :
    chosen+year < office+year := by omega
--@ 26937 | 培训方每年至少两期与个人八小时分别约束，两期各三小时即使全参加仍不足 | 只比较法定次数与课时
theorem trainingHours : 2≤(2:Nat) ∧ 3+3<(8:Nat) := by decide
--@ 26938 27029 27030 | 未加入联盟的小镇估值不足250万时聘督学须另获部门核准，恰好250万不满足该专门触发条件 | 限无其他督学辖区的镇，一般聘任义务另存
theorem approvalValue (value : Nat) :
    value<2500000 ↔ value≤2499999 := by omega
--@ 27029 27031 | 助理督学任用需校委会参与，考试入学学校教师任用不得照搬普通督学事先批准条件 | §59与59B分别针对不同职位，不审其他聘任程序
theorem examSchool (exam superintendent board : Prop)
    (test : exam) (no : ¬superintendent) :
    ((¬exam → superintendent) ∧ ¬(superintendent ∧ board)) :=
  ⟨fun h => (h test).elim,fun h => no h.1⟩
--@ 26939 27033 | 合格教育赠款专户支出与依拨款设立的社区合作项目属不同资金路径 | 仅市镇，赠款用于原教育目的且已交财政官，非地区学区
theorem grantAccounts (separate purpose appropriation : Prop) (purposeOK : purpose)
    (none : ¬appropriation) :
    ((separate ∧ purpose) ∧ ¬appropriation) ↔ separate := by simp [purposeOK,none]
--@ 26940 | 403(b)年缴款与计入报酬合计不能超薪资，剩余空间须先核报酬未超 | 美元整数，不涉及联邦税法资格
theorem salarySpace (salary compensation premium : Nat) (ok : compensation≤salary) :
    premium+compensation≤salary ↔ premium≤salary-compensation := by omega
--@ 26940 | 开学后90日内签约与续缴既有合同生效前至少90日是方向相反的两只钟 | 假设签约生效同日，原合同起于开学日，仅比较两项日期
theorem oppositeClocks (elapsed : Nat) :
    elapsed≤90 ∧ 90≤elapsed ↔ elapsed=90 := by omega

def transferNotice (mailed newspaper successive : Prop) (publication posting : Nat) :=
  mailed ∧ ((newspaper ∧ successive ∧ 14≤publication) ∨ (¬newspaper ∧ 14≤posting))
--@ 26941 26942 | 特定入学区划调整方案存在一般流通报纸时，张贴满十四日也不能替代连续两周公告和逐户邮寄 | 仅§37D计划下的听证，未判定具体转学权或适用性
theorem newspaperFirst (mailed weeks : Prop) (lead : Nat) :
    transferNotice mailed True weeks lead 14 ↔ mailed ∧ weeks ∧ 14≤lead := by
  simp [transferNotice]
--@ 26942 | 无适格报纸时改用张贴仍不能省略寄给受影响家庭的通知 | 适用具体方案且张贴满14日
theorem postingAlternative (mailed : Prop) :
    transferNotice mailed False False 0 14 ↔ mailed := by simp [transferNotice]

def campusEffects (hostile infringement substantialDisruption : Prop) :=
  hostile ∨ infringement ∨ substantialDisruption
def coveredBullying (repeated harm fear effects listedVenue : Prop) :=
  repeated ∧ (harm ∨ fear ∨ effects) ∧ (listedVenue ∨ effects)
--@ 26955 | 私人设备且不在任何列举场合的反复行为，即使造成个体伤害仍须符合校园影响三项之一才落入本款 | 假定行为人、针对对象及方式适格，明确排除§37O(b)(i)全部场景
theorem externalBullying (fear host rights disrupt : Prop) :
    coveredBullying True True fear (campusEffects host rights disrupt) False ↔
    host ∨ rights ∨ disrupt := by simp [coveredBullying,campusEffects]
--@ 26955 | 同样反复且造成合理恐惧的行为，没有三种校园影响时校车站与校外无关场所结论不同 | 固定条文定义的其他要件，未认定处罚
theorem busStop :
    coveredBullying True False True False True ∧ ¬coveredBullying True False True False False := by
  simp [coveredBullying]
--@ 26955 27075 27077 | 已接受§84的中学中，完全脱离校方活动却在校制造敌意环境的反复行为可同时命中欺凌管辖与校外处分限制的文字 | 仅筛查两项文字，行为关联、法条协调及宪法另核，不推定可惩处
theorem disciplineTension :
    expressionScope True True 84 ∧
    coveredBullying True False False (campusEffects True False False) False := by
  simp [expressionScope,coveredBullying,campusEffects]
--@ 26955 | 反欺凌计划至少两年更新一次，匿名调查四年一次，若同日起算第3年可能只有计划逾期 | 整年间隔，无中途更新或调查
theorem planFrequency (years : Nat) :
    (¬years≤2 ∧ years≤4) ↔ years=3 ∨ years=4 := by omega
--@ 27368 | 允许按比例的直接教学费用不包含交通和管理费用，存在任一该类支出时总额严格更大 | 只作三类费用区分，假定已适当分摊，不推定必获报销
theorem instructionOnly (teaching travelCost admin : Nat) :
    teaching < teaching + travelCost + admin ↔ 0<travelCost ∨ 0<admin := by omega
--@ 26934 26931 | 一般家长请求与非实际监护家长程序不能合并为无等待期的统一条件 | 书面请求且其他条件满足，比较请求当日与超过21个完整日后
theorem waitingPeriod :
    ¬disclosure 0 True True False ∧ disclosure 22 True True False := by simp [disclosure]
end MA.School43
#print axioms MA.School43.expulsionFeasible
#print axioms MA.School43.suspensionFeasible
#print axioms MA.School43.timelyButImpossible
#print axioms MA.School43.fifthDay
#print axioms MA.School43.strictSequence
#print axioms MA.School43.specialBound
#print axioms MA.School43.routeExclusion
#print axioms MA.School43.filingDifference
#print axioms MA.School43.complaintOnly
#print axioms MA.School43.distinctFindings
#print axioms MA.School43.cumulativeNotConsecutive
#print axioms MA.School43.sixPlusFive
#print axioms MA.School43.expulsionList
#print axioms MA.School43.transferDuty
#print axioms MA.School43.inclusiveNinety
#print axioms MA.School43.earlyGrade
#print axioms MA.School43.extendedFiling
#print axioms MA.School43.schoolCalendar
#print axioms MA.School43.absentParent
#print axioms MA.School43.modelsAlone
#print axioms MA.School43.alternativeReading
#print axioms MA.School43.feePlateau
#print axioms MA.School43.splitCharge
#print axioms MA.School43.suffolk
#print axioms MA.School43.orderFirst
#print axioms MA.School43.parallelAccess
#print axioms MA.School43.parentAge
#print axioms MA.School43.transferRecipient
#print axioms MA.School43.expressException
#print axioms MA.School43.laterStop
#print axioms MA.School43.dualMail
#print axioms MA.School43.yearEnd
#print axioms MA.School43.contactRedaction
#print axioms MA.School43.localAcceptance
#print axioms MA.School43.peacefulAssembly
#print axioms MA.School43.hairPolicy
#print axioms MA.School43.studentHearing
#print axioms MA.School43.protectionOnly
#print axioms MA.School43.offCampus
#print axioms MA.School43.limitedPolice
#print axioms MA.School43.anonymous
#print axioms MA.School43.notifyAfterFinding
#print axioms MA.School43.surveyVsReports
#print axioms MA.School43.tobaccoEvent
#print axioms MA.School43.independentPolicies
#print axioms MA.School43.schoolCoverage
#print axioms MA.School43.smallSchool
#print axioms MA.School43.largeSchool
#print axioms MA.School43.enrollmentEdge
#print axioms MA.School43.externalSeats
#print axioms MA.School43.districtPlan
#print axioms MA.School43.transferTiming
#print axioms MA.School43.reversal
#print axioms MA.School43.travel
#print axioms MA.School43.orientationClock
#print axioms MA.School43.trainingHours
#print axioms MA.School43.approvalValue
#print axioms MA.School43.examSchool
#print axioms MA.School43.grantAccounts
#print axioms MA.School43.salarySpace
#print axioms MA.School43.oppositeClocks
#print axioms MA.School43.newspaperFirst
#print axioms MA.School43.postingAlternative
#print axioms MA.School43.externalBullying
#print axioms MA.School43.busStop
#print axioms MA.School43.disciplineTension
#print axioms MA.School43.planFrequency
#print axioms MA.School43.instructionOnly
#print axioms MA.School43.waitingPeriod
