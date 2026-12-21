import Std
namespace MA.ChildConditions
def review (age : Nat) (findings changed approvedChange : Bool) :=
 decide (age ≥ 2) || (findings && (!changed || approvedChange))
def market (age items : Nat) (intended drug : Bool) :=
 if drug || (intended && decide (age < 2)) then 100*items else 0
--@ 24506 29267 | 同为未满两岁界限，尸检报告改动仍须首席核准，跳蚤市场幼儿食品按件上限，药品不受幼儿年龄条件限制 | 不同制度分别计死亡时年龄与预定消费年龄，食品已制造包装，按两件仅计本条最高额
theorem infants (n : Nat) :
 (¬ review n true true false ↔ n < 2) ∧
 (market n 2 true false = 200 ↔ n < 2) ∧ market n 2 false true = 200 := by
 simp [review,market]
def extended (age days : Nat) (physical motherSuitable sameFacility : Bool) :=
 decide (60 < days) && !(physical || (decide (age < 3) && motherSuitable && sameFacility))
def early (age : Nat) (identified risk : Bool) := decide (age < 3) && (identified || risk)
--@ 25825 31981 | 无体况理由时超过60日留置的母亲例外需合适且同院；早期干预的风险路径不要求已确诊 | 三岁以下按不含三周岁建模，前者仅为禁止触发，后者只核服务对象定义
theorem thirdBirthday (a : Nat) :
 (¬ extended a 61 false true true ∧ early a false true) ↔ a < 3 := by simp [extended,early]
--@ 25825 | 体况必要或可取路径独立于同院母亲限制，恰六十日尚未触发 | 只测本条超期禁止，不判其他照护标准
theorem duration : ¬ extended 3 60 false false false ∧ extended 3 61 false true true ∧
 ¬ extended 3 61 true false false ∧ extended 2 61 false true false := by decide
def admission (age : Nat) (guardianship : Bool) :=
 (decide (16 ≤ age),decide (age < 18),guardianship)
--@ 33483 | 自愿入院本人申请与未成年人家长申请在16至17岁重叠，既有监护关系的独立申请分支不由成年自动消灭 | 申请资格不代表必须接纳，未判断律师咨询、医疗需要或监护事实
theorem overlapping (a : Nat) (g : Bool) :
 (admission a g = (true,true,g) ↔ a=16 ∨ a=17) ∧
 admission 18 true = (true,false,true) := by simp [admission]; omega
def release (age : Nat) (patient station request : Bool) :=
 decide (age < 18) && (patient || station) && request
def notification (age : Nat) (custody : Bool) := custody && decide (age < 18)
def consent (juvenile guardian : Bool) := juvenile && guardian
--@ 31883 31959 | 保护性拘留的未成年人即时通知与按监护人请求移交属于不同义务，无请求不妨碍通知；111B另有双重同意条件 | 固定两章各自合法拘留，非同案合并适用；两人同意只适用于原需同意事项
theorem duties (n : Nat) :
 (notification n true ∧ ¬ release n false true false ∧ release n false true true) ↔
 n < 18 ∧ ¬ consent true false := by simp [release,notification,consent]
def missing (age : Nat) (absent unknown : Bool) :=
 decide (age < 18) && absent && unknown
def harassment (defendant : Nat) (plaintiffVenue : Bool) :=
 decide (defendant < 18) && plaintiffVenue
def transport (n : Nat) (trialPlacement under119 : Bool) :=
 decide (n < 18) && trialPlacement && under119
--@ 20143 43822 24485 | 未满18本身不足以认定失踪、完成少年法院地域选择或落入警长运输列举项，三个条件可各自失败 | 分别按照护人不知下落、被告年龄和原告居住地、119章法院安置；不排除其他运输依据
theorem parties (n : Nat) (h : n < 18) :
 missing n true true ∧ ¬ missing n true false ∧
 harassment n true ∧ ¬ harassment n false ∧
 transport n true true ∧ ¬ transport n false true := by simp [missing,harassment,transport,h]
def juvenileCustody (age : Nat) (confirmed discharged protect : Bool) :=
 confirmed && !discharged && protect && decide (18 ≤ age ∧ age < 21)
def support (age : Nat) (poor able : Bool) := poor && able && decide (age < 18)
--@ 33264 32908 | 已确认的部门控制且未提前解除时，从十八岁至二十一岁生日前存在为保护而移交的年龄窗口，此时父母已不承担117A此项扶助义务 | 只考虑本条控制路径和父母对贫困子女，其他扶养来源及移交裁量另判
theorem eighteenth (a : Nat) :
 (juvenileCustody a true false true ∧ ¬ support a true true) ↔ 18 ≤ a ∧ a ≤ 20 := by
 simp [juvenileCustody,support]; omega
def statement (age : Nat) (scope testifies material stronger other : Bool) :=
 other || (decide (age < 10) && scope && testifies && material && stronger)
--@ 42818 | 听到陈述者作证且其余特别条件满足，年龄从九到十只在无其他可采依据时改变两路径并集 | 仅限119章所列诉讼，合理努力可得证据比较及普通法另行认定
theorem evidence (other : Bool) :
 (statement 9 true true true true other ≠ statement 10 true true true true other) ↔ ¬ other := by
 cases other <;> decide
def discover (atDiscovery : Nat) (waiver fraudulent intentional injury : Bool) :=
 waiver && decide (atDiscovery < 18) && (fraudulent || intentional) && injury
def endYearAge (actAge : Nat) := max 18 actAge + 10
--@ 27100 43885 | 教育豁免以发现时未满十八为条件；另一民事诉权按损害发生年龄推算，未成年人十年期限暂停至十八，两个时点不能互换 | 限5(b)(3)获准豁免及260章4E特定诉因；整周年简化，不计算实际截止日，不限制前者起诉年龄
theorem clocks (a : Nat) (h : a < 18) :
 discover a true false true true ∧ ¬ discover 18 true true false true ∧
 endYearAge a = 28 ∧ endYearAge 19 = 29 := by
 simp [discover,endYearAge,h]; omega
def report (age days : Nat) (reported goodCause : Bool) :=
 reported && (decide (days ≤ 5 ∨ age < 18) || goodCause)
--@ 43801 | 受害时未满18免五日报告时限但不消除报告本身，成年人迟报另有正当理由分支 | 2025年7月1日后(b)，受害人即申请人，法定报告对象和正当理由外给
theorem victim (n d : Nat) (h : d > 5) :
 (report n d true false ↔ n < 18) ∧ ¬ report n d false true ∧ report n d true true := by
 simp [report]; omega
def watersport (age : Nat) (operator : Bool) := operator && decide (age < 18)
def accessories (age recipient : Nat) (transfer barred : Bool) :=
 !barred && decide (21 ≤ age) && (!transfer || decide (21 ≤ recipient))
--@ 28221 31204 | 未满十八操作者须参加指定水上安全项目；年满二十一者持有用品的保护与转让给未满二十一者的保护分离 | 分别限条列水上器具和94G章用品，未得保护不推出违法，其他例外外给
theorem twoAges (r : Nat) :
 (accessories 21 r false false ∧ ¬ accessories 21 r true false ∧ ¬ watersport r true) ↔
 18 ≤ r ∧ r < 21 := by simp [accessories,watersport]; omega
def responsibility (minor : Nat) (knowing participation funds controlled : Bool) :=
 knowing && participation && decide (minor < 18) && (funds || controlled)
def sealed (age : Nat) (agency necessary sealedInfo : Bool) :=
 decide (age < 17) && agency && necessary && sealedInfo
def validityChange (_minor : Bool) (otherGround : Bool) := otherGround
--@ 31139 44877 43395 | 十七周岁在引诱未成年条款年龄范围内但已不在未满十七的封存信息分支，定罪时未满十八本身不改变效力 | 三处分别按参与时、行为时和定罪时，列明事项已满足；普通封存记录有独立路径，不判断其他抗辩
theorem differentEvents (a : Nat) (g : Bool) :
 ((responsibility a true true true false ∧ ¬ sealed a true true true) ↔ a=17) ∧
 validityChange true g = validityChange false g := by
 simp [responsibility,sealed,validityChange]; omega
def indigent (n : Nat) (claim : Bool) := claim && decide (18 ≤ n)
def background (n : Nat) (household regular : Bool) := (household || regular) && decide (15 ≤ n)
--@ 41648 19628 | 指定住宅设施的同住者或常在场者在十五至十七岁落入记录审查，而贫困主张书面授权仍有未满十八例外 | 只比较各自年龄条件，未将记录审查等同于指纹检查
theorem checks (n : Nat) :
 (background n true false ∧ ¬ indigent n true) ↔ 15 ≤ n ∧ n < 18 := by
 simp [background,indigent]


#print axioms MA.ChildConditions.infants
#print axioms MA.ChildConditions.thirdBirthday
#print axioms MA.ChildConditions.duration
#print axioms MA.ChildConditions.overlapping
#print axioms MA.ChildConditions.duties
#print axioms MA.ChildConditions.parties
#print axioms MA.ChildConditions.eighteenth
#print axioms MA.ChildConditions.evidence
#print axioms MA.ChildConditions.clocks
#print axioms MA.ChildConditions.victim
#print axioms MA.ChildConditions.twoAges
#print axioms MA.ChildConditions.differentEvents
#print axioms MA.ChildConditions.checks
end MA.ChildConditions
