import Std
namespace MA.HigherEd31
-- https://www.mass.edu/bhe/documents/610cmr2.pdf
-- https://www.mass.edu/bhe/documents/Final%20610%20CMR%203.00%20as%20published.pdf
-- https://www.mass.edu/bhe/documents/Final%20610%20CMR%205.00%20as%20published.pdf
-- https://www.mass.edu/bhe/documents/610cmr6.pdf
-- https://www.mass.edu/bhe/documents/Final%20610%20CMR%2010.00%20as%20published.pdf
-- https://www.mass.edu/bhe/documents/Final%20610%20CMR%2011.00%20as%20published.pdf
-- https://www.mass.edu/bhe/documents/610cmr12.pdf
-- https://www.mass.edu/bhe/documents/jud-lib-610cmr13.pdf
-- https://www.mass.edu/bhe/documents/Final%20610%20CMR%2014.00%20(26JUL21).pdf
-- https://www.mass.edu/bhe/documents/CLEAN%20Final__610%20CMR%2015_MAIPSE%20Regulations__Adopted%204.8.25.pdf
-- https://www.mass.edu/bhe/documents/610-CMR-16.00-Published-Feb2026.pdf

def observed (visit review : Bool) (elapsed : Nat) := (visit || review) && decide (elapsed ≤ 12)
--% m610-73 | 610 CMR 2.05(5) | 一般院校首次十二年检查窗口内，只审认可报告也可满足检查，不能要求一定实地到访 | 2011版，限委员会认可的认证访问或报告，排除营利院校五年例外
theorem reportOnly (elapsed : Nat) :
 (observed false true elapsed ∧ ¬observed false false elapsed) ↔ elapsed ≤ 12 := by
 simp [observed]

def interim (statePay privatePay approved extended : Prop) (months : Nat) :=
 ¬statePay ∧ privatePay ∧ approved ∧ (months ≤ 9 ∨ extended)
--% m610-74 | 610 CMR 3.00 | 不领州薪但有私人薪酬的志愿代理校长，十月任职须另有书面延长，原任命获批不够 | 2016扫描页1，特殊情况、必要性与书面请求均满足，延长须覆盖该期
theorem tenthMonth (approval extension : Prop) :
 interim False True approval extension 10 ↔ approval ∧ extension := by simp [interim]
--% m610-74 | 610 CMR 3.00 | 完全无薪不满足条文描述的私人雇主补偿条件，即使任期短且已批准 | 仅核本条特定志愿代理途径，不排除其他权限
theorem unpaid (n : Nat) : ¬interim False False True True n := by simp [interim]

def reported (groups students policy handbook similar signed : Prop) :=
 groups ∧ students ∧ policy ∧ (handbook ∨ similar) ∧ signed
--% m610-75 | 610 CMR 5.03(1)(a)–(b) | 学生手册未登载时类似传达方式只能替代传播方式，不能替代已采纳纪律政策的证明 | 2016扫描页1，其他通知、签字和证明已满足，未核日期
theorem communication (similar policy : Prop) :
 reported True True policy False similar True ↔ policy ∧ similar := by simp [reported]
--% m610-75 | 610 CMR 5.03(1)(a) | 仅通知全部全日制学生不能替代对学生团体履行的独立通知证明 | 对团体告知范围依所引法条，限申报内容
theorem separateRecipients : ¬reported False True True True True True := by simp [reported]

def revisedInTime (received sent : Nat) := received ≤ sent ∧ sent ≤ received+30
--% m610-76 | 610 CMR 6.08 | 以作成结论日提前起算会误拒仍在收件后三十个日历日内的修订 | 已认定程序不符并指令改正，比较在收件后提交的情况
theorem findings (made receipt sent : Nat) (h : made ≤ receipt) (k : receipt ≤ sent) :
 revisedInTime receipt sent ∧ ¬revisedInTime made sent ↔
 made+30 < sent ∧ sent ≤ receipt+30 := by unfold revisedInTime; omega

def excluded (offender criminalEvaluation endangered publicRecord : Prop) :=
 offender ∨ (criminalEvaluation ∧ endangered) ∨ publicRecord
--% m610-77 | 610 CMR 10.01(1)(a)(b)(d) | 无另两项排除时，犯罪评价数据仅在向资料当事人披露会危及他人或本人时才走本项排除 | 2016扫描页1，原已在数据系统且无其他例外，不判披露权
theorem dangerGate (risk : Prop) : excluded False True risk False ↔ risk := by simp [excluded]
--% m610-77 | 610 CMR 10.01(1)(a)(b)(d) | 不能把评价数据的危险条件移植到犯罪记录信息或公共记录排除 | 只判本规则适用边界，其他保密义务未决
theorem exceptionScope :
 excluded True False False False ∧ excluded False False False True ∧
 ¬excluded False True False False := by simp [excluded]

def election (program appointed elect : Nat) (written : Prop) :=
 program ≤ appointed ∧ appointed ≤ elect ∧ elect ≤ appointed+90 ∧ written
--% m610-78 | 610 CMR 11.03(2)(a) | 新雇员从首次任命生效起九十日内书面选择，错从计划开始起算会损失后入职者末日 | 1997扫描页1，限合资格新雇员，不判断后续例外与现行效力
theorem appointment (p a : Nat) (h : p ≤ a) :
 election p a (a+90) True ∧ (p+90 < a+90 ↔ p < a) := by unfold election; grind

def acceptedScore (tenths : Int) (explanation : Prop) :=
 15 ≤ tenths ∨ (10 ≤ tenths ∧ explanation)
--% m610-79 | 610 CMR 12.03(1)(f)1 | 专员认可说明仅在财务分数1.0至不足1.5的区间改变单项资格 | 2020版，非公立Title IV院校，仅校方自身分值条件，1.0按最低值读，十分位有符号分数
theorem explanation (s : Int) :
 acceptedScore s True ∧ ¬acceptedScore s False ↔ 10 ≤ s ∧ s < 15 := by
 unfold acceptedScore; grind
--% m610-79 | 610 CMR 12.03(1)(f)1 | 把1.0读成唯一例外值与读成例外下界，分歧在获认可解释且分数1.1至1.4 | 两种条文读法并列，不认定评分只能取十分位
theorem exactScore (s : Int) (e : Prop) :
 acceptedScore s e ∧ ¬(s ≥ 15 ∨ (s = 10 ∧ e)) ↔
 e ∧ 11 ≤ s ∧ s ≤ 14 := by unfold acceptedScore; grind

def replaced (notice cancel cover : Nat) :=
 notice+60 ≤ cancel ∧ notice ≤ cover ∧ cover+30 ≤ cancel
--% m610-80 | 610 CMR 13.04 取消担保 | 若只提前法定最低六十日通知，从通知至取得新担保最多三十日 | 2022版，假设机构同日获知并自通知后取得替代担保，银行授权等另核
theorem replacementWindow (n r : Nat) :
 replaced n (n+60) r ↔ n ≤ r ∧ r ≤ n+30 := by unfold replaced; omega
--% m610-80 | 610 CMR 13.04 担保 | 主管部门转通知延误超过三十日时，只靠获知后办理无法保证及时接续 | 六十日最低预告，未假设主管有具体转告期限，忽略预先办理
theorem delayed (n delay : Nat) :
 (∃ r, n+delay ≤ r ∧ replaced n (n+60) r) ↔ delay ≤ 30 := by
 constructor
 · rintro ⟨r,h,k⟩; unfold replaced at k; omega
 · intro h; exact ⟨n+delay,by unfold replaced; omega⟩

def reviewed (signerA signerB reviewA reviewB : Prop) :=
 (signerA → reviewA) ∧ (signerB → reviewB)
--% m610-81 | 610 CMR 14.03(2)–(3) | 多机构共同签一份备忘录仍须三年复审时逐一覆盖签署机构 | 2021批准稿，两签署机构，不推出必须分开开会
theorem parties (b : Prop) : reviewed True True True b ↔ b := by simp [reviewed]

def youth (age : Nat) (severe unmet iep transition : Prop) :=
 18 ≤ age ∧ age < 22 ∧ severe ∧ (unmet ∨ iep ∨ transition)
def older (age : Nat) (severe unmet : Prop) := 22 ≤ age ∧ severe ∧ unmet
--% m610-82 | 610 CMR 15.03 学生选择 | 学习计划单独支持但不符合未达标条件，满22岁时可能失去年龄衔接 | 按年龄整年，严重残障为共同前提，青年路径按选择关系，年长附加限制另核
theorem ageBreak :
 youth 21 True False True False ∧ ¬youth 22 True False True False ∧ ¬older 22 True False := by
 simp [youth,older]
--% m610-82 | 610 CMR 15.03 学生选择 | 若同时满足严重残障和未达标条件，两个年龄入口合并在18岁以上没有年龄空档 | 仅年龄与列出条件，非承诺录取或资源
theorem noAgeHole (a : Nat) (i t : Prop) :
 youth a True True i t ∨ older a True True ↔ a ≥ 18 := by unfold youth older; grind

def pilot (clean physical governance : Nat) (investigated corrective : Prop) :=
 clean ≥ 6 ∧ physical ≥ 6 ∧ governance ≥ 6 ∧ ¬(investigated ∨ corrective)
--% m610-83 | 610 CMR 16.04 | 试点审查资格由三种连续年限中最短者及调查或纠正状态共同约束，其他经历不能抵偿 | 2026扫描页2，均取申请前连续合格年；调查和整改仅限指定关联及机关，不等于获批
theorem limitingRun (a b c : Nat) (i j : Prop) :
 pilot a b c i j ↔ 6 ≤ min a (min b c) ∧ ¬i ∧ ¬j := by unfold pilot; grind
--% m610-83 | 610 CMR 16.04 | 三项合计十八年并不保证达标，同为六年时仍可能被相关整改项挡住 | 假定机构类型、地理及认证机关符合
theorem notAggregate :
 ¬pilot 7 6 5 False False ∧ pilot 6 6 6 False False ∧ ¬pilot 6 6 6 False True := by simp [pilot]

end MA.HigherEd31
#print axioms MA.HigherEd31.reportOnly
#print axioms MA.HigherEd31.tenthMonth
#print axioms MA.HigherEd31.unpaid
#print axioms MA.HigherEd31.communication
#print axioms MA.HigherEd31.separateRecipients
#print axioms MA.HigherEd31.findings
#print axioms MA.HigherEd31.dangerGate
#print axioms MA.HigherEd31.exceptionScope
#print axioms MA.HigherEd31.appointment
#print axioms MA.HigherEd31.explanation
#print axioms MA.HigherEd31.exactScore
#print axioms MA.HigherEd31.replacementWindow
#print axioms MA.HigherEd31.delayed
#print axioms MA.HigherEd31.parties
#print axioms MA.HigherEd31.ageBreak
#print axioms MA.HigherEd31.noAgeHole
#print axioms MA.HigherEd31.limitingRun
#print axioms MA.HigherEd31.notAggregate
