import Std
namespace MAPayment

def floor3 (usual second scheduled : Nat) := min usual (min second scheduled)
def family99202 (timed : Bool) (minutes usual billed : Nat) : Option Nat :=
 if timed && minutes < 15 then none else some (floor3 usual billed 9514)
-- @ 195 263 356|312新病人99202按时间选择须满15分钟，A0425载客英里价与H0038家庭同伴15分钟价按各自三重限制|312与327第二基数为实际申报，352为他方接受额，其他编码条件预设合格
theorem tripleCap :
    family99202 true 14 9900 9800 = none ∧ family99202 true 15 9900 9300 = some 9300 ∧
    floor3 650 640 645 = 640 ∧ floor3 3000 2800 2891 = 2800 := by decide

def s5102 (habil : Bool) (higher : Bool) :=
  if habil then (if higher then 16785 else 12591) else (if higher then 13672 else 9949)
-- @ 190 334|成人日间健康S5102普通与TG档和能力训练社区U1及U2日额交错，裸代码不能确定价序|只含列明等级，不含部分日
theorem sameCode :
    s5102 false false < s5102 true false ∧ s5102 true false < s5102 false true ∧
    s5102 false true < s5102 true true := by decide

def cansDifference (usual : Nat) := min usual 24560 - min usual 22910
-- @ 163 168|T1040的HA与HB日价差非90791加HA进行CANS的差额，后者第一金额列还受通常收费限制|仅比较日价与诊断价各自的增量，未将两单位相加
theorem haModifier :
    24186 - 23390 = (796 : Nat) ∧ cansDifference 25000 = 1650 ∧ cansDifference 22910 = 0 := by decide

def anesthesia (a b minutes : Nat) := 1990 * max a b + 133 * minutes
-- @ 212|同次两手术麻醉基础只取较大单位，叠加会恰好多算较小单位的基础费|仅基本及时间最高单位额，未含执业方式修正
theorem doubleBase (a b m : Nat) :
    1990 * (a+b) + 133*m = anesthesia a b m + 1990 * min a b := by unfold anesthesia; omega

def panel : Nat → Option Nat
  | 1 | 2 => some 560 | 3 => some 714 | 4 => some 754 | 5 => some 839 | 6 => some 841 | _ => none
-- @ 233|自动面板1和2项同价，5到6项只增2分|限面板合资格测试前六档，空值不代表不支付
theorem panelSteps :
    panel 1 = panel 2 ∧ (panel 5).map (· + 2) = panel 6 ∧ panel 3 ≠ panel 2 := by decide

def imaging (first : Bool) := if first then (13232,4212,9019) else (2570,648,1922)
-- @ 223|70015的PC和TC相加比总额少一分，70030刚好一致|仅核表，不确定分开结算规则
theorem components :
    let (t,p,c) := imaging true
    let (v,x,y) := imaging false
    p+c+1=t ∧ x+y=v := by decide

def listedPrice : Nat → Option Nat
 | 76512 | 76513 => some 10311
 | 90460 | 90471 | 90473 => some 2045
 | 90461 | 90472 | 90474 => some 984
 | 92541 => some 5221
 | 92542 => some 5386
 | _ => none
-- @ 207 218 251|两种眼超声同价，三组904xx成对相同，但两种眼震记录测试异价|只比指定代码表价，92542要求至少四位置，编码合格外给
theorem codePairs :
    listedPrice 76512 = listedPrice 76513 ∧ listedPrice 90460 = listedPrice 90471 ∧
    listedPrice 90472 = listedPrice 90474 ∧ listedPrice 92541 ≠ listedPrice 92542 := by decide

def restorative (people units : Nat) : Option Nat :=
  if units != 1 || people == 0 then none else some (if people == 1 then 7364 else 3153)
-- @ 307|92507个人及92508两人起团体每访最多一个单位|两种言语类治疗，团体价格不推导整组收费
theorem visitLimit :
    restorative 2 1 = some 3153 ∧ restorative 1 1 = some 7364 ∧ restorative 2 2 = none := by decide

def barnstable (days : Nat) (compliant : Bool) :=
  if days ≤ 60 then (if compliant then 27009 else 25956) else (if compliant then 21289 else 20458)
-- @ 313|Barnstable常规居家临终服务第61天转UD档，两种合规状态均下降且差额变化|从第1日起算，仅对应2025年10月1日生效的该表
theorem hospice :
    barnstable 60 true - barnstable 61 true = 5720 ∧ barnstable 60 false - barnstable 61 false = 5498 := by decide

def rn (agency night holiday : Bool) :=
  if holiday then (if agency then 3312 else 2822)
  else if night then (if agency then 2514 else 2088) else (if agency then 2361 else 1946)
-- @ 317 387|临时护士HSA1示例12小时加权均价与持续熟练护理T1002机构及个人夜间周末价分别核算|前者仅条文示例，后者单患者非假日15分钟，周末按夜间输入
theorem nurseUnits :
    8*7103+4*7529 = (12*7245 : Nat) ∧ rn true true false > rn false true false ∧
    rn false true false > rn false false false := by decide

inductive Decision where
 | packaged | individual | fixed (cents : Nat)
 deriving DecidableEq
def fasc (listed : Option Nat) (unusual : Bool) : Decision :=
 if unusual then .individual else match listed with
 | none => .individual
 | some 0 => .packaged
 | some n => .fixed n
-- @ 329|FASC授权未列与IC走个案，列明零额属于打包不单付|仅普通情形设施部分，异常与零额并存的优先序未证明
theorem zeroDistinct :
    fasc none false = .individual ∧ fasc (some 0) false = .packaged := by decide

def grouped (aac : Nat) := decide (aac < 500)
-- @ 292|AAC正好5美元不入低成本可合并路径，已具Medicare费的新码三档比例不同|只检验比较与基准100美元的表价，不裁定加价及舍入
theorem devices :
    grouped 499 = true ∧ grouped 500 = false ∧ (9400 : Nat) > 8200 ∧ (8200 : Nat) > 7076 := by decide

def fundSafe (before payment : Nat) := decide (payment + 500000 ≤ before)
-- @ 256|计入年度50万美元行政转拨后，新增开支仍须保证年末不赤字|美元，before已扣除其他开支；非拨款优先级
theorem noDeficit (n : Nat) : fundSafe (500000+n) n = true ∧ fundSafe (500000+n) (n+1) = false := by
  simp [fundSafe];omega

def pcaInitial (coded : Bool) : Option Nat := if coded then some 26541 else none
def twoADLs (n : Nat) := decide (n ≥ 2)
-- @ 178 7011|PCA初评99456即使按265.41美元列价也不单独满足个人护理两项ADL门槛|初评事项与PCM需求结论独立
theorem evaluationNotApproval :
    pcaInitial true = some 26541 ∧ twoADLs 1 = false := by decide

inductive ChildSite where
  | daycare | hospital | ordinary
def childVisit : ChildSite → Nat
  | .daycare => 3595 | .hospital => 3595 | .ordinary => 3595
def identification97151 (quarters : Nat) := quarters * 3073
-- @ 340 376|列明三种H2015儿童访视同一单位价，97151按合格专业人员每15分钟另计|只核指定表项，不认定跨服务并计
theorem childServices (whereSeen : ChildSite) (units : Nat) :
    childVisit whereSeen = 3595 ∧ identification97151 (units+1) = identification97151 units + 3073 := by
  constructor
  · cases whereSeen <;> rfl
  · unfold identification97151;omega

-- @ 381 418|ABI-N及MFP-CL成人陪伴机构15分钟8.04美元，80%栏精确产生不足整分，非414单人10.70美元|不擅自选择舍入方法或套用其他项目
theorem fractional :
    804*80 % 100 = (20 : Nat) ∧ (804 : Nat) < 1070 := by decide
end MAPayment

#print axioms MAPayment.tripleCap
#print axioms MAPayment.sameCode
#print axioms MAPayment.haModifier
#print axioms MAPayment.doubleBase
#print axioms MAPayment.panelSteps
#print axioms MAPayment.components
#print axioms MAPayment.codePairs
#print axioms MAPayment.visitLimit
#print axioms MAPayment.hospice
#print axioms MAPayment.nurseUnits
#print axioms MAPayment.zeroDistinct
#print axioms MAPayment.devices
#print axioms MAPayment.noDeficit
#print axioms MAPayment.evaluationNotApproval
#print axioms MAPayment.childServices
#print axioms MAPayment.fractional
