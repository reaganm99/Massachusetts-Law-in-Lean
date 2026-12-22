import Std
namespace MA.Library31
-- https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr2.php
-- https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr3.php
-- https://mblc.state.ma.us/about-us/laws-and-regulations/605cmr4.php
-- https://mblc.state.ma.us/programs-and-support/construction/files/605cmr6.pdf
-- https://mblc.state.ma.us/about-us/laws-and-regulations/files/605cmr7.pdf

def petition (signed addressed delivered textReady : Prop) :=
 signed ∧ addressed ∧ delivered ∧ textReady
def agenda (compliant filingByMember : Prop) := compliant ∨ filingByMember
--% m605-66 | 605 CMR 2.01–2.02 | 有成员书面建议时即使普通申请手续不齐，下次例会议程仍被触发 | 法定主题且由委员提出，是否再排后续程序另决
theorem memberRoute (m : Prop) : agenda (petition False True True True) m ↔ m := by
 simp [agenda,petition]
--% m605-66 | 605 CMR 2.01–2.02 | 缺签名和无委员建议时，即使提案正文完备也没有上述两途径的议程义务 | 仅依两项触发来源，附件非必备
theorem missingSignature : ¬agenda (petition False True True True) False := by simp [agenda,petition]

def issuance (steps : Nat) := 18 + 6*steps
def replacement (steps : Nat) := 6 + 6*steps
--% m605-72 | 605 CMR 3.03 | 首两次同额调价保持补证和新证差额十二美元，但两倍价格关系只在第二步以前成立 | 以2000年7月为零，历史美元数，2005年起复核另议
theorem historicFees (steps : Nat) :
 issuance steps = replacement steps + 12 ∧
 (2*replacement steps ≤ issuance steps ↔ steps ≤ 1) := by
 unfold issuance replacement; omega

def weeklyHours (population : Nat) :=
 if population < 2000 then 10 else if population < 5000 then 15 else
 if population < 10000 then 25 else if population < 15000 then 40 else
 if population < 25000 then 50 else if population < 50000 then 59 else 63
def hoursOK (n branchA branchB overlap : Nat) :=
 overlap ≤ min branchA branchB ∧ weeklyHours n ≤ branchA + branchB - overlap
--% m605-86 | 605 CMR 4.01 | 两分馆重复计时造成虚假达标的精确区间，为总时数达到基准但重叠超过余量 | 按周推荐基准，营业日和晚间分布另验
theorem falsePositive (n a b shared : Nat) (h : shared ≤ min a b) :
 hoursOK n a b 0 ∧ ¬hoursOK n a b shared ↔
 weeklyHours n ≤ a+b ∧ a+b < weeklyHours n + shared := by
 have pos : 0 < weeklyHours n := by unfold weeklyHours; grind
 unfold hoursOK; omega
--% m605-86 | 605 CMR 4.01 | 两馆各32小时、重叠五小时，49999人达周数值但50000人差四小时 | 排除首次申请过渡资格，仅工作小时，年内38周另验
theorem sizeChange : hoursOK 49999 32 32 5 ∧ ¬hoursOK 50000 32 32 5 ∧
 weeklyHours 50000 - (32+32-5) = 4 := by simp [weeklyHours,hoursOK]
def firstApplication (first commitment : Prop) (years qualifyingWeeks : Nat) :=
 qualifyingWeeks ≥ 38 ∨ (first ∧ commitment ∧ years ≤ 3)
--% m605-86 | 605 CMR 4.01 | 不足38周时，承诺三年内达标路径可区分首次和后续申请 | 仅核时数路径，承诺文件内容真实，最终拨款不推定
theorem bridge (y w : Nat) :
 firstApplication True True y w ∧ ¬firstApplication False True y w ↔ w < 38 ∧ y ≤ 3 := by
 unfold firstApplication; grind

def funded (cost award localFunds : Nat) := 4*award ≤ 3*cost ∧ award+localFunds = cost
--% m605-92 | 605 CMR 6.02 | 州资助不超75%且地方承担剩余数时，整数单位地方最低额为总额四分之一向上取整 | 2015版定义，地方金额按需证明的余额，非实有现金上限
theorem floorLocal (cost l : Nat) :
 (∃ a, funded cost a l) ↔ (cost+3)/4 ≤ l ∧ l ≤ cost := by
 constructor
 · rintro ⟨a,h⟩; unfold funded at h; omega
 · intro h; exact ⟨cost-l,by unfold funded; omega⟩
--% m605-92 | 605 CMR 6.02 | 两项目分开执行州资助上限可能比合并计算多需一个最小地方单位，且不会更多 | 仅限算术，未获准合并，整数分摊
theorem rounding (a b : Nat) : (a+3)/4 + (b+3)/4 ≤ (a+b+3)/4+1 ∧
 (1+3)/4+(1+3)/4 > (1+1+3)/4 := by omega

def member (publicLibrary base agreement : Prop) := publicLibrary ∨ (base ∧ agreement)
--% m605-94 | 605 CMR 7.01(1)–(2) | 公立图书馆自动会员与一般条件会员读法的差异恰在公立且少一般条件或协议 | 第2项独立生效读法，自动加入未必免除持续义务，公立学校馆不当然视为公共图书馆
theorem automatic (p a b : Prop) :
 member p a b ∧ ¬(a ∧ b) ↔ p ∧ (¬a ∨ ¬b) := by
 unfold member; grind
def staff (secondary full partTime qualified : Prop) :=
 qualified ∧ (full ∨ (¬secondary ∧ partTime))
--% m605-94 | 605 CMR 7.01(1)(e) | 同一合格兼职专员不兼任全职时，公立中学与非中学馆人员分支结论不同 | 仅公立学校，另有非公立和特许学校学历等效安排
theorem partOnly (full partTime q : Prop) :
 staff False full partTime q ∧ ¬staff True full partTime q ↔ q ∧ ¬full ∧ partTime := by
 unfold staff; grind

end MA.Library31
#print axioms MA.Library31.memberRoute
#print axioms MA.Library31.missingSignature
#print axioms MA.Library31.historicFees
#print axioms MA.Library31.falsePositive
#print axioms MA.Library31.sizeChange
#print axioms MA.Library31.bridge
#print axioms MA.Library31.floorLocal
#print axioms MA.Library31.rounding
#print axioms MA.Library31.automatic
#print axioms MA.Library31.partOnly
