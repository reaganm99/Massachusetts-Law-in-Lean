import Std
namespace MA.Access51.Access
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section15G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section191~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section24A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section46
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section47
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section49
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section5B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section7A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15A/Section9B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section8B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section1
-- https://www.mass.gov/regulations/118-CMR-200-definitions
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-300-reporters
-- https://www.mass.gov/regulations/118-CMR-400-screening-of-reports-and-referrals-to-other-agencies

/- Private facts are represented by booleans and synthetic counters only.
A yes means "passes this branch", never final payment or entitlement. -/
def sworn120 (signed applied future : Bool) (days : Nat) :=
  signed && (applied || (future && days ≤ 120))
def alternatives (citizenOrLpr ssn itin affidavit registrationApplies registration : Bool) :=
  ssn || itin || (!citizenOrLpr && affidavit) || (registrationApplies && registration)
def completer (accepted excluded : Bool) (years : Nat) (graduated equivalency record proof : Bool) :=
  accepted && !excluded && 3 ≤ years && (graduated || equivalency) && record && proof
--@ 19296 | 高中完成者路径中两类毕业证明共享三年在州就读门槛，州内同等学历不消除非移民排除项 | 末段按通常合取读法，州内就读年数、录取、州内毕业或同等、文本证明及另项材料单核，排除仅 A 至 S，未决联邦争议
theorem threeYears :
    completer true false 2 false true true true = false ∧
    completer true false 3 false true true true = true ∧
    completer true true 3 true false true true = false ∧
    completer true false 3 true false false true = false := by decide
--@ 19296 19291 | 未来申请的宣誓承诺自取得申请资格起算第120日可满足，第121日不满足；已申请声明不以未来承诺为前提 | 两处宣誓均取符合适用联邦法且已具伪证警示签名的材料，days为所承诺间隔，不从入学、提交日算
theorem affidavitLimit (n : Nat) :
    (sworn120 true false true n = true ↔ n ≤ 120) ∧
    sworn120 true false true 120 = true ∧ sworn120 true false true 121 = false ∧
    sworn120 true true false n = true ∧ sworn120 false true false n = false := by
  simp [sworn120]
def application (federal equivalent citizenOrLpr sworn : Bool) :=
  (federal || equivalent) && (citizenOrLpr || sworn)
def ccBase (approved currentlyEnrolled papers : Bool) (credits : Nat) (priorBachelorsOrEquiv : Bool) :=
  approved && currentlyEnrolled && papers && 6 ≤ credits && !priorBachelorsOrEquiv
--@ 19296 19291 | 非公民非永久居民持有效税号签发文件可在第9节四择一文本读法过关，第5B节的申请附宣誓书仍独立要求 | 假定已录取且未受 A 至 S 排除，申请州内学费与社区学院免付分开，指南可另要求统一表单，非执行裁定
theorem papersDiverge :
    completer true false 3 true false true (alternatives false false true false false false) = true ∧
    ccBase true true (application false true false false) 6 false = false ∧
    ccBase true true (application false true false true) 6 false = true := by decide
--@ 19296 19291 | 同一非公民非永久居民已交州助申请，两种文书路径分歧当且仅当无宣誓书但另有适用凭证 | 仅证明材料选项的差，不把文书充分性当居留合法性或州补助获批
theorem proofGap (s i f r e : Bool) :
    (alternatives false s i f r e = true ∧ application false true false f = false) ↔
    f = false ∧ (s = true ∨ i = true ∨ (r = true ∧ e = true)) := by
  cases s <;> cases i <;> cases f <;> cases r <;> cases e <;> decide
def partTimeAid (funded resident need publicProgram pursuing : Bool) :=
  funded && resident && need && publicProgram && pursuing
--@ 19291 19298 | 兼职路径可能符合需求资助项目一般对象却不足免费社区学院六学分门槛，已有学士也另行排除 | 已确认兼职、州内居民和需求、拨款，第9B节其他细则待核；社区学院项目限公立获批证书或副学士，既有学历含同等证书
theorem partTime :
    partTimeAid true true true true true = true ∧ ccBase true true true 5 false = false ∧
    ccBase true true true 6 false = true ∧ ccBase true true true 6 true = false := by decide
def allowance (income median : Nat) (overrideAmount : Option Nat) :=
  match overrideAmount with
  | none => decide (4 * income ≤ 5 * median)
  | some ceiling => decide (income ≤ ceiling)
def residual (bill otherAid : Nat) := bill - otherAid
--@ 19291 | 家庭收入在州中位收入125%时过默认津贴线，另设上限则适用另线；超过线并不改写基本学费资格 | 同一年度计价，默认线未四舍五入，团队假设两套标准择一，未给出当年实际部门上限或补贴数额
theorem allowanceThreshold :
    allowance 125 100 none = true ∧ allowance 126 100 none = false ∧
    allowance 126 100 (some 130) = true ∧ ccBase true true true 6 false = true := by decide
--@ 19291 | 经助学金抵扣后的州补足只对应正余额，已足额即为零 | 已具适格与拨款，bill只取本生适用费用及津贴，otherAid为依法可抵部分，不把津贴本身视为排除其他州助的原因
theorem lastDollar (bill aid : Nat) : residual bill aid = 0 ↔ bill ≤ aid := by
  unfold residual; omega
def rateCap (oldCharge newCharge priorQ3 olderQ3 : Nat) :=
  0 < oldCharge ∧ 0 < olderQ3 ∧ newCharge * olderQ3 ≤ oldCharge * priorQ3 ∧
  1000 * newCharge ≤ 1045 * oldCharge
instance (b n p o : Nat) : Decidable (rateCap b n p o) := by unfold rateCap; infer_instance
--@ 19291 | 年度调价取前两财年第三季指数之比和1.045较小者，指数涨幅只有2%时3%就超界 | 按新旧金额比而非将1.045另加到基数解释，正指数，学费和费用分别或合计的口径预先选定，无调价许可推论
theorem inflation :
    rateCap 1000 1020 102 100 ∧ ¬rateCap 1000 1030 102 100 ∧
    rateCap 1000 1045 110 100 ∧ ¬rateCap 1000 1046 110 100 := by decide
def separateCap (fees total : Nat) := 4*fees ≤ total
--@ 19291 19296 | 社区学院即使未突破年度增长率，费用占全部学生收费仍可能超过四分之一 | 第9节按理事会定义的费用，示例学费746不动、费用249升254，合计与分项增幅均在4.5%内，拟定收费先于个人豁免
theorem composition :
    rateCap 995 1000 110 100 ∧ rateCap 249 254 110 100 ∧ rateCap 746 746 110 100 ∧
    ¬separateCap 254 1000 := by unfold separateCap; decide
--@ 19296 | 仅有学费和费用两项时，费用最多占总额四分之一恰等于费用至多为学费三分之一 | 两项必须互斥穷尽，仅社区学院分支，不移植大学
theorem feeRatio (fee tuition : Nat) : separateCap fee (fee+tuition) ↔ 3*fee ≤ tuition := by
  unfold separateCap; omega
def prescribedNotice (reported promulgated : Nat) := reported + 30 ≤ promulgated
def borderPrice (resident reduced : Nat) := 3*resident ≤ 2*reduced
def borderProcedure (request space minimal impactReport timely regulations : Bool) :=
  request && space && minimal && impactReport && timely && regulations
--@ 19296 | 邻州降费的最低价为州内价一点五倍，报告应至少早于颁规三十日，不能倒算至个别批准日 | 邻州居民原价更高，已作增长评估结论与法定报送，仍属裁量，互惠寻求另核
theorem neighbor :
    borderPrice 100 150 ∧ ¬borderPrice 100 149 ∧ prescribedNotice 1 31 ∧
    ¬prescribedNotice 1 30 ∧ borderProcedure true true true true false true = false := by
  unfold borderPrice prescribedNotice; decide
def military (memberActive spouse dependent : Bool) := memberActive || spouse || dependent
--@ 19296 | 符合按令驻州条件的本人、配偶或未独立子女可经独立居民规则，三年高中不成不否定全部路径 | 配偶和子女各核被驻派者身份，子女含合格监护关系；只看入学与学费居民视同，不外推州助
theorem independentPath :
    military false true false = true ∧ military false false true = true ∧
    completer true false 2 true false true true = false := by decide

def disabilityTuition (community massClient massEligible blindClient blindEligible : Bool) :=
  community && ((massClient && massEligible) || (blindClient && blindEligible))
def adoptionRoute (age : Nat) (custodialAdoption validAdopter stateCourse graduate md : Bool) :=
  age ≤ 24 && custodialAdoption && validAdopter && stateCourse && !graduate && !md
def careRoute (inCustody18 sponsored18 : Bool) := inCustody18 || sponsored18
def status19 (custody ward laterReturn : Bool) : Option Bool :=
  if careRoute custody ward then some true else if laterReturn then none else some false
--@ 19241 19290 | 社区学院残障服务学费豁免须在同一机构兼具客户与适格身份，跨机构拼接会错误放行 | 两机构为 MassAbility 及州盲人委员会，§5A仅限定州内公立社区学院集体称谓；此段仅全额学费，不把杂费自动并入
theorem agencyPair :
    disabilityTuition true true false false true = false ∧
    disabilityTuition true false false true true = true ∧
    disabilityTuition false true true true true = false := by decide
--@ 19241 | DCF在管时的合格收养明确年龄与课程边界，24岁州资助非学分本科层课程可入，25岁或研究生、医学博士课程不入 | 年龄在同一评价时点，采已满岁数，受领主体资格由两部门按法判断，无关另一段身份
theorem adoptionBound :
    adoptionRoute 24 true true true false false = true ∧
    adoptionRoute 25 true true true false false = false ∧
    adoptionRoute 24 true true true true false = false ∧
    adoptionRoute 24 true true true false true = false := by decide
--@ 19241 | 满18岁在管或有部门赞助法定监护的事实不要求继续受照顾，后来回归者单独保留裁量 | some true 为该段明列身份，none 为可能另合格，some false 为只按这些事实未触发；非最终给付
theorem leavingCare (later : Bool) :
    status19 true false later = some true ∧ status19 false true later = some true ∧
    status19 false false true = none ∧ status19 false false false = some false := by cases later <;> decide

/- External comparison only. BHE 27-05 tuition waiver guidelines, PDF pages 19–20.
Age at the start of the academic year. All unrelated requirements held met.
Use a former foster child who remained in custody at 18 and never returned home. -/
def fosterGuideline (age : Nat) (custody noHomeReturn sponsored : Bool) :=
  ((custody && noHomeReturn) || sponsored) && age < 25
def sameAward (direct ageControls allowed : Bool) :=
  (direct = true → allowed = true) ∧ (ageControls = false → allowed = false)
--@ 19241 | 同一直接身份与年度指南年龄测试的不可同时给付区间恰为学年初已满25岁 | 对比BHE 27-05 第20页，仅假定独立身份即产生同一不可限缩给付义务、指南为硬门槛，未判定授权或优先
theorem ageClash (age : Nat) :
    (¬ ∃ issue, sameAward (careRoute true false) (fosterGuideline age true true false) issue)
      ↔ 25 ≤ age := by
  by_cases h : age < 25
  · have h' : ¬25 ≤ age := Nat.not_le.mpr h
    simp [sameAward,careRoute,fosterGuideline,h,h']
  · have h' : 25 ≤ age := Nat.le_of_not_lt h
    simp [sameAward,careRoute,fosterGuideline,h,h']
--@ 19241 | 如把第19节视为授权主管另定资格的项目对象条款，25岁同一事实可得一致的不发放方案 | 仅说明解释依赖；无关于年龄条件是否有效，不能据此拒绝申请
theorem delegatedReading :
    let g := fosterGuideline 25 true true false
    g = false ∧ sameAward (careRoute true false && g) g false := by
  simp [fosterGuideline,careRoute,sameAward]
--@ 19241 | 不把收养段24岁上限横移到紧邻的18岁身份段时，相同年龄也可能只命中后一法定身份 | 只比较固定成文法明列条件，各段用不同人，不证明同一人同时具有两种经历
theorem twoClients :
    adoptionRoute 25 true true true false false = false ∧
    status19 true false false = some true ∧ fosterGuideline 25 true true false = false := by decide
def payer (guard dcf exhaustedFederal : Bool) :=
  guard || (dcf && exhaustedFederal)
--@ 19241 | 州民兵学杂费豁免成本与两条DCF分支中先耗尽联邦补偿的顺位分开 | 输入为已获对应项目者；只取明文先后，禁止调拨第16节款作学费豁免另行适用，不排除其他协调
theorem fundingOrder :
    payer true false false = true ∧ payer false true false = false ∧
    payer false true true = true := by decide

def additionalCourse (extra preapproved transfer previousEnded : Bool) :=
  !extra || preapproved || (transfer && previousEnded)
def survivor (qualifyingDeath parentResidence admitted priorDegree lostProgress coursePass : Bool) :=
  qualifyingDeath && parentResidence && admitted && !priorDegree && !lostProgress && coursePass
def survivorItems (qualified fullTime : Bool) := (qualified,qualified && fullTime)
--@ 19242 | 未经预先批准改读另一学位的例外只在转学转专业且原项目已停止就读时可用 | 合格公立本科间转入，第一学位尚未取得，已使用一次豁免；并读不是例外
theorem transferOnly (t done : Bool) :
    additionalCourse true false t done = true ↔ t = true ∧ done = true := by
  simp [additionalCourse]
--@ 19242 | 额外项目获批或符合转入例外不消除曾获学位限制，part-time只阻却食宿、未改学费与必缴费分支 | 限因合格服役伤害死亡、州居住与学业要求均已核实的子女，无子女年龄上限，不能用入读新项目取代既有学位审查
theorem priorDegree :
    survivor true true true true false (additionalCourse true true true true) = false ∧
    survivorItems (survivor true true true false false true) false = (true,false) ∧
    survivorItems true true = (true,true) := by decide
def degreeGuide (bachelor equivalent : Bool) (associateCredits otherCredits : Nat) :=
  !bachelor && !equivalent && associateCredits + otherCredits ≤ 130
--@ 19242 19291 | 已获副学士但非学士同等者读首个学士，§19½任一既得学位排除，§5B既有学士排除与年度遗属指南学分学历两项均不排除 | 不同项目对比，前60学分加70达130，BHE 27-05第12–14页不单独产生给付权，法定排除须独立保留
theorem associateDifference :
    survivor true true true true false true = false ∧
    degreeGuide false false 60 70 = true ∧ degreeGuide false false 60 71 = false ∧
    ccBase true true true 6 false = true := by decide
def survivorTime (year : Nat) (overseasConflict support : Bool) :=
  1989 < year && (overseasConflict || support)
def guideTime (year : Nat) (overseasConflict overseasSupport : Bool) :=
  (1989 < year && overseasConflict) || (1989 ≤ year && overseasSupport)
--@ 19242 | 死亡与受伤同年、境外直接支援的日期筛查下，指南纳入而成文法共同截点读法排除的年份仅1989年 | 只比较日期。年度指南第13页g.b从1989年元旦含当日，州法after 1989管两支为解释假定；未核补充立法
theorem dateDifference (year : Nat) :
    (survivorTime year false true = false ∧ guideTime year false true = true) ↔ year = 1989 := by
  simp [survivorTime,guideTime]; omega

def grantExperience (months : Nat) (lessBranch : Bool) := 24 ≤ months || (lessBranch && months < 24)
--@ 19241 | 助教奖助先写工作两年再允许较短时段，若后一支涵盖全部较短合格工龄，单凭不足两年无法排除 | 限已在公校从事该职的州内居民，授课领域、学习、认证与服务期限另核；不把两年解读为绝对门槛
theorem shortService (n : Nat) : grantExperience n true = true := by
  simp [grantExperience]; omega

def teachingAid (funded opts lowIncome deficient workStudyAvailable usingWorkStudy replaces : Bool) :=
  funded && opts && (lowIncome || deficient) && (workStudyAvailable == usingWorkStudy) && !replaces
--@ 19239 | 低收入或基础技能欠缺任一达到显著比例可进入自愿学区路径，有勤工学生先配套，无人方走普通雇用，均不得替代现职 | 适用已认定学区和参与意愿，测经费分支，不推断有学生必雇
theorem aide :
    teachingAid true true true false true false false = false ∧
    teachingAid true true false true false false false = true ∧
    teachingAid true true true false true true true = false := by decide
def rankLoan (rank size : Nat) (honors afterCutoff qualifiedDebt related : Bool) :=
  (100 * rank ≤ 15 * size || honors) && afterCutoff && qualifiedDebt && !related
def reimbursement (months rate : Nat) (paid teaching evidenced : Bool) :=
  months ≤ 48 && rate ≤ 150 && paid && teaching && evidenced
--@ 19244 | 班级前15%与荣誉毕业二选一，1994年7月1日之后入职及非亲属贷款不可由荣誉替代 | 名次从1起、无并列、学校认证，限本科班；贷款涵盖合格学位直接开支及利息，拨款与地区限制另核
theorem honors :
    rankLoan 15 100 false true true false = true ∧ rankLoan 16 100 false true true false = false ∧
    rankLoan 16 100 true true true false = true ∧ rankLoan 1 100 true true true true = false ∧
    rankLoan 1 100 true false true false = false := by decide
--@ 19244 | 教师已付款按年举证补偿，绝对月数和月额给出7200美元上界 | 教师案例各月同额且在州内公校任教实付足额；无息贷款从毕业或终止学习计、无延期，月为单位；未互相套限额
theorem repaidBound (n r : Nat) (hn : n ≤ 48) (hr : r ≤ 150) :
    n*r ≤ 7200 ∧ reimbursement 48 150 true false true = false ∧
    reimbursement 48 150 true true true = true ∧ reimbursement 49 150 true true true = false := by
  exact ⟨Nat.mul_le_mul hn hr,rfl,rfl,rfl⟩
def repaymentSchedule (first duration : Nat) := first ≤ 6 && duration ≤ 120
--@ 19296 | 本科无息贷款的开始期限与还款计划时长独立 | 假定州内住所、获批学校、需求及本科条件已核，零延期，未定计划期限从哪日起算
theorem noInterest :
    repaymentSchedule 7 119 = false ∧ repaymentSchedule 5 121 = false ∧
    repaymentSchedule 6 120 = true := by decide
def signingPlan (years initial sumOther : Nat) :=
  3 ≤ years && 8000 ≤ initial && initial + sumOther == 20000
def annualPay (authorized working : Bool) := authorized && working
def disclosure (signed : Bool) := signed
--@ 19245 | 签约奖金两万美元至少三年首年八千起，每年仍须合格任教；得奖人姓名公开须另有书面放弃 | 已选中，资质及在麻州公校就业逐年判断，限姓名保密障碍，非签字即必须公开
theorem signing :
    signingPlan 3 8000 12000 = true ∧ signingPlan 2 8000 12000 = false ∧
    signingPlan 3 7999 12001 = false ∧ annualPay true false = false ∧
    annualPay true true = true ∧ disclosure false = false := by decide
def mentoring (boardCertified equivalent test passedPromise : Bool) :=
  (boardCertified || equivalent) && test && passedPromise
def mentorBudget (teacher district : Nat) := teacher + district ≤ 5000
--@ 19246 19245 | 导师项目等值替代认证仍须测试与承诺，给学区的小额款需在年度五千内，不能套用新教师八千首付 | 仅主管已采纳的同等或更高方案，小额性另核；未把评估报销算入薪酬奖金
theorem mentor :
    mentoring false true true true = true ∧ mentoring false true false true = false ∧
    mentorBudget 4999 1 ∧ ¬mentorBudget 5000 1 ∧ signingPlan 3 5000 15000 = false := by
  unfold mentorBudget; decide
def principal (otherProfession meetsNew interference finding exempted : Bool) :=
  otherProfession && meetsNew && interference && finding && exempted
--@ 19248 | 对跨行业高素质校长候选人，满足专门标准且认定旧制有阻碍仍不等于已作豁免 | 固定未满足现行通常要求、其余适格，只测试豁免路径完成，不代表任命
theorem discretion :
    principal true true true true false = false ∧ principal true false true true true = false ∧
    principal true true true true true = true := by decide

def highDemand (months gpaHundredths commitment : Nat) (progress jobMatches : Bool) :=
  12 ≤ months && 300 ≤ gpaHundredths && progress && jobMatches && 5 ≤ commitment
def scholarshipProcess (teacher : Bool) (served : Nat) :=
  decide (served < (if teacher then 4 else 5))
def factors (teacher inRole benefit income served supportRole : Bool) :=
  benefit && (inRole || income) && served && (!teacher || supportRole)
--@ 19238 19247 | 紧缺职业项目首学年前一年居住、各年3.0及五年承诺，实际四年仍触发还款程序范围；教师项目四年即不再因服务期不足触发 | 已获项目且完成州内公立课程、合格关联工作或任教认证，gpa取年度最低分，按足年服务，非自动全额追偿
theorem yearFour :
    highDemand 12 300 5 true true = true ∧ highDemand 11 300 5 true true = false ∧
    highDemand 12 299 5 true true = false ∧ highDemand 12 300 4 true true = false ∧
    scholarshipProcess false 4 = true ∧ scholarshipProcess true 4 = false := by decide
--@ 19247 19238 | 两资助返还程序均需福利金额和已服务时间，未在对应岗位还要考虑收入；教育项目另查其他教育支持岗位 | 测法定考虑要素，不求具体数额，低收入无抑制与其他程序另核
theorem anotherRole :
    factors true false true true true false = false ∧ factors false false true true true false = true ∧
    factors false false true false true true = false ∧ factors true true true false true true = true := by decide
def early (current employed seeking prospective enrolled pledged : Bool) :=
  ((current && (employed || seeking)) || (prospective && enrolled)) && pledged
def scholarshipPriority (committed disadvantaged : Bool) := committed || disadvantaged
def forgivenessPriority (committed highNeed shortage : Bool) := committed && (highNeed || shortage)
--@ 19249 19250 | 幼教奖学金可覆盖求职者及同意入读者，服务承诺适用两支；弱势社区本身不构成贷款减免偏好 | 现任和未来教育者身份、州内机构专攻、拨款外给，enrolled含同意入读，偏好不等于给付
theorem earlyCare :
    early true false true false false true = true ∧ early false false false true true true = true ∧
    early true true false false false false = false ∧ scholarshipPriority false true = true ∧
    forgivenessPriority false true true = false := by decide
--@ 19249 19250 | 限同时能被两项目评估的教育者，贷款减免的明列优先总能满足奖学金明列优先，反向不成立 | 同一既有投入认定，两者其他资格均已满足，地区缺额与主要服务高需求家庭为替代条件
theorem preferenceOrder (c h s d : Bool) :
    (forgivenessPriority c h s = true → scholarshipPriority c d = true) ∧
    scholarshipPriority true false = true ∧ forgivenessPriority true false false = false := by
  cases c <;> simp [forgivenessPriority,scholarshipPriority]

def majority (yes total : Nat) := yes ≤ total && total < 2 * yes
def jointApplication (plan faculty staff superintendent : Bool) (sy sn cy cn : Nat) :=
  plan && faculty && staff && superintendent && majority sy sn && majority cy cn
def fiscalBar (shareDrop anyBelowPeer absoluteCut : Bool) := shareDrop || anyBelowPeer || absoluteCut
def schoolGrant (approved districtBar adjustedStable : Bool) :=
  approved && (!districtBar || adjustedStable)
--@ 19271 19272 | 学校委员会与改进委员会必须分别过半，票数合并即使过半也不能由财政条款恢复缺失一方同意 | 同一公校和合作高校，联合申请、三年目标、时间表与评估，教职员和主管完整同意，分母假定有表决资格者全部投票
theorem separateBoards :
    majority (6+2) (7+5) = true ∧ jointApplication true true true true 6 7 2 5 = false ∧
    schoolGrant (jointApplication true true true true 6 7 2 5) true true = false := by decide
--@ 19272 19271 | 区级校费占比回落、任一受助校低于同类同级平均或绝对投入减少任一触发后，调整后本校生均地方教育支出逐年不降仍有恢复资格分支 | 仅恢复§36资金门槛，不补申请，不保证获款；历史序列、同类同级有对照组、区级失败均另给
theorem recovery (p q r : Bool) (bad : fiscalBar p q r = true) (ok : Bool) :
    schoolGrant true (fiscalBar p q r) ok = ok ∧ schoolGrant false (fiscalBar p q r) ok = false := by
  simp [schoolGrant,bad]
def stableThree (a b c : Nat) := a ≤ b && b ≤ c
--@ 19272 | 期末高于期初不能代替每个年度未降，单次中间回落足以阻断财政恢复支路 | 示例为1986财年以来某连续三年，其他年度不降，取已调整生均教育开支，区级另有失败项
theorem middleDip :
    (100:Nat) < 110 ∧ stableThree 100 99 110 = false ∧
    schoolGrant true (fiscalBar true false false) (stableThree 100 99 110) = false ∧
    schoolGrant true (fiscalBar true false false) (stableThree 100 100 110) = true := by decide

def nominate (yes voting : Nat) := 0 < voting && yes ≤ voting && 2*voting ≤ 3*yes
def appointee (recommended accepted : Bool) := recommended && accepted
--@ 19292 19296 | 委员会推荐高教专员按全体有表决权者的三分之二，撤免按全体成员过半，重组建议另按全体成员三分之二 | 抽象分母保留，假设12名可投票者与13名全体以比较，不宣称真实组成；被拒须另荐，重组另要听证书报
theorem votingDenominator :
    nominate 8 12 = true ∧ majority 7 13 = true ∧ nominate 8 13 = false ∧
    appointee true false = false ∧ appointee false true = false := by decide
def consultation (secretary consulted : Bool) := secretary && consulted
def jointReview (secretary council : Bool) := secretary && council
--@ 19223 19293 19254 19296 | §7的部长咨询委员会与§22(n)向两方送批，若后者解释为共同同意，已咨询但未赞成造成分歧 | 州立大学或社区学院机构使命，委员会审查、部长赞成，两方已收件；送批未必授予否决权，未断言不能公布
theorem missionSplit (secretary consulted consents : Bool) :
    (consultation secretary consulted = true ∧ jointReview secretary consents = false) ↔
    secretary = true ∧ consulted = true ∧ consents = false := by
  cases secretary <;> cases consulted <;> cases consents <;> decide
def expansion (forecast access equity : Bool) := forecast && access && equity
def afterAmendment (accepted redrafted : Bool) : Nat := if accepted then 1 else if redrafted then 2 else 0
--@ 19293 19254 19296 | 特殊使命五年计划的年度预测不可替代州民可及和弱势及少数学生行动方案，董事会拒修后重拟按新案 | 仅有潜力的州立或社区学院，部长提出修正后，1为§7视为采纳，2为新案，0为此次未采纳，§9(ff)委员会批准权留审
theorem expansionRoutes :
    expansion true true false = false ∧ expansion true false true = false ∧
    afterAmendment true false = 1 ∧ afterAmendment false true = 2 ∧ afterAmendment false false = 0 := by decide
def actionOnProgram (writtenApproved writtenDenied expiredSix : Bool) :=
  writtenApproved || (!writtenDenied && expiredSix)
def closeCollege (secretary legislature : Bool) := secretary && legislature
--@ 19296 19254 | 董事会申请教学项目满六个月无书面行动触发视为批准，口头异议不替代书面，学院关闭没有此替代 | 假定申请完备且只有书面准驳两种行动、未展期，expiredSix为完整期满；非招生标准或新的办学许可
theorem silence :
    actionOnProgram false false false = false ∧ actionOnProgram false false true = true ∧
    actionOnProgram false true true = false ∧ closeCollege true false = false := by decide
def accountability (underperforms approvedPlan failsPlan : Bool) :=
  (underperforms,underperforms && approvedPlan && failsPlan)
--@ 19294 | 年度未达合理数量目标先触发改进方案，已有核定目标、未按期改善才进入下一财年批准拨付门槛 | 限社区学院，合理数量和目标时序的失败均先认定，不推出必须削减预算，不移植大学单列制度
theorem twoStages :
    accountability true false false = (true,false) ∧ accountability true true false = (true,false) ∧
    accountability true true true = (true,true) := by decide
def vacancy (scheduleMiss prior fourYearsMiss : Bool) :=
  scheduleMiss || (prior && fourYearsMiss)
--@ 19283 19223 | 董事会入门支持不能替代综合培训，既有培训者即使尚未违反机构排期也能因四年期届满未完成而失位 | 已任命或选举成员，两时钟均取完整逾期，首次培训以主管排期为准，续任与补缺程序另核
theorem trainingClock :
    vacancy false true true = true ∧ vacancy true true false = true ∧
    vacancy false false true = false ∧ vacancy false true false = false := by decide
def expenseReport (salary revenue amount trust format : Bool) :=
  salary && revenue && amount && trust && format
--@ 19256 19267 19254 19296 | 维护估算含所有薪酬与收入并不能满足年度标准化支出方案，后者须另列行政额并含信托等来源 | 两份文件联合核查，主管定义及标准格式外给，未裁决§9(ee)与§22(m)制表主体关系
theorem budgetForms :
    expenseReport true true false true true = false ∧ expenseReport true true true false true = false ∧
    expenseReport true true true true true = true := by decide
def privacy (perFaculty identityConfidential : Bool) := !perFaculty && identityConfidential
def evaluationYear (year : Nat) := 1995 ≤ year && (year-1995)%4 == 0
def benchmarkWindow (funded : Bool) (years : Nat) := !funded || years ≤ 7
--@ 19268 19269 19270 | 机构层次学生成长结果公布不消除教师报告材料个人评价禁令，隐名亦不足；四年周期和拨款下最长七年间隔分立 | §33限为该报告所采材料；§32只作机构层次，§34限足额拨款且有上次基准研究，未查实际履行
theorem confidentialEvaluation :
    privacy true true = false ∧ privacy false false = false ∧ privacy false true = true ∧
    evaluationYear 2027 = true ∧ evaluationYear 2026 = false ∧
    benchmarkWindow true 8 = false ∧ benchmarkWindow true 7 = true := by decide

def ownPurchase (listed modern practicable invites : Bool) (price : Nat) :=
  (listed || price ≤ 2000) && modern && (!practicable || invites)
def commissionSource (sold supervised prisonProduct : Bool) := sold && supervised && !prisonProduct
def release (countyCityTown requested convenience emergency granted : Bool) :=
  countyCityTown && requested && (convenience || emergency) && granted
def boundBuyer (sourced waiver : Bool) (obligation : Bool) := !obligation || waiver || sourced
--@ 19257 20919 | 州采购员或其授权机构负责人购买合格扫帚等，校方两千美元以内直接采购权不能排除盲人委员会来源义务 | 限两条覆盖相交且有售、受监督生产、非监狱产品，竞标实际不可行且现代方法，未推断所有董事均属第134节负责人
theorem blindPurchase (price : Nat) (h : price ≤ 2000) :
    ownPurchase false true false false price = true ∧
    boundBuyer false false (commissionSource true true false) = false ∧
    boundBuyer false false (commissionSource true true true) = true := by
  simp [ownPurchase,h,boundBuyer,commissionSource]
--@ 20919 19257 | 便利或紧急并不自行豁免，地方采购员申请且获准与州校直接购买并非同一路径 | county city town采购员，释放权属委员，州机构不套地方豁免，仅考察一条明文
theorem localRelease :
    release true true false true false = false ∧ release true true false true true = true ∧
    release false true true true true = false ∧ release true true false false true = false := by decide
def consortium (ownDebt publicCampus duesOnly publicBid : Bool) :=
  ownDebt && publicCampus && duesOnly && publicBid
--@ 19257 19258 | 一般购买竞标不可行时免邀请并不放宽联盟受薪人员签订协议仅限公开竞标的要求 | 已加入联盟，各校自担本份、员工设在公立成员、薪酬仅来自会费等联盟收入，独立审计另核
theorem publicBid :
    ownPurchase false true false false 2000 = true ∧ ownPurchase false true false false 2001 = false ∧
    consortium true true true false = false ∧ consortium true true true true = true := by decide
def facility (useful operating sectarian worship mainlyDivinity : Bool) :=
  useful && !operating && !sectarian && !worship && !mainlyDivinity
def authorityRoute (university application : Bool) := !university || application
--@ 19224 19225 19228 | 校舍通常适格仍被宗派教学或礼拜用途排除，神学院关联另看主要用途；代大学行使社区学院项目权要先有申请 | 限第11节(b)的项目协助、一般用途建筑，HEFA含法定承继者；不把第14节扩大到第13节
theorem excludedFacilities :
    facility true false false false false = true ∧ facility true false true false false = false ∧
    facility true false false true false = false ∧ facility true false false false true = false ∧
    authorityRoute true false = false ∧ authorityRoute false false = true := by decide
def pledgeFlow (future conditional laterAppropriation : Bool) :=
  (!future || conditional, !future || (conditional && laterAppropriation))
--@ 19226 19225 19254 19296 | 可用于合格项目的受托资金与待未来授权资金区分，未来拨款附条件承诺可先成立但不能立即据此支款 | 第一位为承诺形式、第二位为资金时点；现存款已满足相应用途且可动用，未判断担保范围、受限赠与或债权顺序
theorem fundingContingency :
    pledgeFlow true false false = (false,false) ∧ pledgeFlow true true false = (true,false) ∧
    pledgeFlow true true true = (true,true) ∧ pledgeFlow false false false = (true,true) := by decide
def disposal (unneeded publicOrigin exception11 priorApproval : Bool) :=
  unneeded && (!publicOrigin || exception11 || priorApproval)
def treasury (listed appropriated endsAfter : Bool) := listed && appropriated && endsAfter
--@ 19227 19225 | HEFA认为土地不再所需后，州来源财产原则上仍须事先州长及参事会批准，列名宿舍的收费入库条件另算 | 限土地出售出租，§11例外外给；后一支为另笔合格不动产转让、一般款拨付租维费、财年终于生效后，非处分价款
theorem publicAssets :
    disposal true true false false = false ∧ disposal true true true false = true ∧
    disposal true true false true = true ∧ treasury true true false = false ∧
    treasury true true true = true := by decide

def protectedLine (line : Nat) := 1 ≤ line && line ≤ 3
def allocationCheck (line allotment appropriated : Nat) (approval : Bool) :=
  !protectedLine line || appropriated ≤ allotment || approval
def transferCheck (line : Nat) (approval : Bool) := line != 1 || approval
--@ 19229 19254 | 董事会一般子账户调转权不能直接越过01项预批，02项低配与后续调转在本节的限制不同 | 州立与社区学院分配路径，非大学一笔直收；批准主体为行政主管，不判断其余转款限制
theorem protectedAllocation :
    allocationCheck 2 99 100 false = false ∧ transferCheck 2 false = true ∧
    allocationCheck 1 100 100 false = true ∧ transferCheck 1 false = false ∧
    transferCheck 1 true = true := by decide
def budgetCycle (year : Nat) := 1994 ≤ year && year%2 == 0
def budgetPacket (salary revenue nextOdd nonState : Bool) := salary && revenue && nextOdd && nonState
def withholdBudget (missedSchedule exercises : Bool) := missedSchedule && exercises
--@ 19231 19229 19296 | 偶年预算须附下一奇年请求，综合预算另列非州成本；违反第9节数据排期允许暂缓转送而非自动扣款 | 限1994财年起，packet合并不同层级核查，未补写§15B指向第15A节的公式文本
theorem cycle :
    budgetCycle 1994 = true ∧ budgetCycle 1995 = false ∧
    budgetPacket true true false true = false ∧ budgetPacket true true true false = false ∧
    withholdBudget true false = false ∧ withholdBudget true true = true := by decide
def reporting (monthlySubsid budgetary other personnel : Bool) :=
  monthlySubsid && budgetary && other && personnel
--@ 19232 19233 19254 | 信托用款发薪时年度支出计划不能替代分子目月收支和人员系统报送，两系统缺一仍有遗漏 | 固定版1993年7月31日节点后的文本分工，假定信托属非拨款，不把人员报送推为月报，不判断系统更名
theorem dualReporting :
    reporting true true true false = false ∧ reporting true true false true = false ∧
    reporting true true true true = true := by decide
def validMatch (university : Bool) (denominator donor state : Nat) :=
  (if university then denominator == 2 else 2 ≤ denominator) && state * denominator == donor
def matchPurpose (academic endowment capital approved : Bool) :=
  academic && (endowment || (capital && approved))
--@ 19234 | 私人配套捐款大学为二比一，州立与社区学院可经法定调整采用更高分母；资本支出另须董事会批准 | 当财年、拨款充分、整除、认可基金会，另核程序三十日、捐助匿名要求和州立校长预批
theorem endowments :
    validMatch true 2 600 300 = true ∧ validMatch true 3 600 200 = false ∧
    validMatch false 3 600 200 = true ∧ matchPurpose true false true false = false ∧
    matchPurpose true true false false = true := by decide
def counts (student employer contract publicContract grant gift : Bool) :=
  (student || employer || contract) && !publicContract && !grant && !gift
def sharedLimit (revenues payment : Nat) := 50000 ≤ payment ∧ 5 * payment ≤ revenues
def separateLines (revenues incentive salary : Nat) := 5*incentive ≤ revenues ∧ 50000 ≤ salary
--@ 19235 | 合格收入按来源过滤，州内雇主若为公共机构，其合同收入不能仅凭雇主身份计入 | 只算列明不计学分职业导向课程，区分学员学费、州内雇主代付与合同收入，排除公共拨款及私人赠与
theorem publicContract :
    counts false false true true false false = false ∧
    counts false false true false false false = true ∧
    counts false true false false false false = true ∧
    counts false false false false true false = false := by decide
--@ 19235 | 若五万协调员最低款也算同一笔受20%上限约束的奖励，对符合资格且拨款充足者可行恰在合格年收入至少二十五万 | 单校单校区、整美元、按比例读，未核指南最低培训量会否排除低收入者；若工资另列该矛盾消失
theorem trainingThreshold (r : Nat) :
    (∃ g, sharedLimit r g) ↔ 250000 ≤ r := by
  constructor
  · rintro ⟨g,h,k⟩; omega
  · intro h; exact ⟨50000,by unfold sharedLimit; omega⟩
--@ 19235 | 即使以满千计，在二十四万九千元收入同项无解，分项四万九千八百奖励加五万工资可行 | 假定拨款至少99800、工资单独列项且学校确有资格。未将两种读法之一当成机关已定实务
theorem salarySplit :
    (¬ ∃ g, sharedLimit 249000 g) ∧ separateLines 249000 49800 50000 := by
  rw [trainingThreshold]
  unfold separateLines; decide
--@ 19235 | 正好二十五万收入时共同上限下只有五万一个解 | 假设工资为奖励组成且只授一笔，额外奖励空间为零不等于无需满足项目用途
theorem forcedAmount (g : Nat) : sharedLimit 250000 g ↔ g = 50000 := by
  unfold sharedLimit; omega

def referral (rejected nonConfidential permission exercised : Bool) :=
  rejected && nonConfidential && permission && exercised
--@ 19252 19296 | 未录取者自行提供非保密资料不替代转介许可，高中完成者隐私信息不能仅凭一般合作要求当成非保密项 | 只建信息中心转介既定路径，保密类别由外部事实给定，不判定所有材料适用同一例外
theorem protectedReferral :
    referral true true false true = false ∧ referral true false true true = false ∧
    referral true true true true = true := by decide
def rental (publicUse boardRate market : Bool) := !publicUse && boardRate && market
def freeTrack (publicHigh college : Bool) := publicHigh || college
--@ 19255 | 公立高中田径或学院用场免费，商业娱乐即使支付市场租金也须避开公共用途，空闲时仍须董事会定价 | 限列明用场身份，非所有学生私人使用皆免；§22A(b)可许可与(d)市场价可用的关系留审
theorem track :
    freeTrack true false = true ∧ rental true true true = false ∧
    rental false true false = false ∧ rental false true true = true := by decide
def evening (community costsState withinPower : Bool) := withinPower && (community || !costsState)
--@ 19260 19254 | 一般暑期夜课开设权与不增加州支出条件并行，社区学院明定排除后者 | 限州立和社区学院且符合学位权限；排除不代表任何项目有拨款
theorem eveningCost :
    evening false true true = false ∧ evening true true true = true ∧ evening true false false = false := by decide
def dorm (provided reserve admission housing : Bool) :=
  !provided || (reserve && (admission || housing))
--@ 19261 | 宿舍预留和申请偏好栏都要，入学或住房任一表格有栏位可满足后一要求 | 预留限非吸烟者，偏好栏含两种偏好，不推导必须设吸烟房或允许吸烟
theorem preference :
    dorm true true true false = true ∧ dorm true true false true = true ∧
    dorm true false true true = false ∧ dorm true true false false = false := by decide

def initialElection (day : Nat) := decide (day ≤ 180)
def memberElection (serviceMonths day : Nat) := serviceMonths < 120 && day ≤ 90
--@ 19278 | 如新任职者同时是已有不到十年工龄的第32章成员，任命及首次适格同日起算时，九十一日至一百八十日两路径期限不同 | 固定同日且既有成员假设，不把错过九十日读成取消独立一百八十日路径，章32资格与是否重叠待核
theorem electionGap (day : Nat) :
    (initialElection day = true ∧ memberElection 119 day = false) ↔
    (90 < day ∧ day ≤ 180) := by
  simp [initialElection,memberElection]; omega
def effectiveDates (appointed nextPeriod : Nat) (same : Bool) :=
  (!same || appointed == nextPeriod)
--@ 19278 | 同一选择若同时强制追溯任命日和选择后下一薪期首日，日期不同时不能满足同一生效日 | 仅测试§40(2)(b)(i)与(iii)双重适用解释，前者初次任职，后者适格时已有成员；工龄严格不足十年
theorem effectivePay (a b : Nat) (h : a < b) :
    effectiveDates a b true = false ∧ memberElection 120 90 = false ∧
    memberElection 119 90 = true := by
  simp [effectiveDates,memberElection,Nat.ne_of_lt h]
def charge (eligible scopeTransfer onlyPurposes : Bool) (fee cost : Nat) :=
  eligible && scopeTransfer && onlyPurposes && fee ≤ cost
--@ 19279 | 同时申请法定批件并移交记录的独立学校，即使费用不超实施成本仍应专款专用 | 连词按合取，款入循环信托；本条为收费权限，其他机构范围或共同成本分摊留审
theorem costCeiling :
    charge true true true 100 100 = true ∧ charge true true false 100 100 = false ∧
    charge true true true 101 100 = false := by decide

def credential (whileStudying pathway degreeOrIndustry : Bool) :=
  whileStudying && pathway && degreeOrIndustry
def numbering (goodCause granted hasPrefix hasNumber : Bool) :=
  (goodCause && granted) || (hasPrefix && hasNumber)
def transfer (publicAccess stateOrUniversity appropriate noLoss : Bool) :=
  publicAccess && (!(stateOrUniversity && appropriate) || noLoss)
--@ 19236 19286 19287 | 可累积证书与统一课程号均不保证学分转换；符号齐全而合适情形发生学分损失仍会偏离转学项目目标 | §15G只令学校决定可转性，§48只作项目目标，§49限低年级；昆西学院特别纳入不横移，未证个人请求权
theorem distinctCredits :
    credential true true true = true ∧ credential true false true = false ∧
    numbering false false true true = true ∧ transfer true true true false = false ∧
    transfer true true false false = true := by decide
--@ 19287 19286 | 正当理由未经授予豁免仍缺统一课程号，通过编号豁免并不替代转学可及性 | 已有核定通用编号且适用目录，委员会的理由认定和实际批准区分
theorem exemption :
    numbering true false true false = false ∧ numbering true true false false = true ∧
    transfer false false false true = false := by decide
def veteran (enrolled qualifies : Bool) (contacts : Nat) :=
  !(enrolled && qualifies) || contacts == 1
def militaryCredit (admission mission : Bool) := admission && mission
--@ 19280 19223 | 对已入学退伍军人指定唯一联系人不等于军事经历必获学分，授分另看录取标准和系统使命 | §42为2012年第108章§5支，退伍资格外给，未将可选考试政策视为强制
theorem serviceCredit :
    veteran true true 1 = true ∧ veteran true true 2 = false ∧
    militaryCredit true false = false ∧ militaryCredit false true = false := by decide
def coordination (offered unmet listed : Bool) := offered && unmet && listed
def onlinePlan (campuses development families : Bool) := campuses && development && families
--@ 19280 19276 | 同号协调办公室须掌握已开培训和无法满足的请求，网站列已开项目不替代内部报送；远程技术计划另须家长等参与目标 | §42为2012年第139章§51支，§3A为独立MCET规划，未认定未满足请求须公开
theorem trainingInformation :
    coordination true false true = false ∧ coordination true true true = true ∧
    onlinePlan true true false = false ∧ onlinePlan true true true = true := by decide
def readiness (listed center : Bool) := (listed,listed && center)
def annualPlan (reviewed adequate furtherGuidance : Bool) (day : Nat) :=
  reviewed && day ≤ 31 && (adequate || furtherGuidance)
def fundCondition (eligible evaluation : Bool) := eligible && evaluation
--@ 19284 19285 | 无校营初级保健中心仍须有准备方案，按中心授资路径不同；有中心未参加评估仍欠拨款条件 | 仅核行政规划，年度自一月一日为1计，日数限制只约束充分性认定，补救指导无另设截止日，不把直接提供服务视为唯一方案
theorem campusCapacity :
    readiness true false = (true,false) ∧ readiness true true = (true,true) ∧
    annualPlan true false false 31 = false ∧ annualPlan true false true 31 = true ∧
    annualPlan true true false 32 = false ∧ fundCondition true false = false := by decide
def centerCount (possible byCenter privacyOk : Bool) := (!possible || byCenter) && privacyOk
--@ 19285 19284 | 年末统计按中心细分以可行为限，年度审查与报告合规仍各自独立，细分不能覆盖报告和底层数据的保密要求 | 仅对有可行性保留的数量字段，未反推按用途或其他字段可以省略，隐私允许程度及技术可行性外给
theorem confidentialityFirst :
    centerCount true true false = false ∧ centerCount false false true = true ∧
    centerCount true false true = false ∧ annualPlan true true false 31 = true := by decide

/- Reportability under c.19C. Independent care, capacity, reporter status,
reasonable cause and the nature of injury cannot be inferred from enrollment. -/
def intellect (onset : Nat) (cognition adaptive qualified : Bool) :=
  onset < 18 && cognition && adaptive && qualified
def development (age onset limitations : Nat) (young severeCause lasting supports : Bool) :=
  if age < 5 then young
  else severeCause && onset < 22 && lasting && 3 ≤ limitations && supports
def protectedAdult (age : Nat) (intellectual other dependency : Bool) :=
  18 ≤ age && age ≤ 59 && (intellectual || (other && dependency))
def regulatoryReading (age : Nat) (intellectual developmental other restricted temporary : Bool) :=
  18 ≤ age && age ≤ 59 && !temporary && (intellectual || developmental || (other && restricted))
--@ 19636 33541 | 第19C章以智力障碍的明引分支与其他身心障碍的依赖分支区分，18岁起至59岁止含端点 | 智力障碍须同时显著受限且18岁前开始、专业定义及语境核实，第二支依赖须由障碍导致；不移植发育障碍全部定义
theorem coverageAge (n : Nat) :
    protectedAdult n (intellect 17 true true true) false false = true ↔ 18 ≤ n ∧ n ≤ 59 := by
  simp [protectedAdult,intellect]
--@ 33541 19636 6230 | 仅合格发育障碍且无独立智力障碍或日常依赖时，法规明列发育障碍的读法比第19C章两支直读更广 | 118 CMR 2.01保留立法目的与语境，2.02定义作背景；三项生活功能局限是否已构成依赖为关键事实，不证明实际新增人群
theorem developmentalTension :
    development 25 21 3 false true true true = true ∧
    development 25 22 3 false true true true = false ∧
    intellect 18 true true true = false ∧
    protectedAdult 25 false true false = false ∧
    regulatoryReading 25 false true true false false = true ∧
    protectedAdult 25 false true true = true := by decide
def reporter (listed professional grounds invoked : Bool) :=
  listed && professional && grounds && !invoked
def reports (required immediate : Bool) (lag : Nat) :=
  !required || (immediate && lag ≤ 48)
def reportContents (death generalOK names facility circumstances : Bool) :=
  generalOK && (!death || (names && facility && circumstances))
--@ 19636 19637 6232 6233 | 适格教育工作者履职有合理理由时须即时口头并自口报起48小时内书报，时限与内容独立 | 一般在生个案，未适用死亡加报，职业及特权已核，委员会认定所需内容外给，只有学校身份不足
theorem twoReports :
    reporter true false true false = false ∧
    reports (reporter true true true false) false 1 = false ∧
    reports true true 48 = true ∧ reports true true 49 = false ∧
    reportContents false false true true true = false := by decide
def mandatoryProduction (duty requested relevant protectedType writtenConsent : Bool) :=
  duty && requested && relevant && (!protectedType || writtenConsent)
--@ 19637 19646 | 不能由一般报告义务推出须交受保护心理治疗资料，特定三类特权信息还需书面同意 | 有权机关书面要求、材料有关、该人须依§10报告，限定律师客户、心理治疗与神职忏悔资料，非特权全卷自动公开
theorem privilegeScope :
    reporter true true true false = true ∧ mandatoryProduction true true true true false = false ∧
    mandatoryProduction true true true true true = true ∧
    mandatoryProduction true true true false false = true ∧
    reporter true true true true = false := by decide
def optionalReport (nonMandated grounds : Bool) := nonMandated && grounds
def penaltyReview (investigated failure invoked : Bool) := investigated && failure && !invoked
--@ 19637 6235 6238 | 本人已知情有效援引保密特权时不能机械以未报告罚款，非强制者有合理理由的一般许可不等于义务 | 仅通常非死亡事件，法规§3.07(1)句法不完整，按与(2)连读的初筛；不推断持特权资料可任意披露
theorem invocation :
    reporter true true true true = false ∧ penaltyReview true true true = false ∧
    penaltyReview false true false = false ∧ penaltyReview true true false = true ∧
    optionalReport true true = true := by decide

def caretakerLaw (state subdivision contract : Bool) := state || subdivision || contract
def caretakerRule (state subdivision contract license : Bool) :=
  caretakerLaw state subdivision contract || license
def deathReport (oralCommission oralLocal paperCommission paperLocal : Bool) (hours : Nat) :=
  oralCommission && oralLocal && paperCommission && paperLocal && hours ≤ 24
def deathInquiry (agencyReport allegedAbuse reason : Bool) :=
  (agencyReport,allegedAbuse || (agencyReport && reason))
--@ 19636 19640 6230 6236 | 私营仅持州许可的照护者若不属州机构、地方或订约主体，死亡报告法规仍明列，差额恰限仅许可情形 | §1州机构含协议；118 CMR 2.02另含许可证，若许可亦属法定协议则差额消失，不能据此拒报
theorem licensing (s l c p : Bool) :
    (caretakerRule s l c p = true ∧ caretakerLaw s l c = false) ↔
    s = false ∧ l = false ∧ c = false ∧ p = true := by
  cases s <;> cases l <;> cases c <;> cases p <;> decide
--@ 19640 6233 6236 6245 | 无虐待嫌疑也有照护机构双向即时口报与死亡起24小时双向书报，内容齐备后仍须初判是否转入虐待调查 | oral含立即，书报送委员会及当地执法机关，调查指进一步指派而非免初查，另有通知义务
theorem deathNoAllegation :
    caretakerRule false false true false = true ∧
    deathReport true true true true 24 = true ∧ deathReport true true true true 25 = false ∧
    deathReport true true true false 1 = false ∧ reportContents true true true false true = false ∧
    deathInquiry true false false = (true,false) ∧ deathInquiry true false true = (true,true) := by decide
def reporterDeath (commission countyDA examiner : Bool) := commission && countyDA && examiner
def investigatorDeath (commission counsel ag countyDA examiner : Bool) :=
  reporterDeath commission countyDA examiner && counsel && ag
--@ 19637 19646 19640 | 有合理理由认为虐待致死时，个人三方即时书报不穷尽调查员另须通知的对象，也不替代照护机构双报 | 死亡地检察官与法医按转引适用，调查员另有总法律顾问与州检察总长；各主体独立
theorem recipients :
    reporterDeath true true true = true ∧ investigatorDeath true false true true true = false ∧
    investigatorDeath true true true true true = true ∧ deathReport true false true false 0 = false := by decide

def maliceReport (known malicious listedGoal : Bool) := known && malicious && listedGoal
def reportImmunity (mandated goodFaith : Bool) := mandated || goodFaith
def ruleLoss (falseReport : Bool) := falseReport
def antiReprisal (protectedConduct retaliated deliberateFalse : Bool) :=
  protectedConduct && retaliated && !deliberateFalse
--@ 19637 19638 6237 6230 | 善意但事后未证实不等于法规虚假报告，不自动丧失报告免责及反报复；故意失实还要另核法定排除 | 法规False Report采用背景§2.02明知、恶意与列明目的；排除自身虐待责任、非故意误报、非强制人另核善意
theorem notSubstantiated :
    ruleLoss (maliceReport false false false) = false ∧ reportImmunity false true = true ∧
    antiReprisal true true false = true ∧ antiReprisal true true true = false ∧
    maliceReport true false true = false := by decide
--@ 19637 6237 19638 | 强制者报告行为的成文法免责与法规虚假报告失权只在明知恶意且有列明目的的定义事实全部成立时同时为真 | 同一提交行为假定仍属§10报告，未断言虚报者仍满足合理理由或可免责，§11保护与免责分开
theorem falseReportPressure (k m p : Bool) :
    (reportImmunity true false = true ∧ ruleLoss (maliceReport k m p) = true) ↔
      k = true ∧ m = true ∧ p = true := by
  cases k <;> cases m <;> cases p <;> decide
def reviewReprisal (covered sought further : Bool) := (covered && sought, covered && sought && further)
def crossWaiver (employee filed11 filed185 : Bool) :=
  (employee && filed185,employee && filed11)
--@ 19638 6239 | 请求复核与决定进一步调查不同，机构复核本身不等于提起私人诉讼，符合§185雇员起诉后才触发相向放弃 | 限受保护报案后遭报复，§185适格已判，输出依次为放弃§11、§185；未讨论联邦救济
theorem agencyReview :
    reviewReprisal true true false = (true,false) ∧ crossWaiver true false false = (false,false) ∧
    crossWaiver true true false = (false,true) ∧ crossWaiver true false true = (true,false) ∧
    crossWaiver false true false = (false,false) := by decide
def authorizedReferral (investigated preponderance elects forwards : Bool) :=
  investigated && preponderance && elects && forwards
--@ 6239 19644 19638 | 举报身份默认保密与获准转送可并存，反报复调查达优势证据后选择转检时还须附报告及相关信息 | 限§3.08(2)(b)分支，转送例外不得外推全部公众查阅，未裁决§66或66A其他例外
theorem forwarding :
    authorizedReferral true true false false = false ∧ authorizedReferral true true true false = false ∧
    authorizedReferral true true true true = true := by decide

def initialDesk (screen affirmative : Bool) := (screen, screen && affirmative)
def delayRequest (safe futurePreserved : Bool) := safe && futurePreserved
def delayFormal (conflict consulted safe unimpaired independent : Bool) :=
  conflict && consulted && safe && unimpaired && independent
--@ 19644 19645 | 专门组初查与转检是两个门槛，筛查提示犯罪即立即送组，转检另看初查理由 | 该组仅初查涉罪部分，署名决定与检方协调另核，不能用刑事初查替代其他法定转介
theorem screening :
    initialDesk true false = (true,false) ∧ initialDesk true true = (true,true) ∧
    initialDesk false false = (false,false) := by decide
--@ 19639 19645 19644 | 就同一可能涉罪事件，检方要求延后非刑事部分的安全及后续能力条件不涵盖一般正式调查延后的专家善意独立要求 | §4检查州与合同机构客户及委员会或部门后续能力；§12限重叠执法调查，另须协商及合格公正调查；适用关系留审
theorem delayIsNotAutomatic :
    delayRequest true true = true ∧ delayFormal true true true true false = false ∧
    delayFormal true false true true true = false ∧ delayRequest false true = false := by decide
def physicalRouting (counsel dmh massAbility publicHealth : Bool) :=
  (counsel || massAbility, counsel || dmh || publicHealth)
--@ 19645 19646 | 非州照护的单纯身体障碍，前半转介列MassAbility而后半指定调查人和§5紧急认定仍列公共卫生部门 | 输出为列名机构是否参与相关环节，未认定两机关同一、无权或程序必然失败，总法律顾问另可参与
theorem agencyMismatch :
    physicalRouting false false true false = (true,false) ∧
    physicalRouting true false false false = (true,true) ∧
    physicalRouting false false true true = (true,true) := by decide
def investigativeTime (urgent : Bool) (elapsedHours calendarDays : Nat) :=
  if urgent then decide (elapsedHours ≤ 24) else decide (calendarDays ≤ 10)
def adverseNotice (misconduct safe written reply : Bool) (days : Nat) :=
  !(misconduct && safe) || (written && reply && 10 ≤ days)
--@ 19646 | 紧急调查评估的24小时与一般十个日历日分开；另有安全时不利报告提前十日书面告知与答辩机会 | 计时取报告收讫，安全认定由委员会作出；评估与最终报告并非假定同一天，危险时不推导禁止通知
theorem twoTens :
    investigativeTime true 25 2 = false ∧ investigativeTime false 25 2 = true ∧
    investigativeTime false 240 10 = true ∧ adverseNotice true true true true 9 = false ∧
    adverseNotice true true true true 10 = true ∧ adverseNotice true false false false 0 = true := by decide

def services (person guardian : Bool) := person || guardian
def authorizable (abused needs incapable alternate : Bool) := abused && needs && incapable && !alternate
def scheduleHearing (file notice hearing : Nat) := file ≤ hearing ∧ hearing ≤ file+14 ∧ notice+5 ≤ hearing
--@ 19647 19648 33500 | 同意服务路径与普通司法指定代表路径区分，有其他有权且愿意可用者会阻却指定；入院本身不推出丧失能力 | 服务为调查后必要保护，本人或现监护人同意有效；指定须听证优势证据并选最低限制，§24列举事务未直接决定本项能力
theorem consenting :
    services false true = true ∧ authorizable true true true true = false ∧
    authorizable true true false false = false ∧ authorizable true true true false = true := by decide
--@ 19648 | 常规保护申请后十四日内开庭、至少五日前告知，同时满足要求存在听证日当且仅当告知不迟于申请后第九日 | 同一计日轴，无延展，送达日期不早于申请，不类推紧急程序
theorem ordinaryHearing (f n : Nat) (after : f ≤ n) :
    (∃ h, scheduleHearing f n h) ↔ n ≤ f+9 := by
  constructor
  · rintro ⟨h,hf,h1,h2⟩; omega
  · intro hh; exact ⟨n+5,by unfold scheduleHearing; omega⟩
def emergencyNotice (hours : Nat) (harm attempted dispensed : Bool) :=
  24 ≤ hours || (harm && attempted && dispensed)
def emergencyOrder (base extra : Nat) (necessary extended : Bool) :=
  base ≤ 72 && (extra == 0 || (necessary && extended && extra ≤ 72))
--@ 19648 | 紧急申请免去24小时告知需立即可预见身体伤害、合理尝试与法院实际免除，必要续期不能补最初超72小时 | 已有适格申请、听证及优势证据的紧急保护，时长只测法定上限与一次延长条件
theorem emergencyExtension :
    emergencyNotice 23 true false true = false ∧ emergencyNotice 23 true true true = true ∧
    emergencyOrder 73 0 false false = false ∧ emergencyOrder 72 72 true true = true ∧
    emergencyOrder 72 1 true false = false ∧ emergencyOrder 72 73 true true = false := by decide
def placement (mentalCommitment transfer noLess : Bool) :=
  !mentalCommitment && (!transfer || noLess)
--@ 19648 19647 33521 | 最少限制认定可解除迁居或机构安置的一项障碍，但不能授权依第19C章强制精神收治 | 仅§7保护令；第123章另要适格申请人及疾病危险认定，不能以保护服务替代该路径
theorem separateAuthority (t m : Bool) :
    placement true t m = false ∧ placement false true false = false ∧
    placement false true true = true := by simp [placement]

def formalInvestigation (state completion grounds ownNecessary : Bool) (votes : Nat) :=
  state && ((completion && grounds) || ownNecessary) && majority votes 3
def participation (named adverse discretion : Bool) := (named && adverse) || discretion
def referralFile (report crime employee contractor : Bool) :=
  (report, report && crime, report && employee, report && contractor)
--@ 19643 19649 19650 | 三名委员全员表决，两票可在州机构照护且自行认定必要时发起正式调查，具名潜在不利者有独立参与权 | 非州照护不由此条触发，职员或承包商不利后果依§9另核，未把多数赞成视为自动处罚
theorem ownMotion :
    formalInvestigation true false false true 2 = true ∧ formalInvestigation true true true false 1 = false ∧
    formalInvestigation false true true true 3 = false ∧ participation true true false = true ∧
    participation true false false = false := by decide
--@ 19650 19649 19644 | 正式调查一经完成即须书报，即使未认定虐待；可能犯罪的转介与雇员不当分支的受领人不同 | 输入各为有理由相信，例子互斥，未裁决§9(c)与(d)同时有事实时择一或并行
theorem finalReferrals :
    referralFile true false false false = (true,false,false,false) ∧
    referralFile true true false false = (true,true,false,false) ∧
    referralFile true false true false = (true,false,true,false) := by decide
def singleAnimal (present : Nat) (joint agreed : Bool) := 2 ≤ present && joint && agreed
--@ 19641 19637 | 调查员可合并报告动物遭虐待须共同知情且同意，不移植人的即时强制报告义务 | 限职务范围，非紧急动物报告可在两工作日内，协议另可设义务，未处理替补报告
theorem differentNotice :
    singleAnimal 2 true true = true ∧ singleAnimal 2 true false = false ∧
    reports true false 1 = false := by decide

/- Time indices below distinguish within-day order from a calendar deadline.
The joint example assumes a single-day hearing, all counted weekdays,
no request or grant of delay, no waiver and both petitions pursued. -/
def prep (appearance start : Nat) := appearance + 2 ≤ start
def withinHearing (special : Bool) (elapsed : Nat) := elapsed ≤ if special then 14 else 5
def counselWaiver (signed consultation : Bool) := signed && consultation
--@ 33519 33520 33521 | 普通收治申请五日开庭与律师出现后两日准备并存，无延展且同一连续计日轴时最迟第三日出现才能兼容 | 假设全部工作日、同一有效计数口径、无书面放弃、未申请推迟，不忽略规则6在真实日历的影响
theorem counselWindow (a : Nat) :
    (∃ h, prep a h ∧ withinHearing false h) ↔ a ≤ 3 := by
  constructor
  · rintro ⟨h,hp,hw⟩; simp [prep] at hp; simp [withinHearing] at hw; omega
  · intro early; exact ⟨a+2,by simp [prep,withinHearing]; omega⟩
--@ 33519 33520 33521 33522 | 续期申请十四日窗口比普通五日更长，仅签字未咨询律师不能完成普通放弃 | 后续§8(d)续期情形，若前六个月届满前未听证还须另核强制听证限制
theorem longerHearing :
    withinHearing true 6 ∧ ¬withinHearing false 6 ∧ counselWaiver true false = false ∧
    counselWaiver true true = true := by simp [withinHearing,counselWaiver]

def calendarOrder (finished issued begins : Nat) (issuedFirst : Bool) :=
  finished ≤ issued ∧ (issued < begins ∨ (issued = begins ∧ issuedFirst))
def concurrent (finish issued begins : Nat) (issuedFirst : Bool) :=
  calendarOrder finish issued begins issuedFirst ∧ begins ≤ finish
def decisionWindow (finish issued : Nat) := finish ≤ issued ∧ issued ≤ finish + 10
--@ 33522 33524 | 同时提交两案、收治听证当日结束，治疗案须等收治令先签发且不晚于听证日启动，合取精确强制三者同日并有日内先后 | 限未延展且两案均继续，§8B(b)(c)，只核相对顺序，尚须满足十四日，日期相同不等于先后成立
theorem forcedDay (f i b : Nat) (p : Bool) :
    concurrent f i b p ↔ i = f ∧ b = f ∧ p = true := by
  unfold concurrent calendarOrder
  cases p <;> simp <;> omega
--@ 33522 33524 | 收治听证次日才签令虽在通常十日内，却无一日期能让并案治疗听证同时满足顺序与同日两要求 | 这是排期反例，非条文无条件矛盾，§8(c)并不要求拖到次日；假定实际决定日即签发日、两案仍继续
theorem nextDay (f : Nat) :
    decisionWindow f (f+1) ∧ ¬∃ b p, concurrent f (f+1) b p := by
  simp [decisionWindow,forcedDay]
--@ 33519 33521 33522 33524 | 申请后第三日律师出现、第五日先结束收治并签令再实质启动治疗案，可同时满足示例全部时间限制 | 同日顺序有事实支撑，未把点名当开庭，不涉跨日听证
theorem sameDayPossible :
    prep 3 5 ∧ withinHearing false 5 ∧ decisionWindow 5 5 ∧ concurrent 5 5 5 true ∧
    (5:Nat) ≤ 14 ∧ ¬concurrent 5 5 5 false := by
  simp [prep,withinHearing,decisionWindow,forcedDay]
def orders (ill risk noOrdinary strictRisk : Bool) :=
  (ill && noOrdinary && strictRisk, ill && risk && !(ill && noOrdinary && strictRisk))
def harm (self others veryHigh impaired noProtection : Bool) :=
  self || others || (veryHigh && impaired && noProtection)
--@ 33482 33521 33522 | 严格收治申请达不到专门条件而普通条件齐备时转向部门指定机构，自护不足分支尚须很高风险且无合理社区保护 | 限庭审后、真实疾病危险及全部其他法律标准已满足，前两危险路径含其法定表征；不是医学判断
theorem alternativeFacility :
    harm false false true true false = false ∧ harm false false true true true = true ∧
    orders true true false true = (false,true) ∧ orders true true true true = (true,false) := by decide
def treatment (committed incapacity accepts writtenPlan : Bool) :=
  committed && incapacity && accepts && writtenPlan
def monitor (available delegate : Bool) := if available && delegate then 1 else 2
--@ 33524 33500 33525 | 一般收治不自动决定特定治疗能力，缺替代判断或书面方案不能授权；无可用监护人时法院监督，复审修改令也须监督 | 仅§8B(d)指定治疗、听证后特别认定；1表示法院合法委托、2为法院，未据§24推定医疗同意
theorem separateDecision :
    treatment true false true true = false ∧ treatment true true false true = false ∧
    treatment true true true false = false ∧ treatment true true true true = true ∧
    monitor false false = 2 ∧ monitor true true = 1 := by decide
def counselAppointment (indigent represented refuses : Bool) := indigent && !represented && !refuses
def trustTransfer (trust cost : Nat) := min 500 (min trust cost)
--@ 33519 33525 33492 | 收治听证对未获代理的贫困者须另核拒绝，§9申请人为独立身份；法院增定较高分担不提升部门信托划转五百上限 | §9申请者可能不是患者，后半限部门信托与第211D章指定代理，取无争议应付且有余额者，不推定本人总义务上限
theorem appointedCosts :
    counselAppointment true false false = true ∧ counselAppointment true false true = false ∧
    trustTransfer 800 700 = 500 ∧ trustTransfer 300 700 = 300 := by decide

def canSuspend (rightCode : Nat) (inpatient authorized priorRisk failed futile : Bool) :=
  (rightCode == 1 || rightCode == 3 || rightCode == 6) &&
  inpatient && authorized && priorRisk && (failed || futile)
def mailOpen (authorized documented inPresence unread solePurpose : Bool) :=
  authorized && documented && inPresence && unread && solePurpose
--@ 33498 | 暂停权只及电话、一般探访和户外三项，不能据此冻结通信或律师探访；有记录的查违禁品例外仍不可读信 | 字母次序编号，限住院、法定负责人、既往行使显示近期严重风险，替代失败或徒劳，期限及记录另核
theorem mailAndVisitors :
    canSuspend 3 true true true false true = true ∧ canSuspend 5 true true true false true = false ∧
    canSuspend 2 true true true true true = false ∧ mailOpen true true true false true = false ∧
    mailOpen true true true true true = true := by decide
def lawyerAccess (represents consent entitledMeeting : Bool) :=
  (represents,represents && consent,represents && consent && entitledMeeting)
--@ 33498 | 被代理人接触、病历查阅与参加计划会议的条件有别，会议另须本人参加或有权参加 | 合格律师或监督下倡导人，按同意覆盖后列事项解读，保留其他州或联邦路径，未越过本人拒访
theorem counselRights :
    lawyerAccess true false true = (true,false,false) ∧ lawyerAccess true true false = (true,true,false) ∧
    lawyerAccess true true true = (true,true,true) := by decide
def remote (qualified unforeseeable unavailable : Bool) :=
  qualified && (unforeseeable || unavailable)
def civilClaims (denied caused agencyNotice substantial : Bool) :=
  (denied && caused, agencyNotice && substantial)
--@ 33499 33498 | 无适格双语临床人员的急性精神服务中，可预见但本次雇员及签约口译均无法提供，仍可用合格远程；权利告示翻译不能替代 | 限符合法定语言条件者。个人民事路径须因未合理安排导致拒绝，州检察总长路径另核监管机关书面通知及严重不合规
theorem interpreters :
    remote true false true = true ∧ remote true false false = false ∧ remote false true true = false ∧
    civilClaims true true false true = (true,false) ∧ civilClaims true false true true = (false,true) := by decide
def recoveryFloor (violations : Nat) := 250*violations
--@ 33499 | 在合格个人及时诉请且违规次数已判定的前提下，每增加一次违规法定最低额增二百五十美元 | 三年从未提供合格服务算，无须行政穷尽；未计算实际损害与最低额关系、合理费用或每次事件如何计数
theorem perViolation (n : Nat) : recoveryFloor (n+1) = recoveryFloor n + 250 := by
  unfold recoveryFloor; omega

def relocation (privateUnit approved urgent pendingExit : Bool) (noticeBefore noticeAfter : Nat) :=
  (!privateUnit || approved) && (if urgent then decide (noticeAfter ≤ 24)
    else !pendingExit && 6 ≤ noticeBefore)
--@ 33507 33484 | 已按§11通知离开且最终决定未作时普通调动受阻，紧急调动可事后24小时内通知但不免私立接收批准 | 已认定适合，分别为事前日数及事后小时，通知书面且送达适格人，紧急须立即转移，不解读离开请求自动解除收治
theorem transferEmergency :
    relocation false true false true 6 0 = false ∧ relocation true false true true 0 20 = false ∧
    relocation true true true true 0 24 = true ∧ relocation false true true false 0 25 = false := by decide
def returnLimit (months : Nat) (insanity incompetent : Bool) :=
  months < 6 || insanity || incompetent
--@ 33508 33484 | 未经许可离院六个月整已不在一般回送授权，因精神状态无罪或被认定无受审能力者不受该时限 | 未经许可外给，不能把有§11离开资格当然归类为擅离；回送人及四方通知另核
theorem absenceLimit :
    returnLimit 5 false false = true ∧ returnLimit 6 false false = false ∧
    returnLimit 6 false true = true ∧ returnLimit 6 true false = true := by decide
def freeClinic (needy required medicaid : Bool) := needy && required && !medicaid
def outOfPocket (assessed thirdParty assets : Nat) := min (assessed-thirdParty) (assets-1000)
--@ 33509 33510 | 贫困门诊药品免费规则对医疗援助适格者转引专章，照护个人追收额另受第三方未覆盖余额与保留财产限制 | 前项false非拒绝免费；后项仅演示已个别调整、只向本人现有可计现金取偿的上界，不及他人或未来收入
theorem clinic :
    freeClinic true true false = true ∧ freeClinic true true true = false ∧
    outOfPocket 500 300 1100 = 100 ∧ outOfPocket 500 500 1800 = 0 := by decide
def warningException (identified threat intent ability history imminent precautions : Bool) :=
  identified && ((threat && intent && ability) || (history && imminent)) && !precautions
def prudent (reasonable warning police voluntary legalStep : Bool) :=
  reasonable && (warning || police || voluntary || legalStep)
--@ 33516 33482 | 明示威胁路径缺能力表征时仍可能经已知暴力史及紧迫危险路径；合理防范不必同时完成全部列举事项 | 限持照专业人员、法定严重风险和可合理识别对象，合理努力与专业安全判断外给，只测无义务原则的例外，不推定责任
theorem reasonableEffort :
    warningException true true true false false false false = false ∧
    warningException true true true false true true false = true ∧
    warningException true true true true true true (prudent true false true false false) = false := by decide

end MA.Access51.Access
#print axioms MA.Access51.Access.threeYears
#print axioms MA.Access51.Access.affidavitLimit
#print axioms MA.Access51.Access.papersDiverge
#print axioms MA.Access51.Access.proofGap
#print axioms MA.Access51.Access.partTime
#print axioms MA.Access51.Access.allowanceThreshold
#print axioms MA.Access51.Access.lastDollar
#print axioms MA.Access51.Access.inflation
#print axioms MA.Access51.Access.composition
#print axioms MA.Access51.Access.feeRatio
#print axioms MA.Access51.Access.neighbor
#print axioms MA.Access51.Access.independentPath
#print axioms MA.Access51.Access.agencyPair
#print axioms MA.Access51.Access.adoptionBound
#print axioms MA.Access51.Access.leavingCare
#print axioms MA.Access51.Access.ageClash
#print axioms MA.Access51.Access.delegatedReading
#print axioms MA.Access51.Access.twoClients
#print axioms MA.Access51.Access.fundingOrder
#print axioms MA.Access51.Access.transferOnly
#print axioms MA.Access51.Access.priorDegree
#print axioms MA.Access51.Access.associateDifference
#print axioms MA.Access51.Access.dateDifference
#print axioms MA.Access51.Access.shortService
#print axioms MA.Access51.Access.aide
#print axioms MA.Access51.Access.honors
#print axioms MA.Access51.Access.repaidBound
#print axioms MA.Access51.Access.noInterest
#print axioms MA.Access51.Access.signing
#print axioms MA.Access51.Access.mentor
#print axioms MA.Access51.Access.discretion
#print axioms MA.Access51.Access.yearFour
#print axioms MA.Access51.Access.anotherRole
#print axioms MA.Access51.Access.earlyCare
#print axioms MA.Access51.Access.preferenceOrder
#print axioms MA.Access51.Access.separateBoards
#print axioms MA.Access51.Access.recovery
#print axioms MA.Access51.Access.middleDip
#print axioms MA.Access51.Access.votingDenominator
#print axioms MA.Access51.Access.missionSplit
#print axioms MA.Access51.Access.expansionRoutes
#print axioms MA.Access51.Access.silence
#print axioms MA.Access51.Access.twoStages
#print axioms MA.Access51.Access.trainingClock
#print axioms MA.Access51.Access.budgetForms
#print axioms MA.Access51.Access.confidentialEvaluation
#print axioms MA.Access51.Access.blindPurchase
#print axioms MA.Access51.Access.localRelease
#print axioms MA.Access51.Access.publicBid
#print axioms MA.Access51.Access.excludedFacilities
#print axioms MA.Access51.Access.fundingContingency
#print axioms MA.Access51.Access.publicAssets
#print axioms MA.Access51.Access.protectedAllocation
#print axioms MA.Access51.Access.cycle
#print axioms MA.Access51.Access.dualReporting
#print axioms MA.Access51.Access.endowments
#print axioms MA.Access51.Access.publicContract
#print axioms MA.Access51.Access.trainingThreshold
#print axioms MA.Access51.Access.salarySplit
#print axioms MA.Access51.Access.forcedAmount
#print axioms MA.Access51.Access.protectedReferral
#print axioms MA.Access51.Access.track
#print axioms MA.Access51.Access.eveningCost
#print axioms MA.Access51.Access.preference
#print axioms MA.Access51.Access.electionGap
#print axioms MA.Access51.Access.effectivePay
#print axioms MA.Access51.Access.costCeiling
#print axioms MA.Access51.Access.distinctCredits
#print axioms MA.Access51.Access.exemption
#print axioms MA.Access51.Access.serviceCredit
#print axioms MA.Access51.Access.trainingInformation
#print axioms MA.Access51.Access.campusCapacity
#print axioms MA.Access51.Access.confidentialityFirst
#print axioms MA.Access51.Access.coverageAge
#print axioms MA.Access51.Access.developmentalTension
#print axioms MA.Access51.Access.twoReports
#print axioms MA.Access51.Access.privilegeScope
#print axioms MA.Access51.Access.invocation
#print axioms MA.Access51.Access.licensing
#print axioms MA.Access51.Access.deathNoAllegation
#print axioms MA.Access51.Access.recipients
#print axioms MA.Access51.Access.notSubstantiated
#print axioms MA.Access51.Access.falseReportPressure
#print axioms MA.Access51.Access.agencyReview
#print axioms MA.Access51.Access.forwarding
#print axioms MA.Access51.Access.screening
#print axioms MA.Access51.Access.delayIsNotAutomatic
#print axioms MA.Access51.Access.agencyMismatch
#print axioms MA.Access51.Access.twoTens
#print axioms MA.Access51.Access.consenting
#print axioms MA.Access51.Access.ordinaryHearing
#print axioms MA.Access51.Access.emergencyExtension
#print axioms MA.Access51.Access.separateAuthority
#print axioms MA.Access51.Access.ownMotion
#print axioms MA.Access51.Access.finalReferrals
#print axioms MA.Access51.Access.differentNotice
#print axioms MA.Access51.Access.counselWindow
#print axioms MA.Access51.Access.longerHearing
#print axioms MA.Access51.Access.forcedDay
#print axioms MA.Access51.Access.nextDay
#print axioms MA.Access51.Access.sameDayPossible
#print axioms MA.Access51.Access.alternativeFacility
#print axioms MA.Access51.Access.separateDecision
#print axioms MA.Access51.Access.appointedCosts
#print axioms MA.Access51.Access.mailAndVisitors
#print axioms MA.Access51.Access.counselRights
#print axioms MA.Access51.Access.interpreters
#print axioms MA.Access51.Access.perViolation
#print axioms MA.Access51.Access.transferEmergency
#print axioms MA.Access51.Access.absenceLimit
#print axioms MA.Access51.Access.clinic
#print axioms MA.Access51.Access.reasonableEffort
