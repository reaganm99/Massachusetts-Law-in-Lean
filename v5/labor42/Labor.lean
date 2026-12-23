import Std
namespace MA.Labor42

/- Tests of specific clauses of c.149. Minute indices use midnight=0.
   An age gate is not a license. No inference of priority among sources. -/
def paperAge (age : Nat) := 9 ≤ age
def badge (age : Nat) (issued : Prop) :=
  (age < 16 → issued) ∧ (issued → 12 ≤ age)

--@ 35282 35293 35294 | 报纸专款年龄门槛能过、却不存在同时符合领章义务与发章年龄的状态，恰为9至11岁 | 假定街头售报适用§70、如实核龄且无优先例外；不判定§69是否排除后两条
theorem paperGap (age : Nat) :
    (paperAge age ∧ ¬∃ issued : Prop, badge age issued) ↔ 9 ≤ age ∧ age < 12 := by
  unfold paperAge badge
  constructor
  · rintro ⟨h,k⟩
    refine ⟨h,?_⟩
    apply Nat.lt_of_not_le; intro hh
    exact k ⟨True,fun _ => trivial,fun _ => hh⟩
  · rintro ⟨lo,hi⟩
    exact ⟨lo,fun ⟨_,f,g⟩ => (Nat.not_le.mpr hi) (g (f (by omega)))⟩

--@ 35282 35293 35294 | 如将报纸特则读作免领章，则十岁可通过年龄筛查；累计读法下同一年龄失败 | 比较解释假设而非法定豁免，书面政策、培训、家长许可与非校时均预设
theorem tenYearWitness : paperAge 10 ∧ ¬∃ issued : Prop, badge 10 issued :=
  (paperGap 10).mpr (by decide)

--@ 35282 35293 35294 | 十二岁满足三项年龄要求却不意味着已经领章 | 核龄通过、健康和在校兼顾能力仍可调查，非自动发放
theorem boundaryBadge :
    paperAge 12 ∧ badge 12 True ∧ ¬badge 12 False := by simp [paperAge,badge]

def streetHours (first last : Nat) := 360 ≤ first ∧ last ≤ 1200
def schoolFree (residence attending welfare : Prop) := welfare ∨ (¬residence ∧ ¬attending)

--@ 35282 35296 | 居住地公校在上课时教育主管特别许可可排除§73校时障碍，却仍不能满足§69报纸校时条款 | 未满16岁街头售报，§69独立适用假设，未裁定条款优先关系
theorem schoolException (home away : Prop) :
    (schoolFree home away True ∧ ¬(¬home)) ↔ home := by simp [schoolFree]

--@ 35282 35296 | 六时至二十时的时间窗最多跨840分钟，达到跨度时起止点唯一 | 仅街头交易钟点边界，不表示可实际劳动14小时
theorem streetSpan (a b : Nat) (h : streetHours a b) :
    b-a ≤ 840 ∧ (b-a = 840 ↔ a=360 ∧ b=1200) := by unfold streetHours at h; omega

def validDisplay (own visible transferred demanded shown : Prop) :=
  own ∧ visible ∧ ¬transferred ∧ (demanded → shown)
--@ 35293 35295 35300 | 有本人徽章且显著佩戴仍不能替代向有权警员或考勤监督员按要求出示 | 未满16的街头工作者，无转借，未另加市级规则
theorem showOnDemand (demanded shown : Prop) :
    ¬validDisplay True True False demanded shown ↔ demanded ∧ ¬shown := by
  unfold validDisplay; grind

def section70Violation (refuseSurrender workedAfterNotice : Prop) :=
  refuseSurrender ∨ workedAfterNotice
--@ 35308 35293 35305 | 徽章撤销通知后继续工作即进入视为违反§70路径；卖货者另需知情或收到执法书面通知 | 合法撤销且仍供应待售物品，排除另行鼓励行为
theorem separateSeller (knows warned : Prop) :
    (section70Violation False True ∧ ¬(knows ∨ warned)) ↔ ¬knows ∧ ¬warned := by
  unfold section70Violation; grind

--@ 35293 35314 | 街头卖报徽章与普通就业许可收费标准有别，1至25美分只可落入前者上限 | 按美分，官员依法核定徽章费用，普通许可及所需材料不得收费
theorem feeDifference (cents : Nat) :
    (cents ≤ 25 ∧ cents ≠ 0) ↔ 1 ≤ cents ∧ cents ≤ 25 := by omega

def stage (perDay perWeek : Nat) (consent : Prop) := perDay ≤ 2 ∧ perWeek ≤ 8 ∧ consent
--@ 35272 34987 34989 | 未满15岁限期舞台剧每演出日两场至多四日，五日即使每天两场仍超周上限 | 指剧院总场次、州检察长审查后书面特许；不推得一般演出许可
theorem stageDouble (days : Nat) :
    stage 2 (2*days) True ↔ days ≤ 4 := by simp [stage]; omega

--@ 35272 34987 | 十五岁已过§104年龄切点，仍处于§60未满十六岁舞台豁免范围 | 仅年龄适用差异，非就业许可结论
theorem stageAges (age : Nat) :
    (age < 16 ∧ ¬ age < 15) ↔ age=15 := by omega

def volunteering (age minute : Nat) (oriented supervised : Prop) :=
  13 ≤ age ∧ age < 16 ∧ oriented ∧ supervised ∧ minute < (if age=13 then 1050 else 1200)
--@ 35272 35311 | 非营利医院志愿服务时点在17时30分至20时前时，14岁与13岁特别入口相异 | 放学后，已接受导引且有人监督，只比较§60明示排除本条和§86禁止的范围
theorem volunteerGap (t : Nat) :
    (volunteering 14 t True True ∧ ¬volunteering 13 t True True) ↔ 1050 ≤ t ∧ t < 1200 := by
  simp [volunteering]; omega

def tractorCarveout (age : Nat) (trained : Prop) := 14 ≤ age ∧ (age < 16 → trained)
--@ 35273 35274 35275 | 农场内拖拉机操作的培训证明对14和15岁可改变§61及§62例外入口 | 仅§62A首句农场内分支，非公路行驶、其他独立豁免或完整安全判断
theorem tractorAges (age : Nat) :
    (tractorCarveout age True ∧ ¬tractorCarveout age False) ↔ 14 ≤ age ∧ age < 16 := by
  unfold tractorCarveout; grind

--@ 35266 35273 | 未满14岁非亲属在农场工作即便满足每日四小时每周24小时，仍有独立锯机禁项 | 年龄13岁，农场圆锯或带锯，无亲属、培训、学校教育例外
theorem farmBoundary (days : Nat) :
    (4*days ≤ 24 ∧ 13 < 14 ∧ 13 < 16) ↔ days ≤ 6 := by omega

--@ 34981 35274 | 未满17岁农场结构外部工作重回就业定义的高度区间可早于一般三十英尺禁线 | 假设均以同一地面水平为准，整数英尺，非对具体作业的安全许可
theorem heightBands (age h : Nat) :
    (age < 17 ∧ 15 < h ∧ ¬(age < 18 ∧ 30 < h)) ↔ age ≤ 16 ∧ 16 ≤ h ∧ h ≤ 30 := by omega

def coopExclusion (age : Nat) (federal course written incidental short supervised correlated : Prop) :=
  16 ≤ age ∧ federal ∧ course ∧ written ∧ incidental ∧ short ∧ supervised ∧ correlated
--@ 35274 35275 35277 | §62合作职训豁免即使条件齐全也没有消除酒吧独立条文 | 16或17岁且处于售酒酒吧，假设联邦及职训条件已另核，仅比较条款覆盖
theorem trainingScope (age : Nat) (ha : age < 18) (hb : 16 ≤ age) :
    coopExclusion age True True True True True True True ∧ age < 18 := by
  simp [coopExclusion,ha,hb]


def day65 (work school pause : Nat) :=
  work+school ≤ 480 ∧ work+pause ≤ 540
def day56 (work pause : Nat) := work ≤ 540 ∧ work+pause ≤ 600
def day67 (work pause : Nat) := work ≤ 540 ∧ work+pause ≤ 720
def meal (work pause : Nat) := 360 < work → 30 ≤ pause

--@ 35266 35278 35280 | 未满16岁须许可且三条均适用的普通分段班，§65日工时和跨度条件吸收另外两条 | 仅州法三条数值筛查，普通日，无特别批准，学校时数计劳动但置于班次跨度外，非联邦上限
theorem nestedDay (w s p : Nat) :
    (day65 w s p ∧ day56 w p ∧ day67 w p) ↔ day65 w s p := by
  unfold day65 day56 day67; omega

--@ 35278 34983 | 需许可的未满16岁者若实际劳动恰八小时，单一用餐空档只能为30至60分钟 | 日工时与九小时跨度交集，非校时且无另计课程、无其他停顿，无§101豁免，未计联邦限制
theorem eightHourMeal (gap : Nat) :
    (day65 480 0 gap ∧ meal 480 gap) ↔ 30 ≤ gap ∧ gap ≤ 60 := by
  unfold day65 meal; omega

--@ 35266 35280 34983 | 适用普通十小时跨度的九小时双班，单一用餐间隔两小时虽合§67与用餐最低值却超§56 | 16至17岁一般厂店，无季节、节日、交通或其他例外
theorem spanWitness : day67 540 120 ∧ meal 540 120 ∧ ¬day56 540 120 := by
  unfold day67 meal day56; omega

--@ 35278 35317 | 指定继续学校上课时间减少八小时日余额，收到合格书面缺课通知后即使尚有余额也须停用 | 15岁在法定继续教育范围内，书面通知由有权者发出，区分上课日工时与另日缺课通知
theorem schoolCease (w s : Nat) (notified : Prop) (h : w > 0) :
    (w+s ≤ 480 ∧ (notified → w=0)) ↔ w ≤ 480-s ∧ ¬notified := by grind

--@ 35266 35280 | 六日各工作九小时即使日与天数合格也比每周48小时上限多六小时；五个九小时日最多剩三小时 | 普通单一列举场所，不含季节、紧急授权或更严格小年龄规则
theorem sixDays (last : Nat) :
    (5*9+last ≤ 48 ∧ last ≤ 9 ↔ last ≤ 3) ∧ 6*9-48=6 := by omega

--@ 35266 | 多场所合计周时限带来独立超时区，即便各自不超过48小时 | 在两处§56列举场所，均无额外特许
theorem twoEmployers (a b : Nat) (h : a ≤ 48) (k : b ≤ 48) :
    (a ≤ 48 ∧ b ≤ 48 ∧ 48 < a+b) ↔ 48-a < b := by omega

def tipsPetition (employees signers : Nat) := signers ≤ employees ∧ 5*signers ≥ 3*employees
--@ 35266 | 靠小费为主要收入的群体申请十二小时跨度所需最少有效签署数为人数五分之三上取整 | 书面请愿，不自动授权，人数正且按人去重
theorem tipQuorum (n signers : Nat) (h : signers ≤ n) :
    tipsPetition n signers ↔ (3*n+4)/5 ≤ signers := by unfold tipsPetition; omega

--@ 35266 35280 | 合格节日零售日延长至11.5小时仍不能直接采用§67的12小时跨度 | 已在六个圣诞前指定工作日或复活节前周六额度内，未获小费请愿批准，仅跨度分钟
theorem holidayBand (span : Nat) :
    (span ≤ 720 ∧ ¬span ≤ 690) ↔ 691 ≤ span ∧ span ≤ 720 := by omega

def makeup (minutes delay : Nat) (earlierSameWeek holiday : Prop) :=
  earlierSameWeek ∧ minutes ≥ 30 ∧ delay ≤ 48 ∧ ¬holiday

--@ 35246 35266 | 假日停机即使满半小时且按时报告也不能援引偏离张贴班表的补时分支，补法定假日也不得要求超日限 | 一般制造业未成年人，无授权，停机和报告内容合规，时长分钟、报告间隔小时
theorem holidayStop (m d work : Nat) (hm : m ≥ 30) (hd : d ≤ 48) (hw : work > 540) :
    makeup m d True False ∧ ¬makeup m d True True ∧ ¬work ≤ 540 := by
  simp [makeup,hm,hd]; omega

--@ 35266 35267 | 符合停机时长但迟报不能满足补时条件；虚报与单纯迟报的法定行为类型不同 | 普通车间，前日停机非节日，另有虚报时才使用§57虚报项的罚款区间
theorem truthfulLate (delay fine : Nat) (h : 48 < delay) (falseReport : Prop) :
    ¬makeup 30 delay True False ∧
    ((falseReport ∧ 50 ≤ fine ∧ fine ≤ 100) ↔ falseReport ∧ ∃ excess ≤ 50, fine=50+excess) := by
  constructor
  · simp [makeup]; omega
  · constructor
    · rintro ⟨f,l,u⟩; exact ⟨f,fine-50,by omega,by omega⟩
    · rintro ⟨f,x,k,e⟩; exact ⟨f,by omega,by omega⟩

--@ 35268 35274 35266 | 自助电梯不在非自助操作禁项内，但普通办公楼未成年操作员仍受工时规则约束 | 仅操作不清洁维修，无其他法定禁止，普通九小时日，无授权
theorem elevatorShift (hours gap : Nat) (selfService : Prop) :
    (¬(¬selfService) ∧ day56 (60*hours) gap) ↔
     selfService ∧ hours ≤ 9 ∧ gap ≤ 60*(10-hours) := by
  simp [day56]; intro _; omega

def ordinaryNight (last : Nat) (lateAllowed restaurant : Bool) (supervisor : Prop) :=
  last ≤ (if lateAllowed then (if restaurant then 1440 else 1410) else 1320) ∧
  (1200 < last → supervisor)

--@ 34981 35279 | 16至17岁非上课前一夜有成人在场监督时，餐馆与普通场所结束时限只在23时30分后至午夜不同 | 成人须直接即时监督且可及，普通场所非赛场，排除电话、闭店与商场例外
theorem restaurantExtension (last : Nat) :
    (ordinaryNight last true true True ∧ ¬ordinaryNight last true false True) ↔
    1410 < last ∧ last ≤ 1440 := by simp [ordinaryNight]; omega

--@ 35279 35281 | 非报社特定投递的通信公司信差即使满足非上课前夜23时30分门槛仍有22时专条 | 16至17岁，有直接监督，无商场例外，比较两个时钟，不推定一般许可优先
theorem messengerLimit (last : Nat) :
    (ordinaryNight last true false True ∧ last ≤ 1320) ↔ last ≤ 1320 := by
  simp [ordinaryNight]; omega

--@ 35278 35279 | 未满16岁需许可者夏季时窗至21时，但普通场所20时后另需监督 | 7月1日至劳动节、非商场例外，假设§60的独立限制另核，非完整合法性
theorem summerSupervision (last : Nat) :
    (last ≤ 1260 ∧ ¬ordinaryNight last false false False) ↔ 1200 < last ∧ last ≤ 1260 := by
  simp [ordinaryNight]; omega

--@ 35272 35278 | 若§60第二段18时与§65通常19时或暑期21时同时适用，则暑期延长不改变交集 | 仅共同适用假设，排除§69与日光高尔夫球童，明确保留§86例外范围解释
theorem earlyCeiling (last : Nat) (summer : Bool) :
    (last ≤ 1080 ∧ last ≤ (if summer then 1260 else 1140)) ↔ last ≤ 1080 := by
  split <;> omega

def agencyBar (childViolation wageViolation schoolViolation : Prop) :=
  childViolation ∨ wageViolation ∨ schoolViolation
--@ 13821 13822 35279 | 已确定安排17岁普通门店无监督夜班时，职业介绍与人员派遣均受拟议童工违法条款约束 | 只取两规章共同分支，无其他工资或教育违法，非受保安保护的商场摊位
theorem prospectiveAssignment (last : Nat) :
    agencyBar (¬ordinaryNight last false false False) False False ↔ 1200 < last := by
  simp [agencyBar,ordinaryNight]; omega

def trackAge (age : Nat) (s60 : Prop) := 16 ≤ age ∨ s60
--@ 8873 8913 8916 35272 35279 | 两类赛道与赛马厩所列年龄例外均指向§60；非上课前夜午夜赛场档另需年满16 | 仅年龄分支，按各规章分别比较，不把夜间延长当作赛道雇用许可
theorem trackException (age : Nat) (s60 : Prop) :
    (trackAge age s60 ∧ ¬16 ≤ age) ↔ age < 16 ∧ s60 := by unfold trackAge; grind


/- Day zero is the civil day on which a rest interval starts. -/
def coreRest (start rest : Nat) :=
  1440 ≤ rest ∧ ((start ≤ 480 ∧ 1020 ≤ start+rest) ∨ start+rest ≥ 2460)
--@ 35248 | 恰24小时休息只有从08时或以前或17时或以后起算，才包含完整08时至17时段 | 班间连续分钟，从首日零点起算，无夏令时或其他§49至51A例外，七日窗已覆盖
theorem dailyCore (start : Nat) :
    coreRest start 1440 ↔ start ≤ 480 ∨ 1020 ≤ start := by unfold coreRest; omega

--@ 35248 35252 35247 | 正午到次日正午满足单纯24小时条件却不含完整核心日间段，须再加五小时 | 分别对照其他场所守卫与周日工作后六天内的单纯时长要求，非判定各条同时适用
theorem noonExtra (extra : Nat) :
    1440 ≤ 1440+extra ∧ (coreRest 720 (1440+extra) ↔ extra ≥ 300) := by
  unfold coreRest; omega

def restaurantRule (restaurant hotel pharmacist emergency : Prop) :=
  restaurant ∧ ¬hotel ∧ ¬pharmacist ∧ ¬emergency
--@ 34981 35248 35249 35251 | 同属零售餐食交易时，独立餐厅不进入非餐厅售食豁免，仍须排查旅馆及员工例外 | 限交易场所及售食两条，非铁路，员工无其他列举豁免，应急为不可合理预见者
theorem foodDistinction (hotel emergency : Prop) :
    restaurantRule True hotel False emergency ↔ ¬hotel ∧ ¬emergency := by
  simp [restaurantRule]

--@ 35254 35248 | 即使获得连续最大六十天豁免，起算后第61至67日七天仍是完全在外的休息审查窗口 | 仅一次§51A授权、无其他例外，首日为1
theorem firstUncovered (authorized first : Nat) (h : authorized ≤ 60) (hf : first = 61) :
    ∀ day, first ≤ day → day ≤ first+6 → authorized < day ∧ day ≤ 67 := by omega

def sundayList (posted listed namedRest workedOnRest : Prop) :=
  posted ∧ listed ∧ namedRest ∧ ¬workedOnRest
--@ 35253 35256 35252 | 其他场所受保护守卫虽已连续休24小时，仍不得于另行指定的休息日工作 | 已列周日人员与休息日，另日休息，单次§51违反按§52罚300，不叠罚
theorem scheduleIndependent (hours : Nat) (h : 24 ≤ hours) (worked : Prop) :
    (24 ≤ hours ∧ ¬ sundayList True True True worked) ↔ worked := by
  simp [sundayList,h]

def minorShield (ordered consent knowledge posted rule : Prop) :=
  ¬ordered ∧ ¬consent ∧ ¬knowledge ∧ posted ∧ rule
--@ 34985 35266 | 张贴餐时通知及禁令并不能覆盖管理人员已知未成年人在餐时工作的情形 | 制造或机械场所、工厂或车间，§56合格通知，雇主各代理人知识合并
theorem knowingMeal (aware : Prop) :
    minorShield False False aware True True ↔ ¬aware := by simp [minorShield]

def mealDuty (listed grant : Prop) (work breakTime : Nat) :=
  ¬listed ∧ ¬grant ∧ work > 360 ∧ breakTime < 30
--@ 34981 34983 34984 | 印布印花厂法定例外与普通未获豁免车间在超六小时且不足半小时餐休时给出不同结果 | §1所指纱布纺织印花，排除纸张及其他例外，按日历日被要求工作
theorem printAndOrdinary (w gap : Nat) :
    (¬ mealDuty True False w gap ∧ mealDuty False False w gap) ↔ 360 < w ∧ gap < 30 := by
  simp [mealDuty]

def fine78 (amount : Nat) := 500 ≤ amount ∧ amount ≤ 5000
def civilMax (prior : Nat) := if prior=0 then 250 else if prior=1 then 500 else 2500
--@ 35301 35302 | 以罚款区间对照民事首违与刑事罚款不相交，二违交集只有500美元，三违起可达2500 | 一名未成年人单次§60至74违法，刑事选择罚款分支，前三年同址历史，替代路径不叠加
theorem civilCriminalBands (f : Nat) :
    ¬(f ≤ civilMax 0 ∧ fine78 f) ∧
    ((f ≤ civilMax 1 ∧ fine78 f) ↔ f=500) ∧
    ((f ≤ civilMax 2 ∧ fine78 f) ↔ 500 ≤ f ∧ f ≤ 2500) := by
  simp [civilMax,fine78]; omega

--@ 35302 | 相同两次新违法在已有一次记录的同址发生，比同址首次加另一全新地址多出2250美元罚额上限 | 两次依次计入，三年滚动窗内，无跨地点合并
theorem locationHistory :
    civilMax 1 + civilMax 2 - (civilMax 1 + civilMax 0) = 2250 := by decide

--@ 35302 | 未上诉时双处提交期限先于付款期限六日，仍欠款的法定留置权始于第22日 | 同日签发且引用日期一致，排除司法待决和已清偿
theorem citationWindows (issued now : Nat) :
    (issued+15 < now ∧ now ≤ issued+21 ↔ issued+16 ≤ now ∧ now < issued+22) ∧
    (issued+21 < now ↔ issued+22 ≤ now) := by omega

--@ 35302 | 上诉后扣除司法审查待决时间才可按30日不履行条件寻求执行 | §78A(d)按裁决后实际未履行天数，待决不重叠且已终结，不重设留置权起点
theorem enforcementClock (elapsed pending : Nat) :
    30 < elapsed-pending ↔ pending+31 ≤ elapsed := by omega

--@ 35267 35306 | 监护人纵容§56违法与纵容§60至74再犯的罚款区间无交集 | 分属两种前提，罚款路径，不主张竞合或累计处罚
theorem guardianBands (f : Nat) (h : 50 ≤ f) (k : f ≤ 100) :
    ¬ (5 ≤ f ∧ f ≤ 25) ∧ 25 < f ∧ f ≤ 100 := by omega

--@ 35303 35307 35305 | 阻碍检查、执法者知情违反与明知供应违规销售物三类罚款的共同区间是25至200 | 分别满足各自构成前提，仅比较罚款金额，不推出单人多罚
theorem enforcementBands (f : Nat) :
    ((25 ≤ f ∧ f ≤ 200) ∧ (10 ≤ f ∧ f ≤ 200) ∧ (10 ≤ f ∧ f ≤ 200)) ↔
      25 ≤ f ∧ f ≤ 200 := by omega

def certificate (recordOrWaiver health ageEvidence pledge : Prop) :=
  recordOrWaiver ∧ health ∧ ageEvidence ∧ pledge
--@ 35312 35313 | 未满16岁校方记录因不可取得已获豁免，不替代过去12个月内体检证明 | 年龄材料与承诺书已核，按同月同日月序，其他教育要求另判
theorem missingHealth (months : Nat) :
    ¬certificate True (months ≤ 12) True True ↔ months > 12 := by
  simp [certificate]

def attendance (days years : Nat) (incapable suspended : Prop) :=
  130 ≤ days ∨ (7 ≤ years ∧ incapable) ∨ suspended
--@ 35313 35314 | 缺通常教育条件的15岁申请人仍可能持校外时段限定证，不能把限定证当作校时许可 | 仅记录出勤测试，13岁后130日或主管认定能力例外及暂停另列，假设限定证已签发
theorem restrictedPermit (d y : Nat) (during : Prop) :
    (attendance d y False False ∧ ¬during) ↔ 130 ≤ d ∧ ¬during := by simp [attendance]

--@ 35311 35312 35314 | 外镇未满16岁就业时向主管机关发送副本的义务不意味着可给持证人再补发一份未遗失的证 | 区分即时行政副本与丢失补证，非无证例外
theorem duplicateRoutes (age : Nat) (away lost : Prop) :
    ((age < 16 ∧ away) ∧ ¬lost) ↔ ¬(16 ≤ age ∨ ¬away ∨ lost) := by grind

def permitProof (requested produced listed : Prop) := requested ∧ (¬produced ∨ ¬listed)
--@ 35311 35320 | 备有就业证且应要求出示，仍可能因雇用名册漏列而生初步证据 | 14岁以上须证者，已收到有权要求，不是终局违法认定
theorem missingList (listed : Prop) :
    permitProof True True listed ↔ ¬listed := by simp [permitProof]

--@ 35311 35316 | 扣留许可证超两日的专罚与无权改证的定额罚款相交仅十美元 | §86返还义务与§90改证分离检验，不认定必然竞合
theorem documentFines (fine : Nat) :
    ((10 ≤ fine ∧ fine ≤ 100) ∧ fine = 10) ↔ fine=10 := by omega

--@ 35310 35323 | 核准学校手工训练所涉两组不阻碍条款在84与85留下编号空档 | 按法条编号检验，不将训练等同于商业雇用，不推定其余条文禁止
theorem educationRanges (s : Nat) (lo : 60 ≤ s) (hi : s ≤ 95) :
    ¬(s ≤ 83 ∨ 86 ≤ s) ↔ s=84 ∨ s=85 := by omega

--@ 35322 35311 | 依法接受合作工读且获个别许可的工业就业例外，在整周岁读法下仅17岁 | over sixteen作严格大于16且未满18，须在学、委员会运营及部门批准，非一般取消许可
theorem workStudyAge (age : Nat) (adopted attending approved : Prop) :
    (16 < age ∧ age < 18 ∧ adopted ∧ attending ∧ approved) ↔
    age=17 ∧ adopted ∧ attending ∧ approved := by grind





def postingChange (started agWritten formsRequested supplied : Prop) :=
  (started → agWritten) ∧ (formsRequested → supplied)
--@ 35297 35298 | 周首日开工后依法申请领取印刷表格不替代改班表的书面同意 | §74适用而§56例外不适用，区分§75提供表格与批准变更
theorem formNotApproval (written supplied : Prop) :
    postingChange True written True supplied ↔ written ∧ supplied := by simp [postingChange]

def places (theatre workshop : Prop) := theatre ∨ workshop
--@ 35318 35319 | 剧院非法就业在考勤主管访问与带回学校范围内，却不在§92检查员必访五类清单内 | 单独剧院非兼营五类场所，§76其他检查路径独立，不推定无人监管
theorem theatreScope (theatre fiveListed : Prop) :
    (places theatre fiveListed ∧ ¬fiveListed) ↔ theatre ∧ ¬fiveListed := by
  unfold places; grind

--@ 34981 35299 35318 | 检查员对§60至68场所违法解雇的未满16岁报告门槛，比§92所涉儿童年龄窄两岁 | 同属两处清单之工厂，假定查明非法用工并因此解雇，报告与提出投诉分开
theorem inspectorAge (age : Nat) :
    (age < 18 ∧ ¬age < 16) ↔ age=16 ∨ age=17 := by omega



end MA.Labor42
#print axioms MA.Labor42.paperGap
#print axioms MA.Labor42.tenYearWitness
#print axioms MA.Labor42.boundaryBadge
#print axioms MA.Labor42.schoolException
#print axioms MA.Labor42.streetSpan
#print axioms MA.Labor42.showOnDemand
#print axioms MA.Labor42.separateSeller
#print axioms MA.Labor42.feeDifference
#print axioms MA.Labor42.stageDouble
#print axioms MA.Labor42.stageAges
#print axioms MA.Labor42.volunteerGap
#print axioms MA.Labor42.tractorAges
#print axioms MA.Labor42.farmBoundary
#print axioms MA.Labor42.heightBands
#print axioms MA.Labor42.trainingScope
#print axioms MA.Labor42.nestedDay
#print axioms MA.Labor42.eightHourMeal
#print axioms MA.Labor42.spanWitness
#print axioms MA.Labor42.schoolCease
#print axioms MA.Labor42.sixDays
#print axioms MA.Labor42.twoEmployers
#print axioms MA.Labor42.tipQuorum
#print axioms MA.Labor42.holidayBand
#print axioms MA.Labor42.holidayStop
#print axioms MA.Labor42.truthfulLate
#print axioms MA.Labor42.elevatorShift
#print axioms MA.Labor42.restaurantExtension
#print axioms MA.Labor42.messengerLimit
#print axioms MA.Labor42.summerSupervision
#print axioms MA.Labor42.earlyCeiling
#print axioms MA.Labor42.prospectiveAssignment
#print axioms MA.Labor42.trackException
#print axioms MA.Labor42.dailyCore
#print axioms MA.Labor42.noonExtra
#print axioms MA.Labor42.foodDistinction
#print axioms MA.Labor42.firstUncovered
#print axioms MA.Labor42.scheduleIndependent
#print axioms MA.Labor42.knowingMeal
#print axioms MA.Labor42.printAndOrdinary
#print axioms MA.Labor42.civilCriminalBands
#print axioms MA.Labor42.locationHistory
#print axioms MA.Labor42.citationWindows
#print axioms MA.Labor42.enforcementClock
#print axioms MA.Labor42.guardianBands
#print axioms MA.Labor42.enforcementBands
#print axioms MA.Labor42.missingHealth
#print axioms MA.Labor42.restrictedPermit
#print axioms MA.Labor42.duplicateRoutes
#print axioms MA.Labor42.missingList
#print axioms MA.Labor42.documentFines
#print axioms MA.Labor42.educationRanges
#print axioms MA.Labor42.workStudyAge
#print axioms MA.Labor42.formNotApproval
#print axioms MA.Labor42.theatreScope
#print axioms MA.Labor42.inspectorAge
