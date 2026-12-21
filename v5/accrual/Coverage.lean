import Std
namespace MA.FamilyCoverage
def ordinary (n : Nat) (eligible covered incapacitated : Bool) :=
 eligible && (decide (n < 26) || (covered && incapacitated))
def survivor (n : Nat) (onDutyCause remarried spouseDeath : Bool) :=
 onDutyCause && decide (n < 26) && !remarried && !spouseDeath
--@ 39265 22814 | 家庭组中因残疾不能谋生的既有受保人不受二十六岁限制；因公死亡续保的子女明列路径另受遗属再婚或死亡限制 | 两套保险分别满足主体条件，后者仅测明列未满二十六岁子女，不排除其他受养人分类
theorem dependent (n : Nat) :
 (ordinary n true true true ∧ ¬ survivor n true false false ↔ 26 ≤ n) ∧
 ¬ survivor 22 true true false ∧ survivor 22 true false false ∧ ¬ ordinary 26 true false true := by
 simp [ordinary,survivor]
def consultations (age days : Nat) (funded possible postpartum : Bool) :=
 funded && decide (days ≥ 5) && ((decide (age < 19) && possible) || postpartum)
--@ 19548 | 儿科会诊年龄边界不屏蔽产后抑郁迹象独立路径，拨款具备时可用天数仍须每周至少五天 | 面向法定提供者的州级计划，不是个体治疗资格
theorem program (days : Nat) :
 (consultations 19 days true false true ∧ ¬ consultations 19 days true true false ∧
 consultations 18 days true true false) ↔ 5 ≤ days := by simp [consultations]
def mandatory (age : Nat) (currentResident affordable : Bool) :=
 decide (18 ≤ age) && currentResident && affordable
def childOnly (atStart : Nat) (eligible seeking : Bool) :=
 decide (atStart < 21) && eligible && seeking
--@ 32074 39688 | 持续居民在保障可负担且有资格申请仅儿童计划时，普通投保要求与eligible child年龄重叠恰为十八至二十岁 | 取计划年初同日，不推定仅儿童计划即符合最低保障，排除新迁与宽限期
theorem overlap (n : Nat) :
 (mandatory n true true ∧ childOnly n true true) ↔ 18 ≤ n ∧ n ≤ 20 := by
 simp [mandatory,childOnly]; omega
def dental (age : Nat) (covered related : Bool) := decide (age < 18) && covered && related
--@ 39521 | 即使优选医疗合同涵盖未满十八者，不相关牙科或正畸项目不在本条要求中 | 限唇腭裂治疗，待遇其他条件及一般牙科保险另核
theorem cleft (n : Nat) : (dental n true true ∧ ¬ dental n true false) ↔ n < 18 := by
 simp [dental]
def adjustment (factorHundredths : Nat) (allEnrolled : Bool) :=
 allEnrolled && decide (67 ≤ factorHundredths ∧ factorHundredths ≤ 133)
--@ 39577 | 采用年龄调价时上下界关于1对称，最高与最低系数并非两倍，且必须覆盖全部适格计划参保者 | 系数取百分之一精度，限保证承保计划的该项调价，未计算其他系数
theorem premium (f : Nat) :
 (adjustment f true ↔ 67 ≤ f ∧ f ≤ 133) ∧
 (adjustment f true → adjustment (200-f) true) ∧ 133 < 2*67 ∧ ¬ adjustment 100 false := by
 simp [adjustment]; omega
def partner (age : Nat) (dependent registered : Bool) :=
 decide (18 ≤ age) && (dependent || registered)
def gross (age amount : Nat) (family resident : Bool) :=
 if family && resident && decide (18 ≤ age) then amount else 0
def identifier (age : Nat) (child : Bool) := child && decide (16 < age)
--@ 39058 27487 32924 | 受养子女申请表社保号与家庭收入归集门槛在整岁十七时分离，伴侣登记也不代替其十八岁门槛 | 118章over按整岁严格解释，79A限同住家庭成员，175M登记须在合格名册，三项独立假设
theorem seventeen (n : Nat) :
 (identifier n true ∧ gross n 100 true true = 0 ∧ ¬ partner n false true) ↔ n=17 := by
 simp [identifier,gross,partner]; omega
--@ 39058 | 合格登记与受扶养证明是两条替代路径，成年后有其一即可满足这个定义中的分支 | 受扶养按综合证据外给，不以某一因素自动认定
theorem partners : partner 18 false true ∧ partner 18 true false ∧ ¬ partner 18 false false := by decide
def wages (age cents : Nat) (family : Bool) :=
 decide (age > 17 ∧ cents < 800) && !family
def contractor (age : Nat) (inState noWithholding formRequired : Bool) :=
 decide (18 ≤ age) && inState && noWithholding && formRequired
--@ 35451 23498 | 农业工资每小时7.99美元的确定推定与承揽人定义均可能从十八岁触发，家庭成员例外和预扣税则分别阻断 | 两类关系分别测试，限农业特别推定及至少一笔须1099-MISC的付款，非普遍工资或雇员分类结论
theorem employment (a : Nat) :
 ((wages a 799 false ∧ contractor a true true true) ↔ 18 ≤ a) ∧
 ¬ wages a 799 true ∧ ¬ wages a 800 false ∧ ¬ contractor a true false true := by
 simp [wages,contractor]; omega
def research (a : Nat) := decide (a < 25)
def distribution (age : Nat) (conferred child discretion considered : Bool) :=
 conferred && child && discretion && considered && decide (age < 25)
--@ 20655 40138 | 博彩影响研究青年人群及受托人本金支出明列子女均不含已满二十五者，刚好二十四岁仍不能替代对其他资源的合理考虑 | 仅研究所列年龄人群及第一项子女裁量路径，不排除其他后裔分支
theorem twentyFive (a : Nat) :
 (research a = distribution a true true true true) ∧ research 24 ∧
 ¬ distribution 24 true true true false ∧ ¬ research 25 := by simp [research,distribution]
def season (age days : Nat) (qualifies offSeason : Bool) :=
 qualifies && offSeason && decide (60 ≤ age ∧ days ≤ 30)
def meals (youngest : Nat) (restricted proof : Bool) :=
 restricted && proof && decide (60 ≤ youngest)
--@ 23831 23873 | 儿童夏令营淡季接待六十岁以上者三十日不丧失所列豁免，限龄团体餐食另需事先提交资格证明 | 前者年度累计且原已符合，三十一日仅退出保留条款；后者只取成员资格限定路径
theorem exemption : season 60 30 true true ∧ ¬ season 60 31 true true ∧
 ¬ meals 60 true false ∧ meals 60 true true := by decide
def relief (blind reached : Bool) :=
 (if blind then 2200 else 0)+(if reached then 700 else 0 : Nat)
--@ 23293 | 适用本款的两项附加免额叠加为2900美元，年末全盲与年末前满六十五分别贡献2200和700 | 只对第1项B与C，非税额，适用年度、申报身份和实际应税额另判
theorem incremental (blind : Bool) :
 relief true true = 2900 ∧ relief blind true = relief blind false+700 := by cases blind <;> decide

#print axioms MA.FamilyCoverage.dependent
#print axioms MA.FamilyCoverage.program
#print axioms MA.FamilyCoverage.overlap
#print axioms MA.FamilyCoverage.cleft
#print axioms MA.FamilyCoverage.premium
#print axioms MA.FamilyCoverage.seventeen
#print axioms MA.FamilyCoverage.partners
#print axioms MA.FamilyCoverage.employment
#print axioms MA.FamilyCoverage.twentyFive
#print axioms MA.FamilyCoverage.exemption
#print axioms MA.FamilyCoverage.incremental
end MA.FamilyCoverage
