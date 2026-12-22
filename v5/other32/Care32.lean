import Std
namespace MA.Care32
-- https://www.mass.gov/doc/effective-november-17-2026-residential-programs-serving-children-and-teen-parents-606-cmr-3/download
-- https://www.mass.gov/doc/residential-programs-serving-children-and-teen-parents-606-cmr-3/download
-- https://www.mass.gov/doc/agencies-offering-child-placement-and-adoption-services-606-cmr-5/download
-- https://www.mass.gov/doc/family-group-school-age-child-care-programs-606-cmr-7-0/download
-- https://www.mass.gov/doc/enforcement-standards-and-definitions-for-licensure-or-approval-102-cmr-1/download
-- https://www.mass.gov/doc/child-care-financial-assistance-regulations-606-cmr-1000/download
-- https://www.mass.gov/doc/eec-brc-regulations-606-cmr-14/download
-- https://www.mass.gov/doc/early-education-out-of-school-time-capital-fund-program-606-cmr-15/download

def board (size independent experienced : Nat) :=
  4 ≤ size ∧ 3 ≤ independent ∧ 1 ≤ experienced
--% m606-54 | 606 CMR 3.04(2)(e) | 四人咨询会三名独立者中一人同时满足经历条件，若强制角色互斥反而不达标 | 2026标注版，非青年服务部直接运营，假设各人熟悉服务对象，经历指任一列举资格
theorem overlappingBoard :
    board 4 3 1 ∧ ¬board 4 (3-1) 1 := by unfold board; decide
def siblingRoute (cap before added : Nat) (emergencyGroup : Prop) :=
  before+added ≤ cap ∨ (emergencyGroup ∧ before < cap)
--% m606-55 | 606 CMR 3.02 Shelter Home | 旧庇护家庭定义允许紧急兄弟姐妹组在原有三人时超四人，原有四人时此例外关闭 | 仅非正式旧稿，后版3.00已改写，非现行安置授权
theorem shelterBoundary : siblingRoute 4 3 2 True ∧ ¬siblingRoute 4 4 2 True := by
  unfold siblingRoute
  simp
--% m606-56 | 606 CMR 5.02 Family Foster Care | 对至少两人的紧急手足组，六人寄养定义能容纳而旧四人庇护定义不容纳的原有人数仅四或五 | 比较不同机构定义，取相同计数作假设，非两项同时适用或当然批准
theorem fosterVsShelter (n k : Nat) (h : k ≥ 2) :
    (siblingRoute 6 n k True ∧ ¬siblingRoute 4 n k True) ↔ n = 4 ∨ n = 5 := by
  simp only [siblingRoute, true_and]
  omega
def halfDay (openMinutes longest : Nat) := openMinutes ≤ 240 ∨ longest ≤ 240
--% m606-57 | 606 CMR 7.02 Half Day Program | 运营超过四小时仍属半日的条件是最长个体出勤不超过四小时 | 按分钟，单日，已知每人出勤不长于运营时间，不推其他许可义务
theorem staggeredCare (o m : Nat) (h : m ≤ o) : halfDay o m ↔ m ≤ 240 := by
  unfold halfDay
  omega
def fineRange (listed notice : Prop) (amount : Nat) :=
  notice ∧ 50 ≤ amount ∧ ((listed ∧ amount ≤ 250) ∨ (¬listed ∧ amount ≤ 1000))
--% m606-61 | 102 CMR 1.07(3)(b)1 | 相同违反命令事实下，其他受管项目可列入而三类日托排除的单次罚额为251至1000美元且要求警告 | 机关索引606，正文实为旧102 CMR，整美元，裁量非必罚，不累计多令
theorem differentCeilings (n : Nat) (notice : Prop) :
    (fineRange False notice n ∧ ¬fineRange True notice n) ↔
      notice ∧ 251 ≤ n ∧ n ≤ 1000 := by
  by_cases h : notice <;> simp [fineRange,h] <;> omega
--% m606-62 | 606 CMR 10.02 Excessive Explained Absence | 十二个月期只数有解释缺勤的漏判取决于无解释日数是否超过剩余额度 | 2026非官方本，天数不重叠，未推出资助终止
theorem hiddenAbsence (explained other : Nat) :
    (explained + other > 45 ∧ ¬explained > 45) ↔
      explained ≤ 45 ∧ other > 45 - explained := by omega
--% m606-62 | 606 CMR 10.02 Excessive Explained Absence | 相同天数下只超过初始十二周临时期而未超十二个月标准的是16到45天 | 独立比较两个授权期，非合并累计
theorem provisionalGap (n : Nat) : (15 < n ∧ ¬45 < n) ↔ 16 ≤ n ∧ n ≤ 45 := by omega
def earlyCheck (days : Nat) (moved : Prop) := (moved ∧ 30 ≤ days) ∨ 180 < days
--% m606-63 | 606 CMR 14.09(3)(a)(c) | 同一关联中断，迁出州外仅在30至180日改变提前背景核查的这两项入口 | 2022汇编，迁出发生于上次核查后，仅裁量，不排其他入口
theorem relocated (days : Nat) :
    (earlyCheck days True ∧ ¬earlyCheck days False) ↔ 30 ≤ days ∧ days ≤ 180 := by
  simp only [earlyCheck,true_and,false_and,false_or]
  omega
--% m606-64 | 606 CMR 15.02 与 15.04(2)(c) | 从资助日算恰十五年的租约在项目晚完工时即使覆盖最低资助期也不够 | 只比租赁设施两个最短期间，年取整，假定资助期从授予开始
theorem leaseLag (award finish : Nat) (h : award ≤ finish) :
    (award+15 ≥ finish+15) ↔ award = finish := by omega
def middleClosed (y rate : Nat) := (5 ≤ y ∧ y ≤ 10 ∧ rate = 67) ∨
  (10 ≤ y ∧ y ≤ 15 ∧ rate = 33)
def middleOpen (y rate : Nat) := (5 < y ∧ y < 10 ∧ rate = 67) ∨
  (10 < y ∧ y < 15 ∧ rate = 33)
--% m606-64 | 606 CMR 15.04(2)(d)2 | 租赁项第十周年整，between两端都含可得两个追收比例，都不含则两个档均不触发 | 两种读法实验，仅测中间两档，是否追收有裁量，未裁定周年实际归属
theorem anniversary : middleClosed 10 67 ∧ middleClosed 10 33 ∧
    ¬∃ r, middleOpen 10 r := by
  simp [middleClosed,middleOpen]
--% m606-64 | 606 CMR 15.04(2)(d)2 | 两中档按闭区间读法同时给出67和33的唯一时点是第十周年 | 按授予后完整时点，不把整个第十年当周年，不主张两项可累加
theorem dualRate (y : Nat) : (middleClosed y 67 ∧ middleClosed y 33) ↔ y = 10 := by
  unfold middleClosed
  omega

end MA.Care32
#print axioms MA.Care32.overlappingBoard
#print axioms MA.Care32.shelterBoundary
#print axioms MA.Care32.fosterVsShelter
#print axioms MA.Care32.staggeredCare
#print axioms MA.Care32.differentCeilings
#print axioms MA.Care32.hiddenAbsence
#print axioms MA.Care32.provisionalGap
#print axioms MA.Care32.relocated
#print axioms MA.Care32.leaseLag
#print axioms MA.Care32.anniversary
#print axioms MA.Care32.dualRate
