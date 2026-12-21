import Std
namespace MA.PublicBusiness
def annual (regular present minimum : Nat) := decide (3 ≤ present ∧ minimum ≤ regular)
--@ 19095 27404 | 出席均三人时，全年两到三次分别达到两次要求、未达到四次要求 | 分属普通例会和授证例会；另需合规召集、选举等
theorem regular (r : Nat) :
 (annual r 3 2 ∧ ¬ annual r 3 4) ↔ r = 2 ∨ r = 3 := by simp [annual]; omega
def quarterly (a b c d : Nat) := decide (0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d)
def boating (p : Nat) (coastal inland : Bool) := decide (3 ≤ p) && coastal && inland
def fisheriesAndRadiology (p : Nat) := decide (5 ≤ p)
--@ 19831 28843 31702 | 每季至少一次保证全年至少四次，四次集中在同季则不行，三人加两位列席长官也不能代替另两机构五委员 | 按固定季度，两个列席者不另计为委员；召集、听证独立
theorem periods (a b c d : Nat) :
 (quarterly a b c d → 4 ≤ a+b+c+d) ∧ ¬ quarterly 4 0 0 0 ∧
 boating 3 true true ∧ ¬ boating 3 true false ∧ ¬ fisheriesAndRadiology 3 ∧ fisheriesAndRadiology 5 := by
 simp [quarterly,boating,fisheriesAndRadiology]; omega
def membership (n p : Nat) := decide (p ≤ n ∧ n < 2*p)
def record (meetings members p days : Nat) (written filed : Bool) :=
 membership members p && decide (4 ≤ meetings ∧ days ≤ 15) && written && filed
--@ 19497 | 即使年度四次且本次有多数出席并留书面记录，第16日首次备案仍迟 | 日历与起算外给，指执行秘书向行政财政专员递交副本
theorem copy (n p d : Nat) (h : membership n p) :
 (record 4 n p d true true ∧ ¬ record 4 n p (d+1) true true) ↔ d = 15 := by
 simp [record,h]; omega
def grant (chair vice : Bool) (calling p yes : Nat) :=
 (chair || vice || decide (3 ≤ calling)) && decide (9 ≤ p ∧ yes ≤ p ∧ p < 2*yes)
--@ 21354 | 两位主席均未召集且恰九人出席，三委员召集与两委员召集产生差异当且仅当五到九票 | 限资助分配机制，召集人可兼出席者
theorem grantVote (y : Nat) :
 (grant false false 3 9 y ≠ grant false false 2 9 y) ↔ 5 ≤ y ∧ y ≤ 9 := by
 simp [grant]; omega
def opening (publicly covered quorum minutes signedComplete : Bool) (witnesses : Nat) :=
 publicly && ((covered && quorum && minutes) || (decide (1 ≤ witnesses) && signedComplete))
--@ 22374 | 未达会议人数时公开开标仍有见证路径，须至少一见证人及全体签署完整声明 | 只问开标，声明包括经办人签署、伪证责任和全部姓名金额，后续存档另核
theorem witnessed (w : Nat) (p c m s : Bool) :
 opening p c false m s w ↔ p ∧ s ∧ 1 ≤ w := by
 simp [opening]; grind
def investment (p : Nat) (advance minutes participating : Bool) :=
 decide (5 ≤ p) && advance && minutes && !participating
--@ 22529 | PRIM出席五人并事先披露、同时记录也不能让利害关系成员参与相关特定事项 | 假定五名无争议委员到会，特定事项按第268A章另判
theorem interested (p : Nat) (h : 5 ≤ p) : investment p true true false ∧
 ¬ investment p true true true ∧ ¬ investment p true false false := by simp [investment,h]
def precinct (n p lead votes yes : Nat) (mailed ballot certificate acceptance : Bool) :=
 membership n p && decide (5 ≤ lead ∧ yes ≤ votes ∧ votes ≤ p ∧ votes < 2*yes) &&
 mailed && ballot && certificate && acceptance
--@ 25514 | 七人中四人到会投三票两赞成，五日前寄送且依规表决、签证备案后书面接受仍不可缺 | 仅补缺，假设通知完整、主席和书记已选且及时计票交件
theorem acceptance (days : Nat) (accept : Bool) :
 precinct 7 4 days 3 2 true true true accept ↔ 5 ≤ days ∧ accept := by simp [precinct,membership]
def withoutList (certified : Bool) (days : Nat) (submittedInWindow : Bool) :=
 certified && decide (45 < days) && !submittedInWindow
--@ 26008 | 认证邮件通知后满45天未交名单进入不参照名单任命路径，及时提交者排除 | certified mail，按已进入下一日计，仅镇委员会途径，名单合法性外给
theorem late (days : Nat) : (withoutList true (days+1) false ∧ ¬ withoutList true days false ∧
 ¬ withoutList true (days+1) true) ↔ days = 45 := by simp [withoutList]; omega
def salary (appropriated called quorum : Bool) (cast yes : Nat) :=
 appropriated && called && quorum && decide (yes ≤ cast ∧ cast < 2*yes)
--@ 26495 | 符合召集和人数时，三票中两票赞成决定薪酬仍需拨款 | 限主任薪酬条件，法定出席人数外给
theorem funds (f : Bool) : salary f true true 3 2 = f ∧ ¬ salary f true true 4 2 := by cases f <;> decide
def rulemaking (n q p yes : Nat) := decide (q ≤ p ∧ p ≤ n ∧ yes ≤ p ∧ n < 2*yes)
--@ 24901 29203 | 规则制定按现任委员过半，最低四人与七人到会全票也不一定够，现任人数上界分别为七和十三 | 两章分别适用，限内部业务规则
theorem sitting (n : Nat) :
 (rulemaking n 4 4 4 ↔ 4 ≤ n ∧ n ≤ 7) ∧ (rulemaking n 7 7 7 ↔ 7 ≤ n ∧ n ≤ 13) := by
 simp [rulemaking]; omega
def certificate (n p yes : Nat) := membership n p && decide (yes ≤ p ∧ n < 2*yes)
--@ 24801 | 历史街区签发证书时达到委员多数同意且赞成者都在场，即推得开会人数条件 | 只问人数，其他签发要件另计
theorem historic (n p y : Nat) (h : p ≤ n) :
 certificate n p y ↔ y ≤ p ∧ n < 2*y := by simp [certificate,membership]; omega
def utilities (yes : Nat) := decide (yes ≤ 2 ∧ 2 < 2*yes)
--@ 20695 | 公用事业委员会恰两人决定或发布命令时要求两票均赞成 | 不推论三人时的表决机制
theorem orders (y : Nat) : utilities y ↔ y = 2 := by simp [utilities]; omega
def reading (n p y : Nat) (entire : Bool) :=
 membership n p && decide (y ≤ p ∧ (if entire then n else p) < 2*y)
--@ 19945 25727 29340 | 在法定多数出席的前提下，把多数票解释为全体或出席者时分歧的完整区间，七席四人到会三票为见证 | 只做两种读法敏感性分析，领港费委员会限七席，未认定解释冲突或代理票的出席效力
theorem readings (n p y : Nat) :
 ((reading n p y false ∧ ¬ reading n p y true) ↔ p ≤ n ∧ n < 2*p ∧ y ≤ p ∧ p < 2*y ∧ 2*y ≤ n) ∧
 reading 7 4 3 false ∧ ¬ reading 7 4 3 true := by simp [reading,membership]; omega
def represented (members alternates overlap : Nat) :=
 decide (overlap ≤ members ∧ overlap ≤ alternates ∧ alternates ≤ 3 ∧
 members+alternates-overlap ≤ 7 ∧ 4 ≤ members+alternates-overlap)
--@ 21240 | 州立图书馆三名委员与一名指定代表，仅在新增未出席席位时达到四人 | 三当然席与四委任席，代表资格有效，同席不重复计
theorem library (o : Nat) : represented 3 1 o ↔ o = 0 := by simp [represented]; omega
def removal (grounds written heard : Bool) := grounds && written && heard
def survivors (lost : Nat) := decide (2 ≤ 3-lost)
--@ 18868 | 一个空缺不妨碍另外两名委员到会；第二次免职即便具备列明理由仍需书面与听证机会，空缺后人数不足 | 假定未补位，考察听证机会而非实际参加
theorem vacancy : survivors 1 ∧ ¬ survivors 2 ∧ ¬ removal true true false ∧ ¬ removal true false true := by decide
def newVacancy (resident able : Bool) := !resident || !able
--@ 34017 | 两人到会而一人失去居住或履职条件时，在未补位前失去两人门槛 | 另一人有效，假定该人空缺即时发生
theorem residence (r a : Bool) :
 (2 ≤ 2 - (if newVacancy r a then 1 else 0)) ↔ r ∧ a := by cases r <;> cases a <;> decide


def chair (mayor president : Bool) := if mayor then 0 else if president then 1 else 2
def council (n p : Nat) (publicMeeting exception : Bool) := membership n p && (publicMeeting || exception)
--@ 25469 | 达到多数出席的非公开会议仍需特别授权，市长在场优先主持，两者都缺席则推临时主席 | 只核主持与公开门槛，39章例外外给
theorem publicCouncil (n p : Nat) (h : membership n p) (e : Bool) :
 council n p false e = e ∧ chair true true = 0 ∧ chair false false = 2 := by simp [council,h,chair]
def closed (p : Nat) (general honorary tenure : Bool) :=
 decide (9 ≤ p) && (general || honorary || tenure)
--@ 27328 | 不具一般事由且恰九人，考虑荣誉学位或教师终身任职任一项可提供额外闭门事由 | 程序与引用法现行状态另核
theorem trustees (a b : Bool) :
 closed 9 false a b = (a || b) ∧ ¬ closed 8 true a b := by cases a <;> cases b <;> decide
def filedRules (p : Nat) (published governor finance ways : Bool) :=
 decide (9 ≤ p) && published && governor && finance && ways
--@ 27235 | 在人数和公布要求都满足时，向州长和财政机关备案后仍须向联席委员会备案 | 规则合法通过另核
theorem filing (p : Nat) (q : 9 ≤ p) (w : Bool) :
 filedRules p true true true w = w := by simp [filedRules,q]
def report (m d : Nat) (governor house senate chairs : Bool) :=
 decide (m < 8 ∨ (m = 8 ∧ d ≤ 31)) && governor && house && senate && chairs
--@ 20330 | 贸易委员会报告最迟八月末送齐四类收件方，缺众院书记或九月一日才送均不满足 | 假定同报告年度有效日期，报告内容齐备
theorem ireland : report 8 31 true true true true ∧ ¬ report 9 1 true true true true ∧
 ¬ report 8 31 true false true true := by decide
def educationTV (n p : Nat) (approved appropriated : Bool) := membership n p && approved && appropriated
--@ 26866 | 过半数且获教育委员会批准，也不能由此推得可承担人员薪酬义务 | 假设可用拨款为唯一缺项，只证必要条件
theorem television (n p : Nat) (h : membership n p) : educationTV n p true true ∧
 ¬ educationTV n p true false := by simp [educationTV,h]
def fullHousing (p : Nat) := decide (3 ≤ p ∧ p ≤ 5)
def legalBoard (p : Nat) := decide (6 ≤ p ∧ p ≤ 11)
--@ 25231 33398 42190 | 三人水务、五人住房和十一人法律服务机关，分别按多数、三、六判定，可承受缺席上限为一、二、五人 | 满员编制且席位不重复，水务限独立委员会
theorem absence (a : Nat) :
 (membership 3 (3-a) ↔ a ≤ 1) ∧ (fullHousing (5-a) ↔ a ≤ 2) ∧ (legalBoard (11-a) ↔ a ≤ 5) := by
 simp [membership,fullHousing,legalBoard]; omega
def reimbursement (travelOnly actual necessary travel : Bool) :=
 actual && necessary && (!travelOnly || travel)
--@ 33080 42190 | 必要实际的非旅费符合家庭护理委员会一般报销类别但不属于法律服务董事差旅条款 | 均须履职，未主张后者无其他报销依据
theorem expenses (a n t : Bool) :
 (reimbursement false a n t ∧ ¬ reimbursement true a n t) ↔ a ∧ n ∧ ¬ t := by
 cases a <;> cases n <;> cases t <;> decide

#print axioms MA.PublicBusiness.regular
#print axioms MA.PublicBusiness.periods
#print axioms MA.PublicBusiness.copy
#print axioms MA.PublicBusiness.grantVote
#print axioms MA.PublicBusiness.witnessed
#print axioms MA.PublicBusiness.interested
#print axioms MA.PublicBusiness.acceptance
#print axioms MA.PublicBusiness.late
#print axioms MA.PublicBusiness.funds
#print axioms MA.PublicBusiness.sitting
#print axioms MA.PublicBusiness.historic
#print axioms MA.PublicBusiness.orders
#print axioms MA.PublicBusiness.readings
#print axioms MA.PublicBusiness.library
#print axioms MA.PublicBusiness.vacancy
#print axioms MA.PublicBusiness.residence
#print axioms MA.PublicBusiness.publicCouncil
#print axioms MA.PublicBusiness.trustees
#print axioms MA.PublicBusiness.filing
#print axioms MA.PublicBusiness.ireland
#print axioms MA.PublicBusiness.television
#print axioms MA.PublicBusiness.absence
#print axioms MA.PublicBusiness.expenses
end MA.PublicBusiness
