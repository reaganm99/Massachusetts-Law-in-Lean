import Std
namespace MALicensing
def procurement (executive legal : Bool) := executive && !legal
-- @ 15977|行政机关采购法律服务被排除于一般适用路径|假定无法律另定
theorem counsel : ¬ procurement true true ∧ procurement true false := by decide
abbrev smallUnit (storage output : Nat) := storage < 25000 ∧ output < 2000
-- @ 18129|储量低于门槛但日产能恰为2000不满足小型单元两项门槛|加仑与MMBtu，仅第一分支
theorem gasUnit : ¬ smallUnit 24999 2000 ∧ smallUnit 24999 1999 := by decide
abbrev containment (volume maximum : Nat) := 2*volume ≥ 3*maximum
-- @ 18139|围护容量按最大液量而非当前液量计算150%|仅定义中容量项
theorem tank : containment 150 100 ∧ ¬ containment 150 101 := by decide
def standard (sulfur : Bool) : Nat := if sulfur then 21 else 120
-- @ 18145|二氧化硫标准较氮氧化物低每兆瓦时0.099磅|千分之一磅，主燃料满载华氏50度
theorem emissions : standard false - standard true = 99 := by decide
def decisionMonths (large : Bool) : Nat := if large then 15 else 12
-- @ 18147|完整通知后第13月LCEIF仍在期内而SCTDIF超出通常期限|仅比较两类，无延期
theorem deadlines : 13 ≤ decisionMonths true ∧ 13 > decisionMonths false := by decide
abbrev petition (decision filing : Nat) := decision ≤ filing ∧ filing ≤ decision+30
-- @ 18158|地方最终决定后第31日申请重新裁决超过通常期限|仅第1款a或b
theorem rehearing (d : Nat) : ¬ petition d (d+31) := by unfold petition;omega
abbrev assess (rule template : Nat) := rule ≤ 5 ∧ template ≤ 5
-- @ 18163|颁布五年内只评估规则而第六年才评估模板不足|不要求实际修订
theorem templateDue : ¬ assess 4 6 := by decide
abbrev intent (days : Nat) := 60 ≤ days ∧ days ≤ 90
-- @ 18175|意向通知并非越早越好，提前91日落在定义窗口外|仅时间要件
theorem window : intent 90 ∧ ¬ intent 91 := by decide
abbrev progress (assessment deadline : Nat) := assessment + 60 ≤ deadline
-- @ 18186|主持人应在审查期限前至少60日评估进度|不推出默示批准
theorem checkPoint (n : Nat) : ¬ progress n (n+59) := by unfold progress;omega
abbrev meeting (total excluded : Nat) := total ≥ excluded+48
-- @ 18193|普通会议公告提前72小时含48周末小时不足|不含紧急情形，剔除时间去重
theorem weekend : ¬ meeting 72 48 := by decide
def complaintNotice (days : Nat) (council agency others press : Bool) := decide (days ≥ 7) && council && agency && others && press
-- @ 18202|申请前提前七日通知但缺报纸公告不足|假定通常送达路径
theorem publish : ¬ complaintNotice 7 true true true false := by decide
def alternative (dependent anySite coastal : Bool) := anySite && (!dependent || coastal)
-- @ 18207|声称依赖海岸时仅有非海岸替代地不足|只核海岸替代地点要求
theorem shoreline : ¬ alternative true true false := by decide
end MALicensing
#print axioms MALicensing.counsel
#print axioms MALicensing.gasUnit
#print axioms MALicensing.tank
#print axioms MALicensing.emissions
#print axioms MALicensing.deadlines
#print axioms MALicensing.rehearing
#print axioms MALicensing.templateDue
#print axioms MALicensing.window
#print axioms MALicensing.checkPoint
#print axioms MALicensing.weekend
#print axioms MALicensing.publish
#print axioms MALicensing.shoreline
