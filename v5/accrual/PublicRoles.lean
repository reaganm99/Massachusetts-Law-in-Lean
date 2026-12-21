import Std
namespace MA.PublicRoles
def prison (examAge : Nat) := decide (19 < examAge)
def attendance (age : Nat) (qualified : Bool) := decide (21 ≤ age) && qualified
def manager (age : Nat) (education experience character felony : Bool) :=
 decide (21 ≤ age) && (education || experience) && character && !felony
--@ 33583 27363 19657 | 同一整岁时惩教官考试over十九与出勤监督员及辅助生活经理至少二十一的差集只有二十岁 | 严格大于按已满整岁读，非考试后任命年龄；只测证名、专业与列明资格
theorem certification (n : Nat) :
 (prison n ∧ ¬ attendance n true ∧ ¬ manager n true false true false) ↔ n=20 := by
 simp [prison,attendance,manager]; omega
--@ 19657 | 相关经验可替代教育资历，但经验与教育齐备也不能消除曾犯重罪的排除 | 假定已判定足以管理、品格良好，过往定罪分类外给
theorem character : manager 21 false true true false ∧ ¬ manager 21 true true true true := by decide

def notary (age : Nat) (resident regularWork : Bool) :=
 decide (18 ≤ age) && (resident || regularWork)
def promoter (age : Nat) (section39 : Bool) := decide (age < 18) && !section39
def auction (age : Nat) (citizen course exam : Bool) :=
 decide (18 ≤ age) && citizen && course && exam
def incorporation (count youngestNatural : Nat) (hasNatural : Bool) :=
 decide (0 < count) && (!hasNatural || decide (18 ≤ youngestNatural))
--@ 42219 29230 39848 34834 | 十八岁非居民可经固定工作地点通过公证人这一项，未读认可课程不能凭考试满足拍卖人条件，法人发起团体有未成年自然人时人数不能补救 | 不证明发照，最后一项只测格斗赛事许可未满十八禁令及39条例外，不视例外为授权
theorem occupations :
 notary 18 false true ∧ ¬ notary 18 false false ∧ ¬ auction 18 true false true ∧
 incorporation 1 18 true ∧ ¬ incorporation 3 17 true ∧ incorporation 1 0 false ∧
 promoter 17 false ∧ ¬ promoter 17 true := by decide

def militaryBar (age : Nat) (citizen disabled suspended civilSentence federalBar : Bool) :=
 (!citizen && decide (18 ≤ age)) || disabled || suspended || civilSentence || federalBar
--@ 24029 | 非公民年龄条件与其他排除并列，十七到十八岁改变此联合排除当且仅当是非公民且其他四项均不触发 | 只分析不能任命事由，civilSentence 包含缓刑；未通过否定推出有资格
theorem appointment (c d s p f : Bool) :
 (militaryBar 17 c d s p f ≠ militaryBar 18 c d s p f) ↔
 ¬ c ∧ ¬ d ∧ ¬ s ∧ ¬ p ∧ ¬ f := by
 cases c <;> cases d <;> cases s <;> cases p <;> cases f <;> decide
def youth (age total : Nat) (citizen resident english parent training home inSession proof : Bool) :=
 decide ((age=16 ∨ age=17) ∧ 1 ≤ total ∧ total ≤ 2) &&
 citizen && resident && english && parent && training && (!(home || inSession) || proof)
def juryList (ageJanuary : Nat) (residentJanuary : Bool) := decide (17 ≤ ageJanuary) && residentJanuary
--@ 26290 42821 | 年初16且选举日仍16者可进入青年选务员特别路径但不进当年陪审来源名单；年初17可以两者均命中，第三个青年名额仍不行 | 假定州民公民、语言培训家长等合格，普通在校非上课时段，名单非最终陪审资格
theorem youthOffice :
 youth 16 2 true true true true true false false false ∧ ¬ juryList 16 true ∧
 youth 17 2 true true true true true false false false ∧ juryList 17 true ∧
 ¬ youth 17 3 true true true true true false false false := by decide
--@ 26290 | 在家上学者须有批准文件；普通在校生遇选举或培训占课时须校长函，证明缺失时只剩不占课时的普通生 | 证明按各自类型输入，仅第六项，未计算第149章工时
theorem letters (h s : Bool) :
 youth 17 1 true true true true true h s false ↔ ¬h ∧ ¬s := by cases h <;> cases s <;> decide
def falseList (knowingly properRecipient coveredList falseResidence : Bool) :=
 knowingly && properRecipient && coveredList && falseResidence
def regularity (covered contraryEstablished : Bool) := covered && !contraryEstablished
--@ 26598 25997 | 关于十七岁以上居民造册的官方程序推定正常与个人故意虚报住所可并存，反证可动摇推定但不改虚报事实条件 | 假设适格受领人和目的，反证已被认定，未用官方行为推定证明个人犯罪
theorem independent : regularity true false ∧ falseList true true true true ∧
 ¬ regularity true true ∧ ¬ falseList false true true true := by decide
def fee (age : Nat) := if 17 ≤ age then some 50 else (none : Option Nat)
def drugFee (age dollars : Nat) := decide (18 ≤ age ∧ 35 ≤ dollars ∧ dollars ≤ 100)
def incident (a b : Nat) := decide (a+b ≤ 500)
--@ 43792 45323 | 两类轻罪附加款项中五十美元同时落在列明数额内要满十八，十七岁只命中前一年龄；同一事件另有五百上限 | 假设符合各自罪名和裁判，未考虑豁免减免，不把跨章金额相加，事件上限仅280章
theorem charges (a : Nat) :
 ((fee a = some 50 ∧ ¬ drugFee a 50) ↔ a=17) ∧ incident 400 100 ∧ ¬ incident 401 100 := by
 simp [fee,drugFee,incident]; omega
def register (hours : Nat) (ageRecorded other : Bool) := decide (hours ≤ 24) && ageRecorded && other
def disseminate (authorized : Bool) := authorized
--@ 24604 | 拘留场所指定事件二十四小时内登记仍不能省年龄字段，完整登记也不自动允许对外披露 | 限本条未遂或威胁事件，其他必要项目外给，披露授权依第6章另查
theorem custody : register 24 true true ∧ ¬ register 24 false true ∧
 ¬ register 25 true true ∧ ¬ disseminate false := by decide
def guidelines (considered relevant used : Bool) := considered && (!used || relevant)
def community (ageConsidered roleConsidered : Bool) := ageConsidered && roleConsidered
--@ 41661 41665 | 制订基准时审查年龄相关性与实际采用不同，未认定相关不能采用；社区矫正临时标准须考虑年龄及多人案件角色 | 仅两处列举因素的检查，非个人刑罚、轻重方向或权重判断
theorem relevance : guidelines true false false ∧ ¬ guidelines true false true ∧
 ¬ community false true ∧ community true true := by decide


#print axioms MA.PublicRoles.certification
#print axioms MA.PublicRoles.character
#print axioms MA.PublicRoles.occupations
#print axioms MA.PublicRoles.appointment
#print axioms MA.PublicRoles.youthOffice
#print axioms MA.PublicRoles.letters
#print axioms MA.PublicRoles.independent
#print axioms MA.PublicRoles.charges
#print axioms MA.PublicRoles.custody
#print axioms MA.PublicRoles.relevance
end MA.PublicRoles
