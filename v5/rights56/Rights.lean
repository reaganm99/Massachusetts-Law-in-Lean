import Std
namespace MA.Rights56

/- I. A two-week schedule for an eligible individual, no holidays,
   suspensions or pressure. One usable in-person opportunity per slot.
   Monday starts the administrative week. All weekdays are evenings.
   Early = Monday, Tuesday, Saturday. Late = Friday, Saturday, Sunday. -/
def patternDays (late : Bool) : List Nat :=
  if late then [0,0,0,0,1,1,1] else [1,1,0,0,0,1,0]

abbrev institutional (late : Bool) (duration : Nat) :=
  (patternDays late).sum ≥ 3 ∧ ((patternDays late).take 5).sum ≥ 1 ∧
  ((patternDays late).drop 5).sum ≥ 1 ∧ 3≤duration ∧ duration≤4

def rolling (a b : Bool) : Bool :=
  (List.range 8).all fun start =>
    decide (2 ≤ ((((patternDays a ++ patternDays b).drop start).take 7).sum))

--@ 33765 1142 1144 | 普通州设施每次三小时，两种周表每周均达三时段且有工作日晚及周末，当面机会却恰在先早后晚时违反任意七日两次下限 | 只检周一为首的两个行政周，七日按连续自然日读，每时段本人确可用一次，无节假日、特殊组或暂停，未断言机构实际排班
theorem weeklyVsRolling (a b : Bool) :
    institutional a 3 ∧ institutional b 3 ∧
    (rolling a b=false ↔ a=false ∧ b=true) ∧
    ((((patternDays false ++ patternDays true).drop 2).take 7).sum)=1 := by
  cases a <;> cases b <;> decide

abbrev scheduleAllowed (joint a b : Bool) :=
  joint=false ∨ rolling a b=true

--@ 33765 1142 1144 | 加入任意七日测试不删任何一个单周选项，却把四种周表配对严格减为三种 | 分析同一现行法内部约束的增量，不是历史改革或实际违例，范围限上两种周表与十四日窗口
theorem projectionLoss (x : Bool) :
    (∃ y, scheduleAllowed true x y) ∧ (∃ y, scheduleAllowed true y x) ∧
    scheduleAllowed false false true ∧ ¬scheduleAllowed true false true := by
  refine ⟨⟨x,?_⟩, ⟨x,?_⟩, ?_, ?_⟩ <;> cases x <;> decide

abbrev usualPeriods (n : Nat) (evening weekend : Bool) :=
  3≤n ∧ evening=true ∧ weekend=true
abbrev specialNeeds (special maximum lost : Bool) :=
  (special=true ∨ maximum=true) ∧ lost=false
abbrev countyHours (evening weekend : Bool) := evening=true ∨ weekend=true

--@ 1144 1146 1454 | 州普通周的晚间及周末为并列条件，县书面计划的时段用择一，州最高戒备或特殊组另条重设两项 | 无节日，州特殊组排除暂停探视制裁，县计划还须尽量扩大时数且本测试不能替代法定七日保障
theorem separateRules (e w m : Bool) :
    (countyHours e w ∧ ¬usualPeriods 3 e w ↔ e≠w) ∧
    specialNeeds m true false ∧ specialNeeds true m false ∧
    ¬specialNeeds false false false ∧ ¬specialNeeds true false true := by
  cases e <;> cases w <;> cases m <;> decide

abbrev mustKeepVisits (eligible temporary cause : Bool) :=
  eligible=true ∧ ¬(temporary=true ∧ cause=true)
abbrev misleadingCount (physical video : Nat) :=
  2 ≤ physical+video ∧ physical < 2
abbrev videoProgram (written safe monitored : Bool) :=
  written=true ∧ safe=true ∧ monitored=true

--@ 33765 1154 | 合规视频不能替代面对面探访，错误合并次数仅会误放零次加至少两次或一次加至少一次视频的七日窗口 | 限适格、无正当理由临时暂停的情形，视频方案另须书面、安全与监管，法定计数只取机会，未判断其余不合理限制
theorem noSubstitution (n v : Nat) (c : Bool) :
    (misleadingCount n v ↔ (n=0 ∧ 2≤v) ∨ (n=1 ∧ 1≤v)) ∧
    mustKeepVisits true false c ∧ mustKeepVisits true true false ∧
    ¬mustKeepVisits true true true ∧
    videoProgram true true true ∧ ¬videoProgram true false true := by
  simp [misleadingCount, mustKeepVisits, videoProgram]
  omega

abbrev ordinaryRoom (adults : Nat) (relaxed supervised fits : Bool) :=
  adults≤(if relaxed then 4 else 2) ∧ supervised=true ∧ fits=true
abbrev listing (adults : Nat) (overrideGranted : Bool) :=
  adults≤20 ∨ overrideGranted=true

--@ 1144 1147 | 普通成人名单上限二十与同时入室两人不同，低戒备准许四人只在三至四人时放宽，儿童另核监督及空间 | 仅所列成人全齐到且获准入内者，未启用名单个案例外，低戒备或释放前单位已行使宽放权限，儿童另有特别要求
theorem listVsVisit (n : Nat) :
    (listing n false ∧ ¬ordinaryRoom n false true true ↔ 3≤n ∧ n≤20) ∧
    (ordinaryRoom n true true true ∧ ¬ordinaryRoom n false true true ↔ 3≤n ∧ n≤4) ∧
    ¬ordinaryRoom 1 true false true ∧ ¬ordinaryRoom 1 false true false := by
  simp [listing, ordinaryRoom]
  omega

abbrev entryRule (stateFacility excluded : Bool) :=
  stateFacility=true ∧ excluded=false
abbrev replacementPolicy (inconsistent retained : Bool) :=
  inconsistent=true ∧ retained=false
abbrev conduct (secure respectful : Bool) := secure=true ∧ respectful=true

--@ 1138 1139 1140 | 州普通机构的公众参访既适用安全管理又须尊重访客，三所另规设施例外；旧探访政策相抵才撤，律师等四套规定明保留 | 限准外部参加的参访或活动，例外是另立规则，尊重义务与是否创设私人诉权分离
theorem applicability (x k : Bool) :
    (entryRule true x ∧ ¬conduct true k ↔ x=false ∧ k=false) ∧
    ¬entryRule false false ∧ replacementPolicy true false ∧
    ¬replacementPolicy true true ∧ ¬replacementPolicy false false := by
  simp [entryRule, conduct, replacementPolicy]

abbrev stored (central localFile library : Bool) :=
  central=true ∧ localFile=true ∧ library=true
abbrev specificNotice (request provided board both : Bool) :=
  (request=true → provided=true) ∧ board=true ∧ both=true

--@ 1141 1143 1455 | 在中央及机构和图书馆备有州规章并不免依请求提供机构探访细则，州禁带告示需英西两语；县另有张贴、翻译及应索给册义务 | 分别取州入口告示与县接待处规则，县适用西语的事实固定，双语仅测所列语言，未把州县职责互换
theorem publication (r p : Bool) :
    stored true true true ∧
    (¬specificNotice r p true true ↔ r=true ∧ p=false) ∧
    ¬specificNotice false false false true ∧ ¬specificNotice false false true false ∧
    ¬stored true true false := by
  cases r <;> cases p <;> decide

abbrev terminated (danger approved : Bool) := danger=true ∧ approved=true
abbrev conductReport (ends shift : Nat) (writer safety : Bool) :=
  writer=true ∧ safety=true ∧ ends<shift

--@ 1144 1145 | 危及安全的扰乱获值班指挥批准须终止探访，执勤人员应逐人在该岗下班前写报，恰在下班时完成已经迟 | 时间为事件序号，报告时点取各人提交，另核维持安全和监督，不论其他制裁
theorem dutyBeforeShiftEnd (s n : Nat) :
    terminated true true ∧ ¬terminated true false ∧
    (conductReport n s true true ↔ n<s) ∧
    ¬conductReport s s true true ∧ ¬conductReport 0 1 false true := by
  simp [terminated, conductReport]

abbrev preProcess (lead : Nat) (approved : Bool) :=
  lead=30 ∨ approved=true
abbrev attorneyAction (hours workDays : Nat) :=
  hours≤24 ∧ workDays≤15

--@ 1148 1152 1155 | 访客办理默认提前三十分钟，偏离可经批准；律师排除须事先咨询且随后通知与处置各有二十四小时及十五工作日期限 | 限未另依法修改的指导性时限，已先咨询，通知为专员或总法律顾问，处置按第八款，非逾时即失权
theorem scheduledAction (h d : Nat) :
    ¬preProcess 29 false ∧ preProcess 29 true ∧ preProcess 30 false ∧
    (¬attorneyAction h d ↔ 24<h ∨ 15<d) ∧
    ¬attorneyAction 25 14 ∧ ¬attorneyAction 23 16 := by
  simp [preProcess, attorneyAction]
  omega

abbrev statutoryRecord (names homes : Bool) := names=true ∧ homes=true
abbrev visitingFile (names dates forms : Bool) := names=true ∧ dates=true ∧ forms=true
abbrev refusal (injurious permit report : Bool) :=
  injurious=true ∧ permit=true ∧ report=true

--@ 33766 1153 1147 | 有姓名日期及电子访客姓名与留存申请表不能弥补遗漏住址；许可后以机构利益为由拒入另须立即报告 | 州普通机构，日期按被探访人记，申请表带签批及结果且完整保存，姓名已作电子登记，拒入限有害认定
theorem additionalFields (h r : Bool) :
    (visitingFile true true true ∧ ¬statutoryRecord true h ↔ h=false) ∧
    ¬visitingFile true true false ∧
    (refusal true true r ↔ r=true) ∧ ¬refusal false true true := by
  simp [visitingFile, statutoryRecord, refusal]

abbrev suspensionGate (hours : Nat) (commissioner : Bool) :=
  hours≤48 ∨ commissioner=true
abbrev implemented (monitor reviews : Nat) := 1≤monitor ∧ 1≤reviews

--@ 1156 1157 1158 | 在已认定紧急情况并已下令时，超过四十八小时区分专员授权路径，机构执行监督不能代替年度复核 | 只比较规章授权门，监测以至少一次为必要条件非充分，年度复核由专员或受托者完成，未推自动恢复或减损成文法权利
theorem emergencyOversight (h n : Nat) :
    (suspensionGate h true ∧ ¬suspensionGate h false ↔ 48<h) ∧
    (implemented n 1 ↔ 0<n) ∧ ¬implemented 7 0 := by
  simp [suspensionGate, implemented]
  omega

abbrev declarationDue (statutoryExempt : Bool) := statutoryExempt=false
abbrev normalCountyException (statutoryExempt countyOnly : Bool) :=
  statutoryExempt=true ∨ countyOnly=true
abbrev identityGate (photo exception : Bool) := photo=true ∨ exception=true

--@ 33762 1456 | 县计划通常免常规具结的人群比第36条免许可名单多出若干身份，差异恰在仅县列名且无成文法豁免者 | 如仅县委员，假设无其他专门法源或身份；通常例外仍需签名职务等，证件另核，未推行政规则可豁免法条
theorem countyOfficials (s c : Bool) :
    (declarationDue s ∧ normalCountyException s c ↔ s=false ∧ c=true) ∧
    identityGate false true ∧ ¬identityGate false false ∧
    ¬declarationDue true := by
  cases s <;> cases c <;> decide

abbrev rejectEntry (refused suspicion : Bool) :=
  refused=true ∨ suspicion=true
abbrev reasonsRequired (risk : Bool) := risk=false
abbrev escalation (refused improper pattern disruptive : Bool) :=
  refused=true ∧ (improper=true ∨ pattern=true ∨ disruptive=true)

--@ 1457 1458 | 县访客拒绝检查导致拒入，却不必然满足停权列举情形，说明理由的安全例外不免内部书面报告 | 仅普通访客，另一拒入项为较轻检查后仍有规定嫌疑，排除律师等特别复核，风险已由机关认定
theorem entryNotSuspension (i p d : Bool) :
    (rejectEntry true false ∧ ¬escalation true i p d ↔
      i=false ∧ p=false ∧ d=false) ∧
    rejectEntry false true ∧ ¬reasonsRequired true ∧ reasonsRequired false := by
  cases i <;> cases p <;> cases d <;> decide

abbrev protectedConference (designatedAttorney chosenAccredited : Bool) :=
  designatedAttorney=true ∨ chosenAccredited=true
abbrev specialPlan (lawyers clergy flexible : Bool) :=
  lawyers=true ∧ clergy=true ∧ flexible=true
abbrev illnessPath (ill asked : Bool) := ill=true ∧ asked=true

--@ 33763 33764 1459 33840 | 受指定律师和自选认可教士各有会见保护，县特别计划两类都要且须灵活，疾病中主动请求为另一路径 | 对比个体资格与机构计划，不将探视时间条件删除，生病请求限选定教士，未处理强制宗教指令的合宪性
theorem alternativeVisitors (a c : Bool) :
    (protectedConference a c ∧ ¬specialPlan a c true ↔ a≠c) ∧
    ¬specialPlan true true false ∧ illnessPath true true ∧
    ¬illnessPath true false := by
  cases a <;> cases c <;> decide

/- II. Attorney access, classified communications and commissions. -/
abbrev normalCounsel (visiting : Bool) (minute notice : Nat) :=
  visiting=true ∨ (540≤minute ∧ minute≤1230 ∧ 60≤notice)
abbrev separateCounsel (visiting : Bool) (minute : Nat) :=
  visiting=true ∨ (540≤minute ∧ minute≤1230)

--@ 33763 1183 1186 | 在一般探访时段外，分开安置者的律师时段条文没有普通区的提前一小时字样，按字面比较差异只在九时至二十时三十分且未足一小时通知 | 受指定且资格合格、单人非紧急、无专门限制，端点含入，住院单列的其他机构特别规则排除，不推预约必获准
theorem lawyerVisit (m n : Nat) (v : Bool) :
    (separateCounsel v m ∧ ¬normalCounsel v m n ↔
      v=false ∧ 540≤m ∧ m≤1230 ∧ n<60) ∧
    (normalCounsel v m n → separateCounsel v m) := by
  cases v <;> simp [normalCounsel, separateCounsel] <;> omega

abbrev needsInquiry (first second : Bool) := first=true ∧ second=true
abbrev postScan (first second evidence : Bool) :=
  needsInquiry first second ∧ evidence=true

--@ 1183 1185 | 律师两次金属探测均报警进入询问阶段，若除报警外再无事实则不会因报警本身通过合理怀疑门槛 | 限通常获准律师和该项搜索路径，evidence为经询问后依法可作合理推断的具体情形，其他独立依据排除
theorem detection (a b : Bool) :
    (needsInquiry a b ∧ ¬postScan a b false ↔ a=true ∧ b=true) ∧
    ¬postScan true false true ∧ postScan true true true := by
  simp [needsInquiry, postScan]

abbrev papers (readText copyMade : Bool) := readText=false ∧ copyMade=false
abbrev recording (screened takenOut recorded : Bool) :=
  screened=true ∧ takenOut=true ∧ recorded=false
abbrev dressReferral (initial shiftDecision : Bool) :=
  (initial, initial && shiftDecision)

--@ 1187 1150 1151 | 法律文书可查夹带却不得阅读或复制，设备可在列明条件下带入而不得录制，衣着疑义须转值班指挥不由入口人员独断 | 适格律师探访，设备限获查验且介质带走，不主张带入即同意录制，衣着分支只看该项拒入权限
theorem protectedPapers (r c : Bool) :
    (¬papers r c ↔ r=true ∨ c=true) ∧
    recording true true false ∧ ¬recording true true true ∧
    dressReferral true false=(true,false) ∧ dressReferral true true=(true,true) := by
  cases r <;> cases c <;> decide

abbrev medicalItem (declared needs signed approved : Bool) :=
  declared=true ∧ needs=true ∧ signed=true ∧ approved=true
abbrev clothingExchange (worn exchange : Bool) :=
  worn=true ∧ exchange=false

--@ 1149 1150 1151 | 探访时必须随身的救命药物需申报、专业人员签证与事前批准，穿着衣物的申报例外不允许与在押者交换 | 限必须保有的列明药品，手持或透明袋，另有医疗设备分支不在此例
theorem priorMedication (s a : Bool) :
    (¬medicalItem true true s a ↔ s=false ∨ a=false) ∧
    ¬medicalItem false true true true ∧
    clothingExchange true false ∧ ¬clothingExchange true true := by
  cases s <;> cases a <;> decide

abbrev lawAccess (within appropriate inconsistent : Bool) :=
  (within, within && appropriate, within && inconsistent)
abbrev noticeBoth (delay suspended : Bool) :=
  delay=true ∨ suspended=true

--@ 1179 1180 1181 1186 1188 | 州矫正部门机构律师准入标准可另给合宜额外机会，旧政策仅相抵时撤，延迟或紧急临时中止仍各有预计时长告知 | 合宜表示可由主管给额外机会，非强制；后一告知限实际启动该程序，延迟迅速通知、中止尽快通知，未混用为固定时数
theorem delayedAccess (a i d e : Bool) :
    lawAccess true a i=(true,a,i) ∧
    lawAccess false a i=(false,false,false) ∧
    (¬noticeBoth d e ↔ d=false ∧ e=false) := by
  simp [lawAccess, noticeBoth]

abbrev localLawFile (copies requested lobby : Bool) :=
  copies=true ∧ (requested=true → lobby=true)
abbrev reminder (reviews : Nat) (memorandum copy : Bool) :=
  1≤reviews ∧ memorandum=true ∧ copy=true

--@ 1182 1189 1128 1136 | 电话规则普通归档不含律师规则特有的门厅应索提供，二者年度复核与给中央文件的备忘录副本要求不因存有旧规则消灭 | 各自中央、本地及图书馆副本齐全，电话规则修订另须书面批准，未断言其他规定禁止在门厅查阅
theorem policyDelivery (r l : Bool) (n : Nat) :
    (¬localLawFile true r l ↔ r=true ∧ l=false) ∧
    (reminder n true true ↔ 1≤n) ∧ ¬reminder 1 true false ∧
    ¬localLawFile false false false := by
  cases r <;> cases l <;> simp [localLawFile, reminder]

abbrev reasonable (payer costCeiling : Nat) := payer≤costCeiling
abbrev costFree (caller recipient : Nat) := caller=0 ∧ recipient=0
abbrev serviceFloor (baseline voice : Nat) := baseline≤voice
abbrev collectPolicy (department inconsistent : Bool) :=
  department=true ∧ inconsistent=true

--@ 33839 1125 1126 1127 | 旧电话规章的合理定价抽象成任意上限时，转到双方免费后的差集恰为上限范围内至少一方有正费用，只有零上限不改变收费组合 | 2023年12月1日起，普通州部门内电话，旧上限是敏感性参数非真实费表，规章只撤相抵旧政策，不推其可挡上位法
theorem noCost (a b cap : Nat) :
    (reasonable (a+b) cap ∧ ¬costFree a b ↔ 1≤a+b ∧ a+b≤cap) ∧
    ((∀ m n, reasonable (m+n) cap ↔ costFree m n) ↔ cap=0) ∧
    collectPolicy true true ∧ ¬collectPolicy false true := by
  unfold reasonable costFree collectPolicy
  refine ⟨by omega, ?_, by decide, by decide⟩
  constructor
  · intro h
    have := (h cap 0).mp (by omega)
    omega
  · intro h m n
    omega

abbrev aggregateServices (baseline voice video : Nat) := baseline≤voice+video

--@ 33839 1130 1154 | 语音可用量较2023年7月1日基线少时，视频总量即便足以补差也不能替代语音；附加服务若收费一方即不通过新法 | 语音量为相同基准下可比较的抽象量，未规定按分钟计，国际借记支付为旧规章文本，未断言现实收费
theorem videoGap (base voice video fee : Nat) :
    (aggregateServices base voice video ∧ ¬serviceFloor base voice ↔
      voice<base ∧ base-voice≤video) ∧
    (¬costFree fee 0 ↔ 0<fee) ∧ (¬costFree 0 fee ↔ 0<fee) := by
  simp [aggregateServices, serviceFloor, costFree]
  omega

abbrev pinConsent (accepted used : Bool) := accepted=true ∧ used=true
abbrev recordable (preProtected : Bool) := preProtected=false
abbrev download (staff inquiry : Bool) := staff=true ∧ inquiry=true

--@ 1133 1129 1131 1134 | 接受号码兼实际使用被视作接受条件，不能消灭已预准律师及全体通用号码的监听录音排除，执法机关请求也不授予外员自行下载权限 | 仅比较录音与下载人员要求，通话明细不等于谈话内容，限已有合法普通录音及列明调查情形
theorem consentBoundary (p u : Bool) :
    (pinConsent p u ∧ ¬recordable true ↔ p=true ∧ u=true) ∧
    recordable false ∧ ¬download false true ∧ download true true := by
  simp [pinConsent, recordable, download]

abbrev preApproved (designation letter employed contracting : Bool) :=
  designation=true ∧ letter=true ∧ employed=false ∧ contracting=false
abbrev individualPause (lawyer consul : Bool) :=
  lawyer=false ∧ consul=false

--@ 1130 1131 | 未受雇外部专业人员仍须排除部门承包关系并提交指定和关系函；获预准免监控不当然享有律师和领事的个别停用保护 | 限指定持证专业人员、非全体紧急暂停、非全体通用号，停用为纪律条款下裁量
theorem professionalNumber (k : Bool) :
    (preApproved true true false k ∧ individualPause false false ↔ k=false) ∧
    ¬preApproved true false false false ∧ ¬individualPause true false ∧
    ¬individualPause false true := by
  simp [preApproved, individualPause]

abbrev regularNumbers (ordinary counsel : Nat) := ordinary≤10 ∧ counsel≤5
abbrev authorizedInternational (additional : Nat) := additional≤5
abbrev localPlan (written implemented monitor : Bool) :=
  written=true ∧ implemented=true ∧ monitor=true

--@ 1130 1135 | 十个私人加五个律师满额分配后另列五个国际号，若把国际号也套入同一十五总限就会错排一至五个，机构另须制定和执行监督程序 | 仅规章列明份额且批准满配，written 表相关程序已制订，不主张法律要求书面形式或固定国际收费
theorem phoneSlots (n : Nat) :
    regularNumbers 10 5 ∧
    (authorizedInternational n ∧ ¬(10+5+n≤15) ↔ 1≤n ∧ n≤5) ∧
    localPlan true true true ∧ ¬localPlan false true true := by
  simp [regularNumbers, authorizedInternational, localPlan]
  omega

abbrev emergencyCycle (hours reviewCount : Nat) :=
  hours≤24*(reviewCount+1)

--@ 1130 1156 | 仅最初授权时，紧急电话暂停需二十四小时后重新授权，而探访暂停到专员权限界线为四十八小时，差异窗口恰为25至48小时 | 小时整数，按电话全体暂停每次授权连续覆盖下一段，需持续必要性；两种紧急状态分别给定并非互相授权
theorem suspensionPeriods (n h : Nat) :
    (suspensionGate h false ∧ ¬emergencyCycle h 0 ↔ 25≤h ∧ h≤48) ∧
    (emergencyCycle h (n+1) ∧ ¬emergencyCycle h n ↔ 24*n+24<h ∧ h≤24*n+48) := by
  simp [suspensionGate, emergencyCycle]
  omega

abbrev retailCap (cents price : Nat) := 100*cents ≤ 95*price
abbrev shopRight (different item : Bool) := different=true ∧ item=true
abbrev diagnosisGate (different item diagnosis : Bool) :=
  shopRight different item ∧ diagnosis=true
abbrev needsPlacement (different certified danger management : Bool) :=
  different=true ∧ ¬(certified=true ∧ (danger=true ∨ management=true))

--@ 33759 33733 | 性别认同与出生指定不一致者的用品获取不因有无诊断改变，安置请求例外要合格书证兼安全健康或管理安保事由，不解除供应方九五折上限 | 申请与认同相符，书证由有权人作出，法定设施与比较市场价格给定，售价单位整分，只问本款保障不推其他授权
theorem identityIndependent (k s m : Bool) (p : Nat) :
    (shopRight true true ∧ ¬diagnosisGate true true k ↔ k=false) ∧
    (¬needsPlacement true k s m ↔ k=true ∧ (s=true ∨ m=true)) ∧
    retailCap (95*p) (100*p) ∧ ¬retailCap (95*p+1) (100*p) := by
  cases k <;> cases s <;> cases m <;> simp [shopRight, diagnosisGate, needsPlacement, retailCap] <;> omega

abbrev coTreatment (program safe : Bool) := program=true ∧ safe=true
abbrev sharedCell (charged sentenced sameIdentity : Bool) :=
  sameIdentity=true ∧ ¬(charged=true ∧ sentenced=true)

--@ 33747 33759 | 同一性别认同下机构安置与同室不等价，被控未决与服刑两人可共同参加合格康复项目仍不得同一囚室 | 县机构，安全与政策均合格，另有性别及身份隔离规则不在此证明，仅体现同设施不意味着同室
theorem programNotCell (k : Bool) :
    coTreatment true true ∧ ¬sharedCell true true k ∧
    needsPlacement true false false false ∧ ¬coTreatment true false := by
  simp [coTreatment, sharedCell, needsPlacement]

/- III. Scope, sender/recipient safeguards and remedies for mail. -/
abbrev stateMail (department masac waiver : Bool) :=
  department=true ∧ ¬(masac=true ∧ waiver=true)
abbrev stateVisit (department masac : Bool) := entryRule department masac
abbrev formerLetterRule (inconsistent : Bool) := inconsistent=false

--@ 1099 1100 1101 1140 | MASAC探访走独立规则，而州内收发邮件须有适用的豁免才退出该项州规，旧相抵通信政策不保留 | 州部门内唯一相关特别机构限定为MASAC，豁免可仅及部分，固定比较同一项规则
theorem limitedWaiver (m w : Bool) :
    (stateMail true m w ∧ ¬stateVisit true m ↔ m=true ∧ w=false) ∧
    ¬stateMail false false false ∧ ¬formerLetterRule true := by
  cases m <;> cases w <;> decide

abbrev stateProcedure (written consistent approved : Bool) :=
  written=true ∧ consistent=true ∧ approved=true
abbrev implementedMail (run monitor : Bool) := run=true ∧ monitor=true

--@ 1104 1122 1123 | 即使机构邮件政策书面合规且已获批，主管执行监督或专员年度复核备忘录仍可分别欠缺 | 只看制定、执行及年度复审三个独立层面，修订生效另循适用法律
theorem mailGovernance (n : Nat) (v : Bool) :
    (stateProcedure true true true ∧
      ¬(implementedMail true v ∧ reminder n true true) ↔ v=false ∨ n=0) ∧
    ¬stateProcedure true true false ∧ ¬reminder 2 false true := by
  cases v <;> simp [stateProcedure, implementedMail, reminder] <;> omega

abbrev countyMailCopies (staff inmates : Bool) := staff=true ∧ inmates=true
abbrev mailEmergency (hours : Nat) (higher : Bool) :=
  hours≤48 ∨ higher=true

--@ 1102 1444 1121 | 州规章须存每所图书馆并向雇员开放，县政策要求对全体人员和在押者可得；州即使已下紧急暂停令，过四十八小时仍须专员授权 | 州与县分别核明列最低条件，假设县另有获取渠道，不推个体查阅即等于全体可得，暂停只涉州规则
theorem accessInEmergency (n : Nat) (higher : Bool) :
    ¬stored true true false ∧ countyMailCopies true true ∧ ¬countyMailCopies true false ∧
    (¬mailEmergency n higher ↔ 48<n ∧ higher=false) := by
  cases higher <;> simp [stored, countyMailCopies, mailEmergency]

abbrev means (now peak fee : Nat) := now≤1000+fee ∧ peak≤1000+fee
abbrev smallBalance (now : Nat) (granted : Bool) :=
  now<200 ∧ granted=true
abbrev generalPost (count : Nat) := count≤3

--@ 1103 1107 1106 | 普通邮资困难初筛按申请时与前六十日最高额两者，一般每周三封免费并非通信总量上限；不足两美元的获准裁量路径可越过历史峰值 | 金额为美分，先用定义(a)(b)的并列读法，排除另有适当情形，三封每封至多一盎司普通一类信，不含必要法院信
theorem historicBalance (n p f : Nat) :
    (smallBalance n true ∧ ¬means n p f ↔ n<200 ∧ 1000+f<p) ∧
    means 1500 1500 500 ∧ ¬means 1500 1501 500 ∧
    generalPost 3 ∧ ¬generalPost 4 := by
  simp [means, smallBalance, generalPost]
  omega

abbrev sealedCounty (judge lawyer : Bool) := judge=true ∨ lawyer=true
abbrev countyFree (priv attorney granted : Bool) (count : Nat) :=
  (priv=true ∧ (attorney=false ∨ granted=true)) ∨
  (priv=false ∧ count≤3)
abbrev lockedLetter (official designated sealed : Bool) :=
  official=true ∧ designated=true ∧ sealed=true

--@ 33838 1447 1448 | 县贫困者对法院法官与律师的密封通信权并存，普通特权免费项却排除律师，未决刑案记录律师另看酌设程序 | 固定已密封投向列名者正式地址，未主张法条赋予一切律师通信无限免邮；县普通信三封另算
theorem postageNotSecrecy (n : Nat) (k : Bool) :
    sealedCounty true false ∧ sealedCounty false true ∧ lockedLetter true true true ∧
    (countyFree true false false n ∧ ¬countyFree true true k n ↔ k=false) ∧
    (countyFree false false false n ↔ n≤3) ∧ ¬lockedLetter true false true := by
  simp [sealedCounty, lockedLetter, countyFree]

abbrev sealedOut (person name returnAddress : Bool) :=
  person=true ∧ name=true ∧ returnAddress=true
abbrev countyOpen (present contrabandOnly : Bool) :=
  present=true ∧ contrabandOnly=true
abbrev stateOpen (present funds contraband : Bool) :=
  present=true ∧ (funds=true ∨ contraband=true)

--@ 1448 1449 1108 1109 | 同一列名法官的特权来信，州可在收件人面前仅为收记款项开封，县的来信开封条款限查禁带物，县寄件保护另核姓名回址 | 比较州和县两处不同场所，来信核验合格、不用于私人通信，检查目的单独给定，不类推授权阅读
theorem presenceAndPurpose (p f : Bool) :
    (stateOpen p f false ∧ ¬countyOpen p false ↔ p=true ∧ f=true) ∧
    ¬stateOpen false true true ∧ ¬countyOpen false true ∧
    sealedOut true true true ∧ ¬sealedOut true false true := by
  simp [stateOpen, countyOpen, sealedOut]

abbrev countyInspect (incoming authorized basis : Bool) :=
  basis=true ∧ (incoming=true ∨ authorized=true)
abbrev countyRead (authorized order safety recorded : Bool) :=
  authorized=true ∧ (order=true ∨ safety=true) ∧ recorded=true

--@ 1450 1451 | 县普通来信查收款项不等于有权读信，去信检查另须授权及合理依据，阅读须安全秩序或人身保护目的并记录 | 限所列授权路径，来信理由是列明目的之一，去信理由是合理相信为维持机构秩序和安全所需
theorem inspectionAndReading (o s : Bool) :
    countyInspect true false true ∧ ¬countyInspect false false true ∧
    ¬countyRead true false false true ∧
    (countyRead true o s true ∧ ¬countyRead true o s false ↔ o=true ∨ s=true) := by
  simp [countyInspect, countyRead]

abbrev rejectMail (goal listed personal : Bool) :=
  goal=true ∧ listed=true ∧ personal=false
abbrev recipientSet (incoming : Bool) := (true,incoming)

--@ 1445 1452 | 县通信用量和语言本身不通过拒收条件，合格目的及列明类别齐备仍不能仅依私人好恶；来信拒收的书面通知多及原寄件人 | 普通合法通信，listed含全部或重要部分，个人好恶作为拒绝依据，理由及书面复核权须附
theorem countyRejection (g l : Bool) :
    (rejectMail g l false ∧ ¬rejectMail g l true ↔ g=true ∧ l=true) ∧
    ¬rejectMail false false false ∧
    recipientSet true=(true,true) ∧ recipientSet false=(true,false) := by
  simp [rejectMail, recipientSet]

abbrev excess (priv : Bool) (first second : Nat) :=
  priv=false ∧ 5<first+second
abbrev noticeIncoming (rejected known : Bool) :=
  (rejected, rejected && known)

--@ 1103 1111 1113 | 州普通私人来信附出版物摘页，逐信查不出但日总量越界恰在两封各最多五页且合计至少六页；实际拒收后通知在押人和可识别发件人 | 普通邮日无星期日和邮政节假日，全年不等于每天可收，超页只触发可拒依据，特权件无此页数上限
theorem dailyPages (n m : Nat) :
    (excess false n m ∧ ¬excess false n 0 ∧ ¬excess false 0 m ↔
      n≤5 ∧ m≤5 ∧ 6≤n+m) ∧
    ¬excess true n m ∧ noticeIncoming true true=(true,true) ∧
    noticeIncoming true false=(true,false) := by
  simp [excess, noticeIncoming]
  omega

abbrev timedMail (n : Nat) (changed : Bool) (newLimit : Nat) :=
  n≤if changed then newLimit else 7
abbrev outwardReasons (failed category : Bool) := failed=true ∨ category=true

--@ 1113 1114 1120 | 本人对州来信拒收书面复核从收拒绝通知起七日，适格延长期只改变第八日至新期限；寄信未过查验或有列明内容各可触发书面理由和复核提示 | 日历日，时限指导性且确已依适当事由修改；寄件不移植收件七日期限
theorem mailTiming (n limit : Nat) :
    (timedMail n true limit ∧ ¬timedMail n false limit ↔ 8≤n ∧ n≤limit) ∧
    outwardReasons true false ∧ outwardReasons false true ∧
    ¬outwardReasons false false := by
  simp [timedMail, outwardReasons]
  omega

abbrev insistNew (requestedAgain previouslyExtended : Bool) :=
  requestedAgain=true ∧ previouslyExtended=true
abbrev renewedMonitor (original renewal day : Nat) := renewal≤day ∧ day≤renewal+90 ∧ original≤renewal
abbrev controlledRead (basis authorized recorded : Bool) :=
  basis=true ∧ authorized=true ∧ recorded=true

--@ 1110 1111 1112 | 州邮件专项监测原批九十日且只能延期一次，其后继续须重新请求，进出信读取均不能以有授权替代留痕 | 延期另有持续理由门槛，未假设第一次延期长度；再次申请已批准才新得九十日
theorem mailMonitor (r e : Bool) (n s : Nat) :
    (insistNew r e ∧ ¬insistNew r false ↔ r=true ∧ e=true) ∧
    ¬controlledRead true true false ∧
    (renewedMonitor 0 (90+s) n ↔ 90+s≤n ∧ n≤180+s) := by
  simp [insistNew, controlledRead, renewedMonitor]
  omega

abbrev outsideAddress (hasAddress denial : Bool) :=
  hasAddress=true ∧ denial=false
abbrev codMail (cod approval : Bool) := cod=true → approval=true
abbrev recipientStop (written order : Bool) := written=true ∧ order=true

--@ 1115 1116 1117 1112 | 州普通去信回址、认领、货到付款许可各自独立，收件人合法书面拒收经主管决定后仍可阻寄且须告知 | 未成年人由有权成年人请求，只问明列寄件条件及停寄理由，不推其他检查当然合格
theorem unforwarded (a d k : Bool) :
    (outsideAddress a d ∧ codMail true k ∧ ¬recipientStop false true ↔
      a=true ∧ d=false ∧ k=true) ∧
    recipientStop true true ∧ ¬recipientStop true false ∧ codMail false false := by
  simp [outsideAddress, codMail, recipientStop, and_assoc]

abbrev pairedLetter (family parties exceptional first second : Bool) :=
  (family=true ∨ parties=true ∨ exceptional=true) ∧ first=true ∧ second=true
abbrev forwarding (moved possible escaped : Bool) :=
  moved=true ∧ possible=true ∧ escaped=false

--@ 1118 1119 | 普通在押人互寄除两条常规关系或例外还须两所均批，收件对象转押且可转递时有转递路径，脱逃状态另退件 | DOC人员在麻州内，诉讼同为自行代理当事人，特别批准另有考量，不将原批准当作转押后新机构批准
theorem bilateralMail (a b : Bool) :
    (pairedLetter true false false a b ↔ a=true ∧ b=true) ∧
    ¬pairedLetter false false false true true ∧ pairedLetter false true false true true ∧
    forwarding true true false ∧ ¬forwarding true true true := by
  simp [pairedLetter, forwarding]

/- IV. Administrative grievances; separate civil and disciplinary routes.
   Times are complete elapsed periods. "After" uses a strict boundary.
   A business-day coordinate excludes weekends and holidays. -/
abbrev coveredClaim (condition habeasOnly : Bool) :=
  condition=true ∧ habeasOnly=false
abbrev civicException (days : Nat) (filed unresolved exigent equity : Bool) :=
  (filed=true ∧ unresolved=true ∧ 180<days) ∨ exigent=true ∨ equity=true
abbrev minimumFiling (finalAttached exception : Bool) :=
  finalAttached=true ∨ exception=true

--@ 33772 33773 33775 | 唯求解除违法羁押的人身保护令不走申诉，普通未穷尽案件若既无生命或重大健康危险也非衡平请求，仅已提交后满180日仍无终局才进超时裁量入口 | 时间取第180日结束以后，无其他例外，附决定副本只测申诉审查形式门，不推法院必受理或联邦诉讼例外
theorem exhaustionGate (n : Nat) (f u : Bool) :
    ¬coveredClaim true true ∧ coveredClaim true false ∧
    (civicException n f u false false ↔ f=true ∧ u=true ∧ 181≤n) ∧
    civicException 1 false false true false ∧ civicException 1 false false false true ∧
    minimumFiling false true ∧ ¬minimumFiling false false := by
  simp [coveredClaim, civicException, minimumFiling]
  omega

abbrev tolled (elapsed unresolvedSpan : Nat) := elapsed-unresolvedSpan
abbrev historicalContinuance (pending just : Bool) (n : Nat) :=
  pending=true ∧ just=true ∧ n≤80

--@ 33772 33774 33773 | 依申诉受理至行政终局暂停计算的期间可超过180日，起诉门的超时裁量不截短停表；实施时已在诉案件的继续审理仅有另一个八十日期限 | 限适用的时效或前置通知时间，无其他停表，过渡条款须适当且合乎正义，两类程序不混同
theorem noTollCap (p delay : Nat) :
    (tolled (p+delay) delay = p) ∧
    (tolled (p+delay) (min delay 180)>p ↔ 180<delay) ∧
    (civicException delay true true false false → ¬historicalContinuance true true delay) ∧
    historicalContinuance true true 80 ∧ ¬historicalContinuance false true 1 := by
  simp [tolled, civicException, historicalContinuance]
  omega

abbrev grievanceCoverage (state throughDepartment : Bool) :=
  (state, throughDepartment)
abbrev newProcess (oldGrievance oldMailConflict : Bool) :=
  (!oldGrievance, !oldMailConflict)

--@ 1191 1192 1193 33772 1100 | 州设施规则与DOC在押身份的范围不能互换，DOC人转县机构仍在成文法应设程序范围；旧申诉政策一般取消而旧邮件政策限相抵 | 仅部门羁押及针对部门的申诉，县警长另有制规义务，不推出转押后适用整套州规，不创设私人诉权
theorem agencyNotPlace (s d c : Bool) :
    ((grievanceCoverage s d).1≠(grievanceCoverage s d).2 ↔ s≠d) ∧
    grievanceCoverage false true=(false,true) ∧
    ((newProcess true c).1≠(newProcess true c).2 ↔ c=false) ∧
    (newProcess false true).1=true := by
  cases c <;> simp [grievanceCoverage]

abbrev orientation (newCase transfer oral handbook languages : Bool) :=
  ((newCase=true ∨ transfer=true) → oral=true ∧ handbook=true) ∧ languages=true
abbrev languageProvision (needed proper inmateUsed recorded : Bool) :=
  needed=true → proper=true ∧ inmateUsed=false ∧ recorded=true

--@ 1194 1196 1197 | 新收和转入均须口头及手册通知且材料英西双语；有实际语言障碍时两语齐也不免适当协助、禁用在押人翻译并在系统记录 | 书面机构程序须具体覆盖通知及平等使用要求，口译只是可能方法，未用 §491.06 中疑似误引取代正文
theorem translationAccess (n t : Bool) :
    (¬orientation n t false true true ↔ n=true ∨ t=true) ∧
    orientation false true true true true ∧
    ¬languageProvision true true true true ∧ ¬languageProvision true true false false ∧
    languageProvision true true false true := by
  cases n <;> cases t <;> decide

abbrev grievancePrivilege (participant retaliation : Bool) :=
  participant=true ∧ retaliation=true
abbrev narrowPrivilege (participant staff retaliation : Bool) :=
  grievancePrivilege participant retaliation ∧ staff=true
abbrev tooMany (week window : Nat) := 5≤week ∨ 20≤window
abbrev misused (qualifying : Nat) (intentional : Bool) :=
  5≤qualifying ∨ intentional=true

--@ 1195 1198 1211 33772 | 一周五件或180日二十件仅触发数量审查，不能替代五件不适格轻率重复或故意造假等滥用依据，非雇员报复同受禁止 | 仅看两种明列滥用原因，保护任何解决调查参加者，依法审查滥用与报复动机分别给定
theorem numbersNotAbuse (w m q : Nat) (staff : Bool) :
    (tooMany w m ∧ ¬misused q false ↔ (5≤w ∨ 20≤m) ∧ q≤4) ∧
    misused 0 true ∧ ¬tooMany 4 19 ∧
    (grievancePrivilege true true ∧ ¬narrowPrivilege true staff true ↔ staff=false) := by
  cases staff <;> simp [tooMany, misused, narrowPrivilege, grievancePrivilege] <;> omega

abbrev stepMandatory (urgent misconduct abuse : Bool) :=
  urgent=false ∧ misconduct=false ∧ abuse=false
abbrev standardRequest (personal group : Bool) :=
  personal=true ∧ group=false

--@ 1199 1201 1203 1208 | 第一步通常必经，但紧急、职员不当及性虐待任一即免；免走第一步不使团体普通申诉变成个人申诉 | 职员不当另转行政渠道，第三方报告另处理，紧急程序以 §491.18 正文为据，未把日常请求算申诉
theorem skipFirst (e m a : Bool) :
    (¬stepMandatory e m a ↔ e=true ∨ m=true ∨ a=true) ∧
    ¬standardRequest true true ∧ standardRequest true false := by
  cases e <;> cases m <;> cases a <;> decide

abbrev accessComplaint (medical existing requestOnly : Bool) :=
  (medical=true ∨ existing=true) ∧ requestOnly=false
abbrev extraHelp (need interpreter ownRecord : Bool) :=
  need=true → interpreter=true ∧ ownRecord=true

--@ 1201 1197 | 医疗决定或首次请求便利有另途，但医疗可及性和已获准便利的落实任一可入申诉，提出者本身仍可能需要程序协助 | 限本人受影响、范围内、未在诉未终决，拟定请求与拒绝落实事实可分，协助限具体需要口译并记录
theorem accessNotMerits (h c : Bool) :
    (accessComplaint h c false ∧ ¬accessComplaint h c true ↔ h=true ∨ c=true) ∧
    ¬extraHelp true false true ∧ extraHelp true true true := by
  simp [accessComplaint, extraHelp]

abbrev grievanceJudge (named potential impartial : Bool) :=
  named=false ∧ potential=false ∧ impartial=true
abbrev alternate (process otherConflict : Bool) :=
  process=true ∨ otherConflict=true

--@ 1200 1202 1205 | 被申诉职员不得经办，兼任邮件或财物等潜在冲突职务也受限，程序类事项可另指定而不能消灭回避 | 初次调查决定，指定替代者为裁量，普通复核由主管，不将另行提供资料当作经办
theorem noSelfReview (n p : Bool) :
    (¬grievanceJudge n p true ↔ n=true ∨ p=true) ∧
    alternate true false ∧ alternate false true ∧ ¬grievanceJudge true false true := by
  cases n <;> cases p <;> decide

abbrev filingDays (additional : Bool) := if additional then 20 else 10
abbrev responseDays (appeal extended : Bool) :=
  if appeal then (if extended then 60 else 30) else (if extended then 20 else 10)
abbrev ordinaryTotal (extended : Bool) :=
  filingDays extended + responseDays false extended +
  filingDays extended + responseDays true extended

--@ 1204 1205 1206 1207 1195 | 普通申诉从收到第一步决定起依次用尽提交、答复、复核、复核答复，一次均获延长时由六十增至一百二十工作日；首答复十加十仍低于一般三十上限 | 四次均即时收件，无退回、特殊情形、性虐待或紧急程序，十日为每次初始申诉答复延期量，未将工作日转为历日
theorem grievanceTimes (n : Nat) :
    ordinaryTotal false=60 ∧ ordinaryTotal true=120 ∧
    (n≤30 ∧ responseDays false true<n ↔ 21≤n ∧ n≤30) ∧
    responseDays true true=60 := by
  simp [ordinaryTotal, responseDays, filingDays]
  omega

abbrev returnDue (returned now : Nat) := returned≤now ∧ now≤returned+3
abbrev upperRemedy (consistent : Bool) (old newRequest : Nat) :=
  consistent=true ∧ newRequest≤old

--@ 1204 1206 | 不合规格的申诉和复核均有另自收到退回起三工作日改正，及时重交仍不能在复核扩大请求 | 退回限相应条款，原申请按时，救济是同类同币值可比要求，排除其他程序
theorem cureWithoutExpansion (r old proposed : Nat) :
    (returnDue r (r+3) ∧ ¬upperRemedy true old proposed ↔ old<proposed) ∧
    ¬returnDue r (r+4) ∧ ¬upperRemedy false old old := by
  simp [returnDue, upperRemedy]

abbrev ordinaryEmergency (first appeal : Nat) := first≤3 ∧ appeal≤5
abbrev specificEmergency (hours calendar : Nat) := hours≤48 ∧ calendar≤5

--@ 1203 1207 1208 | 普通紧急三、五工作日与迫在眉睫性虐待特别路径四十八小时、五日历日不能互换；无延期时差异由任一特殊上限突破给出 | 分别自提交或收件依正文计，特别路径排除延期并须考虑周末预先回复，未以普通紧急替代直接紧急保护
theorem emergencyDifference (f a h c : Nat) :
    (ordinaryEmergency f a ∧ ¬specificEmergency h c ↔
      f≤3 ∧ a≤5 ∧ (48<h ∨ 5<c)) ∧
    ordinaryEmergency 2 4 ∧ ¬specificEmergency 72 6 := by
  simp [ordinaryEmergency, specificEmergency]
  omega

abbrev administrativeSilence (monthBoundary d : Nat) :=
  monthBoundary < d

--@ 1204 1203 33773 | 六个月无答复视为驳回与180日未终局可请求法院考虑，若六个月更长则差异精确为第181日到该周年月日 | 两钟同日开始且无初答或行政终局，monthBoundary为按适用历法给定的六个月期末，不以视为驳回等同已穷尽
theorem daysNotMonths (boundary d : Nat) (h : 180≤boundary) :
    (civicException d true true false false ∧ ¬administrativeSilence boundary d ↔
      181≤d ∧ d≤boundary) ∧
    (administrativeSilence boundary d → civicException d true true false false) := by
  simp [administrativeSilence, civicException]
  omega

abbrev settlement (authorized signed : Bool) :=
  (authorized && signed, authorized && !signed)
abbrev withdrawal (voluntary logged filed : Bool) :=
  voluntary=true ∧ logged=true ∧ filed=true

--@ 1209 1210 1213 | 已核准财物和解签字才终局不得申诉复核，拒签撤回的是方案，本人撤回申诉另须自愿并存档登记，原件不进个人六分卷 | 固定明确接受或拒签，非沉默，和解与撤诉记录保密且存IGC和IMS，未推放弃司法救济
theorem offerVsClaim (k : Bool) :
    settlement true true=(true,false) ∧ settlement true false=(false,true) ∧
    (settlement true false=(false,true) ∧ ¬withdrawal k true true ↔ k=false) ∧
    ¬withdrawal true true false := by
  simp [settlement, withdrawal]

abbrev reports (monthly yearly : Nat) (statistics evaluation : Bool) :=
  12≤monthly ∧ 1≤yearly ∧ statistics=true ∧ evaluation=true
abbrev allOwners (chief communications manager : Bool) :=
  chief=true ∧ communications=true ∧ manager=true

--@ 1212 1215 1216 | 完整年度的机构月报和年报均要统计及评价，三方执行监管与专员年度规则复核并行，不能以十二次月报代年报 | 每个期间最多计一次合格提交，主管、通讯助理副专员和部门申诉经理三角色另列，年终复核含备忘录
theorem monthlyNotAnnual (n : Nat) (c m : Bool) :
    (reports 12 n true true ∧ ¬allOwners true c m ↔ 1≤n ∧ (c=false ∨ m=false)) ∧
    ¬reports 12 0 true true ∧ ¬reports 12 1 true false ∧ ¬reminder 0 true true := by
  cases c <;> cases m <;> simp [reports, allOwners, reminder]

abbrev individualCap (openCases : Nat) := openCases≤10
abbrev generalPause (duration : Nat) (authorized : Bool) :=
  duration≤48 ∨ authorized=true

--@ 1211 1214 | 个人在办十件限制不含紧急件，机构性暂停则四十八小时以上另核专员授权，二者期限及对象不同 | 已行使普通件十件限制，另无紧急渠道滥用制裁，以上指严格超过，机构暂停另具紧急事由
theorem separateSuspensions (n e h : Nat) :
    (individualCap n ∧ ¬individualCap (n+e) ↔ n≤10 ∧ 10-n<e) ∧
    (generalPause h true ∧ ¬generalPause h false ↔ 48<h) := by
  simp [individualCap, generalPause]
  omega

/- V. Identical confinement and prescribed minutes; distinguish a placement
   from a unit able to impose longer hours. -/
abbrev statutoryRH (m : Nat) (observation : Bool) := 1320<m ∧ observation=false
abbrev oversightRH (m : Nat) (security excluded : Bool) :=
  1320≤m ∧ security=true ∧ excluded=false
abbrev nonDisciplinary (m : Nat) (security excluded sanction : Bool) :=
  oversightRH m security excluded ∧ sanction=false
abbrev unitCapable (maximum : Nat) := 1320<maximum

--@ 33629 655 822 820 | 每日实际及要求关押时长相同、无医疗排除、基于安全且非纪律时，监督及非纪律规章定义同时比一般法多含恰22小时；单位可超22小时与个人不等价 | 时间单位分钟，≤1440，排除Bridgewater等、DDU与纪律拘留，单位另有隔离地点与法定事由，不以较宽定义改写成文法
theorem twentyTwo (m maxTime : Nat) :
    (oversightRH m true false ∧ nonDisciplinary m true false false ∧
      ¬statutoryRH m false ↔ m=1320) ∧
    (statutoryRH m false → nonDisciplinary m true false false) ∧
    (unitCapable maxTime ∧ ¬statutoryRH 1320 false ↔ 1320<maxTime) := by
  simp [oversightRH, nonDisciplinary, statutoryRH, unitCapable]
  omega

--@ 33629 655 822 820 | 仅比较时长无法涵盖全部定义，法条过而非纪律规章不过，恰因安全目的缺失、另列排除或纪律制裁任一 | 一般法心理评估观察排除已先过滤，其余医疗及特殊去向用独立输入，例子为条文定义测试非许可关押
theorem reverseDifference (m : Nat) (s e d : Bool) :
    (statutoryRH m false ∧ ¬nonDisciplinary m s e d ↔
      1320<m ∧ (s=false ∨ e=true ∨ d=true)) ∧
    ¬statutoryRH m true ∧ ¬oversightRH m true true := by
  cases s <;> cases e <;> cases d <;>
    simp [statutoryRH, nonDisciplinary, oversightRH] <;> omega

abbrev programLaw (days : Nat) := 60<days
abbrev programRule (days : Nat) := 30<days

--@ 33781 829 820 | 非纪律限制居住在第31至60日已触发规章项目及同率减刑保障，法条超过六十日才触发，两者合并后再加法条不会改变该项门槛 | 已归入两种范围，实际天数，兼顾安全并按最大可行程度，减刑另需实际合格参与，未推第31日必开课
theorem earlierPrograms (d : Nat) :
    (programRule d ∧ ¬programLaw d ↔ 31≤d ∧ d≤60) ∧
    (programRule d ∨ programLaw d ↔ programRule d) := by
  unfold programLaw programRule
  omega

abbrev sourceGround (discipline danger damage operations : Bool) :=
  discipline=true ∨ danger=true ∨ damage=true ∨ operations=true
abbrev unitPlace (high medium screened barriers : Bool) :=
  (high=true ∨ medium=true) ∧ screened=true ∧ barriers=false
abbrev initialRestriction (pregnant identityOnly : Bool) :=
  pregnant=false ∧ identityOnly=false

--@ 33776 33777 823 824 | 财产风险可独立构成一般法入口，州非纪律安置仍须有适格单位、事前筛查，怀孕及仅据身份的阻却不随财产风险消失 | 仅必要门，财产风险已不可接受，性别等身份不得单独作理由，医学障碍含阻却安置的永久残障，另有复核与证明条件
theorem independentGrounds (p b : Bool) :
    sourceGround false false true false ∧
    (unitPlace false true true b ∧ initialRestriction p false ↔ b=false ∧ p=false) ∧
    ¬initialRestriction false true ∧ ¬unitPlace false false true false ∧
    ¬unitPlace true false false false := by
  simp [sourceGround, unitPlace, initialRestriction]

abbrev serious (diagnosis deterioration diversion : Bool) :=
  diagnosis=true ∨ (deterioration=true ∧ diversion=true)
abbrev certified (time : Nat) (noBed reasons efforts resolution : Bool) :=
  time≤72 ∧ noBed=true ∧ reasons=true ∧ efforts=true ∧ resolution=true
abbrev protectionException (time : Nat) (renewed : Bool) :=
  time≤72 ∨ renewed=true

--@ 33629 33777 | 严重精神病可由有资格者认定严重恶化风险且临床宜转离触发，精神疾病证明自认定七十二小时内与保护性分离七十二小时上限起点各异 | 临床判断为输入，前者无安全治疗床、后者无普通同等床；书证另须危险缘由、努力进展、期限和送副本，治疗义务不因证明取消
theorem differentCertificates (d n : Nat) (s k : Bool) :
    (serious false s k ↔ s=true ∧ k=true) ∧ serious true false false ∧
    (certified d true true true true ∧ ¬protectionException n false ↔ d≤72 ∧ 72<n) ∧
    ¬certified 72 false true true true ∧ ¬certified 73 true true true true ∧
    protectionException 73 true := by
  simp [serious, certified, protectionException]

abbrev dailyRound (extra announced separate : Bool) :=
  extra=true ∧ announced=true ∧ separate=true
abbrev individualPlan (days : Nat) (diagnosed : Bool) :=
  diagnosed=true ∧ 30<days
abbrev longReview (estimate : Nat) := 60<estimate

--@ 828 33776 33778 | 诊断后实际超过三十日需个别方案及每周跟踪；预期超过六十日的审查程序可更早触发，发药不替代每日另访 | 诊断成立且已在限制居住，二十四小时书面通知等依预期条件，日期分别为已过和合理预期总期，另有临床巡查
theorem expectedNotElapsed (d e : Nat) :
    (longReview e ∧ ¬individualPlan d true ↔ 60<e ∧ d≤30) ∧
    individualPlan 31 true ∧ ¬longReview 60 ∧ ¬dailyRound false true true ∧
    ¬dailyRound true true false ∧ dailyRound true true true := by
  simp [longReview, individualPlan, dailyRound]

abbrev visitReduction (state : Bool) (n : Nat) := n≤if state then 15 else 10
abbrev propertyReduction (state security : Bool) (n : Nat) :=
  visitReduction state n ∨ security=true

--@ 33776 829 831 | 每次违纪削减探访权限州与县差在十一至十五日；安全不相容另可影响购物财物，不能移作同项延长探访理由，通常权利剥夺另须报告 | 州规章仅用于州路径，固定违纪处分，独立紧急暂停及其他法源排除，报告限州设施
theorem sanctionCeilings (n : Nat) (director folder : Bool) :
    (visitReduction true n ∧ ¬visitReduction false n ↔ 11≤n ∧ n≤15) ∧
    (propertyReduction true true n ∧ ¬visitReduction true n ↔ 15<n) ∧
    (¬(director=true ∧ folder=true) ↔ director=false ∨ folder=false) := by
  cases director <;> cases folder <;> simp [visitReduction, propertyReduction] <;> omega

abbrev exercise (days minimumMinutes : Nat) (exception : Bool) :=
  exception=true ∨ (5≤days ∧ 60≤minimumMinutes)
abbrev outAssessment (considered staff space : Bool) :=
  considered=true ∧ staff=true ∧ space=true

--@ 829 830 33778 | 每周总活动五小时不保证五天各一小时，满足基本时数也不免另评增加出室活动的安全性 | 无安全例外时分钟按指定五天最低时长，四天各75分钟即反例；人员空间属本例已认定相关因素，未认定另加必准
theorem distributedExercise (n : Nat) :
    4*75=5*60 ∧ ¬exercise 4 75 false ∧ exercise 5 60 false ∧
    (exercise 5 n false ↔ 60≤n) ∧ ¬outAssessment false true true ∧
    exercise 0 0 true := by
  simp [exercise, outAssessment]

abbrev nearExit (remaining length : Nat) (threat : Bool) :=
  120≤remaining ∨ length≤5 ∨ threat=true
abbrev reentry (remaining : Nat) := remaining<180

--@ 33782 829 | 预计与强制释放同日，拒绝长期限制安置的120日门与180日内提供重返项目不同，五日或重大即时威胁例外不免后者 | 实际仍处限制安置，未改变法定假释日期，不推足以安置或项目已经落实
theorem shortStay (r n : Nat) :
    (nearExit r 6 false ∧ reentry r ↔ 120≤r ∧ r<180) ∧
    (nearExit r n true ∧ ¬nearExit r n false ↔ r<120 ∧ 5<n) ∧
    nearExit 119 5 false ∧ reentry 119 := by
  simp [nearExit, reentry]

abbrev afterMove (start lag : Nat) := start+lag
abbrev mandatoryReview (start day : Nat) := day≤start+15
abbrev adjustmentUnit (recommend noNeed noGeneral : Bool) :=
  recommend=true ∧ noNeed=true ∧ noGeneral=true

--@ 33778 826 827 822 | 未决违纪安置十五日审查以最初进入为准，把机构转押或从普通区原室移入专用区作为起点会多出恰为时差的窗口；转安全调整单元另有条件 | 不涉及同时触发七十二小时审查、医院或精神观察利益例外，调整单元非限制居住，转入需建议、主管判断及程序
theorem transferNoReset (s lag d : Nat) :
    (mandatoryReview (afterMove s lag) d ∧ ¬mandatoryReview s d ↔
     s+15<d ∧ d≤s+15+lag) ∧
    adjustmentUnit true true true ∧ ¬adjustmentUnit true true false := by
  simp [mandatoryReview, afterMove, adjustmentUnit]
  omega

abbrev specialTrack (secure sanction : Bool) (hours : Nat) :=
  secure=true ∧ sanction=true ∧ hours≤72
abbrev served (before treatment : Nat) := before+treatment

--@ 849 851 854 855 856 33778 | 待纪律听证转入安全治疗单元，七十二小时比普通十五日频率更高；另对正在执行DDU制裁转入者，治疗期间时间仍冲抵 | 仅适用STP或BMU等安全治疗单元，两类转入分别评价，时长按连续完整小时，未假设被关闭旧单元仍实际启用
theorem secureReview (h n prior : Nat) :
    (h≤15*24 ∧ ¬specialTrack true true h ↔ 72<h ∧ h≤360) ∧
    specialTrack true true 72 ∧ ¬specialTrack true true 73 ∧
    (served prior n=prior ↔ n=0) := by
  simp [specialTrack, served]
  omega

abbrev suspendedSTU (hrs : Nat) (approved cause : Bool) :=
  hrs≤48 ∨ (approved=true ∧ cause=true)
abbrev deferred (practicable advance notice cured : Bool) :=
  notice=true ∧ (practicable=true → advance=true) ∧ cured=true

--@ 833 857 858 853 | 紧急暂停安全治疗规则超过四十八小时须专员授权及正当原因，因不可接受人身风险漏办事项另有报告补做；限制居住规则可行时应预告 | 暂停与个别事项受阻分开，后者假设风险消除且可立即履行，安全治疗阻却先由监狱部门副专员判断
theorem delayedNotWaived (n : Nat) (a c : Bool) :
    (suspendedSTU n a c ∧ 48<n ↔ 48<n ∧ a=true ∧ c=true) ∧
    deferred false false true true ∧ ¬deferred true false true true ∧
    ¬deferred false false true false := by
  simp [suspendedSTU, deferred]
  grind

abbrev revoked (old : Bool) := (old, !old, true)

--@ 652 819 850 | 针对各自旧政策，监督规章只撤相抵项，安全治疗复核固定件字面却撤不相抵项，423对旧版本及附属程序整体替换 | 按三种对象各自相抵状态作同参数对照，保留425.02的not，不据此认定相抵政策仍可适用或存在直接冲突
theorem versionPolarity (i : Bool) :
    revoked true=(true,false,true) ∧ revoked false=(false,true,true) ∧
    (revoked i).1≠(revoked i).2.1 := by
  cases i <;> decide

abbrev appointedBoard (appointed seats : Nat) := appointed=9 ∧ seats=3+appointed
abbrev ethics (member paid : Bool) := (member, member && paid)
abbrev memberPayment (salary expense reimbursed : Nat) :=
  salary=0 ∧ reimbursed=expense
abbrev permissiveReading (salary expense reimbursed : Nat) :=
  salary=0 ∧ reimbursed≤expense

--@ 33783 655 656 659 | 监督委员会满额十二人按三当然和九任命计算，成员属特定州雇员且无薪；将规则may孤立读作可少报销比法条shall多出恰为未足额部分 | 仅合格合理公务费且无其他扣项，金额整分，以法定给付为准，未推机构实际欠付
theorem reimbursement (a n e r : Nat) :
    (appointedBoard a n ↔ a=9 ∧ n=12) ∧
    (permissiveReading 0 e r ∧ ¬memberPayment 0 e r ↔ r<e) ∧
    ¬memberPayment 1 e e ∧ ethics true false=(true,false) := by
  simp [appointedBoard, memberPayment, permissiveReading, ethics]
  omega

abbrev inFacility (visiting quorum : Nat) := visiting<quorum
abbrev officialMeeting (posted minutes protocols : Bool) :=
  posted=true ∧ minutes=true ∧ protocols=true

--@ 657 658 663 33783 | 监督委员会有正式法定人数规则，现场同一时刻同一机构却须不足该人数；满编十二以七人为法定人数时两处并行覆盖全员只能各六 | 条件命题，假定法定人数七且可并行，不以会议公示代入场授权，不含私人身份，会议另须公告议程和纪要
theorem splitVisit (f g : Nat) :
    (f+g=12 ∧ inFacility f 7 ∧ inFacility g 7 ↔ f=6 ∧ g=6) ∧
    ¬officialMeeting true false true ∧ ¬officialMeeting false true true := by
  simp [inFacility, officialMeeting]
  omega

abbrev interview (consent official known advance : Bool) :=
  consent=true ∧ official=true ∧ (known=true → advance=true)
abbrev identifyDiscussion (identified waiver : Bool) :=
  identified=true → waiver=true
abbrev speakFor (pending approval : Bool) := pending=true → approval=true

--@ 664 665 661 | 现场新遇未预列在押者可自愿受访，许可受访不等于书面放弃会议中具名健康讨论保护，也不授权委员代表委员会谈待决事项 | 限公务、无强迫，现场新遇规则仅对在押者，非公开材料另应去识别，发言限代表名义
theorem interviewLimits (k c : Bool) :
    (interview c true k false ↔ c=true ∧ k=false) ∧
    ¬identifyDiscussion true false ∧ ¬speakFor true false ∧
    speakFor true true := by
  simp [interview, identifyDiscussion]

abbrev recurringReports (state : Bool) (monthly detail : Nat) :=
  12≤monthly ∧ (if state then 4 else 1)≤detail
abbrev bindingFormat (ordinaryRequest machineReadable supportedAgreed : Bool) :=
  (ordinaryRequest, machineReadable && supportedAgreed)

--@ 33780 660 662 | 州季报与县年报在同样报齐十二月人数时差在一至三份详报，委员会可请求特定格式不改变机关对普通请求决定格式的权力 | 完整报告年度，期间各计一次合格报送，详报本身另须机器可读，县向专员的支持材料须约定格式
theorem reportingIntervals (n m : Nat) :
    (recurringReports false m n ∧ ¬recurringReports true m n ↔ 12≤m ∧ 1≤n ∧ n≤3) ∧
    bindingFormat true true false=(true,false) ∧ bindingFormat false true true=(false,true) := by
  simp [recurringReports, bindingFormat]
  omega

abbrev yearlySubmission (januaryDay : Nat) (coversTraining : Bool) :=
  1≤januaryDay ∧ januaryDay≤31 ∧ coversTraining=true
abbrev trainingRule (sheriffs health deployed : Bool) :=
  sheriffs=true ∧ health=true ∧ deployed=true

--@ 33779 831 33783 666 | 培训规则须兼商警长与精神卫生部门，派驻者须受训；一月底前的年度建议报告不能漏掉各机构专门培训情况 | 署名与其余内容固定，时间为当年一月一日起序日，179.16误指39C(d)，以39G(d)及两文本正文交叉定位
theorem trainingAndReport (n : Nat) (t : Bool) :
    trainingRule true true true ∧ ¬trainingRule true false true ∧
    (¬yearlySubmission n t ↔ n=0 ∨ 31<n ∨ t=false) := by
  cases t <;> simp [trainingRule, yearlySubmission] <;> omega

/- VI. Custody, costs, discharge and transfers. -/
abbrev stateToCounty (sentenced life sheriff : Bool) :=
  sentenced=true ∧ life=false ∧ sheriff=true
abbrev countyToState (sentenced cedar : Bool) := sentenced=true ∧ cedar=false
abbrev countyRemoval (suffolk own bothHouses : Bool) :=
  suffolk=false ∧ own=true ∧ bothHouses=false
abbrev federalOrder (federalSentence agTransfer : Bool) :=
  federalSentence=true ∧ agTransfer=true

--@ 33853 33638 33636 | 州转县的无期排除与反向指定目的地排除不能互换；同县警长移转有Suffolk和两劳教所间限制，联邦移交另须核原判和移交者 | 限第97、115、113条明示入口，其余许可与目的地条件固定，不推已关闭机构仍可接收，排除其他特别转移依据
theorem localDirection (l c : Bool) :
    (stateToCounty true l true ∧ ¬countyToState true c ↔ l=false ∧ c=true) ∧
    ¬stateToCounty true false false ∧ ¬countyRemoval true true false ∧
    ¬countyRemoval false true true ∧ countyRemoval false true false ∧
    ¬federalOrder true false ∧ federalOrder true true := by
  simp [stateToCounty, countyToState, countyRemoval, federalOrder]

abbrev domesticMove (statePrison federalApproved continental : Bool) :=
  statePrison=true ∧ federalApproved=true ∧ continental=true
abbrev remainingTime (original servedBefore now : Nat) := original-(servedBefore+now)

--@ 33854 33639 33853 | 转往合格美国本土联邦机构保留原判和州假释规则，移转期间计入执行，忽略移转期仅在尚有未满刑期且实际经过正时间时改变余期 | 单一州监禁刑，不另提前释放或减免，联邦批准且机构适格，互惠协议另须州长批准
theorem noClockRestart (original prior away : Nat) :
    domesticMove true true true ∧ ¬domesticMove true true false ∧
    (remainingTime original prior away ≠ original-prior ↔
      prior<original ∧ 0<away) := by
  simp [remainingTime, domesticMove]
  omega

abbrev lawfulPapers (signed directed original attested criminalProcess : Bool) :=
  signed=true ∧ directed=true ∧ (original=true ∨ attested=true) ∧ criminalProcess=true
abbrev documentLoss (defaulted : Bool) : Nat := if defaulted then 200 else 0

--@ 33646 33647 33816 | 监禁文件正本可由核证副本替代，但不能代专员移转令签发、指向及执行权限；警长职务终结未交接另涉二百美元 | 仅明列有权送刑事文书者，签发包括获授权人，文件归档及返还另行履行，交接指依法由责任人移交
theorem attestedPapers (s d c : Bool) :
    (lawfulPapers s d false true c ↔ lawfulPapers s d true false c) ∧
    ¬lawfulPapers true true false false true ∧ ¬lawfulPapers false true true false true ∧
    documentLoss true=200 ∧ documentLoss false=0 := by
  simp [lawfulPapers, documentLoss]

abbrev stateMedical (certifiedNeed onsite norfolk : Bool) :=
  certifiedNeed=true ∧ onsite=false ∧ norfolk=false
abbrev countyMedical (certifiedNeed onsite : Bool) := certifiedNeed=true ∧ onsite=false

--@ 33640 33641 33643 | 同样经医师确认需要且本所没有服务，州路径另问Norfolk是否可安全妥当提供，县路径不问；实际合法院外住院时间仍算刑期 | 只核文字和天数，未假定指定设施现有服务或已发生转移，县Suffolk特定机构另有决定者
theorem hospitalTime (n : Bool) (term prior days : Nat) :
    (countyMedical true false ∧ ¬stateMedical true false n ↔ n=true) ∧
    remainingTime term prior days = term-prior-days := by
  simp [countyMedical, stateMedical, remainingTime]
  omega

abbrev transportCost (hospital : Bool) (cost : Nat) :=
  if hospital then (cost,0) else (0,cost)
abbrev stateSupport (originalCounty approved : Bool) :=
  originalCounty=false ∧ approved=true
abbrev localSupport (agreed : Bool) := agreed=false
abbrev sickWeek (amount : Nat) := amount≤325

--@ 33649 33650 33651 33652 | 州令移送一般费与117或118医疗移送费负担分开；州至县维持费有原判县和审批门，跨县维持费争议可诉，送Bridgewater病者另有每周325分限额 | 四条分别比较费用路径，限普通州机构、另县羁押及指定病者，未将跨县可能付款写成必须，排除州医院等专款
theorem whoPays (cost : Nat) (o a : Bool) :
    (transportCost true cost=transportCost false cost ↔ cost=0) ∧
    (¬stateSupport o a ↔ o=true ∨ a=false) ∧ localSupport false ∧
    ¬localSupport true ∧ sickWeek 325 ∧ ¬sickWeek 326 := by
  cases o <;> cases a <;> simp [transportCost, stateSupport, localSupport, sickWeek] <;> omega

abbrev possibleBirthPermit (physician woman child : Bool) :=
  physician=true ∧ (woman=true ∨ child=true)
abbrev securePregnancy (accredited transferForBirth : Bool) (walk : Nat) :=
  accredited=true ∧ transferForBirth=false ∧ 60≤walk
abbrev isolationGate (pregnant postpartum documented risk : Bool) :=
  pregnant=false ∧ (postpartum=true → documented=true ∧ risk=true)

--@ 33642 33683 33777 | 分娩临近时母亲或胎儿利益可分别支持医生证明供酌放，未释放者产科照护及每日活动机会另计；孕期不得限制居住，产后隔离另需个别记录及严重风险 | 孕期测试仅限制居住，产后测试仅隔离，临床意见预先给定，非医疗建议，未把可能释放变成强制
theorem differentStages (w c : Bool) :
    (possibleBirthPermit true w c ↔ w=true ∨ c=true) ∧
    securePregnancy true false 60 ∧ ¬securePregnancy true true 60 ∧
    ¬isolationGate true false true true ∧ ¬isolationGate false true true false ∧
    isolationGate false true true true := by
  simp [possibleBirthPermit, securePregnancy, isolationGate]

abbrev commitment (age : Nat) (hardship counsel waived : Bool) :=
  18≤age ∧ hardship=false ∧ (counsel=true ∨ waived=true)
abbrev paidByCredits (fine already days : Nat) := fine=already+90*days

--@ 33685 33686 | 仅因未缴款而收监须不触发未满十八、已证重大困难、无律师未放弃三道阻却，既经合法羁押每日九十美元抵足部分与实付相加 | 必要而非充分，证据经听证，金额美元，限恰好抵足，不处理尾差非整除、其他拘留或宪法独立限制
theorem exactCredits (n old d : Nat) (c w : Bool) :
    (commitment n false c w ↔ 18≤n ∧ (c=true ∨ w=true)) ∧
    ¬commitment 17 false true true ∧ ¬commitment 18 true true false ∧
    (paidByCredits (old+270) old d ↔ d=3) := by
  simp [commitment, paidByCredits]
  omega

abbrev dischargePetition (filed hardship : Bool) :=
  filed=true ∧ hardship=true
abbrev jailReport (months : Nat) (poor only : Bool) :=
  1≤months ∧ poor=true ∧ only=true
abbrev jailRelease (truth noProperty other : Bool) :=
  truth=true ∧ noProperty=true ∧ other=false

--@ 33686 33687 | 非缴款实质困难经申请听证可在首月内触发无申请费的释放路径，县贫困罚金犯一个月报告路径另须审实无可用财产且无其他羁押原因才强制 | 限县监狱仅罚金案，非其他罚金另判裁量或州机构路径，不将自动报告写为申请先决
theorem beforeOneMonth (m : Nat) :
    (dischargePetition true true ∧ ¬jailReport m true true ↔ m=0) ∧
    jailRelease true true false ∧ ¬jailRelease true true true ∧
    ¬jailRelease true false false := by
  simp [dischargePetition, jailReport, jailRelease]

abbrev precedingDay (expiry : Nat) (weekend holiday : Bool) :=
  if weekend || holiday then expiry-1 else expiry
abbrev shortCare (sick licensed approved : Bool) :=
  sick=true ∧ licensed=true ∧ approved=true

--@ 33693 33694 | 单一周六或法定节假日期满按前一日释放，已释放者因身体状况可获临时照护且预计超过六十日另有调查义务，不延长原刑 | 正整数序日且前日平日，未处理连续假日和另行羁押，机构负责人已授权、医师同意并立即报告
theorem releaseAndCare (n span : Nat) (h : 0<n) :
    precedingDay n true false+1=n ∧ precedingDay n false true+1=n ∧
    (shortCare true true true ∧ 60<span ↔ 61≤span) ∧
    ¬shortCare true false true := by
  simp [precedingDay, shortCare]
  omega

abbrev treatyScope (foreign stateSentence : Bool) := foreign=true ∧ stateSentence=true
abbrev startTransfer (treaty national dual application : Bool) :=
  treaty=true ∧ national=true ∧ dual=true ∧ application=true

--@ 969 972 975 976 977 | 服麻州刑的外籍者身在外州仍可入制度范围，初次通知或表达意愿不替代条约、受领国国籍、双重犯罪及正式申请 | 仅向本国转移的一般规章门，双重犯罪含假定当地发生，申请交矫正项目官，不等于最终同意
theorem initialIntention (t c : Bool) :
    treatyScope true true ∧ ¬treatyScope true false ∧
    (startTransfer t true c true ↔ t=true ∧ c=true) ∧
    ¬startTransfer true true true false ∧ ¬startTransfer true false true true := by
  simp [treatyScope, startTransfer]

abbrev internationalApproval (commissioner governor justice receiving : Bool) :=
  commissioner=true ∧ governor=true ∧ justice=true ∧ receiving=true
abbrev allConsents (written heard pending waived : Bool) :=
  written=true ∧ heard=true ∧ pending=false ∧ waived=true
abbrev timelyClassify (delay : Nat) := delay≤30

--@ 33855 978 979 | 收申请三十日内须安排分类复核，专员不同意不送州长；三方外部核准都齐仍须书面与联邦听审同意、无在审及放弃救济 | 条约和身份条件已满足，pending限麻州上诉或附带攻击，听审指联邦司法官核实，另有拒绝一年再申
theorem fourApprovals (c p w : Bool) :
    (internationalApproval c true true true ∧ allConsents true true p w ↔
      c=true ∧ p=false ∧ w=true) ∧
    ¬internationalApproval true true false true ∧ ¬allConsents false true false true ∧
    timelyClassify 30 ∧ ¬timelyClassify 31 := by
  simp [internationalApproval, allConsents, timelyClassify]

abbrev foreignTerm (original finalTerm : Nat) (modified : Bool) :=
  finalTerm≤original ∧ (modified=false → finalTerm=original)
abbrev custodyArranged (granted marshals : Bool) :=
  granted=true → marshals=true

--@ 980 981 | 期限无条约调整须相同，有调整仍不能加重，放宽相同要求只多出缩短情形；获准后另需与联邦法警协调接管 | 只看原处分性质不变时的期限，未推实际可减至任一期限；书面同意等已核
theorem foreignDuration (n m : Nat) :
    (foreignTerm n m true ∧ ¬foreignTerm n m false ↔ m<n) ∧
    ¬custodyArranged true false ∧ custodyArranged false false := by
  simp [foreignTerm, custodyArranged]
  omega

abbrev policyUpdate (dept institution treatyList : Bool) :=
  dept=true ∧ institution=true ∧ treatyList=true

--@ 973 983 984 | 国际移交制度的部门及机构两级监督不能替代每年向司法部取得更新签约方清单、交备忘录和图书馆存放规章 | 分别取实施者、年度审查与可得性，不把图书馆中的规章副本当作最新条约清单
theorem signatoryReview (d i : Bool) :
    (policyUpdate d i true ∧ ¬policyUpdate d i false ↔ d=true ∧ i=true) ∧
    ¬stored true true false ∧ ¬reminder 1 true false := by
  simp [policyUpdate, stored, reminder]

/- VII. Medical parole. Medical and public-safety judgments are inputs. -/
abbrev medicalScope (medical convicted awaiting civil : Bool) :=
  medical=true ∧ convicted=true ∧ awaiting=false ∧ civil=false
abbrev medicalThreshold (months : Nat) (incurable permanent safe : Bool) :=
  ((incurable=true ∧ months≤18) ∨ permanent=true) ∧ safe=true

--@ 14137 14138 33644 | 在服刑医疗假释路径，预期十八个月以上只挡末期病一路，另有永久失能仍须通过衰弱至无公共风险门 | 限§119A医疗申请、在服刑且非候审或民事收容，预期与不可逆性由持照医师判断，其他法定决定另计，不采纳医疗预测
theorem beyondEighteen (n : Nat) (p s : Bool) (h : 18<n) :
    (medicalThreshold n true p s ↔ p=true ∧ s=true) ∧
    medicalThreshold 18 true false true ∧ ¬medicalThreshold 18 false false true ∧
    medicalScope true true false false ∧ ¬medicalScope true true false true ∧
    ¬medicalScope true true true false ∧ ¬medicalScope false true false false := by
  simp [medicalThreshold, medicalScope, Nat.not_le.mpr h]

abbrev openCase (written authorized : Bool) := written=true ∧ authorized=true
abbrev oldReturn (written authorized plan diagnosis : Bool) :=
  openCase written authorized ∧ (plan=false ∨ diagnosis=false)
abbrev obligations (county plan signed : Bool) :=
  (!plan && !county, !plan && county, county && !signed)

--@ 14139 14141 33644 | 普通书面适格申请缺方案或诊断时，旧退件规则才会错失启动；两级均由机关补作所缺方案，县另须提供未随附签妥的释放表 | 旧退件仅作Buckman已否定的对照，2022规章不以制式表为门，限本人送达主管，无错投，政府仍须备齐随送文件
theorem removedReturn (f g c : Bool) :
    (oldReturn true true f g ↔ ¬(f=true ∧ g=true)) ∧
    openCase true true ∧ ¬openCase false true ∧
    obligations false false c=(true,false,false) ∧
    obligations true false c=(false,true,!c) ∧
    obligations true true false=(false,false,true) := by
  cases f <;> cases g <;> cases c <;> decide

abbrev medicalStages (initial referral board : Nat) :=
  initial≤21 ∧ referral≤30 ∧ board≤15
abbrev decisionStages (initial decision : Nat) := initial≤21 ∧ decision≤45

--@ 14140 14141 14144 14145 33644 | 可能准许而转假释委时，二十一加三十加十五仅三段都顶格才为六十六；即使总数不超六十六也可能违反专员单段四十五日 | 时间均为非负天数且即转即收，完整文件，无暂停，州和县相同；只测转介和决定上界，不推实际释放必在第六十六日
theorem nestedLimits (a b c d : Nat) (h : medicalStages a b c) :
    a+b+c≤66 ∧ (a+b+c=66 ↔ a=21 ∧ b=30 ∧ c=15) ∧
    (a+d≤66 ∧ ¬decisionStages a d ↔ 46≤d ∧ a+d≤66) ∧
    (20:Nat)+46=66 ∧ ¬decisionStages 20 46 := by
  unfold medicalStages at h
  unfold decisionStages
  omega

abbrev oralRequest (murder da family : Bool) := murder=true ∧ (da=true ∨ family=true)
abbrev writtenOnTime (sent deadline : Nat) (extended : Bool) :=
  sent≤deadline ∨ extended=true
abbrev properOral (publicity oath recorded attendeeQuestions : Bool) :=
  publicity=false ∧ oath=true ∧ recorded=true ∧ attendeeQuestions=false

--@ 14142 14143 | 州谋杀服刑且检方或被害人家属请求听证可与逾期书面失权并存，若举行有口供须不公开、宣誓、留记录且出席者不得自行询问 | 两种行为人可不同，通知已给，限未获延期，听证仍由专员裁量及提问，非普通假释听证
theorem oralVsWritten (d f : Bool) (n m : Nat) :
    (oralRequest true d f ∧ ¬writtenOnTime n m false ↔
      (d=true ∨ f=true) ∧ m<n) ∧
    ¬oralRequest false true true ∧ properOral false true true false ∧
    ¬properOral true true true false ∧ ¬properOral false true true true := by
  simp [oralRequest, writtenOnTime, properOral]

abbrev releaseNotices (hours : Nat) (da state town entitled victim : Bool) :=
  24≤hours ∧ da=true ∧ state=true ∧ town=true ∧ (entitled=true → victim=true)
abbrev preRelease (needsTransfer accepted alternative : Bool) :=
  needsTransfer=true → accepted=true ∨ alternative=true
abbrev supervisionControls (board field : Bool) := if board=field then field else board

--@ 14145 14146 14147 | 跨州未获接纳但有替代安置仍过这一门，距释放二十四小时缺被害方通知仅在其有权时失格，释放后特别监督条件优先于冲突操作规程 | 其余释放前置已齐，通知均合式书面，监督就同一特定条件二值比较，未把决定日当释放日
theorem releaseLayers (n : Nat) (e a b p : Bool) :
    (preRelease true false a ∧ releaseNotices n true true true e false ↔
      a=true ∧ 24≤n ∧ e=false) ∧
    ¬releaseNotices 23 true true true true true ∧
    ¬releaseNotices 24 true true false false false ∧ supervisionControls b p=b := by
  cases b <;> cases p <;> simp [preRelease, releaseNotices, supervisionControls]

abbrev literalStart (breach improved : Bool) := breach=true ∨ improved=true
abbrev compelledStart (breach technical improved : Bool) :=
  (breach=true ∧ technical=false) ∨ improved=true
abbrev returnBalance (left compliant : Nat) := left-compliant

--@ 33644 14148 14147 | 有可信违约信息时，一概强制启动与技术性例外读法恰在仅技术性且无失格好转时不同；撤销后只抵合规期，多抵不合规日会低估余刑 | Emma涵盖启动裁量；另限已认定实质违约或失格好转并已撤销计算，假释未超剩余刑期，不推技术性必免责
theorem technicalInitiation (r t i : Bool) (n c v : Nat) (h : c+v≤n) :
    (literalStart r i ∧ ¬compelledStart r t i ↔ r=true ∧ t=true ∧ i=false) ∧
    (returnBalance n (c+v)<returnBalance n c ↔ 0<v) := by
  constructor
  · cases r <;> cases t <;> cases i <;> decide
  · unfold returnBalance
    omega

abbrev recordDue (days : Nat) (redact needed : Bool) :=
  days≤15 ∧ (needed=true → redact=true)
abbrev reviewTime (days : Nat) (retry reconsider : Bool) :=
  (retry=true ∨ reconsider=true) → days≤66

--@ 14149 33644 | 驳回后改走重新考虑不放宽六十六日上限，事后请求须遮蔽的记录即使准时仍不能不遮蔽 | 两种行动的自然日从各自新请求算，记录按收到合格请求后的工作日；司法审查与新请求分开，不推出准予
theorem renewedApplication (n r : Nat) (p : Bool) :
    (reviewTime n true false ↔ reviewTime n false true) ∧
    (reviewTime n false true ∧ ¬recordDue r false p ↔
      n≤66 ∧ (15<r ∨ p=true)) ∧ recordDue 15 true true := by
  cases p <;> simp [reviewTime, recordDue]

abbrev reportGate (applications counted : Nat) (personal : Bool) :=
  counted=(if 1<applications then 1 else 0) ∧ personal=false
abbrev afterStriking (struck unaffected : Bool) := (!struck, unaffected)

--@ 14150 14151 33644 | 年报复申以人数计，单人样本逐件计数恰在两件以上不同；另一条规章被宣告失效本身不解除年报禁止个人识别信息 | 单人只作内部计数单元，不能据此发布可重识别小样本；独立条款且年报另有法源，未声称实际有裁判
theorem countPersons (n : Nat) (s : Bool) :
    (reportGate n (if 1<n then n else 0) false ↔ n≤1) ∧
    ¬reportGate n (if 1<n then 1 else 0) (afterStriking s true).2 := by
  simp [reportGate]
  split <;> omega

/- VIII. Cross-references for records, property, education and protection. -/
abbrev stateRemoval (disloyal incompetent excess : Bool) :=
  disloyal=true ∨ incompetent=true ∨ excess=true
abbrev countyJudicial (suffolk neglect waste complaint informed heard : Bool) :=
  suffolk=false ∧ (neglect=true ∨ waste=true) ∧ complaint=true ∧ informed=true ∧ heard=true
abbrev appointer (appointed trusted known : Bool) :=
  appointed=true ∧ trusted=true ∧ known=true

--@ 33645 33660 33681 | 州人员不胜任单独即触发免职文字；县管理人浪费物资的法院酌免受Suffolk与程序限制，不可替代任命人就已知酗酒的酌免 | 州县各用各的对象，程序合并两人通知，忽略其他人事法的程序叠加，不推实际处分
theorem distinctRemoval (s n h : Bool) :
    stateRemoval false true false ∧ stateRemoval false false true ∧
    (countyJudicial s false true true n h ↔ s=false ∧ n=true ∧ h=true) ∧
    ¬countyJudicial false true false false true true ∧
    appointer true true true ∧ ¬appointer true true false := by
  simp [stateRemoval, countyJudicial, appointer]

abbrev examBreach (term : Nat) (physical addiction dphViolation : Bool) :=
  (30≤term ∧ (physical=false ∨ addiction=false)) ∨ dphViolation=true
abbrev healthLoss (fee : Nat) := fee≤50

--@ 33718 33731 33738 | 刑期至少三十日即同时要求医师体检与成瘾专员检查；都已做仍可因违反卫生部门规定体检时点而触发不超五十美元 | 限列名负责人，应做而未做视为疏忽或拒绝，违反规则另经判定，排除其他法规的更早检查
theorem examTiming (n : Nat) (ph ad : Bool) :
    (examBreach n ph ad false ↔ 30≤n ∧ ¬(ph=true ∧ ad=true)) ∧
    examBreach 30 true true true ∧ ¬examBreach 29 false false false ∧
    healthLoss 50 ∧ ¬healthLoss 51 := by
  cases ph <;> cases ad <;> simp [examBreach, healthLoss]

abbrev keeperLog (bound electronic release escape closed escaped : Bool) :=
  (bound=true ∨ electronic=true) ∧ (closed=true → release=true) ∧ (escaped=true → escape=true)
abbrev populationFile (admissions maintained discharged : Bool) :=
  admissions=true ∧ maintained=true ∧ discharged=true
abbrev keeperLoss (complies : Bool) : Nat := if complies then 0 else 100

--@ 33742 33795 | 县监收押簿可装订也可电子，逃脱与释放分别触发附记；做全一般收押、在押和释放记录仍不能免去疏漏逃脱记载的百元 | 固定名单等其余信息无缺，逃脱事件另须时点与方式，百元限疏忽违法，DCJIS受另行规则约束
theorem escapedRecord (r e : Bool) :
    (keeperLog true false r e false true ↔ keeperLog false true r e false true) ∧
    (keeperLog true false r e true false ↔ r=true) ∧
    populationFile true true true ∧ ¬keeperLog true false true false false true ∧
    keeperLoss false=100 := by
  simp [keeperLog, populationFile, keeperLoss]

abbrev accountPenalty (neglect willfulFalse : Bool) : Nat :=
  if neglect || willfulFalse then 100 else 0
abbrev recordedSupply (arrival entry : Nat) := arrival=entry
abbrev reportBy (augustDay : Nat) (pay count cost : Bool) :=
  augustDay≤15 ∧ pay=true ∧ count=true ∧ cost=true

--@ 33823 33842 33630 | 监狱账簿失职与故意虚记均涉百元；八月十五日前薪酬、人数、成本年报已全不补物资发票迟记 | 仅八月正日序，含十五日，其他管理详情齐；发票簿独立，未令§8罚则自动延及§9
theorem distinctBooks (day delay : Nat) :
    (reportBy 15 true true true ∧ ¬recordedSupply day (day+delay) ↔ 0<delay) ∧
    ¬reportBy 16 true true true ∧ ¬reportBy 15 true false true ∧
    accountPenalty false true=100 ∧ accountPenalty true false=100 ∧
    accountPenalty false false=0 := by
  simp [reportBy, recordedSupply, accountPenalty]
  omega

abbrev identify (committed contraryOrder : Bool) :=
  committed=true ∧ contraryOrder=false
abbrev fugitive (requested contraryBelief : Bool) :=
  requested=true ∧ contraryBelief=false
abbrev officerPay (actual fee : Nat) := (actual,fee=0)

--@ 33748 33750 33756 | 判刑收监身份采集与另案缉逃协助不同，后者有合理非逃犯判断即禁，不自动消灭前者；必做服务只偿实旅费 | 两项按各自目的，未给非收监重罪者法院另令，限强制采集对应的服务，报送仍应立即
theorem twoPurposes (o b : Bool) (travel fee : Nat) :
    (identify true o ∧ ¬fugitive true b ↔ o=false ∧ b=true) ∧
    ¬identify false false ∧ ¬fugitive false false ∧
    ((officerPay travel fee).2 ∧ (officerPay travel fee).1=travel ↔ fee=0) := by
  simp [identify, fugitive]

abbrev completeHistory (trial accessibleOther photograph : Bool) :=
  trial=true ∧ accessibleOther=true ∧ photograph=true
abbrev publicIdentity (released necessary theft felony : Bool) :=
  released=true ∧ necessary=true ∧ (theft=true ∨ felony=true)
abbrev supplyRecord (stateChief outChief requires reciprocates : Bool) :=
  stateChief=true ∨ (outChief=true ∧ requires=true ∧ reciprocates=true)

--@ 33752 33753 33754 | 检方已送审判所示前科仍不够替代收录可得他州记录与照片；释放后必要识别例外和外州负责人请求副本的互惠条件互不替代 | 仅已按第23条采集、有他州资料的传统档案，theft专指larceny，非DCJIS发布，不处理法院或检方令展示
theorem publicationVsCopy (a f r : Bool) :
    (completeHistory true a true ↔ a=true) ∧ ¬completeHistory true true false ∧
    (publicIdentity true true false f ∧ ¬supplyRecord false true true r ↔
      f=true ∧ r=false) ∧
    supplyRecord true false false false ∧ ¬publicIdentity false true true true := by
  simp [completeHistory, publicIdentity, supplyRecord]

abbrev assessmentPool (ordinary interest sales : Nat) :=
  ordinary+interest+sales-(interest+sales)
abbrev claimAlternative (cents : Nat) := cents<5000
abbrev sellable (years offers : Nat) (notified value bid : Bool) :=
  1<years ∧ notified=true ∧ value=true ∧ 3≤offers ∧ bid=true
abbrev toTreasurer (years : Nat) := 2<years

--@ 33755 33851 33852 | 受害者评估款划转不动存款利息和指定销售收入；州前在押者非现金财物与款项的无人领取时长有别，满两年可过询价处置时间门未过缴库门，四十九点九九与五十美元简化申请分流 | 时长整周年，非金钱有价物另须全部已知近亲书面通知、询三家以上并最高者承买，款项另案，售款再依96A，六年后仍可主张
theorem unclaimedYears (n a i s dealers : Nat) :
    (sellable n dealers true true true ∧ ¬toTreasurer n ↔ n=2 ∧ 3≤dealers) ∧
    ¬sellable 2 3 false true true ∧ ¬sellable 2 3 true true false ∧
    assessmentPool a i s=a ∧ claimAlternative 4999 ∧ ¬claimAlternative 5000 := by
  simp [sellable, toTreasurer, assessmentPool, claimAlternative]
  omega

abbrev helpOrder (chaplain physician : Bool) := chaplain=false ∧ physician=false
abbrev treatment (merited met gag : Bool) :=
  (merited=true → met=true) ∧ gag=false
abbrev punishmentFine (amount : Nat) := amount≤50

--@ 33758 33760 33767 | 维持秩序可动员普通官员而排牧师与医师，行为未赢得特定善待也不放开惩罚性堵口 | 仅州管机构，是否应得及已给善待均作输入，堵口仅惩罚用途且官员不超五十美元一门，其他禁令保留
theorem disciplineLimits (m k : Bool) :
    (treatment m k false ↔ m=false ∨ k=true) ∧ ¬treatment m k true ∧
    helpOrder false false ∧ ¬helpOrder true false ∧ ¬helpOrder false true ∧
    punishmentFine 50 ∧ ¬punishmentFine 51 := by
  cases m <;> cases k <;> decide

abbrev assaultLimit (state substance : Bool) : Nat :=
  if substance then (if state then 120 else 30) else (if state then 120 else 30)
abbrev hostageMax (months : Nat) := months≤240
abbrev protectedVictim (employee volunteer contractor lawfulTransport : Bool) :=
  employee=true ∨ volunteer=true ∨ contractor=true ∨ lawfulTransport=true

--@ 33768 33769 | 机构内扣人质的对象不限员工，州刑上限二十年；机构内侵害特定对象含志愿者，体液手段专项不改变州十年、县三十个月两上限 | 月为单位，两条分别成立的场景，仅读上界及对象，不作并罪量刑；侵害须在押且已具法定要件，原有未服判刑另须顺接
theorem differentMaxima (n : Nat) (s : Bool) :
    (hostageMax n ∧ assaultLimit true s<n ↔ 121≤n ∧ n≤240) ∧
    assaultLimit false s=30 ∧ protectedVictim false true false false ∧
    ¬protectedVictim false false false false := by
  cases s <;> simp [assaultLimit, hostageMax, protectedVictim] <;> omega

abbrev transferNotice (requested harmed convicted moved : Bool) :=
  requested=true ∧ harmed=true ∧ convicted=true ∧ moved=true
abbrev processGate (directed director deputy : Bool) :=
  directed=true ∧ (director=true ∨ deputy=true)

--@ 33770 33771 | 同一州机构负责人认定重罪即须即时告检方，无需等待雇员申请；跨州移监时通知被害雇员另需申请和定罪 | 固定同一员工受害、已跨合格设施移转，后者另须针对员工的罪名，未把移监通知也写成立即
theorem separateRecipients (determined r c : Bool) :
    (determined=true ∧ ¬transferNotice r true c true ↔
      determined=true ∧ (r=false ∨ c=false)) ∧
    ¬transferNotice true false true true ∧ ¬transferNotice true true true false := by
  cases determined <;> cases r <;> cases c <;> decide

abbrev equivalencyProgram (months : Nat) (degree equivalent : Bool) :=
  6≤months ∧ degree=false ∧ equivalent=false
abbrev gedAccess (years : Nat) := 18≤years
abbrev freeTest (application test : Nat) := application=0 ∧ test=0

--@ 33788 33847 | 成年州在押者可要求参加等效考试且两项费皆零，不要求先达到无文凭者六个月等效课程门 | 只测法定课程提供和准考条文各自下限，GED按文本，不等同自动取证，未将六个月解释为已服满
theorem examVsCourse (n f g : Nat) :
    (gedAccess 18 ∧ ¬equivalencyProgram n false false ↔ n<6) ∧
    ¬equivalencyProgram 6 true false ∧ ¬equivalencyProgram 6 false true ∧
    (freeTest f g ↔ f+g=0) := by
  simp [gedAccess, equivalencyProgram, freeTest]

abbrev schools (sunday approval suitable : Bool) :=
  (approval && suitable, approval && !sunday)
abbrev separateBudget (request reported : Bool) := request=true ∧ reported=true

--@ 33841 33843 | 周日普通学校许可门关闭但安息日学校合适讲师在同意下可行；宗教教育年度预算和报告均须单列 | 州机构，讲师适格与专员同意已属外部判断，不处理宗教平等争议或所拨金额
theorem sundayInstruction (a r : Bool) :
    (schools true a true=(true,false) ↔ a=true) ∧
    schools false true false=(false,true) ∧
    (¬separateBudget true r ↔ r=false) := by
  cases a <;> cases r <;> decide

abbrev eveningClass (sunday wishes benefit : Bool) :=
  sunday=false ∧ wishes=true ∧ benefit=true
abbrev readingBudget (able wishes : Bool) := able=true ∧ wishes=true
abbrev eveningLight (winter labor : Bool) (minutes : Nat) :=
  winter=true ∧ labor=true → 60≤minutes

--@ 33846 33848 33849 | 周日晚无一小时读写教学预算路径也不消灭冬季白天劳动者照明义务；愿读能读者书籍必要预算和灯光门不互代 | 县劳教所一月普通周日，书籍仅特定经书之所长申报，不等于拨款；日劳者照明不以本人愿读为前提
theorem readingSunday (w : Bool) (m : Nat) :
    ¬eveningClass true w true ∧
    (¬readingBudget true w ∧ ¬eveningLight true true m ↔ w=false ∧ m<60) ∧
    eveningLight true false 0 := by
  simp [eveningClass, readingBudget, eveningLight]

/- IX. Half-days. 'Old' refers only to the same sentence, pre-escape.
   The incidence question (whether §83B covers §129C time) is explicit. -/
abbrev allowableCamp (months halfDays : Nat) := halfDays≤5*months
abbrev campLaw (includesCamp escaped : Bool) (prior kept : Nat) :=
  kept≤prior ∧ (includesCamp=true ∧ escaped=true → kept=0)
abbrev campReg (earned granted : Bool) (prior kept : Nat) :=
  (earned=true ∨ granted=true) → kept=prior
def broadBalance (includesCamp escaped : Bool) (before after : Nat) :=
  (if includesCamp && escaped then 0 else before)+after

--@ 33826 33658 766 768 | 同一原刑逃前已获营地减期，全部没收若含该笔，与规章保留要求存在共同剩余额恰在无脱逃、限读排除该笔或原额零时 | 正例限实际逃营、已赚取且已授予、合法在营、无另罪另刑，非未遂；一整三十日月给满为五个半日；适用范围为显式参数，未认定现行不可解
theorem campIntersection (i e : Bool) (p : Nat) :
    ((∃ k, campLaw i e p k ∧ campReg true true p k) ↔
      i=false ∨ e=false ∨ p=0) ∧
    allowableCamp 1 5 ∧ ¬allowableCamp 1 6 ∧
    ¬(∃ k, campLaw true true 5 k ∧ campReg true true 5 k) := by
  cases i <;> cases e <;> simp [campLaw, campReg, allowableCamp] <;> omega

--@ 33826 33658 766 768 | 同一营地已授额度改按法条广读优先与限读保留，余额差恰为逃前额度；只改变返押后新获数不会使差值扩大 | 后获数指在原判另经合法获授，Wood仅判旧129的前后时间，未直接判129C；单位半日
theorem preEscapeOnly (p f : Nat) :
    broadBalance false true p f = broadBalance true true p f + p ∧
    (broadBalance true true p f=broadBalance false true p f ↔ p=0) ∧
    broadBalance true false p f=broadBalance false false p f ∧
    broadBalance true true 5 2=2 ∧ broadBalance false true 5 2=7 := by
  simp [broadBalance, Nat.add_comm]

abbrev forestrySite (miles urbanCount : Nat) (priorHearing : Bool) :=
  miles≤10 ∧ urbanCount≤1 ∧ priorHearing=true
abbrev forestryLife (years : Nat) (firstDegree listed : Bool) :=
  12≤years ∧ firstDegree=false ∧ listed=false
abbrev transitionCamp (parole overrideBoard : Bool) :=
  parole=true ∧ overrideBoard=false

--@ 33825 33826 33829 763 | 林业营听证与都市公园一个营上限，及合适男性无期已服十二年仍排一等谋杀和列举罪；假释准备营检查批准与委员会相反建议，两种指定均入规章营地定义 | 两类独立场景，仅条文门槛；限非Framingham州机构，土地、人员及岗位其余条件合格，无指定罪未遂，未断言真实假释资格
theorem twoCamps (n : Nat) (e : Bool) :
    (forestryLife n false e ↔ n≥12 ∧ e=false) ∧
    ¬forestryLife 12 true false ∧ ¬forestrySite 11 1 true ∧
    ¬forestrySite 9 2 true ∧ ¬forestrySite 9 1 false ∧ forestrySite 9 1 true ∧
    transitionCamp true false ∧ ¬transitionCamp true true ∧
    ¬transitionCamp false false := by
  simp [forestryLife, forestrySite, transitionCamp]

abbrev campCustodian (dept promotion transfer : Bool) :=
  dept=true ∧ (promotion=true ∨ transfer=true)
abbrev campEscape (actual attempt camp adjacent custody transit : Bool) :=
  (actual=true ∨ attempt=true) ∧ (camp=true ∨ adjacent=true ∨ custody=true ∨ transit=true)
abbrev escapePenalty (state : Bool) (months : Nat) := months≤(if state then 120 else 30)

--@ 33827 33828 | 监管职位须系统内晋升或调任；未遂在押送途中已入处罚地点门，超过县刑上界至州刑上界的区间为三十一至一百二十个月 | 只比刑罚上限，未推§83B没收同样覆盖所有地点；营长法定监管不取代岗位程序
theorem campTransport (n : Nat) (p t : Bool) :
    (campCustodian true p t ↔ p=true ∨ t=true) ∧
    ¬campCustodian false true false ∧ campEscape false true false false false true ∧
    ¬campEscape true false false false false false ∧
    (escapePenalty true n ∧ ¬escapePenalty false n ↔ 31≤n ∧ n≤120) := by
  simp [campCustodian, campEscape, escapePenalty]
  omega

abbrev outdoorWork (practicable feasible obligated : Bool) :=
  practicable=true ∧ feasible=true ∧ obligated=true
abbrev countyCompensation (owned road forest : Bool) :=
  owned=false ∨ road=true ∨ forest=true

--@ 33824 33830 | 县劳动改善土地即使县有，公路或州森林身份也可独立触发约定支付；户外劳动须可行及应劳动，监管不移交私人 | 固定县已合法安排且约定报酬，限§83任务范围，最大可能原则视为输入，县警长与监所人员监管兼容
theorem countyLand (p f r s : Bool) :
    (countyCompensation true r s ↔ r=true ∨ s=true) ∧
    countyCompensation false false false ∧ ¬outdoorWork true false true ∧
    (outdoorWork p f true ↔ p=true ∧ f=true) := by
  simp [countyCompensation, outdoorWork]

abbrev federalApproved (documented monitored coordinated attendance social : Bool) :=
  documented=true ∧ monitored=true ∧ coordinated=true ∧ attendance=true ∧ social=false
abbrev inStateApproved (registered posted satisfactory : Bool) :=
  registered=true ∧ posted=true ∧ satisfactory=true

--@ 758 761 763 765 769 | 州在押者外州移转后仍落入减期办法，文件齐的教育项目仍须监督、协调、点名且非社交为主；州内项目未列公示清单另受阻 | 普通州内教育须获批入IMS并满意参与，移转处走411.12例外、进度报告已载参与，服务性评估另核，不推出必得
theorem interstateCourse (a s : Bool) :
    (federalApproved true true true a s ↔ a=true ∧ s=false) ∧
    ¬federalApproved false true true true false ∧
    ¬federalApproved true true false true false ∧
    ¬inStateApproved true false true ∧ ¬inStateApproved false true true ∧
    ¬inStateApproved true true false ∧ inStateApproved true true true := by
  simp [federalApproved, inStateApproved]

abbrev effectiveCredit (prohibited life commuted : Bool) (award : Nat) :=
  if prohibited || (life && !commuted) then 0 else award
abbrev reviewRequest (days : Nat) (written earningSite : Bool) :=
  days≤10 ∧ written=true ∧ earningSite=true

--@ 764 767 | 无期徒刑减期入档与实际抵扣分开，改判定期只对无禁令且有正额者改变计算；书面复核须找原获时机构 | 仅固定版办法，未假定仍无期者获实际抵扣；报告出具即收，按工作日，不扩张其他救济期限
theorem recordVsApply (a : Nat) (p : Bool) :
    (effectiveCredit p true true a≠effectiveCredit p true false a ↔
      p=false ∧ a>0) ∧ reviewRequest 10 true true ∧
    ¬reviewRequest 11 true true ∧ ¬reviewRequest 10 true false := by
  cases p <;> simp [effectiveCredit, reviewRequest] <;> omega

abbrev monthlyCredit (state : Bool) (one two three : Nat) :=
  let single := if state then 15 else 10
  one≤single ∧ two≤single ∧ three≤single ∧ one+two+three≤2*single
abbrev termBounds (minimum maximum combined completion : Nat) :=
  100*combined≤35*minimum ∧ 200*completion≤35*maximum
abbrev paroleEarliest (servedDays granted minimum : Nat) :=
  minimum≤servedDays+granted

--@ 33659 33668 | §129D单项与合计是两道门，州刑三项各五天仍过、县刑超总额；假释最低期三成五和完结学分最高期百分之十七点五并用，不能以一替另 | 月度用半日，最低最高期限另例用整日，定期单一州刑，已具能力、项目合格且获准，最高期扣减另计，不推自动许可
theorem cumulativeLimits (n : Nat) :
    monthlyCredit true 10 10 10 ∧ ¬monthlyCredit false 10 10 10 ∧
    ¬monthlyCredit true 16 0 0 ∧ monthlyCredit true 15 15 0 ∧
    (termBounds 200 400 70 n ↔ n≤70) ∧ ¬termBounds 200 400 71 69 ∧
    (paroleEarliest n 70 200 ↔ 130≤n) := by
  simp [monthlyCredit, termBounds, paroleEarliest]
  omega

abbrev displacement (internalRule inconsistent : Bool) :=
  internalRule=true ∧ inconsistent=true
abbrev suspensionCheck (hours : Nat) (commissioner : Bool) :=
  hours≤48 ∨ commissioner=true

--@ 760 770 | 首长紧急暂停权超过四十八小时增加专员审批，旧内部规程仅不一致部分被取消，两者均不推出冲突法条被取消 | 假定确有紧急需要且州机构首长已批准，取消限先前的减期规范；未把旧法废止当作规章效力
theorem cannotDisplaceLaw (h : Nat) (d : Bool) :
    (suspensionCheck h true ∧ ¬suspensionCheck h false ↔ 48<h) ∧
    ¬displacement false d ∧ ¬displacement true false ∧ displacement true true := by
  simp [suspensionCheck, displacement]

abbrev implementation (central institution employee library : Bool) :=
  central=true ∧ institution=true ∧ employee=true ∧ library=true
abbrev reviewedList (program review memo copy : Bool) :=
  program=true ∧ review=true ∧ memo=true ∧ copy=true

--@ 762 765 771 772 | 全部职员可取仍须每个图书馆备本，所级实施及项目名单年审不代替部门规章年审、备忘录与归档副本 | 中央与机构变量各含本级实施和政策存档，名单只取DOC设施，审查均已获适当授权，不推须每年修改
theorem listVsRules (l m : Bool) :
    (implementation true true true l ∧ ¬reviewedList true true m true ↔
      l=true ∧ m=false) ∧ ¬implementation true false true true ∧
    ¬reviewedList false true true true ∧ ¬reviewedList true true true false := by
  simp [implementation, reviewedList]

/- X. Program inclusion, classification and release support. -/
abbrev clinicalOffer (mental needs hospital : Bool) :=
  mental=true ∧ needs=true ∧ hospital=false
abbrev trainingPair (secure residential youth : Bool) :=
  (secure || residential,youth)
abbrev ageUnit (years : Nat) := 18≤years ∧ years≤24

--@ 33734 33790 | 已认定需住院者不入非住院治疗项目这一门，岗位培训仍依单元与指定任务；青年专岗年龄两端均含 | 仅列名州单元和依法指定青年专岗，专题培训依需要，不以本人康复情况取消岗位要求，岗位是否同时存在另作输入
theorem staffVsPatient (y : Nat) (s r : Bool) :
    ¬clinicalOffer true true true ∧ clinicalOffer true true false ∧
    (trainingPair s r true=(false,true) ↔ s=false ∧ r=false) ∧
    (ageUnit y ∧ ¬ageUnit (y+1) ↔ y=24) ∧ ageUnit 18 := by
  cases s <;> cases r <;> simp [trainingPair, ageUnit, clinicalOffer] <;> omega

abbrev continuity (prior volunteered ended : Bool) :=
  prior=true ∧ volunteered=false ∧ ended=false
abbrev medicationPlan (lead benefits : Nat) (includesMed designated : Bool) :=
  120≤lead ∧ 30≤benefits ∧ (includesMed=true → designated=true)
abbrev untreatedPlan (hasPlan includesMed actuallyTreated : Bool) :=
  hasPlan=true ∧ includesMed=true ∧ actuallyTreated=false

--@ 33735 33736 33737 | 三指定机构中自愿停用可免继续可得这一门，却仍可能进入有药计划而释放前未获药的报告数；120日前评估与30日前医保申请各有门 | 同一充分刑期州监狱个案，入监前已用、再入方案含药且专家未认定不再需要，停用后未接受，预期等于实际释放日，不推疗效
theorem reportingAfterChoice (l b : Nat) (v : Bool) :
    (¬continuity true v false ∧ untreatedPlan true true false ↔ v=true) ∧
    ¬untreatedPlan true true true ∧
    (medicationPlan l b true true ∧ ¬medicationPlan l b true false ↔ 120≤l ∧ 30≤b) ∧
    medicationPlan 120 30 false false := by
  simp [continuity, untreatedPlan, medicationPlan]

abbrev boardMembers (n : Nat) (medium community officer security : Bool) :=
  3≤n ∧ (medium=true → officer=true) ∧ (community=true → security=true)
abbrev reception (male bridgewater : Bool) := male=true ∧ bridgewater=false
abbrev countyLiteracy (term : Nat) := 6≤term

--@ 33743 33744 33746 33788 | 州收押分类入口排Bridgewater指定男性；定期委员会人数达标不等于中防有矫正员或社区有安全责任职员；县刑满六月识字查明不以无学历为门 | 各环节和机构分列，medium含最高防级，成员均具资格且出席，县刑期指判处月数，非已服，不推一律适用性别分类
theorem classificationSteps (n months : Nat) (o s : Bool) :
    reception true false ∧ ¬reception true true ∧
    (boardMembers n true false o s ∧ ¬boardMembers n false true o s ↔
      3≤n ∧ o=true ∧ s=false) ∧
    (countyLiteracy months ∧ ¬equivalencyProgram months true false ↔ 6≤months) := by
  cases s <;> simp [reception, boardMembers, countyLiteracy, equivalencyProgram] <;> omega

abbrev diversionGate (life attempt dangerous sexOffense : Bool) :=
  life=false ∧ attempt=false ∧ dangerous=false ∧ sexOffense=false
abbrev recoveryHome (sober certifiedSite : Bool) :=
  sober=true → certifiedSite=true
abbrev addedCustody (days : Nat) (courtAlready : Bool) :=
  if courtAlready then 0 else days

--@ 33745 33657 33661 | 审前分流与假释对戒酒戒毒住所均有认证门；可判无期、特定未遂或危险羁押挡分流；合法参加期间候审视同在押但法院已抵则不得重扣 | 其他排除罪名均无，sexOffense含三类性犯罪排除，通知甄别已齐，同案同一段全抵或未抵，不含129D另减
theorem diversionCredit (days : Nat) (c : Bool) :
    (addedCustody days c=0 ↔ c=true ∨ days=0) ∧
    ¬diversionGate true false false false ∧ ¬diversionGate false true false false ∧
    ¬diversionGate false false true false ∧ ¬diversionGate false false false true ∧
    diversionGate false false false false ∧ ¬recoveryHome true false ∧
    recoveryHome false false := by
  cases c <;> simp [addedCustody, diversionGate, recoveryHome]

abbrev extraSpending (life written compelling : Bool) :=
  life=true ∨ (written=true ∧ compelling=true)
abbrev optionalHealthRule (rules preRelease : Bool) := rules=true ∧ preRelease=true
abbrev creditedSavings (earn purchases assessment : Nat) :=
  earn-purchases-assessment

--@ 33789 33755 33730 | 州项目已赚款普通超半额用品开支另需书面与紧迫事由，无期有独立通路；实际用品与法院评估扣后存余，预释医疗费授权本身不扣款 | 已有拨款，非其他特别身份，受托计息，受害者评估同一笔不重复；仅§16A授权拟规则场所，不假定有债、现金直付或可用利息代扣
theorem savingsBase (w c : Bool) (e g a : Nat) (h : g+a≤e) :
    (extraSpending true w c ∧ ¬extraSpending false w c ↔ w=false ∨ c=false) ∧
    creditedSavings e g a+g+a=e ∧
    optionalHealthRule true true ∧ ¬optionalHealthRule true false ∧
    assessmentPool e g a=e := by
  constructor
  · cases w <;> cases c <;> decide
  · simp [creditedSavings, optionalHealthRule, assessmentPool]
    omega

abbrev aidDuties (parole need : Bool) := (parole,need)
abbrev loanCeiling (funded amount : Nat) := amount≤funded
abbrev expensesMonthEnd (necessary approved : Bool) :=
  necessary=true ∧ approved=true
abbrev activityYear (novemberEnd : Bool) (decDay : Nat) :=
  novemberEnd=true ∧ decDay≤15

--@ 33716 33719 33720 33723 | 假释就业协助和有需出狱者咨询义务可与无拨款时不能放贷并存；必要费用须批准后月底支付，年度报告至十一月末、十二月十五日止 | 仅州机构及所移转机构，二类服务对象分别取值，申请贷款须正额，十二月正日序，其他适用规则已满足
theorem assistanceVsLoan (loan day : Nat) :
    (aidDuties true true=(true,true) ∧ ¬loanCeiling 0 loan ↔ 0<loan) ∧
    ¬expensesMonthEnd true false ∧ expensesMonthEnd true true ∧
    (activityYear true day ∧ ¬activityYear false day ↔ day≤15) := by
  simp [aidDuties, loanCeiling, expensesMonthEnd, activityYear]
  omega

abbrev institutionGrant (dollars : Nat) (clothed : Bool) := dollars≤50 ∧ clothed=true
abbrev keeperGrant (dollars : Nat) (countyApproval : Bool) :=
  dollars≤25 ∧ countyApproval=true
abbrev commissionerGrant (suitable direct : Bool) := direct=true ∨ suitable=true

--@ 33721 33724 33725 | 离州机构提供适当衣物不取决于给钱；获批县所长与州所长金额上限差在二十六至五十美元，县委员另有合适代收人路径 | 三种酌情给付主体独立，县委员的独立款额不套所长上限，合适人已指定且用途达标
theorem dischargeAmounts (d : Nat) :
    (institutionGrant d true ∧ ¬keeperGrant d true ↔ 26≤d ∧ d≤50) ∧
    ¬institutionGrant 0 false ∧ ¬keeperGrant 25 false ∧
    commissionerGrant true false ∧ ¬commissionerGrant false false := by
  simp [institutionGrant, keeperGrant, commissionerGrant]
  omega

abbrev fireNotice (arson : Bool) (sectionNo : Nat) :=
  arson=true ∨ (102≤sectionNo ∧ sectionNo≤105)
abbrev policeNotice (lead : Nat) (state town : Bool) :=
  24≤lead ∧ state=true ∧ town=true
abbrev permitCopy (written given : Bool) := written=true ∧ given=true

--@ 33722 33665 33666 | 纵火犯普通假释临释通知消防总监与许可生效前至少二十四小时通知两级警察并行，二者不能替代交付书面条件 | sectionNo为枚举编码102至105依次指266章102、102A、102B、102C，不是条号运算，警察通知另须书面含条件
theorem threeNotices (n : Nat) :
    fireNotice true 0 ∧ fireNotice false 105 ∧ ¬fireNotice false 106 ∧
    (policeNotice n true true ∧ ¬permitCopy true false ↔ 24≤n) ∧
    ¬policeNotice 24 true false ∧ ¬permitCopy false true := by
  simp [fireNotice, policeNotice, permitCopy]

abbrev unlawfulBenefit (known value proper appointment : Bool) :=
  (known=true ∧ value=true ∧ proper=false) ∨ appointment=true
abbrev disclosing (before consent additional immediately : Bool) :=
  before=true ∧ consent=true ∧ (additional=true → immediately=true)
abbrev representationPenalty (fine months : Nat) :=
  (0<fine ∨ 0<months) ∧ fine≤5000 ∧ months≤24

--@ 33726 33727 33728 | 正当律师费例外不及许诺职位，也不免事前宣誓披露与额外不同报酬即时补报；违反任一有罚金、监禁或并科上界 | 仅代办指定申请且已取得书面同意，报酬内容与明细真实，其余条款已核，未推具体量刑
theorem feesAndStatement (f b : Bool) :
    (¬unlawfulBenefit true true true false ∧ ¬disclosing true true f b ↔
      f=true ∧ b=false) ∧ unlawfulBenefit true false true true ∧
    ¬disclosing false true false true ∧ representationPenalty 5000 24 ∧
    representationPenalty 0 24 ∧ ¬representationPenalty 5001 0 ∧
    ¬representationPenalty 0 25 := by
  cases f <;> cases b <;> decide

/- XI. Executive clemency and termination. -/
abbrev petitionContents (application appended printed : Bool) :=
  (application && appended, printed)
abbrev forwardingRequired (confined misdemeanor : Bool) :=
  confined=true ∨ misdemeanor=false
abbrev earlyReferral (written beforeBoard : Bool) :=
  written=true ∧ beforeBoard=true

--@ 33709 33711 33729 | 申请表印有费用禁令等四条并不构成申请内容，仍须书面先交咨询委员会；非在押轻罪者例外仅针对抄送官员 | 机关转送义务只核是否应抄送，限普通赦免，非缓期、死刑或宪法特别案，附签字陈述齐备，不将免抄送延伸到免受理
theorem printedNotFiled (c m : Bool) :
    (¬forwardingRequired c m ↔ c=false ∧ m=true) ∧
    (petitionContents true true true).1=(petitionContents true true false).1 ∧
    (petitionContents false true true).1=false ∧
    ¬earlyReferral false true ∧ ¬earlyReferral true false := by
  cases c <;> cases m <;> decide

abbrev substantiveScreen (statute guidelines : Bool) := statute=true ∧ guidelines=true
abbrev eligibleVote (personal appearance partiality : Bool) :=
  personal=false ∨ (appearance=false ∧ partiality=false)
abbrev reportClock (hearing notified : Bool) (weeks months : Nat) :=
  if hearing then notified=true ∧ months≤6 else weeks≤10

--@ 6367 33711 | 实质不符一类标准即进建议驳回路径，私人关联致偏颇观感即可应回避；咨询委员会决定听证并告州长才改用六月内听证报告 | 仅委员会行政审查与建议，非州长决定，普通十周从原收件计，官员六周内未回应不暂停，非安排听证当然延期
theorem recommendations (g : Bool) (w m : Nat) :
    (reportClock true true w m ∧ ¬reportClock false true w m ↔ m≤6 ∧ 10<w) ∧
    ¬reportClock true false w m ∧ ¬substantiveScreen g false ∧
    ¬eligibleVote true true false ∧ ¬eligibleVote true false true := by
  simp [reportClock, substantiveScreen, eligibleVote]

abbrev advisoryNotice (writtenGov state doc sheriff : Bool) (lead : Nat) :=
  writtenGov=true ∧ (if state then doc=true else sheriff=true) ∧ 30≤lead
abbrev councilNotice (ag prosecutor : Bool) := ag=true ∧ prosecutor=true
abbrev rollCall (yes present filed : Nat) (quorum publicHearing : Bool) :=
  quorum=true ∧ publicHearing=true ∧ present<2*yes ∧ filed≤3

--@ 6368 6346 33710 33709 | 赦免咨询听证与行政会议另行通知，州监禁重罪者即使先通知专员与被害人仍不代执行秘书告检方，行政会议出席半数票不构成多数 | 离听证三十日含当日，其他收件方均齐，另示县监禁通知警长；转行政会议后有法定人数及公开听证，三日内交认证唱名票
theorem twoHearings (h : Nat) :
    (advisoryNotice true true true false h ∧ ¬councilNotice true false ↔ 30≤h) ∧
    ¬advisoryNotice true false true false 30 ∧ advisoryNotice true false false true 30 ∧
    ¬rollCall 3 6 3 true true ∧ rollCall 4 6 3 true true ∧
    ¬rollCall 4 6 4 true true ∧ ¬rollCall 4 6 3 true false := by
  simp [advisoryNotice, councilNotice, rollCall]

abbrev publicApplication (advisory governor : Nat) (law : Bool) (now : Nat) :=
  if law then advisory≤now else governor≤now
abbrev publicSubmission (submitted received designated : Bool) :=
  submitted=true ∧ received=true ∧ designated=false

--@ 33709 33711 6369 6371 | 非保密申请本体若误把州长收件当唯一公开起点，差异精确落在咨询委员会收件至州长收件前；听证后建议另看提交及收讫 | §900.05只写稍后充分节点不明禁更早，法定强制公开的结论建议不能仅凭宽泛保密语抹去；指定只试合法可保密材料，排除封存后问题
theorem publicWindows (a g d : Nat) :
    (publicApplication a g true d ∧ ¬publicApplication a g false d ↔ a≤d ∧ d<g) ∧
    ¬publicSubmission true false false ∧ ¬publicSubmission true true true ∧
    publicSubmission true true false := by
  simp [publicApplication, publicSubmission]

abbrev arrestSteps (held writtenNotice : Bool) := held=true ∧ writtenNotice=true
abbrev violation (ownStatement evidence : Bool) := ownStatement=true ∨ evidence=true
abbrev remand (unexpired other outDays : Nat) (countLiberty : Bool) :=
  other + (unexpired - if countLiberty then outDays else 0)

--@ 33713 33714 | 附条件赦免违约后即时拘留与书面通知先于审查，证据可不依本人承认；认定违约若另有刑则期满才续服且不抵赦免至再捕时间 | 限依法审查后认定、固定未满刑期；查明未违须释放，未推证据不足等于认定无违约
theorem pardonRemand (r o n : Nat) (e : Bool) :
    (violation false e ↔ e=true) ∧ ¬arrestSteps true false ∧
    (remand r o n true < remand r o n false ↔ 0<r ∧ 0<n) ∧
    remand r o n false=o+r := by
  simp [violation, arrestSteps, remand]
  omega

abbrev warrantReturn (signed originalToSecretary certified clerkAbstract : Bool) :=
  signed=true ∧ originalToSecretary=true ∧ certified=true ∧ clerkAbstract=true
abbrev mayUseSealed (laterSentencing listedCharge : Bool) :=
  laterSentencing=true ∨ listedCharge=true

--@ 33715 33709 | 赦免执行后原签复命交秘书与核证副本交定罪法院并作摘要并行，封存不取消存档；后罪量刑或特列指控仍可能使用 | 仅普通赦免非减刑，法定举证例外不作普遍公开权；雇佣等另禁不利使用
theorem filingNotDisclosure (s l : Bool) :
    (warrantReturn true true true true ∧ ¬mayUseSealed s l ↔ s=false ∧ l=false) ∧
    ¬warrantReturn true true false true ∧ ¬warrantReturn true false true true := by
  cases s <;> cases l <;> decide

abbrev reduced (standardMonths : Nat) (low compliant : Bool) :=
  6≤standardMonths ∧ low=true ∧ compliant=true
abbrev durationGate (months : Nat) (camp : Bool) :=
  12≤months ∨ (camp=true ∧ 4≤months)
abbrev terminationGate (duration passedScreen publicInterest : Bool) (members yes : Nat) :=
  duration=true ∧ passedScreen=true ∧ publicInterest=true ∧ members<2*yes

--@ 33662 6361 6362 6363 6364 | 特训营后合格假释四至十一月才有时长门差；低风险减督仍须标准监督满六月，终刑须独立审查、公益及全体多数 | 假设已成功完成特训营作条件比较，非断言项目仍招生；其余§700.04条件另设输入，不作无条件适格或当然发证
theorem terminationGateways (n : Nat) (p : Bool) :
    (durationGate n true ∧ ¬durationGate n false ↔ 4≤n ∧ n≤11) ∧
    ¬reduced 5 true true ∧ reduced 6 true true ∧
    ¬terminationGate true true true 6 3 ∧ ¬terminationGate true false true 6 4 ∧
    (terminationGate true true p 6 4 ↔ p=true) := by
  simp [durationGate, reduced, terminationGate]
  omega

abbrev terminationTime (notify send vote decision : Nat) (expanded : Bool) :=
  notify≤10 ∧ send≤45 ∧ (vote≤60 ∨ expanded=true) ∧ decision≤30
abbrev certificateCopy (retired toJudge toRegional : Bool) :=
  if retired then toRegional else toJudge

--@ 6365 33662 | 完备适格终刑申请的首次通知十日含在法务四十五日内，未扩展时投票与决定合计全程至多一百三十五日；原审法官退休改送区域法官 | 同日交接，票后只测决定时限，不另加首个十日；多数扩展仅为补正或听证，投票前联系及专员副本另须完成
theorem terminationClock (n s v d : Nat) (h : terminationTime n s v d false) :
    s+v+d≤135 ∧ (s+v+d=135 ↔ s=45 ∧ v=60 ∧ d=30) ∧
    terminationTime 10 45 61 30 true ∧ ¬terminationTime 10 46 60 30 true ∧
    certificateCopy true false true=true ∧ certificateCopy false false true=false := by
  simp [terminationTime] at h
  simp [terminationTime, certificateCopy]
  omega

abbrev protectedDecision (promised harm stillNecessary : Bool) :=
  promised=true ∧ harm=true ∧ stillNecessary=true
abbrev mayErase (parole dead : Bool) := parole=false ∨ dead=true

--@ 33661 33732 6343 | 已承诺保密且确需防人身伤害的被害陈述可在决定中隔离，必要性消失即失此依据，听证录音仍不能因公开而删除 | 仅持续假释对象已入决定的片段，其他侦查与来源事由排除，停止假释或死亡只是可删门，未给录音本身公开结论
theorem retainVsSegregate (p d : Bool) :
    (¬mayErase p d ↔ p=true ∧ d=false) ∧ protectedDecision true true true ∧
    ¬protectedDecision true true false ∧ ¬protectedDecision false true true := by
  cases p <;> cases d <;> decide

abbrev privateDemand (subpoena order : Bool) := subpoena=true ∧ order=true
abbrev showRecords (judge districtAttorney : Bool) := judge=true ∨ districtAttorney=true
abbrev rawCORI (part500 part803 : Bool) := part500=true ∧ part803=true

--@ 6352 6353 33806 33754 | 一般个人请求假释委原始CORI须同时满足两套规则、有效传票与法院令，监所内送达另限主体；传统指纹记录的检方展示令不能互换 | 固定依法应适用的机关与分别两类材料，排除状态查询、追缉、摘要、自查等其他通路；仅当文书须在监所内送达才测试送达
theorem differentRecordRoutes (s c : Bool) :
    (showRecords false true ∧ ¬privateDemand s c ↔ s=false ∨ c=false) ∧
    ¬processGate true false false ∧ processGate true false true ∧
    ¬rawCORI true false ∧ ¬rawCORI false true := by
  cases s <;> cases c <;> decide

abbrev disseminate (criminal police need : Bool) :=
  (criminal,criminal && need,criminal || police)
abbrev inspectOwn (harm source redacted : Bool) :=
  (harm=true ∨ source=true) → redacted=true

--@ 6354 6356 6358 6359 | 刑事司法机关收CORI、履职必要评估资料及情报限定对象三门不同；本人查阅仍有防伤害或保护来源遮蔽 | 返回三位依次为法定收件、酌给资格与对象必要门，非均须交付；本人资格已核，harm与source指确需删节
theorem threeInformationTypes (h s : Bool) :
    disseminate true false false=(true,false,true) ∧
    disseminate true false true=(true,true,true) ∧
    disseminate false false true=(false,false,false) ∧
    (inspectOwn h s false ↔ h=false ∧ s=false) := by
  cases h <;> cases s <;> decide

abbrev violent (months : Nat) (arson force explosives seriousRisk : Bool) :=
  12≤months ∧ (arson=true ∨ force=true ∨ explosives=true ∨ seriousRisk=true)
abbrev testimony (violentCrime listedSex registered relatedCharge : Bool) :=
  (violentCrime=true ∨ listedSex=true) ∧ registered=true ∧ relatedCharge=false
abbrev exclusionDiscretion (breach permissionUsed : Bool) := breach=true ∧ permissionUsed=true
abbrev deceasedFamily (fatal life firstAdult hospital : Bool) :=
  (fatal=true ∨ life=true) ∧ firstAdult=false ∧ hospital=false

--@ 33674 33671 6347 6348 6349 | 暴力罪纵火一路须有一年监禁，列举性犯罪单独触发；已登记未成年人父母因相关犯罪被控仍排除，死亡案家属另有代表路径 | 州普通非无期、非Bridgewater，另示医院排除，不处理新成年人判例；登记与认证齐，出席秩序限制仍可排除，不推当然发言
theorem accessForVictims (n : Nat) (r : Bool) :
    (violent n true false false false ↔ 12≤n) ∧
    (testimony false true true r ↔ r=false) ∧ ¬testimony true false false false ∧
    deceasedFamily true false false false ∧ ¬deceasedFamily true false false true ∧
    testimony true false true false ∧ exclusionDiscretion true true ∧ ¬exclusionDiscretion false true := by
  simp [violent, testimony, deceasedFamily, exclusionDiscretion]

abbrev hearingNotification (registered responded independentDelay : Bool) :=
  (registered,registered && responded, independentDelay)
abbrev victimTime (immediatePhone : Bool) (days workingDays : Nat) :=
  (immediatePhone,decide (14≤days),decide (workingDays=1))

--@ 6355 6343 6345 6351 | 登记被害人未回应不推迟普通听证，普通决定下一工作日通知；撤销不获确认须立即电话，确认并再假释至少释放前十四日 | 三种独立场景，最后两项仅撤销特别通知，未将普通决定日当释放日；回应位只记已收到回复
theorem victimClocks (d : Nat) (p : Bool) :
    (hearingNotification true false p).2.2=(hearingNotification true true p).2.2 ∧
    (hearingNotification true false p).1=true ∧
    (victimTime true d 1=(true,true,true) ↔ 14≤d) ∧
    victimTime false 14 2=(false,true,false) := by
  simp [victimTime]

/- XII. Ordinary parole: release, suspension and revocation are distinct. -/
abbrev fixedSentence (days : Nat) := 60≤days
abbrev panelSeen (assigned : Bool) (n : Nat) := (if assigned then 2 else 3)≤n
abbrev canParticipate (conflict withdrawn : Bool) := conflict=true → withdrawn=true
abbrev federalHearing (lead : Nat) (written : Bool) := 120≤lead ∧ written=true

--@ 33654 33675 6289 6290 6304 | 普通监禁总刑期六十日达一门，依法指定三人小组与一般州申请会见人数差恰为二人；涉案委员须回避，另在联邦服麻州刑者代审请求有一百二十日前书面门 | 排部分缓刑与特别刑，不推已经可获释，回避后重新配足适格人；外地报告后麻州仍决定
theorem membersSeen (n : Nat) :
    (panelSeen true n ∧ ¬panelSeen false n ↔ n=2) ∧
    fixedSentence 60 ∧ ¬fixedSentence 59 ∧ ¬canParticipate true false ∧
    federalHearing 120 true ∧ ¬federalHearing 119 true ∧ ¬federalHearing 120 false := by
  simp [fixedSentence, panelSeen, canParticipate, federalHearing]
  omega

abbrev recordForBoard (recent juvenileAvailable juvenileFiled : Bool) :=
  recent=true ∧ (juvenileAvailable=true → juvenileFiled=true)
abbrev felonyReview (lead : Nat) (extraSubmitted : Bool) :=
  90≤lead ∧ extraSubmitted=true
abbrev ordinaryRelease (riskConsidered lawfulLikely compatible : Bool) :=
  riskConsidered=true ∧ lawfulLikely=true ∧ compatible=true

--@ 33676 33677 33661 6292 | 普通州重罪首个资格日前九十日补足资料不等于达到听证六十日窗口；可得少年记录须早收，行为良好不替代风险与公益判断 | 重罪高院判期超一年，未延期、无例外，其他因素均已考虑，未采用任何建议为拘束
theorem recordsFirst (n : Nat) (a : Bool) :
    (felonyReview n true ∧ ¬(n≤60) ↔ 90≤n) ∧
    (recordForBoard true a false ↔ a=false) ∧
    ¬ordinaryRelease false true true ∧ ¬ordinaryRelease true false true ∧
    ¬ordinaryRelease true true false := by
  simp [felonyReview, recordForBoard, ordinaryRelease]
  omega

abbrev requiredReviewYear (habitual concurrentCivil : Bool) : Nat :=
  if habitual then 2 else if concurrentCivil then 3 else 1
abbrev extendedReview (habitualB guideline : Bool) := habitualB=false ∧ guideline=false

--@ 33670 6296 6288 | 初次拒绝后普通年审与§25(a)惯犯二年复审及特定民事并收三年复审分开；§25(b)和量刑指引判处不入该二年门 | 三者互斥且均非无期，未经提早或延期；民事并收限性危险人及并行刑，不推§25(e)特别例外或其他假释资格
theorem separateCalendars (b g : Bool) :
    requiredReviewYear true false=2 ∧ requiredReviewYear false false=1 ∧
    requiredReviewYear false true=3 ∧
    (¬extendedReview b g ↔ b=true ∨ g=true) := by
  cases b <;> cases g <;> decide

abbrev childChange (support revokedPermit : Bool) := support=false ∨ revokedPermit=true
abbrev physicalRelease (process serving signedPermit : Bool) :=
  (process=true → serving=true) ∧ signedPermit=true

--@ 6293 6294 33661 | 附带法律程序释放须请求机关在场，标准条件签字不能替代；规章一般变更权受法条抚养条件冻结，未撤许可时排该项 | 仅审查两门，不推许可撤销后可任意改动或有权改法院抚养令，其他前置条件已满足
theorem supportConstraint (s v : Bool) :
    (¬childChange s v ↔ s=true ∧ v=false) ∧
    ¬physicalRelease true false true ∧ ¬physicalRelease false false false ∧
    physicalRelease true true true := by
  cases s <;> cases v <;> decide

abbrev postponeWaiver (hours : Nat) (life unavailable : Bool) :=
  life=true ∧ unavailable=false ∧ hours<24
abbrev formalWaiver (informed written witnessed : Bool) :=
  informed=true ∧ written=true ∧ witnessed=true
abbrev otherAssistance (barrier qualified permission : Bool) :=
  barrier=true ∧ qualified=true ∧ permission=true

--@ 6297 6298 6295 | 可假释无期自愿推迟在二十四小时内的特别弃权规则排客观不能到场者；普通明示弃权须告知及书面见证，语言障碍可另酌准合格代理 | 只取二十三与二十五小时，保留七日内复核，排人为不出席与二十四整边界；语言障碍致无理解能力，未判律师宪法权
theorem postponedHearing (u p : Bool) :
    (postponeWaiver 23 true u ↔ u=false) ∧ ¬postponeWaiver 25 true false ∧
    ¬formalWaiver false true true ∧ ¬formalWaiver true true false ∧
    (otherAssistance true true p ↔ p=true) := by
  simp [postponeWaiver, formalWaiver, otherAssistance]

abbrev hearingFile (lead : Nat) (written confidential : Bool) :=
  30≤lead ∧ written=true ∧ confidential=false
abbrev denialNotice (spoken : Bool) (days : Nat) := spoken=true ∧ days≤21
abbrev fullNext (referred retained : Bool) := referred=true ∨ retained=true

--@ 6299 6300 6303 6302 | 普通非无期拒绝案当场口告仍须决定后二十一日内书面理由；案卷预取三十日书面申请不及保密部分，单次全会移送不自动延续 | 非被害人开放听证，初次已移全会，后案仅问另行移送或决定保留
theorem disclosureClocks (d n : Nat) (r k : Bool) :
    (hearingFile n true false ∧ ¬denialNotice true d ↔ 30≤n ∧ 21<d) ∧
    ¬hearingFile 30 true true ∧ ¬denialNotice false 21 ∧
    (¬fullNext r k ↔ r=false ∧ k=false) := by
  cases r <;> cases k <;> simp [hearingFile, denialNotice, fullNext]

abbrev suspensionLifted (adverse confirmed : Bool) := adverse=true → confirmed=true
abbrev releaseDay (good newSignificant : Bool) := good=true ∧ newSignificant=false
abbrev rescindWaiver (notice signed dated witnessed : Bool) :=
  notice=true ∧ signed=true ∧ dated=true ∧ witnessed=true

--@ 6305 6306 6309 | 许可交付前新不利消息虽未达到重大仍须等维持通知，收到法定书面通知后弃撤期听证须签日见证并导致原批准作废 | 限保持行为且新材料如提高戒备级别非既往已知，弃权结果只取依法有效自愿书面情形，不等同释放后撤销
theorem pendingInvestigation (newInfo significant : Bool) :
    (releaseDay true significant ∧ ¬suspensionLifted newInfo false ↔
      significant=false ∧ newInfo=true) ∧
    rescindWaiver true true true true ∧ ¬rescindWaiver false true true true ∧
    ¬rescindWaiver true true false true := by
  simp [releaseDay, suspensionLifted, rescindWaiver]

abbrev lateNotice (hours : Nat) := hours<72
abbrev documentRequest (calendarDays : Nat) (written : Bool) := 3≤calendarDays ∧ written=true
abbrev mayDelay (improper needsInterpreter absent absentSelfCaused : Bool) :=
  improper=true ∨ needsInterpreter=true ∨ (absent=true ∧ absentSelfCaused=false)

--@ 6307 6308 6310 | 原释放日期撤回听证书面通知七十二小时与在押者书面调取三日可反向错开，欠通知和需翻译各可支持延期 | 固定无时区变化，例为周五下午二时开庭、周二四时通知、同日五时申请，日历按日期差；延期仅看列举事由，另示缺席可归责本人不算客观不能
theorem calendarNotHours :
    lateNotice 70 ∧ ¬lateNotice 72 ∧ documentRequest 3 true ∧ ¬documentRequest 2 true ∧
    mayDelay true false false false ∧ mayDelay false true false false ∧
    ¬mayDelay false false true true ∧ mayDelay false false true false := by
  decide

abbrev disclosed (raw summary : Bool) := raw=true ∨ summary=true
abbrev requestDuty (requested conceded convicted goodCause : Bool) :=
  requested=true ∧ conceded=false ∧ convicted=false ∧ goodCause=false
abbrev crossRequired (present exception : Bool) := present=true ∧ exception=false

--@ 6311 6336 6324 6325 | 撤期与最终撤销均不能用完全未披露材料；初步程序在承认违约或新罪定罪时可免要求不利证人出席，但已出席者若无正当理由仍准交叉询问 | 限已请求，保密仅可依法摘要，免要求出席与禁止交叉问询各用自己的理由，未保证证人必来
theorem adverseWitness (c v : Bool) :
    (¬requestDuty true c v false ∧ crossRequired true false ↔ c=true ∨ v=true) ∧
    ¬requestDuty true false false true ∧ ¬crossRequired true true ∧
    ¬disclosed false false ∧ disclosed false true := by
  cases c <;> cases v <;> decide

abbrev ordinaryRevocation (time expiry : Nat) (fraud breach alternatives : Bool) :=
  time<expiry ∧ (fraud=true ∨ breach=true) ∧ alternatives=true
abbrev communityHearing (report reviewed evidence : Bool) (lead : Nat) :=
  report=true ∧ reviewed=true ∧ evidence=true ∧ 48≤lead

--@ 33689 6315 6316 6317 | 发证所依欺诈信息可独立进入撤销门，仍限期满前并考虑较轻替代；违约报告上级复核不代社区初听所需证据与通知 | 撤销及收监只核必要门；仅欺诈或违约两分支，报告路径另以已指控为前提
theorem reviewNotProof (d e h : Nat) :
    (ordinaryRevocation d e true false true ↔ d<e) ∧
    ¬ordinaryRevocation d e true true false ∧
    (communityHearing true true true h ↔ 48≤h) ∧
    ¬communityHearing true false true 48 ∧ ¬communityHearing true true false 48 := by
  simp [ordinaryRevocation, communityHearing]

abbrev provisional (superior : Bool) (days : Nat) := superior=true ∧ days≤15
abbrev arrestAuthority (emergency member designee probable : Bool) :=
  probable=true ∧ (member=true ∨ (emergency=true ∧ designee=true))
abbrev creditedInterval (temporary vacated : Bool) (inside : Nat) :=
  if temporary || vacated then inside else 0

--@ 33690 33691 6318 6328 6329 | 撤回临时令和撤销失因正式令均计中间日，单纯撤回未送达正式令不计；紧急指定人仍需合理根据 | 只数签发次日起撤回日前完整日，排另刑、无罪回溯与其他独立羁押，vacated需新材料推翻合理根据及合规表决；临时令无中断或续发
theorem withdrawnOrVacated (d : Nat) (e : Bool) :
    (creditedInterval true false d≠creditedInterval false false d ↔ 0<d) ∧
    creditedInterval false true d=creditedInterval true false d ∧
    (arrestAuthority e false true true ↔ e=true) ∧
    ¬arrestAuthority true false true false ∧ provisional true 15 ∧
    ¬provisional true 16 ∧ ¬provisional false 15 := by
  simp [creditedInterval, arrestAuthority, provisional]
  omega

abbrev prelimDue (postponed waived substitute : Bool) (d : Nat) :=
  (postponed=false ∧ waived=false ∧ substitute=false) → d≤15
abbrev preliminaryWritten (notified written dated witnessed : Bool) :=
  notified=true ∧ written=true ∧ dated=true ∧ witnessed=true
abbrev secondTemporary (postponed chairAuthorized : Bool) (extra : Nat) :=
  postponed=true ∧ chairAuthorized=true ∧ extra≤15

--@ 6318 6319 6321 6322 6323 | 临时令送达第十六日错过普通初听，合法延期、有效弃权、大陪审团起诉替代均可排除此十五日门；续令仍须授权且至多再十五日 | 无入院停表，主席含指定委员，延期应尽快重排，三项为独立测试；弃权须先完整书面通知再有日期、书面和职员见证
theorem temporaryClocks (p w indictment : Bool) :
    (prelimDue p w indictment 16 ↔ p=true ∨ w=true ∨ indictment=true) ∧
    ¬preliminaryWritten true true false true ∧ preliminaryWritten true true true true ∧
    secondTemporary true true 15 ∧ ¬secondTemporary false true 15 ∧
    ¬secondTemporary true true 16 := by
  cases p <;> cases w <;> cases indictment <;> decide

abbrev noticeHours (preliminary : Bool) (hours : Nat) :=
  (if preliminary then 48 else 72)≤hours
abbrev writtenOutcome (days : Nat) := days≤21
abbrev decidedBy (recommended first second third : Bool) :=
  if recommended=first then first else if first=second then first else third

--@ 6320 6326 6327 6332 6339 | 初听书面通知够四十八小时仍可能不足终听七十二小时；初听首委员不从建议且第二委员又异议才由第三票定，初终书面决定各有二十一日 | 终听限非无期已口告维持撤销、未再假释；初听另须及时通知，不把上限当可拖延许可，二值结论不含弃权
theorem noticeAndVotes (h : Nat) (m t : Bool) :
    (noticeHours true h ∧ ¬noticeHours false h ↔ 48≤h ∧ h≤71) ∧
    decidedBy (!m) m (!m) t=t ∧ decidedBy (!m) m m t=m ∧
    writtenOutcome 21 ∧ ¬writtenOutcome 22 := by
  cases m <;> simp [noticeHours, decidedBy, writtenOutcome] <;> omega

abbrev delayGround (granted panel obstruction : Bool) :=
  granted=true ∨ panel=true ∨ obstruction=true
abbrev deniedWitness (written reasons : Bool) := written=true ∧ reasons=true

--@ 6331 6333 6335 | 终听前书面申请不利证人可使小组为裁定而延期，实际延期可延长约六十日安排；拒绝证人须书面说明理由 | 只申请未获准不当然延长；不起算为精确六十日，排中间刑，是否有正当理由传唤另决
theorem postponementNotRequest (p o : Bool) :
    (delayGround false p o ↔ p=true ∨ o=true) ∧
    ¬deniedWitness true false ∧ ¬deniedWitness false true ∧
    delayGround true false false := by
  simp [delayGround, deniedWitness]

abbrev finalRecord (audio deliberations : Bool) :=
  audio=true ∧ deliberations=false
abbrev ordinaryRestore (hours : Nat) (necessaryPlan necessaryNotice : Bool) :=
  hours≤24 ∨ necessaryPlan=true ∨ necessaryNotice=true
abbrev finalPanel (life full : Bool) := life=true → full=true

--@ 6330 6337 6338 | 终听录音不及非无期闭门评议，未证违约超过二十四小时恢复须有必要安置或通知事由；无期须全会终票 | 只取法定延迟例外门，不推出任意延长；无期只限有假释资格者
theorem deliberationSeparate (p n : Bool) :
    finalRecord true false ∧ ¬finalRecord true true ∧
    (ordinaryRestore 25 p n ↔ p=true ∨ n=true) ∧ ordinaryRestore 24 false false ∧
    ¬finalPanel true false ∧ finalPanel true true := by
  simp [finalRecord, ordinaryRestore, finalPanel]

abbrev combined (day : Nat) (appealGround newGround : Bool) :=
  day≤30 ∧ appealGround=true ∧ newGround=true
abbrev standAlone (day : Nat) (newGround : Bool) := 90≤day ∧ newGround=true

--@ 6340 6341 6342 | 假释不利决定首份书面申诉同时提重议可免等九十日，若均具独立合格理由则两路同时不通恰是第三十一至八十九日 | 通知即日书面收悉，限同一首个十二月内、无曾驳回理由，排补正、上级申诉、机关自行重议及送交顺延
theorem reconsiderationGap (d : Nat) :
    (¬combined d true true ∧ ¬standAlone d true ↔ 31≤d ∧ d≤89) ∧
    combined 30 true true ∧ ¬combined 30 false true ∧
    ¬standAlone 90 false ∧ standAlone 90 true := by
  simp [combined, standAlone]
  omega

/- XIII. Outside programs and industrial employment. -/
abbrev outsideNecessary (months : Nat) (listed endorsed approved absolute : Bool) :=
  months≤18 ∧ (listed=true → endorsed=true ∧ approved=true) ∧ absolute=false
abbrev fullScreen (members : Nat) (interview written vote : Bool) :=
  3≤members ∧ interview=true ∧ written=true ∧ vote=true
abbrev communityService (officer both excluded : Bool) :=
  officer=true ∧ both=true ∧ excluded=false

--@ 33791 33792 33793 33794 | 设施外项目个别推荐加批准可过列举罪门仍不解除独立禁止；委员会三人不代访谈和书面票，州县公益服务另需在押及双方筛查 | 分别为§49、49A、49B与县内市镇49C，均非假释，排已关闭设施，绝对排除仅测试明列24B，不推完成治疗即适格
theorem outsideReview (m n : Nat) :
    (outsideNecessary m true true true false ∧ ¬outsideNecessary m true true true true ↔ m≤18) ∧
    ¬outsideNecessary 17 true true false false ∧
    (fullScreen n true true true ∧ ¬fullScreen n true true false ↔ 3≤n) ∧
    ¬communityService true false false ∧ ¬communityService true true true ∧
    communityService true true false := by
  simp [outsideNecessary, fullScreen, communityService]

abbrev speaking (written evaluated escorted sponsorPays : Bool) :=
  written=true ∧ evaluated=true ∧ escorted=true ∧ sponsorPays=true
abbrev supervisedTime (inside outside : Nat) := inside+outside

--@ 33836 33837 33792 | 州公众演讲须49A委员会推荐，县条本身写审慎筛选；即使两者均获准，主办方付路费和全程监管不可少，离所期计刑 | 仅比较两条明示条件，不从§86I沉默推出县免49A；赞助含在押者与护送员费用
theorem speakingTerms (approved paid : Bool) (n d : Nat) :
    (speaking true approved true paid ↔ approved=true ∧ paid=true) ∧
    ¬speaking false true true true ∧ ¬speaking true true false true ∧
    (supervisedTime n d=n ↔ d=0) := by
  simp [speaking, supervisedTime]

abbrev signedWork (worker sheriff employer : Bool) :=
  worker=true ∧ sheriff=true ∧ employer=true
abbrev signer (suffolk deer : Bool) :=
  if suffolk && deer then 1 else 0
abbrev workEscape (withoutPermission intention refused : Bool) :=
  (withoutPermission=true ∧ intention=true) ∨ refused=true
abbrev penaltyMonth (original : Nat) := min 12 original

--@ 33834 33835 | 外出工作计划三方签字缺一不可，Suffolk两处主管按设施替换；擅离须有不返意图才走此支，另有拒命返回独立路径，县刑取原刑和一年较小值 | 只试86F工作释放，1代表波士顿专员、0代表各相应警长，Deer Island属历史制度，不推设施仍运行，不扩张到一般49项目
theorem workReturn (p i r : Bool) (n : Nat) :
    ¬signedWork true true false ∧ ¬signedWork true false true ∧
    ¬signedWork false true true ∧ signer true true=1 ∧ signer true false=0 ∧
    (workEscape p i r ∧ ¬r=true ↔ p=true ∧ i=true ∧ r=false) ∧
    (penaltyMonth n=n ↔ n≤12) := by
  cases p <;> cases i <;> cases r <;>
    simp [signedWork, signer, workEscape, penaltyMonth] <;> omega

abbrev deductionFlow (net assessment lodging travel support welfare agreed : Nat) :=
  (min net assessment,min (net-assessment) lodging,
   net-assessment-lodging-travel-support-welfare-agreed)

--@ 33834 | 县外出就业净收入先抵评估再抵县费，若净额不足覆盖两项，颠倒顺序改变评估所得恰在两项及净额均正 | 比较法定顺序与假设逆序，金额均已核，按可用额截断，不推债务免除；其余四项未尽不作余额支付
theorem wagesOrder (n a c t s w v : Nat) :
    ((deductionFlow n a c t s w v).1≠(deductionFlow n c a t s w v).2.1 ↔
      0<n ∧ 0<a ∧ 0<c ∧ n<a+c) ∧
    ((deductionFlow n a c t s w v).2.2>0 ↔ a+c+t+s+w+v<n) := by
  change (min n a≠min (n-c) a ↔ _) ∧ (n-a-c-t-s-w-v>0 ↔ _)
  omega

abbrev industrialProgram (industry laborContract possible supplies trained : Bool) :=
  industry=true ∧ laborContract=false ∧ (possible=true → supplies=true) ∧ trained=true
abbrev instructor (state commissioner keeper approval : Bool) :=
  if state then commissioner=true else keeper=true ∧ approval=true

--@ 33797 33798 33799 33808 | 狱内工业安排不得直接订犯人劳务合同，公用物品尽可能生产与努力培养手艺同时检查；州和县教员任命有不同审批 | 仅§51产业，trained指尽力办可学职业的项目，非必须学成；不涉外出就业关系
theorem industrialInstruction (a k : Bool) :
    ¬industrialProgram true true true true true ∧
    ¬industrialProgram true false true false true ∧ industrialProgram true false false false true ∧
    ¬industrialProgram true false false false false ∧
    (instructor true true k a ∧ ¬instructor false true k a ↔ k=false ∨ a=false) := by
  cases a <;> cases k <;> decide

abbrev designNotice (lead result : Nat) := 10≤lead ∧ result≤7
abbrev demandCycle (list estimate : Nat) (largeSpecial request : Bool) :=
  list=9 ∧ estimate=11 ∧ (largeSpecial=true → request=true)
abbrev outsideBill (urgent unavailable requested certified : Bool) :=
  urgent=true ∧ unavailable=true ∧ requested=true ∧ certified=true

--@ 33800 33801 33802 33803 | 五月会议须提前十日并在一周内报结果，九月清单和十一月大宗特殊款申请不替代次年紧急外购报销凭证 | 一周按七日，固定指定机关、已通知不能供应且有次年一月可产清单，付款证明确含请购与无法供应
theorem procurementCycle (lead result : Nat) (c : Bool) :
    (designNotice lead result ∧ demandCycle 9 11 true true ↔ 10≤lead ∧ result≤7) ∧
    ¬demandCycle 9 11 true false ∧
    (outsideBill true true true c ↔ c=true) ∧ ¬outsideBill false true true true := by
  simp [designNotice, demandCycle, outsideBill]

abbrev industrialSale (market price : Nat) (authorized : Bool) :=
  market≤price ∧ authorized=true
abbrev privateContractReferral (state governor county : Bool) :=
  if state then governor=true else county=true
abbrev arbitrationMode (design : Bool) : Nat := if design then 2 else 1

--@ 33812 33814 33804 33801 | 代理销售仍受同质同类批发价下限，低于一单位不能以接近市场价替代；价格歧见可仲裁，样式争议须仲裁 | 仅双方规范均适用的供货，另有销售批准，近似要求不单独给容差，2为须、1为可
theorem wholesaleFloor (p : Nat) :
    ¬industrialSale (p+1) p true ∧ industrialSale p p true ∧
    ¬industrialSale p p false ∧ arbitrationMode false=1 ∧ arbitrationMode true=2 := by
  simp [industrialSale, arbitrationMode]

abbrev contractSuccessor (motion : Bool) := motion=true
abbrev refusalCap (willful : Bool) (fine : Nat) :=
  willful=true ∧ fine≤100

--@ 33820 33807 | 买卖争议在州机构转仲裁须州长、县须县委员批准，职位空缺有对方动议继任人须续诉；故意拒绝履行监狱采购要求另有百元上界 | 只试一般合同争议自愿提交，不代替样式争议特别程序；罚款仅故意拒绝分支，非所有合同违约
theorem contractActions (g c : Bool) :
    (privateContractReferral true g c ∧ ¬privateContractReferral false g c ↔
      g=true ∧ c=false) ∧ contractSuccessor true ∧ ¬contractSuccessor false ∧
    refusalCap true 100 ∧ ¬refusalCap true 101 ∧ ¬refusalCap false 10 := by
  simp [privateContractReferral, contractSuccessor, refusalCap]

abbrev replacement (unfit fire malicious newTrade : Bool) :=
  unfit=true ∨ fire=true ∨ malicious=true ∨ newTrade=true
abbrev toolRoute (state appropriated approvedEstimate : Bool) :=
  if state then appropriated=true else approvedEstimate=true
abbrev billSchedule (sworn approved separateSheet : Bool) :=
  sworn=true ∧ approved=true ∧ separateSheet=true

--@ 33810 33811 33819 | 必要设备损毁非唯一购置途径，开新业可独立触发；州一般基金拨款、县预估审批之后，月结仍须宣誓、审批与分账 | 固定各自其余采购程序合法、授权人与监管齐，条件只取指定条文，未免县方按其他法取得经费
theorem equipmentPurchase (s : Bool) :
    replacement false false false true ∧ replacement false true false false ∧
    ¬replacement false false false false ∧ toolRoute true true false ∧
    ¬toolRoute false true false ∧ (billSchedule true true s ↔ s=true) := by
  simp [replacement, toolRoute, billSchedule]

abbrev treasuryDue (monthlyPaid : Bool) (held : Nat) :=
  monthlyPaid=false ∨ 5000≤held
abbrev surplusApproval (admin commissioners treasurer : Bool) :=
  admin=true ∧ commissioners=true ∧ treasurer=true
abbrev completeReport (requested delivered : Bool) := requested=true → delivered=true

--@ 33818 33815 | 县劳动收入即便本月已缴一次再持五千仍须缴库，盈余转一般收入要三方判断，专员另要劳动全报须照送 | 限同一县及劳动收入，月末考察最低月缴，盈余已判超必要开支；报告不被缴款替代
theorem payAgain (held : Nat) :
    (treasuryDue true held ↔ 5000≤held) ∧ treasuryDue false 1 ∧
    ¬surplusApproval true true false ∧ ¬surplusApproval false true true ∧
    ¬completeReport true false ∧ completeReport false false := by
  simp [treasuryDue, surplusApproval, completeReport]
end MA.Rights56
#print axioms MA.Rights56.weeklyVsRolling
#print axioms MA.Rights56.projectionLoss
#print axioms MA.Rights56.separateRules
#print axioms MA.Rights56.noSubstitution
#print axioms MA.Rights56.listVsVisit
#print axioms MA.Rights56.applicability
#print axioms MA.Rights56.publication
#print axioms MA.Rights56.dutyBeforeShiftEnd
#print axioms MA.Rights56.scheduledAction
#print axioms MA.Rights56.additionalFields
#print axioms MA.Rights56.emergencyOversight
#print axioms MA.Rights56.countyOfficials
#print axioms MA.Rights56.entryNotSuspension
#print axioms MA.Rights56.alternativeVisitors
#print axioms MA.Rights56.lawyerVisit
#print axioms MA.Rights56.detection
#print axioms MA.Rights56.protectedPapers
#print axioms MA.Rights56.priorMedication
#print axioms MA.Rights56.delayedAccess
#print axioms MA.Rights56.policyDelivery
#print axioms MA.Rights56.noCost
#print axioms MA.Rights56.videoGap
#print axioms MA.Rights56.consentBoundary
#print axioms MA.Rights56.professionalNumber
#print axioms MA.Rights56.phoneSlots
#print axioms MA.Rights56.suspensionPeriods
#print axioms MA.Rights56.identityIndependent
#print axioms MA.Rights56.programNotCell
#print axioms MA.Rights56.limitedWaiver
#print axioms MA.Rights56.mailGovernance
#print axioms MA.Rights56.accessInEmergency
#print axioms MA.Rights56.historicBalance
#print axioms MA.Rights56.postageNotSecrecy
#print axioms MA.Rights56.presenceAndPurpose
#print axioms MA.Rights56.inspectionAndReading
#print axioms MA.Rights56.countyRejection
#print axioms MA.Rights56.dailyPages
#print axioms MA.Rights56.mailTiming
#print axioms MA.Rights56.mailMonitor
#print axioms MA.Rights56.unforwarded
#print axioms MA.Rights56.bilateralMail
#print axioms MA.Rights56.exhaustionGate
#print axioms MA.Rights56.noTollCap
#print axioms MA.Rights56.agencyNotPlace
#print axioms MA.Rights56.translationAccess
#print axioms MA.Rights56.numbersNotAbuse
#print axioms MA.Rights56.skipFirst
#print axioms MA.Rights56.accessNotMerits
#print axioms MA.Rights56.noSelfReview
#print axioms MA.Rights56.grievanceTimes
#print axioms MA.Rights56.cureWithoutExpansion
#print axioms MA.Rights56.emergencyDifference
#print axioms MA.Rights56.daysNotMonths
#print axioms MA.Rights56.offerVsClaim
#print axioms MA.Rights56.monthlyNotAnnual
#print axioms MA.Rights56.separateSuspensions
#print axioms MA.Rights56.twentyTwo
#print axioms MA.Rights56.reverseDifference
#print axioms MA.Rights56.earlierPrograms
#print axioms MA.Rights56.independentGrounds
#print axioms MA.Rights56.differentCertificates
#print axioms MA.Rights56.expectedNotElapsed
#print axioms MA.Rights56.sanctionCeilings
#print axioms MA.Rights56.distributedExercise
#print axioms MA.Rights56.shortStay
#print axioms MA.Rights56.transferNoReset
#print axioms MA.Rights56.secureReview
#print axioms MA.Rights56.delayedNotWaived
#print axioms MA.Rights56.versionPolarity
#print axioms MA.Rights56.reimbursement
#print axioms MA.Rights56.splitVisit
#print axioms MA.Rights56.interviewLimits
#print axioms MA.Rights56.reportingIntervals
#print axioms MA.Rights56.trainingAndReport
#print axioms MA.Rights56.localDirection
#print axioms MA.Rights56.noClockRestart
#print axioms MA.Rights56.attestedPapers
#print axioms MA.Rights56.hospitalTime
#print axioms MA.Rights56.whoPays
#print axioms MA.Rights56.differentStages
#print axioms MA.Rights56.exactCredits
#print axioms MA.Rights56.beforeOneMonth
#print axioms MA.Rights56.releaseAndCare
#print axioms MA.Rights56.initialIntention
#print axioms MA.Rights56.fourApprovals
#print axioms MA.Rights56.foreignDuration
#print axioms MA.Rights56.signatoryReview
#print axioms MA.Rights56.beyondEighteen
#print axioms MA.Rights56.removedReturn
#print axioms MA.Rights56.nestedLimits
#print axioms MA.Rights56.oralVsWritten
#print axioms MA.Rights56.releaseLayers
#print axioms MA.Rights56.technicalInitiation
#print axioms MA.Rights56.renewedApplication
#print axioms MA.Rights56.countPersons
#print axioms MA.Rights56.distinctRemoval
#print axioms MA.Rights56.examTiming
#print axioms MA.Rights56.escapedRecord
#print axioms MA.Rights56.distinctBooks
#print axioms MA.Rights56.twoPurposes
#print axioms MA.Rights56.publicationVsCopy
#print axioms MA.Rights56.unclaimedYears
#print axioms MA.Rights56.disciplineLimits
#print axioms MA.Rights56.differentMaxima
#print axioms MA.Rights56.separateRecipients
#print axioms MA.Rights56.examVsCourse
#print axioms MA.Rights56.sundayInstruction
#print axioms MA.Rights56.readingSunday
#print axioms MA.Rights56.campIntersection
#print axioms MA.Rights56.preEscapeOnly
#print axioms MA.Rights56.twoCamps
#print axioms MA.Rights56.campTransport
#print axioms MA.Rights56.countyLand
#print axioms MA.Rights56.interstateCourse
#print axioms MA.Rights56.recordVsApply
#print axioms MA.Rights56.cumulativeLimits
#print axioms MA.Rights56.cannotDisplaceLaw
#print axioms MA.Rights56.listVsRules
#print axioms MA.Rights56.staffVsPatient
#print axioms MA.Rights56.reportingAfterChoice
#print axioms MA.Rights56.classificationSteps
#print axioms MA.Rights56.diversionCredit
#print axioms MA.Rights56.savingsBase
#print axioms MA.Rights56.assistanceVsLoan
#print axioms MA.Rights56.dischargeAmounts
#print axioms MA.Rights56.threeNotices
#print axioms MA.Rights56.feesAndStatement
#print axioms MA.Rights56.printedNotFiled
#print axioms MA.Rights56.recommendations
#print axioms MA.Rights56.twoHearings
#print axioms MA.Rights56.publicWindows
#print axioms MA.Rights56.pardonRemand
#print axioms MA.Rights56.filingNotDisclosure
#print axioms MA.Rights56.terminationGateways
#print axioms MA.Rights56.terminationClock
#print axioms MA.Rights56.retainVsSegregate
#print axioms MA.Rights56.differentRecordRoutes
#print axioms MA.Rights56.threeInformationTypes
#print axioms MA.Rights56.accessForVictims
#print axioms MA.Rights56.victimClocks
#print axioms MA.Rights56.membersSeen
#print axioms MA.Rights56.recordsFirst
#print axioms MA.Rights56.separateCalendars
#print axioms MA.Rights56.supportConstraint
#print axioms MA.Rights56.postponedHearing
#print axioms MA.Rights56.disclosureClocks
#print axioms MA.Rights56.pendingInvestigation
#print axioms MA.Rights56.calendarNotHours
#print axioms MA.Rights56.adverseWitness
#print axioms MA.Rights56.reviewNotProof
#print axioms MA.Rights56.withdrawnOrVacated
#print axioms MA.Rights56.temporaryClocks
#print axioms MA.Rights56.noticeAndVotes
#print axioms MA.Rights56.postponementNotRequest
#print axioms MA.Rights56.deliberationSeparate
#print axioms MA.Rights56.reconsiderationGap
#print axioms MA.Rights56.outsideReview
#print axioms MA.Rights56.speakingTerms
#print axioms MA.Rights56.workReturn
#print axioms MA.Rights56.wagesOrder
#print axioms MA.Rights56.industrialInstruction
#print axioms MA.Rights56.procurementCycle
#print axioms MA.Rights56.wholesaleFloor
#print axioms MA.Rights56.contractActions
#print axioms MA.Rights56.equipmentPurchase
#print axioms MA.Rights56.payAgain
