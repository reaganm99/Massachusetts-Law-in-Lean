import Std
namespace MA.Coverage32

def limitation (priorMonths postMonths : Nat) (labeledSeparate : Bool) :=
  priorMonths≤6 ∧ postMonths≤6 ∧ labeledSeparate
-- https://www.mass.gov/doc/211-cmr-14600-specified-disease-insurance/download
--% m211-118 | 211 CMR 146.05(5) | 把前后窗口合并成十二个月总长会在任一侧超过六月时误判，即使限制已分段标明 | 个人特病险，既往诊治及生效后限制按整月且六个月端点计入，诊治人合格，仅所列条件
theorem windows (x y : Nat) (h : x+y≤12) :
    (¬limitation x y true ↔ (6<x ∧ y<6) ∨ (6<y ∧ x<6)) ∧ ¬limitation 5 6 false := by
  unfold limitation
  grind

def customerException (initial peak : Nat) (informed : Bool) :=
  initial<100 ∧ informed ∧ peak<100
-- https://www.mass.gov/doc/211-cmr-148-registration-and-reporting-requirements-for-third-party-administrators-0/download
--% m211-119 | 211 CMR 148.03(1), 148.04(1) | 通知后曾达100又降至99时，只看当下会误把原账户豁免视为持续，其他账户可独立合格 | 12月31日本州居民成员口径，按时告知人数，按持续低于读法，不判断重新申请，不豁免登记
theorem persistence (peak : Nat) (h : peak≥100) :
    ¬customerException 99 peak true ∧ customerException 99 99 true ∧
    ¬customerException 99 99 false := by unfold customerException;grind

def months (december earlier : Nat) := december+11*earlier
-- https://www.mass.gov/doc/211-cmr-149-annual-comprehensive-financial-statements/download
--% m211-120 | 211 CMR 149.05(1)(b)–(c),(2) | 相同年底订户数不能替代全年人月及平均数，前十一月每月多一名就差十一人月 | 自保客户至少一组，前十一月月人数固定，无法提供应详细说明，未判断豁免或罚款
theorem snapshot (dec earlier : Nat) :
    months dec (earlier+1)=months dec earlier+11 ∧
    months dec (earlier+1)≠months dec earlier := by unfold months;omega

def inclusiveLoss (n surplus : Nat) := surplus<2*n
def excludingGains (n surplus : Nat) := surplus<5*n
-- https://www.mass.gov/doc/211-cmr-15000-standards-and-commissioners-authority-for-placing-companies-deemed-to-be-in/download
--% m211-121 | 211 CMR 150.03(7)–(8) | 两口径亏损相同且无资本利得时，低门槛单独触发恰在超额盈余的20%以上至50%含 | 同一不超12月期间，假定两数值相等，分母为超过法定最低的剩余盈余，仅可考虑因素
theorem indicators (loss surplus : Nat) :
    excludingGains loss surplus ∧ ¬inclusiveLoss loss surplus ↔
      2*loss≤surplus ∧ surplus<5*loss := by
  unfold excludingGains inclusiveLoss;omega

def simultaneous (running departing entering : Nat) := running-departing+entering≤6
-- https://www.mass.gov/doc/211-cmr-151-certified-group-purchasing-cooperatives-0/download
--% m211-123 | 211 CMR 151.07(2)–(3) | 已有六家同时运营时，只有先退出的数量不低于新加入数才守住同时上限，年度先后运营可超过六家 | 认证均独立有效，按同一时点先退后进，未认定有权自动接替或取得认证
theorem replacement (retire openNew : Nat) (h : retire≤6) :
    simultaneous 6 retire openNew ↔ openNew≤retire := by
  unfold simultaneous;omega

def notices (first last submission : Nat) :=
  first+60≤submission ∧ last+60≤submission
-- https://www.mass.gov/doc/211-cmr-152-health-benefit-plans-using-limited-regional-or-tiered-provider-networks-0/download
--% m211-124 | 211 CMR 152.03(1) | 两家提供者先后获退出权通知时，按最早日期等待60日会在第二家仍未届满时报早 | 新有限或区域网络方案，恰两家，向主管提交日为基准，登记系统及材料更新另计
theorem providers (first last filing : Nat) (h : first≤last) :
    notices first last filing ↔ last+60≤filing := by unfold notices;omega

def patientLevel (outside : Bool) (tiers : Nat) := if outside then 1 else tiers-1
-- https://www.mass.gov/doc/211-cmr-153-continuity-of-care-access-to-comprehensive-cancer-centers-pediatric-hospitals-and-0/download
--% m211-125 | 211 CMR 153.04(1)–(3) | 连续治疗的网外情形适用最低档，最高费用档内提供者适用次高档，两者仅在两档方案时数值档位一致 | 雇主选择、严重疾病困难、入保前治疗、指定机构、无网内替代及必要性均满足，档序从低到高；不涉及截至2013年过渡规则
theorem tiers (n : Nat) (h : 2≤n) :
    (patientLevel true n=patientLevel false n ↔ n=2) ∧
      patientLevel true n ≤ patientLevel false n := by
  simp [patientLevel];omega

def civilCeiling (heard violation : Bool) (amount : Nat) :=
  heard ∧ violation ∧ amount≤10000
-- https://www.mass.gov/doc/enforcement-of-mental-health-parity/download
--% m211-126 | 211 CMR 154.05 | 两笔罚款合计不超两万仍可能一笔越限，另须听证后认定，不能由合计数推处罚许可 | 精神健康平等规则仅审民罚每项额度，非2012年认证分支，处罚属裁量
theorem unequalSanctions :
    10001+9999=20000 ∧ ¬civilCeiling true true 10001 ∧ civilCeiling true true 9999 ∧
      ¬civilCeiling false true 9999 := by unfold civilCeiling;decide

def timelyRenewal (expirationYear filedYear month : Nat) :=
  filedYear+1<expirationYear ∨ (filedYear+1=expirationYear ∧ month≤8)
-- https://www.mass.gov/doc/risk-bearing-provider-organizations/download
--% m211-127 | 211 CMR 155.04(1)(b)–(2) | 按次年二月末到期倒推，当前年九月至十二月虽未届满却已过续期申请截止 | 既有风险证书豁免，适用组织、材料形式合格，八月含末日，按时不保证获准
theorem waiver (yr m : Nat) (h : m≤12) :
    ¬timelyRenewal (yr+1) yr m ↔ 9≤m ∧ m≤12 := by unfold timelyRenewal;omega

def quality (base outside extra evidence admin marketing affiliate : Bool) :=
  base && (!outside || (!extra && evidence)) && !admin && !marketing && !affiliate
-- https://www.mass.gov/doc/dental-insurance/download
--% m211-128 | 211 CMR 156.03 Qualified Quality Improvement Activity | 把非会员也纳入项目仅在新增成本或缺乏指定依据时改变此项资格，前提是原项目合格且无列举排除 | 非会员扩展分支，依据指符合引文要求的支持证据，营销指显示承保人名称，支付含间接关联方，不涉分组或退款
theorem qualityExtension (a b c d e f : Bool) :
    quality a false b c d e f ≠ quality a true b c d e f ↔
    a ∧ ¬d ∧ ¬e ∧ ¬f ∧ (b ∨ ¬c) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

def complaint (internal adverse satisfiedByThird : Bool) :=
  !internal || adverse || !satisfiedByThird
-- https://www.mass.gov/doc/licensing-and-regulation-of-pharmacy-benefit-managers-pbms/download
--% m211-129 | 211 CMR 157.02 Complaint | 即使三工作日内满意解决，若无内部询问程序或涉及不利决定，仍归入投诉 | 被覆盖人或代理向承保人或PBM作出的询问，仅分类，未推断救济
theorem prompt (a b : Bool) :
    complaint a b true ↔ ¬a ∨ b := by cases a <;> cases b <;> decide

end MA.Coverage32
#print axioms MA.Coverage32.windows
#print axioms MA.Coverage32.persistence
#print axioms MA.Coverage32.snapshot
#print axioms MA.Coverage32.indicators
#print axioms MA.Coverage32.replacement
#print axioms MA.Coverage32.providers
#print axioms MA.Coverage32.tiers
#print axioms MA.Coverage32.unequalSanctions
#print axioms MA.Coverage32.waiver
#print axioms MA.Coverage32.qualityExtension
#print axioms MA.Coverage32.prompt
