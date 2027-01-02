import Std

namespace MA.Safeguards72

/- A word-for-word duplicate is tested only when a different chapter
   supplies a distinct, material condition. -/
def meeting (request hearing : Nat) := request < hearing

--@ 10442 10443 10488 10489 | 两章均可在正式听证前请求任何人参加调查会议，联同按有理由判断请求答复的权限，只有听力器械章可行的精确条件是会前、授权代理认为有理由且委员会尚未作该认定 | 265章与266章文字权限比较。正在处理投诉，代理正式授权，未把答复作为开会前提，二者均属可选择动作，不推必须到场
theorem twoComplaintTracks (request hearing : Nat) (board agent : Bool) :
    let both265 := meeting request hearing ∧ (board = true ∨ agent = true)
    let both266 := meeting request hearing ∧ board = true
    (both266 → both265) ∧
    ((both265 ∧ ¬ both266) ↔ request < hearing ∧ agent = true ∧ board = false) ∧
    (hearing ≤ request → ¬ both265 ∧ ¬ both266) := by
  unfold meeting
  grind

--@ 10443 10445 10489 10490 | 正式听证已开始则两章均不能再依会前条发首次邀请。会前邀请和发说明理由令均可选择，仅靠代理确信的两章差恰由已另有不答事实消除 | 固定有效请求、程序仍可启动及实体可处分性。代理和委员会的确信分别包含行为发生且可制裁，未把不出席等于不答
theorem showCauseConference (request hearing : Nat) (noReply agentReason boardReason : Bool) :
    let hearingAid := meeting request hearing ∧
       (noReply = true ∨ boardReason = true ∨ agentReason = true)
    let inspectors := meeting request hearing ∧ (noReply = true ∨ boardReason = true)
    ((hearingAid ∧ ¬ inspectors) ↔ request < hearing ∧
       agentReason = true ∧ boardReason = false ∧ noReply = false) ∧
    (noReply = true → (hearingAid ↔ inspectors)) := by
  unfold meeting
  grind

def massageCount (twoYearPeriods : Nat) := 2 * twoYearPeriods
def metalCount (twoYearPeriods : Nat) := twoYearPeriods
def massageTotal (n : Nat) := 150 * massageCount n
def masterTotal (n : Nat) := 100 * metalCount n

--@ 10533 10537 10577 10581 16013 21581 | 同文的许可定费条下，按秘书费率表和续期周期，每完整两年按摩师两次共300美元，钣金大师一次100美元，混用后者每两年少计200美元 | 801 CMR 4.02第269(3)和271(2)两行。仅常规续证，两者自首次到期后同日起算，用当前表作恒定费率对照。第7章3B按财政年度定额，未预测未来
theorem renewalSchedules (pairs : Nat) :
    massageTotal pairs = 3 * masterTotal pairs ∧
    massageTotal pairs - masterTotal pairs = 200 * pairs ∧
    (massageTotal pairs = masterTotal pairs ↔ pairs = 0) := by
  unfold massageTotal masterTotal massageCount metalCount
  omega

--@ 10533 10537 10538 10577 10581 10582 16013 | 同一起点之后首次续期日不同。两份表费同日到达时，只有年度按摩师走逾期分支恰在其到期日之后至两年制到期日。另比表中单次续费与可能迟费之和 | 两证已正常续过，后续周年同日，按当年表费率和非负迟费。未计过期恢复另付当期费，非应付总额；到期当日收件不推已按时提交
theorem receiptWindows (annual biennial arrived massageLate metalLate : Nat)
    (chronology : annual < biennial) :
    let late269 := annual < arrived
    let late271 := biennial < arrived
    let amount269 := 150 + if late269 then massageLate else 0
    let amount271 := 100 + if late271 then metalLate else 0
    (late271 → late269) ∧
    ((late269 ∧ ¬ late271) ↔ annual < arrived ∧ arrived ≤ biennial) ∧
    ((late269 ∧ ¬ late271) → amount269 = amount271 + 50 + massageLate) := by
  dsimp only
  split <;> split <;> omega

--@ 10533 10538 10577 10582 | 迟收同受一笔迟费规则约束，恢复期限却分别为五年和二年。共同窗口内按摩师多列一项续期费，已过两年而未满五年不能照搬钣金章重申请路径 | 以完整月数比较，排两周年与五周年当日。只计明列的费用组成，未将恢复迟费与收件迟费叠加，未处理269章中260转引笔误及继续教育
theorem reinstatementPaths (months renew currentM currentS lateM lateS : Nat)
    (notBoundary : months ≠ 24 ∧ months ≠ 60) :
    let shortM := months < 60
    let shortS := months < 24
    ((shortM ∧ ¬ shortS) ↔ 24 < months ∧ months < 60) ∧
    (shortS → shortM) ∧
    (shortS → currentS ≤ currentM → lateS ≤ lateM → 0 < renew →
      currentS + lateS < renew + currentM + lateM) ∧
    (shortS → currentM = currentS → lateM = lateS →
      ((renew + currentM + lateM) - (currentS + lateS) = renew)) := by
  omega


/- Restrict the procurement comparison to state (not municipal)
   representatives, with resulting state-employee status independently
   established. Subsection (e) of each statute already supplies the
   ethics link. Outside the route, this model says nothing about any
   independent restriction in ch. 268A. -/
inductive Work where
  | stateBridgeRepair | newAirport | newStateBridge
deriving DecidableEq

def section4 (task : Work) (estimate : Nat) :=
  50000000 < estimate ∧ (task = .stateBridgeRepair ∨ task = .newStateBridge)

def section5 (task : Work) (estimate : Nat) :=
  50000000 < estimate ∧ (task = .newAirport ∨ task = .newStateBridge)

def statutoryContracts (task : Work) (estimate : Nat) :=
  (task ≠ .newAirport ∧ 50000000 < estimate) ∨
  (task ≠ .stateBridgeRepair ∧ 50000000 < estimate)

--@ 16840 16849 16857 16866 22239 35333 | 两章业主代表虽同受268A，合并同文后只保留第四章会漏超线航空设施新建，只保留第五章会漏超线公桥修缮。两法(e)均保留时，增加两条规章不改变此转接结果 | 以州采购公众所有工程、同口径核准估算和已具相应身份者比较两条接入路径。双列新桥只比较分类，不指同一项目必须同时适用两种采购程序
theorem ethicsRoutes (task : Work) (estimate : Nat) :
    let act := statutoryContracts task estimate
    let ch4 := section4 task estimate
    let ch5 := section5 task estimate
    ((ch4 ∨ ch5) ↔ act) ∧
    ((act ∨ ch4 ∨ ch5) ↔ act) ∧
    ((ch5 ∧ ¬ ch4) ↔ task = .newAirport ∧ 50000000 < estimate) ∧
    ((ch4 ∧ ¬ ch5) ↔ task = .stateBridgeRepair ∧ 50000000 < estimate) := by
  cases task <;> simp [statutoryContracts,section4,section5]

--@ 16840 16849 22239 44475 44504 | 州有桥梁修缮代表就特定合同作实质建议，已知配偶财务利害且履职本须参与时，向任命官及伦理委员会披露本身不能取代任命官书面决定 | 限州雇员身份另满足，按6(a)本项路径，假定书面决定符合非重大标准及其他程序，未将非该工程者视为豁免
theorem bridgeConflict (estimate : Nat) (knownInterest informedAppointer informedEthics clearance : Bool)
    (proper : clearance = true → informedAppointer = true ∧ informedEthics = true) :
    let gate := section4 .stateBridgeRepair estimate ∧ knownInterest = true
    let disclosures := informedAppointer = true ∧ informedEthics = true
    let participationBar := gate ∧ clearance = false
    let disclosureOnlyBar := gate ∧ ¬ disclosures
    (disclosureOnlyBar → participationBar) ∧
    ((participationBar ∧ ¬ disclosureOnlyBar) ↔
     50000000 < estimate ∧ knownInterest = true ∧
     informedAppointer = true ∧ informedEthics = true ∧ clearance = false) := by
  unfold section4
  grind

--@ 16857 16866 35333 44493 | 航空设施新建代表的偏私外观审查，存在任命机关时仅向公众披露不替代向其书面披露。其他条已特别豁免同一活动则不再触发23条 | 州在职代表明知或应知，反事实合理人外观与其他特免独立给定。只比较23(b)(3)和(d)，不推其他禁止消失
theorem aviationAppearance (estimate : Nat)
    (appearance writtenAppointer publicOnly otherExempt : Bool) :
    let concern := section5 .newAirport estimate ∧ appearance = true
    let reaches := concern ∧ writtenAppointer = false ∧ otherExempt = false
    let treatsPublicAsEnough := reaches ∧ publicOnly = false
    ((reaches ∧ ¬ treatsPublicAsEnough) ↔
      50000000 < estimate ∧ appearance = true ∧ writtenAppointer = false ∧
      publicOnly = true ∧ otherExempt = false) ∧
    (otherExempt = true → ¬ reaches) := by
  unfold section5
  grind


/- A decision is scoped to the particular provision (and optionally
   its application to a specific person). distinct applies only where
   the text expressly preserves other applications. The predicates
   below are outcomes under the cited rule, never licenses to disregard
   another authority. Numbers are local, within a chapter. -/
inductive Holding where
  | none
  | provision (id : Nat)
  | application (id person : Nat)

def survives (decision : Holding) (id actor : Nat) : Prop :=
  match decision with
  | .none => True
  | .provision target => target ≠ id
  | .application target person => target ≠ id ∨ person ≠ actor

def loganFailure (order : Holding) (operator landings takeoffs weight cutoff : Nat)
    (waiver filed : Bool) :=
  survives order 7 operator ∧ 6 ≤ landings + takeoffs ∧
    ¬ (weight < cutoff ∧ waiver = true) ∧ filed = false

--@ 15423 15424 | 仅对另一运营人撤销报告适用，仍应把起飞和降落合计。只数其中一类都不到六而合计够六的漏报，恰在未获有效豁免且未报时仍命中 | 限洛根机场同一日历月和单一重量类别，法院有管辖权，实际豁免线不高于75000。申请不同于批准，未断言当代执法
theorem reportByOperator (landings takeoffs weight cutoff : Nat) (waiver filed : Bool)
    (cap : cutoff ≤ 75000) (small : landings < 6 ∧ takeoffs < 6) :
    let result := fun decision => loganFailure decision 1 landings takeoffs weight cutoff waiver filed
    ((result (.application 7 2)) ↔ result .none) ∧
    (result (.application 7 2) ↔ 6 ≤ landings + takeoffs ∧
      (cutoff ≤ weight ∨ waiver = false) ∧ filed = false) ∧
    (result (.application 7 2) → 0 < landings ∧ 0 < takeoffs) ∧
    (75000 ≤ weight → 6 ≤ landings + takeoffs → filed = false → result (.application 7 2)) ∧
    ¬ result (.application 7 1) := by
  simp [loganFailure,survives]
  grind

def transferDeception (order : Holding) (seller : Nat) (materialMisstatement falseCertification : Bool) :=
  survives order 202 seller ∧ (materialMisstatement = true ∨ falseCertification = true)

--@ 16548 16554 | 虚假认证与重大失实陈述任选一项即触及16.02(2)。同款对另一人或16.02(1)失效都不抹去本案，误作两项并存会漏掉恰一项 | 固定向消费者要约及适格销售者，仅审欺诈表述，不涉技术标准或合法转让。仅判该款，假设已被独立裁定
theorem separateFalsehoods (material falseCertification : Bool) :
    let violation := fun d => transferDeception d 1 material falseCertification
    let both := material = true ∧ falseCertification = true
    (violation (.provision 201) ↔ violation .none) ∧
    (violation (.application 202 2) ↔ violation .none) ∧
    ((violation (.application 202 2) ∧ ¬ both) ↔ material ≠ falseCertification) ∧
    ¬ violation (.application 202 1) := by
  cases material <;> cases falseCertification <;> simp [transferDeception,survives]

def medicaidBias (order : Holding) (facility : Nat)
    (agreement currentOrProspective paymentBias : Bool) : Prop :=
  survives order 301 facility ∧ agreement = true ∧
    currentOrProspective = true ∧ paymentBias = true

def preferenceException (order : Holding) (facility : Nat)
    (agreement statusBasis faith charter : Bool) :=
  survives order 305 facility ∧ agreement = true ∧
    (faith = true ∨ charter = true) ∧ statusBasis = false

--@ 16725 16732 | 签约长期照护机构即使具宗教或慈善偏好资格，仍不得因申请人现有或预期医保支付来源歧视。该款对另一机构失效，误读偏好为全面豁免仍会漏报 | 限合格申请人，covered表示受益或适格或即将适格，支付歧视与按受益身份取舍在此切面同值。其他偏好要件给定，不把取消(1)当作一般许可
theorem preferencesNotPayment (agreement covered payment faith charter : Bool) :
    let bar := fun decision => medicaidBias decision 1 agreement covered payment
    let preference := fun decision => preferenceException decision 1 agreement payment faith charter
    let blanket := agreement = true ∧ covered = true ∧ payment = true ∧
       faith = false ∧ charter = false
    (bar (.application 301 2) ↔ bar .none) ∧
    ((bar (.application 301 2) ∧ ¬ blanket) ↔
      agreement = true ∧ covered = true ∧ payment = true ∧ (faith = true ∨ charter = true)) ∧
    ¬ bar (.provision 301) ∧
    ¬ (bar .none ∧ preference .none) ∧
    ((preference (.provision 301) ∧ ¬preference (.provision 305)) ↔
      agreement = true ∧ payment = false ∧ (faith = true ∨ charter = true)) := by
  cases agreement <;> cases covered <;> cases payment <;> cases faith <;> cases charter <;>
    simp [medicaidBias,preferenceException,survives]

--@ 16725 16732 | 假定照护申请帮助比较条款单独失效，电话或书面索表仍须在收到后两工作日内寄出。失效判断若误作全章关闭，会抹掉迟寄结论 | 适格签约照护机构、申请人本人、有其他人代理时另核。另一款是4.03(4)；本命题只核4.03(3)寄出事件，未将送达迟延等同迟寄
theorem formByMail (posted delivered : Nat) (inOrder : posted ≤ delivered) :
    let late := fun decision => survives decision 303 1 ∧ 2 < posted
    (late (.provision 304) ↔ late .none) ∧
    ((2 < delivered ∧ ¬ late (.provision 304)) ↔ posted ≤ 2 ∧ 2 < delivered) ∧
    (late (.provision 304) → 2 < delivered) ∧ ¬ late (.provision 303) := by
  simp [survives]
  omega

def endDateIssue (order : Holding) (seller : Nat)
    (motorAd shortOffer tagLabelInStore earliestShown : Bool) :=
  survives order 7 seller ∧ motorAd = false ∧ shortOffer = true ∧
  tagLabelInStore = false ∧ earliestShown = false
def financeAdIssue (order : Holding) (seller : Nat)
    (motorAd generalAccess specialDisclosed : Bool) :=
  survives order 9 seller ∧ motorAd = false ∧ generalAccess = false ∧ specialDisclosed = false

--@ 16752 16757 16759 16765 | 同一限时融资广告中，到期披露条独失效后仍需核融资条件。另一卖家的同款失效也不抹去本卖家。标签例外不自动扩到融资 | 广告明确列示利率，适格卖家，融资并非一般可得时设有一般信用以外的特定条件，特殊条件披露须清晰显著。排5章汽车广告，仅比较两项
theorem financingNotTag (motor tag earliest general disclosed : Bool) :
    let date := fun d => endDateIssue d 1 motor true tag earliest
    let finance := fun d => financeAdIssue d 1 motor general disclosed
    (finance (.provision 7) ↔ finance .none) ∧
    (finance (.application 9 2) ↔ finance .none) ∧
    ((finance (.provision 7) ∧ ¬ date .none) ↔
      motor = false ∧ general = false ∧ disclosed = false ∧ (tag = true ∨ earliest = true)) ∧
    ((date (.provision 9) ∧ ¬ finance .none) ↔
      motor = false ∧ tag = false ∧ earliest = false ∧ (general = true ∨ disclosed = true)) ∧
    ¬ finance (.application 9 1) := by
  simp [endDateIssue,financeAdIssue,survives]
  grind


--@ 812 814 815 816 | 法院仅否定年度审查规定，隔离单元次月十五日报告义务不因该判失效。实际紧急暂停可独立覆盖报告，只有年度审查暂停则不影响迟交 | 固定快照的历史制度，报告交付日为次月有效日。紧急情况另已具备，暂停由主管作出且持续覆盖本时段，不作现行隔离权判断
theorem monthlyReport (day : Nat) (suspendedReport suspendedReview : Bool) :
    let tardy := fun order => survives order 22 1 ∧ suspendedReport = false ∧ 15 < day
    let reviewActive := fun order => survives order 25 1 ∧ suspendedReview = false
    (tardy (.provision 25) ↔ tardy .none) ∧
    ((tardy (.provision 25) ∧ ¬ reviewActive (.provision 25)) ↔
      suspendedReport = false ∧ 15 < day) ∧
    ((reviewActive (.provision 22) ∧ ¬ tardy (.provision 22)) ↔
      suspendedReview = false) ∧
    (suspendedReport = true → ¬ tardy (.provision 25)) := by
  simp [survives]
  grind

--@ 14101 14102 14104 14105 | 即使教官评定前的证件条件独立失效，原机构仍按累计满十年判断发证。误按连续十年漏掉两段各不足而合计达线者 | 已满足退休人员其他资格并自同一机构退休，排另一失能路径。按两段不重叠完整服务月，未判其他职业或持有许可
theorem retiredService (first second : Nat) :
    let issue := fun order => survives order 3 1 ∧ 120 ≤ first + second
    let entry := fun order => survives order 5 1
    (issue (.provision 5) ↔ issue .none) ∧
    ((issue (.provision 5) ∧ ¬ entry (.provision 5) ∧ max first second < 120) ↔
      first < 120 ∧ second < 120 ∧ 120 ≤ first + second) ∧
    ¬ issue (.provision 3) := by
  simp [survives]
  omega

--@ 14122 14123 14124 | 州警选择参加后，补发规定独立失效不影响遗失或被盗的即报义务，单纯损坏只触及补发。即报失效也不会反向取消补发 | 州警在职人员的适格证件，三类事件以外不问，仅判断15.05(2)(a)首句与(b)，不得推整章或机关权力无效
theorem participatingAgency (participates lost stolen damaged : Bool) :
    let notify := fun order => survives order 1 1 ∧ participates = true ∧
      (lost = true ∨ stolen = true)
    let replace := fun order => survives order 2 1 ∧ participates = true ∧
      (lost = true ∨ stolen = true ∨ damaged = true)
    (notify (.provision 2) ↔ notify .none) ∧
    (replace (.provision 1) ↔ replace .none) ∧
    ((replace (.provision 1) ∧ ¬ notify .none) ↔
     participates = true ∧ lost = false ∧ stolen = false ∧ damaged = true) ∧
    ¬ notify (.provision 1) ∧ ¬ replace (.provision 2) := by
  simp [survives]
  grind

--@ 14134 14135 14136 | 港务培训自愿退出后再报名仍需合格雇用或资助，另过年龄与重罪门槛。初训分离条对另一人失效不消除本人的再入资格审查 | 本人有效自愿退出，文件与其余报名条件完备，含全部等同重罪。16.11(1)(b)另类退出者的适用独立失效，仅测试规定的再入路径
theorem reenrollHarbor (age : Nat) (felony employed sponsor : Bool) :
    let route := fun order => survives order 111 1 ∧ age ≥ 18 ∧ felony = false ∧
      (employed = true ∨ sponsor = true)
    (route (.application 112 2) ↔ route .none) ∧
    ((route (.application 112 2) ∧ employed ≠ sponsor) ↔
      age ≥ 18 ∧ felony = false ∧ employed ≠ sponsor) ∧
    (age < 18 → ¬ route (.application 112 2)) ∧ ¬ route (.provision 111) := by
  simp [survives]
  grind

--@ 14153 14156 14159 14160 | 仅法院和机关数据协议条失效，司法机构以外的适格刑事司法机关既收民族与种族字段仍须分别入库。要求两个字段齐全才报会漏单一已收项 | 只比较18.05(i)(j)已收项的提交，不从数据未收推免收集，未判其他法律另有报送义务或公开范围
theorem collectedFields (race ethnicity : Bool) :
    let raceDue := fun order => survives order 51 1 ∧ race = true
    let ethnicityDue := fun order => survives order 52 1 ∧ ethnicity = true
    (raceDue (.provision 8) ↔ raceDue .none) ∧
    (ethnicityDue (.provision 8) ↔ ethnicityDue .none) ∧
    (((raceDue (.provision 8) ∨ ethnicityDue (.provision 8)) ∧
       ¬ (race = true ∧ ethnicity = true)) ↔ race ≠ ethnicity) ∧
    (ethnicityDue (.provision 51) ↔ ethnicity = true) ∧
    ¬ raceDue (.provision 51) := by
  cases race <;> cases ethnicity <;> simp [survives]

--@ 14289 14290 14291 | 未获资助的合格申请自动占下一年唯一名额。独立撤销金额上限引用不取消替换时点要求，撤回通知与新申请同时到达仍可过关 | 同一适格市镇、同一年度、单一设施，3.08(1)独立失效不推取消法定上限。只核二次提交门槛，其他受理条件满足
theorem annualReplacement (rolled noticeGiven : Bool) (notice newSubmission : Nat) :
    let occupies := fun order => survives order 82 1 ∧ rolled = true ∧
      ¬ (noticeGiven = true ∧ notice ≤ newSubmission)
    let strict := rolled = true ∧ ¬ (noticeGiven = true ∧ notice < newSubmission)
    (occupies (.provision 81) ↔ occupies .none) ∧
    ((strict ∧ ¬ occupies (.provision 81)) ↔
      rolled = true ∧ noticeGiven = true ∧ notice = newSubmission) ∧
    (occupies (.provision 81) → strict) ∧ ¬ occupies (.provision 82) := by
  simp [survives]
  grind

--@ 14321 14322 14323 | 机关保留部分收入的条文独立失效，合法收领人每项应付200与机构对合格签约人每项应付50仍分别计算。已完成未交齐合格文件的数量决定两个总额是否恰四倍 | 按固定价目且每项恰一服务和一完成审查，未交齐只说明尚未满足4.04(4)条件，排欠费豁免。未把差额视为机关可留收入
theorem twoPayors (completed documented : Nat) (subset : documented ≤ completed) :
    let receipts := fun order => if @decide (survives order 33 1) (Classical.propDecidable _) then 200 * completed else 0
    let compensation := fun order => if @decide (survives order 44 1) (Classical.propDecidable _) then 50 * documented else 0
    receipts (.provision 34) = receipts .none ∧
    compensation (.provision 34) = compensation .none ∧
    (receipts (.provision 34) = 4 * compensation (.provision 34) ↔ completed = documented) ∧
    receipts (.provision 34) - 4 * compensation (.provision 34) = 200 * (completed - documented) ∧
    compensation (.provision 44) = 0 := by
  simp [survives]
  omega

--@ 14383 14384 14385 14387 | 证据室进入人员可由安保系统记录，该系统本身不能替代证据移交的同步台账或电子跟踪。另一类日志期限条独失效并不改变两条分别判断 | 仅取普通非生物书证和一次人员进出与物证移交，安保系统不是跟踪数据库。另项7.12(2)单独失效，仅核7.10(3)与7.11(2)记录渠道
theorem entryNotTransfer (entryManual entryElectronic security movementManual movementDb : Bool) :
    let entrance := fun order => survives order 103 1 ∧
      (entryManual = true ∨ entryElectronic = true ∨ security = true)
    let movement := fun order => survives order 112 1 ∧
      (movementManual = true ∨ movementDb = true)
    (entrance (.provision 122) ↔ entrance .none) ∧
    (movement (.provision 122) ↔ movement .none) ∧
    ((entrance (.provision 122) ∧ ¬ movement (.provision 122) ∧
       entryManual = false ∧ entryElectronic = false) ↔
      security = true ∧ movementManual = false ∧ movementDb = false ∧
      entryManual = false ∧ entryElectronic = false) ∧
    ¬ movement (.provision 112) := by
  simp [survives]
  grind


/- Exact double-layer recovery and sectional offsets are verified in
   printed.py. In particular, the second block of 14838 includes
   material of 4.05, so its only evidence here is the first segment on
   physical page 11 of 4.04. -/
--@ 14276 14280 14282 | 仅否定债务抵扣条不取消会议后决定改规时另定听证日。反向仅否定公听条，委员会或税务部门单独确认债务仍进入抵扣程序 | 适格债权及待付补偿已具，比较20条的两种认定来源与24条会后程序，不把认定直接当成已实行抵扣
theorem hearingAndDebt (board revenue meetingHeld changesAdvised : Bool) :
    let offset := fun order => survives order 20 1 ∧ (board = true ∨ revenue = true)
    let hearing := fun order => survives order 24 1 ∧ meetingHeld = true ∧ changesAdvised = true
    (offset (.provision 24) ↔ offset .none) ∧
    (hearing (.provision 20) ↔ hearing .none) ∧
    ((offset (.provision 24) ∧ ¬ (board = true ∧ revenue = true)) ↔ board ≠ revenue) ∧
    ((hearing (.provision 20) ∧ ¬ offset .none) ↔
      meetingHeld = true ∧ changesAdvised = true ∧ board = false ∧ revenue = false) := by
  simp [survives]
  grind

--@ 14999 15000 15001 | 预付无线电话服务对部门传递以适法请求及可得性为限，司法部长民事执行另可依职权。只对他人否决传递条款，本案独立条件仍区分两种请求 | 仅判3.07向部门的一项资料义务，用已明确不违反联邦法的请求。3.08的执行权限限已有可执行事项，未推必然起诉
theorem prepaidEnforcement (available lawfulRequest enforcementRequest ownInitiative : Bool) :
    let data := fun order => survives order 7 1 ∧ available = true ∧ lawfulRequest = true
    let civil := fun order => survives order 8 1 ∧
      (enforcementRequest = true ∨ ownInitiative = true)
    (data (.application 7 2) ↔ data .none) ∧
    (civil (.application 7 2) ↔ civil .none) ∧
    ((civil (.application 7 2) ∧ ¬ data (.application 7 2) ∧ enforcementRequest = false) ↔
      ownInitiative = true ∧ enforcementRequest = false ∧
      (available = false ∨ lawfulRequest = false)) ∧ ¬ data (.application 7 1) := by
  simp [survives]
  grind

--@ 15016 15021 15022 | 暂扣资助权条文单独失效不降低调度员三项持续认证门槛。忽略任一证书失效，在其余两项满足时恰会误放该人 | 对PSAP或RECC的调度资格仅判5.07，不从人员资格缺失自动推中心违规或停款，5.12保留裁量
theorem credentialsSurvive (telecommunicator cpr emd : Bool) :
    let ready := fun order => survives order 7 1 ∧
       telecommunicator = true ∧ cpr = true ∧ emd = true
    let two := (telecommunicator && cpr) || (telecommunicator && emd) || (cpr && emd)
    let missing := (if telecommunicator then 0 else 1) +
      (if cpr then 0 else 1) + (if emd then 0 else 1)
    (ready (.provision 12) ↔ ready .none) ∧
    ((two = true ∧ ¬ ready (.provision 12)) ↔ missing = 1) ∧
    ¬ ready (.provision 7) := by
  cases telecommunicator <;> cases cpr <;> cases emd <;> simp [survives]

--@ 14835 27898 28127 31407 | 按检查失败直接令登记暂停会漏掉法条中的排放豁免条件。一般失败标记与第20条所列登记处分门槛恰在失败且获有效豁免时分叉 | 只取需联检、单独排放初检失败，排其他安全缺陷，法定豁免为已经核发。4.01明指第20条，不从该句推出自动暂停或真实冲突
theorem failureIsNotSuspension (failed issuedWaiver : Bool) :
    let initialRejection := failed
    let isolated := initialRejection
    let statutory := failed && !issuedWaiver
    ((isolated ≠ statutory) ↔ failed = true ∧ issuedWaiver = true) ∧
    (statutory && isolated) = statutory ∧
    (initialRejection = false → statutory = false) := by
  cases failed <;> cases issuedWaiver <;> decide

--@ 14836 16013 | 更换挡风玻璃保留原车可读有效检验证，误以任何作废显示都使补贴证不符，会排除且只排除该显示下其余条件齐全者。费表按每枚10美分计 | 原证因换玻璃移下，只测配合原证显示条件和费表单位，不推登记机关免审、实际发证或谁最终付费
theorem replacementSticker (legible valid sameVehicle voidDisplay : Bool) (already : Nat) :
    let accepted := legible && valid && sameVehicle
    let deniedByDisplay := accepted && !voidDisplay
    let amount := 10 * (already + if accepted then 1 else 0)
    let mistaken := 10 * (already + if deniedByDisplay then 1 else 0)
    (mistaken < amount ↔ legible = true ∧ valid = true ∧ sameVehicle = true ∧ voidDisplay = true) ∧
    amount - mistaken ≤ 10 := by
  cases legible <;> cases valid <;> cases sameVehicle <;> cases voidDisplay <;>
    simp <;> omega

--@ 14838 | 普通车辆的前后挡泥板要求与轮胎超出时另设防溅挡件的要求互不替代。1949年界与10000磅界分开，写成含端点改动的精确条件 | 4.04(12)(c)只判两项要求，年份为车型年，重量为原额定总重，已独立确定是否按配前后挡泥板设计制造，未审整车
theorem independentFenders (modelYear weight : Nat) (designed extendsOut : Bool) :
    let fenders := 1949 < modelYear ∧ designed = true
    let guards := weight < 10000 ∧ extendsOut = true
    let bothWrong := (1949 ≤ modelYear ∧ designed = true) ∧ (weight ≤ 10000 ∧ extendsOut = true)
    ((bothWrong ∧ ¬ (fenders ∧ guards)) ↔ designed = true ∧ extendsOut = true ∧
      ((modelYear = 1949 ∧ weight ≤ 10000) ∨ (1949 ≤ modelYear ∧ weight = 10000))) ∧
    ((guards ∧ ¬ fenders) ↔
      weight < 10000 ∧ extendsOut = true ∧ (modelYear ≤ 1949 ∨ designed = false)) := by
  grind

--@ 14839 | 同一处特定挡风玻璃损伤若只改所在区域，拒绝结果仅在直径大于一英寸而不超过两英寸时改变。多处独立分支保留 | 固定4.05所列车辆、列明石击等损伤类别和完整十分之一英寸量值，其他视野与破损条款不触发，不判上路安全
theorem glassArea (tenths : Nat) (multiple : Bool) :
    let critical := multiple = true ∨ 10 < tenths
    let outside := multiple = true ∨ 20 < tenths
    (outside → critical) ∧
    ((critical ∧ ¬ outside) ↔ multiple = false ∧ 10 < tenths ∧ tenths ≤ 20) := by
  grind

--@ 14840 | 摩托边车底板孔洞尺寸与危险性劣化两项独立足以触发拒检结论。误并为同时满足，恰在单项成立时漏判 | 4.06(19)(b)取完整百分之一英寸量值。仅有腐蚀未达危险程度不自动命中，其他项通过，只判检验结论
theorem sidecarFloor (hundredths : Nat) (deteriorated hazardous : Bool) :
    let single := 50 < hundredths
    let hazard := deteriorated = true ∧ hazardous = true
    ((single ∨ hazard) ∧ ¬ (single ∧ hazard) ↔
      (50 < hundredths ∧ (deteriorated = false ∨ hazardous = false)) ∨
      (hundredths ≤ 50 ∧ deteriorated = true ∧ hazardous = true)) ∧
    ((hundredths = 50 ∧ (single ∨ hazard)) ↔
      hundredths = 50 ∧ deteriorated = true ∧ hazardous = true) := by
  grind


def saleRemedy (failed price repairs notice returned signedReport : Nat) :=
  failed ≤ 7 ∧ price < 10 * repairs ∧
    max notice (max returned signedReport) ≤ 14

--@ 14841 28116 | 车检七日内不合格与七日内核发拒绝证书区分。其余法定节点满足，规章时间条件附加后改变结果恰在七日内失败而证书较晚核发 | 即时家庭自用、同一买售日、持证站按期检验，排买后事故及滥用等。限条件文字比较，未认定实际允许晚发或可单方强令卖方修车
theorem lemonAidDays (failed issued price repairs notice returned signedReport : Nat)
    (afterFailure : failed ≤ issued) :
    let statute := saleRemedy failed price repairs notice returned signedReport
    let joined := statute ∧ issued ≤ 7
    ((statute ∧ ¬ joined) ↔ failed ≤ 7 ∧ 7 < issued ∧ price < 10 * repairs ∧
       notice ≤ 14 ∧ returned ≤ 14 ∧ signedReport ≤ 14) ∧
    (issued ≤ 7 → failed ≤ 7) ∧
    ((issued = failed) → (statute ↔ joined)) := by
  unfold saleRemedy
  omega

--@ 14841 28116 | 同日拒检发证且买方三项手续均在十四日内，误将修复费用达到一成视为足够，恰多放正好一成。书面约定卖方自费修理另影响退款 | 七日内持证站不合格，价格正、缺陷成因及自用条件具备。仅在买方行使撤销时适用，书面替代方案满足合理时间
theorem remedyAmount (price repairs : Nat) (writtenRepair : Bool)
    (positive : price > 0) :
    let timely := saleRemedy 7 price repairs 14 14 14
    let refund := timely ∧ writtenRepair = false
    ((price ≤ 10 * repairs ∧ ¬ timely) ↔ price = 10 * repairs) ∧
    ((timely ∧ ¬ refund) ↔ price < 10 * repairs ∧ writtenRepair = true) ∧
    (refund → 0 < repairs) := by
  unfold saleRemedy
  grind

--@ 14842 28128 | 单次故意不当放行排放检验的暂停至少180日，待上诉裁决时仅有裁量暂缓。漏掉公共安全条件，仅在已上诉、及时请求且确有公共安全威胁时扩张 | 已给申辩机会，固定非再犯的暂停决定，排撤销措辞歧义。只比名义期间与可请求暂缓条件，不推实际暂停执行天数
theorem suspensionNotStay (appeal timely threat : Bool) (days : Nat) :
    let sanction := 180 ≤ days
    let eligible := sanction ∧ appeal = true ∧ timely = true ∧ threat = false
    let ignoreDanger := sanction ∧ appeal = true ∧ timely = true
    ((ignoreDanger ∧ ¬ eligible) ↔
      180 ≤ days ∧ appeal = true ∧ timely = true ∧ threat = true) ∧
    (days < 180 → ¬ eligible) ∧
    (eligible → appeal = true ∧ 180 ≤ days) := by
  grind

--@ 14843 28128 | 初次资格证明与缴费未代替正式许可。按发证日起一年计算，误从早到的申请周年起停会漏掉两周年间的有效段 | 非退款费用随申请，金额不入此结论。只取已批准、驾照及培训等完备、无暂停或撤销的个人，周年为已换算的有效期终点，使用半开区间
theorem inspectorAnniversary (applied issued evalTime appExpiry issueExpiry : Nat)
    (order : applied ≤ issued ∧ issued < appExpiry ∧ appExpiry ≤ issueExpiry) :
    let licensed := issued ≤ evalTime ∧ evalTime < issueExpiry
    let applicationOnly := applied ≤ evalTime ∧ evalTime < appExpiry
    ((licensed ∧ ¬ applicationOnly) ↔ appExpiry ≤ evalTime ∧ evalTime < issueExpiry) ∧
    ((applicationOnly ∧ ¬ licensed) ↔ applied ≤ evalTime ∧ evalTime < issued) := by
  omega


inductive FeeTask where
  | collectDelivery | collectAnnual | depositDelivery | depositAnnual

def collectionOnly (job : FeeTask) :=
  job = .collectDelivery ∨ job = .collectAnnual

--@ 14292 14293 14294 14295 20059 | 4.01限§2(A)的征收，两笔钱都在征收范围，汇缴义务却不同。非供货人的罐主自缴年费，提货人未付款时供货人仍须汇缴送油费。按供货人一并征收的分歧仅在年费任务 | 私有合格站，非废油、境内、通常应税客户，供货人是货权人兼散装设施业主，非单纯承运人。两种§2(C)入账均非征收，任务全集限定所列四项
theorem collectionRoles (job : FeeTask) (recovered : Bool) :
    let collection := collectionOnly job
    let vendor := collection ∧ job ≠ .collectAnnual
    let owner := job = .collectAnnual
    let remitIfPaid := vendor ∧ recovered = true
    (collection ↔ vendor ∨ owner) ∧ ¬ (vendor ∧ owner) ∧
    ((collection ∧ ¬ vendor) ↔ job = .collectAnnual) ∧
    ((vendor ∧ ¬ remitIfPaid) ↔ job = .collectDelivery ∧ recovered = false) ∧
    ((¬ collection) ↔ job = .depositDelivery ∨ job = .depositAnnual) := by
  cases job <;> cases recovered <;> simp [collectionOnly]

--@ 14292 14293 14294 14295 20059 | 若越过4.01征收范围把受益措辞误当§2(C)独占入账指令，两套账总额逐年相同，三户明细同时相同恰在两流皆零。交通高估额为送油实收与3000万元之小者 | 仅给定同一财政年度实际足额收入，以美元整数为例。合格非废油罐每罐年费250美元，年中停业不折算。假想误账将规章Fund计划映为清理专户。不推定机构这样入账，不采用无指数调整的历史送油费率
theorem ledgerBlindSpot (delivery tanks : Nat) :
    let annual := 250 * tanks
    let clean := min delivery 30000000
    let transport := delivery - 30000000
    let general := annual
    let wrongClean := annual
    let wrongTransport := delivery
    let wrongGeneral := 0
    clean + transport + general = wrongClean + wrongTransport + wrongGeneral ∧
    wrongTransport - transport = clean ∧
    ((wrongClean = clean ∧ wrongTransport = transport ∧ wrongGeneral = general) ↔
      delivery = 0 ∧ tanks = 0) ∧
    ((wrongClean = clean ∧ wrongTransport ≠ transport) ↔
      (0 < delivery ∧ delivery ≤ 30000000 ∧ delivery = 250*tanks) ∨
      (30000000 < delivery ∧ tanks = 120000)) := by
  omega

--@ 14292 14294 20059 | 征收范围外，若把规章交通基金受益语延伸到入账，交通户增量与法定分配同额恰在本次零收或本年前批已达3000万，跨门槛时差额仅为缺口 | 扩张只是假设，财政年度内无退补、跨期或年费混入，金额非负整数美元
theorem crossingBatch (before current : Nat) :
    let traffic := fun total : Nat => total - 30000000
    let delta := traffic (before+current) - traffic before
    let shortfall := 30000000 - before
    (current - delta = min current shortfall) ∧
    ((delta = current) ↔ current = 0 ∨ 30000000 ≤ before) ∧
    ((0 < delta ∧ delta < current) ↔ before < 30000000 ∧ 30000000 < before+current) := by
  dsimp only
  omega


--@ 14292 14294 14295 20059 | 若不区分征收与入账而照搬交通基金受益语，分歧恰限§2(C)送油入账前3000万，绝不限于年费是否缴足 | 按四类任务查询此单位金额在相应阶段是否标为交通基金。rank从1开始，入账流按财政年度同类顺序；征收受益标签不等同拨款
theorem collectionBoundary (job : FeeTask) (rank : Nat) (oneBased : 0 < rank) :
    let benefit := job = .collectDelivery ∨ job = .depositDelivery
    let label := (collectionOnly job ∧ benefit) ∨
      (¬ collectionOnly job ∧ job = .depositDelivery ∧ 30000000 < rank)
    (label → benefit) ∧
    ((benefit ∧ ¬label) ↔ job = .depositDelivery ∧ 1 ≤ rank ∧ rank ≤ 30000000) ∧
    (collectionOnly job → (label ↔ benefit)) := by
  cases job <;> simp [collectionOnly] <;> omega


/- The regulations point to §§ 4, 21, 44. St. 1998 c.87 §§ 1–3
   instead amended §§ 4, 37, 44. The lookup below returns an
   *express entry in a closed set of texts*. No branch licenses
   publication. The direct regulatory rule is not a replacement
   for independent protection under other sections or chapters. -/

def printed (n : Nat) := n = 4 ∨ n = 21 ∨ n = 44
def enacted (n : Nat) := n = 4 ∨ n = 37 ∨ n = 44

--@ 17444 17445 26022 26041 | 转引偏差的实质。在任期已满的既有登记官队列，按印列条号回收的§21续任规则实际命中未被先免且继任者尚未具资格者，却不含§37保密列册例外。按1998法案来源取回的两项结果相反 | 查询限§§4、21、37、44。来源选择对照St.1998 c.87 §§1至3。这是法源检索差异，未主张§21本身失效或§37无约束
theorem enactmentTargets (n : Nat) (removed successor proofFiled : Bool) :
    let holdover := removed = false ∧ successor = false
    let personnel := fun route : Nat → Prop => route n ∧ n = 21 ∧ holdover
    let listException := fun route : Nat → Prop => route n ∧ n = 37 ∧ proofFiled = true
    ((printed n ∧ ¬enacted n) ↔ n = 21) ∧
    ((enacted n ∧ ¬printed n) ↔ n = 37) ∧
    ((personnel printed ∧ ¬personnel enacted) ↔
      n = 21 ∧ removed = false ∧ successor = false) ∧
    ((listException enacted ∧ ¬listException printed) ↔
      n = 37 ∧ proofFiled = true) := by
  dsimp only
  unfold printed enacted
  grind

inductive VoterFile where
  | street | annual | affidavit

def lookupTarget : VoterFile → Nat
  | .street => 4
  | .annual => 37
  | .affidavit => 44

def expressEntry (doc : VoterFile) (evidence participant : Prop) :=
  evidence ∨ (doc ≠ .annual ∧ participant)

--@ 17444 17445 17447 26041 26045 26060 | 三类处于保护期内的证明，若仅跟印列转引，恰好漏掉年度册例外。并入49.04直接文义后，对三种结果的明列检查均恢复。只读规章三路则会漏掉另持有效9A资格的街册与登记宣誓书例外 | 同一合格登记人。年度查询限定§37首句列名例外，街册限定§4(d)，登记宣誓书限定§44。任一无匹配仅表示未命中所列路径，绝非准予公开
theorem threeFiles (doc : VoterFile) (order shelter police acp : Bool) :
    let three := order = true ∨ shelter = true ∨ police = true
    let full := expressEntry doc three (acp = true)
    let byPrint := printed (lookupTarget doc) ∧ full
    let byAct := enacted (lookupTarget doc) ∧ full
    let direct := three
    ((byAct ∧ ¬byPrint) ↔ doc = .annual ∧ three) ∧
    ((byPrint ∨ direct) ↔ byAct) ∧
    ((byAct ∧ ¬direct) ↔
      doc ≠ .annual ∧ acp = true ∧ order = false ∧ shelter = false ∧ police = false) ∧
    (byAct ↔ full) := by
  cases doc <;> simp [lookupTarget,expressEntry,printed,enacted] <;> grind

--@ 21851 21852 26045 26060 | 只按发证日起算而非申请提交日起算四年，误扩张街册和登记宣誓书的项目身份分支，恰在两个截止点之间且无提前终止 | 唯一保护路径为9A。已发证、评估时在发证日之后，输入两个已按历法算出的四年界点，半开区间。命令失效、撤销或失去资格作为已发生法律事实，无续证。持有效项目证件是两种保护路径的身份条件
theorem certifiedWindow (fileEnd certificateEnd now : Nat) (ended : Bool)
    (orderDates : fileEnd ≤ certificateEnd) :
    let participant := now < fileEnd ∧ ended = false
    let shifted := now < certificateEnd ∧ ended = false
    let both := fun valid : Prop =>
      expressEntry .street False valid ∧ expressEntry .affidavit False valid
    ((both shifted ∧ ¬both participant) ↔
      fileEnd ≤ now ∧ now < certificateEnd ∧ ended = false) ∧
    (both participant → both shifted) ∧
    (ended = true → ¬both shifted) := by
  simp [expressEntry]
  grind

--@ 21853 26045 26060 | 即便秘书同时认定无法离开实际地址履职且限法定行政用途，影响的是新建公共记录时接受替代地址的义务，项目参与人的两条保密检查仍分别命中 | 仅州或地方机关新建记录且已出示有效认证，未判是否公开任何字段。无其他证明路径，0或1项认定均不触发4条例外
theorem independentAddresses (needs limited : Bool) :
    let mustAccept := ¬ (needs = true ∧ limited = true)
    let treatsEither := ¬ (needs = true ∨ limited = true)
    let street := expressEntry .street False True
    let affidavit := expressEntry .affidavit False True
    ((mustAccept ∧ ¬treatsEither) ↔ needs ≠ limited) ∧
    ((¬mustAccept ∧ street ∧ affidavit) ↔ needs = true ∧ limited = true) := by
  cases needs <;> cases limited <;> simp [expressEntry]


--@ 16873 16876 | 州多余土地竞争处置，低于评估价与未选最高净现值的两种公示，仅在成交价落在两门槛之间时分离。只采用较小门槛时此区间恰漏报一类 | 历史规则，私方、同资产、同一时点即期现金、可比净现值、已选方案无谈判调整。第一类还须在处置前通知两院筹款委员会，第二类是选择理由。未断言现行授权或一般可处分性
theorem competingNotices (appraisal chosen best : Nat) (available : chosen ≤ best) :
    let noticeValue := chosen < appraisal
    let noticeReason := chosen < best
    let merged := chosen < min appraisal best
    ((noticeValue ∧ ¬ noticeReason) ↔ chosen = best ∧ best < appraisal) ∧
    ((noticeReason ∧ ¬ noticeValue) ↔ appraisal ≤ chosen ∧ chosen < best) ∧
    ((merged ↔ noticeValue ∨ noticeReason) ↔
      chosen < min appraisal best ∨ max appraisal best ≤ chosen) ∧
    ((¬merged ∧ (noticeValue ∨ noticeReason)) ↔
      min appraisal best ≤ chosen ∧ chosen < max appraisal best) := by
  omega

--@ 16873 | 无正式竞争私方转让，即使不低于独立估价也应事先公布非竞争理由。反过来，低价时公布理由仍不能替代差额公告和两院通知 | 法定适格、符合核准再开发方案并已独立估价。所有通知均按处置前有效送达理解。仅2.01两项，排除改变选拔方法另行公示
theorem privateSale (price valuation : Nat) (reason spread house senate : Bool) :
    let gap := price < valuation
    let notify := spread = true ∧ house = true ∧ senate = true
    let sufficient := reason = true ∧ (gap → notify)
    let valueOnly := gap → notify
    ((valueOnly ∧ ¬sufficient) ↔ reason = false ∧ (valuation ≤ price ∨ notify)) ∧
    ((reason = true ∧ ¬sufficient) ↔
      price < valuation ∧ reason = true ∧
      (spread = false ∨ house = false ∨ senate = false)) ∧
    (valuation ≤ price → (sufficient ↔ reason = true)) := by
  grind


/- A reference failure is unknown, never evidence of a release
   entitlement. "missing" means an unresolved answer in a checker.
   "resolvedElsewhere" below quantifies over both truth values that
   an authoritative interpretation might eventually supply. -/
inductive Review where
  | independentBar | unresolved | noBarFromTest
  deriving DecidableEq

def inspectRecord (complete : Prop) [Decidable complete] (resolvedElsewhere : Option Bool) : Review :=
  if ¬ complete then .independentBar else
    match resolvedElsewhere with
    | some true => .independentBar
    | none => .unresolved
    | some false => .noBarFromTest

--@ 26057 | 固定库§9A.8转引未定位，传输禁止审核是否受影响恰由独立文书条件决定。遇签字缺失或四项任一不完整，不论怎样补齐转引仍有独立阻却。全部完整时，把缺号默置否会抹掉未决状态 | 42G½(e)(i)及(ii)，仅二因局部审查。完整均含清楚一致，身份四项均已宣誓或核证。缺号状态和暂不作结论属于核验策略，无一结果授权传输
theorem blockedOrUnknown (signed legalName age home citizen : Bool) :
    let complete := signed = true ∧ legalName = true ∧ age = true ∧
      home = true ∧ citizen = true
    let missing := inspectRecord complete none
    let treatsAsFalse := inspectRecord complete (some false)
    let treatsAsTrue := inspectRecord complete (some true)
    ((missing ≠ treatsAsFalse) ↔ complete) ∧
    ((treatsAsTrue = treatsAsFalse) ↔
      signed = false ∨ legalName = false ∨ age = false ∨ home = false ∨ citizen = false) ∧
    (missing = .independentBar ∨ missing = .unresolved) ∧
    (missing = .unresolved → treatsAsTrue ≠ treatsAsFalse) := by
  dsimp only [inspectRecord]
  split <;> simp_all <;> grind

def indexed9A (n : Nat) := 1 ≤ n ∧ n ≤ 7

--@ 26057 26093 21851 | §65(b)(vi)指定的9A.2项目参与人交互登记程序题可独立解析。即使传输因材料问题已被阻止，42G½(f)(iv)的保密规则制订转引仍待补证。只记录实际决定分歧将遗漏几项 | 三个交叉引用各计一次，不把两处同号当两个缺失条文。固定页目1至7，非断言历来无第8条。规则制订事项与个案阻却分层，不把参加项目资格当已登记
theorem unresolvedEdges (complete participant interacts : Bool) :
    let unresolved := fun n : Nat => if 1 ≤ n ∧ n ≤ 7 then 0 else 1
    let audit := unresolved 8 + unresolved 8 + unresolved 2
    let decisions := if inspectRecord (complete = true) none =
      inspectRecord (complete = true) (some false) then 0 else 1
    let registrationMatter := indexed9A 2 ∧ participant = true ∧ interacts = true
    ((registrationMatter ∧ ¬indexed9A 8) ↔ participant = true ∧ interacts = true) ∧
    ((audit - decisions = 2) ↔ complete = false) ∧
    ((audit - decisions = 1) ↔ complete = true) := by
  cases complete <;> simp [inspectRecord,indexed9A]


--@ 17790 17791 17792 17793 | 适用第176J章的承保人及处理入保的代理人。期外个人计划拒绝通知已收到，30日申请窗与下轮开放前30日内免强制审查窗可重合。误把后者当禁交会漏掉哪些人 | 仅此路径，申请人已先行向承保人申请，表格及拒绝通知副本齐。当日送达、两端日期化为自然日序、下轮开放尚未开始，按不超过30日含界。无核准结论
theorem applicationWindow (under176J resident individual outside direct processor : Bool)
    (sinceRefusal untilOpen : Nat) (future : 0 < untilOpen) :
    let carrier := under176J = true ∧ (direct = true ∨ processor = true)
    let applicant := resident = true ∧ individual = true ∧ outside = true
    let mayApply := carrier ∧ applicant ∧ sinceRefusal ≤ 30
    let optionalReview := untilOpen ≤ 30
    let wrong := mayApply ∧ ¬ optionalReview
    ((mayApply ∧ ¬wrong) ↔
     under176J = true ∧ (direct = true ∨ processor = true) ∧
     resident = true ∧ individual = true ∧ outside = true ∧
     sinceRefusal ≤ 30 ∧ 1 ≤ untilOpen ∧ untilOpen ≤ 30) ∧
    (60 < sinceRefusal + untilOpen → (wrong ↔ mayApply)) ∧
    (sinceRefusal + untilOpen ≤ 30 → ¬wrong) := by
  grind

--@ 17790 17791 17792 17795 17796 | 两个30日时钟分别从收到拒绝和收到批准起算。即使及时申请，通知原承保人可迟延。每年4月1日向患者保护办公室提供联系信息不以当年有人获准为前提 | 适用176J的直接承保人，期外个人计划且确实获准，时序和日期以自然日序给定。只比年度资料报送与通知履行，不推失权或逾期拒保
theorem threeClocks (denial sent granted notice contact aprilFirst : Nat)
    (timing : denial ≤ sent ∧ sent ≤ granted ∧ granted ≤ notice)
    (inTime : sent ≤ denial+30) :
    let noticeOk := notice ≤ granted + 30
    let collapsed := notice ≤ denial + 30
    let report := contact ≤ aprilFirst
    ((noticeOk ∧ ¬collapsed) ↔ denial+30 < notice ∧ notice ≤ granted+30) ∧
    (collapsed → noticeOk) ∧
    ((report ∧ ¬noticeOk) ↔ contact ≤ aprilFirst ∧ granted+30 < notice) ∧
    (notice ≤ sent → noticeOk ∧ collapsed) ∧
    (denial+30 < granted → ¬collapsed) := by
  omega

--@ 17790 17791 17796 | 4.001对适用176J的全部承保人，4.070每年提供资料。若只对当年办过豁免者跟催，会漏掉没案件且迟报的适用承保人；仅按机构类型而不核该法适用性又会多标哪些主体 | 固定直接承保机构类别，按4.001明示范围审计。未进入此范围不意味无别项报告责任。假定已知完整年度联系人资料实际提交日
theorem dormantCarrier (under176J handled : Bool) (arrival deadline : Nat) :
    let late := deadline < arrival
    let specific := under176J = true ∧ late
    let casesOnly := specific ∧ handled = true
    (casesOnly → specific) ∧
    ((specific ∧ ¬casesOnly) ↔ under176J = true ∧ handled = false ∧ deadline < arrival) ∧
    ((late ∧ ¬specific) ↔ under176J = false ∧ deadline < arrival) ∧
    ((late ↔ casesOnly) ↔ arrival ≤ deadline ∨ (under176J = true ∧ handled = true)) := by
  grind


/- Accessible vehicles and pedestrian routes. -/
--@ 14862 14867 14868 | 原超十人座校车加装轮椅设备后联邦分类成为多用途车，7.07保留校车规则。误用改装后标签排除时，四类轮椅设备缺陷任一成立均会漏掉7.08的停运标识检查 | 原车生产在1989年1月1日之后、适格校车、符合7.07改装条件。设有应备设施，获授权检查员发现的四项事实分列，未评价其他停运原因、豁免或实际安全
theorem accessibleClass (beforeSeats : Nat) (originalBus converted authorized : Bool)
    (liftFault leak securement restraintFault : Bool) :
    let currentBus := originalBus = true ∧ converted = false
    let retained := originalBus = true ∧ 10 < beforeSeats ∧ converted = true
    let finding := liftFault = true ∨ leak = true ∨ securement = true ∨ restraintFault = true
    let label := (currentBus ∨ retained) ∧ authorized = true ∧ finding
    let currentOnly := currentBus ∧ authorized = true ∧ finding
    (currentOnly → label) ∧
    ((label ∧ ¬currentOnly) ↔
      10 < beforeSeats ∧ originalBus = true ∧ converted = true ∧ authorized = true ∧
      ¬(liftFault = false ∧ leak = false ∧ securement = false ∧ restraintFault = false)) ∧
    (converted = false → (currentOnly ↔ label)) := by
  grind

--@ 14867 14868 | 原校车改装须由原厂或获授权代表实施方可能获认可。原厂路径通过仍可因任一独立缺陷触发停运，反过来未发现这四类缺陷不能补正改装主体 | 确需认可的结构改装，原车满足联邦标准，授权检查员检查。仅比较改装主体必要条件与第23项停运触发，非认可充分条件
theorem converterCheck (manufacturer agent lift leak securing belts : Bool) :
    let gate := manufacturer = true ∨ agent = true
    let label := lift = true ∨ leak = true ∨ securing = true ∨ belts = true
    let ignoresPostCheck := gate
    let eitherOnly := gate ∨ ¬label
    let both := gate ∧ ¬label
    ((ignoresPostCheck ∧ ¬both) ↔ gate ∧ label) ∧
    ((eitherOnly ∧ ¬both) ↔
      (gate ∧ label) ∨ (manufacturer = false ∧ agent = false ∧ ¬label)) ∧
    (lift = false ∧ leak = false →
      ((ignoresPostCheck ∧ ¬both) ↔ gate ∧ (securing = true ∨ belts = true))) := by
  grind

--@ 15246 15247 | 交叉口附近，短时实际接送乘客的横道例外不能移到坡道的独立停车禁项。若残障牌照或证件也被错误迁入，何种情形会漏掉全部两路检查 | 固定自愿瞬时停车、在适用道路、无避让或服从指令，若有坡道则在坡道正前且离交叉口不足20英尺。横道仅取路缘及地界线在交叉口的连续延伸部分或明确人行横道标线。排除其他横道标示
theorem curbRamp (ramp loading projection marked hp : Bool) :
    let crosswalk := projection = true ∨ marked = true
    let cross := crosswalk ∧ loading = false
    let access := ramp = true
    let either := cross ∨ access
    let importPassenger := cross ∨ (access ∧ ¬(crosswalk ∧ loading = true))
    let importPermit := cross ∨ (access ∧ hp = false)
    ((either ∧ ¬importPassenger) ↔
      ramp = true ∧ loading = true ∧ crosswalk) ∧
    ((either ∧ ¬importPermit) ↔
      ramp = true ∧ hp = true ∧ (loading = true ∨ (projection = false ∧ marked = false))) ∧
    (ramp = true → either) := by
  cases ramp <;> cases loading <;> cases projection <;> cases marked <;> cases hp <;> simp

--@ 15247 15249 | 若坡道违规已被认定，单看5.504列举项不要求另设拖车标志。坡道离交叉口明确较远时，其本身标示条件同拖车一般标牌要求分开。道路横道标线可满足前者 | 固定DCR管辖内实际自愿停止、无其他豁免。near已核近20英尺内，反值仅限显著较远。按5.504标题匹配，代码28非5.502(26)段号。只核标志门槛，不推实际拖车
theorem twoSignTests (near marked rampSign towSign : Bool) :
    let underlying := near = true ∨ marked = true ∨ rampSign = true
    let towGeneral := underlying ∧ towSign = true
    let rampListed := underlying
    ((rampListed ∧ ¬towGeneral) ↔
     towSign = false ∧ (near = true ∨ marked = true ∨ rampSign = true)) ∧
    (near = false ∧ rampSign = false →
      ((rampListed ∧ ¬towGeneral) ↔ marked = true ∧ towSign = false)) ∧
    ((towSign = true ∧ ¬rampListed) ↔
      towSign = true ∧ near = false ∧ marked = false ∧ rampSign = false) := by
  grind


--@ 15247 15248 15249 | 罚表和拖车列举的违规代码不能按5.502段号索引。段25残障车位对应27，段26坡道对应28。误配26会把坡道误归雪灾并少计20美元，但无标志拖移的列举仍会偶然相同 | 固定原表历史版、均已成立且分别为单一事项，只比罚表与无标志列举，无实际处罚、拖移或累计结论。没有代码25表项，缺失与零额分开
theorem codeCollision (nRamp nSpace : Nat) :
    let proper := 50 * nRamp + 5 * nSpace
    let mistakenKnown := 30 * nRamp
    let unresolvedSpace := nSpace
    let listed := fun code : Nat => code = 26 ∨ code = 28
    (proper - mistakenKnown = 20 * nRamp + 5 * nSpace) ∧
    (unresolvedSpace = 0 → (proper = mistakenKnown ↔ nRamp = 0)) ∧
    (0 < nRamp → 20 ≤ proper - mistakenKnown) ∧
    (listed 28 ∧ listed 26 ∧ ¬listed 27) := by
  dsimp only
  omega

--@ 17049 17058 | 有限合伙名称中拟用有限合伙人姓氏。先有商号例外与同姓普通合伙人例外并列。若把仅被接纳而未在证书列名者视为普通合伙人，恰在前一路不成立又有这种同姓者时漏报 | 麻州有限合伙，不改变组织资格，唯一同姓普通合伙人候选与有限合伙人不同。固定后者已根据协议成为有限合伙人，仅审这一姓氏来源
theorem sameSurname (shared accepted onCertificate earlier : Bool) :
    let gp := accepted = true ∧ onCertificate = true
    let correct := earlier = true ∨ (shared = true ∧ gp)
    let byAgreement := earlier = true ∨ (shared = true ∧ accepted = true)
    let byFile := earlier = true ∨ (shared = true ∧ onCertificate = true)
    ((byAgreement ∧ ¬correct) ↔ earlier = false ∧ shared = true ∧
      accepted = true ∧ onCertificate = false) ∧
    ((byFile ∧ ¬correct) ↔ earlier = false ∧ shared = true ∧
      accepted = false ∧ onCertificate = true) ∧
    ((byAgreement ∧ byFile) ↔ correct) := by
  cases shared <;> cases accepted <;> cases onCertificate <;> cases earlier <;> simp


--@ 9729 9731 9734 | 既有两委员会可按合计覆盖保留，无须单一委员会包办。对风险分析与患者沟通两项，误设必须有一家包办恰漏掉分工互补的两种情形。每个承担职责的董事会级委员会须各有治理机构成员 | 2012版，医院已有两委员会均由治理机构选择，其他全部功能和书面方案、资源及同业评议条件均通过。所选两类工作限治理机构已纳入委员会任务者。只是保留条件切面，非全部许可合规
theorem divideFunctions (riskA patientA riskB patientB : Bool) (membersA membersB : Nat) :
    let staffed := 1 ≤ membersA ∧ 1 ≤ membersB
    let together := (riskA = true ∨ riskB = true) ∧
      (patientA = true ∨ patientB = true)
    let solo := (riskA = true ∧ patientA = true) ∨ (riskB = true ∧ patientB = true)
    let distributed := staffed ∧ together
    let oneBody := staffed ∧ solo
    (oneBody → distributed) ∧
    ((distributed ∧ ¬oneBody) ↔
      staffed ∧ ((riskA = true ∧ patientA = false ∧ riskB = false ∧ patientB = true) ∨
      (riskA = false ∧ patientA = true ∧ riskB = true ∧ patientB = false))) ∧
    ((together ∧ 2 ≤ membersA + membersB ∧ ¬distributed) ↔
      together ∧ ((membersA = 0 ∧ 2 ≤ membersB) ∨ (membersB = 0 ∧ 2 ≤ membersA))) := by
  cases riskA <;> cases riskB <;> cases patientA <;> cases patientB <;> simp <;> omega

--@ 9729 9731 9734 | 各委员会单独可承担的两项任务组合在合计审查和要求一家包办的两套模型中完全相同，两个委员会的联合安排却有严格增量 | 两个委员会各有治理机构成员，既有体系的其他全部条件满足。变量只指两类任务的承担，分别给出投影见证与具体联合反例，不推定实际采用错误审查
theorem committeeProjection (r p : Bool) :
    let aggregate := fun a b c d : Bool => (a = true ∨ c = true) ∧ (b = true ∨ d = true)
    let single := fun a b c d : Bool =>
      (a = true ∧ b = true) ∨ (c = true ∧ d = true)
    ((∃ c d, aggregate r p c d) ↔ (∃ c d, single r p c d)) ∧
    ((∃ a b, aggregate a b r p) ↔ (∃ a b, single a b r p)) ∧
    aggregate true false false true ∧ ¬single true false false true := by
  exact ⟨⟨fun _ => ⟨true,true,Or.inr ⟨rfl,rfl⟩⟩,
          fun _ => ⟨true,true,Or.inr rfl,Or.inr rfl⟩⟩,
         ⟨fun _ => ⟨true,true,Or.inl ⟨rfl,rfl⟩⟩,
          fun _ => ⟨true,true,Or.inl rfl,Or.inl rfl⟩⟩,
         ⟨Or.inl rfl,Or.inr rfl⟩,by simp⟩


/- Uniform standards and separate requests, assuming one baseline
   item has already been identified as applicable to both requests. -/
--@ 18146 18150 18151 18153 | 同一69T大型项目有州与地方各一必需许可时，经核同一最低基线项目两边均适用。只查合并材料中曾出现会漏掉恰一份未覆盖。逐份提供不要求复制同一文件 | 限2026年7月1日起提出的申请，逐份覆盖可由有效交叉索引完成。未延伸至69V；只审13.05(1)(a)5与(b)5材料，13.06实质重要性和最终决定另判
theorem eachRequest (effective applicable filed : Nat)
    (state localRequest sharedReference : Bool) (first : effective < applicable) :
    let stateOK := state = true ∨ sharedReference = true
    let localOK := localRequest = true ∨ sharedReference = true
    let omissions := applicable ≤ filed ∧ ¬(stateOK ∧ localOK)
    let aggregateOmission := applicable ≤ filed ∧ ¬(stateOK ∨ localOK)
    let premature := effective ≤ filed ∧ ¬(stateOK ∧ localOK)
    ((omissions ∧ ¬aggregateOmission) ↔
      applicable ≤ filed ∧ sharedReference = false ∧ state ≠ localRequest) ∧
    ((premature ∧ ¬omissions) ↔
      effective ≤ filed ∧ filed < applicable ∧ sharedReference = false ∧
      (state = false ∨ localRequest = false)) ∧
    (omissions → premature) ∧ (sharedReference = true → ¬omissions) := by
  cases state <;> cases localRequest <;> cases sharedReference <;> simp <;> omega

--@ 18146 18150 18151 18153 | 对适用的申请，如最低基线引用规范在申请后变动一次，按提交日而非完整性判定日冻结时，版本分歧只在提交后至判定日间，若初次书面判定及时则最长30日 | 980 CMR 13.08附件2第一节2026年12月18日版，固定该指引适用期内、初次书面判断、无修补、续期或过渡例外。change为假设单一引用标准的生效日，不是断言确有修订，日期按影响先后已归一
theorem baselineDate (applicable filed determined change : Nat)
    (dates : applicable ≤ filed ∧ filed ≤ determined ∧ determined ≤ filed + 30) :
    let wrongNew := change ≤ filed
    let timelyNew := change ≤ determined
    ((timelyNew ∧ ¬wrongNew) ↔ filed < change ∧ change ≤ determined) ∧
    (wrongNew → timelyNew) ∧
    (timelyNew ∧ ¬wrongNew → 1 ≤ change - filed ∧ change - filed ≤ 30) ∧
    (change ≤ applicable ∨ filed + 30 < change → (wrongNew ↔ timelyNew)) := by
  omega

--@ 17592 17593 17596 17597 17600 38463 | 个人家庭保费分期费率听证，三法定席位可由各自指定人担任。若把程序篇臆作仅本人到场，漏计法定多数恰在本人不足两席而补入指定人后达两席时。即使没有当事人申请也可能由董事会通知开会 | 单一法定席只计一人，已通知全体利害关系人，公开制定规则听证，假定其余程序充分。1.09保留上位法权限而非独立扩权，非表决通过条件
theorem hearingSeats (officials delegates : Nat) (selfInitiated petition : Bool)
    (capacity : officials + delegates ≤ 3) :
    let called := selfInitiated = true ∨ petition = true
    let quorum := 3 < 2 * (officials + delegates)
    let withoutDelegates := 3 < 2 * officials
    let available := called ∧ quorum
    let reduced := called ∧ withoutDelegates
    ((available ∧ ¬reduced) ↔
      called ∧ officials < 2 ∧ 2 ≤ officials + delegates) ∧
    ((available ∧ petition = false) ↔
      selfInitiated = true ∧ petition = false ∧ 2 ≤ officials+delegates) ∧
    (reduced → available) ∧
    (available → officials + delegates = 2 ∨ officials + delegates = 3) := by
  cases selfInitiated <;> cases petition <;> simp <;> omega


--@ 17524 17534 30080 17049 | 商标申请书要求合伙组织列出普通合伙人姓名，复数用语兼指单数。身为唯一普通合伙人的姓名已提供时，若申报表硬性要求两人便会误拒，反向只给第一人也不能替代完整栏位 | 固定依法成立的麻州有限合伙，有至少一名有限合伙人，名称各异且提交的是普通合伙人姓名的不重复子集，无上下文排除。只看该栏，不推注册核准
theorem solePartner (total named : Nat) (existsGP : 1 ≤ total) (subset : named ≤ total) :
    let complete := named = total
    let literalPlural := complete ∧ 2 ≤ named
    let firstOnly := 1 ≤ named
    ((complete ∧ ¬literalPlural) ↔ named = 1 ∧ total = 1) ∧
    ((firstOnly ∧ ¬complete) ↔ 1 ≤ named ∧ named < total) ∧
    ((literalPlural ↔ firstOnly) ↔ named = 0 ∨ (named = total ∧ 2 ≤ total)) ∧
    (complete → firstOnly) := by
  omega

--@ 17524 17532 17534 30269 | 单件商标申请对实际使用的多个类别可逐类申报。对类别数和实际已列类别数，若把单件只许一类或按单件只收一次费合并实施，精确漏计为每个额外类别50美元 | 非传真正常申请，无上下文排除。章内单复数互含须服从§10逐项授权及62.13(1)(g)各类列明。此处不把多类等同多件商标或多份费用之外的义务
theorem classFee (classes listed : Nat) (inUse : 1 ≤ classes) (distinct : listed ≤ classes) :
    let itemized := listed = classes
    let oneClass := itemized ∧ listed = 1
    let expected := 50 * classes
    ((itemized ∧ ¬oneClass) ↔ classes = listed ∧ 2 ≤ listed) ∧
    ((expected = 50) ↔ classes = 1) ∧
    (expected - 50 = 50*(classes-1)) ∧
    (oneClass → listed = 1 ∧ expected = 50) ∧
    (50 * listed ≤ expected) := by
  omega

/- New grants under c.110H only. No old proceedings, unexpired
   carryovers, partial cancellations or competing grounds here. -/
--@ 17547 17548 17537 17540 30281 30283 30284 | 64.06旧号在章名替换后若仍按第8条查注销依据，命中的是记录公开。新章以§9(a)(2)核未续展注销，错误沿用旧章十年期恰在第五至第十周年之间漏判到期；仅改年限仍不能修好错误条号 | 2006 c.195 §§1、2、5，固定新制登记未续展、无其他注销事由，日期用已折算届满月数，界点按届满后状态。旧登记和在途案件明确排除，未假定注册机关真这样处理
theorem obsoleteIndex (elapsed : Nat) :
    let expired := fun term : Nat => 12*term ≤ elapsed
    let sectionHasNonrenewal := fun n : Nat => n = 9
    let expected := sectionHasNonrenewal 9 ∧ expired 5
    let replaceChapterOnly := sectionHasNonrenewal 8 ∧ expired 10
    let repairTermOnly := sectionHasNonrenewal 8 ∧ expired 5
    let repairIndexOnly := sectionHasNonrenewal 9 ∧ expired 10
    ((expected ∧ ¬repairIndexOnly) ↔ 60 ≤ elapsed ∧ elapsed < 120) ∧
    ((expected ∧ ¬repairTermOnly) ↔ 60 ≤ elapsed) ∧
    ((replaceChapterOnly ↔ expected) ↔ elapsed < 60) ∧
    (repairIndexOnly → expected) := by
  dsimp only
  omega

--@ 17548 17540 30283 30284 | 新章§9要求注销的自愿请求路径另列在案受让人。旧号的同号替代§8不能命中任一注销请求。只查现规章第62.19(1)登记人字样则会遗漏哪一类明确依据 | 仅比较自愿请求的明示主体检索。申请合格、请求已由秘书收到，受让人另非登记人时分歧才出现。不推定二者常有分离、规章排他或行政机关拒绝；新法下无在途过渡
theorem cancellationRequester (owner assignee received : Bool) :
    let stated := received = true ∧ (owner = true ∨ assignee = true)
    let oldNumber := (8 : Nat) = 9 ∧ stated
    let namedInRule := received = true ∧ owner = true
    ((stated ∧ ¬namedInRule) ↔
      received = true ∧ owner = false ∧ assignee = true) ∧
    ((stated ↔ oldNumber) ↔
      received = false ∨ (owner = false ∧ assignee = false)) ∧
    ((namedInRule ∧ ¬oldNumber) ↔ received = true ∧ owner = true) := by
  cases owner <;> cases assignee <;> cases received <;> simp


--@ 17592 17593 17596 17597 17600 38463 | 以1.09保留的§162B个人等分期保险费率权力为起点，程序规定加“多数董事会在场”不能抹去法定代表，也不能把普通听证等同公开听证。即便假想只准本人，缺少公开听证时两种审核会碰巧相同 | 固定获合理通知、董事会已决定召集并完成规则听证。目的、席位数、公开性和公平无歧视要求分列。仅核§162B特定标准的部分必要条件，非完整定价或审批
theorem preservedBoard (personal publicHearing equitable fair : Bool)
    (officials designees : Nat) (slots : officials + designees ≤ 3) :
    let otherTerms := personal = true ∧ equitable = true ∧ fair = true
    let board := 3 < 2*(officials + designees)
    let power := otherTerms ∧ publicHearing = true ∧ board
    let restricted := otherTerms ∧ publicHearing = true ∧ 3 < 2*officials
    let expanded := otherTerms ∧ board
    (restricted → power) ∧ (power → expanded) ∧
    ((power ∧ ¬restricted) ↔
      otherTerms ∧ publicHearing = true ∧
      ((officials = 1 ∧ (designees = 1 ∨ designees = 2)) ∨
       (officials = 0 ∧ (designees = 2 ∨ designees = 3)))) ∧
    ((expanded ∧ ¬power) ↔
      otherTerms ∧ publicHearing = false ∧ 2 ≤ officials+designees) ∧
    (publicHearing = false → (restricted ↔ power)) := by
  cases personal <;> cases publicHearing <;> cases equitable <;> cases fair <;> simp <;> omega

--@ 17537 17540 30281 30284 | 现行标记注销中的在先联邦注册混淆分支，若登记人证明覆盖本州的同时注册，保护仅消除本分支。另有独立注销裁判时不可错误外推豁免 | 限新制该州内地区，在先联邦注册早于本案申请、未放弃、混淆及高等法院认定均含在confusion，其它事由仅取独立注销令和首次五年到期未续；有续展者仍在续展期内。未消灭普通法权利
theorem concurrentRegistration (confusion concurrent order : Bool)
    (elapsed : Nat) (renewed : Bool) :
    let against := confusion = true ∧ concurrent = false
    let independent := order = true ∨ (60 ≤ elapsed ∧ renewed = false)
    let decisive := against ∨ independent
    let broad := (confusion = true ∨ independent) ∧ concurrent = false
    let omitException := confusion = true ∨ independent
    ((decisive ∧ ¬broad) ↔ concurrent = true ∧ independent) ∧
    ((omitException ∧ ¬decisive) ↔
      confusion = true ∧ concurrent = true ∧ order = false ∧
      (elapsed < 60 ∨ renewed = true)) ∧
    (independent → (decisive ↔ omitException)) := by
  cases confusion <;> cases concurrent <;> cases order <;> cases renewed <;> simp <;> omega

end MA.Safeguards72

#print axioms MA.Safeguards72.twoComplaintTracks
#print axioms MA.Safeguards72.showCauseConference
#print axioms MA.Safeguards72.renewalSchedules
#print axioms MA.Safeguards72.receiptWindows
#print axioms MA.Safeguards72.reinstatementPaths
#print axioms MA.Safeguards72.ethicsRoutes
#print axioms MA.Safeguards72.bridgeConflict
#print axioms MA.Safeguards72.aviationAppearance
#print axioms MA.Safeguards72.reportByOperator
#print axioms MA.Safeguards72.separateFalsehoods
#print axioms MA.Safeguards72.preferencesNotPayment
#print axioms MA.Safeguards72.formByMail
#print axioms MA.Safeguards72.financingNotTag
#print axioms MA.Safeguards72.monthlyReport
#print axioms MA.Safeguards72.retiredService
#print axioms MA.Safeguards72.participatingAgency
#print axioms MA.Safeguards72.reenrollHarbor
#print axioms MA.Safeguards72.collectedFields
#print axioms MA.Safeguards72.annualReplacement
#print axioms MA.Safeguards72.twoPayors
#print axioms MA.Safeguards72.entryNotTransfer
#print axioms MA.Safeguards72.hearingAndDebt
#print axioms MA.Safeguards72.prepaidEnforcement
#print axioms MA.Safeguards72.credentialsSurvive
#print axioms MA.Safeguards72.failureIsNotSuspension
#print axioms MA.Safeguards72.replacementSticker
#print axioms MA.Safeguards72.independentFenders
#print axioms MA.Safeguards72.glassArea
#print axioms MA.Safeguards72.sidecarFloor
#print axioms MA.Safeguards72.lemonAidDays
#print axioms MA.Safeguards72.remedyAmount
#print axioms MA.Safeguards72.suspensionNotStay
#print axioms MA.Safeguards72.inspectorAnniversary
#print axioms MA.Safeguards72.collectionRoles
#print axioms MA.Safeguards72.ledgerBlindSpot
#print axioms MA.Safeguards72.crossingBatch
#print axioms MA.Safeguards72.collectionBoundary
#print axioms MA.Safeguards72.enactmentTargets
#print axioms MA.Safeguards72.threeFiles
#print axioms MA.Safeguards72.certifiedWindow
#print axioms MA.Safeguards72.independentAddresses
#print axioms MA.Safeguards72.competingNotices
#print axioms MA.Safeguards72.privateSale
#print axioms MA.Safeguards72.blockedOrUnknown
#print axioms MA.Safeguards72.unresolvedEdges
#print axioms MA.Safeguards72.applicationWindow
#print axioms MA.Safeguards72.threeClocks
#print axioms MA.Safeguards72.dormantCarrier
#print axioms MA.Safeguards72.accessibleClass
#print axioms MA.Safeguards72.converterCheck
#print axioms MA.Safeguards72.curbRamp
#print axioms MA.Safeguards72.twoSignTests
#print axioms MA.Safeguards72.codeCollision
#print axioms MA.Safeguards72.sameSurname
#print axioms MA.Safeguards72.divideFunctions
#print axioms MA.Safeguards72.committeeProjection
#print axioms MA.Safeguards72.eachRequest
#print axioms MA.Safeguards72.baselineDate
#print axioms MA.Safeguards72.hearingSeats
#print axioms MA.Safeguards72.solePartner
#print axioms MA.Safeguards72.classFee
#print axioms MA.Safeguards72.obsoleteIndex
#print axioms MA.Safeguards72.cancellationRequester
#print axioms MA.Safeguards72.preservedBoard
#print axioms MA.Safeguards72.concurrentRegistration
