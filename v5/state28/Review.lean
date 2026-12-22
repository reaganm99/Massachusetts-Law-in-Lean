import Std
namespace MA.Review28
def installment (fine months : Nat) := fine ≤ 500 ∧ months ≤ 6 ∧ (0 < fine ∨ 0 < months)
--@ 43636 | 单项与并罚均开放，只有罚金与刑期均为零才在双上界内无处罚 | 本章或依章规则违反，整美元和整月，零表示未选
theorem eitherPenalty (f n : Nat) (hf : f ≤ 500) (hn : n ≤ 6) :
 ¬installment f n ↔ f=0 ∧ n=0 := by unfold installment; omega
def invalidAcknowledgment (signed finished : Prop) := signed ∧ ¬finished
--@ 43710 | 真正完工是买方签署满意完工声明通过此项审查的必要条件，不由签字替代 | 不推定违反效果自动受到刑罚
theorem formalOnly (done : Prop) : invalidAcknowledgment True done ↔ ¬done := by simp [invalidAcknowledgment]
def penaltyDay (fine localMonths stateMonths : Nat) :=
 fine ≤ 2000 ∧ localMonths ≤ 30 ∧ stateMonths ≤ 60 ∧
 (localMonths = 0 ∨ stateMonths = 0) ∧ fine+localMonths+stateMonths > 0
--@ 43712 | 得并罚罚金与监禁，不能把两种监禁都累加到同一天 | 将监禁地点按备选读，整月、整美元，其他法律另计
theorem custodyCeiling (f l s : Nat) (h : penaltyDay f l s) :
 l+s ≤ 60 ∧ (l+s>30 → l=0) := by unfold penaltyDay at h; omega
--@ 43712 | 逐日分罪的罚金总上界不超过2000乘天数 | 每日一个持续违反且只算本条，未讨论合并执行
theorem dailyFine (days : List Nat) (h : ∀ f ∈ days, penaltyDay f 0 0) :
 days.sum ≤ days.length*2000 := by
 induction days with
 | nil => simp
 | cons f fs ih =>
   have a := (h f (by simp)).1
   have b := ih (fun x hx => h x (by simp [hx]))
   simp only [List.sum_cons,List.length_cons]; omega
--@ 43712 | 两个持续日允许4000美元，而合成一次会误设2000美元上限 | 两个整日示例，仅本节
theorem twoDays : penaltyDay 2000 0 0 ∧ 2000+2000 > 2000 ∧ ¬penaltyDay 4000 0 0 := by
 simp [penaltyDay]
def funds (opening assessments gifts spent appropriation : Nat) :=
 min (opening+assessments+gifts-spent) appropriation
--@ 43793 | 援助基金结余不回一般基金，下一期可动用额仍受拨款和余额双限 | 仅合格计划，入账完成，未模拟报表
theorem carry (o a g s p : Nat) (h : s ≤ o+a+g) :
 (funds o a g s p = p ↔ p+s ≤ o+a+g) ∧ funds o a g s 0 = 0 := by
 unfold funds; omega

def opportunity (calendar closures : Nat) := closures ≤ calendar ∧ calendar - closures ≤ 10
--@ 43828 | 按法院工作日给予听审机会，日历第十一日的两种相反样本 | 首日不计，不开庭日外给，紧急单方命令后通知另须立即发出
theorem calendarError : opportunity 11 1 ∧ ¬opportunity 11 0 ∧ opportunity 14 4 := by simp [opportunity]
--@ 43828 | 将日历日代工作日会误报的全部区间 | 临时命令已发，未据逾期推定失效
theorem extraDays (n c : Nat) (h : c ≤ n) :
 opportunity n c ∧ 10 < n ↔ 11 ≤ n ∧ n ≤ 10+c := by unfold opportunity; omega
def exParte (danger necessary issued notified appears : Prop) :=
 (issued → danger ∧ necessary ∧ notified) ∧ (issued ∧ ¬appears)
--@ 43828 | 合法单方签发并在后续听审缺席继续有效，不能把缺席作免除即时通知的理由 | 模型只检查本段明确条件，含已给听审机会及依法通知送达
theorem noticeSurvives (n : Prop) : exParte True True True n False ↔ n := by simp [exParte]

def timeBar (accrual filed : Nat) (specific : Bool) :=
 accrual + (if specific then 4 else 3) < filed
--@ 43863 43869 | 副手行为诉警长的四年特殊期与普通侵权三年期会在第四年分叉 | 同一发生日、按整周年、无停止规则；一般条明留例外
theorem specificFourth (a f : Nat) : timeBar a f false ∧ ¬timeBar a f true ↔ f=a+4 := by
 simp [timeBar]; omega
def landBar (first possession action : Nat) (protectedLand : Prop) :=
 ¬protectedLand ∧ first+20 < action ∧ possession+20 < action
--@ 43858 43859 | 前手起权不会因继承重启；另有合格占有起点时两路均过才被挡 | 取两条中较迟截止，公益保护主体及目的合并作前提，属待核读法
theorem laterClock (f p a : Nat) : landBar f p a False ↔ max f p + 20 < a := by
 simp [landBar]; omega
--@ 43858 43859 | 继承日冒充首次起权日的错误可让超时样本放行，公益例外另阻却 | 无较晚占有事实，假定满足法定保护情形
theorem successor : landBar 0 0 21 False ∧ ¬landBar 5 0 21 False ∧ ¬landBar 0 0 21 True := by
 simp [landBar]
def costBar (damages : Nat) (replevin damAction propertyIssue certification : Prop) :=
 damages ≤ 100 ∧ ¬replevin ∧ ¬damAction ∧ ¬(propertyIssue ∧ certification)
--@ 43893 43924 | 高院胜诉原告刚好100美元，一般费用规则仍受小额限制；土地争点须同时获证 | 人身诉讼，排除返还动产与253章15节；其他费用限制未计
theorem costs (p c : Prop) : ¬costBar 100 False False p c ↔ p ∧ c := by
 unfold costBar; grind
def otherTownBan (agreed tried : Prop) := ¬(agreed ∧ tried)
--@ 43909 | 已指定审判地后，仅协议另地审判但未实际审理不能解除该项费用禁令 | 另地开庭费，非所有费用
theorem location (a t : Prop) : (otherTownBan a t ∧ a) ↔ a ∧ ¬t := by unfold otherTownBan; grind

def summonsRequired (charge risk : Prop) := charge ∧ ¬risk
def warrantAfter (issued necessary : Prop) (elapsed : Nat) := issued ∧ necessary ∧ 0 < elapsed
--@ 44940 44942 | 无初始拒到风险时先传票，随后必要逮捕令仍有可行路径 | 传票已发未送达亦可，不含其他程序保障
theorem bothStages (n : Nat) : summonsRequired True False ∧ warrantAfter True True n ↔ 1 ≤ n := by
 simp [summonsRequired,warrantAfter]; omega
def service (hours : Nat) (hand home suitable mail : Prop) :=
 ((hand ∨ (home ∧ suitable)) ∧ hours ≥ 24) ∨ mail
--@ 44941 | 二十四小时限定是否及于邮寄会在何种样本分歧 | 限定先两种送达或涵盖全部两读；授权人员、核证副本及相应地址均满足
theorem post (h : Nat) (personal home suitable mailed : Prop) :
 service h personal home suitable mailed ∧ ¬(service h personal home suitable mailed ∧ h ≥ 24) ↔
 mailed ∧ h < 24 := by unfold service; grind

def response (notice filed served : Nat) (extension : Option Nat) :=
 notice ≤ filed ∧ filed ≤ notice+60+extension.getD 0 ∧ served = filed
--@ 45235 | 未驳回动议的答复，第61天同送达需实际获延，单纯请求不够 | 延长期由法院决定，未验证异议内容；按日近似同时
theorem grant (n days : Nat) : ¬response n (n+61) (n+61) none ∧
 (response n (n+61) (n+61) (some days) ↔ 0 < days) := by simp [response]; omega
def hearing (meets waiver present feasible sameJudge : Prop) :=
 meets → (waiver ∨ present) ∧ (feasible → sameJudge)
--@ 45237 | 放弃本人到场不等于放弃可行时由原审或受理答辩法官主持 | 已满足第3节且已安排听审
theorem independent (feasible : Prop) : hearing True True False feasible False ↔ ¬feasible := by
 simp [hearing]
def localFemale (months : Nat) := months ≤ 30
def barredMale (months : Nat) := months > 30
--@ 45251 45258 | 地方监禁两项规范的三十个月分界相合，但一项明许可另一项只否定超限 | 女性重罪及男性对应条款，限指定地点，不推其他刑种
theorem boundary (m : Nat) : (localFemale m ↔ ¬barredMale m) ∧
 (localFemale m ∧ barredMale (m+1) ↔ m=30) := by unfold localFemale barredMale; omega
--@ 45270 | 候审抵扣足以让未服余额不超给定日数不代表判刑本身不超该日数 | 纯按日算例，抵扣只作视为已服，不与月界直接换算
theorem credit (s served threshold : Nat) (h : threshold < s) :
 (s-served ≤ threshold ∧ 0 < s-threshold) ↔ s-threshold ≤ served := by omega

def deemed (courtCustody voluntary negligent : Prop) := courtCustody ∧ (voluntary ∨ negligent)
def collection (escape now : Nat) (neglect : Prop) := neglect ∧ escape+30 ≤ now
--@ 45311 45312 45313 | 依法羁押而过失让脱逃，拟收款点与连续怠付三十日追偿点分离 | 限前条款项，无276章80节例外，假定自脱逃即怠付
theorem retroactive (escape t : Nat) (h : collection escape t True) :
 deemed True False True ∧ t-escape = (t-(escape+30))+30 := by
 unfold collection at h; unfold deemed; grind
--@ 45312 45313 | 按同一12%线性比例，从追偿日起算相对拟收日漏算30天的利息分子 | 比例分母和日计惯例未决，费用另计
theorem shifted (principal days : Nat) :
 12*principal*(days+30) = 12*principal*days + 360*principal := by
 rw [Nat.mul_add]; congr 1; omega
end MA.Review28
#print axioms MA.Review28.eitherPenalty
#print axioms MA.Review28.formalOnly
#print axioms MA.Review28.custodyCeiling
#print axioms MA.Review28.dailyFine
#print axioms MA.Review28.twoDays
#print axioms MA.Review28.carry
#print axioms MA.Review28.calendarError
#print axioms MA.Review28.extraDays
#print axioms MA.Review28.noticeSurvives
#print axioms MA.Review28.specificFourth
#print axioms MA.Review28.laterClock
#print axioms MA.Review28.successor
#print axioms MA.Review28.costs
#print axioms MA.Review28.location
#print axioms MA.Review28.bothStages
#print axioms MA.Review28.post
#print axioms MA.Review28.grant
#print axioms MA.Review28.independent
#print axioms MA.Review28.boundary
#print axioms MA.Review28.credit
#print axioms MA.Review28.retroactive
#print axioms MA.Review28.shifted
