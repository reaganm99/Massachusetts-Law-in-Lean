import Std
namespace MA.Licensing70.Licensing
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section5P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section46
-- https://www.mass.gov/regulations/105-CMR-12000-the-control-of-radiation

--@ 1616 1987 1988 | 同一人两项事项各自判断。只就一项受联邦主管管辖不使州内另案自动免贴。普通许可文件张贴确不可行且已贴明查阅说明可替代，违规通知和雇员告示须另过各自门 | 限同一主体在两个场所独立事项。州内管理及联邦管辖由外部依协议逐案核准。各案有州登记对象、适用工作人员、已收工作条件违规通知。ordinary缺贴仅指(A)(2)，替代说明列明内容及可查地点，agency为(A)(4)文件原样张贴，form为指定雇员告示。只判这些门
theorem postingScope :
    let f := fun (federalA federalB ordinary impracticable alternative agency form : Bool) =>
      let met := (ordinary || (impracticable && alternative)) && agency && form
      (!federalA && !met, !federalB && !met)
    f true false false true true false true = (false,true) ∧
    f false true false true true true true = (false,false) ∧
    f false false false false true true true = (true,true) ∧
    f false false true false false true false = (true,true) ∧
    f true true false false false false false = (false,false) := by decide

--@ 1988 | 违规通知和回复分别从收件与发件起五工作日内张贴，已张贴须满五工作日或直至整改完毕取晚。统一撤下两份文件有共同最早时点。忽略整改日不会改变任何撤件判断恰在整改不晚于较后张贴加五 | 同一违规，两份均已及时张贴，沿用同一工作日序号，假定发生日不计、发布完成后才可撤，整改在工作日完成，无休假歧义。不给回复另设必须提交门
theorem postingDuration (received reply posted replyPosted corrected remove : Nat)
    (first : received ≤ posted ∧ posted ≤ received + 5)
    (second : reply ≤ replyPosted ∧ replyPosted ≤ reply + 5) :
    let lastDay := max posted replyPosted + 5
    let can := fun d => max (posted + 5) corrected ≤ d ∧ max (replyPosted + 5) corrected ≤ d
    (can remove ↔ max lastDay corrected ≤ remove) ∧
    (max received reply + 5 ≤ lastDay ∧ lastDay ≤ max received reply + 10) ∧
    ((∀ d : Nat, can d ↔ lastDay ≤ d) ↔ corrected ≤ lastDay) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro h
    have y := h (max posted replyPosted + 5)
    omega
  · intro h d
    omega

--@ 1989 1990 | 在同一受监测在职工人的例子中，预测越门触发告知报告权的培训，不能用年终实绩替代。实际年报条件的请求和实绩任一可触发。若将首句与次句合指同份无条件年度书面报告，添加次句条件门不会减少须给的人 | 固定州许可人，按.226监测，实绩为依法核定的两项中较大值，预估已考虑可合理预期的正常及异常情形。整数为主管档案的毫雷姆值，不推工作许可或其他限制。第三列只为首句一般义务与次句条件足以触发的同件读法，保留分件或特别限定读法
theorem workerNotice :
    let f := fun (forecast measured : Nat) (asked : Bool) =>
      let instruction := decide (forecast > 100)
      let specific := decide (measured > 100) || asked
      (instruction,specific,true || specific)
    f 101 100 false = (true,false,true) ∧
    f 100 101 false = (false,true,true) ∧
    f 100 100 true = (false,true,true) ∧
    f 100 100 false = (false,false,true) := by decide

--@ 1990 | 前雇员请求后给报告的较晚日规则，若年代记录已在请求日前确定，按请求日加三十对任一提交日均无差；否则简化法错拒恰在二期限之间 | 时间自共同原点按日算，首次请求，与当前离职时另需的书面报告分开，档案覆盖全部应监测年度和日期地点，均不涉休假、延期或特殊救济
theorem formerWorker (request determined supplied : Nat) :
    let endDay := max (request + 30) (determined + 30)
    (supplied ≤ endDay ∧ ¬supplied ≤ request + 30 ↔
       request + 30 < supplied ∧ supplied ≤ determined + 30) ∧
    ((∀ day : Nat, request ≤ day → (day ≤ endDay ↔ day ≤ request + 30)) ↔ determined ≤ request) := by
  dsimp
  refine ⟨by omega, ?_⟩
  constructor
  · intro h
    have y := h (max (request + 30) (determined + 30)) (by omega)
    omega
  · intro h day hd
    omega

--@ 1764 1990 | 正在离职者索取本年资料须在离职时供本人或指定人，最近结果未取得就应交标明估算的书面报告。员工离职不等于档案留存届满，单一许可证终止另需向机关移交 | 员工本年参与工作且已索取，书面形式、身份、期间及内容其他条件齐。final为正式结果已交，estimate为已交估算，marked为明示性质，取实际最新结果是否可得。另核截止离职日是否同时发生机关终止该唯一许可证，未假定终止后即可销毁
theorem leaving :
    let f := fun (available final estimate marked endLicense : Bool) =>
      (if available then final else estimate && marked,!endLicense,endLicense)
    f false false true false false = (false,true,false) ∧
    f false false true true false = (true,true,false) ∧
    f true false true true false = (false,true,false) ∧
    f true true false false true = (true,false,true) := by decide

--@ 1772 1773 1775 1990 | 同一名可识别人员，依.283上报还触发本人书面通知，依.284上报亦须给副本。给机构的三十日外限不能替代向本人最迟与上报同步。只有.282路径在此仍须告知本人数据，但两项特别转引未要求整份副本 | 仅持证人，法定应报的输入独立核定。第二列为.285副本，第三列为.287(B)通知，第一列为.754(D)同步数据门是否按时，末列仅.284期限是否过。时间自.284事件起算，无休假争议。资料均适格，不推其他路径无副本义务
theorem individualCopy :
    let f := fun (a282 a283 a284 : Bool) (agency personal : Nat) =>
      (!(a282 || a283 || a284) || decide (personal ≤ agency),
       a283 || a284,a283,!a284 || decide (agency ≤ 30))
    f true false false 4 5 = (false,false,false,true) ∧
    f false true false 3 3 = (true,true,true,true) ∧
    f false false true 20 21 = (false,true,false,true) ∧
    f false false true 31 31 = (true,true,false,false) ∧
    f false true true 30 29 = (true,true,true,true) := by decide
--@ 1624 1991 1992 | 工作场所常规实地检查按合理时点开放，记录另按合理通知受检。私人谈话由检查员判断需要，机构不能以其他阶段的陪同条款主张参加。受授权职工代表的机会限工作条件检查 | 合理时点已满足，notice指合理事前通知。第二列只看.010(B)的明文触发，不推.755(A)下可拒绝查记录。private表示由检查员确定确需私谈并已进入该阶段，公开时是工作条件检查。代表资格足，机构无干扰，非限制地点
theorem privateConference :
    let f := fun (notice privatePhase rep : Bool) =>
      (true,notice,!privatePhase,!privatePhase && rep)
    f false false true = (true,false,true,true) ∧
    f true true true = (true,true,false,false) ∧
    f true false false = (true,true,true,false) ∧
    f true false true = (true,true,true,true) := by decide

--@ 1991 | 两名均获授权且符合资格的工人代表，任取一人均可在同一阶段陪同，但两人同时陪同被排除。分成无干扰的两个阶段且每人至多参加一次后，所有四种个人参加与否的组合均有排法 | 固定两段均核现场工作条件，机构已通知且给予机会。陪同均自愿，两人均属日常受辖工作、培训已足、获准进入，非私谈和敏感区域，无干扰。仅比较阶段安排的可能集合，单阶段不比较机构代表或非代表顾问，非暗示两套法
theorem workerPairs :
    let one := fun (a b : Bool) => !(a && b)
    let two := fun (a b : Bool) =>
      ∃ i j k l : Bool, one i j = true ∧ one k l = true ∧ one i k = true ∧ one j l = true ∧
        (i || k) = a ∧ (j || l) = b
    (∀ a : Bool, (∃ b, one a b = true) ∧ (∃ b, one b a = true)) ∧
    (∀ a b : Bool, two a b) ∧
    (∀ a b : Bool, two a b ∧ one a b = false ↔ a = true ∧ b = true) := by decide

--@ 1991 | 即使已有一位工人代表在场，日常不受机构指挥的顾问须在双方批准时另获陪同机会。故意妨碍者可被拒，即使双批准也不使拒绝权消失。工人代表另受专有信息场所事先许可门约束 | 仅工作条件检查，顾问不作第二位工人代表，顾问与涉专有场所的代表为独立场景。第一列为(F)门，第二列为(G)拒绝权非实际拒绝，第三列为代表(G)限制是否满足，排涉国家机密
theorem consultant :
    let f := fun (management representative interference protectedArea prior : Bool) =>
      (management && representative,interference,!protectedArea || prior)
    f true true true false false = (true,true,true) ∧
    f false true false true true = (false,false,true) ∧
    f true false true false true = (false,true,true) ∧
    f true true false true false = (true,false,false) := by decide

--@ 1992 1993 1994 | 检查进行中可私下口述，但不足以独立构成正式书面请求。合格式且有合理根据须尽快检查。欠缺根据和欠缺形式分别进入书面陈述复核及可重交路径 | 本人有理由相信所涉受规管的工作条件曾违规。口述或书面二选一，书面材料同时交机关请求检查，机关已认定所示情况。未提交书面就不测试正式拒绝，缺格式与无根据两个拒绝理由本例只选其一。机关可独立检查
theorem privateOrFormal :
    let f := fun (written signed specific grounds : Bool) =>
      let valid := written && signed && specific
      (!written || valid,valid && grounds,valid && !grounds,written && !valid)
    f false false true true = (true,false,false,false) ∧
    f true false true true = (false,false,false,true) ∧
    f true true false true = (false,false,false,true) ∧
    f true true true false = (true,false,true,false) ∧
    f true true true true = (true,true,false,false) := by decide

--@ 1993 1994 | 正式检查通知副本的隐名规则还涵盖被提及者并有充分理由保留。因欠缺根据而复核时，陈述副本另按请求隐去投诉人。机构申请非正式会议也不等于有权公开身份 | 固定本人工人给通知并申请对无根据决定复核，陈述向持证人以挂号信寄出，会议系机构申请。三列依次为初始副本的本条隐名门、陈述副本投诉人隐名门及会议披露身份缺书面授权时的禁止。分别适用不假定请求自动沿用，不由未禁止推得准许
theorem redaction :
    let f := fun (initial cause review authorization : Bool) =>
      (initial && !cause,review,!authorization)
    f true true true false = (false,true,true) ∧
    f true false false false = (true,false,true) ∧
    f false false true true = (false,true,false) ∧
    f true false true true = (true,true,false) := by decide

--@ 1993 1994 | 仅因工人在本章程序即将作证而歧视也受禁。投诉人即使已收到无合理根据书面决定且未请求复核，不使针对投诉本身的报复合法。能否提交复核与歧视禁止分开 | 固定适用分包商实施因所列受保护行为而起的不利差别，动机须外部认定。第一列仅.757(C)投诉、程序、已或将作证、代他人行使选择权，第二列限合规投诉已被认定欠缺根据后提交书面立场陈述。不推损害赔偿或因果推定
theorem retaliation (complaint process testified imminent behalf motive unsupported statement : Bool) :
    let barred := motive && (complaint || process || testified || imminent || behalf)
    let review := complaint && unsupported && statement
    (motive = true → complaint = true → unsupported = true → barred = true) ∧
    (motive = true → imminent = true → barred = true) ∧
    (review = true → motive = true → barred = true) ∧
    (motive = false → barred = false) := by
  dsimp
  simp only [Bool.and_eq_true, Bool.or_eq_true, Bool.and_eq_false_iff]
  grind
--@ 1630 22321 31705 | 普通吊销以所列原因之一为唯一理由时，30A第13节不适用，不自行禁止听证。另若本案确实属第5O节的非紧急令，同时照读规章的禁止提供与第5O节的事前提供要求，恰在唯一理由为所列项时无同一机会安排 | 已登记机构正面临吊销且机关坚持下令。仅三类所列过失及独立检查妨碍，至少有一。无程序放弃、紧急情形、法院强制或其他例外。exclusive限坚持单一所列理由的算例，多项并存但全属所列的场合未作独立规范判断。opportunity为同一事前听证机会且系唯一可用方式，不是已经开会。规章按禁止主动提供同一机会的字面读，非司法认定
theorem hearingCollision (late fee insurance obstruction viaOrder : Bool)
    (oneOrNone : ¬(late = true ∧ fee = true) ∧ ¬(fee = true ∧ insurance = true) ∧
       ¬(insurance = true ∧ late = true))
    (grounds : (late || fee || insurance || obstruction) = true) :
    let exclusive := (late || fee || insurance) && !obstruction
    let apa := fun opportunity : Bool => exclusive = true ∨ opportunity = true
    let order := fun opportunity : Bool => viaOrder = false ∨ opportunity = true
    let rule := fun opportunity : Bool => exclusive = false ∨ opportunity = false
    apa true ∧
    (¬(∃ opportunity : Bool, apa opportunity ∧ order opportunity ∧ rule opportunity) ↔
      viaOrder = true ∧ obstruction = false) := by
  dsimp
  simp only [Bool.exists_bool, Bool.and_eq_true, Bool.or_eq_true]
  grind

--@ 1630 1631 22321 31705 | 若已判仅规章的禁止句就此类命令不可适用，其他文字保持，具体通知意向书豁免仍不抹去§5O一般通知和事前听证机会。仅欠费的四种安排中，仅同时给一般通知与机会能过法条门 | 固定已登记机构、非紧急吊销、唯一理由欠法定规费、同一§5O命令、无放弃、无其他权源。意向书不要求和禁止给意向书不同。不模拟需要给何种内容的一般通知。假设有管辖权法院已作有限失效裁判，不宣称存在这种判决
theorem separatedEffect :
    let f := fun (notice opportunity struck : Bool) =>
      let apaExcluded := true
      let specificIntentRequired := false
      let ok := notice && opportunity && (struck || !opportunity)
      (apaExcluded,specificIntentRequired,ok)
    f true true false = (true,false,false) ∧
    f true false true = (true,false,false) ∧
    f false true true = (true,false,false) ∧
    f false false true = (true,false,false) ∧
    f true true true = (true,false,true) := by decide

--@ 1630 31705 | 威胁来自迟延时，机关可先暂停，须书面载明理由依据并迅速给事后听证机会，持证人请求则须迅速提供听证。消除威胁不自动解除，裁决前认定已纠正且另给书面解除才走本路径 | delay指主管已作威胁判断，false时仅表示本紧急路径未触发。true时机关已选择立即暂停，文书真实且已签发，暂行决定本身无程序瑕疵。机会与实际开会分列，不把(B)的请求当(F)(4)(a)唯一条件。解除仅问本款明示通道
theorem promptReview :
    let f := fun (delay asked priorCure writtenLift : Bool) =>
      (delay,delay && asked,delay && priorCure && writtenLift)
    f true false false false = (true,false,false) ∧
    f true true true false = (true,true,false) ∧
    f true false true true = (true,false,true) ∧
    f false true true true = (false,false,false) := by decide

--@ 1630 | 整改首报以收件起十日，复报通常依改正通知日期五日或另定时间。普通拟吊销听证请求从另项意向通知收件二十一日起算。复报误从收件会迟到，不能把听证时钟一并改成发文 | 相互区分的三次审查，均日历天且边界机关开放，当日备案，发收同日为第零日。首报签署内容合格，复报系机关认定原案不可接受并已请求重报。听证请求合801 CMR 1.00，非单一欠费等例外。无延期及其他特别计算规则
theorem processClocks :
    let f := fun (first refile delay specific appeal : Nat) =>
      let allowed := if specific = 0 then 5 else specific
      (decide (first ≤ 10),decide (refile ≤ allowed),decide (refile ≤ delay + allowed),decide (appeal ≤ 21))
    f 10 5 2 0 21 = (true,true,true,true) ∧
    f 11 6 2 0 21 = (false,false,true,true) ∧
    f 10 6 2 7 22 = (true,true,true,false) ∧
    f 10 9 1 7 21 = (true,false,false,true) := by decide

--@ 1630 1632 1633 31705 | 每项民罚不逾十万美元，非故意也可进入裁量。漏三十日报告在示例属四级但认定不受示例拘束。公开查阅不限前三等级，民罚新闻稿裁量另以实际一至三级判断 | 单项已依法通知、给听证机会且主管认定不合规、已决定科罚。仅核金额上限和执法文件一般公开，排个人隐私及保密例外。金额整美元，故意程度在定额中已另考虑。第四级是否实际科罚的裁量因素已独立核足。actual为独立认定等级，例示等级非推定
theorem publicPenalty :
    let f := fun (missed30 deliberate : Bool) (actual amount : Nat) =>
      let eligible := decide (amount ≤ 100000)
      (missed30,eligible,true,decide (1 ≤ actual ∧ actual ≤ 3),deliberate)
    f true false 4 100000 = (true,true,true,false,false) ∧
    f true false 3 100000 = (true,true,true,true,false) ∧
    f false true 2 100001 = (false,false,true,true,true) ∧
    f false false 2 100000 = (false,true,true,true,false) := by decide

--@ 1630 31706 | 同一违法在正式通知后继续数整日，逐日另计。仅比较各日严重档罚金路径的总额区间，与主张整个期间只受一次上限的判断不同 | 固定已经满足法定上调要件，每日分立、每罪选单罚金，未计通知前行为、监禁或民罚，不推定实际定罪。故意与数罪程序均另核。总额上下界按每天同一金额作为可达端点
theorem continuedDays (days : Nat) (multi : 2 ≤ days) :
    1000 * days ≤ 20000 * days ∧
    20000 < 20000 * days ∧
    (20000 < 1000 * days ↔ 21 ≤ days) ∧
    1000 * 2 = 2000 := by omega
--@ 1620 1626 | 获准免除既有要求与另被增设条件各有裁量门。申请或机关主动任一满足，但须认定有法律授权且不致不当危险。仅免除已获准豁免的一条义务，不能代替独立增设的条件 | 主管已依法确定主体，排.006(B)，只有一项可申请豁免范围。additional为主管另认定适当或必要且已以命令增设条件，decided为已决定给所申请的豁免，无其他冲突
theorem limitedException :
    let f := fun (request own lawful safe decided additional : Bool) =>
      let power := (request || own) && lawful && safe
      (power,!(power && decided),additional)
    f true false true true false true = (true,true,true) ∧
    f false true true true true true = (true,false,true) ∧
    f true false false true false false = (false,true,false) ∧
    f true true true false false true = (false,true,true) ∧
    f false false true true false false = (false,true,false) := by decide

--@ 1621 | 同节(A)对两类法定认可取或，(B)却无此种例外。仅有一种认可时用两种皆有的筛选会错误扩大(A)的禁止，不影响(B) | 限法律资格记载，不涉及方法。a为(A)明文所指种类，否则为(B)。只判断本条是否禁止，排独立禁令及特别授权，不推准许
theorem listedExclusions :
    let bar := fun (a registry federal : Bool) => !a || !(registry || federal)
    bar true true false = false ∧ bar true false true = false ∧
    bar false true true = true ∧ bar true false false = true ∧
    (∀ a r f : Bool, (bar a r f ≠ (!a || !(r && f))) ↔ a = true ∧ r ≠ f) := by decide

--@ 1635 1636 1639 1641 | 两处同一管理者合并为一个登记地点还要有同一屋顶等地点关系。同楼不同管理也按两处。各处申请和证书展示相互独立，合并时只用覆盖整体的第一套 | 限两场地，不涉车辆或跨楼同屋顶，sameBuilding为同栋同一位置，程序各自独立。两处均有明文视为受辖设施的加速器，所有人自持并管理，无其他豁免。申请均须在营运前并指定负责人，展示为每处张贴有效证或易读副本
theorem registrationSites :
    let f := fun (sameBuilding common applicationA applicationB displayA displayB : Bool) =>
      let single := sameBuilding && common
      (if single then 1 else 2,applicationA && (single || applicationB),displayA && (single || displayB))
    f true true true false true false = (1,true,true) ∧
    f false true true false true true = (2,false,true) ∧
    f true false true true true false = (2,true,false) ∧
    f false false false true true true = (2,false,true) := by decide

--@ 1638 1644 | 一项既有场所的结构变更计划，符合列举医疗目的时需在施工前送审，若原登记内容也会失实，还要在变更前书面通知；是否可另索资料另判 | 仅时间先后，两个起点独立核准。固定为结构变更，无一般豁免，clinical是法定目的。最后一项为主管可另索材料的结构门，未对.030中的附录误引选边
theorem twoDates :
    let f := fun (clinical inaccurate : Bool) (file construction notice change : Nat) =>
      (!clinical || decide (file < construction),!inaccurate || decide (notice < change),true)
    f true true 3 3 4 5 = (false,true,true) ∧
    f true true 2 3 5 5 = (true,false,true) ∧
    f false true 4 3 4 5 = (true,true,true) ∧
    f true false 3 3 5 5 = (false,true,true) := by decide

--@ 1639 1640 1641 1645 | 服务者仅对外要约也须事先取得登记，设施方另负查验证明义务。申请合格且缴费须发证，不等于已按证载日生效。广告即使真实提及登记事实也受禁，非广告语境仍不得暗示主管批准 | .026(D)内在州服务，未豁免。固定已提交合格申请，fee为缴足，active为已取得并进入生效期，evidence是已交有效登记证明，advert为广告提及登记，claim为另行暗示活动获批。第二列仅看业务要约门，第三列为注册设施须拦未证明服务者
theorem noEndorsement :
    let f := fun (fee active evidence advert claim : Bool) =>
      (fee,active,!evidence,advert || claim)
    f true false false false false = (true,false,true,false) ∧
    f true true false true false = (true,true,true,true) ∧
    f true true true false true = (true,true,false,true) ∧
    f true true true false false = (true,true,false,false) ∧
    f false false false false true = (false,false,true,true) := by decide

--@ 1642 1643 22321 | 登记证载日末届满，合式提前三十天且仍待决则续效。若充分按时和提前三十日合式两者在个案上相同，一般法的续效不额外改变届满测试。若不同，两门只在原届满后仍待决时改变结果 | 仅原登记仍有效且已递交续请，案日不早于申请日，机关尚未最终决定才属pending。排吊销、暂停及第13节法定例外。statute表示依法独立认定充分按时，不从三十日条款反推少一天当然不及时，期限为整日
theorem expiration (age lead : Nat) (proper pending statute : Bool) :
    let bridge := proper && decide (30 ≤ lead)
    let oldExpires := decide (lead < age)
    let underRule := !oldExpires || (pending && bridge)
    let underAct := !oldExpires || (pending && statute)
    (underRule ≠ underAct ↔ lead < age ∧ pending = true ∧ bridge ≠ statute) ∧
    (bridge = statute → underRule = underAct) := by
  dsimp
  cases proper <;> cases pending <;> cases statute <;> simp <;> omega

--@ 1644 1646 | 同一登记人转让致登记资料失实，事前须书面通知，载明受让人是建议。实际转让后十五日内的通知则必须有受领人姓名和地址，不能用事前书面通知自动代替 | 普通登记人单次州内处分，不涉装配替代报告。事前通知均已书面发出，第三列为事后提交及时且资料齐备，其他字段均全，后置报告以转让日为第零日，不推可否合一申报
theorem transferNotice :
    let f := fun (before transfer after : Nat) (priorName laterDetails : Bool) =>
      (decide (before < transfer),priorName,
        decide (transfer ≤ after ∧ after ≤ transfer + 15) && laterDetails)
    f 4 5 20 false true = (true,false,true) ∧
    f 5 5 19 true true = (false,true,true) ∧
    f 4 5 21 true true = (true,true,false) ∧
    f 4 5 20 true false = (true,true,false) := by decide

--@ 1637 1647 | 过境豁免不同于州内临时使用。后者原则上须至少提前十个工作日书面通知，确实不可行时经双渠道通知也只产生提前许可的可能，并不解除注册缴费 | transit仅为过境或附随储存，否则确属外州带入临用。paper为完整纸面通知，early为确不可行且已实际获准，不以电话推准。另有事前检查裁量，未推整体资格
theorem temporaryEntry :
    let f := fun (transit paper call early paidReg : Bool) (lead : Nat) =>
      (transit,transit || (paper && (decide (10 ≤ lead) || (call && early))),transit || paidReg)
    f true false false false false 0 = (true,true,true) ∧
    f false true true false true 9 = (false,false,true) ∧
    f false true true true false 9 = (false,true,false) ∧
    f false true false false true 10 = (false,true,true) ∧
    f false false true false true 10 = (false,false,true) := by decide

--@ 1648 | 消防有特殊困难或需特别预防任一触发对当地消防部门的通知与建立有效联络，单做其一不够。把触发误成双条件的漏检还有尚未尽两项义务这一必要条件 | 仅法定用户、场所事实及法定风险由主管认定，按义务未尽的查漏比较，不提供操作建议
theorem liaison (difficulty precautions notice contact : Bool) :
    let lost := !(notice && contact)
    ((difficulty || precautions) && lost) ≠ ((difficulty && precautions) && lost) ↔
      difficulty ≠ precautions ∧ (notice = false ∨ contact = false) := by
  cases difficulty <;> cases precautions <;> cases notice <;> cases contact <;> decide
--@ 1656 1658 | 仅以超过一年且无结案信息的逮捕记录或已撤指控、无罪的逮捕记录拒绝，两个互异分支都能单独阻却。通过更正程序不消除实体禁令，若信息使用另涉列举歧视，复合理由也不消除该禁令 | 限受州规约束的授权申请，最终拒绝并非劳动合同决定。已向本人开放资料，十日以上挑战期已满，更正确认已收到，本人陈述机会已足。old严格超过一周年，absent与cleared两类互斥。alone是确为唯一根据，bias为记录使用中已独立证实种族、宗教、原籍、性别或年龄歧视。仅核禁止，不推出准许拒绝
theorem recordBranch (old absent cleared alone bias : Bool)
    (separate : ¬(absent = true ∧ cleared = true)) :
    let stale := old && absent
    let actual := bias || (alone && (stale || cleared))
    let both := bias || (alone && stale && cleared)
    (actual ≠ both ↔ bias = false ∧ alone = true ∧ (stale = true ∨ cleared = true)) ∧
    (bias = true → actual = true) ∧
    (alone = false → actual = bias) := by
  cases old <;> cases absent <;> cases cleared <;> cases alone <;> cases bias <;> simp_all

--@ 1656 1658 | 两个阻却分支与挑战程序分别给出独立见证。恰一周年不是超过一年，挑战期给足十日仍须等已提异议的确认或更正。仅调换为较新的已撤指控记录仍可触发 | 设2026年12月1日开始给足挑战机会，本人已提出挑战。记录日期是逮捕日，比较时点2026年12月20日，一周年前一日、恰一周年、当年。考虑正式拒绝前已实际给的完整挑战日数，十日后另等确认；第三列为另行讨论最终拒绝后请求复核时的程序保障。均假定无其他根据，无歧视，非雇佣
theorem challengeCases :
    let f := fun (arrest span : Nat) (unknown cleared confirmed reviewRequested : Bool) =>
      ((decide (arrest < 20251220) && unknown) || cleared,decide (span ≥ 10) && confirmed,reviewRequested)
    f 20251219 10 true false true false = (true,true,false) ∧
    f 20251220 10 true false true true = (false,true,true) ∧
    f 20260103 10 false true true false = (true,true,false) ∧
    f 20260103 9 true false true true = (false,false,true) ∧
    f 20260103 10 true false false true = (false,false,true) := by decide

--@ 1656 1657 | 普通调查先要知情签署且明确共享授权，撤回后不得启动尚未进行部分。背景查询限制在可信可靠性，拒绝提供指定信息与撤回各可成为不利处理充分缘由但不当然产生结果 | 排.058(B)签字例外。固定有拟启动的新调查环节，未评价已经开始部分。proper为目的合规且仅问可靠性，refused为拒绝交确需个人历史。仅足以提出理由，最终决定、解释、复核及反歧视限制保留
theorem consentPurposes :
    let f := fun (signed sharing withdrawal proper refused : Bool) =>
      (signed && sharing && !withdrawal && proper,withdrawal || refused)
    f true true false true false = (true,false) ∧
    f true true false false false = (false,false) ∧
    f true true true true false = (false,true) ∧
    f true false false true false = (false,false) ∧
    f true true false true true = (true,true) := by decide

--@ 1660 | 本人索阅、受托履职所需及转另一持证人不能通用同一同意门。后者须本人书面请求兼接收方核验。核规机关授权代表检查另有提供义务，记录接触者不能任意转发 | 输出分别为本节(B)通常身份门、(C)按请求转送、(D)检查义务及内部转发缺乏必要性的禁止。本人、代表、职务必要性、请求、核验分别是真实事实，不将解除本款禁止当概括许可
theorem protectedHistory :
    let f := fun (subject representative need request verified inspection downstreamNeed : Bool) =>
      (subject || representative || need,request && verified,inspection,!downstreamNeed)
    f true false false true false false false = (true,false,false,true) ∧
    f false true false false true false true = (true,false,false,false) ∧
    f false false false true true false false = (false,true,false,true) ∧
    f false false false false false true false = (false,false,true,true) ∧
    f false false true false false false false = (true,false,false,true) := by decide

--@ 1656 1660 1677 1678 | 同一人的背景与无犯罪记录材料分别从不再需要资格起保三年。名单另自取代起计。无专期限的文件直至许可证终止，不能提前一并删。获准认证的缩微本还要全期可出清晰副本 | 许可证均尚存续，按各自三周年实际日对照，未跨终止后销毁条款。a和b是是否已过三周年，末列仅为缩微档案媒介合格，适用签章、检索和保护均妥
theorem recordClocks :
    let f := fun (a b certified clear : Bool) =>
      (!a,!b,true,certified && clear)
    f true false true false = (false,true,true,false) ∧
    f false true false true = (true,false,true,false) ∧
    f false false true true = (true,true,true,true) ∧
    f true true true true = (false,false,true,true) := by decide

--@ 1627 1653 | 一般合规函须按主管官网当时的现行通信地址寄送，特定子章未另规定时明许同路报告。用固定历史地址会错分的条件另核 | 普通纸面途径，按本章涵盖的合法材料对照，current与oldAddress分别为本次寄送符合现行或旧址要求。special仅表示已有另行规定，未据此断言旧地址必遭拒收；第二列仅是本款明许的转引路径
theorem addressRoute (current oldAddress special : Bool) :
    let route := current && !special
    let stale := oldAddress && !special
    (route ≠ stale ↔ current ≠ oldAddress ∧ special = false) ∧
    (special = false → route = current) := by
  cases current <;> cases oldAddress <;> cases special <;> decide

--@ 1635 1975 1976 1977 | 同一登记申请，属于视为应登记的设施并未满足批准所必需的人员资格。证书授权文字的两种路径与一般适用章、特定类别的附加章不可互换 | 仅在主管明确承认.702的两类登记文书时核文字，未从.100的许可推登记，资格由主管另核。各专业行业事实独立且不提供任何技术意见。首列为文书授权门，次列是文书与必要资格的合格交集；第三、四列分别为.300与.900的行业附加适用条件。普通条款继续适用
theorem layeredCoverage :
    let f := fun (r20 r100 qualified industrial line : Bool) =>
      let authorized := r20 || r100
      (authorized,authorized && qualified,industrial,line)
    f true false false true false = (true,false,true,false) ∧
    f false true true false true = (true,true,false,true) ∧
    f false false true true true = (false,false,true,true) ∧
    f true true true false false = (true,true,false,false) := by decide
--@ 1759 1760 1761 1767 1768 | 同一年度档案中，计划审计、普通调查记录及专项检查记录均有三年门，.264五年门不同。计划本身另随证件，调查兼属(B)时另须留至终止。期间内复制件认证不足不能只靠清晰度替代 | 仅文书留存。a、s、t、k分别为审计、(A)普通调查、.270日期时间结果、.264记录的完整年数，周年当日不测。special为调查另中(B)，live为仍有相关执照。计划本身未被替换。最后一项仅为认证复制本满足本组留存门，所有其他格式保护及签章均足
theorem archiveCheck :
    let f := fun (a s t k : Nat) (special live authenticated : Bool) =>
      let gap := decide (a < 3 ∨ s < 3 ∨ t < 3 ∨ k < 5) || (special && live)
      (live,gap,!(gap || live) || authenticated)
    f 3 3 3 5 false true false = (true,false,false) ∧
    f 3 3 3 5 true true true = (true,true,true) ∧
    f 3 3 3 4 false false false = (false,true,false) ∧
    f 3 2 3 5 false false true = (false,true,true) ∧
    f 2 3 3 5 false false false = (false,true,false) ∧
    f 3 3 2 5 false false false = (false,true,false) ∧
    f 3 3 3 5 true false false = (false,false,true) := by decide

--@ 1623 1760 1766 | 仅转让持证业务时，两类特定资料移交新持有人并由其负责至证照终止。仅终止前交机关。.800虽属.269(A)留存范围，未出现在.009(B)(1)明列四类交接表中，不能因留存就一概纳入 | 只问.009(B)(C)列项，机构已符合两款特定资格。kind为1对应.252至.255中一类，2为.263(B)(4)，3为仅.800的记录。每份均已形成，.131(B)转让有效。排.009(D)另项及历史资料，另有其他移交权源时不判断
theorem transferFiles :
    let f := fun (kind : Nat) (change ending live : Bool) =>
      let selected := decide (kind = 1 ∨ kind = 2)
      (change && selected,ending && selected,live && decide (1 ≤ kind ∧ kind ≤ 3))
    f 1 true false true = (true,false,true) ∧
    f 2 true false true = (true,false,true) ∧
    f 3 true false true = (false,false,true) ∧
    f 2 false true true = (false,true,true) ∧
    f 3 false true true = (false,false,true) := by decide

--@ 1762 1763 1764 1765 | 两证任一存续均须留公众档，特别档案单随乙证。甲终止时既往史表可永久保存或安排移交，但本人的.267记录须移交 | 核同一机构且每类资料分别可能关联甲证、乙证或二者，a与b指甲乙各仍有效，age为编制既往史表依据材料的已满年数，末列为其三年门。为免中途归档争议，表与个人记录仅涉甲证，特别档案仅乙，公众合规档涉两证。终止后是否有其他保留义务不判。个人记录与既往表非同一文书
theorem mixedCustody :
    let f := fun (a b permanent arranged transferred : Bool) (age : Nat) =>
      (a || permanent || arranged,a || transferred,b,a || b,decide (age < 3))
    f true false false false false 3 = (true,true,false,true,false) ∧
    f false true true false false 2 = (true,false,true,true,true) ∧
    f false false false true true 3 = (true,true,false,false,false) ∧
    f false false false false true 2 = (false,true,false,false,true) := by decide

--@ 1769 1770 1771 | 三类报告的人名和身份资料要置于可分离部分。仅可能涉及个人时.281的范围宽于.282的实际涉及。新实质信息另从获知后三十日补报，.283职业报告仍要书面及识别项 | 同一机构分别处理三份已触发的报告，possible包含actual。个人在.283下已确定属于职业涉及，无其他身份争议。第三列为补报合时，第四列为.283书面、法定身份资料齐、另置可分离部分的交集。均日历日
theorem reportPrivacy :
    let f := fun (possible actual written identifiers detached : Bool) (after : Nat) =>
      (possible,actual,decide (after ≤ 30),written && identifiers && detached)
    f true false true true false 30 = (true,false,true,false) ∧
    f true true true true true 31 = (true,true,false,true) ∧
    f false false false true true 30 = (false,false,true,false) ∧
    f true false true false true 29 = (true,false,true,false) := by decide

--@ 1774 1990 | 向主管交上一年报告，4月30日为上限，强制监测人员须纳入，自愿监测可增列。机关年报合格不保证员工请求的同年度报告已交 | 固定.286(A)(1)机构，有且仅有两人，一名.226必须监测且索取报告，一名自愿。只验证2026年4月底与5月1日，比较同一份合格机构报告的两种名单与给第一人履行，全部其他格式另足
theorem rosterToAgency :
    let f := fun (date : Nat) (required optional individual : Bool) =>
      (decide (date ≤ 20260430) && required, optional && required,individual)
    f 20260430 true false false = (true,false,false) ∧
    f 20260430 true true false = (true,true,false) ∧
    f 20260501 true false true = (false,false,true) ∧
    f 20260429 false true true = (false,false,true) := by decide

--@ 1761 1776 | 同一份被依法认定触发.288的结果，同时带来立即通知、五日内完整书面报告及原档五年备查。满足其中两个不能取代第三项 | 主体为州持照人，事件与认定同日。及时性和内容分别稽核，只查行政手续，最后列为文书尚须留存。整年从原档制成日算，排边界当刻，不涉及专业判断
theorem concurrentDuties :
    let f := fun (prompt complete : Bool) (days years : Nat) =>
      (prompt,complete && decide (days ≤ 5),decide (years < 5))
    f false true 5 4 = (false,true,true) ∧
    f true true 6 4 = (true,false,true) ∧
    f true false 5 4 = (true,false,true) ∧
    f true true 5 5 = (true,true,false) := by decide

--@ 1788 1812 | 对两条共同涵盖的一份收转记录，五年留存与直到机关准予处置的要求相交。取晚者才同时满足，仅凭五年拒绝进一步留存会遗漏尚未获准期间 | 限同一份均须留存的记录，各条字段和单位另足，授权处置设确有日期。按同一原点以真实满五年界为输入，不假设五年恰为1825日。排其他更长期限与保全
theorem disposalClock (five permission time : Nat) :
    ((time < five ∨ time < permission) ↔ time < max five permission) ∧
    ((∀ d : Nat, (d < five ∨ d < permission) ↔ d < five) ↔ permission ≤ five) ∧
    ((time < permission ∧ five ≤ time) ↔ five ≤ time ∧ time < max five permission) := by
  refine ⟨by omega, ?_, by omega⟩
  constructor
  · intro h
    have x := h five
    omega
  · intro h d
    omega

--@ 1761 1814 | .364的五年或移出保管两种期限文本，若与.264确属同一份资料，采用较早截止也不能早于.264五年门。若较晚截止，二者相交仍取较晚。两种解释最终差异恰在满五年后尚未移出 | 仅取同一州内持照人、同一资料且两款确实适用的共同子集。两期限为相对同一日历原点的首个无义务时点，既有资料的留存义务，不判断处置方法与许可
theorem twoRetentionReadings (five removed now : Nat) :
    max five (min five removed) = five ∧
    max five (max five removed) = max five removed ∧
    ((now < max five (min five removed) ↔ now < max five (max five removed)) ↔
      ¬(five ≤ now ∧ now < removed)) := by omega
--@ 1784 1786 1808 | 普通工业登记事项叠加本节与其他适用要求。经认证的指定类别只免一般.300部分，仍保留.337(C)(D)与所引两部分。另一类仅从.300退出而保留.100 | 类别均由主管独立确定。两类例外互斥，全部非操作规范。前三列分别是一般.300、保留.337(C)(D)、按(C)明示转引的一般登记管理要求；末列是(B)指明.100另管。一般案件按其余适用规定另核
theorem supplemental :
    let f := fun (cabinet other : Bool) =>
      (!(cabinet || other),cabinet,cabinet && !other,other)
    f false false = (true,false,false,false) ∧
    f true false = (false,true,true,false) ∧
    f false true = (false,false,false,true) := by decide

--@ 1787 1797 1818 | 计划审查要求有合格培训方案。获准后年度复训相邻不能逾十二个月，已复训仍要五年留存且列主题、日期、教员和出席人员。完成准入、如期培训、保留完整记录是三种门 | 固定.305其他项目成立，培训方案除复训间隔外全部合适。plan为拟定月数，done为实际间隔，分别独立反事实，以周年整日比较。仅查仍在五年内的档案和已过五年的历史反例。fields是四类内容均足
theorem refresher :
    let f := fun (plan done age : Nat) (kept fields : Bool) =>
      (decide (plan ≤ 12),decide (done ≤ 12),decide (age ≥ 5) || (kept && fields))
    f 12 13 4 true true = (true,false,true) ∧
    f 13 12 4 true true = (false,true,true) ∧
    f 12 12 4 true false = (true,true,false) ∧
    f 12 12 4 false false = (true,true,false) ∧
    f 12 12 5 false false = (true,true,true) := by decide

--@ 1798 1799 | 依互惠取得的个人证，维持原证或原证到期前独立补足本地要求任一可过存续门。若孤立地把未续原证仍视为可处分原因，落在存续合规且有该原因的恰为未续但及时补足 | 仅检查(K)(2)与(C)(7)两文。local非再次循环利用互惠，而按一般表、费、考试和经验齐备，day为全部完成日，endDay为原证届满日，均有效日期。处分是可考虑原因，保留已转换发证基础后不再属该类的协调读法，不推应吊证
theorem reciprocal (origin localProof : Bool) (day endDay : Nat) :
    let maintained := origin = true ∨ (localProof = true ∧ day < endDay)
    let ground := origin = false
    (maintained ∧ ground ↔ origin = false ∧ localProof = true ∧ day < endDay) ∧
    ((maintained ↔ origin = true) ↔ origin = true ∨ localProof = false ∨ endDay ≤ day) := by
  cases origin <;> cases localProof <;> simp <;> omega

--@ 1798 | 一般认证五年，申请再试及续期至少提前六个月。若按美国邮戳与实收二者之一认定递交，提前一天寄、晚一天收到仍可过邮戳门；只用收件会多排除 | 统一有效期至2026年12月18日，六个月界为6月18日。完整可读、费用随附、其他要求均满足。邮戳仅美国邮局且日期可靠，未决定(B)在冲突时如何选定唯一申请日，未从及时申请推出当然延期
theorem mailAlternative :
    let f := fun (issued post arrived : Nat) =>
      let endDay := issued + 50000
      let last := endDay - 600
      (endDay,last,decide (arrived ≤ last),decide (post ≤ last ∨ arrived ≤ last))
    f 20211218 20260617 20260619 = (20261218,20260618,false,true) ∧
    f 20211218 20260618 20260618 = (20261218,20260618,true,true) ∧
    f 20211218 20260619 20260622 = (20261218,20260618,false,false) := by decide

--@ 1799 | 有可处分原因并已决定行动时，通常先给听证机会，紧迫危险认定后先停证候审。最终决定严重或持续时须撤销，恢复申请满一年才可交 | 限个人认证，已经决定需要移除。第一、二列为最初听证顺序；末列只看撤销分支是否已过申请门。普通暂停一般至多一年，不将再申请等同复权
theorem certificateReview :
    let f := fun (urgent serious ongoing : Bool) (elapsed : Nat) =>
      let revoked := serious || ongoing
      (!urgent,urgent,revoked,revoked && decide (elapsed ≥ 1))
    f false true false 0 = (true,false,true,false) ∧
    f true false true 1 = (false,true,true,true) ∧
    f true false false 2 = (false,true,false,false) ∧
    f false true true 1 = (true,false,true,true) := by decide

--@ 1811 1819 1820 | 经批准的替换文件使旧证照文件留存路径结束，但被替代程序仍有自变更后五年。人员档中日常读数留五年、处理方报告随证，不能按同一事件全部归档期满 | 行政档仅比较.360、.369和.370各自最低保存义务。a是旧证照文件已被主管核准的新件替代，b是现行证仍存续，changed为替换程序已满年数，readAge为读数记录已满年数；不推可直接销毁
theorem replacementFile :
    let f := fun (a b : Bool) (changed readAge : Nat) =>
      (b && !a,decide (changed < 5),decide (readAge < 5),b)
    f true true 4 5 = (false,true,false,true) ∧
    f false true 5 4 = (true,false,true,true) ∧
    f true false 4 3 = (false,true,true,false) ∧
    f false false 5 5 = (false,false,false,false) := by decide

--@ 1813 1816 1817 1821 1822 | 要一并满足校准、检查、专项测试及调查四份档案的最低留存期，前三者各三年，调查五年。统一按三年放行恰漏检哪一段，且在原件尚须保有期间也不能用未经认证的复制件替代 | 四份不同的已成立法定记录，前三份起点可以各异，输入为各自制成后的完整年数。检查记录日期、检查人和问题处理均齐。第四份如仅有未认证的普通复制件是另项形式缺失。排后续更长及无其他形式原件的争议
theorem batchRelease (cal inspect test survey : Nat) (certified : Bool) :
    let past := 3 ≤ cal ∧ 3 ≤ inspect ∧ 3 ≤ test
    let ordinary := past ∧ 3 ≤ survey
    let full := past ∧ 5 ≤ survey
    (ordinary ∧ ¬full ↔ past ∧ (survey = 3 ∨ survey = 4)) ∧
    ((full ↔ ordinary) ↔ ¬past ∨ survey < 3 ∨ 5 ≤ survey) ∧
    (¬(5 ≤ survey ∨ certified = true) ↔ survey < 5 ∧ certified = false) := by
  dsimp
  cases certified <;> simp <;> omega

--@ 1807 1823 | 临时地点仅备适用牌照与一般规则可能满足其中相应检查项，仍缺明列的当前法规副本或互认文件。指定存档地点有留本不能替代现场文件义务 | 本例临时点独立于另一个存档地址，按.334(A)(C)和.373(A)(B)(1)(2)(12)独立抽查。其他文件均合格，不使用.373中存疑的其他条号。equiv为仅有等效而不是证照副本，rules含所有适用法规
theorem siteCopies :
    let f := fun (central certificate equiv rules reciprocity external : Bool) =>
      (central,(certificate || equiv) && rules,certificate && rules && (!reciprocity || external))
    f true true false true true false = (true,true,false) ∧
    f false true false true false false = (false,true,true) ∧
    f true false true true false false = (true,true,false) ∧
    f true true false false true true = (true,false,false) ∧
    f true true false true true true = (true,true,true) := by decide

--@ 1627 1825 | 一年中同一未列明地点累计超过一百八十日，通知须在跨过前且按规定送达联系处。另有列举事由要在三十日内书面报且附人员姓名资格。完成其中一项不替另一项 | 仅对负有两项行政申报的持照人比较，均为同一场所，累计可不连续，报告日自独立已成立事由算起。addr为合规地址，before为越界前，其他内容均妥
theorem annualAccumulation :
    let f := fun (days report : Nat) (addr before names : Bool) =>
      (decide (days ≤ 180) || (addr && before),decide (report ≤ 30) && names && addr)
    f 180 30 true false true = (true,true) ∧
    f 181 30 true false true = (false,true) ∧
    f 182 31 true true true = (true,false) ∧
    f 181 30 true true false = (true,false) ∧
    f 181 29 false true true = (false,false) := by decide
--@ 1681 1685 1688 1693 | 一般许可无需个别申请文件即可依规生效，不排除另须登记。具名专门许可须以双份签署申请和给付适用费用为路径；申请齐备并非所有其他特别许可的充分条件 | 两种依法分类的假设，不涉及操作。固定其他要件及主管肯定认定，专门许可应付初费。首列为一般许可文字无需个别发证，第二列为仍须另登记，末列仅为专门许可发证的程序要件。签署可经适格代理
theorem individualDocument :
    let f := fun (general reg double signed paid : Bool) =>
      (general,general && reg,!general && double && signed && paid)
    f true true false false false = (true,true,false) ∧
    f true false false false false = (true,false,false) ∧
    f false false true true false = (false,false,false) ∧
    f false false true false true = (false,false,false) ∧
    f false false false true true = (false,false,false) ∧
    f false false true true true = (false,false,true) := by decide

--@ 1688 | 两项各自可独立提交也不能在管理主体不一致时合并获准。若甲乙各允许选两名管理员中的任一位，而场所与主管均相同，单看每项仍有两种选择，联合仅同一管理人两种 | 固定同一设施同一安全官，主管另行审查复杂度、近似性、地理等条件且均合格。只问(D)共同管理这一必要门。Bool为两位已合格候选人的标号，不主张真实人员变更
theorem bundle :
    let ok := fun (a b : Bool) => a = b
    (∀ a : Bool, (∃ b, ok a b) ∧ (∃ b, ok b a)) ∧
    ok true true ∧ ok false false ∧ ¬ok false true ∧ ¬ok true false := by decide

--@ 1688 1689 1698 | 申请续期或变更仍适用一般审查。前档引用须清楚具体，申请材料的保留不公开裁量还须公共利益不要求揭露且披露对相关人不利，二者均不免新增建设事项的事前审查门 | 限另随案提出新建且属商业处置或已认定显著影响环境，亦核不落入两门的比较案。refer指引用明确，specific指具体，pub为公众利益要求揭露。仅看.124(F)的保留文字，排依法须披露或另须保密的其他规则
theorem priorDocuments :
    let f := fun (refer specific pub adverse commercial significant approved : Bool) =>
      (refer && specific,!pub && adverse,!(commercial || significant) || approved)
    f true false false true true false false = (false,true,false) ∧
    f true true true true false true false = (true,false,false) ∧
    f false true false false false false false = (false,false,true) ∧
    f true true false true true true true = (true,true,true) := by decide

--@ 1690 1691 1698 | 续办不同专门许可时仍分轨适用，.126方案文书不含定期培训则此项不完整。广泛范围A类另须既往合理活动量与委员会，B类对比仅检验合格主管人员明文 | 仅比较各自候选卷宗，.125一般门和同轨其余行政要求另足。第一列首训、定期及在职三项外实际已交评估说明。A类主管要求另核，B类不据此推其他规范不要求委员会。三类不是同一机构获得全部许可
theorem specialReview :
    let f := fun (initial periodic job experience committee officer : Bool) =>
      (initial && periodic && job,experience && committee,officer)
    f true false true true true true = (false,true,true) ∧
    f true true true false true true = (true,false,true) ∧
    f true true true true false true = (true,false,true) ∧
    f true true true true true false = (true,true,false) ∧
    f false true true true true false = (false,true,false) := by decide

--@ 1689 | 历史过渡中1994年3月11日前已有的第二类持有人，在1995年3月11日或之前以足额保证证明代替首份计划者，下一次续请须纳入计划。一般持证人同日核发不落入旧证分支 | 仅(C)(2)指定类别，排特别身份和后续修法，仅据固定文本回看。amount为美元承诺金额，certificate为只交证明，另一分支固定已交合规计划。第三列仅指因使用替代证明而另触发的续期要求。具体项目资格不判断
theorem legacyFunding :
    let f := fun (issued filed amount : Nat) (certificate : Bool) =>
      let old := decide (issued < 19940311)
      let acceptable := decide (filed ≤ 19950311) && (!certificate || decide (1125000 ≤ amount))
      (old,old && acceptable,old && acceptable && certificate)
    f 19940310 19950311 1125000 true = (true,true,true) ∧
    f 19940310 19950311 1124999 true = (true,false,false) ∧
    f 19940310 19950312 1125000 true = (true,false,false) ∧
    f 19940311 19950311 1125000 true = (false,false,false) ∧
    f 19940310 19950311 0 false = (true,true,false) := by decide

--@ 1692 | 停止后通常在两周年内请求注销登记，超过两年才认定最后一次时改自认定九十日内且附延迟说明。另须赶在相应许可终止前，满足日数不能替代这一独立门 | 仅单一登记及其配套许可将终止的案，已标明许可号码与终止事实，提交方式齐全。anniv为实际两周年日，known为确知日，deadline为机关拟终止日，均同原点。排另有特殊处理，采用正常期限门
theorem inactivation :
    let f := fun (anniv known request deadline : Nat) (explain : Bool) =>
      let timely := if anniv < known then explain && decide (request ≤ known + 90) else decide (request ≤ anniv)
      (timely,decide (request < deadline),timely && decide (request < deadline))
    f 730 730 730 731 false = (true,true,true) ∧
    f 730 731 821 822 true = (true,true,true) ∧
    f 730 731 821 822 false = (false,true,false) ∧
    f 730 731 821 821 true = (true,false,false) ∧
    f 730 731 822 825 true = (false,true,false) := by decide

--@ 1693 1697 | 年费按发票收到后三十天计，变更申请说明内容和理由后另开发票，变更必须在付款之后才发。年费未逾期不能证明变更可先发 | 固定.124形式另足且有费，invoice为年费收件日，paid为年费付款，changePaid为变更费付款时点，amend为拟发变更时点。时点可区分同日先后。无权人付款等另排
theorem annualBill :
    let f := fun (invoice paid changePaid amend : Nat) (content grounds : Bool) =>
      (decide (paid ≤ invoice + 30),content && grounds,decide (changePaid < amend))
    f 3 33 25 24 true true = (true,true,false) ∧
    f 3 34 25 26 true true = (false,true,true) ∧
    f 3 33 25 26 true false = (true,false,true) ∧
    f 3 33 25 26 false true = (true,false,true) := by decide

--@ 1694 1692 | 关联企业被动破产也可触发持证人立即书面通知，须列法院和申请日。特定登记路径的最终去向文档在已报破产或拟终止且已收到要求时另需提供 | 限.128(D)适用的持证机构，affiliate按联邦定义独立认定。debtor为持证者本人或控制企业，listed为将许可或持证者列入财产。仅比较事由与记录，不推破产导致自动失证
theorem bankruptcyRecord :
    let f := fun (debtor affiliate listed court date sent ending requested : Bool) =>
      let cause := debtor || affiliate || listed
      (cause,!cause || (sent && court && date),(sent || ending) && requested)
    f false true false true false true false true = (true,false,true) ∧
    f false false true true true false false true = (true,false,false) ∧
    f false false false false false false true true = (false,true,true) ∧
    f true false false true true true false false = (true,true,false) := by decide

--@ 1695 1696 | 提前至少三十日合式申请新证且活动相同，也能进入.133(B)待决延续。若仅把.132(A)续办字样当穷尽，两门对原证存续的差别恰在原期限后、仅有合格同活动新申请且待决 | 限机关未终局处理、证载日末届满、无其他终止或续期，age与lead是自递交起整日数及距证载日天数。renew为续期，newSame仅新申请且授权活动相同，排.132(C)特定继续持有责任。专问本规章两个字面筛选，保留30A章§13
theorem sameActivities (age lead : Nat) (renew newSame proper : Bool) :
    let timely := proper = true ∧ 30 ≤ lead
    let narrow := age ≤ lead ∨ timely ∧ renew = true
    let combined := age ≤ lead ∨ timely ∧ (renew = true ∨ newSame = true)
    ((combined ∧ ¬narrow) ↔ lead < age ∧ 30 ≤ lead ∧ proper = true ∧
       newSame = true ∧ renew = false) ∧
    (narrow → combined) := by
  dsimp
  cases renew <;> cases newSame <;> cases proper <;> simp <;> omega

--@ 1699 | 1997年3月21日的既存联邦证照过渡直接取两日期较早者。若联邦载明日不迟于收到州通知九十日，仅看载明日对任何日的越界检查均无差 | 历史设定。持有人在19970321已具有效合格联邦证，收到州到期通知，两个日期在协议日之后。不论今日资格。只比较晚于届满日这项，不判当天时刻
theorem agreementExpiry (receipt printed : Nat) :
    ((∀ day : Nat, (min printed (receipt + 90) < day ↔ printed < day)) ↔ printed ≤ receipt + 90) ∧
    (∀ day : Nat, (min printed (receipt + 90) < day ∧ day ≤ printed ↔ receipt + 90 < day ∧ day ≤ printed)) := by
  constructor
  · constructor
    · intro h
      have q := h printed
      omega
    · intro h day
      omega
  · intro day
    omega

--@ 1704 31705 | 即便故意使.150(C)程序启动前的补救机会门退出，非紧急§5O令的听证机会门仍在。材料性虚假陈述是可处分理由，非当然吊证 | 限.100普通许可证拟修改、暂停或吊销，未触及特别欠费例外，未有其他公共利益或安全要求，机关已另给法定通知。letter为程序启动前书面指出事实，opportunity为事前证明或实现合规机会，hearing为发令前听证机会
theorem twoOpportunities :
    let f := fun (material willful letter opportunity hearing : Bool) =>
      (material,willful || (letter && opportunity),hearing)
    f true true false false false = (true,true,false) ∧
    f true false true false true = (true,false,true) ∧
    f true false true true true = (true,true,true) ∧
    f false false false true true = (false,false,true) := by decide
--@ 1681 1712 | 州许可与登记任一均可落入.200。诊疗患者及自愿研究者均有列举的限值例外，不能把一人的例外扩为整个持证机构的豁免 | 同一受管案中涉及一人，licensed为.100持证人，registered为主管登记。排其他特别规定及个人例外，两者均无时不推导一般法律效果
theorem perSubject :
    let f := fun (licensed registered patient volunteer : Bool) =>
      let covered := licensed || registered
      (covered,covered && !(patient || volunteer))
    f true false true false = (true,false) ∧
    f false true false true = (true,false) ∧
    f true true false false = (true,true) ∧
    f false false false false = (false,false) := by decide

--@ 1744 | 完成时点先筛除旧案。对已按本条终止许可者，仅有新资料尚不能过追加要求的必要门，还要主管据以认定未符合并可能造成重大威胁 | 限.244列举种类，日期为有效公历日。完成日被认定，无其他程序。只测(B)必要条件，不推足以令追加或主管必令追加
theorem laterFinding :
    let f := fun (finished : Nat) (newInfo unmet threat : Bool) =>
      decide (finished ≥ 20061006) && newInfo && unmet && threat
    f 20061005 true true true = false ∧ f 20061006 true true true = true ∧
    f 20061006 false true true = false ∧ f 20261201 true false true = false ∧
    f 20261201 true true false = false := by decide

--@ 1756 | 同一事项虽已满足列举条款，另有联邦或州或地方对其他性质的规范适用时仍须分别满足。用本章合格代替全过，漏检恰为至少一项另法适用而未履行 | 固定.251情形，排另法自身的豁免与优先适用争议。另法各级只取一项，真值由独立审查给定。跳过错印20.254
theorem separateLaws (fed state localLaw fedOK stateOK localOK : Bool) :
    (!((!fed || fedOK) && (!state || stateOK) && (!localLaw || localOK))) = true ↔
      (fed = true ∧ fedOK = false) ∨ (state = true ∧ stateOK = false) ∨
      (localLaw = true ∧ localOK = false) := by
  cases fed <;> cases state <;> cases localLaw <;> simp [or_assoc]

--@ 1746 1747 1748 | 对两类已提交计划，均须让广泛社区代表参与并把相关意见处理写入计划。备选标准路径还要求其他适格机构受通知，工作人员建议回应收到的意见再由主管考虑批准。条约或成文权利可能受影响的原住民群体另获征询 | 仅已进入程序的.246限制用途计划与.247备选标准计划，两个路径分开。本例均已收到各类意见，受影响主体另核，不把是否属地方政府当作部族权利条件。第一列为覆盖面与书面记录，第二为原住民门，第三为另通知机关，末列仅核备选方案的意见处理
theorem communityAdvice :
    let f := fun (alternative broad recorded treaty statute respond : Bool) =>
      (broad && recorded,treaty || statute,alternative,!alternative || respond)
    f false true false true false false = (false,true,false,true) ∧
    f true true true false true false = (true,true,true,false) ∧
    f true false true false false true = (false,false,true,true) ∧
    f false true true false false false = (true,false,false,true) := by decide

--@ 2025 2028 2035 | 属.800的案件同时受一般章，冲突从严。无通知期满或环保机关最终准予的选址证明不得先出；其他施工许可证和经营者指定文件独立必要。即使指定例外存在，也不能仅据一条例外认定另一处同类文字自动失效 | 限监管范围已独立确认、第三方项目且无.801(C)(I)排除。第一列为董事会认证时间门，并非已经认证。第二列只看.820(C)例外后文件门；第三列为.810(C)和.820按累积从严读，假定选址认证到时即由经营者提供，其他条件足。例外作比较输入，未裁断与上位法关系
theorem designation :
    let f := fun (expired petition approved docs excepted permits : Bool) =>
      let timing := (expired && !petition) || (petition && approved)
      (timing,docs || excepted,timing && docs && permits)
    f false false false true false true = (false,true,false) ∧
    f true true false true false true = (false,true,false) ∧
    f true true true true false true = (true,true,true) ∧
    f true false false false true true = (true,true,false) ∧
    f true false false true false false = (true,true,false) := by decide

--@ 2036 | 对修改的许可草案，评论截止日重设为改稿发出后四十五日。任何人均能在期内交书面意见并由此取得最终决定副本。只按最初草案日会漏掉人但不总漏掉寄送义务 | 恰一修订草案，最初发出至修订未过四十五日。日历序号，机关开放，无其他修改。固定一名另无强制收件人身份的相关人士。request为已另请求最终副本。只问在书面已交且按时这一路，未讨论仅口头者
theorem amendedDraft (first modified sent : Nat) (request : Bool)
    (sequence : first ≤ modified) (joined : modified ≤ first + 45) (afterFirst : first ≤ sent) :
    let old := sent ≤ first + 45
    let new := sent ≤ modified + 45
    (old → new) ∧
    (((new ∨ request = true) ∧ ¬(old ∨ request = true)) ↔
        request = false ∧ first + 45 < sent ∧ sent ≤ modified + 45) ∧
    ((∀ d : Nat, first ≤ d → ((d ≤ first + 45 ∨ request = true) ↔
        (d ≤ modified + 45 ∨ request = true))) ↔
        request = true ∨ modified = first) := by
  dsimp
  refine ⟨by omega, ?_, ?_⟩
  · cases request <;> simp <;> omega
  · constructor
    · intro h
      have x := h (modified + 45) (by omega)
      cases request <;> simp at * <;> omega
    · intro h d hd
      rcases h with h|h
      · simp [h]
      · simp [h]

--@ 2027 2036 2046 2058 31987 32015 | 任一部分坐落的社区直接进入开会门。其他社区最新联邦普查人口至少五分之一在三英里内才属相邻，许可和闭场会议另需行政首长请求。年度报告会议提及受影响及相邻两类，分读可覆盖未到五分之一的受影响社区 | 只就字面分取每类与交集读法对照。报告已经列明且预期显著影响才计affected，会议均由同一主管，受请求者均无权代其他社区提出。首列为许可与闭场共同门，次列年度会议分读，第三列年度交读，末列是分读会议是否尚在六十日内举行的检查
theorem neighboring :
    let f := fun (site affected requested : Bool) (localCount total day : Nat) =>
      let near := !site && decide (total ≤ 5 * localCount)
      let wide := site || (requested && (affected || near))
      (site || (near && requested),wide,site || (requested && affected && near),
       !wide || decide (day ≤ 60))
    f true false false 0 100 60 = (true,true,true,true) ∧
    f false false true 20 100 61 = (true,true,false,false) ∧
    f false true true 19 100 60 = (false,true,false,true) ∧
    f false true true 20 100 61 = (true,true,true,false) ∧
    f false true false 20 100 61 = (false,false,false,true) := by decide

--@ 2037 2038 2041 2043 | 初交普通文件和报告齐全仍不能替代两类董事会证明与法定支持资料。提交时须有前期结果。日后机构结构或资格重大变化各自触发立即通知 | 仅审一般文件门，.822安全分析及其他条款已独立确认。title为州完整所有权证明，take为委员会已准备接受移交及承担后续责任，support含全部提交或实质依赖材料，base为提交时另交法定结果。不判断专业内容。变化发生于明定各阶段
theorem filingAttachments :
    let f := fun (title take support base organization qualifications : Bool) =>
      (title && take && support && base,organization || qualifications)
    f true true true false true false = (false,true) ∧
    f false true true true false true = (false,true) ∧
    f true false true true false false = (false,false) ∧
    f true true false true true true = (false,true) ∧
    f true true true true false true = (true,true) := by decide

--@ 2042 2044 | 已有资金与合理保证另能取得的金额可合计。仅总额够不替代财务标准、账户证明及环境主管先行行动。账户证明事实基础有重大改变要立即告知 | 单一整体项目预算，held与assured是无重复可计资金，同一货币单位。standards为345 CMR 3.12及担保要求合格，certificate为董事会另出账户充足证明。secretary为已对最终环境报告采取行动。只核这些必要门，不推发证
theorem financing :
    let f := fun (held assured costs : Nat) (standards certificate secretary changed : Bool) =>
      let enough := decide (costs ≤ held + assured)
      (enough,enough && standards && certificate && secretary,changed)
    f 50 50 100 true true true false = (true,true,false) ∧
    f 99 0 100 true true true false = (false,false,false) ∧
    f 100 0 100 false true true true = (true,false,true) ∧
    f 0 100 100 true false true false = (true,false,false) ∧
    f 50 51 100 true true false false = (true,false,false) := by decide

--@ 2034 2044 2062 | 设计假设的主动控制期不逾百年，与主管另定的实际控制最低期是不同变量。若误用同一变量，最低期超过百年时不再有同时合格值 | 仅形式对照。法定最低时间由主管在外另核，假设按整年表示。设计假设与实际控制分离，不宣称实际项目存在超过百年的确定值。主管另已核.871各类职责，本例不算任何技术量
theorem controlPeriods (minimum : Nat) :
    (∃ design actual : Nat, design ≤ 100 ∧ minimum ≤ actual) ∧
    ((∃ merged : Nat, merged ≤ 100 ∧ minimum ≤ merged) ↔ minimum ≤ 100) := by
  refine ⟨⟨100,minimum,by decide, Nat.le_refl _⟩,?_⟩
  constructor
  · rintro ⟨m,h,g⟩
    omega
  · intro h
    exact ⟨minimum,h,Nat.le_refl _⟩
--@ 2048 32016 | 代表性资料来自任一路与综合资料由主管联合认定分别编码。即使前者通过，若综合认定、计划批准、财务保障和证照前置条件有一未齐，不能由该析取推出规章门已过 | 仅事前文件审核，不给出项目操作或实体批准结论。program与site分别为法条任一路已有代表性资料的主管认定，joint为监管机关另作的综合认定，非定义为两个单项各自充分，资金与条件已外核
theorem coordinatedFindings :
    let f := fun (program site joint plans finance conditions : Bool) =>
      (program || site,joint && plans && finance && conditions)
    f true false false true true true = (true,false) ∧
    f false true true true true true = (true,true) ∧
    f true true true true false true = (true,false) ∧
    f true true true false true true = (true,false) ∧
    f false true true true true false = (true,false) := by decide

--@ 2049 32015 32017 | 主管下年预算须剔除已按第36节补还的活动，再以对应赤字或盈余调整。按总预算另加同一调整会多计恰好已补还部分，相同恰在该部分为零 | 从发证至移交前，下一财政年度开始前付款。按金额同单位、赞助方已负担的活动仅为第36节环境计划主管部分，不含另付社区款。deficit与surplus为对应预算活动的互斥净数，排既付款重复记入，金额非负
theorem budgetNet (budget paid deficit surplus : Nat) (valid : paid + surplus ≤ budget + deficit) :
    let actual := budget + deficit - (paid + surplus)
    let gross := budget + deficit - surplus
    gross = actual + paid ∧ (gross = actual ↔ paid = 0) ∧ (actual ≤ gross) := by dsimp; omega

--@ 2027 2045 2050 32018 | 收到书面合规通知后三十日内开始与委员会肯定决定后方可开始，存在共同日期恰在委员会不晚于按.803顺延后的第三十日决定。另自认定后七日的通知义务无法使错过的交集复原 | 限假设完整案，运营者书面陈述、董事会材料、检查符合设计与完整合规通知同日已全部到位。日序号自同一原点，ext为仅在法定延期触发后至下一营业日的日数。委员会肯定决定当日可先完成一切手续。单算这两个门，另项通知可在决定当日发；无其他起始限制或豁免
theorem openingWindow (notified decision ext : Nat) (follows : notified ≤ decision) :
    let limit := notified + 30 + ext
    let feasible := fun d => max decision notified ≤ d ∧ d ≤ limit
    ((∃ d : Nat, feasible d) ↔ decision ≤ limit) ∧
    ((∃ d sent : Nat, feasible d ∧ decision ≤ sent ∧ sent ≤ decision + 7 ∧ sent ≤ d) ↔
        decision ≤ limit) ∧
    (notified + 30 < decision → decision ≤ limit → ext > 0) := by
  dsimp
  refine ⟨?_,?_,by omega⟩
  · constructor
    · rintro ⟨_,h,k⟩
      omega
    · intro h
      exact ⟨decision,by omega,h⟩
  · constructor
    · rintro ⟨_,_,⟨h,k⟩,_⟩
      omega
    · intro h
      exact ⟨decision,decision,⟨by omega,h⟩,Nat.le_refl _,by omega,Nat.le_refl _⟩

--@ 2027 2050 32018 | 3月16日主管签发并送达，4月15日为第三十日。4月16日才作合同肯定认定，即使当日发通知且早于4月23日七日期限，仍晚于前门。4月15日认定同日完成则两门可同时满足 | 2026年，均为营业日且无紧急状态。按通知指主管书面通知读，同日可排序。仅比较到期日与认定日，未声称实务必发生空档、不据此准许提前行为
theorem aprilDates :
    let endDay := 20260415
    let f := fun (vote sent acted : Nat) =>
      (decide (vote ≤ acted),decide (acted ≤ endDay),decide (vote ≤ sent ∧ sent ≤ vote + 7))
    f 20260416 20260416 20260416 = (true,false,true) ∧
    f 20260416 20260423 20260415 = (false,true,true) ∧
    f 20260415 20260415 20260415 = (true,true,true) ∧
    f 20260415 20260423 20260415 = (true,true,false) := by decide

--@ 2056 | 覆盖终结费用的担保原则上自动续展。阻断自动续展须在九十日前通知三方，取消通知还启动三十日补替要求，恰九十日提前、第三十日补时仍余六十天 | 通知取消与不续意向同一日送达，lead为该日到续期的日数，elapsed为实际补替间隔，无假期顺延。只计算担保文书期限，非财务适格或已解除责任
theorem surety :
    let f := fun (department board operator : Bool) (lead elapsed : Nat) =>
      let exceptionMet := department && board && operator && decide (lead ≥ 90)
      (exceptionMet,exceptionMet && decide (elapsed ≤ 30),lead - elapsed)
    f true true true 90 30 = (true,true,60) ∧
    f true true true 90 31 = (true,false,59) ∧
    f true true true 89 30 = (false,false,59) ∧
    f true false true 90 30 = (false,false,60) ∧
    f true true false 90 30 = (false,false,60) := by decide

--@ 2057 2058 32023 | 提前一年只交续期申请可过.851首句分支，却不完成法定同时送主管及委员会的计划门。闭场计划公开后四十五日内任何利害关系人的书面意见要受理；接受前对会议和书面意见均须审阅 | 固定原定闭场日尚未变更，法条的交计划义务仍适用。renew与close是提前至少一年提交对应申请，送交计划的两布尔亦含该期限。会议评论合法、书面评论在期限内，末列仅二者均被评价。不从计划提交直接推出准许闭场
theorem closurePackets :
    let f := fun (renew close dep board : Bool) (day : Nat) (oral written : Bool) =>
      (renew || close,dep && board,decide (day ≤ 45),oral && written)
    f true false false false 45 true true = (true,false,true,true) ∧
    f false true true false 44 true false = (true,false,true,false) ∧
    f false true true true 45 false true = (true,true,true,false) ∧
    f true false true true 46 true true = (true,true,false,true) := by decide

--@ 2059 2060 2061 32024 32026 | 已完工后的观察期间至少五年，计划可另延；五年到期仍未移交不使经营者责任消失。一般申请条件、董事会接收与卫生主管审查分列，移交记录和给听证机会非同一条件 | 已完成关闭且§46实施起点不晚于此日，输入按已足整年，plan为批准观察期，另足董事会契约、计划、账户、主管绩效和其他法定标准。transferred仅在实际完成后为真。末列仅受理申请后的同意条件，不将五年视为自动移交日
theorem postClosure :
    let f := fun (years plan : Nat) (records vote notified opportunity transferred : Bool) =>
      let time := decide (years ≥ max 5 plan)
      (!time || !transferred,time,time && records && vote && notified && opportunity)
    f 4 5 true false true true false = (true,false,false) ∧
    f 5 6 true false true true false = (true,false,false) ∧
    f 5 5 false true true true false = (true,true,false) ∧
    f 6 6 true true true false false = (true,true,false) ∧
    f 6 6 true true true true true = (false,true,true) := by decide

--@ 2063 2065 | 至首季末向卫生厅提交上年报告可用原年度财务报告或经认证报表；主管另要求的详细报告及其应向委员会和每一所在地卫生机关提交的年度摘要不被替代 | 固定2026年首季末，另件要求已发且属独立内容，无延期，其他附件完整。两个所在地均应收到摘要，位次为年度合规、另件合规、摘要齐送
theorem inspectionYear :
    let f := fun (date : Nat) (report certified extra board one two : Bool) =>
      (decide (date ≤ 20260331) && (report || certified),extra,board && one && two)
    f 20260331 true false false true true true = (true,false,true) ∧
    f 20260401 false true true true true true = (false,true,true) ∧
    f 20260331 false true true true true false = (true,true,false) ∧
    f 20260330 false false true true true true = (false,true,true) := by decide

--@ 2064 2065 2066 | 对主管认为必要的检查自行履行或容许主管履行均可过.881选择门；不替代对已证明身份且独立符合准入措施的专员提供检查机会。程序豁免须五项合具，仍属裁量 | 仅审行政义务。查验在合理时间且专员合格。输入假定五项为绩效、保护、严格适用损害公益、替代程序及权利保障、无上位法禁止。未实际批准任何豁免，所列检查事项彼此独立
theorem inspectionChoices :
    let f := fun (self permit inspect objectives safe interest substitute lawful : Bool) =>
      (self || permit,inspect,objectives && safe && interest && substitute && lawful)
    f true false false true true true true true = (true,false,true) ∧
    f false true true true true false true true = (true,true,false) ∧
    f false false true true true true false true = (false,true,false) ∧
    f true true true true true true true false = (true,true,false) ∧
    f true false true false true true true true = (true,true,false) ∧
    f false true true true false true true true = (true,true,false) := by decide

--@ 2051 2068 2070 2072 2073 | 普通受管产生者包括符合定义的经纪人。正好一百且需处置走详细计划，低于门槛仍有声明。计划须经最高负责人或代表批准并承诺日程，另行索取的主管批准证明不能由内部批准替代 | 固定经纪人，非豁免产生者须向持证接收设施提交材料，负例为许可豁免或不产生，均非另列用户或持证人，单位为全年已核准统计的立方英尺，均需处置。声明及计划其他行政内容齐，责任指定另足。第四列为对外出具主管证据的独立条件。负例无接收请求，末列仅记录有无证据
theorem planProof :
    let f := fun (exempt produces : Bool) (amount : Nat) (chief delegate schedule certificate : Bool) =>
      let subject := produces && !exempt
      let detailed := subject && decide (100 ≤ amount)
      (subject,detailed,!detailed || ((chief || delegate) && schedule),certificate)
    f false true 99 false false false true = (true,false,true,true) ∧
    f false true 100 false true true false = (true,true,true,false) ∧
    f false true 101 false false true true = (true,true,false,true) ∧
    f false true 100 true false false false = (true,true,false,false) ∧
    f true true 100 true true true false = (false,false,true,false) ∧
    f false false 100 false false false false = (false,false,true,false) := by decide
--@ 1853 1857 | 2006年10月6日起不相合的旧证条件依.500，但该日已有的对应豁免继续。未受影响条件一般持续到续期或变更，引用被删规则的条件却要看续期或变更是否真正删改 | 仅历史既有许可证。三个类别分别独立，existing为当日已获相应豁免，仅作用于第一类。普通变更没有当然产生新条件。后两列仅为旧条件按(C)、(E)的延续，其他章另须遵行，无新豁免
theorem licenseTransition :
    let f := fun (date : Nat) (existing renewed altered : Bool) =>
      let live := decide (date ≥ 20061006)
      (live && !existing,live && existing,live && !renewed,live && !(renewed && altered))
    f 20061005 true false false = (false,false,false,false) ∧
    f 20061006 true false false = (false,true,true,true) ∧
    f 20061006 false false false = (true,false,true,true) ∧
    f 20071006 false true false = (true,false,false,true) ∧
    f 20071006 false true true = (true,false,false,false) := by decide

--@ 1856 | 联邦保护政策覆盖与州特别变更审批是两个监督入口，两路均须事先知情同意和伦理委员会事先批准。少其一时补足入口仍不够 | 仅研究参与者的权利保护，不对任何项目或技术作判断。federal指已采用联邦政策的机关依法开展、资助、支持或监管，amended为另已收到正式批准。其他州、联邦及证照要求仍独立有效
theorem subjectSafeguards (federal amended consent review : Bool) :
    let consentGate := (federal || amended) && consent && review
    (consentGate = true → consent = true ∧ review = true) ∧
    (consentGate ≠ (consent && review) ↔ consent = true ∧ review = true ∧ federal = false ∧ amended = false) ∧
    (federal = true → consentGate = (consent && review)) := by
  cases federal <;> cases amended <;> cases consent <;> cases review <;> decide

--@ 1859 1863 1865 | 管理层须在递交前书面批准，申请本身另需管理签名。费用及一般条件满足后仍核这两门。流动服务要求附加保证；普通许可不因缺少该项失效 | 仅普通新证及流动申请的本组手续。主管已另核.100、.511(A)(4)及其他附件，无特定豁免。extra为.511(B)(2)的完整保证，判断仅限所选子条件
theorem medicalFiling :
    let f := fun (pre signed fee mobile extra : Bool) =>
      let core := pre && signed && fee
      (core,core && (!mobile || extra))
    f false true true false true = (false,false) ∧
    f true false true true true = (false,false) ∧
    f true true false false true = (false,false) ∧
    f true true true true false = (true,false) ∧
    f true true true false false = (true,true) := by decide

--@ 1860 1861 1862 | A类广泛范围证在所列使用者更名时有通知豁免，主管人员更名仍须三十日内来函。持证人邮寄地址变化同样不免，若连执照使用地址也改还须另事先取得变更 | 人员均是单一职务且真实变更，user及officer分别为列举使用者及主管。useAddress为许可证内受辖地址，不把单改邮寄地址当作使用地点变动。假定无其他豁免，末列为信件在期内或本款无触发
theorem addressAndName :
    let f := fun (broad user officer postal useAddress : Bool) (days : Nat) =>
      let letter := (user && !broad) || officer || postal
      (letter,useAddress,!letter || decide (days ≤ 30))
    f true true false false false 31 = (false,false,true) ∧
    f false true false false false 31 = (true,false,false) ∧
    f true false true false false 31 = (true,false,false) ∧
    f true false false true false 30 = (true,false,true) ∧
    f true false false true true 31 = (true,true,false) := by decide

--@ 1855 1865 1866 1933 | 程序变更不需另改证时，内部负责人、管理层和适用时的委员会都须同意，先告知受影响者，五年档案须保留前后文本、日期和管理签名，电子档另要可完整准确再现 | 已确认变更合法、不触发.508。管理同意为书面，committee指本案要求且已获同意，needed为适用，空缺不作豁免。档案是另一已实际作出的变更，电子保存有防损保护；完整年数无边界时刻争议
theorem changeHistory :
    let f := fun (officer management needed committee instructed both dateSigned reproducible : Bool) (age : Nat) =>
      (officer && management && (!needed || committee) && instructed,
       decide (age ≥ 5) || (both && dateSigned && reproducible))
    f true true false false true true true false 4 = (true,false) ∧
    f true true true false true false true true 5 = (false,true) ∧
    f true false true true true false true true 4 = (false,false) ∧
    f true true true true false true true true 4 = (false,true) ∧
    f true true true true true true false true 4 = (true,false) := by decide

--@ 1620 1864 | 专项豁免有另符公共利益的明文条件，不能以一般授权且无不当危险替代。利益条件满足也不使主管裁量转为必须准予 | 仅.500程序要求的利害关系人已正式申请；固定两条法律授权均足。safe为一般无不当危险，special为.513所列全部无危害已另核。逐条门不意味着两组豁免彼此替代
theorem publicInterest (safe special interest : Bool) :
    let criteria := special && interest
    (safe = true ∧ criteria = false ↔ safe = true ∧ (special = false ∨ interest = false)) ∧
    (special = true → criteria = interest) := by
  cases safe <;> cases special <;> cases interest <;> decide

--@ 1869 | 访问人员在同一年总天数有上限，机构场合另要委员会事前书面同意。即使满足免提交变更的手续，记录也要从最后一次访问起保留三年 | 仅行政审核。已另具足指定文书和权限，机构和管理层同意均为访问前，两个不重叠期间在同一年，age为最后访次后已满整年
theorem guestDates :
    let f := fun (a b age : Nat) (institution manager panel : Bool) =>
      (decide (a + b ≤ 60) && manager && (!institution || panel),decide (age < 3))
    f 30 30 2 true true true = (true,true) ∧
    f 30 31 3 true true true = (false,false) ∧
    f 30 30 3 true true false = (false,false) ∧
    f 30 30 2 false true false = (true,true) ∧
    f 30 30 2 false false true = (false,true) := by decide

--@ 1876 1877 | 2019年1月14日前含当日已有具名资格的一般过渡门，不能替代尚须核验的近期性门。仅在.529独立适用时，超过七年还需相关继续教育与经验两者 | 固定.528(A)(1)列举的原药师职务，无新增用途及其他祖父条款；第二列仅对依法仍须判.529者独立审查，不将豁免者重新课以原培训。recent为已确定落入七年，避边界日
theorem credentialDate :
    let f := fun (date : Nat) (recent education experience : Bool) =>
      (decide (date ≤ 20190114),recent || (education && experience))
    f 20190114 false true false = (true,false) ∧
    f 20190115 false true true = (false,true) ∧
    f 20190115 false false true = (false,false) ∧
    f 20190113 true false false = (true,true) := by decide

--@ 1933 1935 | 同一医疗事件内部三年记录须有人名及已有号码，报机关的书面报告不得含患者姓名或其他可识别信息。若强迫两个文本逐字相同则不可满足，区分对象后可同时满足 | 固定.594(A)已触发、已分配识别号码，患者并非开单医生、转诊医师或持照人。只核姓名、号码及间接辨认门，其他依法应报项目不使患者被识别，保存期未满。另需给不同的转诊医师内部件副本，不是去名机关件。相同副本只是假想错误
theorem distinctAudience :
    let archive := fun (name idNumber : Bool) => name && idNumber
    let publicBody := fun (name idNumber indirect : Bool) => !(name || idNumber || indirect)
    (¬ ∃ name number indirect : Bool, archive name number = true ∧ publicBody name number indirect = true) ∧
    (archive true true = true ∧ publicBody false false false = true) ∧
    (∀ name number indirect : Bool,
      publicBody name number indirect = true ↔ name = false ∧ number = false ∧ indirect = false) := by decide

--@ 1935 | 同一医疗事件对主管的电话按下个日历日，患者通知按发现后二十四小时，不能互代。转诊医师本人承诺代告或认定告知有害是两个独立例外。转诊医师为另一人时，十五日内还需另交副本 | 固定某日凌晨一点发现，下个日历日截止前尚余四十七小时，按已过整小时且零分判定，医生已先获通知并咨询，医患均可联络，无其他迟延，未使用亲属代收。第二列只判患者本人即时通知这一款，天数分别自发现起
theorem patientClocks :
    let f := fun (hours reportDay copyDay : Nat) (personally harmful : Bool) =>
      (decide (hours < 47),personally || harmful || decide (hours ≤ 24),
       decide (reportDay ≤ 15),decide (copyDay ≤ 15))
    f 25 15 16 false false = (true,false,true,false) ∧
    f 25 16 15 true false = (true,true,false,true) ∧
    f 47 15 15 false true = (false,true,true,true) ∧
    f 24 15 15 false false = (true,true,true,true) := by decide

--@ 1937 1938 1942 | 本项人员资格门涵盖两类定义事项及仅维护者。已经受训未展示胜任仍不满足，达到两项也不替代独立一般义务 | 仅人员档案。前两列布尔为.602定义两用途，被审者只承担维护职责，training与shown均就全套适用内容。other为独立适用的一般门。三项分别为范围、本款缺失、合并结果
theorem competence :
    let f := fun (first second training shown other : Bool) =>
      let covered := first || second
      let miss := covered && !(training && shown)
      (covered,miss,!miss && other)
    f true false true false true = (true,true,false) ∧
    f false true false true true = (true,true,false) ∧
    f true true true true false = (true,false,false) ∧
    f false false false false true = (false,false,true) ∧
    f false true true true true = (true,false,true) := by decide

--@ 1944 1946 1947 1948 | 合式申请采用双份并可由授权人签名。新项目开工有申请和缴费两项在先，主管未发证时风险由申请人承担；一般许可门、专项审查和独立分区许可仍各自约束 | 限已由主管确认为.621(B)覆盖且无(C)排除和费用豁免的假想卷宗。filed为已交申请，形式不合未必等同未交，故第三列只问.635两个提交事件。general为.100其他条件、specific为本节其他条件、localRule为适用地方规则。末列为证前阶段，不推实际有权开工
theorem concurrentReview :
    let f := fun (filed two principal agent paid general specific localRule issued : Bool) =>
      let form := filed && two && (principal || agent) && paid
      (form,form && general && specific,filed && paid,localRule,!issued)
    f true true false true true true true false false = (true,true,true,false,true) ∧
    f true true true false false true true true false = (false,false,false,true,true) ∧
    f true false true true true true true true false = (false,false,true,true,true) ∧
    f true true true false true false true true false = (true,false,true,true,true) ∧
    f true true true false true true false true false = (true,false,true,true,true) ∧
    f true true true false true true true true true = (true,true,true,true,false) := by decide

--@ 1946 1950 | 以一件申请请求多项，主管仍可要求分证。已递交未发证时可索补充陈述；发证后届满前应要求须给书面陈述。两项分证时不可只沿用同一届满期 | 限主管确已分发两证，申请时可补件，发证同一日到期先后，期限按有序时点计。分别针对两证已请求，.639不据以否认其他索件权力。第一列只算.631(B)可要求，后二列算已发证后各自的.639条件
theorem twoClocks :
    let f := fun (time : Nat) =>
      (decide (0 < time ∧ time < 15),decide (15 ≤ time ∧ time < 120),
       decide (15 ≤ time ∧ time < 160))
    f 14 = (true,false,false) ∧ f 16 = (false,true,true) ∧
    f 121 = (false,false,true) ∧ f 161 = (false,false,false) := by decide

--@ 1944 1949 | 本来被排除的医疗事项与专门许可替代提案不是同一类。对另一已属.637的替代提案，理由充分和对工人及公众保护的两项论证三者缺一均不落入明文批准句 | 只审三类已分别定性的卷宗。medical为.621(C)本身排除事项，special为与之互斥的特定申请或变更。其余为普通.621覆盖卷宗。末列仅算足以触发批准句，不推反面禁止
theorem proposal :
    let f := fun (medical special why staff publicInterest : Bool) =>
      (!medical,!medical && special,!medical && special && why && staff && publicInterest)
    f true false true true true = (false,false,false) ∧
    f false false true true true = (true,false,false) ∧
    f false true false true true = (true,true,false) ∧
    f false true true false true = (true,true,false) ∧
    f false true true true false = (true,true,false) ∧
    f false true true true true = (true,true,true) := by decide


--@ 1945 1962 | 年度复核和个人评估都可分别选一年间隔或每年同期前后一个月。相隔十三个月在每年一次且偏离一个月时仍能走第二路，与只取固定十二个月不同 | 限各一名员工、两项均适用、按整数周年月同一日，均只看两次相邻年度活动。首期上一年五月，第二期下一年四到七月，未涉及月底和跨年边缘。±一个月按含边界。一般算式只证筛选器差值
theorem annualOptions :
    let valid := fun (months : Nat) => decide (months ≤ 12 ∨ (11 ≤ months ∧ months ≤ 13))
    (valid 13 && valid 12) = true ∧
    (valid 11 && valid 14) = false ∧
    (valid 13 && valid 13) = true ∧
    (∀ a b : Nat, ((valid a && valid b) = true ∧ ¬ (a ≤ 12 ∧ b ≤ 12)) ↔
      a ≤ 13 ∧ b ≤ 13 ∧ (a = 13 ∨ b = 13)) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  intro a b
  simp
  omega

--@ 1702 1973 | 已同时落入两条报告义务的事件，书面跟进按初报起算三十日时，次日初报可与发现日算法相差一日。另法报告可替代还要内容和发给对象均全且无个人姓名 | 事件与发现同一时刻，首报按二十四小时，不涉及.142(A)。限.142(B)及.693(A)已独立满足且.693(B)按.142(C)(2)起算的读法。均历日、机关开放、首报日内或次日且足其他手续。phone为相隔小时，callDay为日差，written为自发现的日差，末列只看内容及分送
theorem followupReport :
    let f := fun (phone callDay written : Nat) (full named sent : Bool) =>
      (decide (phone ≤ 24),decide (written ≤ callDay + 30),
       decide (written ≤ 30),full && !named && sent)
    f 24 1 31 true false true = (true,true,false,true) ∧
    f 20 1 30 true true true = (true,true,true,false) ∧
    f 2 0 31 true false false = (true,false,false,false) ∧
    f 3 0 30 false false true = (true,true,true,false) := by decide


--@ 2075 2076 2099 2100 | 在定义上的基地与临时工作点均备查程序。基地须有合适证件，临时点按互认入州才另触发本款的副本要求。互认时仅基地存证不可替代临时点副本 | 仅限.901(B)州受管案，已判无两种排除，两个地点互异。base为合定义的基地，temp为合定义的临时点，credential含等效文件。其他证件要求及一般义务独立。未用.952(I)和.953(B)疑似错引
theorem roleFiles :
    let f := fun (base temp reciprocal baseRules tempRules credential copy : Bool) =>
      (!base || (baseRules && credential), !temp || (tempRules && (!reciprocal || copy)))
    f true true false true true true false = (true,true) ∧
    f true true true true true true false = (true,false) ∧
    f true true true true true false true = (false,true) ∧
    f true false false false true true false = (false,true) ∧
    f false true false true false false false = (true,false) := by decide

--@ 2082 2099 | 正文写半年而备查清单写季度。两份半年记录与四份季度记录的备查门可同时满足。只保留第二、四季度的完整档案能过前者不过后者。两读的判定不同恰在半年件俱齐且两个额外季度至少缺一 | 同一年度过后，即在三年期限内查档。假设半年末各一份均已形成，季末文书内容足且同一期一份可两用，四项为合格记录可否备查。窄读仅承接.916实际要求的半年件，宽读另要求季度件；不裁定频率、不得理解为免除已有记录的保存
theorem recordScope :
    let half := fun (_a b _c d : Bool) => b && d
    let every := fun (a b c d : Bool) => a && b && c && d
    (half true true true true && every true true true true) = true ∧
    half false true false true = true ∧ every false true false true = false ∧
    (∀ a b c d : Bool, half a b c d ≠ every a b c d ↔
      b = true ∧ d = true ∧ (a = false ∨ c = false)) := by decide

--@ 2082 2083 2099 | 一份合并文档可以容纳盘存和另一检查，仍不当然覆盖独立使用记录。两项各在三年保留期时，漏填盘存人名或使用记录中应列的助手身份各自导致该项备查不足 | 同一基地，二者都已触发，有助手在场。合并文档假设其他项目完备，材料分类无附加项，不计额外季度，也不将.952错引移作本款。age是各件法定起算后的已满年数。期满只解除所问最低期限
theorem archivePair :
    let f := fun (ageA ageB : Nat) (combined named separate aide : Bool) =>
      (decide (ageA ≥ 3) || (combined && named),decide (ageB ≥ 3) || (separate && aide))
    f 1 1 true false true true = (false,true) ∧
    f 1 1 true true true false = (true,false) ∧
    f 1 1 true true false true = (true,false) ∧
    f 4 2 false false true true = (true,true) ∧
    f 2 4 true true false false = (true,true) := by decide

--@ 2077 2094 2099 | 负责人年度内部检查档案从每次检查算三年；负责人和助手的训练复核档案从结束雇用算三年，后者还是基地备查项目。离职晚于检查时过检查档案期限仍可能缺复核记录 | 固定两人同日离职，均整个日历年在职。个人培训档案合计审查，均已完成复核。离职后复查日按已过整年、各周年在相同月日例示。已交年度检查计划和申请资料。排其他长期保存要求
theorem separationClocks (gap passed : Nat) :
    (3 ≤ gap + passed ∧ passed < 3) ↔
      (passed = 0 ∧ 3 ≤ gap) ∨ (passed = 1 ∧ 2 ≤ gap) ∨
      (passed = 2 ∧ 1 ≤ gap) := by omega

--@ 2097 | 另项调查记录即使尚在三年期且载明日期和人员，缺具体地点或所用工具的识别仍有遗漏 | 仅取.941末段对所称调查记录的形式门。调查已由主管另作确认，未据该段误引的.951(A)至(E)反推任何一项适用。按完成后整年判断最低期限，不涉技术
theorem recordFields :
    let f := fun (age : Nat) (date person place item : Bool) =>
      decide (age < 3) && !(date && person && place && item)
    f 2 true true false true = true ∧ f 2 true true true false = true ∧
    f 1 true true true true = false ∧ f 4 false false false false = false := by decide


--@ 2016 2017 2018 2022 | 主管的事前批准、书面制度和持续遵循分别必要。计划的建立执行工作可委派，责任仍随持证人。承担直接职责者不能自审，主管该领域的管理层却须复核结果 | 限依法须审批且无特别例外的计划。已按时建立，已交齐说明，审计依书面程序完成并记录。managed只指负责该领域管理者复核，不要求其亲自审计。第四项在无委派时也照查独立性
theorem auditSeparation :
    let f := fun (approved written followed delegated direct trained managed : Bool) =>
      (approved && written && followed,delegated,true,!direct && trained && managed)
    f true true true true true true true = (true,true,true,false) ∧
    f true true true true false true true = (true,true,true,true) ∧
    f true true false false false true true = (false,false,true,true) ∧
    f false true true false false true false = (false,false,true,false) ∧
    f true false true true false false true = (false,true,true,false) := by decide

--@ 2019 2021 | 有减损的变更须先交理由与持续满足要求的依据并获准。单纯改正拼写不属减损，免个别事前审批仍每二十四个月提交并留档 | 已有主管批准计划。仅两种已定性变更，时间点恰在非减损的二十四个月提交窗口结束。材料须按.013提交。第三列只问是否留存对应变更，均在最低保留期内，无其他修改
theorem changeFiling :
    let f := fun (typo description approved cycle recorded : Bool) =>
      (typo || (description && approved), !typo || cycle,recorded)
    f true false false false true = (true,false,true) ∧
    f true false false true false = (true,true,false) ∧
    f false true false true true = (false,true,true) ∧
    f false false true false true = (false,true,true) ∧
    f false true true false true = (true,true,true) := by decide

--@ 2021 | 通常计划档案从末次活动计，已替换文件从替换时计，均三年。把两类统一成活动日计算，混用导致差别恰在两项届满之间 | 仅有两件分立档案，年数为相同月日的完整周年序号。已替换件不再是现行通常件。只比较两项最低期限，不裁其他档案义务
theorem superseded (lastUse revision today : Nat) :
    ((today < lastUse + 3) ↔ (today < revision + 3)) ↔
      today < min lastUse revision + 3 ∨ max lastUse revision + 3 ≤ today := by omega

--@ 2020 2022 | 即使已迅速识别和纠正缺失，重大项还要确定原因、防再发、记录及报管理层。审计显示确需复查时，完成前述步骤亦不代替复查 | 限查明缺失的已完成审计。已独立合乎报告结果和管理复核。paper含原因、识别及纠正记录齐备并报相应层级。indicated专指已认定需重审
theorem findingReview :
    let f := fun (prompt major cause prevention paper indicated repeatAudit : Bool) =>
      (prompt && (!major || (cause && prevention && paper)),!indicated || repeatAudit)
    f true false false false false true false = (true,false) ∧
    f true true false true true false false = (false,true) ∧
    f true true true true true true false = (true,false) ∧
    f true true true false true true true = (false,true) ∧
    f true true true true false true true = (false,true) ∧
    f false false true true true false false = (false,true) := by decide

--@ 1700 | 标题的1997年日期和正文2006年拟制节点分开。以十月六日次日起数整九十日，末日一月四日，比所列一月六日早两天。一月五日才提交即使合式也不在此读法的续效窗 | 历史反事实，固定两个日期均符合持有人事实及其他门槛。第九十日按排除起日的历日读法，另算错误地将载明期限当递交末日的模型。在两届满日后申请尚未决定时只比较该句；不主张真实效力、假日规则或上位法优先结论
theorem oldWindow :
    let jan := fun (day : Nat) => 25 + 30 + 31 + day
    let ext := fun (d : Nat) (proper pending : Bool) =>
      (proper && pending && decide (jan d ≤ 90), proper && pending && decide (d ≤ 6))
    jan 4 = 90 ∧ jan 6 = 92 ∧ ext 5 true true = (false,true) ∧
    ext 4 true true = (true,true) ∧ ext 4 false true = (false,false) ∧
    ext 5 true false = (false,false) := by decide

--@ 1647 1705 1826 | 工业互认的许可及登记分别核对，三日和十工作日不可混同。许可一年一百八十日上限和经主管实际豁免后续通知相互独立；后者不能替代另一路的登记通知 | 同一受.390主体，两类事项同时独立适用.190(A)(1)和.033，非(A)(2)及其他特别类。非指定地点限制，主管已收首次通知，两类通知可分别在不同日期发出，无提前许可，其他书面事项、费用与手续合格。elapsed及next为本历年不重叠日数；两个提前期间分别用日历日、工作日
theorem reciprocity :
    let f := fun (elapsed next lead work : Nat) (waived : Bool) =>
      (decide (elapsed + next ≤ 180) && (waived || decide (3 ≤ lead)),decide (10 ≤ work))
    f 175 5 3 2 false = (true,false) ∧
    f 175 6 4 10 true = (false,true) ∧
    f 177 3 2 10 false = (false,true) ∧
    f 177 3 2 10 true = (true,true) ∧
    f 177 3 1 9 true = (true,false) := by decide

--@ 1758 | 一般记录的两种法定单位可择一，专门清单至少有国际单位，可兼列另一种。仅写另一种时两者不同。两类还须分别标清各量性质 | 只审归档格式，不作任何具体量换算。.256清单已独立确认适用。label为标明单位，distinct为不同量清楚区分，均以同时适用的一般要求读
theorem distinction :
    let f := fun (si special label distinct : Bool) =>
      ((si || special) && label && distinct,si && label && distinct)
    f false true true true = (true,false) ∧
    f true true true true = (true,true) ∧
    f true false true false = (false,false) ∧
    f true true false true = (false,false) ∧
    (∀ a b c d : Bool, (f a b c d).1 ≠ (f a b c d).2 ↔
      a = false ∧ b = true ∧ c = true ∧ d = true) := by decide

--@ 1843 1845 1869 | 访问人员分别受两种机构的书面同意和年度六十天门。仅在第一种场合先核执照与监督者条件。即使同一天最后访问，两类记录最低期限分别为五年和三年 | 两套独立项目，同为机构，同人已分别取得.433(C)(1)(2)及.520所需资格并在本年各访问同样天数，.431(B)执照条件单独作比较。已取得书面管理许可，委员会同意各自独立。年数为各自最后一次访问以后已满周年。只判两个选定门和最低留存期
theorem visitingFiles :
    let f := fun (practitioner boardA boardB : Bool) (days age : Nat) =>
      (practitioner && boardA && decide (days ≤ 60),boardB && decide (days ≤ 60),
       decide (age < 5),decide (age < 3))
    f true true true 60 4 = (true,true,true,false) ∧
    f true true false 60 2 = (true,false,true,true) ∧
    f true false true 61 6 = (false,false,false,false) ∧
    f false true true 30 3 = (false,true,true,false) := by decide


--@ 1854 1887 1933 | 客户地址定义兼及适格临时点，不能只查固定持证楼址。另在两个固定地点分别给服务，两份授权信期限各从末次服务算三年。以首次服务一并起算会提前结束 | 前两个输入为.502地址的两路认定，临时点只判定义，不直接代换(A)(1)的用语。信件例中两个客户已持证，分别有管理层签字、分权及所需程序，两者同一服务商。首次服务均为2021年，末次为2022和2024年，同一周年日后比较最低期限
theorem clientFiles :
    let f := fun (building temporary : Bool) (year : Nat) =>
      (building || temporary,decide (year < 2022 + 3),decide (year < 2024 + 3),
       decide (year < 2021 + 3))
    f false true 2024 = (true,true,true,false) ∧
    f true false 2025 = (true,false,true,false) ∧
    f false false 2026 = (false,false,true,false) ∧
    f true false 2027 = (true,false,false,false) := by decide

--@ 1887 | 证上已列保存地址且该处缺必要授权人员时，另在证载流动单元存件并报日程不补足。没有证载保存地址时第二路还要同时报告两项日程 | 两处均在管辖区，固定点若用则为指定唯一处且本例指定点与证载同一。unit为证载单元，地址与位置日程均为现行版本
theorem fileVenue :
    let f := fun (listed staffed unit address schedule : Bool) =>
      (listed && staffed) || (!listed && unit && address && schedule)
    f true false true true true = false ∧ f true true false false false = true ∧
    f false false true true true = true ∧ f false false true true false = false ∧
    f false false true false true = false ∧ f false false false true true = false := by decide

--@ 1858 1868 | 第一路监督资格须在证照未明禁的范围。持证人确实允许受监督事项时，培训和独立的守规要求仍分别须满足，持证人不因交由授权人监督而免责 | 只问.506(B)(1)与.519(A)(D)的人员管理问题。机构已许可，个人无独立许可，排给患者或研究对象实施的附加项。supervised为主管已认定的授权监督关系。第三列为本款对实际上准许事项的责任，不表示其他情形免责
theorem supervisionDuties :
    let f := fun (barred supervised allowed taught required : Bool) =>
      (!barred && supervised,!(allowed && supervised) || (taught && required),
       allowed && supervised)
    f true true false true true = (false,true,false) ∧
    f false true true false true = (true,false,true) ∧
    f false true true true false = (true,false,true) ∧
    f false true true true true = (true,true,true) ∧
    f false false false true true = (false,true,false) := by decide

--@ 1934 | 两类记录分别要求操作人姓名或签名，都还需审阅人签名。满足姓名不能替代后类签名。另项完整检查记录随使用期，已满三年也未必可以结束最低留存 | 限.592(H)(2)(e)、(J)(2)(e)及(L)(1)分立记录。第一类身份栏适用，第二类签名非姓名印字，三个项目其他栏位都齐，前两件均在三年内，第三件按已满四年举例
theorem signatureKind :
    let f := fun (printed signed reviewed inUse : Bool) =>
      (printed && reviewed,signed && reviewed,inUse)
    f true false true true = (true,false,true) ∧
    f true true false true = (false,false,true) ∧
    f true true true false = (true,true,false) ∧
    f true true true true = (true,true,true) := by decide

--@ 2014 2021 | 同一批档案有三个时钟，普通件看发出日，质量证明件看对象寿命终点，另外的计划件看末次活动日。即使普通件已届三年，合理通知后应供查的其余件可能仍有两件 | 限依法独立建立的三类行政档案，非.775(C)例外。质证材料完整，计划件未替换，其他保存要求另核。假设相同月日发出，末次活动晚两年且对象寿命晚四年。例示四周年及之后已获合理通知时所问最低义务
theorem fileInspection :
    let f := fun (age : Nat) =>
      (decide (age < 3),decide (age < 4 + 3),decide (age < 2 + 3))
    f 4 = (false,true,true) ∧ f 5 = (false,true,false) ∧
    f 7 = (false,false,false) ∧
    (∀ k : Nat, f k = (false,true,true) ↔ k = 3 ∨ k = 4) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  intro k
  simp
  omega


--@ 1624 1625 | 合理时点现场检查、已合理通知的档案查阅与主管认定适当的测试请求并列。机构遵指示自行完成或让主管完成可以二选一，不替代档案查阅，也不等同开放一般检查 | 仅行政审查，检查和具体请求均已依法提出并属合理，未有其他豁免。两条首项的机关行为及目标独立，不涉实施方式
theorem inspectionDoors :
    let f := fun (site records self agency : Bool) =>
      (site && records,self || agency,site && records && (self || agency))
    f true false true false = (false,true,false) ∧
    f true true false true = (true,true,true) ∧
    f true true false false = (true,false,false) ∧
    f false true false true = (false,true,false) ∧
    f true true true false = (true,true,true) := by decide

--@ 1715 1759 1995 | 明文年度复查须按不超过十二个月且同时审内容与实施，审查记录保留三年。.760的拟定及通知用建议语气，若误作前述强制审查条件会加入独立筛选 | 固定是受管用户也是注册人，计划已制定、成文、实施且适当，.760建议已适宜且存在相关机关。分开建议是否遵循与强制是否满足，排另据有强制力的规则。age为旧审查记录已满年数，非本次复查间隔
theorem reviewAndAdvice :
    let f := fun (months age : Nat) (content execution archive plan sent : Bool) =>
      let base := decide (months ≤ 12) && content && execution && (decide (age ≥ 3) || archive)
      (base,plan && sent,base && plan && sent)
    f 12 2 true true true true false = (true,false,false) ∧
    f 13 4 true true true true true = (false,true,false) ∧
    f 11 1 true true false true true = (false,true,false) ∧
    f 12 4 true true false true true = (true,true,true) ∧
    f 12 4 true false false true true = (false,true,false) := by decide

--@ 1785 1797 1824 | 持证机构安排的员工复训即使未选用审计结果也可符合定义，仍核十二个月。主管人员的资格另需.320(B)和规定经历与正式训练。具备两类替代条件只推会考虑，不推获准 | 在定义全套内容中只看审计材料的可选性。档案为同一机构两类人员，员工另具资格；主管已满足.320(B)全套。qualified为合格经历小时数，正式训练已独立审核。替代资格的专业训练经验及计划知识经验均单独认定
theorem staffReview :
    let f := fun (months qualified : Nat) (audit formal field admin : Bool) =>
      let refresher := fun (_ : Bool) => decide (months ≤ 12)
      (refresher audit,decide (qualified ≥ 2000) && formal,field && admin)
    f 12 1999 true true true true = (true,false,true) ∧
    f 12 2000 false true false true = (true,true,false) ∧
    f 13 2000 false false true true = (false,false,true) ∧
    f 12 1999 false true true true = (true,false,true) := by decide

--@ 1870 1871 1933 | 普通书面令须具名并依法预签，另有每次事前核验身份的书面程序及三年留本要求。只核姓名不能推已具程序，两者也不能替代留本 | 固定非紧急、无口头例外及无修订的同一患者，已独立确认书面令义务和所有其他内容。signed含事前合格签名日期，check含按规定制定实施维持核验程序。age为文件满整年。只审行政文件
theorem patientForms :
    let f := fun (name signed check copy : Bool) (age : Nat) =>
      (name && signed,check,copy || decide (3 ≤ age))
    f true true false true 1 = (true,false,true) ∧
    f true true true false 2 = (true,true,false) ∧
    f true false true true 1 = (false,true,true) ∧
    f false true true false 4 = (false,true,true) := by decide

--@ 2037 2039 2054 | 一般申请已交专门报告仍不能替代行政管控说明、各必要应急单位的签署协议及主管认定充分的能力证明。两家都拟同意而一家未签会影响完整性 | 假定主管已判两家均属必要单位，其他材料均完整。report指.822(B)规定的相应报告合格，admin指.824(K)。初次申请，未给豁免，只审提交要件
theorem twoSignatories :
    let f := fun (report admin a b capable : Bool) =>
      (admin && report,a && b && capable,admin && report && a && b && capable)
    f true true true true true = (true,true,true) ∧
    f true true true false true = (true,false,false) ∧
    f true true true true false = (true,false,false) ∧
    f true false true true true = (false,true,false) ∧
    f false true true true true = (false,true,false) := by decide

--@ 2038 2040 | 资格资料或分析发生重大变化均需立即通知，分析变化还须随附合格替代分析。只核通知时点恰在需要替代件、通知已及时而未交合格替代件时漏失 | 同一经营者在许可审查期间。立即性及变更重要性已外核。notice含对每项实际变化的真实完整通知正文，file为随附的合格替代件，未利用技术标准内容
theorem substituteFiling (credentials analysis notice file : Bool) :
    let base := !(credentials || analysis) || notice
    let complete := base && (!analysis || file)
    (base = true ∧ complete = false) ↔
      analysis = true ∧ notice = true ∧ file = false := by
  cases credentials <;> cases analysis <;> cases notice <;> cases file <;> decide

--@ 2045 2055 | 主管依法把另项报告要求写入有效许可条件时，继续符合一般规章不能补该条件的缺失。仅主管有权增设还没实际增设时结论有别 | 现有经营者，.830(E)权限内，已确认如设即为.845维持合规所及的有效条件。假定报告已届期，其他证照条件均符合。reg表示是否另有一般规章缺失，report表示该条件已履行
theorem imposedTerm :
    let f := fun (imposed report reg : Bool) => !reg && (!imposed || report)
    f false false false = true ∧ f true false false = false ∧
    f true true true = false ∧ f true true false = true ∧
    (∀ r b : Bool, f false r b ≠ f true r b ↔ r = false ∧ b = false) := by decide

--@ 1661 1669 | 两项年度复查各须覆盖自己的内容和实施。若只合计两项目是否有人审内容、是否有人审实施，误收恰是四个必要项有缺且两个合计都正。两次互补审查分别只看一个维度并不够 | 同一持证人对.056至.062及.063至.071均适用，期限相同，其他审查和档案已齐。四个输入是每个项目在本周期各维度的完整复核，允许同一报告覆盖全部。错误筛选为假设
theorem crossAudit :
    let reduced := fun (a b c d : Bool) => (a || c) && (b || d)
    let both := fun (a b c d : Bool) => a && b && c && d
    reduced true false false true = true ∧ both true false false true = false ∧
    reduced false true true false = true ∧ both false true true false = false ∧
    (∀ a b c d : Bool, reduced a b c d ≠ both a b c d ↔
      ((a ≠ c ∧ (b = true ∨ d = true)) ∨ (b ≠ d ∧ (a = true ∨ c = true)))) := by decide
end MA.Licensing70.Licensing
#print axioms MA.Licensing70.Licensing.postingScope
#print axioms MA.Licensing70.Licensing.postingDuration
#print axioms MA.Licensing70.Licensing.workerNotice
#print axioms MA.Licensing70.Licensing.formerWorker
#print axioms MA.Licensing70.Licensing.leaving
#print axioms MA.Licensing70.Licensing.individualCopy
#print axioms MA.Licensing70.Licensing.privateConference
#print axioms MA.Licensing70.Licensing.workerPairs
#print axioms MA.Licensing70.Licensing.consultant
#print axioms MA.Licensing70.Licensing.privateOrFormal
#print axioms MA.Licensing70.Licensing.redaction
#print axioms MA.Licensing70.Licensing.retaliation
#print axioms MA.Licensing70.Licensing.hearingCollision
#print axioms MA.Licensing70.Licensing.separatedEffect
#print axioms MA.Licensing70.Licensing.promptReview
#print axioms MA.Licensing70.Licensing.processClocks
#print axioms MA.Licensing70.Licensing.publicPenalty
#print axioms MA.Licensing70.Licensing.continuedDays
#print axioms MA.Licensing70.Licensing.limitedException
#print axioms MA.Licensing70.Licensing.listedExclusions
#print axioms MA.Licensing70.Licensing.registrationSites
#print axioms MA.Licensing70.Licensing.twoDates
#print axioms MA.Licensing70.Licensing.noEndorsement
#print axioms MA.Licensing70.Licensing.expiration
#print axioms MA.Licensing70.Licensing.transferNotice
#print axioms MA.Licensing70.Licensing.temporaryEntry
#print axioms MA.Licensing70.Licensing.liaison
#print axioms MA.Licensing70.Licensing.recordBranch
#print axioms MA.Licensing70.Licensing.challengeCases
#print axioms MA.Licensing70.Licensing.consentPurposes
#print axioms MA.Licensing70.Licensing.protectedHistory
#print axioms MA.Licensing70.Licensing.recordClocks
#print axioms MA.Licensing70.Licensing.addressRoute
#print axioms MA.Licensing70.Licensing.layeredCoverage
#print axioms MA.Licensing70.Licensing.archiveCheck
#print axioms MA.Licensing70.Licensing.transferFiles
#print axioms MA.Licensing70.Licensing.mixedCustody
#print axioms MA.Licensing70.Licensing.reportPrivacy
#print axioms MA.Licensing70.Licensing.rosterToAgency
#print axioms MA.Licensing70.Licensing.concurrentDuties
#print axioms MA.Licensing70.Licensing.disposalClock
#print axioms MA.Licensing70.Licensing.twoRetentionReadings
#print axioms MA.Licensing70.Licensing.supplemental
#print axioms MA.Licensing70.Licensing.refresher
#print axioms MA.Licensing70.Licensing.reciprocal
#print axioms MA.Licensing70.Licensing.mailAlternative
#print axioms MA.Licensing70.Licensing.certificateReview
#print axioms MA.Licensing70.Licensing.replacementFile
#print axioms MA.Licensing70.Licensing.batchRelease
#print axioms MA.Licensing70.Licensing.siteCopies
#print axioms MA.Licensing70.Licensing.annualAccumulation
#print axioms MA.Licensing70.Licensing.individualDocument
#print axioms MA.Licensing70.Licensing.bundle
#print axioms MA.Licensing70.Licensing.priorDocuments
#print axioms MA.Licensing70.Licensing.specialReview
#print axioms MA.Licensing70.Licensing.legacyFunding
#print axioms MA.Licensing70.Licensing.inactivation
#print axioms MA.Licensing70.Licensing.annualBill
#print axioms MA.Licensing70.Licensing.bankruptcyRecord
#print axioms MA.Licensing70.Licensing.sameActivities
#print axioms MA.Licensing70.Licensing.agreementExpiry
#print axioms MA.Licensing70.Licensing.twoOpportunities
#print axioms MA.Licensing70.Licensing.perSubject
#print axioms MA.Licensing70.Licensing.laterFinding
#print axioms MA.Licensing70.Licensing.separateLaws
#print axioms MA.Licensing70.Licensing.communityAdvice
#print axioms MA.Licensing70.Licensing.designation
#print axioms MA.Licensing70.Licensing.amendedDraft
#print axioms MA.Licensing70.Licensing.neighboring
#print axioms MA.Licensing70.Licensing.filingAttachments
#print axioms MA.Licensing70.Licensing.financing
#print axioms MA.Licensing70.Licensing.controlPeriods
#print axioms MA.Licensing70.Licensing.coordinatedFindings
#print axioms MA.Licensing70.Licensing.budgetNet
#print axioms MA.Licensing70.Licensing.openingWindow
#print axioms MA.Licensing70.Licensing.aprilDates
#print axioms MA.Licensing70.Licensing.surety
#print axioms MA.Licensing70.Licensing.closurePackets
#print axioms MA.Licensing70.Licensing.postClosure
#print axioms MA.Licensing70.Licensing.inspectionYear
#print axioms MA.Licensing70.Licensing.inspectionChoices
#print axioms MA.Licensing70.Licensing.planProof
#print axioms MA.Licensing70.Licensing.licenseTransition
#print axioms MA.Licensing70.Licensing.subjectSafeguards
#print axioms MA.Licensing70.Licensing.medicalFiling
#print axioms MA.Licensing70.Licensing.addressAndName
#print axioms MA.Licensing70.Licensing.changeHistory
#print axioms MA.Licensing70.Licensing.publicInterest
#print axioms MA.Licensing70.Licensing.guestDates
#print axioms MA.Licensing70.Licensing.credentialDate
#print axioms MA.Licensing70.Licensing.distinctAudience
#print axioms MA.Licensing70.Licensing.patientClocks
#print axioms MA.Licensing70.Licensing.competence
#print axioms MA.Licensing70.Licensing.concurrentReview
#print axioms MA.Licensing70.Licensing.twoClocks
#print axioms MA.Licensing70.Licensing.proposal
#print axioms MA.Licensing70.Licensing.annualOptions
#print axioms MA.Licensing70.Licensing.followupReport
#print axioms MA.Licensing70.Licensing.roleFiles
#print axioms MA.Licensing70.Licensing.recordScope
#print axioms MA.Licensing70.Licensing.archivePair
#print axioms MA.Licensing70.Licensing.separationClocks
#print axioms MA.Licensing70.Licensing.recordFields
#print axioms MA.Licensing70.Licensing.auditSeparation
#print axioms MA.Licensing70.Licensing.changeFiling
#print axioms MA.Licensing70.Licensing.superseded
#print axioms MA.Licensing70.Licensing.findingReview
#print axioms MA.Licensing70.Licensing.oldWindow
#print axioms MA.Licensing70.Licensing.reciprocity
#print axioms MA.Licensing70.Licensing.distinction
#print axioms MA.Licensing70.Licensing.visitingFiles
#print axioms MA.Licensing70.Licensing.clientFiles
#print axioms MA.Licensing70.Licensing.fileVenue
#print axioms MA.Licensing70.Licensing.supervisionDuties
#print axioms MA.Licensing70.Licensing.signatureKind
#print axioms MA.Licensing70.Licensing.fileInspection
#print axioms MA.Licensing70.Licensing.inspectionDoors
#print axioms MA.Licensing70.Licensing.reviewAndAdvice
#print axioms MA.Licensing70.Licensing.staffReview
#print axioms MA.Licensing70.Licensing.patientForms
#print axioms MA.Licensing70.Licensing.twoSignatories
#print axioms MA.Licensing70.Licensing.substituteFiling
#print axioms MA.Licensing70.Licensing.imposedTerm
#print axioms MA.Licensing70.Licensing.crossAudit
