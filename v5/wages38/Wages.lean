import Std
namespace MA.Wages38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section1A
-- https://www.mass.gov/doc/454-cmr-27-minimum-wage/download#page=5
-- The same rounding condition is numbered 27.07(3) in this snapshot but
-- 27.07(4) in the other agency PDF listed below, page 6.
-- https://www.mass.gov/doc/minimum-wage-regulation-454-cmr-2700-0/download#page=6
-- https://www.mass.gov/guides/pay-and-recordkeeping
-- Integer minutes, start times on a quarter, no unpaid breaks counted.
-- Only the final stop varies. The first four net shifts are 480 minutes each.
def nearQuarter (v : Nat) := (v+7)/15*15
def recorded (last : Nat) := 4*480 + nearQuarter last
def actual (last : Nat) := 4*480 + last
def ot (duration : Nat) := duration - 2400
-- Gross cents for nonexempt manual work at $18 per hour, straight rate
-- for ordinary time, 150% total rate on every overtime minute.
def gross (duration : Nat) := 30 * min duration 2400 + 45 * ot duration

--@ 13861 35444 | 前四班各八小时且整刻起班，末班打卡就近取刻后恰好四十小时的全部实际末班长度为473至487分钟 | 整分钟，各周末班前均精确计时；只测允许的取整步长，不据此推定满足全额补偿条件
theorem quarterRange (last : Nat) :
    recorded last = 2400 ↔ 473 ≤ last ∧ last ≤ 487 := by
  unfold recorded nearQuarter
  omega

--@ 13861 35444 13857 | 连续两周末班围绕八小时一短一长，相差同样分钟数时，取刻可令总工时分毫不差，却恰好抹去超长周全部加班分钟；最大偏移七分钟 | 非豁免、无特殊工时安排，按周计加班；只给总时长守恒不足的见证，不主张两周就是法定合理期间
theorem hiddenOvertime (d : Nat) (h : d ≤ 7) :
    recorded (480-d) + recorded (480+d) = actual (480-d)+actual (480+d) ∧
    ot (recorded (480-d)) + ot (recorded (480+d)) = 0 ∧
    ot (actual (480-d)) + ot (actual (480+d)) = d := by
  have x := (quarterRange (480-d)).mpr (by omega)
  have y := (quarterRange (480+d)).mpr (by omega)
  rw [x,y]
  unfold ot actual
  omega

--@ 13861 35444 13857 13856 | 刻度取整前后两周总分钟相同且取整后两周均四十小时，则时薪18美元下合计少计额恰为实际加班分钟乘15美分，至多105美分；唯一达到上界的是473和487分钟两种排列 | 同一普通小时工资、无提成奖金、无豁免或其他补付，比较两份假想账单，未按跨周抵销认定工资损失
theorem maximalDifference (x y : Nat)
    (hx : recorded x = 2400) (hy : recorded y = 2400)
    (balance : actual x + actual y = recorded x + recorded y) :
    let gap := gross (actual x) + gross (actual y) - (gross (recorded x) + gross (recorded y))
    gap = 15 * (ot (actual x)+ot (actual y)) ∧ gap ≤ 105 ∧
    (gap = 105 ↔ (x=473 ∧ y=487) ∨ (x=487 ∧ y=473)) := by
  have h1 := (quarterRange _).mp hx
  have h2 := (quarterRange _).mp hy
  rw [hx,hy] at balance ⊢
  unfold gross ot actual at *
  dsimp
  omega

--@ 13861 35444 35445 | 最极端例中短周多计210美分，长周少计315美分。若法院只以长周未付加班为损失基数，三倍额945美分；先作跨周净额再乘三将少630美分 | 明示假设胜诉且全部七分钟按1.5倍尚未支付，不裁判跨周抵销、合理期间、费用或实际赔偿
theorem ledger :
    gross (recorded 473) - gross (actual 473) = 210 ∧
    gross (actual 487) - gross (recorded 487) = 315 ∧
    3*(gross (actual 487)-gross (recorded 487)) = 945 ∧
    3*315 - 3*(315-210) = 630 := by decide

--@ 13858 13856 35444 | 值班地点受限时，即使个人活动自由也不满足待命时间排除的双条件；漏计待命时间导致整周越过四十小时门槛而未识别的精确范围 | 非居住、非慈善场所、无睡眠或其他重叠时段，按分钟，非豁免员工，限定待命条款
theorem standby (base waiting : Nat) (required free : Prop) :
    (base ≤ 2400 ∧ 0 < ot (base+waiting) ∧ ¬(¬required ∧ free)) ↔
       base ≤ 2400 ∧ 2400-base < waiting ∧ (required ∨ ¬free) := by
  unfold ot
  grind

--@ 13858 35444 | 值班前本周已20小时，23小时59分在岗即使可睡仍超时239分钟。多排一分钟达24小时且依法约定排除8小时完整睡眠后反而没有加班 | 非居住、非慈善、无餐休扣除，事前书面合意、固定睡眠期及合格住处且无干扰，非豁免
theorem shiftCliff : ot (1200+1439) = 239 ∧ ot (1200+(1440-480)) = 0 := by decide

--@ 13858 35444 | 同一24小时在岗班内，若睡眠中断已致无法合理休息，应补计整个睡眠段；较仅计出勤分钟的算法，新增加班分钟为剩余时间与全段计入后超时量中较小者 | 原约定睡眠八小时，前置书面协议与住处已具备，睡眠是否合理作为独立判断；不自设中断阈值
theorem sleepRecall (base called : Nat) (h : called ≤ 480) :
    ot (base+1440) - ot (base+960+called) = min (480-called) (ot (base+1440)) := by
  unfold ot
  omega

--@ 13858 35444 | 额外出行超过通常通勤后，占用的加班分钟恰等于额外时长减本周未用的四十小时余额 | 固定工作地改至别处，单段比较；不适用指定集合点后行程或过夜出差，相关费用另算
theorem travel (base commute directed : Nat) :
    ot (base+(directed-commute)) - ot base = directed-commute-(2400-base) := by
  unfold ot
  omega

-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section152A
def wageFloor (fed : Nat) := max 1500 (fed+50)

--@ 35434 35455 | 固定现金时薪675美分且无豁免时，每小时需小费或补差保证的金额超过825美分，当且仅当联邦有效时薪超过1450美分 | 联邦工资为外生参数，模型取法定两项下限之高者，不将假设数额当作实际联邦工资
theorem federalLink (fed : Nat) :
    (825 < wageFloor fed - 675 ↔ 1450 < fed) ∧
    wageFloor fed - 675 = 825 + (fed - 1450) := by
  unfold wageFloor
  omega

-- Per-shift gaps at $15.00 and $6.75. Tips actually retained after any lawful pool.
def deficit (hours tips : Nat) := 825*hours - tips
def excess (hours tips : Nat) := tips - 825*hours
--@ 35455 35434 13857 | 两个班合并计算少补金额，精确等于第一班短缺与第二班超额之较小值，加反向同类项。少补发生恰需一班短缺另一班有余 | 每班整小时，允许服务工资率且差额由雇主补足，现金时薪6.75、最低15，无加班，保留小费与通知条件均已核
theorem shiftAccounting (h k t u : Nat) :
    let loss := deficit h t + deficit k u - deficit (h+k) (t+u)
    loss = min (deficit h t) (excess k u) + min (deficit k u) (excess h t) ∧
    (0 < loss ↔ (t < 825*h ∧ 825*k < u) ∨ (u < 825*k ∧ 825*h < t)) := by
  dsimp [deficit,excess]
  omega

--@ 35455 13857 35447 | 两班各四小时，合法保留小费分别18和48美元，合算无需补差，逐班需补15美元；若该差额全数构成胜诉最低工资损失则三倍额45美元 | 假定相关最低工资规则适用、遗漏补差，未纳入其他请求或诉费；合算仅是反事实
theorem tipExample :
    deficit 8 (1800+4800) = 0 ∧ deficit 4 1800 + deficit 4 4800 = 1500 ∧
    3*(deficit 4 1800 + deficit 4 4800) = 4500 := by decide

--@ 35078 35065 35455 | 逐班核算雇主补差不把顾客交给雇主的小费推迟到发薪日；若仅以工资期限判断，误放行的恰为超过同营业日末而未过工资期限的支付 | 前提为雇主已收服务费或小费，时间按可比较时点，区分雇主自有补差和代收款，不处理到账争议
theorem remittance (paid close wageDeadline : Nat) :
    (paid ≤ wageDeadline ∧ ¬(paid ≤ close ∧ paid ≤ wageDeadline)) ↔
      close < paid ∧ paid ≤ wageDeadline := by omega

def foodPool (qualifyingWork venue managerDay otherClass : Prop) :=
  (qualifyingWork ∧ venue ∧ ¬managerDay) ∨ otherClass
--@ 35078 13857 | 同日兼有管理职责但服务班内没有管理职责，若按班核定服务员会错纳入小费池；只有收款人另属合格种类时这个差异才消失 | 只检该接收人的类别，假设实际服务且场所符合。其他类别指服务雇员或服务酒保，不代替整池合规
theorem manager (other : Prop) :
    (foodPool True True False other ∧ ¬foodPool True True True other) ↔ ¬other := by
  simp [foodPool]

--@ 13856 13857 35455 | 正好每月20美元不满足通常收取小费的严格门槛；通知已到达但非书面时，即使超线也不满足规章通知条件 | 假设通知内容准确、持续按月且其余小费条件均具备。只比法条明列告知和规章书面要求，不断言口头足以合法用低工资率
theorem noticeGap (monthly : Nat) (informed written : Prop) :
    ((2000 < monthly ∧ informed) ∧ ¬ (2000 < monthly ∧ informed ∧ written)) ↔
      2001 ≤ monthly ∧ informed ∧ ¬written := by grind

--@ 35444 13857 35434 35455 | 对非豁免小费雇员，一小时加班按基本最低时薪而非现金率乘1.5。最低15、现金6.75时两种算法税前总费率相差1237.5美分 | 不在餐馆、酒店等州法豁免范围，合法用服务工资率；单位为半美分，计算费率而非最终现金补付额
theorem serviceOvertime :
    3*1500 - 3*675 = 2475 ∧ (3*1500 : Nat) = 2*2250 := by decide

--@ 35444 | 两个独立营业期若逐期套120日限制会误认为一般季节豁免成立。两项业务中只剩游乐园时间条件通过且误判恰在合计121至150日且各段不超120日 | 两段同年不重合，游乐园满足固定设施要件，季节性认定已获，分别对比(9)与(20)，不判其他豁免
theorem season (x y : Nat) :
    (max x y ≤ 120 ∧ ¬(x+y ≤ 120) ∧ x+y ≤ 150) ↔
    x ≤ 120 ∧ y ≤ 120 ∧ 121-x ≤ y ∧ y ≤ 150-x := by omega
def worker (controlFree actualFree outside independent : Prop) :=
  ¬ (controlFree ∧ actualFree ∧ outside ∧ independent)
def generalWageScope (employee outsideSeller regularAway daily : Prop) :=
  employee ∧ ¬(outsideSeller ∧ regularAway ∧ ¬daily)
--@ 35067 35446 35444 | 身份三要件中合同自由、业务独立及范围外均具备的外勤销售员，若有事实控制且每日回报，仍落入雇员和职业两项筛查，但外勤销售另有州加班豁免 | 假设持续在外售货且属1A(4)外勤销售，除每日汇报或拜访外无其他职业排除，职业含义按151章第2条一般定义
theorem salesScope (free daily seller : Prop) :
    let isEmployee := worker True free True True
    let inScope := generalWageScope isEmployee seller True daily
    let stateOT := inScope ∧ ¬ seller
    (inScope ∧ ¬stateOT) ↔ seller ∧ ¬free ∧ daily := by
  simp only [worker,generalWageScope]
  grind
--@ 35067 35439 | 合同与事实控制不一时，即使独立经营且不属普通业务，错分导致未记每日工时可满足第148B(d)另需违规的结构；单凭错分不自动满足这一条路径 | 假设提供服务且无特别授权，151章记载义务适用；只看错分导致日工时缺录的因果路径，不论其他制裁
theorem misclass (actualFree omittedDueToError : Prop) :
    let classifiedOut := ¬worker True True True True
    let actualEmployee := worker True actualFree True True
    classifiedOut ∧ actualEmployee ∧ omittedDueToError ↔
      ¬actualFree ∧ omittedDueToError := by simp [worker]

-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section148
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section150
def ordinary (days : Nat) := if days = 5 ∨ days = 6 then 6 else 7
--@ 35065 | 七天、五六天、短期不足五天的普通支付期限相较统一六天读法，恰在第七日且非五六天组发生差异 | 有效工作日数1至7；短期工按其短期结束为零，其他以工资期末为零。排除离职、公职、缺席等特别规则，未定末段六日限制的范围
theorem deadlines (days elapsed : Nat) (h : 1 ≤ days ∧ days ≤ 7) :
    (elapsed ≤ ordinary days ∧ 6 < elapsed) ↔
    elapsed = 7 ∧ (days < 5 ∨ days = 7) := by
  unfold ordinary
  split <;> omega
--@ 35065 35078 | 假设服务费交雇主日与工资期末相同，普通发薪日按六或七天上界支付时，满足一般工资上界却不满足同营业日代付要求 | 仅普通工资与顾客已付代收款比较，收款日为0，实际薪资期限若更早另核
theorem distinctClocks (days : Nat) :
    ordinary days ≤ ordinary days ∧ ¬ (ordinary days ≤ 0 ∧ ordinary days ≤ ordinary days) := by
  unfold ordinary
  split <;> omega
-- https://law.justia.com/cases/massachusetts/supreme-court/volumes/489/489mass465.html
--@ 35065 35072 | 解雇日应付未付的已到期假期工资在起诉前补发，若仅看诉时欠薪会低估三倍工资损失尺度，误差恰为三倍迟付额 | 按Reuter v. City of Methuen，排除波士顿认证等例外，合同确定金额，假设胜诉；仅算三倍尺度，未决定已补发款抵扣、利息或律师费
theorem lateVacation (due dayPaid cured : Nat)
    (part : dayPaid ≤ due) (noOverpay : dayPaid+cured ≤ due) :
    3*(due-dayPaid) - 3*(due-(dayPaid+cured)) = 3*cured ∧
    (dayPaid+cured = due → 3*(due-dayPaid) = 3*cured) := by omega
--@ 35065 35444 | 同一销售提成若已确定且到期，应计入应付工资；却从州加班费率计算中排除。40小时正常加5小时加班时误计提成会把1.5倍费率对应的5小时金额提高提成的六分之一 | 提成净额为六的倍数，只比较计算基数，忽略扣减、其他排除；不推断直薪抵扣或工资总额算法
theorem commission (weekly unit : Nat) :
    let due := weekly + 6*unit
    let excludedBase := weekly
    due - excludedBase = 6*unit ∧
      3*5*due - 3*5*excludedBase = 2*45*unit := by
  dsimp
  omega

-- First eligible day under a letter permitting suit. Complaint filed on
-- day zero, before expiration, with a single toll through the letter.
def firstEligible (letter : Nat) := min 90 letter
--@ 35072 | 若投诉日至准许私诉函覆盖的时间均中止时效，则剩余时效即使不足九十日也可有可诉日。忽略中止将错误判定不存在窗口恰在剩余天数短于九十天和发函日两者 | 仅一封书面准许函，投诉日为零，剩余天数已按三年历法换算，含上界，不计另案、执法终局等路径
theorem tolled (remaining letter : Nat) :
    firstEligible letter ≤ remaining + letter ∧
    (¬ (∃ day, firstEligible letter ≤ day ∧ day ≤ remaining) ↔
      remaining < 90 ∧ remaining < letter) := by
  unfold firstEligible
  constructor
  · omega
  · constructor
    · intro h
      apply Classical.byContradiction
      intro n
      exact h ⟨min 90 letter, by omega⟩
    · rintro ⟨a,b⟩ ⟨day,x,y⟩
      omega

--@ 13861 35439 | 对机构请求应立即提供副本，若两者统一回复，员工及时而机关迟延恰在机关请求发生于个人请求后不足十营业日且回复迟于机关请求但仍在个人窗口内 | 机构在个人请求后同日或较晚请求同一可提供记录，立即按无延迟建模，个人查阅时间合理性另核
theorem copyDelay (agency reply : Nat) (h : agency ≤ reply) :
    (reply ≤ 10 ∧ reply ≠ agency) ↔ agency < 10 ∧ 1 ≤ reply-agency ∧ reply-agency ≤ 10-agency := by omega

--@ 13861 35440 | 员工总数增加一而某非英语使用者人数不变时，翻译张贴条件由真转假恰在原来占比5%且州译文可得。并不因此消除每个用人房间张贴最低工资令的单独要求 | 适用工资令、非家庭雇佣，至少一间有人工作；只比较该语言附加通知与工资令，不推定同一张海报满足两者
theorem noticeChange (speakers staff rooms posted : Nat) (available : Prop)
    (someStaff : staff > 0) (missing : posted < rooms) :
    (available ∧ 20*speakers ≥ staff ∧ ¬(available ∧ 20*speakers ≥ staff+1) ∧
       ¬rooms ≤ posted) ↔
    available ∧ staff = 20*speakers ∧ 0 < speakers := by grind


-- A payroll comparison over any number of weeks at the fixed rate above.
def totalMinutes (weeks : List Nat) := weeks.sum
def premiums (weeks : List Nat) := (weeks.map ot).sum
def payroll (weeks : List Nat) := (weeks.map gross).sum

--@ 35444 13857 13856 | 逐周计薪后汇总，任意周数总工资恰为总工时直薪加逐周超时分钟的半倍溢价 | 每分钟30美分、非豁免、周界给定、无其他报酬或扣除，不得把所有周数合成一个加班期
theorem payrollIdentity (weeks : List Nat) :
    payroll weeks = 30*totalMinutes weeks + 15*premiums weeks := by
  induction weeks with
  | nil => rfl
  | cons w ws ih =>
    simp only [payroll, totalMinutes, premiums,List.sum_cons,List.map_cons] at *
    unfold gross ot
    unfold gross ot at ih
    omega

--@ 13861 35444 13857 | 任意多周汇总工时守恒时，两份账单总额相等当且仅当各周超时分钟之和也守恒。每漏记一个净超时分钟对应15美分算术差 | 按每小时18美元，未主张总金额一致即满足各周分别足额或迟付责任，仅比较汇总金额
theorem exactAudit (original rounded : List Nat) (h : totalMinutes original = totalMinutes rounded) :
    ((payroll original = payroll rounded) ↔ (premiums original = premiums rounded)) ∧
    payroll original - payroll rounded = 15 * (premiums original - premiums rounded) := by
  rw [payrollIdentity,payrollIdentity,h]
  omega

--@ 13861 35444 | 再加上一个镜像的两周误差，四周总工时、超时分钟与工资合计可同时守恒，个别周仍有工资缺口 | 首两周末班473与487分钟，另两周末班472和488分钟分别取整为465和495；只比账单，未推定跨周抵销
theorem aggregateInsufficient :
    totalMinutes [2393,2407,2392,2408] = totalMinutes [2400,2400,2385,2415] ∧
    premiums [2393,2407,2392,2408] = premiums [2400,2400,2385,2415] ∧
    payroll [2393,2407,2392,2408] = payroll [2400,2400,2385,2415] ∧
    gross 2407 > gross 2400 := by decide



end MA.Wages38
#print axioms MA.Wages38.quarterRange
#print axioms MA.Wages38.hiddenOvertime
#print axioms MA.Wages38.maximalDifference
#print axioms MA.Wages38.ledger
#print axioms MA.Wages38.standby
#print axioms MA.Wages38.shiftCliff
#print axioms MA.Wages38.sleepRecall
#print axioms MA.Wages38.travel
#print axioms MA.Wages38.federalLink
#print axioms MA.Wages38.shiftAccounting
#print axioms MA.Wages38.tipExample
#print axioms MA.Wages38.remittance
#print axioms MA.Wages38.manager
#print axioms MA.Wages38.noticeGap
#print axioms MA.Wages38.serviceOvertime
#print axioms MA.Wages38.season
#print axioms MA.Wages38.salesScope
#print axioms MA.Wages38.misclass
#print axioms MA.Wages38.deadlines
#print axioms MA.Wages38.distinctClocks
#print axioms MA.Wages38.lateVacation
#print axioms MA.Wages38.commission
#print axioms MA.Wages38.tolled
#print axioms MA.Wages38.copyDelay
#print axioms MA.Wages38.noticeChange
#print axioms MA.Wages38.payrollIdentity
#print axioms MA.Wages38.exactAudit
#print axioms MA.Wages38.aggregateInsufficient
