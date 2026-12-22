import Std
namespace MA.Board33
-- https://www.mass.gov/regulations/840-CMR-100-protection-of-interests-of-retirement-system-members-and-their-beneficiaries
-- https://www.mass.gov/regulations/840-CMR-400-financial-operationsstandard-method-of-accounting
-- https://www.mass.gov/regulations/840-CMR-500-records-and-reports
-- https://www.mass.gov/regulations/840-CMR-600-standard-rules-for-disclosure-of-information
-- https://www.mass.gov/regulations/840-CMR-700-standard-rules-for-elections
-- https://www.mass.gov/regulations/840-CMR-1200-service-between-age-65
-- https://www.mass.gov/regulations/840-CMR-1400-applicability-of-commissioners-rules-supplementary-rules-other-rules-of-retirement-boards

def coExposure (loss participated enabled knew tried : Prop) :=
  loss ∧ (participated ∨ enabled ∨ (knew ∧ ¬tried))
--% m840-53 | 840 CMR 1.02 | 补救努力改变共同受托人个人损失责任风险，恰在知情、有因果损失且无另两条路径时 | 参与含明知参与或掩盖，促成要求自身违反义务，限列举风险不判责任成立
theorem remedialEffort (loss part enabled knew : Prop) :
    (coExposure loss part enabled knew False ∧ ¬coExposure loss part enabled knew True) ↔
      loss ∧ knew ∧ ¬part ∧ ¬enabled := by
  unfold coExposure
  grind
--% m840-53 | 840 CMR 1.04 | 豁免条件修饰两种投资安排还是只修饰委托管理，分歧恰在选择保留合规、参与PRIT且未获豁免 | 只比较对管理人或PRIM行为免责的句法作用域，不推本人免责
theorem delegatedScope (exempt delegate prit care : Prop) :
    ((((exempt ∧ delegate) ∨ prit) ∧ care) ∧ ¬(exempt ∧ (delegate ∨ prit) ∧ care)) ↔
    care ∧ prit ∧ ¬exempt := by grind
def ordinaryApproval (consistent cause inconvenient heard : Prop) :=
  (consistent ∨ cause) ∧ inconvenient ∧ heard
--% m840-66 | 840 CMR 14.02 | 有正当豁免理由时，仍缺有合理通知的公听或修订不便任一项即不满足通常审批条件 | 非充分批准承诺，未覆盖委员会另定生效时间
theorem causeNotEnough (consistent inconvenient heard : Prop) :
    ¬ordinaryApproval consistent True inconvenient heard ↔ ¬inconvenient ∨ ¬heard := by
  unfold ordinaryApproval
  grind
def ordinaryMandate (ageQualification listed negativeFinding : Prop) :=
  ageQualification ∨ (listed ∧ ¬negativeFinding)
--% m840-64 | 840 CMR 12.01 | 排除互相矛盾的行政认定后，把否定认定例外放宽至全部职业也不会改变年龄限制结论 | 只判65岁后继续服务，网页通知提前量120没有显示单位，未推算日数
theorem occupationScope (qualified listed neg : Prop) (h : ¬(qualified ∧ neg)) :
    ordinaryMandate qualified listed neg ↔ (qualified ∨ listed) ∧ ¬neg := by
  unfold ordinaryMandate
  grind
--% m840-64 | 840 CMR 12.01 | 未列名的职位若有肯定认定仍被限制，列名的警察可因明示否定认定退出此支 | 只测列举和两种行政认定的逻辑关系
theorem differentFindings :
    ordinaryMandate True False False ∧ ¬ordinaryMandate False True True := by
  simp [ordinaryMandate]
def caseTiming (notice : Nat) := 90 ≤ notice
--% m840-59 | 840 CMR 7.03 | 通知至少提前90日且也在选举前90日内，按闭区间读法只剩恰90日 | 限7.01适用选举，无例外请求时比较时间表达，未裁定within是最后窗口还是最晚期限
theorem windowReading (notice : Nat) :
    (caseTiming notice ∧ notice ≤ 90) ↔ notice = 90 := by
  unfold caseTiming
  omega
--% m840-59 | 840 CMR 7.03 | 电子通知若恰在最晚取得批准时同日发出，会满足至少九十日却落在闭区间窗口之外 | 限7.01适用选举，假定已获PERAC批准并随送副本，按距投票日天数，不断言须申请例外
theorem electronicDay : caseTiming 120 ∧ ¬120 ≤ 90 ∧ 120 - 90 = 30 := by
  unfold caseTiming
  decide
--% m840-59 | 840 CMR 7.04 | 有二十名签署者还不够，当中非合格签名超过总数减二十时失效 | 每人一签，含地址且按期，签名已核合格性
theorem supportLoss (total invalid : Nat) (h : total ≥ 20) :
    total - invalid < 20 ↔ invalid > total-20 := by omega
def requestValid (lead : Nat) (written reasons duration : Prop) :=
  0 < lead ∧ written ∧ reasons ∧ duration
--% m840-57 | 840 CMR 5.03 | 即使材料齐全，五月一日提交年报可以及时，同日才申请延期却不满足事前条件 | lead为截止前余日，未批准延期，标准规则，非年度报表一律自动延长到六月
theorem mayFirst (daysBefore : Nat) :
    (0 ≤ daysBefore ∧ ¬requestValid daysBefore True True True) ↔ daysBefore = 0 := by
  simp [requestValid]
--% m840-57 | 840 CMR 5.03 | 已发出撤销投资豁免书面通知时，若将第十四天视为同时可请求听证和可撤销，两个时间集合仅该日重合 | 明确假设两端都含，未断言可无视听证或立即撤销
theorem hearingEndpoint (day : Nat) : (day ≤ 14 ∧ 14 ≤ day) ↔ day = 14 := by omega
def booksDue (month : Nat) :=
  if month ≤ 6 then 5 + (month - 1)/2 else if month ≤ 11 then month+1 else 15
--% m840-56 | 840 CMR 4.03 | 普通月账等到下一个月末提交恰好踩线的月份为六月到十一月 | 用延展月份表示截止月，十二月表中三月按次年，排除州和教师系统
theorem monthlyCutoff (m : Nat) (h : 1 ≤ m ∧ m ≤ 12) :
    booksDue m = m+1 ↔ 6 ≤ m ∧ m ≤ 11 := by
  unfold booksDue
  split <;> try split
  all_goals omega
--% m840-56 | 840 CMR 4.03 | 统一延到第二个月末会迟交恰六月至十一月账簿，十二月仍来得及 | 按次年三月截止推算，排除州和教师系统，仅判月末
theorem twoMonths (m : Nat) (h : 1 ≤ m ∧ m ≤ 12) :
    m+2 > booksDue m ↔ 6 ≤ m ∧ m ≤ 11 := by
  unfold booksDue
  split <;> try split
  all_goals omega
--% m840-58 | 840 CMR 6.11 | 误将最初十个工作日叠加到延长期上限，会把机关上限错算成市镇上限 | 无法按十日提供资料时，计自收到请求，仍受合理性要求
theorem produceLater (d : Nat) :
    (d ≤ 10+15 ∧ ¬d ≤ 15) ↔ 16 ≤ d ∧ d ≤ 25 := by omega
def mayDemandWritten (doubt delayOnly : Prop) := doubt ∧ ¬delayOnly
--% m840-58 | 840 CMR 6.11 | 同时存在实质疑问且拖延为唯一目的的假设下，仅测疑问会多放行书面要求 | 只测必要条件，非有疑问必要求书面
theorem requestPurpose (doubt delayOnly : Prop) :
    (doubt ∧ ¬mayDemandWritten doubt delayOnly) ↔ doubt ∧ delayOnly := by
  unfold mayDemandWritten
  grind

end MA.Board33
#print axioms MA.Board33.remedialEffort
#print axioms MA.Board33.delegatedScope
#print axioms MA.Board33.causeNotEnough
#print axioms MA.Board33.occupationScope
#print axioms MA.Board33.differentFindings
#print axioms MA.Board33.windowReading
#print axioms MA.Board33.electronicDay
#print axioms MA.Board33.supportLoss
#print axioms MA.Board33.mayFirst
#print axioms MA.Board33.hearingEndpoint
#print axioms MA.Board33.monthlyCutoff
#print axioms MA.Board33.twoMonths
#print axioms MA.Board33.produceLater
#print axioms MA.Board33.requestPurpose
