import Std
namespace MA.Filings32

def adoptDay (planFiled insurerNotice actualStart : Nat) :=
  planFiled + 60 ≤ actualStart ∧ insurerNotice + 14 ≤ actualStart
-- https://www.mass.gov/doc/211-cmr-12300-direct-payment-of-motor-vehicle-collision-and-comprehensive-coverage-claims-and-referral-repair-shop-programs/download
--% m211-106 | 211 CMR 123.04(2) | 行业方案在提交60日后生效时，保险人最迟在提交后第46日备案采纳意向才能按生效日实施 | 已核准方案，比较两种文件日期，意向备案不早于提交，未含听证
theorem effective (filed notice : Nat) :
    adoptDay filed notice (filed+60) ↔ notice ≤ filed+46 := by unfold adoptDay;omega

def creditTime (letter statement finalDoc : Nat) :=
  letter≤statement ∧ letter≤finalDoc ∧ finalDoc≤letter+90
-- https://www.mass.gov/doc/211-cmr-12900-life-and-health-reinsurance-agreements/download
--% m211-107 | 211 CMR 129.03(1)–(2) | 约束性意向书在报表基准日前已签时，从基准日重算90日会多放宽两日之间的间隔 | 双方妥签，正式文本在基准日或之后；仅考察外限，仍须合理时间
theorem backdating (l s f : Nat) (a : l≤s) (b : s≤f) :
    (f≤s+90 ∧ ¬creditTime l s f) ↔ l+90<f ∧ f-(l+90)≤s-l := by
  unfold creditTime;omega

def creditGate (surplus : Nat) (alternative revoked suspendedAtCession : Bool) :=
  (decide (surplus≥20000000) || alternative) && !revoked && !suspendedAtCession
-- https://www.mass.gov/doc/credit-for-reinsurance/download
--% m211-108 | 211 CMR 130.04 | 低于两千万美元时，特别批准仅在未撤销且分出当时无暂停的情形改变本项结果 | 已满足其他条件，仅本条抵免路径；替代批准含能力和资格认定，金额整美元
theorem accreditation (s : Nat) (h : s<20000000) (r c : Bool) :
    creditGate s true r c ≠ creditGate s false r c ↔ ¬r ∧ ¬c := by
  cases r <;> cases c <;> simp [creditGate,show ¬s≥20000000 by omega]

def ownershipStart (title insurance : Nat) := max title insurance
-- https://www.mass.gov/doc/211-cmr-13100-requirements-applicable-to-insurance-on-liability-for-injury-from-exposure-to/download
--% m211-109 | 211 CMR 131.06 | 符合条件的新业主后购责任险形成的无本项保障区间恰为取得产权起至保单生效前 | 真实交易，90日内合规及其他条件齐备，限保险人选择承保的保单、受保障损害且未到期，非认定给付
theorem laterInsurance (title policy loss : Nat) (h : title≤loss) :
    loss<ownershipStart title policy ↔ title<policy ∧ loss<policy := by
  unfold ownershipStart;omega

def qualification (adverse reinstated missed : Bool) := (!adverse || reinstated) && !missed
-- https://www.mass.gov/doc/211-cmr-13200-actuarial-opinion-and-memorandum-regulation/download
--% m211-110 | 211 CMR 132.05(2)(d)–(e) | 主管恢复资格改变结论恰在已有不利认定且没有漏报外州类似措施时 | 精算师其余资格已具备，不利认定含通知听证及各项适用回看期
theorem restored (a b : Bool) :
    qualification a true b ≠ qualification a false b ↔ a ∧ ¬b := by
  cases a <;> cases b <;> decide

def appraisalFloor (low high l h : Nat) := low≤4*l ∧ 3*high≤4*h
def gap (cents : Nat) := ¬(cents<400000 ∨ cents>400000)
-- https://www.mass.gov/doc/211-cmr-13300-standards-for-the-repair-of-damaged-motor-vehicles/download
--% m211-111 | 211 CMR 133.07 | 恰4000美元不落两个明列档；每档各五辆时分档取整至少需六次，合并原比例仅五次 | 三类列举车损，低档25%高档75%，未推断等额车免于其他检查，金额美分
theorem fleet (n l h : Nat) :
    (gap n ↔ n=400000) ∧ (appraisalFloor 5 5 l h → l+h≥6) ∧
    appraisalFloor 5 5 2 4 ∧ 5+3*5=4*5 := by
  unfold gap appraisalFloor;omega

def accountable (recent : Bool) (fault payment : Nat) :=
  fault>50 ∧ payment > (if recent then 1000 else 500)
-- https://www.mass.gov/doc/safe-driver-insurance-and-merit-rating-plans/download
--% m211-112 | 211 CMR 134.02 At-fault Accident | 2015年7月1日分界两侧的责任事故定义仅在过错过半且赔付大于500不超1000时分流 | 整美元，排除免赔额，责任比例整数，适用车辆，非直接加费认定
theorem accident (f p : Nat) :
    accountable false f p ∧ ¬accountable true f p ↔ f>50 ∧ 500<p ∧ p≤1000 := by
  simp [accountable];omega

def exposure (count fine : Nat) := 1000*count≤fine ∧ fine≤5000*count
-- https://www.mass.gov/doc/211-135pdf/download
--% m211-113 | 211 CMR 135.07(1)–(2) | 两主体各一项时两笔合计须在两千至一万之间，而单一金额五千可同时落入一笔与两笔总额范围，不能倒推笔数 | 已分别认定的列举主体违法并按项处罚，美元，另有不公平行为定性
theorem incidents (x y : Nat) (a : exposure 1 x) (b : exposure 1 y) :
    exposure 2 (x+y) ∧ exposure 1 5000 ∧ exposure 2 5000 := by unfold exposure at *;omega

def preparation (direct publication filing hearing : Nat) :=
  direct+30≤hearing ∧ publication+30≤hearing ∧ filing+30≤hearing
-- https://www.mass.gov/doc/211-cmr-14000-procedures-concerning-the-merger-or-consolidation-of-insurance-companies/download
--% m211-114 | 211 CMR 140.09(3),(5), 140.10(1) | 听证会三项倒排要求共同给出的最早日期为最迟完成事项加30日，提前登报不能抵另一项迟延 | 境内公司合并，指定通知对象及媒体符合规定，主管要求更早时另计
theorem latest (d p f h : Nat) : preparation d p f h ↔ max d (max p f)+30≤h := by
  unfold preparation;omega

def bankMail (elapsed excluded : Nat) := elapsed-excluded≤3
-- https://www.mass.gov/doc/211-cmr-14200-insurance-sales-by-banks-and-credit-unions/download
--% m211-115 | 211 CMR 142.05(7)(a)–(d) | 周四电话申请、周五首工作日时，周六计入周日排除，周一是邮寄第三日，周二迟延 | 无其他法定节假日，从首工作日起包含计日，限邮寄书面披露，不套用邮寄申请的口头例外
theorem saturday : bankMail 4 1 ∧ ¬bankMail 5 1 ∧ bankMail 5 2 := by unfold bankMail;omega

def writtenDue (other : Nat) := min 10 other
-- https://www.mass.gov/doc/211-cmr-14300-credit-insurance-disclosure-requirements/download
--% m211-116 | 211 CMR 143.02(2)(b) | 若统一允许十日内补书面披露，会违规放行恰在其他材料先送且补披露更晚的情形 | 放贷后非直邮广告的信用寿险或信用意外健康险要约，口头先行，日历日
theorem earlier (other sent : Nat) (h : sent≤10) :
    writtenDue other<sent ↔ other<10 ∧ other<sent := by unfold writtenDue;omega

-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section2B
-- Clause (a) selects the text, not a number. Do not coerce an unresolved term to zero.
def literalSum (selectionValue : Option Nat) (wordTerm : Nat) :=
  selectionValue.map (fun n => n + wordTerm)
def readable100 (syllables : Nat) : Prop := 50000 + 20300 + 846*syllables ≤ 206835
-- https://www.mass.gov/doc/211-cmr-14300-credit-insurance-disclosure-requirements/download
--% m211-116 | 211 CMR 143.03(1)(a),(2)(a)–(d) | 明文字母交叉引用缺失首个数值；按所引成文法两项读法，100词5句的50分门槛恰在161与162音节之间 | 对照175章2B的测量法，千分单位，不舍入，整份文本，未决定勘误或其他适用门槛
theorem readability (syllables : Nat) :
    literalSum none 20300 = none ∧
    (readable100 syllables ↔ syllables≤161) ∧
    readable100 161 ∧ ¬readable100 162 := by
  refine ⟨rfl,?_⟩
  unfold readable100
  omega

def sampleAllowed (words gap : Nat) := 10000<words ∧ 20≤gap
-- https://www.mass.gov/doc/211-cmr-14300-credit-insurance-disclosure-requirements/download
--% m211-116 | 211 CMR 143.03(2)(a) | 恰一万词仍须整份分析；多一词也须样本间至少隔二十印刷行才能走抽样路线 | 每页两份各二百词样本已具备，只判抽样选择权，非强制抽样
theorem sample (gap : Nat) : ¬sampleAllowed 10000 gap ∧
    (sampleAllowed 10001 gap ↔ gap≥20) := by unfold sampleAllowed;omega

end MA.Filings32
#print axioms MA.Filings32.effective
#print axioms MA.Filings32.backdating
#print axioms MA.Filings32.accreditation
#print axioms MA.Filings32.laterInsurance
#print axioms MA.Filings32.restored
#print axioms MA.Filings32.fleet
#print axioms MA.Filings32.accident
#print axioms MA.Filings32.incidents
#print axioms MA.Filings32.latest
#print axioms MA.Filings32.saturday
#print axioms MA.Filings32.earlier
#print axioms MA.Filings32.readability
#print axioms MA.Filings32.sample
