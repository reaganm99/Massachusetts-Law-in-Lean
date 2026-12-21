import Std
namespace MA.Offices

-- Currency in pre-decimal pence. The historical eligibility tests are not today's qualifications.
def pence (pounds shillings pennies : Nat) := 240*pounds + 12*shillings + pennies
def covers (ounces amount : Nat) := decide (pence 0 6 8 * ounces ≥ pence amount 0 0)
--@ 18412 18456 18465 | 旧银价每盎司六先令八便士，参院三百镑不动产与众院一百镑不动产门槛分别为九百与三百盎司 | 仅历史不动产分支，假定一镑二十先令、先令十二便士，未加后续上调
theorem silver (o : Nat) :
 (covers o 300 ↔ 900 ≤ o) ∧ (covers o 100 ↔ 300 ≤ o) := by
 simp [covers,pence]; omega
def vote (house : Bool) (age residence income assets : Nat) (localFreehold : Bool) :=
 decide (21 ≤ age) && (!house || decide (1 ≤ residence)) &&
 ((decide (3 ≤ income) && (!house || localFreehold)) || decide (60 ≤ assets))
--@ 18466 18453 | 原始州参议选民州内不动产可满足收入路径，众议要求当地且居满一年；一年已满而产权在外镇时，仅在年入至少三镑且总财产不足六十镑出现差异 | 历史男性选民文字，居住和财产事实按输入，非当代资格
theorem localTest (income assets : Nat) :
 (vote false 21 1 income assets false ∧ ¬ vote true 21 1 income assets false) ↔
 3 ≤ income ∧ assets < 60 := by simp [vote]; omega
def literacyBar (reads signs physical prior : Bool) (atAdoption : Nat) :=
 !(reads && signs) && !physical && !prior && decide (atAdoption < 60)
--@ 18388 | 识字及签名不全时，身体障碍、既有投票权及生效时六十岁任一足以排除此项限制 | 仅旧XX文字，实际年龄须取生效时点，已删投票文字不作现行规则
theorem exemptions (r s p v : Bool) :
 (literacyBar r s p v 59 ≠ literacyBar r s p v 60) ↔ ¬(r ∧ s) ∧ ¬ p ∧ ¬ v := by
 cases r <;> cases s <;> cases p <;> cases v <;> decide
def militia (amended inCompany listed : Bool) (age : Nat) :=
 inCompany && (amended || (listed && decide (21 ≤ age)))
--@ 18354 18486 | 旧民兵连成员对尉官选举，名册内人员在第五修正案前后仅未满二十一岁时有别 | 历史书面投票，名单和连员资格外给，后由LIII替代
theorem company (a : Nat) :
 (militia true true true a ∧ ¬ militia false true true a) ↔ a < 21 := by simp [militia]
def beyondState (voluntary legislative necessary otherwiseInaccessible : Bool) :=
 voluntary || legislative || (necessary && otherwiseInaccessible)
--@ 18482 | 历史跨州行军条款中居民和议会均未同意时，单有防卫必要仍欠无法方便到达的条件 | 仅原第七条运输或行军限制，已由LIV取代，不判断现代军事权限
theorem exception (n i : Bool) :
 beyondState false false n i ↔ n ∧ i := by simp [beyondState]
def officeHold (restricted other exempt : Nat) :=
 decide (exempt ≤ other ∧ restricted ≤ 1 ∧ restricted + (other-exempt) ≤ 2)
--@ 18411 | 即便未超过两职总数，遗嘱认证法官等四类中兼任两项仍违规，额外军职或治安法官例外不能豁免该互斥 | 只取两类兼职限制，四类职务计入一般两项时假定属列举任命或选举，其他职与之不重复
theorem separateCaps : ¬ officeHold 2 0 0 ∧ officeHold 1 2 1 ∧ ¬ officeHold 1 2 0 := by decide
def losesSeat (repealed faculty other accepted : Bool) :=
 accepted && (other || (faculty && !repealed))
--@ 18396 18411 | 接受哈佛校长、教授或教员职位时，XXVII撤去原议席辞任条件的影响只在无其他列举职位时显现 | 以已有议席及正式接受任命为前提，仅限原第二条后果
theorem facultyGap (faculty other accept : Bool) :
 (losesSeat false faculty other accept ≠ losesSeat true faculty other accept) ↔
 faculty ∧ accept ∧ ¬ other := by cases faculty <;> cases other <;> cases accept <;> decide
def incompatible (judge sessions federal postmaster : Bool) :=
 (judge && !sessions) || (federal && !postmaster)
def congressionalExit (covered elected accepted : Bool) := covered && elected && accepted
--@ 18357 | 联邦邮政局长例外不能抵消普通州法官的不相容，另列州职人员当选联邦议员但未接受时不触发视为辞职 | VIII所列州级行政或议会职务，sessions 特例，其他后续不相容规则另查
theorem incompatibleRoles :
 incompatible true false true true ∧ ¬ incompatible true true true true ∧
 ¬ congressionalExit true true false ∧ congressionalExit true true true := by decide

inductive Oath where | allegiance | duties
def affirmation (kind : Oath) (quaker refusal signed perjury retainedInvocation swearWord affirmWord : Bool) :=
 quaker && refusal && signed && perjury && !retainedInvocation &&
 match kind with
 | .allegiance => !swearWord && affirmWord
 | .duties => !swearWord && affirmWord
--@ 18355 18410 | 对拒绝宣誓的贵格会任职者，两份确认文书即使保留确认词并签署，仍不能同时省去伪证责任或保留祈祷结语 | 分别对效忠与履职文书检验共同片段，假设其他文字、见证和先后要求已经满足
theorem attest (p g : Bool) :
 (affirmation .allegiance true true true p g false true ∧
 affirmation .duties true true true p g false true) ↔ p ∧ ¬ g := by simp [affirmation]
def proceedings (first president five governor council : Bool) :=
 if first then president && five else governor && council
--@ 18410 | 首届议员在旧议会主席及五顾问面前，与后届在州长及顾问会面前是两种不同的签署见证 | 本条历史语境，各届适格机关分别给定
theorem first : proceedings true true true false false ∧
 ¬ proceedings false true true false false ∧ proceedings false false false true true := by decide

inductive Rank where | governor | deputy | councillor deriving DecidableEq
def style : Rank → Option String
 | .governor => some "His Excellency"
 | .deputy => some "His Honor"
 | .councillor => none
def immediatelyBelow (a b : Rank) : Bool := a == .councillor && b == .deputy
--@ 18476 18491 18498 | 在所列正式称谓中，若文书把紧接副州长的顾问当作具有副州长或州长称谓，无法由这三条推出 | 只作礼仪称谓与排序一致性测试，none表示未规定，不从礼仪位次推断代理权
theorem civil (x : Rank) (h : immediatelyBelow x .deputy) :
 style x = none ∧ style .governor ≠ style .deputy ∧ style .deputy ≠ style x := by
 cases x <;> revert h <;> decide
def interim (replaced : Bool) := !replaced
def institutional (legislative executive : Bool) := !(legislative && executive)
--@ 18418 | 过渡制下个人替补和新机关受任就职的时间可分离，各自继续权限的条件不等价 | 只对照原文两类截止条件，不判重叠职权优先
theorem continuity :
 (interim false ∧ ¬ institutional true true) ∧ (institutional true false ∧ ¬ interim true) := by decide
def deemedVacant (notQualified : Bool) (days : Nat) := notQualified && decide (days ≥ 10)
def survivesVacancyTest (years : Nat) (chosen validly : Bool) (d : Nat) :=
 decide (5 ≤ years) && chosen && !deemedVacant (!validly) d
--@ 18386 | 五年居住资格不代替当选后的履职手续，若持续怠于办理，十日边界仍使职位视为空缺 | 只检验未触发该项空缺，未满十日不推定已获履职权
theorem qualification (y : Nat) (h : y ≥ 5) :
 survivesVacancyTest y true false 9 ∧ ¬ survivesVacancyTest y true false 10 ∧ survivesVacancyTest y true true 10 := by
 simp [survivesVacancyTest,deemedVacant,h]


#print axioms MA.Offices.silver
#print axioms MA.Offices.localTest
#print axioms MA.Offices.exemptions
#print axioms MA.Offices.company
#print axioms MA.Offices.exception
#print axioms MA.Offices.separateCaps
#print axioms MA.Offices.facultyGap
#print axioms MA.Offices.incompatibleRoles
#print axioms MA.Offices.attest
#print axioms MA.Offices.first
#print axioms MA.Offices.civil
#print axioms MA.Offices.continuity
#print axioms MA.Offices.qualification
end MA.Offices
