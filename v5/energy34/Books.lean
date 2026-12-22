import Std
namespace MA.Books34

def initialA (a b c : Nat) := a+b+c ≥ 3000000
def changeToB (a b c : Nat) := a < 1000000 ∧ b < 1000000 ∧ c < 1000000
-- https://www.mass.gov/files/220_cmr_50.00.pdf
--% m220-76 | 220 CMR 50.00 General Instructions 5 | 同三年数据，初次按均值归B而原A不转B，恰在总额不足300万美元且至少一年达到100万美元 | 燃气营业收入，连续完整三年，排除自选高一档会计体系，不推定B转A的界限
theorem classification (a b c : Nat) :
    (¬initialA a b c ∧ ¬changeToB a b c) ↔
    a+b+c < 3000000 ∧ (a ≥ 1000000 ∨ b ≥ 1000000 ∨ c ≥ 1000000) := by
  unfold initialA changeToB; omega

inductive Account | gain4116 | loss4117 | gain4211 | loss4212 | noDifference deriving DecidableEq
def land (ever : Bool) (price fees book : Nat) :=
  if price = fees+book then Account.noDifference
  else if fees+book < price then
    if ever then Account.gain4116 else Account.gain4211
  else if ever then Account.loss4117 else Account.loss4212
-- https://www.mass.gov/files/220_cmr_51.00.pdf
--% m220-77 | 220 CMR 51.03(3)(b)2 | 土地总售价超过账面值却净亏时，曾入在役或在建账户走411.7，从未入过走421.2；平价不产生差额 | 电力土地及权利，费用含佣金，限规定一般记账路径
theorem netLoss (sale expenses value : Nat) (h : sale > value) :
    (land true sale expenses value = .loss4117 ∧
     land false sale expenses value = .loss4212) ↔ expenses > sale-value := by
  by_cases z : sale = expenses + value <;> by_cases p : expenses + value < sale <;>
    simp [land,z,p] <;> omega

def interest208 (covered assured issued assumed : Bool) :=
  covered && assured && !(issued || assumed)
-- https://www.mass.gov/files/220_cmr_52.00.pdf
--% m220-78 | 220 CMR 52.00 账户208 Notes A–B | 即使股息收取已有合理保证，发行人并非本公司也仍可能因本公司承担该证券而不得列入208 | 水公司，已宣告且持有股票，其他范围已满足；沿用1923年起文本
theorem assumption (assumed : Bool) :
    ¬interest208 true true false assumed ↔ assumed := by cases assumed <;> decide

def followUp (offer rejected petition : Nat) :=
  offer ≤ 30 ∧ rejected ≤ petition ∧ petition ≤ rejected + 10
-- https://www.mass.gov/doc/220-cmr-6900-12-11-20/download
--% m220-79 | 220 CMR 69.04(1)–(2) | 和解提议按时被拒后，仍可在初始30日之外请求非正式会议，当且仅当拒绝通知收到日在第20日之后 | 以收到拟违规通知为零点，提议已合规，整数日，无其他延期，时间轴无假日修正
theorem secondClock (offer rejection : Nat) (timely : offer ≤ 30) :
    (∃ day, 30 < day ∧ followUp offer rejection day) ↔ 20 < rejection := by
  constructor
  · rintro ⟨d,h,k⟩; unfold followUp at k; omega
  · intro h; exact ⟨rejection+10,by omega,timely,by omega,Nat.le_refl _⟩

def certException (written accepted integrity name title : Bool) :=
  (written || accepted) && integrity && (name || title)
-- https://www.mass.gov/files/220_cmr_75.00_0.pdf
--% m220-80 | 220 CMR 75.03(5)(a)2 | 官方永久电脑输出记录没有另制书面程序也没有具名时，仍可因所循通行业务惯例保障完整性并标责任人职称而免特定认证 | 初始记录，惯例须覆盖数据验证及依规生成确认，未免除保存义务
theorem titleAlone (practice integrity title : Bool) :
    certException false practice integrity false title ↔ practice ∧ integrity ∧ title := by
  simp [certException,and_assoc]

def noticeNeeded (independent approved claim proof : Bool) :=
  !(independent || (approved && claim && proof))
-- https://www.mass.gov/files/220_cmr_77.00_6_17_16_0.pdf
--% m220-81 | 220 CMR 77.00(1)–(2) | 合格投票信托凭证虽获发行批准，如无独立例外，未提交豁免主张或缺满意证明仍须报售前意向 | 持有公共服务事业证券之合格信托，批准机关权限已核，区分豁免申报与出售意向申报
theorem notice (claim proof : Bool) :
    noticeNeeded false true claim proof ↔ ¬claim ∨ ¬proof := by
  cases claim <;> cases proof <;> decide

def allocated (credit a b : Nat) := 2*a=b ∧ a+b=credit
-- https://www.mass.gov/files/220_cmr_78.00_0.pdf
--% m220-82 | 220 CMR 78.00 Sectional Accounting Procedures | 产生抵免的两部门投资比1比2时，若直接按比例分到分，只有总抵免额为三的倍数才可精确分配 | 1963命令援引的暂行法，假设直接分配可行且无豁免，按美分，原文未给取整法
theorem wholeCents (credit : Nat) :
    (∃ a b, allocated credit a b) ↔ credit % 3 = 0 := by
  constructor
  · rintro ⟨a,b,h,k⟩; omega
  · intro h; exact ⟨credit/3,2*(credit/3),rfl,by omega⟩

def gasPacket (annual share other condensed : Bool) := annual && share && other && condensed
def electricPacket (annual share other condensed ferc cpa : Bool) :=
  gasPacket annual share other condensed && ferc && cpa
-- https://www.mass.gov/files/220_cmr_79.00_6_17_16_0.pdf
--% m220-83 | 220 CMR 79.00,79.01,79.04 | 同备年报、股东报告、定期补报及简报，电力附件仍比燃气多FERC表和会计师认证，缺任一即有差异 | 2016年版普通公司，假定纸本电子本俱全，不是市政照明厂或修订情形
theorem additional (form cert : Bool) :
    (gasPacket true true true true ∧ ¬electricPacket true true true true form cert) ↔
    (¬form ∨ ¬cert) := by cases form <;> cases cert <;> decide

end MA.Books34
#print axioms MA.Books34.classification
#print axioms MA.Books34.netLoss
#print axioms MA.Books34.assumption
#print axioms MA.Books34.secondClock
#print axioms MA.Books34.titleAlone
#print axioms MA.Books34.notice
#print axioms MA.Books34.wholeCents
#print axioms MA.Books34.additional
