import Std
namespace MABoards
def substitute (disability family : Bool) := if family then 90 else if disability then 60 else 25
-- @ 10269|单人诊所替班累计61工作日仅文件证明育儿假路径能覆盖|假定三种状态互斥，所有人缺席且其他资格成立
theorem solo : 61 > substitute false false ∧ 61 > substitute true false ∧ 61 ≤ substitute false true := by decide
def designation (assistant student : Bool) :=
 (if assistant then "OTA" else "OT") ++ (if student then "/s" else "")
-- @ 10280|认可课程的治疗师学生和助理学生须区分签名后缀|角色互斥
theorem suffixes : designation true true = "OTA/s" ∧ designation false true = "OT/s" ∧ designation true false ≠ designation true true := by decide
def trainer (unrestricted onsite intervene : Bool) := unrestricted && onsite && intervene
-- @ 10286|能干预且有无限制有效执照仍须在场督导学生|仅必要条件
theorem presence (u i : Bool) : ¬ trainer u false i := by simp [trainer]
abbrev formalReview (school : Bool) (days : Nat) := days ≤ if school then 90 else 30
-- @ 10289|学校与门诊采用正式复评时30至90日之间会有不同结果|仅两类，不含持续记录路径
theorem timing (d : Nat) : formalReview true d ∧ ¬ formalReview false d ↔ 30 < d ∧ d ≤ 90 := by simp [formalReview,and_comm]
def ptChange (changed writing : Bool) (business : Nat) := changed && !(writing && decide (business ≤ 5))
-- @ 10293|更换合规官五工作日内仅口头通知仍欠缺|不涉及委员会批准
theorem compliance : ptChange true false 5 ∧ ¬ ptChange true true 5 := by decide
abbrev therapistPoints (total ethics rules : Nat) := total ≥ 24 ∧ ethics + rules ≥ 2
-- @ 10299|伦理与法规可合计两点，总分门槛独立|两年通常期，不重复计分
theorem splitPoints : therapistPoints 24 1 1 ∧ ¬ therapistPoints 23 2 0 ∧ ¬ therapistPoints 24 1 0 := by decide
def cooperate (delay : Nat) (available : Bool) := decide (delay ≤ 30) && available
-- @ 10307|按时回复书面问询并不替代提供相关且获授权记录|假定存在所涉调查记录
theorem recordsNeeded (d : Nat) : ¬ cooperate d false := by simp [cooperate]
abbrev assistantCoverage (total direct indirect : Nat) := 10*direct ≥ total ∧ 5*(direct+indirect) ≥ total
-- @ 10310|每月直接督导10%仅为一项，额外10%可直接或间接|统一服务单位不重复，实际需求可更高
theorem mixed (n : Nat) (h : n > 0) : assistantCoverage (10*n) n n ∧ assistantCoverage (10*n) (2*n) 0 ∧ ¬ assistantCoverage (10*n) 0 (2*n) := by unfold assistantCoverage;omega
def assistantStudy (credits disorders observation : Nat) (alternative : Bool) := (alternative || decide (credits ≥ 18 ∧ disorders ≥ 6)) && decide (observation ≥ 20)
-- @ 10315|批准替代课程不免除临床观察20小时|学位条件已满足，第3款第4路径
theorem observe : ¬ assistantStudy 18 6 19 true ∧ assistantStudy 18 6 20 false := by decide
def reinstatement (currentASHA : Bool) (passedMonths : Option Nat) := currentASHA || passedMonths.any (· ≤ 6)
-- @ 10320|有效ASHA认证可独立于近期国考证明满足列举择一项|仅适用该款者，考试取申请前
theorem certificate : reinstatement true none ∧ ¬ reinstatement false (some 7) := by decide
abbrev pathologistCE (dual : Bool) (total major minor : Nat) := if dual then total ≥ 30 ∧ major ≥ 10 ∧ minor ≥ 5 else total ≥ 20 ∧ major ≥ 10
-- @ 10322|双照总额达30但副项不足5不能按单照标准续期|持证超过一年，主项对应单照领域
theorem dual : pathologistCE false 30 10 4 ∧ ¬ pathologistCE true 30 10 4 := by decide
def changedBoth (days : Nat) (form : Bool) := form && decide (days ≤ 30)
-- @ 10324|姓名地址同时变化30日内普通函件不满足指定表格要求|回避单项变更and与or差异
theorem officialForm : ¬ changedBoth 30 false ∧ changedBoth 30 true := by decide
def sever (old : Nat → Prop) (invalid part : Nat) := old part ∧ part ≠ invalid
-- @ 10327|法院仅宣告一项无效时其他项原效力保持|只建模单次有权裁判，不推其他项原本有效
theorem separate (old : Nat → Prop) (i j : Nat) (h : j ≠ i) : sever old i j ↔ old j := by simp [sever,h]
def transport (outside interstate associated : Bool) (days : Nat) := outside && interstate && associated && decide (days ≤ 2)
-- @ 10329|跨州转运与持照者协作的州外从业人员第三个自然日超出年度特例|限同年此路径
theorem transportCap : transport true true true 2 ∧ ¬ transport true true true 3 ∧ ¬ transport true true false 2 := by decide
def response (claimsExemption authorityInWriting signed : Bool) (days : Nat) := if claimsExemption then authorityInWriting else signed && decide (days ≤ 21)
-- @ 10337|常规书面回应须21日内签署，主张豁免仍须书面列法源|两分支仅测各自明文要求，非认定豁免
theorem assertion : response false false true 21 ∧ ¬ response true false true 21 := by decide
def respiratoryHours (historical firstExam : Bool) := if historical then 15 else if firstExam then 0 else 20
-- @ 10343|普通周期考试初领可免，2018至2020非初领为15小时|不裁决历史周期与初领重叠
theorem cycles : respiratoryHours false true = 0 ∧ respiratoryHours true false = 15 ∧ respiratoryHours false false = 20 := by decide
def advisory (interested publicAgency written titled : Bool) := (interested || publicAgency) && written && titled
-- @ 10378|政府机构有请求资格仍须书面并使用规定标题|不推出委员会必作答
theorem caption : ¬ advisory false true true false ∧ advisory false true true true := by decide
def paTemporary (months : Nat) (otherProof swornNext : Bool) := decide (months ≤ 24) && otherProof && swornNext
-- @ 10383|认可毕业两年内且已证明其他资格仍须书面宣誓参加下一可用考试|限尚未通过者
theorem nextExam : ¬ paTemporary 24 true false ∧ paTemporary 24 true true := by decide
def paReview (supervisor designated : Bool) (hours : Nat) := (supervisor || designated) && decide (hours ≤ 96)
-- @ 10395|第二表医嘱可由指定临时督导医师在96小时内审查|不解除书面准则等要求
theorem replacement : paReview false true 96 ∧ ¬ paReview false true 97 := by decide
def routeChair (hoursToNext : Nat) := hoursToNext > 48
-- @ 10403|下次会议恰隔48小时未满足紧急申请交主席的严格条件|仅执行主任提请路径，不推主席必须处理
theorem chair : ¬ routeChair 48 ∧ routeChair 49 := by unfold routeChair;decide
def hearingLLP (n each aggregate : Nat) (segregatedQualified : Bool) := segregatedQualified || decide (each ≥ 250000*n ∨ aggregate ≥ 1000000*n)
-- @ 10405|助听器LLP有合格专项隔离资金时保险不足也可过此条|足额资金用途等预先认定，非LLC
theorem separateFunds (n : Nat) (h : n > 0) : hearingLLP n 0 0 true ∧ ¬ hearingLLP n 0 0 false := by simp [hearingLLP]; omega
def hearingApplicant (age months : Nat) (diploma character : Bool) := decide (age ≥ 18 ∧ months ≥ 12) && diploma && character
-- @ 10408|成年与学历品行齐备不能抵消学徒不足十二月|通常资格必要项，其他择一条件外置
theorem apprentice : ¬ hearingApplicant 18 11 true true := by decide
abbrev apprenticeship (elapsed equivalent : Nat) := elapsed ≥ 12 ∧ equivalent ≥ 12
-- @ 10417|超时劳动折合一年全职仍不能缩短实际一年学徒期|按整月，无课程和督导裁定
theorem overtime (worked : Nat) : ¬ apprenticeship 11 worked := by unfold apprenticeship;omega
abbrev hearingCE (programs activities : Nat) := programs ≥ 10 ∧ programs + activities ≥ 20
-- @ 10422|认可项目十小时之外其余可由获批活动补足但反向超量不能弥补|普通续期，活动均可计
theorem programFloor : hearingCE 10 10 ∧ ¬ hearingCE 9 11 := by decide
def offerWaiver (age : Nat) (warn encouraged offerSignature : Bool) := decide (age ≥ 18) && warn && !encouraged && offerSignature
-- @ 10429|成年并警示且提供签字机会仍不得积极鼓励放弃评估|只核提供机会的条件
theorem noPressure : offerWaiver 18 true false true ∧ ¬ offerWaiver 18 true true true := by decide
def novelty (claimsNew : Bool) (sinceLocalIntro : Nat) := claimsNew && decide (sinceLocalIntro > 12)
-- @ 10437|同厂商在州内首次公开推出满12月与超过12月适用不同新品宣传限制|仅不实新品事由
theorem innovation : ¬ novelty true 12 ∧ novelty true 13 := by decide
def showCause (failed reasonOccurred sanctionable : Bool) := failed || (reasonOccurred && sanctionable)
-- @ 10445|未按要求回应可独立开启说明理由程序，已回应仍可能触发|非强制签发或定责
theorem alternatives : showCause true false false ∧ showCause false true true ∧ ¬ showCause false true false := by decide
end MABoards
#print axioms MABoards.solo
#print axioms MABoards.suffixes
#print axioms MABoards.presence
#print axioms MABoards.timing
#print axioms MABoards.compliance
#print axioms MABoards.splitPoints
#print axioms MABoards.recordsNeeded
#print axioms MABoards.mixed
#print axioms MABoards.observe
#print axioms MABoards.certificate
#print axioms MABoards.dual
#print axioms MABoards.officialForm
#print axioms MABoards.separate
#print axioms MABoards.transportCap
#print axioms MABoards.assertion
#print axioms MABoards.cycles
#print axioms MABoards.caption
#print axioms MABoards.nextExam
#print axioms MABoards.replacement
#print axioms MABoards.chair
#print axioms MABoards.separateFunds
#print axioms MABoards.apprentice
#print axioms MABoards.overtime
#print axioms MABoards.programFloor
#print axioms MABoards.noPressure
#print axioms MABoards.innovation
#print axioms MABoards.alternatives
