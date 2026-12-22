import Std
namespace MA.Motor32

def delayReport (d : Nat) := 60 < d
def forfeits (d : Nat) := 90 < d
-- https://www.mass.gov/doc/211-cmr-6700-workers-compensation-self-insurance-groups/download
--% m211-89 | 211 CMR 67.05 | 未及时开业须说明而尚未越丧失批准期限的开业日恰为第61至90日 | 批准日起算，按批准组织形式开业，另行生效通知不改变此处起点
theorem launch (d : Nat) : delayReport d ∧ ¬forfeits d ↔ 61≤d ∧ d≤90 := by
  unfold delayReport forfeits;omega

def supplementOne (turned65 firstQualified : Nat) :=
  turned65 < 2020 ∨ firstQualified < 2020
-- https://www.mass.gov/doc/211-cmr-7100-promulgated-2019/download
--% m211-90 | 211 CMR 71.03 Eligible Person | 2020年起的补充一号产品若仅按满65年份筛选，恰会漏掉2020年前已因列举原因取得资格而较晚满65者 | 已具A和B资格且参加B，首次取得资格限所列原因；不处理单因终末期肾病的承保例外及特别身份
theorem earlierEligibility (ageYear first : Nat) :
    supplementOne ageYear first ∧ ¬ageYear<2020 ↔ 2020≤ageYear ∧ first<2020 := by
  unfold supplementOne;omega

def presumption (lawful parked contrary : Bool) :=
  ((lawful && parked) || (!lawful && parked)) && !contrary
-- https://www.mass.gov/doc/211-cmr-division-of-insurance-211-cmr-7400-standards-of-fault-to-be-used-by-the-board-of-appeal-on-motor-vehicle-liability-policies-and-bonds-and-insurers-in-presuming-fault-when-making-at-fault-determinations/download
--% m211-91 | 211 CMR 74.04(01) | 对停放车辆的碰撞，停车违法本身不能消除过半过错推定，但审查中成立的相反证据可消除 | 私人乘用车，碰撞事实成立，仅该项推定，不确定最终责任
theorem parking (lawful parked contrary : Bool) :
    presumption lawful parked contrary = (parked && !contrary) := by
  cases lawful <;> simp [presumption]

def followup (submitted now : Nat) (ack communication : Bool) :=
  submitted+10≤now ∧ ¬ack ∧ ¬communication
-- https://www.mass.gov/doc/211-cmr-7500-reporting-the-theft-of-a-motor-vehicle/download
--% m211-92 | 211 CMR 75.05(1) | 资料充足后第2个工作日才报整车失窃，第10个工作日尚未届满跟进期，第12日届满；收到其他通信也阻却此触发 | 工作日结束时判断，无回执，通信指报告后十工作日内，非残值处置报告
theorem followClock (c : Bool) :
    ¬followup 2 10 false false ∧ (followup 2 12 false c ↔ ¬c) := by
  simp [followup]

def meritAllowed (age affected : Nat) := age≤6 ∧ affected≤5
-- https://www.mass.gov/doc/211-cmr-7900-private-passenger-motor-vehicle-insurance-rates/download
--% m211-93 | 211 CMR 79.04(7) | 事件回看与影响保费时长是两个条件，用统一六年上限会额外放行恰六年影响的情形 | 私人乘用车，整年，单事件，纯时间限制不推出允许定价
theorem merit (a d : Nat) :
    (a≤6 ∧ d≤6 ∧ ¬meritAllowed a d) ↔ a≤6 ∧ d=6 := by
  unfold meritAllowed;omega

def timely (date : Nat) := date≤30
-- https://www.mass.gov/doc/procedures-for-the-appeal-of-insurer-at-fault-accident-determinations-and-the-conduct-of-hearings-on-insurer-at-fault-accident-determinations/download
--% m211-94 | 211 CMR 88.03(9)–(10) | 通知日后第30日邮戳与当日非工作时间手交的时效结果相反 | 第30日正常办公日，无延期，邮资地址表费合规，手交算次一工作日
theorem postmark (next : Nat) (h : 30<next) : timely 30 ∧ ¬timely next := by
  unfold timely;omega

def hearing (notice held : Nat) := notice+15≤held ∧ held≤30
-- https://www.mass.gov/doc/211-cmr-9000-legal-services-plans/download
--% m211-95 | 211 CMR 90.04 | 若将三十日理解为听证举行期限，则选择听证路径时最晚须在完整申报后第15日发书面通知 | 法律服务计划，按日历日，未把不完整申报14日提示算进完整申报时钟；保留仅审查限期读法
theorem hearingWindow (n : Nat) : (∃ h, hearing n h) ↔ n≤15 := by
  constructor
  · rintro ⟨h,k⟩
    unfold hearing at k
    omega
  · exact fun k => ⟨30,by unfold hearing;omega⟩

def mustDeviate (basisPoints actual baseline : Nat) (approved : Bool) :=
  basisPoints<100 ∧ 5*actual≤4*baseline ∧ ¬approved
-- https://www.mass.gov/doc/211-cmr-9100-motor-vehicle-insurance-rates/download
--% m211-96 | 211 CMR 91.04(5) | 趋势调整前费用恰为参照的80%时，份额少于百分之一且未获批准才触发本项偏离要求 | 外部费率采用场景，非私人乘用车，费用含佣金，基点计份额，批准含具体充分理由
theorem expenses (p a b : Nat) (ok : Bool) (h : 5*a=4*b) :
    mustDeviate p a b ok ↔ p<100 ∧ ¬ok := by simp [mustDeviate,h]

def paymentHold (received : Bool) := !received
def renewalInspection (lead : Nat) := lead<60
-- https://www.mass.gov/doc/211-cmr-9400-pre-insurance-inspection-of-private-passenger-motor-vehicles/download
--% m211-97 | 211 CMR 94.05(1)(a) | 新车证明材料续期前59日交付可消除尚未收到材料的付款障碍，却未满足免续期检查的60日要求 | 特许经销商未用新车，原保单期内未因缺件停保，已收完整材料，未判断赔案其他条件
theorem lateDocuments (lead : Nat) :
    (¬paymentHold true ∧ renewalInspection lead ↔ lead<60) ∧
    renewalInspection 59 ∧ ¬renewalInspection 60 := by
  simp [renewalInspection,paymentHold]

def historicYears (funds years : Nat) := if funds<5000000 then min 3 years else 0
-- https://www.mass.gov/doc/211-cmr-9500-variable-life-insurance/download
--% m211-98 | 211 CMR 95.02(2)(a) | 低于五百万且经营至少三年时正好触发三年额外报表，少于三年按实际期间 | 变额寿险授权、合计盈余资本整美元，零仅表示本项额外年度数，其他文件另查
theorem history (funds years : Nat) : historicYears funds years=3 ↔
    funds<5000000 ∧ years≥3 := by unfold historicYears;split <;> omega

def release (start : Nat) := start+60
-- https://www.mass.gov/doc/211-cmr-96-final/download
--% m211-99 | 211 CMR 96.08(1) | 若推荐与成交相隔若干月，从推荐日错算五年会等量提前结束保存期 | 已适用的年金交易，按周年月，记录须可提供，保险人代保管非强制
theorem retention (advice complete : Nat) (h : advice≤complete) :
    release complete - release advice = complete-advice := by unfold release;omega

def renewalGround (elapsed advance : Nat) (generalCut : Bool) :=
  elapsed≤90 ∧ (generalCut ∨ advance<30)
-- https://www.mass.gov/doc/211-cmr-9700-procedure-for-cancellation-and-non-renewal-of-motor-vehicle-policies/download
--% m211-100 | 211 CMR 97.03(1)(b) | 续保后第90日，若不存在法定整体缩减，提前29日交回完整申请与提前30日结果相反 | 非团体营销，仅审续保两理由，实际通知程序、其他取消理由另计
theorem cancellation (d : Nat) :
    (renewalGround 90 d false ↔ d≤29) ∧ ¬renewalGround 91 d true := by
  simp [renewalGround];omega

def paperDate (mail deliveredDuringHours : Bool) (receipt next : Nat) :=
  if mail || deliveredDuringHours then receipt else next
-- https://www.mass.gov/doc/211-cmr-10100-procedures-concerning-rate-filings-made-pursuant-to-mg-l-c-175c-and-the-conduct-of-hearings-on-such-filings/download
--% m211-101 | 211 CMR 101.03(3) | 以寄出代替收件会误判跨截止日邮件，收件当日与非工作时间手交的拟制提交日还可能不同 | 办公室实际收件时间给定，无主持人特别命令，截止日已调整
theorem receipt (sent due received : Nat) (a : sent≤due) (b : due<received) :
    sent≤due ∧ due < paperDate true true received received ∧
    paperDate false false due received = received := by
  simp [paperDate,a,b]

def fridayDue (period : Nat) := if period≤5 then period+2 else period
-- https://www.mass.gov/doc/211-cmr-11000-procedures-concerning-rate-filings-and-the-conduct-of-hearings-for-workers-compensation-insurance/download
--% m211-102 | 211 CMR 110.03(3)–(4) | 周五触发且无节假日时五日期限反而比六日期限晚一天，因为短期排除周末 | 只取5和6两种期间，次周工作日均开放、未获延长，周五记零
theorem shorterLater : fridayDue 5=7 ∧ fridayDue 6=6 ∧ fridayDue 5>fridayDue 6 := by decide

def clientLimit (receipt : Nat) := receipt+10
-- https://www.mass.gov/doc/211-cmr-11100-workers-compensation-insurance-requirements-applicable-to-employee-leasing/download
--% m211-103 | 211 CMR 111.06(1)–(2) | 收到取消通知后若重新从该日等待三十天补救期才告知客户将超期二十天 | 111.03保单，挂号认证邮件，补救期是另项前提，未认定由收到取消通知起算
theorem cure (r : Nat) : r+30-clientLimit r=20 := by unfold clientLimit;omega

def optionalRoute (d : Nat) (pool : Bool) := d=5000 ∨ (75000≤d ∧ ¬pool)
-- https://www.mass.gov/doc/211-cmr-115-requirements-applicable-to-workers-compensation-insurance-deductible-plans/download
--% m211-104 | 211 CMR 115.02, 115.03(1)(g)–(h) | 只在大额档，是否经保险池承保才改变所列可选免赔计划的金额路线 | 每案整数美元，限Optional定义及保险池限制，不涉及必须提供的其他档或核准要求
theorem pool (d : Nat) : optionalRoute d false ∧ ¬optionalRoute d true ↔ d≥75000 := by
  simp [optionalRoute];omega

end MA.Motor32
#print axioms MA.Motor32.launch
#print axioms MA.Motor32.earlierEligibility
#print axioms MA.Motor32.parking
#print axioms MA.Motor32.followClock
#print axioms MA.Motor32.merit
#print axioms MA.Motor32.postmark
#print axioms MA.Motor32.hearingWindow
#print axioms MA.Motor32.expenses
#print axioms MA.Motor32.lateDocuments
#print axioms MA.Motor32.history
#print axioms MA.Motor32.retention
#print axioms MA.Motor32.cancellation
#print axioms MA.Motor32.receipt
#print axioms MA.Motor32.shorterLater
#print axioms MA.Motor32.cure
#print axioms MA.Motor32.pool
