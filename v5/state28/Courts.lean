import Std
namespace MA.Trial28
def publishShort (opinion : Option Nat) :=
 match opinion with
 | none => True
 | some elapsed => elapsed > 60
--@ 41577 | 六十日内未另撰意见，以记录所载意见出版；迟到一天与始终未写同触发 | 从指定裁判起按经过日，起算规则另核
theorem tardy (d : Nat) : (publishShort (some d) ↔ publishShort none) ↔ d ≥ 61 := by
 simp [publishShort]; omega
--@ 41577 | 第60日已有进一步意见不触发简式出版 | 简述裁判理由义务另存
theorem daySixty : ¬publishShort (some 60) := by simp [publishShort]

def benchCost (associates certifiedTotal : Nat) :=
 219856 + associates * 213924 + certifiedTotal
--@ 41587 | 证实费用总额固定，首席相对同人数全按陪席计酬增加5932美元 | 仅快照列额与履职费用，不作为现行实发工资
theorem premium (n expenses : Nat) : benchCost n expenses = (n+1)*213924 + expenses + 5932 := by
 unfold benchCost; omega
--@ 41587 | 两位实际所得合计的顺序会因报销差额反转 | 比较工资加获证报销，不含其他调整
theorem reverseCost (chief associate : Nat) : 219856+chief < 213924+associate ↔ 5932+chief < associate := by omega

def assignments (housing probate juvenile district exceptions : Nat) :=
 housing + probate + juvenile + district - exceptions
--@ 41610 | 七类任命合计393，四类地区指定按巡回例外数扣减，其他三类合计119 | 按规定职位且地区法院已含特别法官，不推实缺
theorem divisions (circuit : Nat) (h : circuit ≤ 274) :
 82 + 15 + 7 + 59 + 30 + 42 + 158 = 393 ∧
 assignments 15 59 42 158 circuit + circuit + 119 = 393 := by unfold assignments; omega
def counselLimit (covered exceptional permitted : Prop) (paid : Nat) :=
 covered → paid ≤ 1 ∨ (exceptional ∧ permitted)
--@ 41655 | 同一当事人两名以上受偿时，特殊情况与首席许可都要有 | 限所列民事程序和指派来源，异地诉讼仅为例示
theorem secondCounsel (extra permission : Prop) (n : Nat) :
 counselLimit True extra permission (n+2) ↔ extra ∧ permission := by simp [counselLimit]

def appealD (grounds plea own joint : Prop) (sentence guide : Nat) :=
 grounds ∧ (plea → sentence > guide ∧ ¬own ∧ ¬joint)
def appealC (grounds approval plea own joint : Prop) (sentence guide : Nat) :=
 grounds ∧ approval ∧ (plea → sentence < guide ∧ ¬own ∧ ¬joint)
--@ 41662 | Rule 12认罪协议下同一基准两方不可能同时越过相反方向门槛 | 以可比较的单值指导刑表示，不推目前存在可用指南或案件
theorem noDouble (d c approve ownD ownC joint : Prop) (s g : Nat) :
 ¬(appealD d True ownD joint s g ∧ appealC c approve True ownC joint s g) := by
 unfold appealD appealC; grind
--@ 41662 | 一般程序双方可在同一违法事由成立时并行，州方仍需本人批准 | 排除认罪协议，假定其他终局要件
theorem generalRoute (approve : Prop) (s g : Nat) :
 appealD True False False False s g ∧ appealC True approve False False False s g ↔ approve := by
 simp [appealD,appealC]
--@ 41662 | 共同建议被采纳，即使显著偏离也不能据此上诉 | 只核第c项，其他救济未决
theorem jointly (s g : Nat) :
 ¬appealD True True False True s g ∧ ¬appealC True True True False True s g := by simp [appealD,appealC]
def reportLate (year januaryDay : Nat) := year ≥ 1998 ∧ januaryDay > 15
--@ 41669 | 首个年度报告的迟交边界，前一年同日无本条义务 | 仅检查当年一月交付，不验内容和受文机关
theorem startYear (y d : Nat) :
 (reportLate (y+1) d ∧ ¬reportLate y d) ↔ y=1997 ∧ d≥16 := by unfold reportLate; omega

def civilOrigin (civil : Prop) (elsewhere : List Bool) :=
 civil ∧ true ∉ elsewhere
--@ 41702 | 有其他并行管辖不等于他院专属，新增非专属法院不改变本条分配 | 每法院的布尔值为是否专属，限民事初审
theorem concurrent (cs : List Bool) : (civilOrigin True (false::cs) ↔ civilOrigin True cs) ∧
 ¬civilOrigin True (true::cs) := by simp [civilOrigin]

def recordPayment (prior invoice : Nat) (signed countersigned : Prop) :=
 prior + invoice ≤ 4500 ∧ signed ∧ countersigned
--@ 41811 | Suffolk记录费用两笔分别未过上限仍可能年度超支 | 两证齐备且要求足额支付，不推超额时部分给付
theorem splitBills (a b : Nat) (ha : a ≤ 4500) (hb : b ≤ 4500) :
 recordPayment 0 a True True ∧ recordPayment 0 b True True ∧
 (¬recordPayment a b True True ↔ 4500 - a < b) := by unfold recordPayment; grind

def holdsOffice (start successor now : Nat) := start ≤ now ∧ (now < start+6 ∨ now < successor)
--@ 41891 | 六周年已满仍在任的精确区间是继任者尚未合格的空档 | 起点为次年一月首个周三，周年单位，排除离职
theorem holdover (s q n : Nat) : holdsOffice s q n ∧ n ≥ s+6 ↔ s+6 ≤ n ∧ n < q := by
 unfold holdsOffice; omega
def adjourn (judge special sheriff deputy clerk : Prop) :=
 ¬judge ∧ ¬special ∧ (sheriff ∨ deputy ∨ clerk)
--@ 41952 | 普通法官不在场，书记员的延期权仍取决于特别法官是否在场 | 指定开庭时地，通知按情形另核
theorem clerk (special : Prop) : adjourn False special False False True ↔ ¬special := by simp [adjourn]

def audit (lastYear year : Nat) (necessary : Prop) := lastYear+3 ≤ year ∨ necessary
--@ 42187 | 三年未届但州审计长要求加审时，仅周期排程会漏检 | 模型按滚动年度且不判加审是否重置例行周期
theorem unscheduled (l y : Nat) (need : Prop) :
 audit l y need ∧ ¬audit l y False ↔ need ∧ y < l+3 := by unfold audit; grind

def stayed (sameDivision justice ordersStay : Prop) := sameDivision ∧ justice ∧ ordersStay
def substituted (start replacement : Nat) := start ≤ replacement ∧ replacement ≤ start+7
--@ 42207 | 其他分庭法官无本节暂停权；原分庭有效暂停后七个日历日边界 | 替代命令从暂停起算，不推逾期自动失效
theorem lastDay (d : Nat) :
 ¬stayed False True True ∧ stayed True True True ∧ substituted d (d+7) ∧ ¬substituted d (d+8) := by
 unfold stayed substituted; grind
end MA.Trial28
#print axioms MA.Trial28.tardy
#print axioms MA.Trial28.daySixty
#print axioms MA.Trial28.premium
#print axioms MA.Trial28.reverseCost
#print axioms MA.Trial28.divisions
#print axioms MA.Trial28.secondCounsel
#print axioms MA.Trial28.noDouble
#print axioms MA.Trial28.generalRoute
#print axioms MA.Trial28.jointly
#print axioms MA.Trial28.startYear
#print axioms MA.Trial28.concurrent
#print axioms MA.Trial28.splitBills
#print axioms MA.Trial28.holdover
#print axioms MA.Trial28.clerk
#print axioms MA.Trial28.unscheduled
#print axioms MA.Trial28.lastDay
