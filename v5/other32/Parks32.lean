import Std
namespace MA.Parks32
-- https://www.mass.gov/doc/302-cmr-300-scenic-and-recreational-rivers-orders/download
-- https://www.mass.gov/doc/dam-safety-regulations/download
-- https://www.mass.gov/doc/parkways-traffic-and-pedestrian-rules/download
-- https://www.mass.gov/doc/302-cmr-1200-parks-and-recreation-rules/download
-- https://www.mass.gov/doc/302-cmr-1400-forester-licensing/download
-- https://www.mass.gov/doc/302-cmr-1500-chapter-61-forest-classification/download
-- https://www.mass.gov/doc/302-cmr-1600/download
-- https://www.mass.gov/doc/302-cmr-1700-classification-and-rating-of-prospective-bidders/download
-- https://www.mass.gov/doc/302-cmr-1800-aquatic-nuisance-control-program-0/download
-- https://www.mass.gov/doc/302-cmr-1900-small-wireless-facility-and-new-small-cell-structure-licensing/download

def riverSchedule (mailed session hearing : Nat) :=
  mailed + 7 ≤ session ∧ session + 7 ≤ hearing
--% m302-56 | 302 CMR 3.05(1) 与 3.06(1) | 两个七日前置要求允许的最早听证仍比同日发出的听证通知所允许的时间提前七天 | 整数日，不计送达争议，假设两种通知同日且各自形式内容有效，3.05(2)回指待核
theorem noticeGap (sent hearing : Nat) :
    ((∃ session, riverSchedule sent session hearing) ∧ ¬ sent + 21 ≤ hearing) ↔
      sent + 14 ≤ hearing ∧ hearing < sent + 21 := by
  constructor
  · rintro ⟨⟨session,h⟩,h2⟩
    unfold riverSchedule at h
    omega
  · intro h
    exact ⟨⟨sent+7, by unfold riverSchedule; omega⟩, by omega⟩
--% m302-56 | 302 CMR 3.05–3.06 | 恰好提前21日发两通知，初会可在寄出后第7至14日举行 | 仅三项间隔，未审查地点、收件人或合并手续
theorem commonNotice (d m : Nat) :
    riverSchedule d m (d+21) ↔ d+7 ≤ m ∧ m ≤ d+14 := by
  unfold riverSchedule
  omega
def damReview (height volume : Nat) := height ≤ 6 ∨ volume ≤ 15
--% m302-58 | 302 CMR 10.06(2) 表注 | 只对高度和库容同时不超界者要求专门管辖判断会遗漏恰有一项超界的水坝 | 英尺和英亩英尺，表注触发个别判断，不推定结果或反向排除其他判断
theorem independentTriggers (h v : Nat) :
    (damReview h v ∧ ¬(h ≤ 6 ∧ v ≤ 15)) ↔
      (h ≤ 6 ∧ v > 15) ∨ (v ≤ 15 ∧ h > 6) := by
  unfold damReview
  omega
def bus (n special : Nat) (use : Prop) := (8 < n ∨ 2 < special) ∧ use
--% m302-59 | 302 CMR 11.02 Bus | 主要用途限制若只修饰后一种容量，则非规定用途的九座以上载客设计会被额外纳入 | 乘客数不含司机，两种句法比较，未解释实际车辆用途
theorem busScope (n s : Nat) (u : Prop) :
    ((8 < n ∨ (2 < s ∧ u)) ∧ ¬bus n s u) ↔ 8 < n ∧ ¬u := by
  unfold bus
  grind
def campBreach (run : Nat) (urgent ill : Prop) := run > 2 ∧ ¬ (urgent ∨ ill)
--% m302-60 | 302 CMR 12.08(33) | 两段各两夜若有间隔不会触发连续夜禁令，同样四夜连住则触发，疾病可解除这一触发 | 指定野外营地或庇护所，仅此禁令，分段间确有空夜
theorem stayBreak :
    ¬campBreach (max 2 2) False False ∧ campBreach 4 False False ∧
    ¬campBreach 4 False True := by simp [campBreach]
--% m302-60 | 302 CMR 12.08(37) | 离场前才开始计时且在场不足30分钟者，无法满足在场内生火后熄灭至离场的最小间隔 | 按分钟，指定日用区或营地，自行生火后完全熄灭
theorem shortVisit (entry fire out leave : Nat) (a : entry ≤ fire) (b : fire ≤ out)
    (c : leave < entry+30) : ¬out+30 ≤ leave := by omega
def silentGrant (complete today : Nat) := complete + 90 < today
--% m302-61 | 302 CMR 14.04(3)(b) | 无行动时从首件误算视同批准会提前开放一段，长度正好等于补齐材料的延迟 | 假定两次递交、90日届满后判断，不推广到上诉或发证时点
theorem silenceWindow (first lag today : Nat) :
    (silentGrant first today ∧ ¬silentGrant (first+lag) today) ↔
      first+90 < today ∧ today ≤ first+90+lag := by
  unfold silentGrant
  omega
def timelyForest (delivery post : Nat) (hasPost : Prop) :=
  delivery ≤ 17*60 ∨ (hasPost ∧ post ≤ 24*60-1)
--% m302-62 | 302 CMR 15.05(1) | 六月三十日17时后送达仍可因当日邮戳及时，若仅收件时间则误拒 | 完整申请，以该日零点起算分钟，非负邮戳时刻且邮戳为独立通道
theorem timelyPost (delivery post : Nat) (mailed : Prop) :
    (timelyForest delivery post mailed ∧ ¬delivery ≤ 1020) ↔
      mailed ∧ post ≤ 1439 ∧ delivery > 1020 := by
  unfold timelyForest
  by_cases h1 : mailed <;> simp [h1] <;> omega
def cutReview (volume : Nat) (pasture evidence : Prop) :=
  25000 < volume ∧ ¬ (pasture ∧ evidence)
--% m302-63 | 302 CMR 16.02(2)–(3)(d) | 同一地块单次商业砍伐中，仅在超过材积门槛且为开辟牧场时，一年内转用实证能改变该路径的结论 | 以板英尺计，限定只考虑牧场这一豁免，排除其他适用事由
theorem changedUse (v : Nat) (pasture : Prop) :
    (cutReview v pasture False ∧ ¬cutReview v pasture True) ↔
      v > 25000 ∧ pasture := by unfold cutReview; grind
def prequalify (amount : Nat) (excluded : Prop) := ¬excluded ∧ 50000 ≤ amount
--% m302-64 | 302 CMR 17.02(1) | 两项各不足五万但合为一项工作时，新增预审要求取决于第二项填足缺口且不属建筑例外 | 总额按美元，既定单项工作，排除所列建筑工程，不主张应合并不同标的
theorem joinedWork (a b : Nat) (ha : a < 50000) (hb : b < 50000) (ex : Prop) :
    (prequalify (a+b) ex ∧ ¬prequalify a ex ∧ ¬prequalify b ex) ↔
      ¬ex ∧ 50000-a ≤ b := by
  unfold prequalify
  by_cases h1 : ex <;> simp [h1] <;> omega
def waiver (law hardship furthers necessary : Prop) :=
  ¬law ∧ hardship ∧ ¬furthers ∧ necessary
--% m302-65 | 302 CMR 18.08(1) | 即使确有困难且公共利益需要，若法定强制或严格执行推进法定目的仍不能走此豁免 | 法定特定要求与主管裁量区分，未含书面申请程序
theorem publicInterestLimit (law purpose : Prop) :
    ¬waiver law True purpose True ↔ law ∨ purpose := by
  unfold waiver
  grind
def heightRoute (old final : Nat) := 10*final ≤ max 500 (11*old)
--% m302-66 | 302 CMR 19.02 Small Wireless Facility (1)(c) | 既有结构从45增至50英尺，超百分之十仍合较高限值，改用双上限会拒绝 | 只测既有结构分支，未排除另两高度路径或推定整体资格
theorem alternativeCap : heightRoute 45 50 ∧ ¬10*50 ≤ 11*45 := by unfold heightRoute; decide
--% m302-66 | 302 CMR 19.02 Small Wireless Facility (1)(c) | 既有结构的相对上限第一次严格高于50英尺的位置在原高46整英尺 | 整数英尺网格，仅比较上限，不推定可按整英尺增高
theorem capSwitch (old : Nat) : max 500 (11*old) > 500 ↔ 46 ≤ old := by omega

end MA.Parks32
#print axioms MA.Parks32.noticeGap
#print axioms MA.Parks32.commonNotice
#print axioms MA.Parks32.independentTriggers
#print axioms MA.Parks32.busScope
#print axioms MA.Parks32.stayBreak
#print axioms MA.Parks32.shortVisit
#print axioms MA.Parks32.silenceWindow
#print axioms MA.Parks32.timelyPost
#print axioms MA.Parks32.changedUse
#print axioms MA.Parks32.joinedWork
#print axioms MA.Parks32.publicInterestLimit
#print axioms MA.Parks32.alternativeCap
#print axioms MA.Parks32.capSwitch
