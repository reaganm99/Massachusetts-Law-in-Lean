import Std
namespace MA.Vehicle44

-- Emergency duration, public carriage and ordinary use determined separately.
def smallBusExclusion (seats load : Nat) := seats ≤ 8 ∧ load ≤ 8
def transportCapacity (seats gvwr : Nat) := seats ≤ 10 ∧ gvwr ≤ 10000

--@ 27847 28105 14861 14869 | 定员九或十人、实载不逾八人时有偿接送可达到§7D人数条件与规章上限却不落入§1小车排除 | 2021年8月后乘用车，定员为永久客座，不计司机；普通上放学、非应急非公共客运，只比人数不认定分类或许可
theorem capacityGap (seats load gvwr : Nat) (w : gvwr ≤ 10000) :
    (load ≤ 8 ∧ transportCapacity seats gvwr ∧ ¬ smallBusExclusion seats load) ↔
    load ≤ 8 ∧ (seats = 9 ∨ seats = 10) := by
  unfold transportCapacity smallBusExclusion; omega

--@ 14869 14870 28105 | 旧十一座临时豁免最迟2021年8月31日失效，减载到八人不能延长 | 客座不含司机，确曾依法获准，未提前撤销，日序以最迟失效日为界，§7D其他条件另核
theorem waiverExpires (today expiry sunset load : Nat) (h : expiry ≤ sunset)
    (after : sunset < today) (small : load ≤ 8) :
    load ≤ 8 ∧ ¬ (11 ≤ 10 ∨ today ≤ expiry) := by omega

--@ 27847 28106 28105 | 九至十四座职校项目车满员时适用工地运输人数档，既排除出校车定义又超过普通§7D实载档 | 永久客座不计司机，专门往返项目工地，仅比较人数与用途
theorem vocational (n : Nat) :
    (n ≤ 14 ∧ ¬ smallBusExclusion n n ∧ ¬ n ≤ 8) ↔ 9 ≤ n ∧ n ≤ 14 := by
  unfold smallBusExclusion;omega

def hiredClause (i : Nat) := i ∈ [1,2,3,5,7,8,9,10,13,16]
def siteClause (i : Nat) := i ∈ [1,3,5,8,9,10,13,15,16]
--@ 28101 28105 28106 | 两类接送明引§7B的条款差集，§7D独有第2、7款，职校项目独有第15款 | 只按编号，不含独立适用；§7D第7款八灯制除外，未将独立安全带义务并入条号
theorem differingImports (i : Nat) :
    ((hiredClause i ∧ ¬siteClause i) ↔ i=2 ∨ i=7) ∧
    ((siteClause i ∧ ¬hiredClause i) ↔ i=15) := by
  simp [hiredClause,siteClause]; omega

--@ 28101 28106 | 职校项目车年度应急疏散演练按每名学生至少两次，班级平均两次仍可漏掉一个人 | §7B第15款由§7D½引入，固定两人，区分随车演练与课堂教学
theorem drills (a b : Nat) (h : a+b=4) :
    (2 ≤ a ∧ 2 ≤ b) ↔ a=2 := by omega

--@ 28101 28105 14869 | §7D车辆每个固定座位有安全带且司机系好仍不足以满足全员佩戴 | §7B第8款与规章设备条件均满足，司机知情，乘客已系和未系分割实载，不含超载
theorem beltGap (seats worn missing : Nat) (h : worn+missing ≤ seats) (k : seats ≤ 8) :
    (worn+missing ≤ 8 ∧ ¬ (worn = worn+missing)) ↔ 0 < missing := by omega

--@ 28104 14869 | 合同运输特需儿童的车主标字与§7D公司标字，合用方形字体时满足两英寸仍可能低于四英寸 | 同一主体且文字、位置、笔画和颜色独立满足，边长按四分之一英寸，四英寸见方解释
theorem lettering (quarterInch : Nat) :
    (2*4 ≤ quarterInch ∧ ¬ 4*4 ≤ quarterInch) ↔ 8 ≤ quarterInch ∧ quarterInch ≤ 15 := by omega

--@ 14863 14873 | A型校车作为C级驾驶培训车辆时额定总重量仅有14000至14500磅的交集 | 校车设计承载含司机至少16人，A型车体其他条件满足，车辆类型与执照级别分开
theorem classCTraining (weight persons : Nat) :
    ((weight ≤ 14500 ∧ 10 < persons) ∧ 14000 ≤ weight ∧ 16 ≤ persons) ↔
      14000 ≤ weight ∧ weight ≤ 14500 ∧ 16 ≤ persons := by omega

--@ 14869 14873 | §7D普通车重量及人数均不足以充当C级校车培训的指定车 | 2021年8月后乘用车，规章定员不含司机，培训标准含司机
theorem trainingVehicle (w n : Nat) (h : transportCapacity n w) :
    w < 14000 ∧ n+1 < 16 := by unfold transportCapacity at h;omega

--@ 28101 27847 | 一辆通常校车遇驾驶员和座位紧急状况，三名站客可适用五个上课日例外但代驾例外仅三日 | 非临时改作校车，排除§1五日车辆例外，有支撑、普通执照合格且未拒证停证
theorem emergencyWindows (day standees : Nat) (h : 1 ≤ standees) :
    (standees ≤ 3 ∧ day ≤ 5 ∧ ¬ day ≤ 3) ↔ 1 ≤ standees ∧ standees ≤ 3 ∧ (day=4 ∨ day=5) := by omega

--@ 28133 28134 28106 | 三年连续驾龄下普通校车及职校项目驾驶年龄已达标而§7D专证初次申请仍不足的年龄为18至20 | 非高龄分支，驾照类别合适，§8A持证可替代路径单独处理
theorem driverAge (age years : Nat) :
    (18 ≤ age ∧ 3 ≤ years ∧ ¬(21 ≤ age ∧ 3 ≤ years)) ↔
    18 ≤ age ∧ age ≤ 20 ∧ 3 ≤ years := by omega

def pupilRoute (a bus : Prop) (age days : Nat) (emergency maLicense : Prop) :=
  a ∨ bus ∨ (emergency ∧ maLicense ∧ 21 ≤ age ∧ days ≤ 3)
--@ 28134 28133 | §8A持证替代与紧急代驾不同，第四个上课日仍可走前者 | 排除另一机关发证路径，紧急代驾持有效麻州驾照，未另持§7D专证，连续上课日
theorem certifiedSubstitute (age days : Nat) (h : 3 < days) (bus : Prop) :
    pupilRoute False bus age days True True ↔ bus := by simp [pupilRoute];omega

--@ 28134 | 要让任何及时处理决定都不迟于目标生日，提交至少应早14日 | 采用生日前90日内提交子情形，生日及提交为日期序号，不推定决定必批准或自动生效
theorem actionWindow (file birthday : Nat) (h : file ≤ birthday) :
    (birthday ≤ file+90 ∧ ∀ reply, file ≤ reply → reply ≤ file+14 → reply ≤ birthday) ↔
    14 ≤ birthday-file ∧ birthday-file ≤ 90 := by
  constructor
  · rintro ⟨_,a⟩; have := a (file+14) (by omega) (by omega);omega
  · intro h'; constructor
    · omega
    · intros; omega

--@ 28133 28134 | 高龄申请人同年两次体检可满足次数却不符合校车专证的第二次体检时间 | 已过70岁、具备能力，第一次开学前30日内，同年同月日序按周年月，按满六个月可复检解释
theorem olderDriver (gap : Nat) (year : gap < 12) (distinct : 0 < gap) :
    (gap < 12 ∧ ¬ (6 ≤ gap ∧ gap ≤ 7)) ↔ (1 ≤ gap ∧ gap ≤ 5) ∨ 8 ≤ gap := by omega

def trainee (road classTime grade : Nat) := 32 ≤ road ∧ 28 ≤ classTime ∧ 75 ≤ grade
--@ 28133 14873 | 首次CDL校车培训总计恰60小时且笔试达标时，驾驶及课堂分配唯一 | 仅新申请者的最低学时，急救与其他测验独立，不适用已有CDL者
theorem exactHours (road room score : Nat) (s : road+room=60) :
    trainee road room score ↔ road=32 ∧ room=28 ∧ 75 ≤ score := by unfold trainee;omega

--@ 14873 | 仅靠总学时无法确保两项最低学时，即使总数任意高于已有CDL的40小时 | 仅比较学时，已有CDL组合由教官指定，假设批准该组合
theorem unlimitedClass (extra : Nat) : 40 ≤ 31+(29+extra) ∧ ¬trainee 31 (29+extra) 100 := by
  unfold trainee;omega

--@ 14874 28134 | 学生接送专证首轮培训与后续每年八小时合算，36小时恰能容纳三轮后续 | 两小时岗前加十小时首轮在职，课程均合格，不将培训期与发证周年自动等同
theorem hoursBudget (years : Nat) : 2+10+8*years ≤ 36 ↔ years ≤ 3 := by omega

--@ 14875 14874 14873 | 同时保管两类课程记录时统一到期点取较晚结课日后三周年，提前按首门课销档会漏掉后者 | 仅最低保存期，结课同月同日跨年，无其他延长或禁止销毁要求
theorem records (a b untilYear : Nat) :
    (a+3 ≤ untilYear ∧ b+3 ≤ untilYear) ↔ max a b + 3 ≤ untilYear := by omega


def stop (red loading sign opposite divided police : Prop) :=
  red ∧ loading ∧ sign ∧ ¬(opposite ∧ divided) ∧ ¬police
--@ 28101 27857 27860 | 校车正常停车上下客亮红灯时，摄像头记录经过车辆仍可能落入分隔公路反向例外 | 有校车标识，排除警察特别指挥，仅按§14该句，经过记录不自动认定违法
theorem oppositeApproach (opposite divided : Prop) :
    ¬stop True True True opposite divided False ↔ opposite ∧ divided := by simp [stop]

--@ 24722 27860 | 接受监控条例的市镇签供应商协议须学区委员会过半同意，偶数委员平票仍欠一票 | 仅同意门槛，以委员总数计，设备与用途另审
theorem schoolVote (members yes : Nat) : 2*yes > members ↔ yes ≥ members/2+1 := by omega

--@ 24722 27860 27862 | 固定设备与服务价值时，按每笔罚金收入增加报酬的正比例合同不具收入独立性 | 两场景收入相差整百美元，比例为正的整数百分点，不评估其他价格因素
theorem revenueShare (base rate hundreds : Nat) (h : 0 < rate) :
    base + hundreds*rate < base + (hundreds+1)*rate := by rw [Nat.add_mul,Nat.one_mul];omega

def capture (before during plate : Nat) := 0 < before ∧ 0 < during ∧ 0 < plate
--@ 27860 27861 | 车前时点、经过和牌照的照片与视频合计各三项仍可能漏掉一项必要视角 | 以合格后视记录覆盖计，文件可兼具用途，不推定证据排除
theorem missingStage (a b c : Nat) (h : a+b+c=3) :
    (capture a b c ∧ capture 1 1 1) ↔ a=1 ∧ b=1 ∧ c=1 := by unfold capture;omega

def issue (officer tech satisfied plate : Prop) := (officer ∨ tech) ∧ satisfied ∧ plate
--@ 27860 27861 27862 | 技师获准并完成审查仍须执法人员确信且可从号牌识别才符合签发条件 | 已移交有培训的辖区警员，按警长或指定人员签发，未推定最终责任
theorem technician (satisfied plate : Prop) :
    ¬issue False True satisfied plate ↔ ¬satisfied ∨ ¬plate := by simp [issue];grind

--@ 27860 27861 | 有案影像的终结后一周年销毁上界与审理中查阅可并存的条件 | 日期为整数日，完成查阅当日可删，周年按实际日期输入，无相反法院命令
theorem inspectionHold (last anniversary : Nat) :
    (∃ erased, last ≤ erased ∧ erased ≤ anniversary) ↔ last ≤ anniversary := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro h;exact ⟨last,by omega,h⟩

--@ 27860 24722 | 合同期届满时仍存的无违章影像，交还再销毁的最迟交还日由录制后30日控制 | 合同终止不早于录制，交还与销毁可同日，无法院另令，市镇收后销毁
theorem handover (recorded expires delivered : Nat) (h : recorded ≤ expires) :
    (delivered ≤ expires+30 ∧ expires ≤ delivered ∧
      ∃ destroyed, delivered ≤ destroyed ∧ destroyed ≤ recorded+30) ↔
      expires ≤ delivered ∧ delivered ≤ recorded+30 := by
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _; exact ⟨by omega,by omega,delivered,by omega⟩

--@ 27862 | 非驾驶车主走宣誓指认途径有解恰要求书面收件不晚于签发后30日 | 自然人，非公司分支，信息齐备可即日提交；不影响缴款和抗辩
theorem serviceDelay (issued received : Nat) :
    (∃ filed, received ≤ filed ∧ filed ≤ issued+30) ↔ received ≤ issued+30 := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro h;exact ⟨received,by omega,h⟩

--@ 27857 27862 | 校车未停车第二次与第三次罚款区间只在1000美元重合，摄像与现场沿用同一罚款范围 | 次数已独立确定，不从民事摄影认定推导吊销所需定罪
theorem fineOverlap (amount : Nat) :
    (500 ≤ amount ∧ amount ≤ 1000 ∧ 1000 ≤ amount ∧ amount ≤ 2000) ↔ amount=1000 := by omega

--@ 27863 28101 | 校车遇道口灯和栏杆同时警示并开门确认后，最早通行须等三者全部解除 | 已在距最近轨道15至50英尺完全停车，确认安全后关门，第三个日期为关门时点，条件持续
theorem crossing (lamp gate door move : Nat) :
    (lamp ≤ move ∧ gate ≤ move ∧ door ≤ move) ↔ max lamp (max gate door) ≤ move := by omega

--@ 27863 | 铁路道口特别车辆与其他车辆的罚金和服务时数均不相交 | 金钱或社区服务二选一，两种均违规，特别车辆含校车或法定危险货物
theorem railPenalty (money service : Nat) :
    ¬ (((500 ≤ money ∧ service=0) ∨ (money=0 ∧ service=100)) ∧
      ((100 ≤ money ∧ money ≤ 200 ∧ service=0) ∨ (money=0 ∧ service=50))) := by omega

--@ 27867 27870 27872 | 合法启用25限速后，在26至30英里区间会有违章而达不到原30英里表面证据阈值 | 非州道稠密区，已撤§18旧限并拆牌，行满八分之一英里，非校区
theorem districtSpeed (speed : Nat) :
    (25 < speed ∧ ¬30 < speed) ↔ 26 ≤ speed ∧ speed ≤ 30 := by omega

--@ 27867 27868 | 限制通行高速例外下，指定路段载学生校车的40线不适用，仍有65上限 | 指定路段、无联邦禁止及其他特殊限速，未排除合理车速义务
theorem turnpike (speed : Nat) :
    (¬ speed ≤ 40 ∧ speed ≤ 65) ↔ 41 ≤ speed ∧ speed ≤ 65 := by omega

--@ 27867 27871 | 活跃施工区双倍罚金与标记施工段双倍若均以同一基础金额计，逐次相乘会高估 | 同一超速行为、正在施工且标牌显著齐备；只比较计算方式，不判罚则竞合
theorem doubling (normal : Nat) (h : 0 < normal) :
    2*(2*normal) - 2*normal = 2*normal ∧ 2*normal < 2*(2*normal) := by omega

--@ 27872 | 州道改限速申请90日沉默与一般立牌要求按字面并用时，立牌滞后可造成生效日期差 | 有效书面申请且未行动，考察90日已届，若一般规则同样适用，不裁断优先
theorem delayedSign (petition sign today : Nat) :
    (petition+90 ≤ today ∧ ¬ max (petition+90) sign ≤ today) ↔
    petition+90 ≤ today ∧ today < sign := by omega


def ground (feet : Nat) (athletic lot : Prop) := feet ≤ 100 ∨ athletic ∨ lot
--@ 27866 14818 14821 | 50英尺标牌可见要求不能覆盖100英尺校区边界，另有远离校舍的运动场 | 按直线整英尺、边界处设牌，100按含端点，校用运动场属市镇或学区，排除停车场
theorem visibility (d : Nat) :
    ((ground d False False ∧ 50 < d) ↔ 51 ≤ d ∧ d ≤ 100) ∧ ground (d+101) True False := by
  simp [ground] <;> grind

--@ 27866 14818 | 校舍附属而不附属运动设施的远端停车场会在两种列举文字间产生差异 | 纯文字集合诊断，假设停车场未计入学校不动产，超100英尺，非判断规章效力
theorem lotDifference (feet : Nat) (schoolLot fieldLot : Prop) :
    (ground feet False (schoolLot ∨ fieldLot) ∧ ¬ground feet False fieldLot) ↔
    100 < feet ∧ schoolLot ∧ ¬fieldLot := by unfold ground; grind

def weather (bus : Bool) (inside outside : Int) (cool : Prop) (seconds : Nat) :=
  let temp := if bus then inside else outside
  (temp < 35 ∨ (80 < temp ∧ cool)) ∧ seconds ≤ (if bus then 180 else 60)
--@ 14819 27866 | 同为低温等候，校车可进入天气例外而普通车不能的累计秒数恰在61到180之间 | 27.04(d)(e)随27.03正文，任一15分钟内供暖确有必要，避开进气口，无其他例外
theorem coldWindow (seconds : Nat) (i o : Int) (hi : i < 35) (ho : o < 35) :
    (weather true i o False seconds ∧ ¬weather false i o False seconds) ↔
      61 ≤ seconds ∧ seconds ≤ 180 := by simp [weather,hi,ho];omega

--@ 14819 27866 | 车内恰80度车外超过80度时，一分钟降温例外可以仅对非校车成立 | 华氏温度，有空调且开窗与移至阴凉均不可行，等候乘客，非特殊健康或安全情形
theorem hotOutside (o : Int) (h : 80 < o) :
    weather false 80 o True 60 ∧ ¬ weather true 80 o True 60 := by simp [weather,h]

--@ 14819 27866 | 低温校车每段均未超三分钟仍可能违反任一15分钟累计上限 | 同一15分钟内两个不重叠时段、等候供暖，排除其他理由
theorem aggregate (first second : Nat) (a : first ≤ 180) (b : second ≤ 180) :
    (weather true 30 30 False first ∧ weather true 30 30 False second ∧
    ¬weather true 30 30 False (first+second)) ↔ 180-first < second := by
  simp [weather,a,b];omega

--@ 14819 27865 27866 | 一般可预见停车五分钟门槛未过也不保证满足校园不必要怠速禁令 | 全程无必要、无其他例外，已属校区，仅校规行为层，不单凭时长认定法定 prolonged
theorem unnecessary (seconds : Nat) :
    (0 < seconds ∧ ¬ (5*60 < seconds)) ↔ 1 ≤ seconds ∧ seconds ≤ 300 := by omega

--@ 14819 14818 | 校界距离与已知工作中进气口距离不可互换，例外决定可改变进气口子项 | 同在校内等候，只有学校已认定替代地点影响交通、安全或成本不合算才开此例外，不判一般条款
theorem intake (d : Nat) (finding : Prop) :
    (ground 0 False False ∧ ¬(d ≤ 100 ∧ ¬finding)) ↔ 100 < d ∨ finding := by
  simp [ground] <;> grind

def schoolAssess (n : Nat) := if n=0 then 0 else 100+500*(n-1)
--@ 14821 14823 27866 27865 | 一次及后续校园怠速合计与一般怠速同次数罚金上限一致，每次都按500会固定多400 | 同一主体同次数，标牌与规章对应法定定额，不叠加，普通条款仅最高额
theorem excessPenalty (n : Nat) (h : 0<n) :
    schoolAssess n + 400 = 500*n := by unfold schoolAssess;split <;> omega

--@ 14817 14824 27866 | 目的条款地方执法与实施条款州或地方执法的文字覆盖差仅在州而非地方机构 | 仅比较机构列举，§16B要求执法机构，不推出州机构越权
theorem enforcement (state municipal : Prop) :
    ((state ∨ municipal) ∧ ¬municipal) ↔ state ∧ ¬municipal := by grind

--@ 14822 27866 28133 | 公司入职及此后逐年通知与年度认证机关通知不能相互抵销 | 入职后完整年度数等于年度认证次数，按义务主体分别计数，非会议数，驾驶员连续受雇
theorem notices (years employer registry : Nat) (a : employer ≥ years+1) (b : registry ≥ years) :
    2*years+1 ≤ employer+registry ∧ (employer+registry=2*years+1 ↔ employer=years+1 ∧ registry=years) := by omega

--@ 27855 28146 28101 | 正常行驶全程免提语音在一般设备子项下通过，未满18岁或行驶校车的专门禁用仍会阻却 | 公共道路，无紧急、未手持且无观看，非应急服务人员，校车驾驶资格另审
theorem handsFree (age : Nat) (movingSchoolBus : Prop) :
    ¬(¬ age < 18 ∧ ¬movingSchoolBus) ↔ age < 18 ∨ movingSchoolBus := by grind

--@ 27855 28146 | 第二次手机违规须行为课程却仍未触及可附加保费的次数 | 只按§13B(d)第二次以上课程，§8M首次复照另有课程，已定同一路径次数
theorem surchargeGap (n : Nat) :
    (2 ≤ n ∧ ¬3 ≤ n) ↔ n=2 := by omega


def racingCosts (repeats : Nat) := 250+500+repeats*(500+1000)
def phoneCosts (repeats : Nat) := if repeats=0 then 100 else 100+250+(repeats-1)*500
--@ 27869 28146 | 少年竞速最低罚金加复照费与同次数手机罚款的累计差，第二次起每多一次再增1000美元 | 各自一次初犯，此后均按再犯计，竞速每次申请恢复，不纳入课程费或停证
theorem juniorCost (repeats : Nat) (h : repeats > 0) :
    racingCosts repeats - phoneCosts repeats = 900+1000*repeats := by
  simp [racingCosts,phoneCosts,Nat.ne_of_gt h];omega

--@ 27855 28146 | 仅为一般公众安全请求应急服务且不涉及本人乘客安全时，一般与少年紧急抗辩列举可分离 | 只比两条第iii项，非道路事故、医疗、故障，证据与驾驶情形另审
theorem emergencyReport (publicSafety personalSafety : Prop) :
    ((personalSafety ∨ publicSafety) ∧ ¬personalSafety) ↔ publicSafety ∧ ¬personalSafety := by grind

--@ 27860 27862 | 取证后签发晚于录制，即使车主及时指认期结束晚于录制30日也不适用无违章影像期限 | 已确认违章，终结后一周年以日序输入，无法院另令，非认定须保留至指认期满
theorem retentionMismatch (recorded issued finalAnniv : Nat)
    (h : recorded < issued) (k : issued+30 ≤ finalAnniv) :
    ∃ filed, issued ≤ filed ∧ filed ≤ issued+30 ∧ recorded+30 < filed ∧ filed ≤ finalAnniv :=
  ⟨issued+30, by omega⟩

--@ 27867 | 同一非快速路载学生校车已超过40英里硬上限但仍未达到郊区分隔公路表面证据线的区间 | 未按§18另行标示，已行四分之一英里，非稠密商业区，非限制通行高速
theorem busSpeed (speed : Nat) :
    (40 < speed ∧ ¬50 < speed) ↔ 41 ≤ speed ∧ speed ≤ 50 := by omega

--@ 14869 | 2020年7月起2018及更新车型提醒器与每年两次疏散计划复习分别适用，旧车免提醒器仍可能漏复习 | 每项满足其余设备及记录条件，不处理其他规范的提醒器要求
theorem reminder (year reviews : Nat) :
    (¬(2018 ≤ year) ∧ ¬(2 ≤ reviews)) ↔ year ≤ 2017 ∧ reviews ≤ 1 := by omega



end MA.Vehicle44
#print axioms MA.Vehicle44.capacityGap
#print axioms MA.Vehicle44.waiverExpires
#print axioms MA.Vehicle44.vocational
#print axioms MA.Vehicle44.differingImports
#print axioms MA.Vehicle44.drills
#print axioms MA.Vehicle44.beltGap
#print axioms MA.Vehicle44.lettering
#print axioms MA.Vehicle44.classCTraining
#print axioms MA.Vehicle44.trainingVehicle
#print axioms MA.Vehicle44.emergencyWindows
#print axioms MA.Vehicle44.driverAge
#print axioms MA.Vehicle44.certifiedSubstitute
#print axioms MA.Vehicle44.actionWindow
#print axioms MA.Vehicle44.olderDriver
#print axioms MA.Vehicle44.exactHours
#print axioms MA.Vehicle44.unlimitedClass
#print axioms MA.Vehicle44.hoursBudget
#print axioms MA.Vehicle44.records
#print axioms MA.Vehicle44.oppositeApproach
#print axioms MA.Vehicle44.schoolVote
#print axioms MA.Vehicle44.revenueShare
#print axioms MA.Vehicle44.missingStage
#print axioms MA.Vehicle44.technician
#print axioms MA.Vehicle44.inspectionHold
#print axioms MA.Vehicle44.handover
#print axioms MA.Vehicle44.serviceDelay
#print axioms MA.Vehicle44.fineOverlap
#print axioms MA.Vehicle44.crossing
#print axioms MA.Vehicle44.railPenalty
#print axioms MA.Vehicle44.districtSpeed
#print axioms MA.Vehicle44.turnpike
#print axioms MA.Vehicle44.doubling
#print axioms MA.Vehicle44.delayedSign
#print axioms MA.Vehicle44.visibility
#print axioms MA.Vehicle44.lotDifference
#print axioms MA.Vehicle44.coldWindow
#print axioms MA.Vehicle44.hotOutside
#print axioms MA.Vehicle44.aggregate
#print axioms MA.Vehicle44.unnecessary
#print axioms MA.Vehicle44.intake
#print axioms MA.Vehicle44.excessPenalty
#print axioms MA.Vehicle44.enforcement
#print axioms MA.Vehicle44.notices
#print axioms MA.Vehicle44.handsFree
#print axioms MA.Vehicle44.surchargeGap
#print axioms MA.Vehicle44.juniorCost
#print axioms MA.Vehicle44.emergencyReport
#print axioms MA.Vehicle44.retentionMismatch
#print axioms MA.Vehicle44.busSpeed
#print axioms MA.Vehicle44.reminder
