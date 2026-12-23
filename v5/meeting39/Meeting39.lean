import Std
namespace MA.Meeting39
-- Ordinary Open Meeting Law provisions. Remote participation results are for
-- the standing text only, without the temporary Acts 2021 c.20 relaxation.
-- Inputs in days/hours are elapsed counts on the indicated clock.
def physicalGate (n here : Nat) (disability presider : Prop) :=
  presider ∧ (disability ∨ n < 2 * here)
def regularRemote (n here : Nat) (disability presider adopted hard audible video visible : Prop) :=
  physicalGate n here disability presider ∧ adopted ∧ hard ∧ audible ∧ (video → visible)
--@ 22327 22334 16640 | 普通机关采用默认法定人数时，远程参会与缺席成员人数合计严格少于现场人数 | 常设规则，排除临时法、特别授权与残障委员会例外
theorem remoteMinority (n here away absent : Nat) (p a d h v w : Prop)
    (count : n = here + away + absent)
    (ok : regularRemote n here False p a d h v w) : away + absent < here := by
  have hq := ok.1.2.resolve_left id
  omega
--@ 22334 16640 | 已授权的地方残障委员会即使豁免现场法定人数也不能免除主持人亲临与双向听清 | 限常设条款，主持者含主席缺席时的获授权替代者
theorem disabilityFloor (n here : Nat) (p a d h v w : Prop)
    (ok : regularRemote n here True p a d h v w) : p ∧ h :=
  ⟨ok.1.1, ok.2.2.2.1⟩
--@ 22327 22334 16640 | 五人委员会一人现场主持四人远程时，获授权残障委员会与普通机关的现场门槛分离 | 只比较常设门槛，例会多数授权、全体听清、出席困难及其他程序给定
theorem disabilityWitness :
    regularRemote 5 1 True True True True True False False ∧
    ¬ regularRemote 5 1 False True True True True False False := by
  unfold regularRemote physicalGate
  simp
--@ 16640 | 远程音频条件不自动满足视频条件，引入视频时新增现场人员看清要求 | 常设29.10(6)，技术选择与无障碍安排另核
theorem cameraSwitch (n here : Nat) (e p a d h w : Prop)
    (sound : regularRemote n here e p a d h False w) :
    regularRemote n here e p a d h True w ↔ w :=
  ⟨fun r => r.2.2.2.2 trivial, fun vis => ⟨sound.1,sound.2.1,sound.2.2.1,sound.2.2.2.1,fun _ => vis⟩⟩

def voting (remote closed secret roll entered : Prop) :=
  (¬closed → ¬secret) ∧ (closed → roll ∧ entered) ∧ (remote → roll)
--@ 16640 22336 | 有远程成员的公开表决既不可秘密投票也必须唱名，单有公开性不够 | 常设规则29.10(7)(c)，另须记录表决
theorem openRemoteVote (secret roll entered : Prop) :
    voting True False secret roll entered ↔ ¬secret ∧ roll := by
  simp [voting]
--@ 22335 22336 16640 | 闭门期间非远程表决与远程表决在唱名与载入纪要上等价 | 已进入闭门期间，区别于进入前的程序
theorem closedVote (remote secret roll entered : Prop) :
    voting remote True secret roll entered ↔ roll ∧ entered :=
  ⟨fun h => h.2.1 trivial, fun h => ⟨fun f => False.elim (f trivial), fun _ => h, fun _ => h.1⟩⟩

def closeVote (members yes : Nat) (firstOpen roll entered purposes reconvene records : Prop) :=
  firstOpen ∧ members < 2*yes ∧ roll ∧ entered ∧ purposes ∧ reconvene ∧ records
--@ 22327 22335 | 默认法定人数出席且出席者过半赞成仍可能不能闭门，五席三人到会两票即为反例 | §21(b)按全体成员过半解释，假定其他程序及目的齐备
theorem quorumNotEnough :
    5 < 2 * (3:Nat) ∧ 3 < 2 * (2:Nat) ∧
    ¬ closeVote 5 2 True True True True True True := by
  simp [closeVote]

def employeePurpose (hours : Nat) (written waived demandsOpen : Prop) :=
  ((written ∧ 48 ≤ hours) ∨ waived) ∧ ¬demandsOpen
--@ 22335 | 书面合意免掉个别通知后，本人要求公开仍阻断第一项闭门路径 | 限§21(a)(1)列举事项，非单独职业能力评价
theorem waiveNoticeOnly (h : Nat) (w o : Prop) :
    employeePurpose h w True o ↔ ¬o := by simp [employeePurpose]
--@ 22334 22335 | 经过周末的六十小时个别书面通知可达标，而仅十二个计入小时仍不满足一般公告 | 个别通知按经过小时读，非紧急，无放弃或要求公开
theorem separateNotice :
    employeePurpose 60 True False False ∧ (60:Nat)-48 < 48 := by
  simp [employeePurpose]

def schedule (total excluded : Nat) (emergency soon : Prop) :=
  (emergency ∧ soon) ∨ (¬emergency ∧ excluded + 48 ≤ total)
--@ 22327 22334 16632 16633 | 计入时间不足48小时时，须有突发且一般未料到并需立即行动的紧急情形及会前尽早公告 | 已核认紧急事实与合理可行性，剔除周六周日法定假日的并集
theorem shortNotice (t e : Nat) (urgent soon : Prop) (short : t < e + 48) :
    schedule t e urgent soon ↔ urgent ∧ soon := by
  simp [schedule,Nat.not_le_of_lt short]

def localPosting (web clerk online physical : Prop) :=
  clerk ∧ ((web ∧ online) ∨ (¬web ∧ physical))
--@ 22334 16633 | 官方网站方式仍须向书记员或指定人员备案，额外实体张贴不能补足网站缺失 | §20(c)获准替代方式，假设有效采纳与告知
theorem webStillFile (c o p : Prop) :
    localPosting True c o p ↔ c ∧ o := by simp [localPosting]
--@ 16631 16633 | 即使专人递交符合一般送达方式，也不属于州机关会议公告副本的列举寄送方式 | 会议公告不适用一般邮送条款，副本给法规部门
theorem handDeliveryGap (first email hand otherFast : Prop)
    (h : hand) (f : ¬first) (e : ¬email) :
    (first ∨ email ∨ hand ∨ otherFast) ∧ ¬ (first ∨ email) :=
  ⟨Or.inr (Or.inr (Or.inl h)), fun z => z.elim f e⟩

def repost (lead business : Nat) := lead < 48 ∧ 6 < business
--@ 16633 22334 | 网站失效后即使恢复时仍余六小时以上，发现后跨过六个营业小时也触发改期重发 | 官方网站在计入的48小时内失效且营业中发现，完整小时，非紧急
theorem outageExample : repost 24 7 ∧ (6:Nat) < 24 - 7 := by
  simp [repost]
--@ 16633 22334 | 逾期修复后从修复时重发，按一般公告距原会议时间至少还缺八个计入小时 | 假定发现即失效、营业小时均计入公告钟，重发无其他排除时段
theorem outageDelay (lead elapsed : Nat) (bad : repost lead elapsed) :
    lead + 8 ≤ elapsed + 48 := by
  unfold repost at bad
  omega

-- Certificate deadlines use distinct starting events.
def certBoth (delay signedDay : Nat) :=
  delay ≤ signedDay ∧ signedDay ≤ 14 ∧ signedDay ≤ delay + 14
--@ 22334 16634 | 先取得任职资格后收件，若同时满足两份文本，可签证明的日期恰在收件与取得资格后14日之间 | 两周按14日读，限取得证明时间，排除日历顺延
theorem certIntersection (d s : Nat) :
    certBoth d s ↔ d ≤ s ∧ s ≤ 14 := by unfold certBoth; omega
--@ 22334 16634 16632 | 再任取得资格后延迟收件，收件后第14天签新版证明符合收件钟而跨过资格钟 | 适用于须重新签证的再任，未判定材料送达合规性
theorem recertDelay (d : Nat) (late : 0 < d) :
    (d + 14) - d = 14 ∧ 14 < d + 14 ∧ ¬certBoth d (d + 14) := by unfold certBoth; omega
--@ 22334 16634 | 收件拖到资格取得两周以后已不存在兼顾两期限的签证日 | 未论补正与救济
theorem feasibleCert (d : Nat) : (∃ s, certBoth d s) ↔ d ≤ 14 := by
  constructor
  · rintro ⟨s,h⟩
    unfold certBoth at h
    omega
  · intro h
    exact ⟨d, (certIntersection d d).mpr ⟨Nat.le_refl d,h⟩⟩
--@ 22327 22328 | 五人咨询委员会两名联席主席全部出席还差至少一名成员才到默认法定人数 | 假定适用§18一般多数且五席均有人
theorem reportCommission (others : Nat) : (5 < 2 * (2 + others)) ↔ 1 ≤ others := by omega

def minutesOrdinary (third doneDay : Nat) := doneDay ≤ max third 30
def reviewRelease (next doneDay : Nat) := doneDay ≤ min next 30
--@ 22336 16641 | 同日开会并收到闭门纪要请求时，按期审查释放的日期一定在通常制作批准上限内 | 前未复审且有无豁免部分，后续三次会议确定，比较日期不推定批准
theorem releaseBeforeApprovalCap (n third day : Nat) (ok : reviewRelease n day) :
    minutesOrdinary third day := by
  unfold reviewRelease at ok
  unfold minutesOrdinary
  omega
--@ 22336 16641 | 两种期限相同当且仅当下次和第三次会议同落在第30天 | 同一时点起算，允许同日多会，无延迟正当事由
theorem twoClocksEqual (n third : Nat) (order : n ≤ third) :
    min n 30 = max third 30 ↔ n = 30 ∧ third = 30 := by omega
--@ 22336 16641 | 纪要请求十日答复与批准的一般期限均能满足而复审释放仍逾期 | 闭门纪要原未复审，有可公开部分，同日请求，下次会第5日
theorem meetingGap :
    (8:Nat) ≤ 10 ∧ minutesOrdinary 42 8 ∧ ¬ reviewRelease 5 8 := by
  simp [minutesOrdinary,reviewRelease]

def exemptOpen (evaluation memberMade hiring resume : Prop) :=
  (evaluation ∧ ¬memberMade) ∨ (hiring ∧ ¬resume)
--@ 22336 | 公开会纯招聘用途材料中，申请人的简历不能随其他申请材料一并按人事资料豁免 | §22(e)局限两类列举例外
theorem applicationException (made resume : Prop) :
    exemptOpen False made True resume ↔ ¬resume := by simp [exemptOpen]

def closedAccess (served privilege otherExemption : Prop) :=
  served ∧ ¬privilege ∧ ¬otherExemption
--@ 22335 22336 | 谈判策略闭门会已不危及谈判立场时，律师保密特权和其他适用豁免仍可分别阻断相应部分披露 | 限合法§21(a)(3)会议，逐片段判断§22(f)
theorem strategyAfter (p e : Prop) : ¬ closedAccess True p e ↔ p ∨ e := by
  unfold closedAccess
  classical
  by_cases hp : p <;> simp [hp]
--@ 22336 16640 | 实际使用的资料即使不便预发给远程成员，仍须进入纪要清单和正式记录 | 限合理预计使用且实用的文件，预发仅在可行时
theorem exhibits (feasible sent listed retained : Prop)
    (used : listed ∧ retained) (infeasible : ¬feasible) :
    (feasible → sent) ∧ listed ∧ retained :=
  ⟨fun h => (infeasible h).elim,used⟩

def investigationWindow (discovery body ag : Nat) :=
  discovery ≤ body ∧ body ≤ discovery + 30 ∧ body + 30 ≤ ag ∧ ag ≤ discovery + 90
--@ 22337 16635 | 相对合理发现日计时，即便在本机关申诉最后一天提交，向总检察长申诉仍有至少30日首尾间距 | 按§29.05迟延发现解释，不含延期、调解，申诉人不满意且材料齐备
theorem appealSpan (start body : Nat) (lo : start ≤ body) (hi : body ≤ start + 30) :
    investigationWindow start body (body + 30) ∧
    investigationWindow start body (start + 90) ∧ body + 30 + 30 ≤ start + 90 := by
  unfold investigationWindow
  omega
--@ 22337 16635 | 不可合理知悉的事实第40日应发现，当天申诉第70日上报满足规章期限而超过§23(b)按事发日起算的字面30日 | 假想时间线，比较文本未判规范抵触，按规章90日为上限解释
theorem latentGap :
    investigationWindow 40 40 70 ∧ ¬ ((40:Nat) ≤ 0 + 30) := by
  simp [investigationWindow]

def mediationThreshold (sameBody sameMunicipality : Nat) (inTime refused : Prop) :=
  (5 ≤ sameBody ∨ 5 ≤ sameMunicipality) ∧ inTime ∧ refused
--@ 16635 | 同一机关不足五件时，同一自治市累计五件仍可引出拒绝调解后的酌情不审路径 | 同一申诉人滚动12月含本次，机关于答复前或同时依法请求，被拒且后续上报
theorem municipalAggregation (b m : Nat) (lt : b < 5) :
    mediationThreshold b m True True ↔ 5 ≤ m := by
  simp [mediationThreshold,Nat.not_le_of_lt lt]
def mediationProcess (choice disclose act deliberate approve : Prop) :=
  choice ∧ disclose ∧ (act → deliberate ∧ approve)
--@ 16635 22335 | 未到五件并不消灭自愿调解，若按闭门调解条款，参与决定及相关行动仍需分别满足公开程序 | §29.05(9)(h)与§21(a)(9)，假定符合调解人及事项条件并拟采取行动
theorem mediationOutsideThreshold (choice disclosed debate vote : Prop) :
    (¬mediationThreshold 3 4 True True ∧ mediationProcess choice disclosed True debate vote) ↔
    choice ∧ disclosed ∧ debate ∧ vote := by
  simp [mediationThreshold,mediationProcess]
--@ 16635 22337 | 若机械叠加常规上报窗和调解失败后30日窗，最后联合调解已过90日时两者无交集 | 只检验同时适用的候选读法，规章例外、优先顺序及延期另核
theorem mediationConflict (body last ag : Nat) (late : 90 < last) :
    ¬ (investigationWindow 0 body ag ∧ last ≤ ag ∧ ag ≤ last + 30) := by
  unfold investigationWindow
  omega

def penalty (intentional amount : Nat) (hearing full advice : Prop) :=
  amount = 0 ∨ (hearing ∧ ¬(full ∧ advice) ∧ amount ≤ 1000 * intentional)
--@ 22337 16637 | 正金额处罚要求事前听证、至少一次故意且金额受逐次千元总上限约束 | 指总检察长针对机关的罚款，次数已认定，非强制处罚
theorem positiveFine (n x : Nat) (h f a : Prop) (pos : 0 < x)
    (ok : penalty n x h f a) : h ∧ 0 < n ∧ x ≤ 1000*n := by
  have yes := ok.resolve_left (Nat.ne_of_gt pos)
  exact ⟨yes.1,by have b := yes.2.2; omega,yes.2.2⟩
--@ 22337 16637 | 完整披露后善意遵从本机关律师意见，即使有听证并有故意次数输入，罚款门槛也仅允许零 | §23(g)抗辩，仅排除罚款，不排除其他命令
theorem adviceDefense (n x : Nat) (h : Prop) :
    penalty n x h True True ↔ x = 0 := by simp [penalty]
def intentCount (candidate : Nat) (attempt mistaken : Bool) :=
  if attempt && mistaken then 0 else candidate
--@ 16632 16637 22337 | 所有被指行为均属善意尝试且合理误解时，既往提示证据本身不能支撑正罚款 | 假设适用规章故意定义的排除且无其他故意行为，证据不作决定性推定
theorem reasonableMistake (candidate amount : Nat) (hearing full advice : Prop)
    (ok : penalty (intentCount candidate true true) amount hearing full advice) : amount = 0 := by
  rcases ok with zero | h
  · exact zero
  · simpa [intentCount] using h.2.2

def challenge (received filed : Nat) := received ≤ filed ∧ filed ≤ received + 21
def compliance (received notified : Nat) (onlyProspective : Prop) :=
  onlyProspective ∨ (received ≤ notified ∧ notified ≤ received + 30)
--@ 22337 16637 | 在收令后第22至30日才通知合规，虽可满足默认通知期却已不及同日首次起诉复审 | 非单纯即时及未来守法令，命令无另订期限
theorem complianceGap (r d : Nat) :
    compliance r d False ∧ ¬challenge r d ↔ r + 21 < d ∧ d ≤ r + 30 := by
  simp only [compliance, false_or, challenge]
  omega
--@ 22337 16637 | 单纯即时及未来守法令免合规回报并不延长复审期 | 用日数表示无需通知，起诉仍以收到命令计
theorem prospectiveOnly (r d : Nat) (late : r + 21 < d) :
    compliance r d True ∧ ¬challenge r d := by
  exact ⟨Or.inl trivial,fun q => Nat.not_le_of_lt late q.2⟩
--@ 22337 | 发令与收令若不同日，以收令起算复审最后一日会迟于未求复审时的付款期限 | §23(d)(e)比较备选路径，及时复审则改用裁判后30日
theorem distinctOrderDates (issue received : Nat) (gap : issue < received) :
    challenge received (received + 21) ∧ issue + 21 < received + 21 := by
  unfold challenge
  omega
def orderStay (pending stayed nullified performing : Prop) :=
  (pending → stayed) ∧ (pending ∧ nullified → ¬performing)
--@ 22337 | 复审中一般停令与禁止执行已被撤销行为可以并存 | 限撤销型命令，待审期间
theorem nullAction (stayed performing : Prop) :
    orderStay True stayed True performing ↔ stayed ∧ ¬performing := by
  simp [orderStay]

def directAction (ag : Prop) (voters returns : Nat) :=
  (ag ∨ 3 ≤ voters) ∧ returns ≤ 10
--@ 16639 22337 16636 16637 | 即使未进入规章调查及听证流程，总检察长直接民事执行路径不受三选民门槛限制 | 只核§23(f)主体及十日内通知返庭日，不判断案件受理
theorem directAttorney (v r : Nat) : directAction True v r ↔ r ≤ 10 := by
  simp [directAction]
--@ 22337 | 三名选民可满足直接执行主体门槛，此时通知返庭日十日上限早于普通申诉至少三十日等待期 | 同一天分别启动的两路径，非最终审结期限
theorem directReturn (v r ag : Nat) (ok : directAction False v r)
    (waited : 30 ≤ ag) : 3 ≤ v ∧ r + 20 ≤ ag := by
  have hv := ok.1.resolve_left id
  have h := ok.2
  omega

def cid (notice exam : Nat) := 30 < notice ∧ notice + 10 ≤ exam
def protective (service hearing decision : Nat) :=
  service ≤ decision ∧ decision < hearing ∧ decision ≤ service + 21
--@ 22338 16636 | 等待自愿交付期届满再发强制取证通知，则调查通知后第40日或更早询问不可行 | 采用整日模型第31日始送达、等待期间未交付；假设两类通知分开发送
theorem examFloor (n e : Nat) (good : cid n e) : 41 ≤ e := by
  unfold cid at good
  omega
--@ 22338 | 送达后21日保护裁定上限并不总可用，指定日恰在第21日时不得等到该日 | 按§24(g)法院行使权力时间读，非推定动议必准
theorem protectiveLast (s h : Nat) :
    protective s h (s+21) ↔ s+21 < h := by unfold protective; omega
--@ 22338 16636 | 最短十日预告的询问通知将保护裁定可用日截至送达后第九天 | 假定通知指定日即询问日，已送达，善因等实体条件另核
theorem shortProtection (s d : Nat) (after : s ≤ d) :
    protective s (s+10) d ↔ d ≤ s+9 := by unfold protective; omega
--@ 22338 16636 | 两套程序的调查材料披露列举条件差集恰是规章另列必要行政听证或书面决定且无法定列举事由 | §24(f)与29.06(2)同一批材料的字面比对，未裁断权限或合法性
theorem disclosureDifference (courtOrder agent consent papers necessaryAdmin : Prop) :
    ((courtOrder ∨ agent ∨ consent ∨ papers ∨ necessaryAdmin) ∧
       ¬(courtOrder ∨ agent ∨ consent ∨ papers)) ↔
    necessaryAdmin ∧ ¬courtOrder ∧ ¬agent ∧ ¬consent ∧ ¬papers := by
  simp only [not_or]
  grind
--@ 22338 16636 | 当仅为解决调查而必要载入书面决定且无人同意时，规章列举路径可有而法条列举路径全无 | 纯比较假设，不主张公开披露当然合法
theorem writtenDetermination :
    (False ∨ False ∨ False ∨ False ∨ True) ∧ ¬(False ∨ False ∨ False ∨ False) :=
  (disclosureDifference _ _ _ _ _).mpr ⟨trivial,id,id,id,id⟩

def interpretation (power advisory commonGuidance published : Prop) :=
  (advisory → power) ∧ (commonGuidance → power ∧ published)
--@ 22339 16638 | 有解释及咨询意见权限而未发咨询意见时，选择发布通用书面指引仍须登载官网 | §25(b)及29.08，通常不发不等于禁止
theorem guidance (posted : Prop) :
    interpretation True False True posted ↔ posted := by simp [interpretation]

def personalMinutes (approved : Bool) (requestAge : Nat) :=
  match approved with
  | false => requestAge ≤ 10
  | true => requestAge ≤ 10
--@ 22336 16641 | 既有公开会纪要在通常批准期内仍可能已超过按请求提供期限，草稿状态不改变该结论 | 同日请求，按§22(c)十日文字而非法定假日计算器
theorem drafts (third age : Nat) (approved : Bool) (a : 10 < age) (b : age ≤ 30) :
    minutesOrdinary third age ∧ ¬personalMinutes approved age := by
  unfold minutesOrdinary
  cases approved <;> simp [personalMinutes] <;> omega

def screening (initial harm priorPassed : Prop) :=
  initial ∧ harm ∧ ¬priorPassed
--@ 22327 22335 | 即使机构是初筛委员会且主席宣告损害，已通过前轮初筛的候选人也不能依第八项再闭门审议 | 仅审查本项，不排除其他独立法源
theorem noSecondScreen (i h : Prop) : ¬screening i h True := by simp [screening]

def removeAuthority (disrupt warned persists ordered refuses : Prop) :=
  disrupt ∧ warned ∧ persists ∧ ordered ∧ refuses
--@ 22334 | 对扰乱后警告仍继续者，仅有警告不直接给出授权警员带离条件 | §20(g)仅针对实际扰乱，顺序事实外给，不处理观点内容
theorem removalStages (order refuse : Prop) :
    removeAuthority True True True order refuse ↔ order ∧ refuse := by
  simp [removeAuthority]

def localApproval (n yes : Nat) (regular specific general revoked : Prop) :=
  n < 2*yes ∧ regular ∧ (specific ∨ general) ∧ ¬revoked
--@ 22334 16640 | 地方残障委员会例会上只授权某一场，即使票数足够也不能据此使下一场免现场法定人数 | 常设条款，下一场无其他有效授权
theorem oneSession (n yes : Nat) (good : n < 2*yes) :
    localApproval n yes True True False False ∧ ¬localApproval n yes True False False False := by
  simp [localApproval,good]

def techEvent (disconnect logged timed : Prop) :=
  disconnect → logged ∧ timed
--@ 16640 22336 | 因技术故障断线时，仅在一般纪要记载缺席仍不能替代断线时间记载 | 常设29.10(6)(d)，暂停讨论是鼓励事项，非本式必要条件
theorem disconnectTime (logged : Prop) : ¬techEvent True logged False := by
  simp [techEvent]

def permittedVenue (home business suffolk consent nonresident noPlace : Prop) :=
  home ∨ business ∨ (suffolk ∧ (consent ∨ nonresident ∨ noPlace))
--@ 22338 | 仅在萨福克县且非居住或营业所在地时，调查询问的可选地点还需三项例外之一 | §24(a)，与§24(g)申请保护的法院地点分开
theorem suffolkVenue (c n b : Prop) :
    permittedVenue False False True c n b ↔ c ∨ n ∨ b := by
  simp [permittedVenue]
end MA.Meeting39
#print axioms MA.Meeting39.remoteMinority
#print axioms MA.Meeting39.disabilityFloor
#print axioms MA.Meeting39.disabilityWitness
#print axioms MA.Meeting39.cameraSwitch
#print axioms MA.Meeting39.openRemoteVote
#print axioms MA.Meeting39.closedVote
#print axioms MA.Meeting39.quorumNotEnough
#print axioms MA.Meeting39.waiveNoticeOnly
#print axioms MA.Meeting39.separateNotice
#print axioms MA.Meeting39.shortNotice
#print axioms MA.Meeting39.webStillFile
#print axioms MA.Meeting39.handDeliveryGap
#print axioms MA.Meeting39.outageExample
#print axioms MA.Meeting39.outageDelay
#print axioms MA.Meeting39.certIntersection
#print axioms MA.Meeting39.recertDelay
#print axioms MA.Meeting39.feasibleCert
#print axioms MA.Meeting39.reportCommission
#print axioms MA.Meeting39.releaseBeforeApprovalCap
#print axioms MA.Meeting39.twoClocksEqual
#print axioms MA.Meeting39.meetingGap
#print axioms MA.Meeting39.applicationException
#print axioms MA.Meeting39.strategyAfter
#print axioms MA.Meeting39.exhibits
#print axioms MA.Meeting39.appealSpan
#print axioms MA.Meeting39.latentGap
#print axioms MA.Meeting39.municipalAggregation
#print axioms MA.Meeting39.mediationOutsideThreshold
#print axioms MA.Meeting39.mediationConflict
#print axioms MA.Meeting39.positiveFine
#print axioms MA.Meeting39.adviceDefense
#print axioms MA.Meeting39.reasonableMistake
#print axioms MA.Meeting39.complianceGap
#print axioms MA.Meeting39.prospectiveOnly
#print axioms MA.Meeting39.distinctOrderDates
#print axioms MA.Meeting39.nullAction
#print axioms MA.Meeting39.directAttorney
#print axioms MA.Meeting39.directReturn
#print axioms MA.Meeting39.examFloor
#print axioms MA.Meeting39.protectiveLast
#print axioms MA.Meeting39.shortProtection
#print axioms MA.Meeting39.disclosureDifference
#print axioms MA.Meeting39.writtenDetermination
#print axioms MA.Meeting39.guidance
#print axioms MA.Meeting39.drafts
#print axioms MA.Meeting39.noSecondScreen
#print axioms MA.Meeting39.removalStages
#print axioms MA.Meeting39.oneSession
#print axioms MA.Meeting39.disconnectTime
#print axioms MA.Meeting39.suffolkVenue
