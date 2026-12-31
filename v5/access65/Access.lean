import Std
namespace MA.Access65.Access
-- https://www.mass.gov/regulations/105-CMR-15300-licensure-procedure-and-suitability-requirements-for-long-term-care-facilities
-- https://www.mass.gov/regulations/130-CMR-403000-home-health-agency
-- https://www.mass.gov/regulations/130-CMR-404000-adult-day-health-services
-- https://www.mass.gov/regulations/130-CMR-405000-community-health-center-services
-- https://www.mass.gov/regulations/130-CMR-406000-pharmacy-services
-- https://www.mass.gov/regulations/130-CMR-407000-transportation-services
-- https://www.mass.gov/regulations/130-CMR-409000-durable-medical-equipment-services
-- https://www.mass.gov/regulations/130-CMR-410000-outpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-414000-independent-nursing-services
-- https://www.mass.gov/regulations/130-CMR-415000-acute-inpatient-hospital-services
-- https://www.mass.gov/regulations/130-CMR-420000-dental-services
-- https://www.mass.gov/regulations/130-CMR-421000-family-planning-agency-services
-- https://www.mass.gov/regulations/130-CMR-423000-freestanding-ambulatory-surgical-centers
-- https://www.mass.gov/regulations/130-CMR-424000-podiatrist-services
-- https://www.mass.gov/regulations/130-CMR-426000-audiologist-services
-- https://www.mass.gov/regulations/130-CMR-427000-oxygen-and-respiratory-therapy-equipment
-- https://www.mass.gov/regulations/130-CMR-428000-prosthetics-services
-- https://www.mass.gov/regulations/130-CMR-431000-independent-diagnostic-testing-facility-services
-- https://www.mass.gov/regulations/130-CMR-432000-therapist-services
-- https://www.mass.gov/regulations/130-CMR-436000-radiation-oncology-treatment-centers
-- https://www.mass.gov/regulations/130-CMR-438000-continuous-skilled-nursing-agency-services
-- https://www.mass.gov/regulations/130-CMR-441000-chiropractor-services
-- https://www.mass.gov/regulations/130-CMR-442000-orthotics-services
-- https://www.mass.gov/regulations/130-CMR-457000-freestanding-birth-center-services
-- https://www.mass.gov/regulations/130-CMR-458000-homeless-medical-respite-services

-- 先把通常的时间数据固定在同一日轴上。另章610与法典在说明中对读，不重复申报。
def hearingVector (modification delivery received : Nat) :=
  (decide (received ≤ modification + 60),
   decide (received ≤ modification + 30),
   decide (received ≤ delivery + 30),
   decide (received ≤ delivery + 60))

--@ 6863 7343 6605 | 授权变更后三个服务章与听证通则的四种文义门槛，在第34、42、62日分别给出不同组合 | 同一事实分别置于独立、机构及家庭医疗路径，授权变更日零且已证第七日收到，书面听证申请按到达日，不是断言三种机构同时提供同一服务。无另定或休厅顺延
theorem hearingContrasts :
    hearingVector 0 7 30 = (true,true,true,true) ∧
    hearingVector 0 7 34 = (true,false,true,true) ∧
    hearingVector 0 7 42 = (true,false,false,true) ∧
    hearingVector 0 7 62 = (false,false,false,true) ∧
    hearingVector 0 7 68 = (false,false,false,false) := by decide

--@ 6863 7343 | 联合护理两份同时变更决定，独立与机构的文义合期判断分歧恰在第30日之后至第60日；改成终止授权则不出现此分歧 | 同日改核各自份额，独立护士无特别决定，听证机构收书面，以决定日计，不裁断通则或上位法的范围，末日开厅
theorem modificationWindow (decision arrival : Nat) (stop : Bool) :
    ((arrival ≤ decision + if stop then 30 else 60) ∧ ¬ arrival ≤ decision + 30) ↔
    stop = false ∧ decision + 30 < arrival ∧ arrival ≤ decision + 60 := by
  cases stop <;> simp <;> omega

--@ 6605 6863 | 以收件起三十日与自变更起六十日比较，延迟送达三十日才会使两个门槛在全部时点相同 | 非终止，普通书面申请，两类服务分案，日期序号，未计休厅或另定，比较门槛函数而非真实受理决定
theorem deliveryNeutral (action notice : Nat) :
    (∀ arrival : Nat, arrival ≤ notice + 30 ↔ arrival ≤ action + 60) ↔
      notice = action + 30 := by
  constructor
  · intro h
    have left := h (notice + 30)
    have right := h (action + 60)
    omega
  · intro h arrival
    omega

--@ 6863 7343 6605 | 同一变更事件假定三种专业期限分别与法定收件三十日求交，三门同时通过由机构决定日三十日控制 | 收到不早于作出，非另定，末日均开门，仅作保守交集试验，未认定交集为适法解释
theorem conservativeFilter (decision served received : Nat) (proper : decision ≤ served) :
    ((received ≤ decision + 60 ∧ received ≤ served + 30) ∧
     (received ≤ decision + 30 ∧ received ≤ served + 30) ∧
     received ≤ served + 30) ↔ received ≤ decision + 30 := by omega

-- 同一成员的一周预授权可按供应者分份。x,y是拟授权量而非已提供量或其可报账费用。
def jointlyWithin (cap x y : Nat) := x + y ≤ cap
def singlyWithin (cap x y : Nat) := x ≤ cap ∧ y ≤ cap

--@ 6862 7342 | 同一成员同一周两服务者各自的可授权小时投影完全不变，合计门槛恰排除两者单独合格而和超总额的组合 | 各有指定份额，零表示不选该方，无前周余额、临时增加、跨周或第三方；只测份额上限而非获批权
theorem jointlyLimited (cap a b : Nat) :
    ((∃ y, jointlyWithin cap a y) ↔ ∃ y, singlyWithin cap a y) ∧
    ((∃ x, jointlyWithin cap x b) ↔ ∃ x, singlyWithin cap x b) ∧
    (singlyWithin cap a b ∧ ¬ jointlyWithin cap a b ↔
      a ≤ cap ∧ b ≤ cap ∧ cap < a + b) := by
  unfold jointlyWithin singlyWithin
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,by omega⟩
  all_goals
    rintro ⟨z,h⟩
    exact ⟨0,by omega⟩

--@ 6862 7342 | 两位供应者各有不超过成员总额的可用上限时，合计约束对全部候选完全冗余当且仅当二者上限之和未超额 | 仅按共同预授权，总额已核定，两区间自零起且独立，每一次选择均由申请成员自行指定，忽略未用时数等其他规则
theorem coVendorNeutrality (cap left right : Nat) (hl : left ≤ cap) (hr : right ≤ cap) :
    (∀ a b, a ≤ left → b ≤ right → (singlyWithin cap a b ↔ jointlyWithin cap a b)) ↔
      left + right ≤ cap := by
  unfold jointlyWithin singlyWithin
  constructor
  · intro h
    exact (h left right (Nat.le_refl _) (Nat.le_refl _)).mp ⟨hl,hr⟩
  · intro h a b ha hb
    omega

--@ 6862 7342 | 仅在给定当期余额足以吸收超额时，把可用余额算成可追加份额与严格核新授权会不同；不重算已核份额时两者可并存 | 独立条第F项转H，机构第J项未同列，但第E项另转F。按一名成员同一现行期间、同类服务，余额只用一次且已可用，非主张跨供应者转让或追加授权权利
theorem unusedBalance (weekly bank assigned scheduled : Nat) :
    ((assigned ≤ weekly + bank ∧ ¬ assigned ≤ weekly) ↔
      weekly < assigned ∧ assigned - weekly ≤ bank) ∧
    ((assigned ≤ weekly ∧ weekly < scheduled ∧ scheduled ≤ assigned + bank) ↔
      assigned ≤ weekly ∧ weekly < scheduled ∧ scheduled - assigned ≤ bank) := by omega

-- 限签字已经发生且晚于服务及申报的分支，d 从申报次日数起。
def planIN (order : Bool) (d : Nat) := order = true ∨ d ≤ 60
def planCSN (order : Bool) (d : Nat) := order = true ∧ d ≤ 90
def planHome (order : Bool) (d : Nat) := order = true ∧ d ≤ 45

--@ 6861 | 仅把独立护士口头医嘱分支中的或替为且，漏掉的恰是两类单支，其他独立前提不通过时不改变合取结果 | 已过照护期首日，有适格专业人事后签字且在申报后，日期为申报后天数，order专指服务前已有规定的口头医嘱记录；首句等其他障碍外置
theorem orderXor (order other : Bool) (delay : Nat) :
    ((other = true ∧ planIN order delay) ∧ ¬ (other = true ∧ order = true ∧ delay ≤ 60)) ↔
      other = true ∧ ((order = true ∧ 60 < delay) ∨ (order = false ∧ delay ≤ 60)) := by
  cases other <;> cases order <;> simp [planIN]

--@ 6861 7347 6613 | 申报后签字路径上，家庭医疗蕴含机构护理、机构护理又蕴含独立护士的本款条件；反向两个差集精确分解 | 限各制度第D款第1项，首句与其他记录要求、口头医嘱合法性及支付资格另核；无其他保险，非三类服务相互替代
theorem orderComparison (order : Bool) (delay : Nat) :
    (planHome order delay → planCSN order delay) ∧
    (planCSN order delay → planIN order delay) ∧
    ((planCSN order delay ∧ ¬ planHome order delay) ↔
      order = true ∧ 45 < delay ∧ delay ≤ 90) ∧
    ((planIN order delay ∧ ¬ planCSN order delay) ↔
      (order = false ∧ delay ≤ 60) ∨ (order = true ∧ 90 < delay)) := by
  cases order <;> simp [planHome,planIN,planCSN] <;> omega

--@ 6861 7347 6613 | 原规则、故设的同窗且、机构和家庭医疗四列有两种单支实验及双阳双阴对照，同是且仍可因时限有差异 | 只动第D款算符或取其他两章原文。数字按申报后签字日计，否定记录不等同从未获合法指示，未断言其他条件全部具备
theorem orderExamples :
  let f := fun (order : Bool) (d : Nat) =>
    (order || decide (d ≤ 60),order && decide (d ≤ 60),
     order && decide (d ≤ 90),order && decide (d ≤ 45))
  f false 60 = (true,false,false,false) ∧ f true 61 = (true,false,true,false) ∧
  f true 45 = (true,true,true,true) ∧ f false 61 = (false,false,false,false) ∧
  f true 46 = (true,true,true,false) ∧ f true 91 = (true,false,false,false) := by decide

--@ 6861 6856 6866 | 假定另有适用规则独立要求先签，局部或改且在最终合取上必冗余；单看本项也不能补齐医嘱与服务记录 | 先签要求是否因第D款退让仅作解释开关，限服务后申报后签；完整记录和有效现行医嘱均为实质外部判断。结论只针对列示必要条件
theorem strictSignature (strict current complete order : Bool) (delay : Nat) :
    (((strict = false ∧ current = true ∧ complete = true ∧ planIN order delay) ↔
     (strict = false ∧ current = true ∧ complete = true ∧ order = true ∧ delay ≤ 60))) ↔
     strict = true ∨ current = false ∨ complete = false ∨ (order = true ↔ delay ≤ 60) := by
  cases strict <;> cases current <;> cases complete <;> cases order <;> simp [planIN]

--@ 6857 6862 6858 | 临床入口需连续超过两小时，但经授权后可以短排班，一百二十分钟本身不跨过临床门槛 | 独立护士，已核专业必要、居所与其他门槛，排在原批准时数内，不把短班本身推成需要长班
theorem shortShift :
  let f := fun (need scheduled : Nat) (authorized direct : Bool) =>
    let clinical := decide (need > 120) && authorized
    (clinical,clinical && !direct && decide (scheduled < 120))
  f 120 90 true false = (false,false) ∧ f 121 90 true false = (true,true) ∧
  f 180 70 true true = (true,false) ∧ f 150 112 false false = (false,false) := by decide

--@ 6853 6859 7336 7350 | 分户楼只同街址不够；两三名须同户同时、适宜且逐人授权，四名不合。独立护士另核人数修饰码 | 两制度分别均已作临床认定和适宜性判定；同楼、非团体住所，不分户住宅则同一独户；不含复杂照护助理
theorem sharedNurse :
  let f := fun (members : Nat) (divided oneUnit simultaneous suitable allAuthorized : Bool) (modifierCount : Nat) =>
    let eligible := decide (2 ≤ members ∧ members ≤ 3) &&
      (!divided || oneUnit) && simultaneous && suitable && allAuthorized
    (eligible, eligible && decide (modifierCount = members))
  f 2 true false true true true 2 = (false,false) ∧
  f 3 false false true true true 2 = (true,false) ∧ f 3 true true true true true 3 = (true,true) ∧
  f 4 true true true true true 4 = (false,false) ∧ f 2 true true true true false 2 = (false,false) ∧
  f 2 false false false true true 2 = (false,false) := by decide

--@ 6858 6865 6853 | 每名成员日历周均未逾四十小时可合计逾六十，且连续七日上限可在两个日历周都合规时独立排除 | 固定独立护士，一日一班、每天至多十小时、无重叠。跨周例为周三至次周二，各自然周其余天无服务，周日零时切换
theorem rollingLimit :
  let f := fun (first second : Nat) (differentWeek : Bool) =>
    let combined := first + second
    (decide (first ≤ 40 ∧ second ≤ 40),
     (if differentWeek then decide (max first second ≤ 60) else decide (combined ≤ 60)),
     decide (combined ≤ 60))
  f 40 30 true = (true,true,false) ∧ f 30 30 true = (true,true,true) ∧
  f 35 35 false = (true,false,false) ∧ f 40 20 false = (true,true,true) := by decide

--@ 6858 6865 | 同一护士服务多成员，周合计超四十不够，拿服务总量替代单一成员量误计加班的范围可精确表示 | 同一日历周两个成员工时不重叠，已申请并获限内加班授权，连续七日含合计与二十四小时限制均合规，比较是否有任何一人过线
theorem overtimeError (one two : Nat) (_bounded : one + two ≤ 60) :
    (one + two > 40 ∧ ¬ (one > 40 ∨ two > 40)) ↔
      max one two ≤ 40 ∧ 40 < one + two := by omega

--@ 6596 6852 7335 | 家庭医疗兼做持续护理须同时满足两章，机构助理与持续护理同走438章，独立签约的护理走414章，通则不被替代 | 已满足各机构注册条件，角色分案，不能兼任的情形不作排班推断，450章三路均另适用
theorem roleScope :
  let f := fun (home csn cca independent ch403 ch438 ch414 general : Bool) =>
    general && (!home || ch403) && (!(csn || cca) || ch438) && (!independent || ch414)
  f true false false false true false false true = true ∧
  f true true false false true false true true = false ∧
  f true true false false false true false true = false ∧
  f false false true false false true false true = true ∧
  f false true true false false true false false = false ∧
  f false false false true true true false true = false ∧
  f false false false true false false true true = true := by decide

--@ 6598 6854 7337 6604 6862 7342 | 三路预授权均不免会员保障类型或其他保险先行条件，兼有两项批准也不跨类型补缺 | 同一人三项独立服务，均已跨入预授权阶段，固定需先取他保且临床必要；资格以相应覆盖类型所含服务另给，排急援项目
theorem stillEligible :
  let f := fun (base ha ina ca home independent agency insurer : Bool) =>
    (base && ha && home && insurer,base && ina && independent && insurer,base && ca && agency && insurer)
  f true true true true true false true true = (true,false,true) ∧
  f true true true true false true true true = (false,true,true) ∧
  f true true true true true true true false = (false,false,false) ∧
  f false true true true true true true true = (false,false,false) ∧
  f true true true false true true true true = (true,true,false) := by decide

--@ 6864 7344 6607 6606 | 儿童筛查治疗支付条款为必要服务加事先授权；家庭物理治疗和机构持续护理各须对应授权 | 会员合格，范围内服务。414.415原文也写机构服务，只把其同文条件并入机构项，不将其当成独立护士单独报账依据
theorem epsdt :
  let f := fun (therapy care physicalPA nursingPA : Bool) =>
    (therapy && physicalPA,care && nursingPA,(therapy && physicalPA) || (care && nursingPA))
  f true true true false = (true,false,true) ∧ f true true false true = (false,true,true) ∧
  f false true true false = (false,false,false) ∧ f true true true true = (true,true,true) := by decide

--@ 6599 7338 6596 | 马萨诸塞州家庭医疗机构兼办持续护理时，单凭家居照护认可不能替代医疗保险认证，反之认可分支有多条 | 仅核认证和事先供应者号，医疗保险认证指州卫生厅路径，另两种认可均满足相应条件，普通独立持续护理机构另列
theorem participation :
  let f := fun (medicare accredited homeCare numbered : Bool) =>
    let h := medicare && numbered
    let s := (medicare || accredited || homeCare) && numbered
    (h,s,h && s)
  f false false true true = (false,true,false) ∧ f false true false true = (false,true,false) ∧
  f true false false false = (false,false,false) ∧ f true false false true = (true,true,true) := by decide

--@ 6599 7338 | 两类机构普通资料变动须十四日内书面报，持续护理业务变更则有提前六十日及多收件人特则 | 普通变更固定地址，特别变更固定不再提供某服务，甲乙两案的事后日数与提前日数独立，末日工作日
theorem changeNotice :
  let f := fun (after before : Nat) (program designee members : Bool) =>
    (program && decide (after ≤ 14),program && designee && members && decide (before ≥ 60))
  f 14 59 true true true = (true,false) ∧ f 15 60 true true true = (false,true) ∧
  f 14 60 true true false = (true,false) ∧ f 13 61 true true true = (true,true) := by decide

--@ 6612 7346 6599 7338 | 两机构按月平均成本验准备金，授信须有批准证明，五月底声明不得代替持续护理二月底人员报告 | 以2026年非闰年有效月日为输入，已交注册声明，例示未来最低可用额，资金无重复计算，人员报告签署已足
theorem soundness :
  let f := fun (cash line cost may staff : Nat) (evidence : Bool) =>
    (decide (cash + (if evidence then line else 0) ≥ cost ∧ may ≤ 531),decide (staff ≤ 228))
  f 18 7 25 531 301 true = (true,false) ∧ f 18 7 25 531 228 false = (false,true) ∧
  f 25 0 25 601 227 false = (false,true) ∧ f 26 1 25 530 228 true = (true,true) := by decide

--@ 6601 7339 6602 7340 | 外包非参保方须书面承诺民权法第六编及有关要求；外包不移走主机构申报和定期复核职责，指定复核小组只在家庭医疗条款明写 | 已满足外包适用范围、合同服务及财务记载和其他内容，指定小组不是本机构人员，分别查明文要求，不推参与方可不守民权法
theorem contracted :
  let f := fun (participates titleSix bills staff group : Bool) =>
    (participates || titleSix,bills && (staff || group),bills && staff)
  f false false true true false = (false,true,true) ∧ f false true true false true = (true,true,false) ∧
  f true false false true true = (true,false,false) ∧ f true false true true false = (true,true,true) := by decide

--@ 6860 7345 | 超两小时访视尚在可能阶段与已经认定分别进入两种自动指派文字，面访认定复杂照护后才有长期服务需求评估 | 限两条第A项的正面触发，可能与已确认分别给定，面访已完成，不推消极授权
theorem assignedManager :
  let f := fun (minutes : Nat) (possible determined complex : Bool) =>
    (determined && decide (minutes > 120),possible && decide (minutes > 120),complex)
  f 121 true false false = (false,true,false) ∧ f 120 true true false = (false,false,false) ∧
  f 123 true true true = (true,true,true) ∧ f 150 true true false = (true,true,false) := by decide

--@ 6868 7349 6615 | 会员请求结束服务在家庭医疗为应当、两类持续护理为可以；后两者重度妨碍安全时提前十四日可因已记录重大危险缩短，但歧视禁令仍在 | 首列为按请求的资格编码，二为应当一为可；余列独立测试因故结束持续护理服务，已尽其他通知、解决、记录及转介，未推安全例外当然豁免这些步骤
theorem discharge :
  let f := fun (request hazardCare seriousDocumented discrimination : Bool) (lead : Nat) =>
    let early := hazardCare && (seriousDocumented || decide (lead ≥ 14)) && !discrimination
    (if request then 2 else 0,if request then 1 else 0,early)
  f true false false false 0 = (2,1,false) ∧ f false true false false 13 = (0,0,false) ∧
  f false true false false 14 = (0,0,true) ∧ f false true true false 0 = (0,0,true) ∧
  f false true true true 0 = (0,0,false) := by decide

--@ 6869 7352 6619 | 医师所令可支付服务遭拒，独立护士条无同样缺员例外，持续机构缺可用护士、家庭机构合理缺员或不能合理招揽各有区别 | 已拒服务且不涉及会员主动离开，给定人员事实，限各A款制裁事由，非裁决制裁或第B款付款裁断后义务
theorem refuseServices :
  let f := fun (refused payable noNurse noStaff noRecruit : Bool) =>
    let action := refused && payable
    (action,action && !noNurse,action && !(noStaff || noRecruit))
  f true true true false false = (true,false,true) ∧ f true true false false true = (true,true,false) ∧
  f true true true true true = (true,false,false) ∧ f false true false false false = (false,false,false) := by decide

--@ 6620 6870 7353 | 明知按人头参保并劝退转按次收费，家庭医疗还明示为留聘本方的目的；回扣与欺骗宣传另可独立成立 | 固定诱导行为具合理预期效果，分别对读A款和共同禁项，非判定其他禁令放行，回扣限转介第三方费用
theorem steering :
  let f := fun (knows purpose retain finder deceptive : Bool) =>
    let common := finder || deceptive
    (common || (knows && purpose && retain),common || (knows && purpose))
  f true true false false false = (false,true) ∧ f true true true false false = (true,true) ∧
  f false true true false false = (false,false) ∧ f false false false true false = (true,true) ∧
  f false false false false true = (true,true) := by decide

--@ 6871 7354 7338 | 州外服务均核现行事先授权，独立或机构护士还须目的州执照，机构助理不被此护士分项直接覆盖；州外机构本州参保另核 | 只看临时出州当前所在州，区分州内注册机构与州外供应机构，其他州执照义务及第450.109条另核，非跨州执业建议
theorem outOfState :
  let f := fun (pa license outside enrolled : Bool) =>
    let organization := pa && (!outside || enrolled)
    (pa && license,organization && license,organization)
  f true false false false = (false,false,true) ∧ f true true true false = (true,false,false) ∧
  f false true true true = (false,false,false) ∧ f true true true true = (true,true,true) := by decide

--@ 6618 6867 7351 | 家庭按350章、两类持续护理按361章收足，独立护士另开相关行政费用也破坏全额结清 | 均已按有效费率全数支付，已经适用各自专业章及450章，本项只查费率路径和额外账单，不反推其他机构可另收费
theorem bundledAdmin :
  let f := fun (chapter : Nat) (extra admin : Bool) =>
    (decide (chapter = 350) && !extra,decide (chapter = 361) && !extra,
     decide (chapter = 361) && !extra && !admin)
  f 350 false false = (true,false,false) ∧ f 361 false true = (false,true,false) ∧
  f 361 false false = (false,true,true) ∧ f 361 true false = (false,false,false) := by decide

--@ 6614 7348 | 质控数据的必要与被要求两种触发可分离；营业场所受访、利用审查和机构医疗必要审查时限分别有效 | 正式进入两章各自质控程序，均已要求访问与两项审查，后两项按指定期限；首两栏只检A项数据及访问，不否定其他文件义务
theorem inspection :
  let f := fun (needed asked data access : Bool) (util medical : Nat) =>
    ((!needed || data) && access, (!asked || data) && access,
     decide (util ≤ 10),decide (util ≤ 10 ∧ medical ≤ 5))
  f true false false true 10 6 = (false,true,true,false) ∧
  f false true false true 11 5 = (true,false,false,false) ∧
  f true true true false 10 5 = (false,false,true,true) := by decide

--@ 6603 6616 6608 | 非机构庇护住所可以过地点关，认证者受聘或有合同则不过；首次评估订单不自动支持后续护理且持续临床资格另核 | 已有独立的首次评估指令、成员受照护、无先前评估、适格职类、专业需求及其他文件均足；对照机构为医院。只检列项
theorem shelterCare :
  let f := fun (shelter staff retained continuing prescribed inPlan : Bool) =>
    let base := shelter && !staff && !retained
    (base, base && continuing && prescribed && inPlan)
  f true false false false true true = (true,false) ∧
  f true false false true false true = (true,false) ∧
  f true false false true true false = (true,false) ∧
  f true false false true true true = (true,true) ∧
  f false false false true true true = (false,false) ∧
  f true false true true true true = (false,false) ∧
  f true true false true true true = (false,false) := by decide

--@ 6608 6597 6604 | 间歇专业访视通常不足两小时不等于硬上限；合并核三十次时，超次未获授权不能靠专业人员身份补救 | 持证护士提供有特定目标且耗时恰属必要的访视，固定可按间歇访视处理，人员取注册护士或受监管的执业护士。次数含本次和给药类，按年，非按人头参保
theorem targetedVisits :
  let f := fun (minutes count : Nat) (registered supervised pa : Bool) =>
    (decide (minutes < 120), (registered || supervised) && (decide (count ≤ 30) || pa))
  f 120 30 false true false = (false,true) ∧ f 119 31 true false false = (true,false) ∧
  f 119 31 false true true = (true,true) ∧ f 90 18 false false true = (true,false) := by decide

--@ 6609 6604 | 直接支持治疗或全程协助两项日常活动可各过一个入口，家务为主不合；纯日常协助另核六十日评估和二百四十单位 | 每项均必要，固定监督、适格培训、照护计划和其他程序，非按人头，非不可预测等候监视；评估按距上次整日
theorem dailyNeeds :
  let f := fun (support full chores : Bool) (tasks elapsed units : Nat) (approved : Bool) =>
    !chores && (support || (full && decide (tasks ≥ 2 ∧ elapsed ≤ 60))) &&
      (decide (units ≤ 240) || approved)
  f true false false 0 70 240 false = true ∧ f false true false 2 60 240 false = true ∧
  f false true false 2 61 240 false = false ∧ f false true false 1 20 10 true = false ∧
  f false true true 2 20 10 true = false ∧ f true false false 0 0 241 false = false := by decide

--@ 6604 6610 6616 | 三类治疗分计二十、二十、三十五次，含评估；兼助理时任一路越限就要合并申请 | 年内已含初评各一次的场景，其他临床条件已足，每项均与助理同需，非按人头、非另有必要授权，第四列是助理单位
theorem combinedForm :
  let f := fun (pt ot speech aide : Nat) (joint : Bool) =>
    let limit := decide (pt + 1 > 20 ∨ ot + 1 > 20 ∨ speech + 1 > 35 ∨ aide > 240)
    (limit,!limit || joint)
  f 19 19 34 240 false = (false,true) ∧ f 20 10 34 240 false = (true,false) ∧
  f 2 20 12 100 true = (true,true) ∧ f 2 2 35 80 false = (true,false) ∧
  f 2 2 2 241 false = (true,false) := by decide

--@ 6617 6604 | 全周每日服务和非每日服务的时量门槛不同，九十日特例可补通常的六十日门槛；超限例外不免预授权 | 临时全周排班取每天护士与助理合计最大时数，非每日取全周总数。罕见情形已独立认定、例外取已符合持续护理，未计其他替代事由
theorem intermittent :
  let f := fun (daily : Bool) (hours days gap : Nat) (rare csn required pa : Bool) =>
    let part := if daily then decide (hours ≤ 8 ∧ days ≤ 30) else decide (hours ≤ 35)
    (csn || (part && (decide (gap ≤ 60) || rare))) && (!required || pa)
  f true 8 30 60 false false false false = true ∧
  f true 8 31 60 false false true true = false ∧
  f false 35 60 90 true false false false = true ∧
  f false 35 60 90 false false false false = false ∧
  f false 36 60 60 false true true false = false ∧
  f false 36 60 60 false true true true = true := by decide

--@ 6611 | 处方向参保销售者提交和适合的销售者直接供应并申报须同时满足；转向供应者也不替代开单 | 限医疗用品，第一栏只检家庭医疗机构提交对象，后检全部列示交易条件，其他器具另核
theorem supplyVendor :
  let f := fun (participant ordered appropriate provides claims : Bool) =>
    (participant,participant && ordered && appropriate && provides && claims)
  f true false true true true = (true,false) ∧ f true true true true false = (true,false) ∧
  f true true true true true = (true,true) ∧ f false true true true true = (false,false) := by decide

--@ 6621 6624 6627 6629 | 成人日间照护参加阶段须执照、合同、批准全套资料及接受定检等，运营中受访和提供必要数据与私人承运合同、搬迁前通知独立 | 共同的404章其他项、培训与行政章另核，已要求访问，资料必要，运输报告已交；定检约定不排除突击复查
theorem adhReview :
  let f := fun (licensed contract approval inspect general data visit privateCarrier copy moves notice : Bool) =>
    (licensed && contract && approval && inspect && general,
     data && visit, (!privateCarrier || copy) && (!moves || notice))
  f true true true true true false true true true false false = (true,false,true) ∧
  f true true false true true true true true false false false = (false,true,false) ∧
  f true true true true false true true false false true false = (false,true,false) ∧
  f true true true true true true true true true true true = (true,true,true) := by decide

--@ 6622 6625 6626 6631 | 九十日中断或请求改费级触发重大变化推定；已获批者仍须实际满足至少一个合格需要才能按基础费级过关 | 原期内非周年、未被推翻，无其他已确认重大变化，固定处方与基础病况、护士评估、合宜性和财务资格，已实际出席且无更高级要求
theorem adhChange :
  let f := fun (gap : Nat) (change reevaluated reapproved skilled wholeAssistance met : Bool) =>
    let again := decide (90 ≤ gap) || change
    (again, (skilled || wholeAssistance) && (!again || (reevaluated && reapproved)) && met)
  f 89 false false false true false true = (false,true) ∧
  f 90 false true false true false true = (true,false) ∧
  f 30 true true true false true true = (true,true) ∧
  f 30 false true true true true false = (false,false) ∧
  f 12 false true true false false false = (false,false) := by decide

--@ 6630 6632 6627 | 临时庇护所到场所的委外交通也须入组协议记录，交承运合同不替代出席申报；机构住民的入出日例外也不消除同段重复 | 固定私人承运、车辆驾驶合规、授权齐，按一段已到场服务审查，第一列是服务排除筛子，第二列仅审交通自身列示条件
theorem shelterTrip :
  let f := fun (institution edge duplicate plan contractCopy attendanceClaim : Bool) =>
    ((!institution || edge) && !duplicate,plan && contractCopy && attendanceClaim)
  f true true false true true false = (true,false) ∧
  f true true true true true true = (false,true) ∧
  f false false false false true true = (true,false) ∧
  f true false false true false false = (false,false) := by decide

--@ 6622 6633 | 社区伙伴依合同中立导航不落入营销定义，向照护人当面利诱不须先成立营销，独立转介费亦不依该分类 | 针对同一对象的各行为分开供值，营销须供应者或代理合理能被理解为影响选择；利诱限为留聘本机构，未比较普通福利
theorem inducement :
  let f := fun (message navigation deceptive gift referral : Bool) =>
    let marketing := message && !navigation
    (marketing, (marketing && deceptive) || gift || referral)
  f true true false false false = (false,false) ∧
  f true false true false false = (true,true) ∧
  f false false false true false = (false,true) ∧
  f false false false false true = (false,true) ∧
  f true false false false false = (true,false) := by decide

--@ 6702 6706 6707 6708 | 申请车辆和号齐不免医疗保险覆盖业务参保，州外另有本州牌照；选择合同下终止须提前三十日书面且既往给付不受终止影响 | 州内外分案，450章及407其他资格给定，终止已决定且选择合同有效，最后一列只检服务日期早于生效
theorem fleetContract :
  let f := fun (other covered enrolled outside licensed written : Bool) (ahead service effective : Nat) =>
    (other && (!covered || enrolled) && (!outside || licensed),written && decide (ahead ≥ 30),
     decide (service < effective))
  f true true false false false true 30 29 30 = (false,true,true) ∧
  f true false false true false true 29 30 30 = (false,false,false) ∧
  f true false false true true false 60 24 30 = (true,false,true) ∧
  f false true true false false true 31 31 30 = (false,true,false) := by decide

--@ 6704 6705 6710 | 儿童筛查交通服务排限条款仍需事先授权，公共交通的一般授权排除不宜径代此项 | 左列407.421(A)通常公共交通分类，右列仅测407.404明文的超出服务限制支付路径；资格含保障类型，非断言普通公交必须获批
theorem transportScope :
  let f := fun (bus authorization eligible epsdt necessary prior : Bool) =>
    (bus || authorization,eligible && epsdt && necessary && prior)
  f true false true true true false = (true,false) ∧
  f true false true true true true = (true,true) ∧
  f false true true false true true = (true,false) ∧
  f false true false true true true = (true,false) := by decide

--@ 6703 6710 6711 6712 | 地区当局普通固定线和同一当局选择合同运输分属不同路径，前者报销急需时须写时刻、收据可得时才要求提交；后者要获批申请 | 限普通按次、州内当地，行程已完，已达金额且合期，医事凭据日期和地址等均足，非特别直接报销，承包路线固定属经纪
theorem transitDocuments :
  let f := fun (selective urgent time available receipt ptOne : Bool) =>
    (!selective && (!urgent || time) && (!available || receipt),selective && ptOne)
  f false true false true true true = (false,false) ∧
  f false false false true false false = (false,false) ∧
  f false true true false false false = (true,false) ∧
  f true true true true true true = (false,true) ∧ f true true true true true false = (false,false) := by decide

--@ 6711 | 总额达到五元而同日费用没有超过五元，恰在五百美分；把严格起点改成达到，九十日过后才会新增超期判断 | 全部费用同一日、同一请求，以分和经过整日计，仅测文内是否给出超期依据，不将无明示起点视为准付
theorem transitGap (cents elapsed : Nat) :
  ((500 ≤ cents ∧ ¬ (500 < cents)) ↔ cents = 500) ∧
  ((500 ≤ cents ∧ 90 < elapsed ∧ ¬ (500 < cents ∧ 90 < elapsed)) ↔
    cents = 500 ∧ elapsed > 90) := by omega

--@ 6711 | 两日累计超五元与逐日超五元只在两日均不超而总额超时就起点存在性产生差异 | 两个不同日，费用非负，累计读取只是假设。两次各三元是见证
theorem transitClock (first second : Nat) :
  ((first + second > 500 ∧ ¬ (first > 500 ∨ second > 500)) ↔
   first ≤ 500 ∧ second ≤ 500 ∧ 500 < first + second) ∧
  ((first > 500 ∨ second > 500) → 500 < first + second) ∧
  (300 + 300 > 500 ∧ ¬ (300 > 500 ∨ 300 > 500)) := by omega

--@ 6713 6712 6710 | 非急诊轮椅使用者居社区须另需出门或上车协助，按次路径与经纪路径文书不同，特殊精神病院转出另有入口 | 均在选择合同区，无机构另准替代。专门转出已具监督及社区目标等要件，PT1不适用或不可得。经纪列只考通常轮椅使用者
theorem wheelchairRoute :
  let f := fun (emergency wheelchair institution assistance psych form pt : Bool) =>
    let fee := !emergency && ((wheelchair && (institution || assistance)) || psych)
    (fee,fee && form, !emergency && wheelchair && pt)
  f false true false false false true true = (false,false,true) ∧
  f false true true false false false true = (true,false,true) ∧
  f false false false false true true false = (true,true,false) ∧
  f false true false true false true false = (true,true,false) ∧
  f true true false true false true true = (false,false,false) := by decide

--@ 6714 6710 6712 | 急送用医院病历支持且送最近能接诊地点，返程不沿用急送免表，另核非急医学需要和表格 | 选择合同区的救护车，急送已属定义，非急送为返程，排特殊非自愿住院，表格须按407.421(D)完整
theorem returnJourney :
  let f := fun (back nearest records necessary form : Bool) =>
    if back then necessary && form else nearest && records
  f false true true false false = true ∧ f false false true true true = false ∧
  f true true true true false = false ∧ f true false false true true = true ∧
  f true true true false true = false := by decide

--@ 6715 6710 6712 | 交通选择区的许可承运人可因便宜或独岛跨过适用关，远途专科另需同意；火车还须事先批准和双重费率上限 | 州内有本地运输者，去外地另有医师证明和事前咨询，固定法定上限存在，示例费率单位一致，未推其他交通可用
theorem railFare :
  let f := fun (cheap island far endorsed prior : Bool) (usual legal charged : Nat) =>
    let fit := cheap || island || (far && endorsed)
    (fit,fit && prior && decide (charged ≤ min usual legal))
  f true false false false false 10 9 8 = (true,false) ∧
  f false true false false true 10 9 10 = (true,false) ∧
  f false false true true true 9 10 9 = (true,true) ∧
  f false false true false true 10 10 8 = (false,false) := by decide

--@ 6684 6686 6687 6688 | 限目的州外药房的独家供药与主保险指定路径各有限定，供应者可获登记也不替代服务日参与和会员临时出州条件 | 独家路径固定已满C1各资质，次级路径已满足其他要求，仅测试由州外提供的服务，非仅药房在州外，其他450章通则另给
theorem limitedPharmacy :
  let f := fun (exclusive need agrees primary secondary today temp valid covered general : Bool) =>
    (exclusive && need && agrees, primary && secondary, today && temp && valid && covered && general)
  f true true true false false true false true true true = (true,false,false) ∧
  f true true false true true true true true true true = (false,true,true) ∧
  f false true true true false false true true true true = (false,false,false) ∧
  f true true true true true true true true false true = (true,true,false) ∧
  f true true true false false true true true true false = (true,false,false) := by decide

--@ 6685 6690 6691 6694 | 同厂家异名也可为多来源；较高品牌支付限制例外可因低净价优选，或多来源先批并完成处方认证；不补普通处方返利条件 | 可互换的牌子，已列药表、无其他另需批准项目，优选已实际指定，固定适格认证包括必要与书写形式；只检列举例外和通常门槛
theorem brandCap :
  let f := fun (firms names : Nat) (preferred prior certified fda rebate : Bool) =>
    let multi := decide (firms ≥ 2 ∨ names ≥ 2)
    let above := preferred || (multi && prior && certified)
    (multi,above,above && fda && rebate)
  f 1 2 false true true true true = (true,true,true) ∧
  f 2 1 true false false true false = (true,true,false) ∧
  f 3 2 false true false true true = (true,false,false) ∧
  f 2 1 true false false true true = (true,true,true) := by decide

--@ 6692 6699 | 参保组织有药品保障时网外计划生育路径可以同时通过限制用药成员非指定药房的不可续配例外，但仅有紧急认定不补前一路 | 固定非指定且网外药房，另已满足各自其余前提。第一列只测组织排除例外，第二列只测例外配发，不推该药房有受款权
theorem outsideNetwork :
  let f := fun (planning urgent nonrefill : Bool) =>
    (planning,nonrefill && (planning || urgent))
  f false true true = (false,true) ∧ f true false false = (true,false) ∧
  f true false true = (true,true) ∧ f false false true = (false,false) := by decide

--@ 6693 6700 6694 | 机构住民的一般非处方排限与儿童必要服务授权路径分开；护理院处方特项另列，不在药表的事先授权问题也独立 | 固定机构内非处方请求，儿童栏只查特别排限条件；第三列另问护理院或休养院医嘱胰岛素，末列为药品授权触发，非紧急，非医疗建议
theorem facilityLimits :
  let f := fun (institution child necessary prior specified listed marked : Bool) =>
    (!institution,child && necessary && prior,specified && institution,!listed || marked)
  f true true true false false false false = (false,false,false,true) ∧
  f true true true true false true false = (false,true,false,false) ∧
  f true false true true true true true = (false,false,true,true) ∧
  f false false false false false true false = (true,false,false,false) := by decide

--@ 6694 | 阶梯疗法例外原请求或非正式复核在资料齐备后一般三工作日，延误重大风险时二十四小时；未申请而未配药还须双向通知并即时记载 | 三工作日和钟点分别计算，假设无额外顺延，未配药事项另案且已触发通知，未影响正式听证
theorem stepTherapy :
  let f := fun (risk : Bool) (business hours : Nat) (patient practitioner record : Bool) =>
    ((if risk then decide (hours ≤ 24) else decide (business ≤ 3)),patient && practitioner && record)
  f false 3 96 true true false = (true,false) ∧ f true 1 25 true true true = (false,true) ∧
  f true 1 24 true false true = (true,false) ∧ f false 4 96 false true true = (false,false) := by decide

--@ 6695 6696 | 取450.130无共付时原方及续配均不产生法定共付；有授权限制仍视为付款可得，勤勉且因无医疗必要被拒的情形须另核 | 仅在给付药、单一授权障碍、无前瞻审查障碍下测A款禁收门槛，不从未命中推出可私收。共付真值另一组仅作反事实
theorem copayment :
  let f := fun (enabled : Bool) (refills : Nat) (diligent denied : Bool) =>
    (if enabled then refills + 1 else 0, !(diligent && denied))
  f false 3 false true = (0,true) ∧ f false 2 true false = (0,true) ∧
  f false 2 true true = (0,false) ∧ f true 2 true false = (3,true) := by decide

--@ 6697 6698 6690 | 一般药按331章，冲突仍取该章，列单专业服务取317；核331合规可要求非会员处方但须隐去识别信息并提供成本材料 | 排书面特别指定，已要求指定期间全部处方，固定专业服务在名单，成本及交易账簿一并提供，非对外公开
theorem auditScope :
  let f := fun (professional : Bool) (claimed : Nat) (allPatients scrubbed costs : Bool) =>
    (decide (claimed = if professional then 317 else 331),allPatients && scrubbed && costs)
  f false 406 true true true = (false,true) ∧
  f false 331 false true true = (true,false) ∧ f false 331 true false true = (true,false) ∧
  f true 317 true true false = (true,false) ∧ f false 331 true true true = (true,true) := by decide

--@ 6701 | 必须提出咨询与拒绝才须按本款记录可分离，另法要求也能独立触发 | 假设已提出审查，拒绝为实际拒绝，另法需记载取外部判断，不代替247章
theorem patientDeclines :
  let f := fun (offer refusal other logged : Bool) =>
    (offer,!(refusal || other) || logged)
  f true false false false = (true,true) ∧ f true true false false = (true,false) ∧
  f false false false true = (false,true) ∧ f true false true false = (true,false) := by decide

--@ 6749 6755 6753 | 外包须合理信用额而不能货到付款；分包方实际满足要求与合同明写均要，产品标准及按费率结清也不因分包消失 | 已书面、双方签名、联系方式、逐项成本和期限齐，产品标准含非实验、可靠和法定规格，分包商须守适用404及405，非认定必解约
theorem subcontractor :
  let f := fun (cod reasonable clause meets product accepts : Bool) =>
    let terms := !cod && reasonable && clause
    (terms,terms && meets && product && accepts)
  f true true true true true true = (false,false) ∧
  f false true false true true true = (false,false) ∧
  f false true true false true true = (true,false) ∧
  f false true true true false true = (true,false) ∧
  f false true true true true true = (true,true) := by decide

--@ 6756 6757 | 同用途排除有备用手推车例外，护理院住民须另有书面离院计划且三种需要至少一种；居民乘车空间和主设备个性化各可独立成立 | 固定已使用电动设备，非实验且成本与必要性已足，按需求列表约束居住两支，非住院，道路项是频往不能用电动设备地点
theorem backup :
  let f := fun (facility plan rentalImpossible inaccessible vehicleMismatch : Bool) =>
    (!facility || plan) && (rentalImpossible || inaccessible || vehicleMismatch)
  f true false true true true = false ∧ f true true false false true = true ∧
  f false false true false false = true ∧ f false false false true false = true ∧
  f false false false false false = false := by decide

--@ 6757 6763 7390 7391 | 维修不低于重置两路都挡；耐用品过去已认必要则免再交医嘱或说明，矫形超过千元须事批、等额仍须看指南，另穷尽保修 | 修价美元整数，普通修理非替用，耐用品已列可修且其他授权齐，矫形批准不产生付款义务，文件布尔仅指耐用品
theorem repairRoutes :
  let f := fun (cost newCost : Nat) (oldNeed doc tool pa warranty : Bool) =>
    let cheap := decide (cost < newCost)
    (cheap && (oldNeed || doc),cheap && warranty && (!(tool || decide (cost > 1000)) || pa))
  f 1000 1200 true false false false true = (true,true) ∧
  f 1000 1200 false false true true true = (false,true) ∧
  f 1001 1200 false true false false true = (true,false) ∧
  f 1000 1200 true true true false true = (true,false) ∧
  f 1000 1000 true true false true true = (false,false) ∧
  f 899 900 true true false true false = (true,false) := by decide

--@ 6760 7392 6751 7382 | 会员的两类保障单独核定；没有专属标准而联邦部分覆盖时，未满足地区标准可走有必要性判断并另证通则的支路 | 分别套入相同必要性证据事实，标准不符时供应者须认有必要。对照联邦完全不付，基础州必要性条件仍在。非应付款
theorem localDetermination :
  let f := fun (dme orth sometimes lcd believes general : Bool) =>
    let proof := general && (!sometimes || lcd || believes)
    (proof && dme,proof && orth)
  f true false true true false true = (true,false) ∧
  f false true true false true true = (false,true) ∧
  f true true true false false true = (false,false) ∧
  f true true false false false true = (true,true) ∧
  f true true true true true false = (false,false) := by decide

--@ 6754 6761 7386 7394 7391 6765 | 儿童排限入口须分别有授权；未列码耐用品也不能据医疗必要授权免去向其他责任人追索 | 同一合格会员两种必要器具，服务数量均越普通上限，第三列另查指南与手册均未列码的购入；订单、临床等已足，非治疗建议
theorem deviceAuthorization :
  let f := fun (child paD paO sought : Bool) =>
    (child && paD,child && paO,paD && sought)
  f true true false false = (true,false,false) ∧ f true false true true = (false,true,false) ∧
  f true true true true = (true,true,true) ∧ f false true true true = (false,false,true) := by decide

--@ 6759 6766 6761 | 辅助沟通设备试用拟授权不超两个月；医嘱或必要说明任一合格且日期严早于申请，正式覆盖另看六个月内评估与专用 | 正式购买和试用分列，书面签名并早于申报，试用申请与其余附件已齐，六个月按整月，团队建议及其他专业要件另给，非授权承诺
theorem communication :
  let f := fun (rx letter : Bool) (written applied trial age : Nat) (sole : Bool) =>
    ((rx || letter) && decide (written < applied ∧ trial ≤ 2),sole && decide (age ≤ 6))
  f true false 1 2 2 6 true = (true,true) ∧ f false true 2 2 2 6 true = (false,true) ∧
  f false true 1 2 3 7 true = (false,false) ∧ f true true 1 2 1 5 false = (true,false) := by decide

--@ 6750 6767 | 个人紧急应答器固定电话与独立操作不能由风险替代，非单独居住者长期独处仍可满足；能同时接收但按先后来电排队仍不过设备门槛 | 固定已妨碍其他求救且无设备会不安全，已理解何时如何用，显著风险满足类别之一，设备其余功能已具备
theorem personalAlert :
  let f := fun (line alone isolated independent risk concurrent fifo : Bool) =>
    (line && (alone || isolated) && independent && risk,concurrent && !fifo)
  f true false true true true true false = (true,true) ∧
  f false true true true true true false = (false,true) ∧
  f true true false false true true true = (false,false) ∧
  f true true false true true true true = (true,false) := by decide

--@ 6762 6768 7389 7399 | 出院前试配耐用品可及十工作日，矫形限预计出院前两日；出院日作服务日与同日提交申请并非同一个条件 | 医院预计与实际日一致，预定仅出院回家使用，适配训练不另申报；已签交接、备离院计划、合格面访记录，矫形家庭地点，列出服务及提交两日
theorem dischargeDates :
  let f := fun (work days discharge service submission : Nat) (encounterRecorded : Bool) =>
    (decide (work ≤ 10 ∧ discharge = service) && encounterRecorded,
     decide (days ≤ 2 ∧ discharge = service),decide (days ≤ 2 ∧ discharge = service ∧ submission = discharge))
  f 2 2 20 20 21 true = (true,true,false) ∧ f 2 2 20 20 20 true = (true,true,true) ∧
  f 3 3 20 20 20 true = (true,false,false) ∧ f 10 14 20 20 24 true = (true,false,false) ∧
  f 2 2 20 20 20 false = (false,true,true) ∧ f 2 2 20 19 20 true = (false,false,false) := by decide

--@ 6764 7395 7393 6753 | 耐用品质量核查投诉资料有指定时限，矫形另守质量标准；第三方索赔凭证迟到任一可触发拒付，无须等到确定未勤勉才拒 | 设限十日仅作给定实例，两路均被要求，凭证拒付和矫形审计事由分别判断，后者已确定本应向他保收费
theorem auditTriggers :
  let f := fun (complaints : Nat) (visit standards : Bool) (proof : Nat) (complete diligent : Bool) =>
    (decide (complaints ≤ 10) && visit,visit && standards,decide (proof > 10) || !complete,!diligent)
  f 11 true true 11 true true = (false,true,true,false) ∧
  f 10 true false 10 false true = (true,false,true,false) ∧
  f 10 true true 10 true false = (true,true,false,true) ∧
  f 10 false true 10 true true = (false,false,false,false) := by decide

--@ 7380 7383 7396 7397 | 矫形支付基础须按334章结清且服务日已适格，个案估价物品申报须六个月内实际发票，留存报价与将报价作凭证不同 | 双重登记者已满足全部项目要求，另核持续合同要求，报价指附申报，限个案项目，非网页打印、发票月差为申请前整月
theorem individualQuote :
  let f := fun (participates follows paid invoice quote filed : Bool) (months : Nat) =>
    (participates && follows && paid, invoice && !quote && filed && decide (months ≤ 6))
  f true true true true false true 6 = (true,true) ∧
  f false true true true false true 6 = (false,true) ∧
  f true true true false true true 4 = (true,false) ∧
  f true false true true false true 7 = (false,false) ∧
  f true true false true false false 3 = (false,false) := by decide

--@ 7381 7385 7387 7386 | 适于家庭或社区生活也不补非医疗主用途；成品矫形鞋非常规尺码每双一次，定制鞋该加价被排除且已含初始鞋垫不得另收 | 固定矫正目的、临床必要和私人通常计费，成品为医疗级且确有非常规尺寸，定制出厂已含鞋垫，鞋垫列只检定制禁项
theorem pairedShoes :
  let f := fun (home community primaryMedical custom : Bool) (charges : Nat) (insert : Bool) =>
    ((home || community) && primaryMedical,decide (charges ≤ if custom then 0 else 1),!(custom && insert))
  f false true true false 1 false = (true,true,true) ∧
  f true false false false 2 false = (false,false,true) ∧
  f true true true true 1 true = (true,false,false) ∧
  f true false true true 0 true = (true,true,false) := by decide

--@ 7388 7396 7398 | 矫形首单不独立构成付款前提，但一经口头作出仍须即时记录归档；详单须签署且严早于相应申报或授权请求 | 在没有首单或只有口头首单之间选择，日期为签收详单日，完整归档含适用首单，授权日早于申报；其他授权与临床条件另核
theorem verbalOrder :
  let f := fun (verbal recorded filed signed prior : Bool) (whenMade request claim : Nat) =>
    let details := signed && decide (whenMade < if prior then request else claim)
    (details,details && (!verbal || (recorded && filed)))
  f false false false true true 6 7 9 = (true,true) ∧
  f true false true true false 7 7 9 = (true,false) ∧
  f true true true true true 7 7 9 = (false,false) ∧
  f true true true true false 7 7 9 = (true,true) := by decide

--@ 6769 7400 | 耐用品方转介费句写矫形提供者，按对象字面与假定改成本方的两读法恰在仅具一种身份时分歧 | 已付第三方转介费。主体为耐用品商，第一种读法指收转介的任一矫形提供者，第三列另核矫形商为转介至自身付费，其他禁令不在此实验
theorem referralRecipient (orth selfDme payerOrth : Bool) :
  let literal := orth
  let revised := selfDme
  let orthRule := payerOrth && selfDme && orth
  ((literal ≠ revised) ↔ ((orth = true ∧ selfDme = false) ∨ (orth = false ∧ selfDme = true))) ∧
    (orthRule = true → literal = true ∧ revised = true) := by
  cases orth <;> cases selfDme <;> cases payerOrth <;> decide

--@ 7112 7114 7115 7116 7117 | 呼吸器材租购修跨州同等给付条款须麻州居民，边境还须地区惯例；药房有专项登记也不替代会员条件 | 药房路径其余认可与一般限制均足，健康危害分支已给定，外州便利为机关据医学意见认定，非一般旅行权
theorem respiratoryBorder :
  let f := fun (member enrolled residence urgent danger finding border routine : Bool) =>
    let same := residence && (urgent || danger || finding || (border && routine))
    (same,same && member && enrolled)
  f true true true false false false true false = (false,false) ∧
  f true true true false false false true true = (true,true) ∧
  f true false true true false false false false = (true,false) ∧
  f false true true false true false false false = (true,false) ∧
  f true true false true true true true true = (false,false) ∧
  f true true true false false true false false = (true,true) := by decide

--@ 7118 7132 7142 7145 | 同一采购比较义务不等于只查成本，试验性呼吸器材被排除，旧件买入或单付储存各自妨碍假肢路径 | 已合理比价才算寻货努力，其他质量与必要性另核，储存为独立收费项，非认定有效采购必支付
theorem prudentPurchase :
  let f := fun (effort experimental fresh storage : Bool) =>
    (effort && !experimental,effort && fresh && !storage)
  f true false false false = (true,false) ∧ f true true true false = (false,true) ∧
  f false false true false = (false,false) ∧ f true false true true = (true,false) ∧
  f true false true false = (true,true) := by decide

--@ 7121 7122 7129 7130 | 设备购买与修理三十五元本身不触发超额项，低额修理另有报告，气液氧购买及指定类别或未列名租用无此数额例外；联邦B项路径分开 | 美分，覆盖即已由B项承保，拒绝或不覆盖回普通章，指定类别包括氧输送系统等，报告取普通修理请求
theorem oxygenThreshold :
  let f := fun (cents : Nat) (oxygen named listed partB : Bool) =>
    let high := decide (cents > 3500)
    (!partB && (oxygen || high),!partB && high,!partB && (named || !listed),!high)
  f 3500 false true true false = (false,false,true,true) ∧
  f 3501 false false true false = (true,true,false,false) ∧
  f 200 true false false false = (true,false,true,true) ∧
  f 4000 true true false true = (false,false,false,false) := by decide

--@ 7113 7123 7124 7126 | 扣运输等后适用全项分档加价上限，二十四到二十五仍升而九十九到一百反降，目录价与普通价或费表封顶另核 | 仅427章购入上界模型，非个案估价、无额外折扣，美元整数输入、分输出，无四舍五入，固定折后进价不超目录价；实际代码和101章另核
theorem priceCliffs :
  let f := fun (bill freight usual rate : Nat) =>
    let cost := bill - freight
    let factor := if cost < 25 then 150 else if cost < 100 then 145 else
      if cost < 200 then 140 else if cost < 300 then 135 else 130
    min (cost * factor) (100 * min usual rate)
  f 29 5 500 500 = 3600 ∧ f 30 5 500 500 = 3625 ∧
  f 104 5 500 500 = 14355 ∧ f 105 5 500 500 = 14000 ∧
  f 205 5 500 500 = 27000 ∧ f 305 5 500 500 = 39000 ∧
  f 105 5 120 130 = 12000 ∧ f 105 5 140 115 = 11500 := by decide

--@ 7124 7126 | 普通价或费表至少一者不高于一百四十美元时，九十九到一百美元跨档反降恰被完全遮蔽 | 不变的两项上限以分计，在两进价点均取足最大加价，排气罐余量、另有特别费率等
theorem neutralCliff (usual fee : Nat) :
    (min (99 * 145) (min usual fee) = min (100 * 140) (min usual fee)) ↔
    usual ≤ 14000 ∨ fee ≤ 14000 := by omega

--@ 7127 7128 7126 | 呼吸治疗月租第七月进价项减半，制氧及输送设备无该项；行使买断权前三月和以后抵扣率不同 | 非联邦承保，取进价一百二十元，通常月租及费表上限约定，抵扣以分计，抵扣前购买上限另由423算，附属品不得另收费
theorem rentalCredit :
  let rent := fun (gen : Bool) (period limit : Nat) =>
    if gen then limit else min limit (if period ≤ 6 then 20 else 10)
  let credit := fun (months : Nat) => 70 * (min 3 months * 20) +
    50 * ((min 6 months - 3) * 20 + (months - 6) * 10)
  rent false 6 25 = 20 ∧ rent false 7 25 = 10 ∧ rent true 7 25 = 25 ∧
  rent false 7 8 = 8 ∧ credit 3 = 4200 ∧ credit 4 = 5200 ∧ credit 7 = 7700 := by decide

--@ 7125 7123 7148 7154 | 呼吸器材未购时特定报价可代事批时发票却不免留实际凭证；两种个案估价要求不同，假肢修理还须穷尽厂家保修 | 个案请求，报价已具最低价、目录价、抬头及收件者，完整报告与成本输入另给。第二列为嗣后记录，第三列只测假肢修理
theorem estimate :
  let f := fun (unbought quote receipt report later currentInvoice exhausted : Bool) =>
    (receipt || (unbought && quote),report && later,report && currentInvoice && exhausted)
  f true true false true false true true = (true,false,true) ∧
  f false true false true true true false = (false,true,false) ∧
  f false false true true true false true = (true,true,false) ∧
  f true false false false false true true = (false,false,false) := by decide

--@ 7131 7147 | 州立十六床以上机构内，呼吸器材不付而假肢器具可因专属不可复用定制过关；医院出院后家用例外中假肢另要求出院早于购买 | 州立校类或两章共同医院分案，住院例有离院计划及记录，器材均处方以出院后家用为主，非耗材
theorem facilityContrast :
  let f := fun (school custom personal exclusive : Bool) (leave bought : Nat) =>
    (!school,if school then custom && personal && exclusive else decide (leave < bought))
  f true true true true 0 0 = (false,true) ∧ f true true true false 0 0 = (false,false) ∧
  f false false false false 6 6 = (true,false) ∧ f false false false false 6 7 = (true,true) := by decide

--@ 7119 7133 7134 7135 7136 7137 | 书面处方九十日、留档四年与事批资料共同检查后，三类服务的医疗必要记录不能互代；测定类需病历与申请双记 | 均需事批且已有有效批准，偏离时另有合格研究资料，供氧、监测、测定分别给报告布尔。四年仅本章下限，未判其他保存期限，非临床判断
theorem retainedEvidence :
  let f := fun (age years : Nat) (deviation study oxygen monitor chart request : Bool) =>
    let common := decide (age ≤ 90 ∧ years ≥ 4) && (!deviation || study)
    (common && oxygen,common && monitor,common && chart && request)
  f 90 4 false false true false true false = (true,false,false) ∧
  f 89 4 true true false true true true = (false,true,true) ∧
  f 91 5 false false true true true true = (false,false,false) ∧
  f 60 3 false true true true true true = (false,false,false) ∧
  f 30 6 true false true true true true = (false,false,false) := by decide

--@ 7138 7141 | 州内只做乳房假体及配件时每个服务点要有全职认证适配员，一般假肢师不能直接补缺，营业场所可达和通则仍适用 | 两服务点，其他资质及医疗保险参保已足；专业认证为ABC或BOC现行认证，逐点独立核人
theorem siteAccessibility :
  let f := fun (only qualified atA atB accessible general : Bool) =>
    (if only then atA && atB else qualified) && accessible && general
  f true true true false true true = false ∧ f true false true true true true = true ∧
  f false true false false true true = true ∧ f false true true true false true = false ∧
  f true false true true true false = false := by decide

--@ 7140 7143 7144 7152 7149 | 假肢通常受手册年龄及服务限制，儿童特殊医疗必要和授权可改变结果，不能越过会员资格 | 已列手册服务，先固定年龄限制计入可排服务限制的读法，非排尽所有解释，普通路径为同已授权或无须授权的项目
theorem childAge :
  let f := fun (eligible ageOK ordinary child necessary pa : Bool) =>
    (eligible && ageOK && ordinary,eligible && child && necessary && pa)
  f true false true true true true = (false,true) ∧
  f true true false true true true = (false,true) ∧
  f true true true false true false = (true,false) ∧
  f false true true true true true = (false,false) ∧
  f true false false true true false = (false,false) := by decide

--@ 7146 7149 7150 7151 7156 | 假肢服务通常须事批，B项承保时除外，退回不保后仍查时限与申请前提；合格处方、批准件与签收留存不能互代 | 选定通常明确标批项目，处方和申请在预定服务之前或同日，批准先于实际服务，全部医嘱要素已具，申请资料其余完备；拒赔回普通路径
theorem prostheticPacket :
  let f := fun (covered : Bool) (prescribed filed target : Nat) (prior saved order receipt : Bool) =>
    let ready := covered || (decide (target - prescribed ≤ 90 ∧ target - filed ≤ 90) && prior)
    (ready,ready && (covered || saved) && order && receipt)
  f true 0 0 100 false false true true = (true,true) ∧
  f false 0 0 90 true true true true = (true,true) ∧
  f false 0 2 91 true true true true = (false,false) ∧
  f false 0 0 90 true false true true = (true,false) ∧
  f false 0 0 90 true true true false = (true,false) := by decide

--@ 7139 7155 7150 | 间接回馈也须反映，制造者自供受实际成本封顶，转售受现行批发价及供应发票限制，事批附件须披露所有折扣 | 分别检进价及折扣文书，其他成本明细已足。购价已净折扣，假设存在间接回馈，供应发票和制造者发票各按本案提供
theorem discounts :
  let f := fun (maker : Bool) (cost wholesale manufacture : Nat) (bill disclosed reflected : Bool) =>
    ((if maker then decide (cost ≤ manufacture) else bill && decide (cost ≤ wholesale)),disclosed && reflected)
  f true 50 60 49 true true true = (false,true) ∧
  f false 50 60 49 true false true = (true,false) ∧
  f false 50 60 49 false true true = (false,true) ∧
  f true 50 40 50 true true false = (true,false) := by decide

--@ 6953 6957 | 诊所若设承载量须善意评定全体单一名额，恰满和重新接收都触发即时通知，不可只看各牙医自报 | 两执业者，会员去重，确有设限，重开指恢复接收，第一列查统一善意、第二列查发生本款任一通知事件
theorem openPanel :
  let f := fun (good single : Bool) (a b cap : Nat) (reopen : Bool) =>
    (good && single,decide (a + b = cap) || reopen)
  f true true 3 4 7 false = (true,true) ∧ f true false 3 4 7 false = (false,true) ∧
  f true true 2 4 7 true = (true,true) ∧ f false true 2 4 7 false = (false,false) := by decide

--@ 6952 6954 6955 6960 6961 | 口腔外科含CPT按直报，获批也须服务日双方资格和实际履行，薪酬已包专业服务另排 | 非群组、无转付例外，定为明列事批项目，排非必要服务及其他不付条件，核验与资格分开
theorem dentalDay :
  let f := fun (cpt direct provider performed member checked approved salaried : Bool) =>
    ((!cpt || direct),provider && performed && member && approved && !salaried,checked)
  f true false true true true true true false = (false,true,true) ∧
  f true true true true false true true false = (true,false,true) ∧
  f true true true true true false true false = (true,true,false) ∧
  f false false false true true true true false = (true,false,true) ∧
  f true true true false true true true false = (true,false,true) ∧
  f true true true true true true true true = (true,false,true) := by decide

--@ 6958 6963 6966 6964 | 314章个案估价和注明须报告各可要求完整报告，报告完整也不让合并项目单独给付 | 限牙科手册项目，个案与指定报告可独立，SP项分已属整体或真正独立的必要操作，列示报告及拆分两项筛子
theorem dentalBilling :
  let f := fun (ic reportCode complete sp integral : Bool) =>
    (!(ic || reportCode) || complete,!sp || !integral)
  f true false false true false = (false,true) ∧ f false true false true true = (false,false) ∧
  f true true true true true = (true,false) ∧ f false false false false true = (true,true) := by decide

--@ 6959 6968 6961 6962 | 儿童牙科事批路径可跨未列代码和年龄内数量上限；反常模式下的书面事前审查命令能另及通常免批项目 | 第二列只看已实际行使裁量的指定审查书面要求是否满足。首列仅测EPSDT路径，第三列取一般列项，非409资格判定
theorem dentalException :
  let f := fun (necessary child prior listed withinLimit order reviewed : Bool) =>
    (necessary && child && prior,!order || reviewed,necessary && listed && withinLimit)
  f true true true false false false false = (true,true,false) ∧
  f true true false true true true false = (false,false,true) ∧
  f true false true true false true true = (false,true,false) ∧
  f true true true true false true true = (true,true,false) := by decide

--@ 6965 6970 6975 | 养老机构会员义齿影像须足诊断并入档；原件至少四年且双处存，因不清而被要求重拍不得另报 | 已有适当义齿适应症，重拍为送审旧片不清触发，第二列查对新片留存，保险期限以外义务另核
theorem films :
  let f := fun (diagnostic recorded : Bool) (years : Nat) (dentist nursing poor requested charge : Bool) =>
    (diagnostic && recorded,decide (years ≥ 4) && dentist && nursing,!(poor && requested && charge))
  f true true 4 true true true true true = (true,true,false) ∧
  f true true 4 true false true true false = (true,false,true) ∧
  f false true 3 true true false false false = (false,false,true) ∧
  f true false 4 true true false false false = (false,true,true) := by decide

--@ 6969 6971 6982 | 常规复查与洁治虽均每年两次，同日急诊缓解服务可另排复查；洁治指导不得另收费 | 同会员同机构同址已建档，次数含当次，第三列只查洁治计费，未据此认定急诊日可以并做洁治
theorem periodic :
  let f := fun (evaluation clean : Nat) (palliative extra : Bool) =>
    (decide (evaluation ≤ 2) && !palliative,decide (clean ≤ 2),!extra)
  f 2 2 true false = (false,true,true) ∧ f 2 3 false true = (true,false,false) ∧
  f 3 1 false false = (false,true,true) ∧ f 1 2 false false = (true,true,true) := by decide

--@ 6972 6965 | 根据原修复完成日在记录中识别一年内同人或同组再做排项，换执业者未换组不足以避开 | 同一牙复合或汞合金，排另外的失败或瑕疵条款，无新损害，一年用周年界线，第一列是重复禁项，第二列是独立记录时限
theorem restoration :
  let f := fun (same group withinYear : Bool) (years : Nat) =>
    ((same || group) && withinYear,decide (years ≥ 4))
  f false true true 4 = (true,true) ∧ f false false true 3 = (false,false) ∧
  f true false true 2 = (true,false) ∧ f true true false 4 = (false,true) := by decide

--@ 6973 6975 6976 6978 | 二十一岁生日界线分别约束治疗性切髓、即时义齿和前牙桥，前牙桥另需两颗恒牙缺失；正畸仅提前申请仍不足 | 四个独立常规个案，按各自时点计算年龄，后两值指正畸寻求授权及实际开始日期年龄，牙桥已无活动牙周病且预后极佳，未测试排限特项
theorem dentalAge :
  let f := fun (age missing seek start : Nat) =>
    (decide (age < 21),decide (age < 21 ∧ 2 ≤ missing),decide (seek < 21 ∧ start < 21))
  f 20 1 20 21 = (true,false,false) ∧ f 20 2 19 20 = (true,true,true) ∧
  f 21 2 20 20 = (false,false,true) ∧ f 21 3 21 21 = (false,false,false) := by decide

--@ 6977 6979 6980 | 牙科诊室全麻有操作和场所两证及会员外科资格门槛，局麻和常规围术期或行政事务的打包不免此门槛 | 诊室深镇静或全麻与专科口腔手术账单分列，行政须关联照护，常规术前后取住院情形，仅检所列项
theorem oralSurgery :
  let f := fun (person facility eligible localFee adminFee routineFee : Bool) =>
    (person && facility && eligible,!localFee && !routineFee,!adminFee && !routineFee)
  f true false true false false false = (false,true,true) ∧
  f true true true true false false = (true,false,true) ∧
  f true true false false true false = (false,true,false) ∧
  f false true true false false true = (false,false,false) := by decide

--@ 6981 6953 | CODA颌面修复项目结业与适用缺损须并具，对合器具另需平衡或固位目的 | CODA限定义所列认可机构，缺损限下颌或上颌等法定类型，对合器具须确为必要，非另一个普通修复
theorem opposing :
  let f := fun (certificate defect balance retention : Bool) =>
    (certificate && defect,certificate && defect && (balance || retention))
  f true true true false = (true,true) ∧ f true true false true = (true,true) ∧
  f true true false false = (true,false) ∧ f false true true true = (false,false) ∧
  f true false true false = (false,false) := by decide

--@ 6977 6982 7041 | 严重慢性障碍者的特殊场所指标可能含极度恐惧，但普通拔牙另有健康风险要求，门诊手术中心另受整体成本约束 | 已落入两项主体与服务交集，除极度恐惧和医疗风险外无特别场所指征，风险指需诊室外医疗资源。比较仅把三个文义门槛求交，非认定优先
theorem fearful :
  let f := fun (fear risk : Bool) (center alternative : Nat) =>
    (fear || risk,risk,risk && decide (center ≤ alternative))
  f true false 90 100 = (true,false,false) ∧ f false true 100 100 = (true,true,true) ∧
  f true true 101 100 = (true,true,false) ∧ f false false 70 90 = (false,false,false) := by decide

--@ 6974 6961 | 成人诊室同日同类牙龈切除需事批、逐象限三日历年一次且最多两象限，不能以合计合格替换局部频次 | 同会员日期，候选合计取不同象限数，无同日冲突项目，不是EPSDT，其他要件固定，局部频次给定为全部所选均有余量
theorem quadrants :
  let f := fun (age count : Nat) (approved available prohibitedPair : Bool) =>
    (decide (age < 21) || approved) && decide (count ≤ 2) && available && !prohibitedPair
  f 21 2 false true false = false ∧ f 21 2 true true false = true ∧
  f 21 3 true true false = false ∧ f 21 1 true false false = false ∧
  f 21 2 true true true = false ∧ f 20 2 false true false = true := by decide

def quad (a b c d : Nat) : Prop :=
  a ≤ 1 ∧ b ≤ 1 ∧ c ≤ 1 ∧ d ≤ 1 ∧ a+b+c+d ≤ 2

--@ 6974 | 诊室四象限按指定任意两项在前重标，每个二元投影都与漏掉日总量时相同，三个象限同时请求才出现最小反例 | 每一象限本来单独可取零或一，限同日同类项目、其余事批和年频均可通过。用重标对称性，非申报建议
theorem pairProjection (a b : Nat) :
    ((∃ c d, quad a b c d) ↔ a ≤ 1 ∧ b ≤ 1) ∧ (¬ ∃ d, quad 1 1 1 d) ∧
    quad 1 1 0 0 ∧ quad 1 0 1 0 ∧ quad 0 1 1 0 := by
  unfold quad
  refine ⟨⟨?_,?_⟩,?_,by omega⟩
  · rintro ⟨c,d,h⟩
    omega
  · intro h
    exact ⟨0,0,by omega⟩
  · rintro ⟨d,h⟩
    omega

--@ 6974 | 四象限可独立选取的候选集中加同日上限完全无影响，当且仅当最多两个象限在其他条件下可选 | 各项上界为零或一，所有下取组合均可列为候选，不把适用门槛假设当作实际批复事实
theorem totalNeutral (u v w z : Nat) (hu : u ≤ 1) (hv : v ≤ 1) (hw : w ≤ 1) (hz : z ≤ 1) :
    (∀ a b c d : Nat, a ≤ u → b ≤ v → c ≤ w → d ≤ z → quad a b c d) ↔
     u + v + w + z ≤ 2 := by
  constructor
  · intro h
    exact (h u v w z (by omega) (by omega) (by omega) (by omega)).2.2.2.2
  · intro h a b c d ha hb hc hd
    unfold quad
    omega

--@ 7041 7042 7045 7049 | 合格独立门诊中心不能要求过夜，设施总成本考量须加入分付器具，即便设施费本身较低也可失败；眼内镜例外不另列 | 必要且手册已列的同种手术，兼具独立地点、术后短时监护等条件，首项含直接相关附属及所有已包项，替代场所价格给定
theorem totalCost :
  let f := fun (overnight lens : Bool) (fee device alternate : Nat) =>
    let total := fee + if lens then 0 else device
    (!overnight,decide (fee ≤ alternate),decide (total ≤ alternate))
  f false false 95 10 100 = (true,true,false) ∧ f false true 95 10 100 = (true,true,true) ∧
  f true false 95 5 100 = (false,true,true) ∧ f false false 106 0 100 = (true,false,false) := by decide

--@ 7043 7046 7047 7050 | 授权指定服务不得事后补批，筛查路径排限仍须事批；不育诊断与治疗在中心普通给付有别 | 必要、非试验、限符合资格会员。第一列普通不育服务，第二列独立的儿童排限项目，不推后者当然覆盖前项
theorem inAdvance :
  let f := fun (eligible treatment child : Bool) (approval service : Nat) =>
    (eligible && !treatment && decide (approval < service),eligible && child && decide (approval < service))
  f true true true 5 7 = (false,true) ∧ f true false false 5 7 = (true,false) ∧
  f true false true 7 7 = (false,false) ∧ f false false true 3 7 = (false,false) := by decide

--@ 7045 7048 | 启动前取消不付、启动后终止个案审查还要相应编码和报告；病历另存六年且保存费已包 | 均为未完成程序，报告含三个必需组成，第二项是器具另须独立准备，已审查才可决定给付，非主张必付
theorem centerRecords :
  let f := fun (started code report preparation : Bool) (years : Nat) (extra : Bool) =>
    let review := started && code && report
    (review,review && preparation,decide (years ≥ 6) && !extra)
  f false true true true 6 false = (false,false,true) ∧
  f true true true false 5 false = (true,false,false) ∧
  f true true false true 8 false = (false,false,true) ∧
  f true true true true 6 true = (true,true,false) := by decide

--@ 7051 7052 7053 | 同意时已满十八且自愿无胁迫，表格或口语任一不懂须提供译员并同时签署；年龄二十和二十一用不同表 | 州中心规章所列文书与主体条件，成员具行为能力、非机构住民、本人和经办人签妥且已给其余说明，不推出联邦分担或实体准做
theorem consentAccess :
  let f := fun (age form : Nat) (written spoken interpreter signature free : Bool) =>
    decide (18 ≤ age ∧ form = if age < 21 then 18 else 21) &&
      free && ((written && spoken) || (interpreter && signature))
  f 17 18 true true false false true = false ∧ f 20 18 false true true true true = true ∧
  f 20 21 true true true true true = false ∧ f 21 21 true false true false true = false ∧
  f 21 21 true true false false true = true ∧ f 21 21 true true false false false = false := by decide

--@ 7052 7051 | 同意普通三十至一百八十日，早产例外还须距预产期三十日，紧急腹部手术另测七十二小时；禁止时点仍否定自愿 | 相互排他的三情形，日和小时按各自单位，急例远低于一百八十，禁止时点包含临产分娩、正在寻求或进行终止妊娠或影响意识，非医疗意见
theorem consentTime :
  let f := fun (premature emergency barred : Bool) (days hours expected : Nat) =>
    !barred && (if premature then decide (hours ≥ 72 ∧ expected ≥ 30)
    else if emergency then decide (hours ≥ 72) else decide (30 ≤ days ∧ days ≤ 180))
  f true false false 3 72 29 = false ∧ f true false false 3 72 30 = true ∧
  f false true false 2 71 0 = false ∧ f false true false 3 72 0 = true ∧
  f false false false 180 4320 0 = true ∧ f false false false 181 4344 0 = false ∧
  f false false true 30 720 0 = false := by decide

--@ 7054 7048 | 中心档案完整不等于每一笔报账都附已完成证明，两个会员分别申报时缺任一份均不能同时满足 | 仅按FAS-28文本，固定两名会员各一笔本可给付、外科医师已分别完成CPA-2，其他医师规则和实体法独立，非医院门诊、未裁定电子报账做法
theorem separateForms :
  let f := fun (complete one two : Bool) => (complete && one,complete && two,complete && one && two)
  f true true false = (true,false,false) ∧ f true false true = (false,true,false) ∧
  f false true true = (false,false,false) ∧ f true true true = (true,true,true) := by decide

--@ 7055 7057 7058 | 州外足病医师非急诊的邻州分支须列州、距界五十英里内与会员住相邻地区，获准州外居住或急诊各另开一路，均保留执照与参与要求 | 当地有照，普通会员资格、450章服务日参与或替代资格另给；州外居住批准照固定库旧机关名称，里程边界按包含五十
theorem podiatristBorder :
  let f := fun (listed : Bool) (miles : Nat) (near emergency approved member license participates : Bool) =>
    member && license && participates && (emergency || approved || (listed && near && decide (miles ≤ 50)))
  f true 50 true false false true true true = true ∧
  f true 51 true false false true true true = false ∧
  f true 49 false false false true true true = false ∧
  f false 90 false true false true true true = true ∧
  f false 90 false false true true true true = true ∧
  f true 10 true true true true false true = false := by decide

--@ 7059 7063 7065 | 独立卫生足护理即使记载本人不能或自理危险，养老院住民仍不得拆报；初诊费已含必要缓解治疗 | 限一般非特殊排限路径，完整记录与手册条件另足，初诊另计为独立案型的附加请求
theorem hygiene :
  let f := fun (unable hazard recorded resident initial : Bool) =>
    ((unable || hazard) && recorded && !resident,!initial)
  f true false true true false = (false,true) ∧ f false true true false true = (true,false) ∧
  f true true false false false = (false,true) ∧ f false false true false true = (false,false) := by decide

--@ 7060 7068 7065 | 限次内的有限门诊与独立治疗同日同址取高费不相加，门诊费取通常、实收、表价三低；三十日有一次则失去第二次资格 | 选非小手术和非内镜，非全包，治疗费已依价目算出且不属门诊已包项目，三十日次数含本次，非个案估价，按给定费表，仅测列示规则
theorem sameLocation :
  let f := fun (visits usual charged schedule procedure : Nat) =>
    let visit := min usual (min charged schedule)
    if visits ≤ 1 then max procedure visit else procedure
  f 1 80 90 100 50 = 80 ∧ f 1 90 75 80 90 = 90 ∧
  f 1 95 110 90 60 = 90 ∧ f 2 95 110 90 60 = 60 := by decide

--@ 7061 7064 7063 | 足病未列码和个案均有一般报告要求，手术个案另加手术记录；交报告不顶替逐日期完整病历 | 一般报告或出院小结已含必要项目，个案另须病况与时长，结论为文书门槛
theorem surgicalReport :
  let f := fun (ic unlisted surgical basic detail notes chart : Bool) =>
    (!(ic || unlisted) || basic) && (!ic || (detail && (!surgical || notes))) && chart
  f true false true true true false true = false ∧
  f true false false true true false true = true ∧
  f false true true true false false true = true ∧
  f false true false false true true true = false ∧
  f false false false true true true false = false := by decide

--@ 7062 7063 7070 7069 | 足病检查或检验发现系统病须告知和记载转介；医师自行申报的化验须诊室实施分析，影像另要诊室摄取冲读和设备认可 | 检出足以触发者，检验与放射均符合专业及必要条件、已获所需授权；分列诊室与外部实验室，不推外送一概不付
theorem referralRecord :
  let f := fun (inform record performed analyze office developed readHere approved : Bool) =>
    (inform && record,performed && analyze,office && developed && readHere && approved)
  f true false true true true false true true = (false,true,false) ∧
  f true true true false true true true true = (true,false,true) ∧
  f false true true true true true true false = (false,true,false) ∧
  f true true true true true true true true = (true,true,true) := by decide

--@ 7067 7046 7074 | 中心内足病重建须适格医生在场及获指定必要性认定，儿童排限授权不替代在场；中心另列授权时排事后补办 | 事批必要，医生已刷手，主要阶段在场单给，固定儿童必要、非试验。两份授权分列条件不表示实际必须签发两份
theorem reconstruct :
  let f := fun (present reconstructivePA childPA centerPrior : Bool) =>
    (present && reconstructivePA,childPA,present && reconstructivePA && childPA && centerPrior)
  f false true true true = (false,true,false) ∧ f true true false true = (true,false,false) ∧
  f true false true false = (false,true,false) ∧ f true true true true = (true,true,true) := by decide

--@ 7056 7073 7387 | 足病开鞋服务须列明并随附表格，矫形鞋与足部矫正器塑形材料未单列；兼属糖尿病治疗鞋还核分类清单和代码 | 假定并行适用442.408，非对所有鞋扩张。矫正器限支撑或适应足部且改善功能者，材料单收费独立问
theorem shoeForm :
  let f := fun (listed form diabetic product coded shoe supports improves : Bool) =>
    (listed && form && (!diabetic || (product && coded)),shoe || (supports && improves))
  f true true true false true true false false = (false,true) ∧
  f true true false false false false true true = (true,true) ∧
  f true false true true true false true false = (false,false) ∧
  f false true false true true true false false = (false,true) := by decide

--@ 7072 7061 | 足病诊室口服项目一般需先批、两类明文例外仍不能拆常规已包费用，个案估价另须取得进价发票和报告 | 所选为手册已列口服、其他排除均否，例外指口服疫苗或放射药，价目和附件并无临床判断
theorem officeCharge :
  let f := fun (routine exception prior ic invoice report : Bool) =>
    !routine && (exception || prior) && (!ic || (invoice && report))
  f false true false true true true = true ∧ f true true false false true true = false ∧
  f false false true true false true = false ∧ f false false false false true true = false ∧
  f false false true false false false = true := by decide

--@ 7096 7098 7099 | 州外独立听力师须参加本州项目，发证州不足任一最低条件时还需专业认证，州内外提供者条件不取代会员保障 | 英文所指本州为执业州。州外仅核参与，不论支付，未发照州只核职业认证不强造当地牌照，其他行政条件已足
theorem audioCertification :
  let f := fun (participates issues licensed minimum academic certificate eligible : Bool) =>
    let fit := participates && (!issues || licensed) && ((issues && minimum && academic) || certificate)
    (fit,fit && eligible)
  f true false false false false true true = (true,true) ∧
  f true false false false false false true = (false,false) ∧
  f true true true true false false true = (false,false) ∧
  f true true false true true true true = (false,false) ∧
  f true true true true true false false = (true,false) := by decide

--@ 7097 7110 7103 | 左右各一次单耳配适相隔六个月仍合并一个双耳费，超过六个月才分；六十个月内同耳重复或单价超手册、列举替换各自触发事批 | 同会员两耳，间隔为完整日历月，配适和交付同日。是否同耳超频另按已往史核；替换为遗失等明列事由，其他指定服务排除
theorem hearingPair :
  let f := fun (gap cost threshold : Nat) (overPerEar replacement : Bool) =>
    (if gap ≤ 6 then 1 else 2,overPerEar || replacement || decide (cost > threshold))
  f 6 100 100 false false = (1,false) ∧ f 7 100 100 false false = (2,false) ∧
  f 6 101 100 false false = (1,true) ∧ f 4 80 100 false true = (1,true) ∧
  f 7 90 100 true false = (2,true) := by decide

--@ 7109 7108 7105 | 普通助听器租借不付与购买中必要借用已包可并存；儿童排限另需必要性及授权 | 排其他非付项目，第二列是已购且确需的临借能否另收费，第三列只检儿童特别路径，未推任何非付物可获给付
theorem loanAndRental :
  let f := fun (rent included charged necessary child prior : Bool) =>
    (!rent,!(included && charged),necessary && child && prior)
  f true false true true true false = (false,true,false) ∧
  f false true true true true true = (true,false,true) ∧
  f false true false true false true = (true,true,false) := by decide

--@ 7101 7102 7104 7107 | 普通独立程序取惯收与表价之低，已包项不能拆，个案估价需另依专业因素，申报仍按手册第五章 | 示例给出个案金额作为依时间、技能、病况及支付惯例评出的值，不建模裁量金额，假设个案无单独表价，零代表本例不独立列账
theorem audioFee :
  let f := fun (separate ic manual : Bool) (usual rate assessment : Nat) =>
    if separate && manual then (if ic then assessment else min usual rate) else 0
  f true false true 100 80 90 = 80 ∧ f true true true 100 80 90 = 90 ∧
  f false true true 100 80 90 = 0 ∧ f true false false 75 80 90 = 0 ∧
  f true false true 75 80 90 = 75 := by decide

--@ 7108 7111 | 两位听力师联合评估需医师建议、首位判断必要、充分记录且双方均使用正确修饰码，完整支付时各半 | 数额取偶数整分，零代表不能推出足额，实际减付或拒付未决，资料齐含下单和发放日期等
theorem dualEvaluation :
  let f := fun (physician need record a b : Bool) (total : Nat) =>
    if physician && need && record && a && b then (total / 2,total / 2) else (0,0)
  f true true true true true 120 = (60,60) ∧ f true true true false true 120 = (0,0) ∧
  f true true false true true 120 = (0,0) ∧ f true true true true false 120 = (0,0) ∧
  f false true true true true 120 = (0,0) := by decide

--@ 7198 7201 7202 7203 | 州内外治疗者提供前均须号、资料变动十四日内书面，州外另须本州项目和执照良好；新参加非联邦物理治疗者并非唯一可突检者 | 其他通则给定，州外条件含450.109，均为已参加者；专项触发限未参加Medicare的新物理治疗者，通用触发已行使裁量，不推必须突检
theorem unannounced :
  let f := fun (general number written : Bool) (day : Nat) (state newPT medicare discretion : Bool) =>
    let base := general && number && written && decide (day ≤ 14)
    (base,base && state,(newPT && !medicare) || discretion)
  f true true true 14 false true false false = (true,false,true) ∧
  f true true true 15 true false true true = (false,false,true) ∧
  f true true true 14 true true true false = (true,true,false) ∧
  f false true true 0 true false false false = (false,false,false) := by decide

--@ 7203 7214 7211 | 营业时间有人不补会员不能进入或证照不可见，履行到访义务仍不补受监督服务记录和逾期交审 | 固定已挂牌且全证有效，资料与利用审查已要求，示例规定第八日截止，专业治疗师仍对受监督服务负责
theorem siteVisit :
  let f := fun (staff accessible visible visit data complete : Bool) (received : Nat) =>
    (staff && accessible && visible,visit && data && decide (received ≤ 8),complete)
  f true false true true true false 8 = (false,true,false) ∧
  f true true false true true true 9 = (false,false,true) ∧
  f true true true false true true 8 = (true,false,true) ∧
  f true true true true true true 8 = (true,true,true) := by decide

--@ 7204 7205 7212 | 获监督合格助理须用参保监督者编号，监督不能补无证学生、非医疗或间接服务，339章费率不消灭这些限制 | 助理申报路径，列入治疗类型，服务和资质单独核，费率仅问是否走本条引用，非劳务分类
theorem supervised :
  let f := fun (licensed monitored properID direct medical : Bool) (chapter : Nat) =>
    (licensed && monitored && properID && direct && medical,decide (chapter = 339))
  f false true true true true 339 = (false,true) ∧
  f true true false true true 339 = (false,true) ∧
  f true true true false true 339 = (false,true) ∧
  f true true true true true 317 = (true,false) ∧
  f true true true true true 339 = (true,true) := by decide

--@ 7206 7207 7210 | Medicare认证长期机构场所，拒赔且所需授权到位并不排除机构已付报酬禁项；政府薪酬有业余增收例外 | 所需事批均触发且另核；联邦未保障或已提交被拒，私费惯例等满足，排其他不付
theorem moonlighting :
  let f := fun (paid government outsideHours covered refused pa : Bool) =>
    !paid && (!government || outsideHours) && (!covered || refused) && pa
  f true false false true true true = false ∧ f false true true true true true = true ∧
  f false true false false false true = false ∧ f false false false true false true = false ∧
  f false false false false false true = true ∧ f false true true true true false = false := by decide

--@ 7208 7209 7211 7207 | 初评相对于同一首单仅一次且先于治疗；同日评估不得拆计治疗，续签周期允许计划或处方签字但归档另核 | 纸质抬头、专业人员与所有报告合规，先后以序号，服务日另给，续签在持续服务期第六十日另核，不将计划等同已取得处方归档
theorem renewals :
  let f := fun (rx evalDay start count : Nat) (sameDay prescription plan saved : Bool) =>
    (decide (rx < evalDay ∧ evalDay < start ∧ count ≤ 1),!sameDay,prescription || plan,saved)
  f 1 2 3 1 false false true false = (true,true,true,false) ∧
  f 1 2 3 2 false true false true = (false,true,true,true) ∧
  f 1 2 3 1 true false false false = (true,false,false,false) ∧
  f 1 2 2 1 true true true true = (false,false,true,true) := by decide

--@ 7210 6604 6610 | 治疗师十二个月不并评估，家庭医疗按日历年并评估，二十次治疗加一次初评与跨年二十一次可使授权判断双向分离 | 只看同类物理治疗的平行场景，年初至今属于给定十二个月窗口，旧次数不含本年，评估均在本年，治疗师组访也计入，家庭案只给个人治疗，其他条件和事由另核
theorem therapyWindows :
  let f := fun (old visits evaluations : Nat) =>
    (decide (visits + old > 20 ∨ evaluations > 2),decide (visits + evaluations > 20))
  f 0 20 1 = (false,true) ∧ f 2 19 1 = (true,false) ∧
  f 0 15 3 = (true,false) ∧ f 0 19 1 = (false,false) ∧ f 1 20 1 = (true,true) := by decide

--@ 7210 6604 | 固定至多两项本年评估，两个物理治疗数量触发器对任意本年访视数完全相同当且仅当上年结转计入的访视数等于评估数 | 结转仅指给定十二个月中落在上年的治疗，本年评估均计入家庭医疗，排额外事由，比较数学阈值不认定实际都可交付
theorem evaluationOffset (old evaluations : Nat) (he : evaluations ≤ 2) :
  (∀ visits : Nat, (visits + old > 20 ∨ evaluations > 2) ↔ visits + evaluations > 20) ↔
    old = evaluations := by
  constructor
  · intro h
    have h1 := h (20 - evaluations)
    have h2 := h (20 - old)
    omega
  · intro h n
    omega

--@ 7213 7207 7210 | 个别和小组治疗各一次不是总共一次；独立治疗者日限与儿童排限事批不应混为一条门槛 | 固定当日无评估、服务必要，年内次数另核且未触发其他授权，儿童授权字段专为越服务限制设置
theorem dailySessions :
  let f := fun (one group : Nat) (child approved : Bool) =>
    (decide (one ≤ 1 ∧ group ≤ 1),decide (one + group ≤ 1),child && approved)
  f 1 1 false false = (true,false,false) ∧ f 2 0 true true = (false,false,true) ∧
  f 0 1 true false = (true,true,false) ∧ f 0 2 true false = (false,false,false) := by decide

--@ 7215 6769 | 同为治疗与耐用品提供者，向第三方支付治疗转介费的对象和耐用品原文矫形对象不一定重合，面向会员的双业务利诱可同时触发 | 双重登记，已付费给转介者，利诱同时为留聘两种服务，按409.431原文对象作压力测试，不从差异推任一转介费合法
theorem multipleRoles :
  let f := fun (therapy orthotic gift : Bool) => (therapy || gift,orthotic || gift)
  f true false false = (true,false) ∧ f false true false = (false,true) ∧
  f false false true = (true,true) ∧ f false false false = (false,false) := by decide

--@ 7184 7193 7305 7313 7194 | 诊断和放射肿瘤中心逐程序核监督等级，诊室组内全程可即到的直接监督不等于亲临同室；诊断中心睡眠检验另核医师及技术员 | 逐项选定两个不同事例，前者要求直接、后者要求亲临，非认定各章恒定等级。现场方式，亲临者也立即可用；睡眠另已满足目的要求
theorem physicianLevel :
  let f := fun (suite ready sameRoom board certified registered : Bool) =>
    let direct := suite && ready
    (direct,sameRoom,direct && board && (certified || registered))
  f true true false true false true = (true,false,true) ∧
  f true true true false true true = (true,true,false) ∧
  f true true true true true false = (true,true,true) ∧
  f true false false true true true = (false,false,false) := by decide

--@ 7191 7186 | 监督医师兼治疗者仍须无转介禁止，预设条件满足或另有新单才做加项，电话指令须双方留痕，实际实施机构才可申领 | 固定监督医师在本次会诊并利用结果才算治疗，条件单已明确第二项与触发值，电话新单同样由有权人作出，机构参与、监督已足
theorem conditionalOrder :
  let f := fun (treat prohibited conditional matchesValue newOrder caller site performed : Bool) =>
    (treat && !prohibited, (conditional && matchesValue) || newOrder,caller && site && performed)
  f true false true true false true true true = (true,true,true) ∧
  f true true true true false true true true = (false,true,true) ∧
  f true false true false false true true true = (true,false,true) ∧
  f true false false false true false true true = (true,true,false) ∧
  f false false false false false true true false = (false,false,false) := by decide

--@ 7183 7195 7196 7304 7314 7315 | 必要且适当的保健目的仍受实验性限制；诊断中心另排司法用途，放射肿瘤中心的机构合同排除以重复获偿为条件 | 仅对照给付范围，双重用途给定，未把无一章明禁认作他章许可。双酬为同一患者相关职务，固定具所列付费合同才有此排项
theorem doublePayment :
  let f := fun (needed allowed experimental forensic contract dual : Bool) =>
    let base := needed && allowed && !experimental
    (base && !forensic,base && !(contract && dual))
  f true true false true false false = (false,true) ∧
  f true true false false true false = (true,true) ∧
  f true true false false true true = (true,false) ∧
  f true true true false false false = (false,false) ∧
  f false true false false false false = (false,false) := by decide

--@ 7185 7189 7306 7310 7317 | 诊断与放射肿瘤各自被指定事批时不得补办，放射儿童排限项也查授权，双方会员保障另核 | 诊断已触发指定，放射项在通常指定或儿童超限路径择一，均属必要项目，先后按事件序号
theorem centerAuthorizations :
  let f := fun (diagEligible radEligible tagged child : Bool) (idtf rad service : Nat) =>
    (diagEligible && decide (idtf < service),radEligible && (tagged || child) && decide (rad < service))
  f true true true false 3 5 4 = (true,false) ∧
  f true true false true 5 3 4 = (false,true) ∧
  f true false true true 1 1 3 = (true,false) ∧
  f false true true false 1 2 3 = (false,true) := by decide

--@ 7187 7190 7192 7308 7312 | 诊断中心通常取低费、拆项须其余未做，两中心诊断总费含专业技术且管理监督不另计；已启动无法完成才进入复核酌付 | 两个中心分别检诊断类项目的同一附加收费，诊断中心另选SP项目检独立性。复核列是资格、不涉及给付数
theorem centerPrice :
  let f := fun (usual maximum : Nat) (rest admin professional began failed reviewed : Bool) =>
    (if rest then 0 else min usual maximum,!(admin || professional),began && failed && reviewed)
  f 20 15 true true false true true true = (0,false,true) ∧
  f 20 15 false false true false false true = (15,false,false) ∧
  f 16 20 false false false true true false = (16,true,false) ∧
  f 20 17 false false false true true true = (17,true,true) := by decide

--@ 7188 7309 7311 7316 | 未列码两类中心均走个案描述，放射肿瘤另有明列需报告而非个案的情形，保留六年病历不能顶替交报告 | 假设已用正确未列码，报告布尔指合格描述及书面一般报告或出院小结，记录须具相应书单签名与结果，期限仅436.417
theorem centerDescription :
  let f := fun (unlisted ic designated report record : Bool) (years : Nat) =>
    (!(unlisted || ic) || report, !(unlisted || ic || designated) || report,
     record && decide (years ≥ 6))
  f false false true false true 6 = (true,false,true) ∧
  f true false false false true 6 = (false,false,true) ∧
  f true false false true true 5 = (true,true,false) ∧
  f false true false true false 6 = (true,true,false) ∧
  f false true false true true 6 = (true,true,true) := by decide

--@ 7366 7368 7369 7370 | 州界五十英里内脊医近邻路径须更便利，超过五十需事前批准且较不便利不予批准，等便在两句结果不同；无发照州须合法执业 | 固定列州和会员近邻，唯一对照为参保州内办公室，便利取分越大越便，普通行政及本州项目已足，远支只检明确门槛，不推等便应批
theorem accessDistance :
  let f := fun (miles other here : Nat) (issues license lawful medicare member prior : Bool) =>
    let fit := (if issues then license else lawful) && medicare && member
    (fit && decide (miles ≤ 50 ∧ here > other),fit && decide (50 < miles ∧ here ≥ other) && prior)
  f 50 5 5 true true true true true false = (false,false) ∧
  f 51 5 5 true true true true true true = (false,true) ∧
  f 51 5 4 true true true true true true = (false,false) ∧
  f 51 5 6 true true true true true false = (false,false) ∧
  f 50 5 6 false false true true true false = (true,false) ∧
  f 50 5 6 false false true false true false = (false,false) := by decide

--@ 7367 7371 7372 7375 7374 | 现场受聘或签约脊医本人合格服务由已登记中心申报；影像另须同处冲读并分开申报，不能套用诊所地点 | 成员确需，场所限合格社区中心或本人诊室，诊室随医师自行申报。普通就诊和影像按同一主体分别测试
theorem communityImaging :
  let f := fun (center engaged billedByCenter personal processedThere separate : Bool) =>
    let site := personal && ((center && engaged && billedByCenter) || (!center && !billedByCenter))
    (site,site && processedThere && separate)
  f true true true true false true = (true,false) ∧
  f true true false true true true = (false,false) ∧
  f true true true true true true = (true,true) ∧
  f false false false true true false = (true,false) ∧
  f true true true false true true = (false,false) := by decide

--@ 7372 7379 | 同日治疗和就诊有显著独立性例外，但合计超过二十次仍需事批，儿童越限授权在另一列独立核 | 日历年次数含当次，不含影像，已固定同一脊医同日两项、必要且登记，儿童服务限制豁免仅列入口，未代替同日计费解释
theorem chiropracticTotal :
  let f := fun (visits treatments : Nat) (independent prior child : Bool) =>
    (independent && (decide (visits + treatments ≤ 20) || prior),child && prior)
  f 10 10 true false false = (true,false) ∧ f 10 11 true false true = (false,false) ∧
  f 1 19 false true true = (false,true) ∧ f 10 11 true true false = (true,false) := by decide

--@ 7373 7377 7378 | 脊医电话先报仍须书报，电话和病历不得另收费，六年留档亦不能取代发给首诊医生的书面报告 | 有明确主诊或PCC，首报已电话，其他合规另给，年数为服务后完整年，仅检本章最低期限
theorem followReport :
  let f := fun (written callBilled fileBilled : Bool) (years : Nat) =>
    (written,!(callBilled || fileBilled),decide (years ≥ 6))
  f false false false 6 = (false,true,true) ∧ f true true false 6 = (true,false,true) ∧
  f true false true 7 = (true,false,true) ∧ f true false false 5 = (true,true,false) := by decide

--@ 7610 7611 7613 7612 | 州内独立生育中心排医院牌照下机构及个人或团体诊室，另须执照认可和逐址申请，服务日参与与会员资格独立 | 两处州内营业地点已具一般资质，均依法经营，执照为DPH生育中心、认可为CABC，未审州外路径
theorem birthSites :
  let f := fun (hospital office clinic accredited first second today member : Bool) =>
    let provider := !hospital && !office && clinic && accredited && first && second
    (provider,provider && today && member)
  f false false true true true false true true = (false,false) ∧
  f false false true true true true false true = (true,false) ∧
  f true false true true true true true true = (false,false) ∧
  f false true true true true true true true = (false,false) ∧
  f false false true true true true true true = (true,true) := by decide

--@ 7611 7616 7617 7618 | 低危分娩与转院前照护分别列明，居家不在中心支付内，局麻在资质范围有允许文字而全身或区域另排 | 中心内外对应的两类必要服务分案，低风险已按定义判断，第二列只测范围内局麻规定，第三列为给付排项，不以许可推单独付费
theorem lowRisk :
  let f := fun (low beforeTransfer home scope localOnly generalOrRegional : Bool) =>
    ((low || beforeTransfer) && !home && scope,scope && localOnly,generalOrRegional || home || !scope)
  f false true false true true false = (true,true,false) ∧
  f true false true true false false = (false,false,true) ∧
  f true false false true false true = (true,false,true) ∧
  f true false false false true false = (false,false,true) := by decide

--@ 7614 7615 7618 | PCC计划不要求独立生育中心转诊，但儿童必要排限授权和费率适用不能据此省略 | 限PCC，第一列核无转诊不阻却此项，第二列检查特殊排限给付入口及355章，不求具体金额
theorem birthReferral :
  let f := fun (pcc referral eligible necessary prior : Bool) (chapter : Nat) =>
    (pcc || referral,eligible && necessary && prior && decide (chapter = 355))
  f true false true true false 355 = (true,false) ∧
  f true false true true true 355 = (true,true) ∧
  f true true true true true 350 = (true,false) ∧
  f true true false true true 355 = (true,false) := by decide

--@ 6638 6676 6624 | 社区中心非强制成人日间项目现场提供时须通知加该类参保，转介要书面协议和跟进，临时认证可留翻译缺口但不能用来省略项目资质 | 已核其余认证条件，现场日间照护供应者须含DPH许可，人员与申报路径合规给定，转介派给参与者由其自行申报，临证仅限合同按通知期限届满
theorem provisional :
  let f := fun (languageGap otherGap endsOnTime site notice program license contract follow : Bool) =>
    let route := if site then notice && program && license else contract && follow
    (!languageGap && !otherGap,languageGap && !otherGap && endsOnTime,route)
  f true false true true true false true false false = (false,true,false) ∧
  f true false false false false false false true true = (false,false,true) ∧
  f false false true true true true true false false = (true,false,true) ∧
  f false true true false false false false true false = (false,false,false) := by decide

--@ 6674 6784 6792 6995 | 家庭计划咨询在医院门诊明列，越限时社区中心、医院门诊及家庭计划机构分别查自己服务的儿童授权，一个批准不填另两笔 | 同一人三笔独立必要且分别属于各章的服务，医院为家庭计划咨询，固定每笔各超本章服务限项，不使用一个授权跨服务，首列仅测医院通常路径有无列明咨询
theorem programSpecific :
  let f := fun (counseling child chc hospital agency : Bool) =>
    (counseling,child && chc,child && counseling && hospital,child && agency)
  f true true true false false = (true,true,false,false) ∧
  f true true false true false = (true,false,true,false) ∧
  f true true false false true = (true,false,false,true) ∧
  f true false true true true = (true,false,false,false) := by decide

--@ 6885 6886 6889 | 非急性层级滞院可走行政日必要路径，规律安置努力和记录均要，事故住院通知本地办公室不能由已有给付路径替代 | 按已确认独立住院事由、遵守出院计划标准，等待去铅或社区服务仅是例子，未把等待本身当作必要性。第二列为已触发通知是否履行
theorem waitingDay :
  let f := fun (medical otherNeed efforts records accident notified : Bool) =>
    (medical || (otherNeed && efforts && records),!accident || notified)
  f false true true true true false = (true,false) ∧
  f false true true false true true = (false,true) ∧
  f false true false true false false = (false,true) ∧
  f true false false false true true = (true,true) := by decide

--@ 7625 | 医疗暂住项目不良事件通常从发现起二十四小时，假日分支看发生日不看发现日；出院到收容所或街头须说明替代努力 | 固定已要求交出院报告且地点均已列，假日含周末，次工作日按实际日历输入，发现早于期限，按假日条特别读取，不断言其他规则无冲突
theorem respite :
  let f := fun (occurredHoliday : Bool) (elapsed : Nat) (nextBusiness shelter street efforts : Bool) =>
    ((if occurredHoliday then nextBusiness else decide (elapsed ≤ 24)),!(shelter || street) || efforts)
  f false 24 false true false false = (true,false) ∧
  f false 25 true false true true = (false,true) ∧
  f true 40 true false false false = (true,true) ∧
  f true 40 false false true false = (false,false) := by decide

--@ 2813 2815 2816 | 麻州71条机构的续期申请可全员签或一名签者认证余人收副本，届满日提交仍在期内；只检无证运营禁令的申请入口 | 非移转，适用续期，不把有效提交当作续证获准。申请用表及其他资料足，首列仅问截至届满日，第二列问当时是否走本地文义任一路
theorem renewalSigners :
  let f := fun (valid allSigned one certifies : Bool) (day expiration : Nat) =>
    let timely := decide (day ≤ expiration)
    (timely,valid || (timely && (allSigned || (one && certifies))))
  f false false true true 30 30 = (true,true) ∧
  f false false true false 30 30 = (true,false) ∧
  f false true false false 31 30 = (false,false) ∧
  f true false false false 28 30 = (true,true) := by decide

--@ 2817 2819 2820 | 受理的费用关与发证的分级消防双证、适格审查分开，四级用安全检查机关而另一张仍由当地消防长出 | 甲乙版本共通部分，非移转的常规初请，其他申报资料完整且补件已交，假定设施检查合规，第一列只检受理、第二列叠加发证前提
theorem inspectionAuthorities :
  let f := fun (paid fourth department inspector town suitable : Bool) =>
    (paid,paid && (if fourth then inspector else department) && town && suitable)
  f true true true false true true = (true,false) ∧ f true true false true true true = (true,true) ∧
  f true false true false false true = (true,false) ∧ f true false true false true false = (true,false) ∧
  f false false true true true true = (false,false) := by decide

--@ 2818 2820 | 旧库所有权性权利与原件占用权替代项在所有人身上无差，实质合规与完全合规阈值另可使最窄差异发生 | 旧版一般批准的合规暂取完全合规读法，对读第1588期第六页。四项独立认定均外给，未认定租赁足够或旧法必须零瑕疵
theorem occupancyVersion :
  let f := fun (owner ownership occupancy full substantial : Bool) =>
    ((owner || ownership) && full,(owner || occupancy) && substantial)
  f false false true true true = (false,true) ∧ f true false false true true = (true,true) ∧
  f true true true false true = (false,true) ∧ f false false false true true = (false,false) := by decide

--@ 2819 | 原件初步受理另列合理追补件，而移转新申请代证条内仍只引前三项；若必先受理，漏列追补件在最终交集冗余 | 固定旧库与第1588期前三项均满足同一布尔，后者A4另外立项，法定适格审查另给，不推申请未经受理即可运营，非对旧库资料总括的否定
theorem additionalInformation (three extraInfo fit : Bool) :
  let accepted := three && extraInfo
  let bridge := three && fit
  ((bridge = true ∧ accepted = false) ↔ three = true ∧ fit = true ∧ extraInfo = false) ∧
  ((accepted && bridge) = (accepted && (bridge && extraInfo))) := by
  cases three <;> cases extraInfo <;> cases fit <;> decide

--@ 2814 2825 | 给定机关确认迫近危险，固定库可令限收与第1588期非暴发B项须令的差集恰是已认危险却未发令；先行通知纠正仅约束无危险一般支 | 只查本款文字，非暴发或聚集；指定生效，令限收或停收均算下令。未达危险时已确认适用重大不合规，其他发令手续与时点均满足
theorem hazardDuty (finding notice chance issued : Bool) :
  let snapshot := !issued || finding || (notice && chance)
  let updated := snapshot && (!finding || issued)
  ((snapshot = true ∧ updated = false) ↔ finding = true ∧ issued = false) ∧
  (updated = true → snapshot = true) := by
  cases finding <;> cases notice <;> cases chance <;> cases issued <;> decide

--@ 2825 | 按旧库撤令的两择读法，危险已消但仍未恢复实质合规可以触发；现原件普通危险命令改取两项，暴发专项撤令另列 | 危险认定后命令，行政首长已作相应事实判断，原件B或D依发令根据分案，不裁定两条重叠优先，触发为尽快撤令而非自动解除
theorem resumption :
  let f := fun (substantial gone : Bool) =>
    (substantial || gone,substantial && gone,gone)
  f false true = (true,false,true) ∧ f false false = (false,false,false) ∧
  f true true = (true,true,true) := by decide

--@ 6858 7350 | 同一日训练，按授权期前六周与按新护士首班后六周可以错位；机构另需口头同意，独立护士执教方不得用受训单位 | 固定新承接个别成员且需要其家庭专门训练，施教者为熟悉成员的家人，周数从一开始，无整周边界争议，最后一列另检独立施教者
theorem trainingWeeks :
  let f := fun (authorizationWeek shiftWeek : Nat) (oral instructorClaims : Bool) =>
    (decide (authorizationWeek ≤ 6),decide (shiftWeek ≤ 6) && oral,!instructorClaims)
  f 7 2 true true = (false,true,false) ∧ f 6 5 false false = (true,false,true) ∧
  f 6 6 true false = (true,true,true) ∧ f 8 7 true false = (false,false,true) := by decide

--@ 6862 7342 | 仅因其他照护变更而需要调整时频，独立路径须一方联系，机构路径仅写可以，医疗需求变化则两路都要求供应者联系 | 调整和复查请求分别按对应条款给出，限两个原因择一。第一个布尔表示医疗需求变动，不表示审查结果
theorem contactDuty (medical provider member : Bool) :
  let indep := if medical then provider else (provider || member)
  let agency := if medical then provider else true
  ((indep = false ∧ agency = true) ↔ medical = false ∧ provider = false ∧ member = false) ∧
  (medical = true → (indep = provider ∧ agency = provider)) := by
  cases medical <;> cases provider <;> cases member <;> decide

--@ 6858 | 独立护士十二小时以上的两条十六小时路径有不同附随条件，仍不突破连续七日六十小时上限 | 二十四小时内，已有授权可用，紧急且无其他受训照护人或本人代理已向机关确认含期限，前者次工作日前说明，后者余八小时不另工作且有含不另求职的签证。只测时长和通知，非推必付加班
theorem extendedShift :
  let f := fun (hours seven : Nat) (urgent nobody notice confirmed rest attested : Bool) =>
    let extended := (urgent && nobody && notice) || (confirmed && rest && attested)
    decide (seven ≤ 60) && (decide (hours ≤ 12) || (decide (hours ≤ 16) && extended))
  f 12 60 false false false false false false = true ∧
  f 16 60 true true true false false false = true ∧
  f 16 60 true true false false true true = false ∧
  f 15 60 false false false true true true = true ∧
  f 16 61 true true true true true true = false ∧
  f 17 60 true true true false false false = false ∧
  f 14 56 false false false true true false = false := by decide

--@ 6974 | 四项均有选择余量时漏总量筛子多放五组，分别为四组三象限和一组四象限 | 位掩码零至十五顺次表示四象限，余条件均过，同类同日诊室场景，只看两个象限上限
theorem quadCensus :
  let count := fun (k : Nat) => k % 2 + (k / 2) % 2 + (k / 4) % 2 + (k / 8) % 2
  let candidates := List.range 16
  (candidates.filter fun k => decide (count k ≤ 2)).length = 11 ∧
  (candidates.filter fun k => decide (count k = 3)) = [7,11,13,14] ∧
  (candidates.filter fun k => decide (count k = 4)) = [15] := by decide
end MA.Access65.Access
#print axioms MA.Access65.Access.hearingContrasts
#print axioms MA.Access65.Access.modificationWindow
#print axioms MA.Access65.Access.deliveryNeutral
#print axioms MA.Access65.Access.conservativeFilter
#print axioms MA.Access65.Access.jointlyLimited
#print axioms MA.Access65.Access.coVendorNeutrality
#print axioms MA.Access65.Access.unusedBalance
#print axioms MA.Access65.Access.orderXor
#print axioms MA.Access65.Access.orderComparison
#print axioms MA.Access65.Access.orderExamples
#print axioms MA.Access65.Access.strictSignature
#print axioms MA.Access65.Access.shortShift
#print axioms MA.Access65.Access.sharedNurse
#print axioms MA.Access65.Access.rollingLimit
#print axioms MA.Access65.Access.overtimeError
#print axioms MA.Access65.Access.roleScope
#print axioms MA.Access65.Access.stillEligible
#print axioms MA.Access65.Access.epsdt
#print axioms MA.Access65.Access.participation
#print axioms MA.Access65.Access.changeNotice
#print axioms MA.Access65.Access.soundness
#print axioms MA.Access65.Access.contracted
#print axioms MA.Access65.Access.assignedManager
#print axioms MA.Access65.Access.discharge
#print axioms MA.Access65.Access.refuseServices
#print axioms MA.Access65.Access.steering
#print axioms MA.Access65.Access.outOfState
#print axioms MA.Access65.Access.bundledAdmin
#print axioms MA.Access65.Access.inspection
#print axioms MA.Access65.Access.shelterCare
#print axioms MA.Access65.Access.targetedVisits
#print axioms MA.Access65.Access.dailyNeeds
#print axioms MA.Access65.Access.combinedForm
#print axioms MA.Access65.Access.intermittent
#print axioms MA.Access65.Access.supplyVendor
#print axioms MA.Access65.Access.adhReview
#print axioms MA.Access65.Access.adhChange
#print axioms MA.Access65.Access.shelterTrip
#print axioms MA.Access65.Access.inducement
#print axioms MA.Access65.Access.fleetContract
#print axioms MA.Access65.Access.transportScope
#print axioms MA.Access65.Access.transitDocuments
#print axioms MA.Access65.Access.transitGap
#print axioms MA.Access65.Access.transitClock
#print axioms MA.Access65.Access.wheelchairRoute
#print axioms MA.Access65.Access.returnJourney
#print axioms MA.Access65.Access.railFare
#print axioms MA.Access65.Access.limitedPharmacy
#print axioms MA.Access65.Access.brandCap
#print axioms MA.Access65.Access.outsideNetwork
#print axioms MA.Access65.Access.facilityLimits
#print axioms MA.Access65.Access.stepTherapy
#print axioms MA.Access65.Access.copayment
#print axioms MA.Access65.Access.auditScope
#print axioms MA.Access65.Access.patientDeclines
#print axioms MA.Access65.Access.subcontractor
#print axioms MA.Access65.Access.backup
#print axioms MA.Access65.Access.repairRoutes
#print axioms MA.Access65.Access.localDetermination
#print axioms MA.Access65.Access.deviceAuthorization
#print axioms MA.Access65.Access.communication
#print axioms MA.Access65.Access.personalAlert
#print axioms MA.Access65.Access.dischargeDates
#print axioms MA.Access65.Access.auditTriggers
#print axioms MA.Access65.Access.individualQuote
#print axioms MA.Access65.Access.pairedShoes
#print axioms MA.Access65.Access.verbalOrder
#print axioms MA.Access65.Access.referralRecipient
#print axioms MA.Access65.Access.respiratoryBorder
#print axioms MA.Access65.Access.prudentPurchase
#print axioms MA.Access65.Access.oxygenThreshold
#print axioms MA.Access65.Access.priceCliffs
#print axioms MA.Access65.Access.neutralCliff
#print axioms MA.Access65.Access.rentalCredit
#print axioms MA.Access65.Access.estimate
#print axioms MA.Access65.Access.facilityContrast
#print axioms MA.Access65.Access.retainedEvidence
#print axioms MA.Access65.Access.siteAccessibility
#print axioms MA.Access65.Access.childAge
#print axioms MA.Access65.Access.prostheticPacket
#print axioms MA.Access65.Access.discounts
#print axioms MA.Access65.Access.openPanel
#print axioms MA.Access65.Access.dentalDay
#print axioms MA.Access65.Access.dentalBilling
#print axioms MA.Access65.Access.dentalException
#print axioms MA.Access65.Access.films
#print axioms MA.Access65.Access.periodic
#print axioms MA.Access65.Access.restoration
#print axioms MA.Access65.Access.dentalAge
#print axioms MA.Access65.Access.oralSurgery
#print axioms MA.Access65.Access.opposing
#print axioms MA.Access65.Access.fearful
#print axioms MA.Access65.Access.quadrants
#print axioms MA.Access65.Access.pairProjection
#print axioms MA.Access65.Access.totalNeutral
#print axioms MA.Access65.Access.totalCost
#print axioms MA.Access65.Access.inAdvance
#print axioms MA.Access65.Access.centerRecords
#print axioms MA.Access65.Access.consentAccess
#print axioms MA.Access65.Access.consentTime
#print axioms MA.Access65.Access.separateForms
#print axioms MA.Access65.Access.podiatristBorder
#print axioms MA.Access65.Access.hygiene
#print axioms MA.Access65.Access.sameLocation
#print axioms MA.Access65.Access.surgicalReport
#print axioms MA.Access65.Access.referralRecord
#print axioms MA.Access65.Access.reconstruct
#print axioms MA.Access65.Access.shoeForm
#print axioms MA.Access65.Access.officeCharge
#print axioms MA.Access65.Access.audioCertification
#print axioms MA.Access65.Access.hearingPair
#print axioms MA.Access65.Access.loanAndRental
#print axioms MA.Access65.Access.audioFee
#print axioms MA.Access65.Access.dualEvaluation
#print axioms MA.Access65.Access.unannounced
#print axioms MA.Access65.Access.siteVisit
#print axioms MA.Access65.Access.supervised
#print axioms MA.Access65.Access.moonlighting
#print axioms MA.Access65.Access.renewals
#print axioms MA.Access65.Access.therapyWindows
#print axioms MA.Access65.Access.evaluationOffset
#print axioms MA.Access65.Access.dailySessions
#print axioms MA.Access65.Access.multipleRoles
#print axioms MA.Access65.Access.physicianLevel
#print axioms MA.Access65.Access.conditionalOrder
#print axioms MA.Access65.Access.doublePayment
#print axioms MA.Access65.Access.centerAuthorizations
#print axioms MA.Access65.Access.centerPrice
#print axioms MA.Access65.Access.centerDescription
#print axioms MA.Access65.Access.accessDistance
#print axioms MA.Access65.Access.communityImaging
#print axioms MA.Access65.Access.chiropracticTotal
#print axioms MA.Access65.Access.followReport
#print axioms MA.Access65.Access.birthSites
#print axioms MA.Access65.Access.lowRisk
#print axioms MA.Access65.Access.birthReferral
#print axioms MA.Access65.Access.provisional
#print axioms MA.Access65.Access.programSpecific
#print axioms MA.Access65.Access.waitingDay
#print axioms MA.Access65.Access.respite
#print axioms MA.Access65.Access.renewalSigners
#print axioms MA.Access65.Access.inspectionAuthorities
#print axioms MA.Access65.Access.occupancyVersion
#print axioms MA.Access65.Access.additionalInformation
#print axioms MA.Access65.Access.hazardDuty
#print axioms MA.Access65.Access.resumption
#print axioms MA.Access65.Access.trainingWeeks
#print axioms MA.Access65.Access.contactDuty
#print axioms MA.Access65.Access.extendedShift
#print axioms MA.Access65.Access.quadCensus
