import Std
namespace MA.Ballot51


-- Domestic early mail. Gates model only the two specific grounds for
-- exclusion. A true result is not an adjudication of a ballot. Boolean
-- switches let us replace the two tests separately for regression testing.
abbrev beforeClose (received close : Nat) := received < close
abbrev extended (biennial timelyMail : Bool) (received close last : Nat) :=
  beforeClose received close ∨
  (biennial = true ∧ timelyMail = true ∧ received ≤ last)
abbrev deathBar (known : Bool) (died opens : Nat) :=
  known = true ∧ died < opens
abbrev castProtected (eligible : Bool) (deposited died : Nat) :=
  eligible = true ∧ deposited < died

--@ 17424 17432 26349 | 在投票站关闭之后收到，规章原文要求标迟到，而制定法延期例外准入的充要条件是双年州选、按时寄出、第三日十七时前或该点收到 | 固定境内提前邮寄票、邮戳可靠、非海外、未另投，按收件视角；保留关闭恰好同刻的语词边界
theorem postClose (bien mailed : Bool) (received close last : Nat) (h : close < received) :
    (extended bien mailed received close last ∧ ¬ beforeClose received close)
    ↔ bien = true ∧ mailed = true ∧ received ≤ last := by
  simp [extended,beforeClose,Nat.not_lt.mpr (Nat.le_of_lt h)]


--@ 17424 17432 | 严格早于关站的收取前提与严格晚于关站的迟到标记都未触及的唯一分钟为关站时刻本身 | 同一精度时点，没有推论临界点应拒绝，也未排除特别延期
theorem closingInstant (r c : Nat) :
    (¬ beforeClose r c ∧ ¬ c < r) ↔ r = c := by
  unfold beforeClose; omega


--@ 17433 26349 26453 | 规章以计票人知悉开门前死亡为排除事由，而提前及缺席邮寄票以投入邮筒为投票时点；分歧限投时合格、寄后开门前死亡且知情 | 结论只针对仅因死亡而不计；第47部限提前投票，缺席条款仅对照共同保护，不把旧规直接套缺席票
theorem knowledgeWindow (eligible known : Bool) (deposited died opens : Nat) :
    (deathBar known died opens ∧ castProtected eligible deposited died) ↔
    eligible = true ∧ known = true ∧ deposited < died ∧ died < opens := by
  unfold deathBar castProtected; grind


--@ 26349 17433 | 个案死亡在寄后收前时，按收件时间错定投票日会漏掉寄出时点已有的保护 | 给定合格投递、未中断，比较毫无其他瑕疵者，不把投后去世认作投时无资格
theorem depositNotReceipt (sent received death : Nat) :
    (castProtected true sent death ∧ ¬ castProtected true received death)
    ↔ sent < death ∧ death ≤ received := by
  simp [castProtected]


abbrev decision (useExtension useProtection : Bool)
    (clean standard exceptional blocked safe : Prop) :=
  clean ∧ (standard ∨ (useExtension = true ∧ exceptional)) ∧
    (¬ blocked ∨ (useProtection = true ∧ safe))
abbrev bothNeeded (clean std ext barred safe : Prop) :=
  ¬ decision false false clean std ext barred safe ∧
  ¬ decision true false clean std ext barred safe ∧
  ¬ decision false true clean std ext barred safe ∧
  decision true true clean std ext barred safe

--@ 17424 17432 17433 26349 | 两个修正各自都不改变同张票的排除结果，合并才改变的完整差集为其他要件齐、普通收件不及时却获延期、死亡旧排除命中又受投时保护 | 仅对照两闸门实现，部分更新是假想回归用例，死亡保护仅消除死亡单因，任何独立瑕疵仍阻断
theorem pairedRevision (ok early extra bar safe : Prop) :
    bothNeeded ok early extra bar safe ↔
    ok ∧ ¬ early ∧ extra ∧ bar ∧ safe := by
  unfold bothNeeded decision; grind


--@ 17424 17432 17433 26349 | 可信境内邮戳且无其他瑕疵时，联合修正才通过精确要求收件不早于闭站且未过延长期，且合格寄出后开门前死亡并为计票人知悉 | 采用通常早于关站、延期含末刻两读法。恰好关站依47.10收件条件而非47.18迟到标签。已固定双年州选
theorem twoWindows (eligible known : Bool) (sent died opens received close last : Nat) :
    bothNeeded True (beforeClose received close) (extended true true received close last)
      (deathBar known died opens) (castProtected eligible sent died) ↔
    close ≤ received ∧ received ≤ last ∧ eligible = true ∧ known = true ∧
      sent < died ∧ died < opens := by
  rw [pairedRevision]
  unfold extended beforeClose deathBar castProtected
  grind


-- Minutes from 00:00 Nov 1, civil labels only (DST offset cancels in order).
-- Nov 2 10:00 mail; Nov 2 21:00 death; Nov 3 07:00/20:00 polls;
-- Nov 4 10:00 receipt; Nov 6 17:00 deadline. Knowledge fixed at count.
--@ 17424 17432 17433 26349 | 合格者11月2日上午寄出当晚去世，11月4日上午收到，只有同时纳入两项法定例外才通过本测试 | 2026年11月3日双年州选，按民用日序和日内分钟编码，选务人员计票时知情，假想票，不将测试当实际错计
theorem novemberWitness :
    bothNeeded True (beforeClose 4920 4080) (extended true true 4920 4080 8220)
      (deathBar true 2700 3300) (castProtected true 2040 2700) := by
  exact (twoWindows true true 2040 2700 3300 4920 4080 8220).mpr (by decide)


--@ 17433 26349 | 投后死亡保护适用后，计票员知情与否不再改变这两道检查，即便另有瑕疵或迟到 | 固定投时合格、投后死亡，观察资格判断，不断言任何具体票必须计入
theorem knowledgeInvariance (ok s e : Prop) (sent death opening : Nat) (h : sent < death) :
    decision true true ok s e (deathBar true death opening) (castProtected true sent death) ↔
    decision true true ok s e (deathBar false death opening) (castProtected true sent death) := by
  simp [decision,castProtected,h]


--@ 17424 17432 17433 26349 | 修改知情规则无法挽救超出第三日期限的票，修两个时钟也不消除独立瑕疵 | 固定闭站早于延长期限，未考虑海外等其他通道
theorem otherDefect (independentOK blocked safe : Prop) (r c l : Nat)
    (ordered : c ≤ l) (loss : ¬ independentOK ∨ l < r) :
    ¬ decision true true independentOK (beforeClose r c) (extended true true r c l)
      blocked safe := by
  unfold decision extended beforeClose; grind


-- Application versus spoiled replacement. Election-day-relative minute
-- index here starts at midnight Tue 27 October 2026, not 1 November.
abbrev initial (m : Nat) := m < 1020
abbrev spoiledReplacement (m : Nat) (returned : Bool) :=
  returned = true ∧ m < 2 * 1440 + 1020
abbrev legacyApplication (m : Nat) := m < 3 * 1440 + 720

--@ 17417 17421 26349 | 周二州选没有中间假日，规章末个提前投票日中午与法条第五个工作日十七时，错用旧时点的额外区间为周二十七时至周五中午前 | 普通首次申请，严格早于；起点是前周二零点，排除无障碍特别申请，法定期限优先
theorem applicationWindow (minute : Nat) :
    (legacyApplication minute ∧ ¬ initial minute) ↔ 1020 ≤ minute ∧ minute < 5040 := by
  unfold legacyApplication initial; omega


--@ 17424 26349 | 首次申请与退回损坏票换领的第五工作日和第五日分别按工作日及历日展开，沿用前者作为换领截止会漏掉周二十七时至周四十七时前且有原票 | 历日读法对照2026年州务卿公告26-12的同日提示，非实际投票建议，排除其他解释、适配及节假日
theorem ordinaryVsSpoiled (m : Nat) (returned : Bool) :
    (spoiledReplacement m returned ∧ ¬ initial m) ↔
    returned = true ∧ 1020 ≤ m ∧ m < 3900 := by
  cases returned <;> simp [spoiledReplacement,initial] <;> omega


-- Scope matters: the early rule has a site OR mail provision, but each
-- route is tied to the registration municipality.
abbrev localRoute (qualified localMatch site mail : Bool) :=
  qualified = true ∧ localMatch = true ∧ (site = true ∨ mail = true)
--@ 17415 17416 | 双年州选的提前投票渠道二选一，在本地约束同时适用两渠道的解释下，仅约束现场会多放行送错主管市镇的邮件 | 地点指主管市镇，不限投邮的物理地点，排除其他特别路径
theorem localBoth (same onsite postal : Bool) :
    (((same = true ∧ onsite = true) ∨ postal = true) ∧
      ¬ localRoute true same onsite postal) ↔ same = false ∧ postal = true := by
  cases same <;> cases onsite <;> cases postal <;> decide


abbrev rangeLead (first last day : Nat) := last ≤ day ∧ day ≤ first
--@ 17417 26349 | 按普通周二州选和无中间假日历，规章第十一工作日到倒数第二工作日的区间比法定17日至4日少两个起始日 | 只比较窗口，不计营业时数。周六日不算工作日，另有节假日必须重算
theorem weekendAdded (d : Nat) :
    (rangeLead 17 4 d ∧ ¬ rangeLead 15 4 d) ↔ d = 16 ∨ d = 17 := by
  unfold rangeLead; omega


abbrev timelySetup (start lead : Nat) := start+14 ≤ lead
--@ 17418 17417 26349 | 场站指定均要求至少提前十四日，更换提前投票起点仍会改变外层截止，差集为选前29日或30日 | 同一无假日周二普通州选；只检指定场地的时限，不把两个工作日上报混入
theorem movingAnchor (lead : Nat) :
    (timelySetup 15 lead ∧ ¬ timelySetup 17 lead) ↔ lead = 29 ∨ lead = 30 := by
  unfold timelySetup; omega


--@ 17418 26349 | 假定其余通告齐全，仅公告栏或办公室择一张贴比两处都张贴宽的范围正是单点张贴 | 办公室取主管地方选务官同时也是市镇书记员的同一场所，排除纸媒、州和市镇网站等其他义务，不把缺少某一法源中的要求理解为明示许可
theorem bulletin (office board : Bool) :
    ((office = true ∨ board = true) ∧ ¬ (office = true ∧ board = true))
    ↔ office ≠ board := by cases office <;> cases board <;> decide


abbrev staffed (able : Bool) (n : Nat) :=
  able = true ∧ n > 0
--@ 17419 26276 26291 | 早投点人数足够时照搬常规城市十二人或镇八人配置会增加规章不设的下限 | 固定单一选区，比较任命数与假定照搬的门槛，兼任不计，假定一人以上且由外部事实认定足员，排除常规豁免及额外要求
theorem noRosterImport (city : Bool) (n : Nat) :
    (staffed true n ∧ ¬ (if city then 12 else 8) ≤ n)
      ↔ 0 < n ∧ n ≤ (if city then 11 else 7) := by
  cases city <;> simp [staffed] <;> omega


abbrev supplied (materials instructions : Nat) :=
  21 ≤ materials ∧ 0 < instructions
--@ 17420 17434 17415 17427 | 规章中提前票和附宣誓信封的21日与集中点指定同钟，不能直接套给只要求选前发送的说明 | 固定双年州选已采用集中点，提前日数，仅比较规章；现法25B(g)选票和信封另有30日要求
theorem distinctDispatch (a b c : Nat) :
    (supplied a b ∧ c ≥ 21 ∧ ¬ b ≥ 21)
    ↔ a ≥ 21 ∧ c ≥ 21 ∧ 1 ≤ b ∧ b ≤ 20 := by
  unfold supplied; omega


abbrev accessibleSign (ink drawn cannot typed : Bool) :=
  ink = true ∨ drawn = true ∨ (cannot = true ∧ typed = true)
--@ 17422 26349 | 规章原始签名触发EV标注不能倒读为纸签唯一入口，适配申请无法独立手绘时打字签名触发特别路径 | 已获残障适配、合规电子申请、无湿签无手绘，未评价原始签名能否包含电子签名
theorem typeInstead (unable typed : Bool) :
    accessibleSign false false unable typed ↔ unable = true ∧ typed = true := by
  simp [accessibleSign]


def inactiveOutcome (inactive idShown : Bool) :=
  (true, inactive && !idShown)
--@ 17422 17423 17472 17476 17481 | 非活动选民经连续居住宣誓、无法出示合格证件，仍准投但官员必须质疑；一般未出示证件不自动触发此项强制质疑 | 固定无其他资格或首次联邦登记证明障碍。第一位准予投票，第二位强制质疑，不断言最终计票
theorem challengeNotExclusion (inactive idOK : Bool) :
    inactiveOutcome inactive idOK = (true,true) ↔ inactive = true ∧ idOK = false := by
  cases inactive <;> cases idOK <;> decide


abbrev assistance (request blind disability literacy : Bool) :=
  request = true ∧ (blind = true ∨ disability = true ∨ literacy = true)
--@ 17423 17424 17418 | 因不能阅读英文需要协助者即使不盲且无肢体障碍也可获得代填帮助，现场另须告知无障碍设备 | 已提出协助并指定适格人员，代填须记名，选务人员不得试图影响选择
theorem literacyAlone (ask reading : Bool) :
    assistance ask false false reading ↔ ask = true ∧ reading = true := by
  simp [assistance]


abbrev another (issued : Nat) (returned requested : Bool) :=
  issued < 3 ∧ returned = true ∧ requested = true
--@ 17423 17424 17472 17481 26349 26436 26445 | 现场与邮寄的误填换票最多三张总数，把三张误作三次重发会在已发三张且退回申请时多发一张 | 仅取损坏票已退、按时申请的提前投票，不含未收到票补发；退票须另存不得入箱
theorem totalNotExtra (issued : Nat) (ret ask : Bool) :
    ((issued ≤ 3 ∧ ret = true ∧ ask = true) ∧ ¬ another issued ret ask)
      ↔ issued = 3 ∧ ret = true ∧ ask = true := by
  cases ret <;> cases ask <;> simp [another] <;> omega


abbrev cureRefused (defect notified decline : Bool) :=
  defect = true ∧ notified = true ∧ decline = true
--@ 17423 17431 | 现场宣誓书缺陷经通知拒绝补正与非实质瑕疵不得拒票并行，宽读比仅拒实质缺陷多拒的恰是已通知又拒补正的非实质缺陷 | 仅就同一瑕疵，第一种是宽解释，第二种限制为重要缺陷，可据47.17限缩；未声称存在实际拒票
theorem immaterialOnly (defect minor notice refusal : Bool) :
    (cureRefused defect notice refusal ∧ ¬ cureRefused (defect && !minor) notice refusal) ↔
    minor = true ∧ defect = true ∧ notice = true ∧ refusal = true := by
  cases defect <;> cases minor <;> cases notice <;> cases refusal <;> decide


abbrev pollOnly (r close : Nat) := r ≤ close + 60
abbrev center (r close : Nat) := r ≤ close
--@ 17425 17426 17427 17428 17429 | 同为普通提前票关站后首小时内送交，投票站满足交付期限而集中计票点已逾其专门期限 | 按分钟、传送交付同时，固定未瑕疵未损坏且在选举日前已按时送达地方机关，排除州选后收件特别规则
theorem routingWindow (r close : Nat) :
    (pollOnly r close ∧ ¬ center r close) ↔ close < r ∧ r ≤ close+60 := by
  unfold pollOnly center; omega


def shouldProcess (atCenter listed inPerson : Bool) :=
  listed && (atCenter || !inPerson)
--@ 17428 17429 17433 | 投票站另查本人已投而集中点条件句未明列，该处字面筛选差异恰在已列且已投 | 仅处理触发词，不视为可以重投；应另检查C标记、名单更新、集中点交付链
theorem postedMark (listed inPerson : Bool) :
    (shouldProcess true listed inPerson ≠ shouldProcess false listed inPerson) ↔
    listed = true ∧ inPerson = true := by
  cases listed <;> cases inPerson <;> decide


--@ 17428 17429 17433 | 若已投票者始终在上游排掉，补入本人已投排除条件不改变两地点的这一步结果 | 已投和有效转交互斥为待审系统不变量，未将其中的C证书等同于实际投票
theorem upstreamGuard (listed inPerson : Bool) (h : inPerson = false) :
    shouldProcess true listed inPerson = shouldProcess false listed inPerson := by
  simp [shouldProcess,h]


--@ 17428 17429 | 两种开封都对多张同封全拒，单封为空与多张不能合并为同一触发事由 | 仅以份数触发的瑕疵，不以空封未触发推论有可计选票
theorem emptyEnvelope (n : Nat) :
    (n ≠ 1 ∧ ¬ 1 < n) ↔ n = 0 := by omega


def challengeProtocol (envelope challenge : Bool) :=
  (challenge && !envelope, challenge, challenge)
--@ 17430 17428 17429 17472 17481 26440 26457 | 提前票和缺席票在开封投入时被合法质疑，免宣誓但仍须由经办人员书写资料并记质疑 | 比较当场本人和两种信封质疑，固定非保密选民与合法事由、主持人亲自投入选票；三个分量分别为需宣誓、记选民、记质疑
theorem challengeRecord (c : Bool) :
    (challengeProtocol true c = (false, true, true) ∧
   challengeProtocol false c = (true, true, true)) ↔ c = true := by
  cases c <;> decide


abbrev retain (late sealed destroyedWithBallots : Bool) :=
  (late = true → sealed = true) ∧ destroyedWithBallots = true
--@ 17432 17435 | 只检查逾期信件随选票销毁会漏掉提前启封 | 限确已认定逾期且作标记者，非延期内邮票，不判保存年数
theorem sealedLate (sealed destroy : Bool) :
    (destroy = true ∧ ¬ retain true sealed destroy) ↔ destroy = true ∧ sealed = false := by
  cases sealed <;> cases destroy <;> decide


-- Absent voting, G.L. c.54 §§86–103. This route is not early voting
-- governed by §25B. For after-close receipt of a mailed envelope, separate
-- the affirmative §93 extension from the literal unopened-retention test
-- in §99. §95 details processing, not a third general receipt cutoff.
abbrev abroadException (abroad finalElection timely : Bool) (r outer : Nat) :=
  abroad = true ∧ finalElection = true ∧ timely = true ∧ r ≤ outer
abbrev preserveOnly (abroad finalElection timely : Bool) (r c outer : Nat) :=
  c < r ∧ ¬ abroadException abroad finalElection timely r outer
abbrev processMail (bien abroad finalElection timely : Bool) (r c last outer : Nat) :=
  extended bien timely r c last ∨ abroadException abroad finalElection timely r outer

--@ 26454 26460 | 第93条收件延期与第99条不开封保管字面重叠，正好是境内按期寄出的双年州选缺席票在关站后而在第三日17时或以前收到 | 比较两个文本条件。双年州选属于州最终选举，境外十日期限晚于第三日17时。未把重叠当作实际并行处分
theorem absentOverlap (bien abroad finalElection timely : Bool) (r c last outer : Nat)
    (kind : bien = true → finalElection = true) (limits : last ≤ outer) :
    (extended bien timely r c last ∧ preserveOnly abroad finalElection timely r c outer) ↔
    bien = true ∧ abroad = false ∧ timely = true ∧ c < r ∧ r ≤ last := by
  unfold extended beforeClose preserveOnly abroadException
  grind

--@ 26454 26456 26460 | 从第99条字面保管集合中剔除第93条延期票后无重叠；闭站后全部邮件恰分入处理与保管之一 | 只裁分时间条件，处理依第95条及选后程序，不等于可计。截止精度以票种对应的实际时点提供，不含联邦自行填写票
theorem separateDisposition (bien abroad finalElection timely : Bool) (r c last outer : Nat)
    (late : c < r) :
    (¬ processMail bien abroad finalElection timely r c last outer) ↔
    preserveOnly abroad finalElection timely r c outer ∧ ¬ extended bien timely r c last := by
  unfold processMail preserveOnly
  grind

--@ 26454 26456 26460 | 选举日或此前寄出的境内票即使未落入第95条明列的选举当日和境外选后两项，也可能受第93条延期覆盖 | 11月3日或之前寄出，11月5日10时收到。境外日限只作无关占位符。仅看第95条相关句，不以漏列推定无权处理
theorem absentDomesticExample :
    extended true true 6360 4080 8220 ∧ preserveOnly false true true 6360 4080 18300 ∧
    ¬ ((2880 ≤ 6360 ∧ 6360 < 4320) ∨
       (4320 ≤ 6360 ∧ abroadException false true true 6360 18300)) ∧
    processMail true false true true 6360 4080 8220 18300 := by
  decide

--@ 26454 26456 26460 | 同一次双年州选的按期邮寄票，误将境外期限截在境内第三日17时会漏掉其后直到境外截止的票 | 固定境外寄件与境内票两个对照，十日终点作为输入，仅比较接收路径，不编码第95条的公开会议时间
theorem extraAbroad (r c last outer : Nat) (order : c ≤ last) :
    (processMail true true true true r c last outer ∧
     ¬ processMail true false true true r c last outer) ↔ last < r ∧ r ≤ outer := by
  simp [processMail, extended, beforeClose, abroadException]
  omega

--@ 26349 26454 | 境内提前票与缺席票法文均以清晰邮戳作寄出时点证据。若另能证明及时但无合格邮戳，加入强制邮戳检查后差异只在延期窗口 | 条件性证据对照，固定在选举日后收到、双年州选、普通邮件。26-16指引要求拒绝无邮戳票，未断言替代证明可依法接受
theorem postmarkSensitivity (otherEvidence validMark : Bool) (r c last : Nat)
    (after : c < r) :
    (extended true (validMark || otherEvidence) r c last ∧
      ¬ extended true validMark r c last) ↔
    validMark = false ∧ otherEvidence = true ∧ r ≤ last := by
  unfold extended beforeClose
  grind

--@ 26349 26456 | 提前投入机器的公告分别为至少提前两工作日及提前两工作日，若后者读成恰好两日，提前三日或更早才有差别 | 取提前票和缺席票分支对照，第二项也可理解为最低时限；给定公开、上锁、未检视，所有结果均须等关站后
theorem noticeLead (lead : Nat) :
    (2 ≤ lead ∧ ¬ lead = 2) ↔ lead ≥ 3 := by omega

--@ 17420 17434 26260 26349 | 双年州选的提前票及其宣誓信封满足规章21日却未达25B(g)30日，差集为提前21至29日；选务人员说明另受选前发送要求 | 给定说明已于选前一日发给工作人员，缺席投票说明亦据102条；不含随票提供给选民的邮投指示
theorem stricterDelivery (lead : Nat) :
    (supplied lead 1 ∧ ¬ 30 ≤ lead) ↔ 21 ≤ lead ∧ lead ≤ 29 := by
  unfold supplied
  omega

-- A separately certified absent ballot cannot be obtained merely by
-- satisfying a time predicate. The three independent reasons in §86
-- are scoped here to a qualified voter at a biennial state election.
abbrev absentRoute (away unable religious filed certified : Prop) :=
  (away ∨ unable ∨ religious) ∧ filed ∧ certified

--@ 26442 26445 26449 | 即使能证明选举时离城或因身体原因无法到场，仍须申请并认证。误把申请认证只绑在宗教分支的全部差异为前两项之一成立而手续不全 | 固定有资格的双年州选选民，离城覆盖投票时段；普通申请路径，未论特殊合格选民或另设便利
theorem certificationScope (away unable religion filed certified : Prop) :
    ((away ∨ unable ∨ (religion ∧ filed ∧ certified)) ∧
      ¬ absentRoute away unable religion filed certified) ↔
      (away ∨ unable) ∧ (¬ filed ∨ ¬ certified) := by
  unfold absentRoute
  grind

--@ 26442 26445 26449 26455 | 普通缺席票允许家属签署申请。若登记机关认定签名真实、家属手续齐备且选民本人签回票封，强行比较两签名会在家属代申且签名不同时误拒 | 固定申请认证、家属关系及宣誓材料合格，非同次当场投票；另列签署获协助的比较豁免，不免其他身份查验
theorem signatureRelief (family help mismatch : Bool) :
    (mismatch = true ∧ ¬ (mismatch = true ∧ family = false ∧ help = false)) ↔
    (family = true ∨ help = true) ∧ mismatch = true := by
  cases family <;> cases help <;> cases mismatch <;> decide

--@ 26453 26455 26459 | 因不能阅读而获指定人员代为标记，并在内封签名时可触发签名比对豁免；若仅标记而未助签，不能从代填本身推出豁免 | 固定申请非家属且签申请未获协助，仅比较第94条明文签署条件。第98条还需书面说明及代签，未将仅代填视作合规
theorem assistNotSign (marked assistedSign : Bool) :
    ((marked = true ∨ assistedSign = true) ∧ ¬ assistedSign = true) ↔
    marked = true ∧ assistedSign = false := by
  cases marked <;> cases assistedSign <;> decide

--@ 26445 26451 | 选前第七日上午入院者的普通申请可能仍按时，漏掉普通路线会把这一时段错误变成必然无申请资格 | 固定充分递送时间，宣誓及其他资格齐备，无节假日；以第七日零时为原点，普通邮寄申请周二17时前，关站次周二20时
theorem ordinaryStillOpen (admitted applied : Nat) :
    (admitted ≤ applied ∧ ((initial applied ∨ (720 < admitted ∧ applied < 11280))) ∧
      ¬ (720 < admitted ∧ applied < 11280)) ↔ admitted ≤ applied ∧ admitted ≤ 720 ∧ applied < 1020 := by
  unfold initial
  omega

--@ 26349 26445 26436 | 提前邮寄与普通缺席邮寄的误填换票，历日读法下缺席路径独多选前周四17时至下周一正午前 | 2026年11月3日州选，沿用10月27日零时原点，已退误填票且未到总数上限。州务卿26-12另作同日截止提示，不能据此主张个案迟交有效
theorem differentReplacements (minute : Nat) (returned : Bool) :
    ((returned = true ∧ minute < 6*1440 + 720) ∧ ¬ spoiledReplacement minute returned) ↔
    returned = true ∧ 3900 ≤ minute ∧ minute < 9360 := by
  unfold spoiledReplacement
  grind

--@ 17424 26455 | 因原票有瑕疵标R，选务人员认定明显来不及换票只约束主动补发。若补票已按时收到且未再拒绝，仍须消R | 比较提前邮寄票与缺席票两处文字，固定已标R且收到的是合规替换信封，不从时间判断错误推定任何实际事件
theorem clearMark (insufficient timely rejected : Bool) :
    ((timely = true ∧ rejected = false) ∧
      ¬ (insufficient = false ∧ timely = true ∧ rejected = false)) ↔
    insufficient = true ∧ timely = true ∧ rejected = false := by
  cases insufficient <;> cases timely <;> cases rejected <;> decide

end MA.Ballot51

#print axioms MA.Ballot51.postClose
#print axioms MA.Ballot51.closingInstant
#print axioms MA.Ballot51.knowledgeWindow
#print axioms MA.Ballot51.depositNotReceipt
#print axioms MA.Ballot51.pairedRevision
#print axioms MA.Ballot51.twoWindows
#print axioms MA.Ballot51.novemberWitness
#print axioms MA.Ballot51.knowledgeInvariance
#print axioms MA.Ballot51.otherDefect
#print axioms MA.Ballot51.applicationWindow
#print axioms MA.Ballot51.ordinaryVsSpoiled
#print axioms MA.Ballot51.localBoth
#print axioms MA.Ballot51.weekendAdded
#print axioms MA.Ballot51.movingAnchor
#print axioms MA.Ballot51.bulletin
#print axioms MA.Ballot51.noRosterImport
#print axioms MA.Ballot51.distinctDispatch
#print axioms MA.Ballot51.typeInstead
#print axioms MA.Ballot51.challengeNotExclusion
#print axioms MA.Ballot51.literacyAlone
#print axioms MA.Ballot51.totalNotExtra
#print axioms MA.Ballot51.immaterialOnly
#print axioms MA.Ballot51.routingWindow
#print axioms MA.Ballot51.postedMark
#print axioms MA.Ballot51.upstreamGuard
#print axioms MA.Ballot51.emptyEnvelope
#print axioms MA.Ballot51.challengeRecord
#print axioms MA.Ballot51.sealedLate
#print axioms MA.Ballot51.absentOverlap
#print axioms MA.Ballot51.separateDisposition
#print axioms MA.Ballot51.absentDomesticExample
#print axioms MA.Ballot51.extraAbroad
#print axioms MA.Ballot51.postmarkSensitivity
#print axioms MA.Ballot51.noticeLead
#print axioms MA.Ballot51.stricterDelivery
#print axioms MA.Ballot51.certificationScope
#print axioms MA.Ballot51.signatureRelief
#print axioms MA.Ballot51.assistNotSign
#print axioms MA.Ballot51.ordinaryStillOpen
#print axioms MA.Ballot51.differentReplacements
#print axioms MA.Ballot51.clearMark
