import Std
namespace MA.HealthData32
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-2.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-3.pdf
-- https://www.chiamass.gov/wp-content/uploads/2026/06/957-4.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-5.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-6.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-7.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-8.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-9.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-10.pdf
-- https://www.chiamass.gov/wp-content/uploads/957-11.pdf
-- https://www.chiamass.gov/wp-content/uploads/docs/g/chia-regs/957-12.pdf

-- Cross-chapter classification is distinct from the ultimate duty to report.
def publicTwo (medicaid municipal adopted : Prop) (pop : Nat) :=
  medicaid ∨ (municipal ∧ adopted ∧ 60000 < pop)
def publicEight (medicaid municipal adopted gic coveredContract : Prop) (pop : Nat) :=
  publicTwo medicaid municipal adopted pop ∨ gic ∨ coveredContract
--% m957-151 | 957 CMR 2.02 Public Health Care Payer | 对已采纳32B且不属Medicaid的市镇，误读为至少六万只在恰六万时多算 | 同日版本，分类限定此定义，未排除其他付款人资格
theorem municipalBoundary (p : Nat) :
    (60000 ≤ p ∧ ¬publicTwo False True True p) ↔ p = 60000 := by
  simp [publicTwo]
  omega
--% m957-192 | 957 CMR 8.02 与 2.02 Public Health Care Payer | 第八章相对第二章增加的恰是未被原有两支覆盖的团险委员会或指定合同主体 | 2025年12月19日同日文本，合同已含计划和服务条件，按列举理解，不认定具体报告义务
theorem publicExpansion (m town adopted gic contract : Prop) (p : Nat) :
    (publicEight m town adopted gic contract p ∧ ¬publicTwo m town adopted p) ↔
    (gic ∨ contract) ∧ ¬m ∧ (¬town ∨ ¬adopted ∨ p ≤ 60000) := by
  unfold publicEight publicTwo
  grind
--% m957-192 | 957 CMR 8.02 Public Health Care Payer | 仅以团险委员会身份测试，套用第二章同名定义会漏算 | 仅比较术语，委员会非市镇或Medicaid本身，不断言不存在其他路径
theorem commissionWitness :
    publicEight False False False True False 0 ∧ ¬publicTwo False False False 0 := by
  simp [publicEight,publicTwo]
--% m957-160 | 957 CMR 3.06(1)–(2) | 转让后债龄若连续计算而非重置，多触发追收的天数区间为新持有期未超120天但合计已超 | 承继全部负债有明文，债龄是否重置另作解释比较，假定持续未偿
theorem successorAge (prior since : Nat) :
    (120 < prior+since ∧ ¬120 < since) ↔ since ≤ 120 ∧ 120-since < prior := by omega
--% m957-160 | 957 CMR 3.06(1)–(2) | 转让前债龄恰120日，转让次日两种计时的追收结论相反 | 未偿负债的时间解释测试，不推定罚款
theorem oneMoreDay : 120 < 120 + 1 ∧ ¬120 < 1 := by decide
def lateResponse (elapsed : Nat) (responded just : Prop) :=
  elapsed > 14 ∧ ¬responded ∧ ¬just
--% m957-163 | 957 CMR 4.05(1) | 若书面通知后两周解释为容许答复期，超过两周但有正当理由或及时答复仍不足以走该告知分支 | 按14日且responded只记及时答复，非处罚必然发生或计罚周数起点
theorem responseGate (d : Nat) (r j : Prop) (h : 14 < d) :
    (¬lateResponse d r j) ↔ r ∨ j := by
  unfold lateResponse
  grind
--% m957-163 | 957 CMR 4.05(1) | 若把两周答复期错当作免罚两周，按全部未提供资料周数与仅扣除后周数计算的上限差最多五万美元 | 两种计周假设，整数完整周，同日起算，不断言哪项获采，未算附加制裁
theorem weeklyGap (w : Nat) :
    25000*w - 25000*(w-2) = min 50000 (25000*w) := by omega
def operations (base marketing encourage fundraising : Prop) :=
  base ∧ ¬(marketing ∨ encourage ∨ fundraising)
--% m957-171 | 957 CMR 5.02 Health Care Operations | 只排联邦定义营销会错收原本合项、虽不属该营销但鼓励消费或募资的活动 | 其余入选条件和联邦分类作为输入，不推数据释放许可
theorem excludedPromotion (base m e f : Prop) :
    ((base ∧ ¬m) ∧ ¬operations base m e f) ↔ base ∧ ¬m ∧ (e ∨ f) := by
  unfold operations
  grind
def fine (knowingOmission knowingFalse : Prop) (usd : Nat) :=
  (knowingOmission ∨ knowingFalse) ∧ 100 ≤ usd ∧ usd ≤ 500
def petition (refuses just : Prop) := refuses ∧ ¬just
--% m957-180 | 957 CMR 6.10(1)–(2) | 无正当理由拒查与明知不报或虚报是不同触发，两个方向都不能推出对方 | 列示行为作为独立输入，单笔100美元可裁罚与可请求法院扣付分开，非自动扣付
theorem separateRemedies :
    (petition True False ∧ ¬fine False False 100) ∧
    (fine False True 100 ∧ ¬petition False False) := by
  simp [petition,fine]
def extension (file due extra : Nat) (self exceptional : Prop) :=
  self ∧ exceptional ∧ file+30 ≤ due ∧ extra ≤ 30
--% m957-189 | 957 CMR 7.04(8) | 若获最长延期且恰在最后申请日自请，从申请到新期限恰60日 | 护理机构有妨碍按期申报的例外事实，延期仍属裁量
theorem extensionSpan (file due : Nat) (h : file+30 = due) :
    extension file due 30 True True ∧ due+30 = file+60 := by
  simp [extension,h]
--% m957-189 | 957 CMR 7.04(8) | 原期限距今不足30日时，即便只申请一天也无法补足提前期 | 今天起可提交，未含其他特别规定
theorem shortExtension (today due : Nat) (h : due < today+30) :
    ¬∃ f ≥ today, extension f due 1 True True := by
  rintro ⟨f,hf,_,_,h1,_⟩
  omega
--% m957-208 | 957 CMR 9.04(6)(d) | 把重大变化日当作报告起点，误判迟报的窗口等于当季剩余日数 | 同一财季的机关所需组织信息重大变化，按日，未主张周末处理
theorem quarterClock (change close sent : Nat) (h : change ≤ close) :
    (sent ≤ close+45 ∧ ¬sent ≤ change+45) ↔
    0 < sent-(change+45) ∧ sent-(change+45) ≤ close-change := by omega
def planCoverage (own related : Nat) := 50000 ≤ own+related
--% m957-212 | 957 CMR 10.03(3) | 自有和关联两部分分别均不足五万人仍可能合计达标，精确条件为关联人数填平缺口 | 二月一日所见最新报告季度，人数互不重叠，限麻州私人商业计划
theorem affiliateOnly (own related : Nat) (h : own < 50000) (k : related < 50000) :
    (planCoverage own related ∧ ¬planCoverage related 0) ↔ 50000-own ≤ related := by
  unfold planCoverage
  omega
--% m957-212 | 957 CMR 10.03(3) | 四万九千九百九十九人加一名关联成员达到申报门槛，分别测试均不达 | 假定成员互异且符合季度口径，仅测试申报入口，不作数据合规判断
theorem affiliateOne : planCoverage 49999 1 ∧ ¬planCoverage 49999 0 ∧
    ¬planCoverage 1 0 := by unfold planCoverage; decide
def answer (delay : Nat) (written : Option Nat) :=
  delay ≤ written.getD 21
--% m957-215 | 957 CMR 11.03(3) | 补充信息请求的书面替代期限可延长也可缩短默认答复期，口头变更按未书面处理 | 替代期限统一换算为请求日起日数，非续期或其他报告
theorem overrides :
    (answer 22 (some 23) ∧ ¬answer 22 none) ∧ (answer 20 none ∧ ¬answer 20 (some 19)) := by
  unfold answer
  decide
--% m957-217 | 957 CMR 12.03(1)(b) | 变更联系方式后，以自然日代替工作日会误拒的情形恰好是已用工作日不超十且休息日超剩余额度 | 适用工作日历作为输入，只测外限，及时性和更新内容另审
theorem businessLimit (work off : Nat) :
    (work ≤ 10 ∧ ¬work+off ≤ 10) ↔ work ≤ 10 ∧ 10-work < off := by omega

end MA.HealthData32
#print axioms MA.HealthData32.municipalBoundary
#print axioms MA.HealthData32.publicExpansion
#print axioms MA.HealthData32.commissionWitness
#print axioms MA.HealthData32.successorAge
#print axioms MA.HealthData32.oneMoreDay
#print axioms MA.HealthData32.responseGate
#print axioms MA.HealthData32.weeklyGap
#print axioms MA.HealthData32.excludedPromotion
#print axioms MA.HealthData32.separateRemedies
#print axioms MA.HealthData32.extensionSpan
#print axioms MA.HealthData32.shortExtension
#print axioms MA.HealthData32.quarterClock
#print axioms MA.HealthData32.affiliateOnly
#print axioms MA.HealthData32.affiliateOne
#print axioms MA.HealthData32.overrides
#print axioms MA.HealthData32.businessLimit
