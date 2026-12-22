import Std
namespace MA.MeterPlan36

set_option maxHeartbeats 2500000
-- Ordinary level II single sampling. No row extrapolation. Unit is a meter, never a defect.
structure Entry where
  sample : Nat
  accept : Nat
  reject : Nat
  deriving DecidableEq, Repr

def choose (lot : Nat) : Option Entry :=
  if lot < 2 then none else
  if lot ≤ 8 then some ⟨2,0,1⟩ else
  if lot ≤ 15 then some ⟨3,0,1⟩ else
  if lot ≤ 25 then some ⟨5,0,1⟩ else
  if lot ≤ 50 then some ⟨8,0,1⟩ else
  if lot ≤ 90 then some ⟨13,1,2⟩ else
  if lot ≤ 150 then some ⟨20,1,2⟩ else
  if lot ≤ 280 then some ⟨30,2,3⟩ else
  if lot ≤ 500 then some ⟨50,3,4⟩ else
  if lot ≤ 1200 then some ⟨80,5,6⟩ else
  if lot ≤ 3200 then some ⟨125,6,8⟩ else
  if lot ≤ 10000 then some ⟨200,10,11⟩ else none

inductive Result | noRow | badData | eligible | unresolved | reject
  deriving DecidableEq, Repr

def threshold (r : Entry) (bad : Nat) : Result :=
  if bad ≤ r.accept then .eligible else if r.reject ≤ bad then .reject else .unresolved

def assess (lot tested bad : Nat) : Result :=
  match choose lot with
  | none => .noRow
  | some r => if tested ≠ r.sample ∨ tested < bad then .badData else threshold r bad

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02(1)–(3),36.08(7) 表全11档 | 批量查表的定义域恰为2至10000；未列批量不能沿用最近一档 | 仅36.01规定新表、普通单次抽样II、AQL 2.5，不排除另经主管确定的方法
theorem domain (lot : Nat) : choose lot = none ↔ lot < 2 ∨ 10000 < lot := by
  unfold choose
  by_cases k0 : lot < 2
  · rw [if_pos k0]; simp <;> omega
  rw [if_neg k0]
  by_cases k1 : lot ≤ 8
  · rw [if_pos k1]; simp <;> omega
  rw [if_neg k1]
  by_cases k2 : lot ≤ 15
  · rw [if_pos k2]; simp <;> omega
  rw [if_neg k2]
  by_cases k3 : lot ≤ 25
  · rw [if_pos k3]; simp <;> omega
  rw [if_neg k3]
  by_cases k4 : lot ≤ 50
  · rw [if_pos k4]; simp <;> omega
  rw [if_neg k4]
  by_cases k5 : lot ≤ 90
  · rw [if_pos k5]; simp <;> omega
  rw [if_neg k5]
  by_cases k6 : lot ≤ 150
  · rw [if_pos k6]; simp <;> omega
  rw [if_neg k6]
  by_cases k7 : lot ≤ 280
  · rw [if_pos k7]; simp <;> omega
  rw [if_neg k7]
  by_cases k8 : lot ≤ 500
  · rw [if_pos k8]; simp <;> omega
  rw [if_neg k8]
  by_cases k9 : lot ≤ 1200
  · rw [if_pos k9]; simp <;> omega
  rw [if_neg k9]
  by_cases k10 : lot ≤ 3200
  · rw [if_pos k10]; simp <;> omega
  rw [if_neg k10]
  by_cases k11 : lot ≤ 10000
  · rw [if_pos k11]; simp <;> omega
  rw [if_neg k11]
  simp; omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02及36.08(7) 逐行约束 | 成功选表必落入印刷表列闭区间之一且三元组完全相符 | 仅核查查表实现与物理页7的逐档转录，未补外部表
theorem tableCases (lot : Nat) (r : Entry) (h : choose lot = some r) :
    (2 ≤ lot ∧ lot ≤ 8 ∧ r = ⟨2,0,1⟩) ∨
    (9 ≤ lot ∧ lot ≤ 15 ∧ r = ⟨3,0,1⟩) ∨
    (16 ≤ lot ∧ lot ≤ 25 ∧ r = ⟨5,0,1⟩) ∨
    (26 ≤ lot ∧ lot ≤ 50 ∧ r = ⟨8,0,1⟩) ∨
    (51 ≤ lot ∧ lot ≤ 90 ∧ r = ⟨13,1,2⟩) ∨
    (91 ≤ lot ∧ lot ≤ 150 ∧ r = ⟨20,1,2⟩) ∨
    (151 ≤ lot ∧ lot ≤ 280 ∧ r = ⟨30,2,3⟩) ∨
    (281 ≤ lot ∧ lot ≤ 500 ∧ r = ⟨50,3,4⟩) ∨
    (501 ≤ lot ∧ lot ≤ 1200 ∧ r = ⟨80,5,6⟩) ∨
    (1201 ≤ lot ∧ lot ≤ 3200 ∧ r = ⟨125,6,8⟩) ∨
    (3201 ≤ lot ∧ lot ≤ 10000 ∧ r = ⟨200,10,11⟩) := by
  unfold choose at h
  by_cases k0 : lot < 2
  · rw [if_pos k0] at h; contradiction
  rw [if_neg k0] at h
  by_cases k1 : lot ≤ 8
  · rw [if_pos k1] at h; simp only [Option.some.injEq] at h; subst r; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k1] at h
  by_cases k2 : lot ≤ 15
  · rw [if_pos k2] at h; simp only [Option.some.injEq] at h; subst r; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k2] at h
  by_cases k3 : lot ≤ 25
  · rw [if_pos k3] at h; simp only [Option.some.injEq] at h; subst r; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k3] at h
  by_cases k4 : lot ≤ 50
  · rw [if_pos k4] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k4] at h
  by_cases k5 : lot ≤ 90
  · rw [if_pos k5] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k5] at h
  by_cases k6 : lot ≤ 150
  · rw [if_pos k6] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k6] at h
  by_cases k7 : lot ≤ 280
  · rw [if_pos k7] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k7] at h
  by_cases k8 : lot ≤ 500
  · rw [if_pos k8] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k8] at h
  by_cases k9 : lot ≤ 1200
  · rw [if_pos k9] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k9] at h
  by_cases k10 : lot ≤ 3200
  · rw [if_pos k10] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; right; right; right; right; left; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k10] at h
  by_cases k11 : lot ≤ 10000
  · rw [if_pos k11] at h; simp only [Option.some.injEq] at h; subst r; right; right; right; right; right; right; right; right; right; right; exact ⟨by omega,by omega,rfl⟩
  rw [if_neg k11] at h
  contradiction

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(7) 表及注 | 每档接受上限严格小于拒绝下限，两者相差至多2，样本不超批量；差2只在125台样本档 | 只看表的两个端点，不推导空档中的最终法律后果
theorem separation (lot : Nat) (r : Entry) (h : choose lot = some r) :
    r.sample ≤ lot ∧ r.accept < r.reject ∧ r.reject ≤ r.accept+2 ∧
    r.reject ≤ r.sample ∧ (r.reject = r.accept + 2 ↔ r.sample = 125) := by
  rcases tableCases lot r h with
    ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩
  all_goals simp <;> omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(7) 1201至3200档及表注 | 唯一超出可接受件数又未达表列必须拒收件数的有效输入恰为1201至3200台批、抽125台、7台不合格 | 空档不表示合格或允许交付。排除严重缺陷另行拒收、重检或管理决定；表外批量、错误样本、件数越界均单列
theorem onlyGap (lot n b : Nat) :
    assess lot n b = .unresolved ↔ 1201 ≤ lot ∧ lot ≤ 3200 ∧ n = 125 ∧ b = 7 := by
  unfold assess
  cases h : choose lot with
  | none =>
    have e := (domain lot).mp h
    simp; omega
  | some r =>
    rcases tableCases lot r h with
      ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩
    all_goals simp [threshold]
    all_goals repeat' split
    all_goals simp_all <;> omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(7) 表注，36.05 | 七件空档无从同时认定为表内允许接受或表中强制拒收。拒收触发与实际未获接受须分开 | 仅数值分类，第36.05条另以事实上的未获接受为前提，未构造自由放行窗口
theorem neighbors : assess 1201 125 6 = .eligible ∧ assess 1201 125 7 = .unresolved ∧
    assess 1201 125 8 = .reject ∧ assess 1201 124 7 = .badData ∧
    assess 1201 125 126 = .badData ∧ assess 10001 125 7 = .noRow := by decide

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02(1),36.08(4)(a)–(c),(7) | 把2.5%误作单批不合格率上限只会收紧普通表。比允许件数少的数量最多五台，恰为200台样本档 | 先假定每次按件计且无严重缺陷干预，整数件上限用样本数除40向下取整，不作抽样概率结论
theorem shortcutCost (lot : Nat) (r : Entry) (h : choose lot = some r) :
    r.sample/40 ≤ r.accept ∧ r.accept ≤ r.sample/40+5 ∧
    (r.accept = r.sample/40+5 ↔ r.sample=200) := by
  rcases tableCases lot r h with
    ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩
  all_goals decide

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(7) 全表 | 所有数值允许接受的样本不合格率至多1/13，强制拒收的样本不合格率至少11/200 | 两端可达，逐档按件，样本数为正，非总体不合格率
theorem bounds (lot : Nat) (r : Entry) (h : choose lot = some r) (b : Nat) :
    (b ≤ r.accept → 13*b ≤ r.sample) ∧ (r.reject ≤ b → 11*r.sample ≤ 200*b) := by
  rcases tableCases lot r h with
    ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩
  all_goals simp <;> omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(4)(c),(7) 51至90及3201至10000两档 | 1/13数值上可接受，11/200虽更低却必须拒收；任何统一有理比率上限均不能复现这两档 | 只比较常规计数阈值，比例按不超过判通过，未认定批次实际获准
theorem noUniversalRate : assess 51 13 1 = .eligible ∧ assess 3201 200 11 = .reject ∧
    ¬∃ num den : Nat, 0 < den ∧ den ≤ 13*num ∧ 200*num < 11*den := by
  refine ⟨by decide, by decide, ?_⟩
  rintro ⟨p,q,h,i,j⟩; omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02(2),36.08(7) | 若误用缺陷总数，可从表允许直接跳至拒收的最小批量为51，全部51及以上表内批均满足拒收线不大于接受线上限两倍 | 每台不合格至少一处缺陷。用件数非零作必要条件，不把多缺陷作为所有实际检查的既定事实
theorem firstPositive (lot : Nat) (r : Entry) (h : choose lot = some r) :
    (0 < r.accept ↔ 51 ≤ lot) ∧ (51 ≤ lot → 13 ≤ r.sample) ∧
    (r.reject ≤ 2*r.accept ↔ lot ≥ 51) := by
  rcases tableCases lot r h with
    ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩ | ⟨h1,h2,rfl⟩
  all_goals simp <;> omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02(2)–(3),36.08(7) 52台批两等分 | 52台批按表抽13。若两个等大分批各26台，逐次精确比例无整数解；最小件数差为1，仅6比7或7比6达到 | 等比例按每次抽取解释，不据此断言分批必须如此形成。两组均随机且独立于质量
theorem proportionality (u v : Nat) (h : u+v=13) :
    choose 52 = some ⟨13,1,2⟩ ∧ u ≠ v ∧
    ((u ≤ v+1 ∧ v ≤ u+1) ↔ (u=6 ∧ v=7 ∨ u=7 ∧ v=6)) := by
  exact ⟨by decide,by omega,by omega⟩

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.02(3),36.08(7)(b) | 只混合两种最接近比例的6比7方案且组内均匀时，单台边际概率相等恰在两方案各占一半 | 权重为非负整数，共同分母26倍总权重；仅比较边际及期望，未认定主管允许此解释
theorem symmetricMixture (p q : Nat) (_positive : p+q>0) :
    (6*p+7*q=7*p+6*q ↔ p=q) ∧
    (p=q → 4*(6*p+7*q)=26*(p+q)) := by omega

-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section103
-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.03(1)–(2) 对照 c.164 §103 | 同一偏差满足主管精度却不符采购规格恰为大于0.5不超过1个百分点；1至2之间也可能未过主管标准而未触及成文法超过2%的排除 | 以万分之一为单位，假定共同基准，比较两种角色，不推定两次实测一致或2%内必然正确
theorem accuracy (deviation : Nat) :
    (deviation ≤ 100 ∧ ¬deviation ≤ 50 ↔ 51 ≤ deviation ∧ deviation ≤ 100) ∧
    (¬deviation ≤ 100 ∧ ¬deviation > 200 ↔ 101 ≤ deviation ∧ deviation ≤ 200) := by omega

end MA.MeterPlan36
#print axioms MA.MeterPlan36.domain
#print axioms MA.MeterPlan36.tableCases
#print axioms MA.MeterPlan36.separation
#print axioms MA.MeterPlan36.onlyGap
#print axioms MA.MeterPlan36.neighbors
#print axioms MA.MeterPlan36.shortcutCost
#print axioms MA.MeterPlan36.bounds
#print axioms MA.MeterPlan36.noUniversalRate
#print axioms MA.MeterPlan36.firstPositive
#print axioms MA.MeterPlan36.proportionality
#print axioms MA.MeterPlan36.symmetricMixture
#print axioms MA.MeterPlan36.accuracy
