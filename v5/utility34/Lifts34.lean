import Std
namespace MA.Lifts34
-- https://www.mass.gov/doc/524-cmr-chapter-1-scope-and-administration/download
-- https://www.mass.gov/doc/524-cmr-chapter-4-accident-and-injury-reporting-requirements/download
-- https://www.mass.gov/doc/524-cmr-chapter-5-elevator-contracts/download
-- https://www.mass.gov/doc/524-cmr-chapter-8-practical-tests-and-inspections/download
-- https://www.mass.gov/doc/524-cmr-chapter-9-operation-on-non-automatic-elevators/download
-- https://www.mass.gov/doc/524-cmr-chapter-10-requirements-for-permits-and-inspection-of-existing-elevators-undergoing-alterations-and-replacements/download
-- https://www.mass.gov/doc/524-cmr-chapter-11-elevators-replaced-out-of-service-or-decommissioned/download
-- https://www.mass.gov/doc/524-cmr-chapter-26-certain-elevator-equipment-used-as-motor-vehicle-parking-devices/download
-- https://www.mass.gov/doc/524-cmr-chapter-29-stage-orchestra-and-organ-console-elevators/download
-- https://www.mass.gov/doc/524-cmr-chapter-31-casket-lifts-installed-at-funeral-homes-memorial-chapels-or-preparation-rooms/download
-- https://www.mass.gov/doc/524-cmr-chapter-32-vertical-reciprocating-conveyors/download
-- https://www.mass.gov/doc/524-cmr-chapter-35-safety-code-for-elevators-and-escalators-a171-2013-and-the-massachusetts-modifications-of-that-code/download
-- https://www.mass.gov/doc/524-cmr-chapter-36-personnel-hoists-and-employee-elevators-on-construction-or-demolition-sites/download
-- https://www.mass.gov/doc/524-cmr-chapter-37-safety-requirements-for-material-hoists/download
-- https://www.mass.gov/doc/524-cmr-chapter-38-safety-standards-for-platform-lifts-and-stairway-chairlifts/download

-- Scope and document checks only. No technical authorization follows.
def emergency (mailed filed : Nat) (priorMail : Prop) := priorMail ∧ mailed ≤ filed ∧ filed ≤ 1
--% m524-53 | 524 CMR 1.08(1)–(3) | 紧急修理前已发邮件且次营业日才交申请时，允许先修与一律须事先领证的读法不可同时满足 | 按营业日编号，当日为零，假定发证不早于申请，1.08(1)指向1.09(2)的编号另核，未断言实际可施工
theorem emergencyTension :
    emergency 0 1 True ∧ ¬∃ permit : Nat, 1 ≤ permit ∧ permit ≤ 0 := by
  unfold emergency
  constructor
  · simp
  · rintro ⟨x,h,k⟩; omega
--% m524-53 | 524 CMR 1.08(2) | 将次营业日申请误当可以不事先邮件通知会遗漏一个独立条件 | 只比较已在修理日或之前发邮件与未通知，日内先后由priorMail给出
theorem mailDistinct : emergency 0 1 True ∧ ¬emergency 0 1 False := by simp [emergency]
--% m524-55 | 524 CMR 4.01(2)(b)–(c) | 若首次获知轻伤时已超过事故后48小时，立刻电话报告可走获知分支，但此后才书面报告将超出事故起算窗口 | 将discovery仅用于不安全状况，未推定事故也能按发现起算，未排除办公室代报
theorem lateDiscovery (learned : Nat) :
    (¬∃ filed ≥ learned, filed ≤ 48) ↔ 48 < learned := by
  constructor
  · intro h
    by_cases b : learned ≤ 48
    · exact False.elim (h ⟨learned,by omega,b⟩)
    · omega
  · rintro h ⟨f,_,_⟩
    omega
def complaint (board withinYear : Prop) := board ∨ withinYear
--% m524-56 | 524 CMR 5.04(1) | 把一年收件期限用于所有启动方式，仅在董事会自行启动且已过一年时排除原例外 | 按明示随时启动权限，未涉及纪律处罚期限
theorem boardInitiative (board timely : Prop) :
    (complaint board timely ∧ ¬timely) ↔ board ∧ ¬timely := by
  unfold complaint
  grind
--% m524-57 | 524 CMR 8.02(3)–(4) | 两种检查序列分别按第五与第三次加测满载，同序号首次一起触发为第十五次 | 比较正序号，不认为同一设备同时适用，也不把序号当年限，另有裁量检查
theorem inspectionOrdinal (n : Nat) (h : 0 < n) :
    (n%5 = 0 ∧ n%3 = 0 ↔ n%15 = 0) ∧
    ((n%5 = 0 ∧ n%3 = 0) → 15 ≤ n) ∧ 15%5 = 0 ∧ 15%3 = 0 := by omega
--% m524-58 | 524 CMR 9.01(1) | 若初段两日后只准一次延长，最多九日；若可接续两次七日，则十日能满足单次限制但超过一次读法 | 假设紧急、胜任、立即通知且机关因困难分别许可，不主张有权多次续期
theorem singleExtension (first : Nat) (h : first ≤ 7) :
    2 + first ≤ 9 ∧ ∃ a b : Nat, a ≤ 7 ∧ b ≤ 7 ∧ 2+a+b = 10 := by
  exact ⟨by omega,7,1,by decide⟩
def damaged (longest : Nat) := 3 < longest
--% m524-59 | 524 CMR 10.02(2)(e) | 两段由完好阶梯隔开的损坏总数超过三，但最长连续段至多三时，按总数会多触发许可要求 | 只测更换连续损坏阶梯分支，未排除其他许可或测试义务
theorem separatedSteps (a b : Nat) :
    (damaged (a+b) ∧ ¬damaged (max a b)) ↔ a+b ≥ 4 ∧ a ≤ 3 ∧ b ≤ 3 := by
  unfold damaged
  omega
--% m524-60 | 524 CMR 11.02(3) | 满一年按退役或提出偏离申请的读法，仅在未退役且已申请时与一律退役不同 | 只测期限届满的选择，申请不等于批准或复运，11.03另核
theorem varianceChoice (retired applied : Prop) :
    ((retired ∨ applied) ∧ ¬retired) ↔ applied ∧ ¬retired := by grind
def classOne (rides dolly noExitNeeded : Prop) := rides ∧ dolly ∧ noExitNeeded
def classThree (rides central auto : Prop) := ¬rides ∧ central ∧ auto
--% m524-61 | 524 CMR 26.04 | 同一停车过程里第一类与第三类不相交，但无随员且仅有中央调度仍不保证第三类 | rides仅指停车随员乘梯，类别其余用途已满足，未穷尽第二类
theorem parkingMode (ride dolly stay central auto : Prop) :
    ¬(classOne ride dolly stay ∧ classThree ride central auto) ∧
    ¬classThree False True False := by
  unfold classOne classThree
  grind
--% m524-62 | 524 CMR 29.01 | 自水平至少75度换成与竖直夹角是至多15度，若误从竖直量75度两组数值无交集 | 只比较直角内的整度量，不作工程验收
theorem referenceAxis (horizontal vertical : Nat) (h : horizontal+vertical = 90) :
    (horizontal ≥ 75 ↔ vertical ≤ 15) ∧ ¬(horizontal ≥ 75 ∧ vertical ≥ 75) := by omega
--% m524-63 | 524 CMR 31.00 | 若误用检查日代替安装日选择标准，仅在旧设备跨过2018年6月1日检查时发生分流 | 相关持牌场所，以分界日为零，旧设备仍受原安装时标准，不推免检
theorem installationDate (installed inspected : Int) (h : installed ≤ inspected) :
    ((installed ≥ 0) ≠ (inspected ≥ 0)) ↔ installed < 0 ∧ 0 ≤ inspected := by
  grind
--% m524-64 | 524 CMR 32.02(2)(a) | 若把96英寸与2440毫米分别当独立最低值，整毫米上二者只在2439毫米分流 | 仅数值对照，1英寸等于25.4毫米，未判何种单位控制，32.03(1)回指照录
theorem heightUnits (mm : Nat) : (10*mm ≥ 96*254 ∧ mm < 2440) ↔ mm = 2439 := by omega
--% m524-64 | 524 CMR 32.02(2) 与32.03(1) | 按明文排除须装背挡的情形，与改为排除贯穿实心楼层的情形，恰在两条件不同处改变分支 | 32.02(1)为假想替代指向，未改写法文，未断言免除其他围护要求
theorem internalReference (backstop through : Prop) :
    ((¬backstop ∧ through) ∨ (¬through ∧ backstop)) ↔ ¬(backstop ↔ through) := by grind
--% m524-65 | 524 CMR 35.00 §5.10 (5) | 临时使用证的九十日若误从指定变更提交日起算，提前失效区间等于检查等待期 | 假设检查通过当日发证，按整数日，另有检查前不超三十日及人员要求
theorem certificateStart (lag day : Nat) (h : lag ≤ day) :
    (day-lag ≤ 90 ∧ ¬day ≤ 90) ↔ 0 < day-90 ∧ day-90 ≤ lag := by omega
--% m524-66 | 524 CMR 36.00 §17.6.5 | 0.25米每秒与50英尺每分钟两种上限在整毫米每秒下相差251至254这四个值 | 只比较表列单位，按每英尺304.8毫米，未决定主单位，未涉及实际操作
theorem speedUnits (mmps : Nat) :
    (60*10*mmps ≤ 50*3048 ∧ ¬mmps ≤ 250) ↔ 251 ≤ mmps ∧ mmps ≤ 254 := by omega
--% m524-67 | 524 CMR 37.00 §§4.3、4.7 | 首次与加高后检查若只对首次落实检查员在场，会恰好漏掉未见证的加高检查 | 假设两检查均发生，限在场条件，不推两次内容相同，外部标准另核
theorem bothWitnesses (first raised : Prop) :
    (first ∧ ¬(first ∧ raised)) ↔ first ∧ ¬raised := by grind
--% m524-68 | 524 CMR 38.00 §§1.1.1、7 | 仅靠已满足521条文不能推出受本会管辖，住宅斜行楼梯升降机的明示排除仍可存在 | 限住宅内设置安装的斜行设备，适用标准的必要条件与电梯定义分开，未判其他义务
theorem jurisdiction (accessible residentialIncline : Prop) :
    (accessible ∧ ¬(accessible ∧ ¬residentialIncline)) ↔
    accessible ∧ residentialIncline := by grind

end MA.Lifts34
#print axioms MA.Lifts34.emergencyTension
#print axioms MA.Lifts34.mailDistinct
#print axioms MA.Lifts34.lateDiscovery
#print axioms MA.Lifts34.boardInitiative
#print axioms MA.Lifts34.inspectionOrdinal
#print axioms MA.Lifts34.singleExtension
#print axioms MA.Lifts34.separatedSteps
#print axioms MA.Lifts34.varianceChoice
#print axioms MA.Lifts34.parkingMode
#print axioms MA.Lifts34.referenceAxis
#print axioms MA.Lifts34.installationDate
#print axioms MA.Lifts34.heightUnits
#print axioms MA.Lifts34.internalReference
#print axioms MA.Lifts34.certificateStart
#print axioms MA.Lifts34.speedUnits
#print axioms MA.Lifts34.bothWitnesses
#print axioms MA.Lifts34.jurisdiction
