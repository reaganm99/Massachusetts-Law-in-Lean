import Std

namespace MAPayment
-- Member only. Input for the specific person, service and day.
structure Data where
  eligible : Bool
  typeCovers : Nat → Bool
  programOK : Nat → Bool
  prerequisites : Nat → Bool
  plan : Bool -- enrolled in one of the four in 450.105(A)(3)
  contracted : Nat → Bool
  arrangedOrProvided : Bool
  deriving Inhabited

def member (d : Data) (ch : Nat) :=
  d.eligible && d.typeCovers ch && d.programOK ch
-- Standard; payee distinct from plan. Funding restrictions modelled as necessary gates.
def direct (d : Data) (ch : Nat) :=
  member d ch && d.prerequisites ch &&
   (!(d.plan && d.contracted ch) || (ch == 421 && !d.arrangedOrProvided))
def basic : Data := ⟨true,fun _ => true,fun _ => true,fun _ => true,true,fun _ => true,false⟩

-- @ 6985 7457|Standard四计划内合同覆盖且未由计划提供或安排的家庭计划服务可通过例外，其他同条件项目不能|仅限向计划以外主体直接付款的该项障碍，421指家庭计划服务
theorem contractException (d : Data) (ch : Nat) (p : d.plan) (c : d.contracted ch) :
    direct d ch = true ↔ member d ch ∧ d.prerequisites ch ∧ ch = 421 ∧ d.arrangedOrProvided = false := by
  simp [direct,p,c,and_assoc]

-- @ 6563 6578 6841 7098 7185 7306 7457|实验室、视力、听力助听、听力学、独立诊断与放疗服务，合同覆盖可阻断向非计划方付款|假设均属该人Standard承保并满足项目条件，放疗及独立诊断不从名称推定在清单内
theorem diagnosticPlanBlock :
    [401,402,413,426,431,436].all (fun s => member basic s && !direct basic s) = true := by decide

-- @ 6598 6751 6854 7114 7140 7337 7382 7457|居家护理、耐用设备、独立护士、氧疗设备、假肢、CSN机构、矫形具分别受承保类型限制，合同外也须满足支付前提|示例均无该项支付前提，保留各自服务范围
theorem homePrerequisites :
    let d := { basic with contracted := fun _ => false, prerequisites := fun _ => false }
    [403,409,414,427,428,438,442].all (fun s => member d s && !direct d s) = true := by decide

-- @ 6636 6686 6704 6835 6954 7057 7217 7368 7403 7457|社区卫生中心、药房、交通、透析、牙科、足科、医师、脊医及针灸各有项目限制，承保不抵消限制|假定就本次服务项目限制未通过，不推断其他服务资格
theorem outpatientLimits :
    let d := { basic with programOK := fun _ => false }
    [405,406,407,412,420,424,433,441,447].all (fun s => d.typeCovers s && !member d s) = true := by decide

-- @ 6772 6874 7043 7077 7269 7287 7320 7542 7559 7612 7712 7457|门诊医院、急性住院、独立手术中心、精神科住院与门诊、慢性住院、临终关怀、紧急门诊、护理设施、独立分娩中心及绝育诊所均须按具体保障类型核资格|缺乏本服务承保的反例，不对具体保障产品作否定断言
theorem facilities :
    let d := { basic with typeCovers := fun _ => false }
    [410,415,423,425,434,435,437,455,456,457,485].all (fun s => d.eligible && !member d s) = true := by decide

def temporary (evs : Bool) (card : Option Bool) (copy other : Bool) :=
  (card.getD evs, card.isSome && copy && other)
-- @ 7458|临时卡与EVS冲突以卡为准，依卡提供服务请款还需副本及其他前提|元组第二项只检验依卡请款所需文件与其他先决条件
theorem temporaryConflict :
    temporary false (some true) false true = (true,false) ∧
    temporary true (some false) false true = (false,false) := by decide

def behavioral (four excluded optIn within emergency : Bool) :=
  !four && (!excluded || optIn) && within && !emergency
def sole (d : Data) (ch : Nat) (excluded optIn within emergency : Bool) :=
  member d ch && behavioral d.plan excluded optIn within emergency
-- @ 6823 6897 6919 7159 7415 7662 7467|心理师、精神日间治疗、成瘾治疗、心理中心、社区行为中心及独立行为临床人员所涉合同内非紧急行为健康项目，排除管理式医疗者另参保承包方时恢复专属路径|假定符合承保和其他资格且未入四计划，限行为健康服务
theorem behavioralOptIn :
    let d := { basic with plan := false }
    [411,417,418,429,448,462].all (fun s =>
      !sole d s true false true false && sole d s true true true false &&
      !sole d s true true true true) = true := by decide

def programBehavior (d : Data) (s : Nat) (clinical : Bool) := member d s && clinical
-- @ 7645 7684 7467|CSP与PACT的临床标准独立于行为健康承包方排除规则，入四计划排除专属路径不免标准|临床标准合格取外部判定，未计算合同金额
theorem clinicalStandard :
    [461,464].all (fun s => member basic s && !sole basic s false true true false &&
      !programBehavior basic s false && programBehavior basic s true) = true := by decide

def adultDay (a : Nat) := decide (18 ≤ a)
def foster (a : Nat) := decide (16 ≤ a)
def habilitation (a dx : Nat) := decide (18 ≤ a ∧ dx < 22)
-- @ 6623 6718|成人日间健康与成人寄养年龄范围差为16至17周岁|仅比较明文年龄，诊断年龄给定
theorem ageGap (a : Nat) :
    (foster a && !adultDay a) = true ↔ 16 ≤ a ∧ a < 18 := by simp [foster,adultDay]
-- @ 6933|恰好22岁确诊不满足日间能力训练诊断条件|仅限DD或ID
theorem diagnosis : habilitation 23 21 = true ∧ habilitation 23 22 = false := by decide

def pca (d : Data) (home auth permanent chronic impaired necessary : Bool) (pcmADLs : Nat) :=
  member d 422 && home && auth && (permanent || chronic) && impaired && necessary && decide (pcmADLs ≥ 2)
-- @ 7011|适宜在家、有授权、永久或慢性残疾妨碍ADL及IADL且机构认定医疗必要仍需PCM确认至少两项ADL需身体协助|不将IADL计入数量，授权与认定为输入
theorem oneInsufficient (d : Data) (h a p c i n : Bool) :
    pca d h a p c i n 1 = false ∧ pca basic true true false true true true 2 = true := by
  simp [pca,member,basic]

def extension (afterAprilFirst : Bool) (threeMonths sept : Nat) :=
  if afterAprilFirst then max threeMonths sept else threeMonths
-- @ 7357|早期干预转出获延长，4月1日后出生才可能因当年9月1日而延后截止|以同一日历坐标输入第三生日加三月及当年9月1日，不裁定截止日是否包含
theorem laterCutoff (a b : Nat) (h : a < b) :
    extension false a b < extension true a b := by simp [extension,Nat.max_eq_right (Nat.le_of_lt h),h]

def rehabPrior (ot pt speech : Nat) := decide (ot > 20 ∨ pt > 20 ∨ speech > 35)
def rehabQuote (free dph carf psychology audio medical evaluation : Bool) (usual schedule : Nat) :=
  if free && dph && carf && !psychology && !audio && (!medical || evaluation)
  then some (min usual schedule) else none
-- @ 7182|十二个月内含团体到访的OT和PT分别20次、言语35次边界，综合康复评估所必需医疗服务可用较低价，心理服务除外|freestanding且DPH许可及CARF认证，通常费指非会员，授权不取代其他前提
theorem rehab :
    rehabPrior 20 20 35 = false ∧ rehabPrior 21 0 0 = true ∧ rehabPrior 0 0 36 = true ∧
    rehabQuote true true true false false true true 59 60 = some 59 ∧
    rehabQuote true true true true false false false 59 60 = none := by decide

inductive Plan where
  | standard | common | carePlus | family | other
  deriving DecidableEq
def inmate (facility adjudicated sentenced eligible former medicare : Bool) (years : Nat) (enrolled : Option Plan) :=
  let base := facility && (adjudicated || sentenced)
  (base && eligible && (decide (years < 21) || (former && decide (18 ≤ years ∧ years < 26))),
   base && enrolled.isSome && enrolled != some .other && decide (years < 65) && !medicare)
-- @ 7438|CAA与回归演示互不蕴含，前寄养25岁有Medicare资格与26岁无Medicare资格为双向反例|仅449.412(C)(D)服务群适格门槛，facility指参与机构在押人
theorem reentry :
    inmate true false true true true true 25 (some .standard) = (true,false) ∧
    inmate true true false true true false 26 (some .family) = (false,true) ∧
    inmate true true false true false false 65 (some .carePlus) = (false,false) := by decide

def doula (d : Data) (period tf extraAuthorized : Bool) (minutes spent : Nat) : Option Nat :=
  let amount := if minutes ≤ 60 then 10000 else 15000
  if member d 463 && period && minutes > 0 && minutes ≤ 90 &&
     tf == decide (60 < minutes) && (extraAuthorized || decide (spent + amount ≤ 80000))
  then some amount else none
-- @ 7673 227|助产陪护围产访视60与61分钟对应不同修饰码和价款，个人同围产期800美元上限有额外事前授权例外|仅测试整笔表价能否通过限制，不判断部分支付，不含分娩支持
theorem perinatal :
    doula basic true false false 60 70000 = some 10000 ∧
    doula basic true true false 61 70000 = none ∧
    doula basic true true true 61 70000 = some 15000 ∧
    doula basic false true true 61 0 = none := by decide
end MAPayment

#print axioms MAPayment.contractException
#print axioms MAPayment.diagnosticPlanBlock
#print axioms MAPayment.homePrerequisites
#print axioms MAPayment.outpatientLimits
#print axioms MAPayment.facilities
#print axioms MAPayment.temporaryConflict
#print axioms MAPayment.behavioralOptIn
#print axioms MAPayment.clinicalStandard
#print axioms MAPayment.ageGap
#print axioms MAPayment.diagnosis
#print axioms MAPayment.oneInsufficient
#print axioms MAPayment.laterCutoff
#print axioms MAPayment.rehab
#print axioms MAPayment.reentry
#print axioms MAPayment.perinatal
