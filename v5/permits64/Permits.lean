import Std
namespace MA.Permits64.Permits
-- https://www.mass.gov/regulations/310-CMR-1900-solid-waste-management
-- https://www.mass.gov/regulations/310-CMR-3000-hazardous-waste

-- 设施许可。.005 原则上起算日次日为第一日，星期六日、法定假日或闭门日届满顺延。
-- hearingFloor 只算最低间隔。为何把不可行强作逾期会错，见 gapOnOpenDays。
def hearingFloor (notice : Nat) := notice + 30
def hearingTarget (received carry : Nat) := received + 30 + carry

--@ 11354 11739 | 两个听证时间要求有共同日当且仅当公告不晚于收件加顺延天数 | 有效设施请求，carry 为收件算起第三十日至下一开门日的实际顺延，公告下限取自然日，假定上界当日能办。上界仅尽可行
theorem possibleMeeting (received notice carry : Nat) :
    (∃ day : Nat, hearingFloor notice ≤ day ∧ day ≤ hearingTarget received carry) ↔
     notice ≤ received + carry := by
  unfold hearingFloor hearingTarget
  constructor
  · rintro ⟨d,h₁,h₂⟩
    omega
  · intro h
    exact ⟨notice + 30,by omega,by omega⟩

--@ 11354 11739 | 强作硬上界剔除的合格日期恰为公告加三十日以后且晚于顺延后目标的日期 | 假定两个时间要求无法兼顾，开门日可办，目标视为在该情形不强制，等于公告加三十亦可
theorem lostMeetingDates (r n carry day : Nat) (gap : r + carry < n) :
    ((hearingFloor n ≤ day) ∧ ¬ (hearingFloor n ≤ day ∧ day ≤ hearingTarget r carry)) ↔
     n+30 ≤ day := by
  unfold hearingFloor hearingTarget
  omega

--@ 11354 11739 | 同一收件日期下公告晚一天未必使两项要求无法兼顾，八月六日案在九月八日可兼顾，八月十日案则无解 | 2026年八月一日为1，九月五日至七日周末及劳动节闭门，其余算例端点开放，不涉及特殊时令；仅测八月六至十一日范围
theorem gapOnOpenDays :
  let adjusted := fun (day : Nat) => if 36 ≤ day ∧ day ≤ 38 then 39 else day
  let simultaneous := fun (r n : Nat) => decide (adjusted (hearingFloor n) ≤ adjusted (hearingTarget r 0))
  simultaneous 6 7 = true ∧ adjusted (hearingFloor 7) = 39 ∧
  simultaneous 10 11 = false ∧ adjusted (hearingFloor 11) = 41 ∧
  simultaneous 10 10 = true := by decide

--@ 11735 11739 | 设施普通草案公示最低四十五日不套听证公告；闭评后第十五日书面请求仍引听证，显著公众关注可独立触发 | 非首次及重大续证，普通非变更草案，排除期限顺延；第二分量测指令举行，非实际开会日期
theorem requestTriggers :
  let f := fun (hearingNotice : Bool) (days elapsed : Nat) (written publicInterest : Bool) =>
    (hearingNotice || decide (days ≥ 45),publicInterest || (written && decide (elapsed ≤ 15)))
  f false 44 15 true false = (false,true) ∧ f true 30 16 true false = (true,false) ∧
  f false 45 16 false true = (true,true) := by decide

--@ 11735 11739 | 初次或特定重大续证申请前听证须提前三十日公告、交会议记录，七十二小时仅为提前联系的鼓励性提示 | 固定初次且会前通知均合法，记录含摘要、签到地址及评论材料，提示在公告中；不对晚联系者推定丧权
theorem accessibleMeeting :
  let complete := fun (lead : Nat) (preFiled records statement : Bool) (_hours : Nat) =>
    decide (lead ≥ 30) && preFiled && records && statement
  complete 30 true true true 18 = true ∧ complete 30 true true false 90 = false ∧
  complete 29 true true true 99 = false ∧ complete 31 false true true 72 = false ∧
  complete 31 true false true 72 = false := by decide

--@ 11736 11737 | 运输地点变更公告首日计入评论期但十四日查阅从次日起算，两者尾差为第十五至二十日 | 固定及时报纸公告、利害关系人书面评论，天数以公告日为零，限公告后、无顺延或延期，查阅指规定窗口而非禁止继续开放
theorem commentAccess (day : Nat) (after : 0 < day) :
    ((day < 21) ∧ ¬ (1 ≤ day ∧ day ≤ 14)) ↔ (15 ≤ day ∧ day ≤ 20) := by omega

--@ 11736 11738 | 运输申请与地点变更公告限十五日和四工作日，副本同为二十一日，延评仍须按相应程序通知并指明新议题 | 固定州内、两项均从签收次日起算、无终日顺延；已发布并送两处，适格延评事由且有新问题
theorem noticeTracks :
  let f := fun (move : Bool) (days working copy : Nat) (extend sent issue : Bool) =>
    ((if move then decide (working ≤ 4) else decide (days ≤ 15)) && decide (copy ≤ 21),
      !extend || (sent && issue))
  f false 7 5 21 false false false = (true,true) ∧ f true 7 5 21 true true false = (false,false) ∧
  f true 6 4 22 true true true = (false,true) ∧ f true 6 4 21 true false true = (true,false) := by decide

--@ 11736 11745 | 变更停车地点须公告，更改电话无此项；适式承运人申请三十日期满无及时缺漏通知或书面拒绝时虽无批文仍可推定生效 | 手递回执或挂号、表格正确、无许可移转，不含准予或拒绝的争议与限期顺延，电话不伴场址变更
theorem presumptiveChange :
  let g := fun (location : Bool) (days : Nat) (defect denial : Bool) =>
    (location,decide (days ≥ 30) && !(defect || denial))
  g true 29 false false = (true,false) ∧ g true 30 false false = (true,true) ∧
  g false 30 false false = (false,true) ∧ g false 31 true false = (false,false) ∧
  g true 31 false true = (true,false) := by decide

--@ 11723 | 自动延续申请须提前三十至九十日且只保留原许可与新申请共同活动 | 到期后，无中止撤销、反向书面命令或已穷尽听证机会的终局决定，不含裁量延期
theorem renewalError (lead : Nat) (old next : Bool) :
    ((30 ≤ lead ∧ lead ≤ 90 ∧ (old || next) = true) ∧
     ¬ (30 ≤ lead ∧ lead ≤ 90 ∧ (old && next) = true)) ↔
    30 ≤ lead ∧ lead ≤ 90 ∧ old ≠ next := by
  cases old <;> cases next <;> simp

--@ 11723 11729 | 五年原期不是自动延续的上限；载入修改不可一般延长，裁量书面延期与自动延续适用门槛有别 | 在审、同一活动、原证授权且未终止；第二项仅测时间门槛，第三项只测可裁量，主管确认免不公及无害，非必发
theorem fiveYearTerm :
  let f := fun (years lead : Nat) (injustice harmless : Bool) =>
    (decide (years ≤ 5),decide (30 ≤ lead ∧ lead ≤ 90),injustice && harmless)
  f 5 90 false true = (true,true,false) ∧ f 5 29 true true = (true,false,true) ∧
  f 5 91 true false = (true,false,false) ∧ f 6 30 false false = (false,true,false) := by decide

--@ 11723 11733 | 延续后条款维持句的印文所引完整性通知与纠缺权本身无延期授权，改引自动及书面延期款会改变该句能匹配的案件 | 固定无另命令；仅测该交叉引用能否直接命中，非宣告原照义务终止，不订正文
theorem continuationReference :
  let trigger := fun (corrected automatic written : Bool) =>
    corrected && (automatic || written)
  trigger false true false = false ∧ trigger true true false = true ∧
  trigger false false true = false ∧ trigger true false true = true ∧
  trigger true false false = false := by decide

--@ 11366 11367 11368 | 同一连续厂区两源合一份通知，多厂址分报分号，纯运输可全州单表并免填逐废物号栏 | 均须识别号；纯运输与产生者互斥，产生者固定两源且无专项豁免，运输取获准最简方案
theorem siteForms :
  let f := fun (pureTransport contiguous : Bool) =>
    (if pureTransport || contiguous then 1 else 2,!pureTransport,true)
  f false true = (1,true,true) ∧ f false false = (2,true,true) ∧ f true false = (1,false,true) := by decide

--@ 11366 11730 | 变更经营人即使及时书面通知也不能移转设施许可，新经营人未列名仍构成执法依据 | 有效设施许可，经营已开始，未另准变更；首项为通知义务，非已履行
theorem changeOfOperator :
  let test := fun (changed notified named : Bool) => (changed,changed && !notified,!named)
  test true true false = (true,false,true) ∧ test true false false = (true,true,true) ∧
  test false false true = (false,false,false) := by decide

--@ 11369 | 已办号后增加原表未列废物，产生者事前书面通知，设施临时资格四十五日通知与已许可变更二选一路 | 已有识别号，限定未列入原申请，天数从书面通知到开展，无其他途径
theorem additionalListing :
  let f := fun (writing interim authorized : Bool) (lead : Nat) =>
    (writing,authorized || (interim && writing && decide (lead ≥ 45)))
  f true true false 44 = (true,false) ∧ f true true false 45 = (true,true) ∧
  f false false true 0 = (false,true) ∧ f true false false 60 = (true,false) := by decide

--@ 11352 11353 11360 | 注册公布的本规修订与引用联邦文本基准不同，未明纳入者只作解释指引 | 固定第40或49编、无特定日期及其他效力来源，日期数为合法年月日
theorem edition :
  let f := fun (published now : Nat) (title40 incorporated : Bool) =>
    (decide (now ≥ published),if title40 then 20080701 else 20071001,!incorporated)
  f 20240524 20240523 true false = (false,20080701,true) ∧
  f 20240524 20240524 false true = (true,20071001,false) ∧
  f 20240524 20260909 true true = (true,20080701,false) := by decide

--@ 11355 11356 11357 | 如实完整及时的报送与留档不能弥补监测不及时，监测合规也不免缺失必填记录 | 同一法定监测活动及其报送和保有记录，准确、无篡改、其余规范均足；第三项为三者全过
theorem reports :
  let f := fun (filed kept monitored : Bool) =>
    (filed && kept, monitored, filed && kept && monitored)
  f true true false = (true,false,false) ∧ f true false true = (false,true,false) ∧
  f false true true = (false,true,false) ∧ f true true true = (true,true,true) := by decide

--@ 11711 11712 11716 11358 | 签署正本另三份、营运人与所有人不同时加填资料并双签，签名人仍须法定证明 | 一名或两名自然人独资申请者，其他材料齐，取足份数，不涉及特殊表格
theorem bothApplicants :
  let f := fun (copies : Nat) (separate details ownerSigned certification : Bool) =>
    decide (copies ≥ 3) && (!separate || (details && ownerSigned)) && certification
  f 2 false false false true = false ∧ f 3 false false false true = true ∧
  f 3 true true false true = false ∧ f 3 true false true true = false ∧
  f 3 true true true false = false ∧ f 3 true true true true = true := by decide

--@ 11713 11714 | 申请设施许可须报新旧及首报修订状态，运输另需公用事业证明及员工可担保证据 | 只检查两类申请各自增补材料，人员均在麻州经手，其他主管要求已满足
theorem distinctSubmissions :
  let f := fun (newStatus revisionStatus certification bondable : Bool) =>
    (newStatus && revisionStatus,certification && bondable)
  f true false true true = (false,true) ∧ f true true true false = (true,false) ∧
  f false true false true = (false,false) ∧ f true true true true = (true,true) := by decide

--@ 11715 11356 | 获许可者申请依据自签字至少三年，相关执法未结或延长期命令仍需保存 | 以完整周年计，执法在原期限内启动且一直未结，届满后未计结案剩余期
theorem retainData :
  let hold := fun (years : Nat) (pending extended : Bool) => decide (years < 3) || pending || extended
  hold 2 false false = true ∧ hold 3 false false = false ∧
  hold 4 true false = true ∧ hold 5 false true = true := by decide

--@ 11712 11720 11728 | 股份与负担任一严格超百分之五才入该持有人披露和相应考量，州务资料豁免分看场内许可及产生人身份 | 固定公司、普通非职员持有人，基点计，onSiteOnly 固定仅在产生地管理；第二项为持续报州务资料副本要求，排其他例外
theorem relatedPersons :
  let f := fun (equity debt : Nat) (onlyOwn onSiteOnly ownerGenerator : Bool) =>
    (!(onlyOwn && onSiteOnly) && decide (equity > 500 ∨ debt > 500),!(onSiteOnly && ownerGenerator))
  f 500 500 false false false = (false,true) ∧ f 501 0 false false false = (true,true) ∧
  f 0 501 true true true = (false,false) ∧ f 0 501 false true true = (true,false) := by decide

--@ 11718 11719 11721 | 设施续持许可需说服主管有能力且现在和持续合规，适用空气规范未满足即不过 | 主管判断为给定事实；未来评估含经常持续要求，当前其他条件给定，必要非充分
theorem licenseBurden :
  let necessary := fun (competent other air future : Bool) => competent && other && air && future
  necessary true true true true = true ∧ necessary false true true true = false ∧
  necessary true true false true = false ∧ necessary true true true false = false := by decide

--@ 11722 11724 11725 | 运输不得转包，必要减停义务可由维持合规或防威胁单独触发，未载入执照仍适用 | 有效运输证、拟转包限获准活动，第二项为减停义务而非自动撤证
theorem unwrittenTerms :
  let f := fun (_written subcontract compliance danger : Bool) => (subcontract,compliance || danger)
  f false true false true = (true,true) ∧ f true false true false = (false,true) ∧
  f false true false false = (true,false) := by decide

--@ 11727 11354 | 有危险可能的事件口头立即、书面知悉起七日，不适用不足七日才按开门日计的规则 | 无专门指令，终日开门；按发现同日知悉且立即性由独立事实给出
theorem sevenDays :
  let f := fun (immediate : Bool) (calendar openDays : Nat) =>
    (immediate && decide (calendar ≤ 7),immediate && decide (openDays ≤ 7))
  f true 7 5 = (true,true) ∧ f true 8 6 = (false,true) ∧ f false 6 4 = (false,false) := by decide

--@ 11352 11731 | 附加应对行动权限不被应急计划条款排除，个案设定后即须列入许可 | 主管确认必要及合规，首项指保留权，第二项仅本项被决定施加，不把权限当决定
theorem additionalResponse :
  let f := fun (necessary imposed : Bool) => (necessary,necessary && imposed)
  f true false = (true,false) ∧ f true true = (true,true) ∧ f false false = (false,false) := by decide

--@ 11733 11734 11754 11755 | 资料和适用费齐备启动设施草案审查，行动前另核环境审查适用性，发证前含车证费须悉清 | 已受理且资料判断确定，普通新设施非提前拒绝，适用车证费纳入费用总门，核定为不适用环境审查亦可
theorem administrativeGates :
  let f := fun (data fee screened applies compliant : Bool) =>
    (data && fee,screened && (!applies || compliant),fee)
  f true true true true false = (true,false,true) ∧ f true false true false false = (false,true,false) ∧
  f false true false false false = (false,false,true) ∧ f true true true false false = (true,true,true) := by decide

--@ 11733 11734 11735 | 新设施完成申请须定进度，拟拒亦公告，草案连说明送申请人、卫生委和指定机关以外请求者 | 固定普通程序已完整且拟准或拟拒，首项日程按新旧分，第三项取拟准外部请求者
theorem draftCopies :
  let f := fun (newSite denial requested : Bool) => (newSite,true,!denial && requested)
  f true true false = (true,true,false) ∧ f true false true = (true,true,true) ∧
  f false false false = (false,true,false) := by decide

--@ 11726 11740 11741 | 申请人、书面评论者或另请求者均须一类邮寄，通常生效二十一日，发证另备公开答复 | 已结束评论及存在的非正式听证；有效裁决听证申请阻却通常推算，未推最终结果
theorem finalAction :
  let f := fun (applicant commented asked adjudication issued : Bool) (days : Nat) =>
    (applicant || commented || asked,!adjudication && decide (days ≥ 21),issued)
  f false true false false true 20 = (true,false,true) ∧ f false false true false false 21 = (true,true,false) ∧
  f true false false true true 23 = (true,false,true) ∧ f false false false false true 21 = (false,true,true) := by decide

--@ 11362 11756 | 可受理当事人或介入人请求本案听证，并不排除紧迫威胁认定下命令立即临时生效 | 主管实际下令，决定非当然生效；只判仍在程序期间的临时执行，非次工作日紧迫性异议本身
theorem interimEffect :
  let f := fun (party intervenor threat ordered : Bool) =>
    (party || intervenor,threat && ordered)
  f false true true true = (true,true) ∧ f true false true false = (true,false) ∧
  f false false true true = (false,true) ∧ f false true false false = (true,false) := by decide

--@ 11362 11363 | 违反的不可弥补损害推定可反驳，另作的紧迫认定须于次工作日结束前异议，否则视作同意该认定 | 给定反驳获采而非仅提交，紧迫认定独立存在，适格受影响人已收件，仅限紧迫性听证
theorem interimReview :
  let f := fun (violation rebutted request : Bool) (business : Nat) =>
    (violation && !rebutted,!(request && decide (business ≤ 1)))
  f true true true 2 = (false,true) ∧ f true false true 1 = (true,false) ∧
  f true true false 0 = (false,true) := by decide

--@ 11364 11742 | 新设施登记许可且有双签竣工函，尚需视察并书面通过或书面免视察，登记收回后三十日送认证副本另算 | 固定需证且已取得，交函方式合格，土地登记机关正确，业主或运营人加本州注册工程师
theorem constructionLetter :
  let f := fun (recorded both inspected passed exempt : Bool) (copyDay : Nat) =>
    (recorded && both && ((inspected && passed) || exempt),decide (copyDay ≤ 30))
  f true true false false true 31 = (true,false) ∧ f true true true false false 30 = (false,true) ∧
  f false true true true false 8 = (false,true) ∧ f true false true true false 9 = (false,true) := by decide

--@ 11743 | 超一年合规表需中间项且相隔不超一年，每阶段与最终日后十四日书面报合规与否 | 排除停业选择及不易分期项目；以完整月间隔，第二输出检查已发生报告时点
theorem timetable :
  let f := fun (months longest report : Nat) (stages : Bool) =>
    (decide (months ≤ 12) || (stages && decide (longest ≤ 12)),decide (report ≤ 14))
  f 13 12 15 true = (true,false) ∧ f 26 13 14 true = (false,true) ∧
  f 13 0 12 false = (false,true) ∧ f 12 0 14 false = (true,true) := by decide

--@ 11745 11746 | 一级普通变更实施七日内报主管、九十日内告名单，脚注类另须事前书准，申请不暂停原条件 | 选择一级途径，固定两次通知有凭证合格；第三天数是从批准至通知，脚注另以批准为起点，第二输出为是否因单纯申请停效
theorem classOne :
  let f := fun (footnote approved : Bool) (agency publicAfterChange publicAfterApproval : Nat) =>
    ((!footnote || approved) && decide (agency ≤ 7) && decide ((if footnote then publicAfterApproval else publicAfterChange) ≤ 90),false)
  f false false 7 90 93 = (true,false) ∧ f false false 8 80 81 = (false,false) ∧
  f true false 4 40 40 = (false,false) ∧ f true true 4 80 91 = (false,false) := by decide

--@ 11746 11735 | 二类设施修改特别六十日评论本已涵盖一般最低四十五日，收件起一百二十日决策另可经书面同意延长 | 期间只核最低数，未另行延评；决策含改列三类，延期指经同意且期限实际覆盖
theorem sixtyDays (days elapsed : Nat) (extension : Bool) :
   ((45 ≤ days ∧ 60 ≤ days) ∧ (elapsed ≤ 120 ∨ extension = true)) ↔
    60 ≤ days ∧ (elapsed ≤ 120 ∨ extension = true) := by
  cases extension <;> simp <;> omega

--@ 11747 11748 | 违反或不胜任可构成处分事由；仅暂停虽可牵连其他许可，不等同续证被拒或有因撤证后最长五年禁申请 | 处分决定已经作出且依法，第一项仅测两类可用理由，第二项为可能牵连，第三项限定禁期年数；听证机会另给
theorem alliedSanctions :
  let f := fun (breach incompetent deniedRenewal revoked suspended : Bool) (years : Nat) =>
    (breach || incompetent,deniedRenewal || revoked || suspended,
     (deniedRenewal || revoked) && decide (years ≤ 5))
  f true false false false true 4 = (true,true,false) ∧ f false true true false false 5 = (true,true,true) ∧
  f true true false true false 6 = (true,true,false) := by decide

--@ 11750 11354 | 口头应急证五个开门日内补书面，必要期间上限九十日，仍须公告 | 固定无证运输、主管认定紧迫重大危险，期限以整日计，未提前终止
theorem urgentPermit :
  let f := fun (openDays term necessary : Nat) (publicity : Bool) =>
    decide (openDays ≤ 5 ∧ term ≤ 90 ∧ term ≤ necessary) && publicity
  f 5 90 91 true = true ∧ f 6 88 92 true = false ∧ f 2 89 88 true = false ∧
  f 5 91 93 true = false ∧ f 1 7 7 false = false := by decide

--@ 11751 11753 | 土地示范许可只及场试与分析，研究许可的财责和公众参与可改不可免 | 分别固定示范活动和属于研究规制的废物，其他条件足，主管已信无重大潜在危害；后项仅可豁免性
theorem limitedWaiver :
  let f := fun (fieldTest analysis ordinary finance participation : Bool) =>
    ((fieldTest || analysis) && !ordinary,!(finance || participation))
  f true false false true false = (true,false) ∧ f false true false false true = (true,false) ∧
  f true true true false false = (false,true) := by decide

--@ 11373 11377 11414 | 国外入州即适用相应标准，符合条件的电池未按通用废物管理则回到其他要求，不把另轨铅酸电池算入 | 已属危险废物且废弃，专指进口管理人及本章通用废物路径，未入州不裁定联邦及其他州义务
theorem importRoute :
  let f := fun (entered separate complies : Bool) =>
    (entered && !separate,entered && !separate && !complies)
  f false false false = (false,false) ∧ f true true false = (false,false) ∧
  f true false true = (true,false) ∧ f true false false = (true,true) := by decide

--@ 11375 11382 11393 | 历史已达五千公斤的非电池管理人仅因现量回落不能在合格降级申请收到当年即按小量处理 | 假定原升级通知、降级申请同一公历年合规收到，下降后未再达限；不处理跨年收件解释
theorem statusYear :
  let large := fun (peak current year : Nat) (filed : Bool) =>
    decide (peak ≥ 5000) && (decide (current ≥ 5000) || !filed || decide (year ≤ 2026))
  large 5000 25 2026 true = true ∧ large 5000 25 2027 true = false ∧
  large 5000 25 2027 false = true ∧ large 4999 4999 2026 false = false := by decide

--@ 11382 11393 | 已通知且已有号，小量预计达标的升格书面义务与大户另取号分开，电池特例不消灭首次通知 | 纯电池或纯其他、适用表格齐全，old 同时表示已通知与有号；不混算两类吨数
theorem batteryNotice :
  let f := fun (old battery : Bool) (expected : Nat) =>
    (decide (expected ≥ 5000) && !(old && battery),decide (expected ≥ 5000) && !old)
  f true true 5000 = (false,false) ∧ f true false 5000 = (true,false) ∧
  f false true 5000 = (true,true) ∧ f false false 4999 = (false,false) := by decide

--@ 11380 11387 11391 11398 11375 | 未保留旧身份者达五千公斤切换小大两套，逐运单收发三年记录要求由此改变 | 固定单批到场及外发的两种独立年钟，按当期身份确定义务，收发各有其期内启动且未结执法时继续保存
theorem shipmentArchives :
  let f := fun (peak receipt outbound : Nat) (action : Bool) =>
    (decide (peak ≥ 5000) && (decide (receipt < 3) || action),
     decide (peak ≥ 5000) && (decide (outbound < 3) || action))
  f 4999 1 1 false = (false,false) ∧ f 5000 3 2 false = (false,true) ∧
  f 5000 3 3 true = (true,true) ∧ f 5010 3 4 false = (false,false) := by decide

--@ 11384 11395 | 员工已获相应信息未必达到大户的充分熟悉要求，不能一律按小户告知判断 | 固定负有直接职责员工；信息与熟练程度各独立，其他员工均已达标
theorem workerStandard (informed familiar : Bool) :
   ((informed = true ∧ ¬ (familiar = true)) ∨ (familiar = true ∧ ¬ (informed = true))) ↔
   informed ≠ familiar := by
  cases informed <;> cases familiar <;> decide

--@ 11381 11383 11392 11394 | 大户亦承受处置禁令与电池专项义务，依法处理泄漏只影响处理禁令而非处置禁令 | 同时给定处置、处理与损坏电池三项事实；专项许可路径另以 given 判断是否符合第1034款，围护义务限定存在可预见漏损
theorem commonProhibitions :
  let violations := fun (dispose treat release given damaged contained : Bool) =>
    (dispose,treat && !(release || given),damaged && !contained)
  violations true true true false true false = (true,false,true) ∧
  violations false true false false true true = (false,true,false) ∧
  violations false true false true false false = (false,false,false) := by decide

--@ 11385 11396 11403 11405 | 管理人及运输人均须即控并判定，危险残余触发产生者要求；运输人回收禁令不套应对例外 | 发生泄漏、管理人包括经转引的大户、运输人实际处理；不判断其他条款允许处理
theorem cleanup :
  let f := fun (immediate assessed hazardous recycling response : Bool) =>
    (immediate && assessed,assessed && hazardous,recycling || !response)
  f true true false false true = (true,false,false) ∧ f false true true true true = (false,true,true) ∧
  f true false false false false = (false,false,true) := by decide

--@ 11386 11397 11402 11406 | 大户自行运往另一管理人也转入运输人要求，须先有收受同意，符合运输法定义时须运单说明 | 固定境内另址、目的地类别合格，第二项只判发货前同意，第三项为本人以承运身份的义务
theorem selfTransport :
  let f := fun (own agreed dangerous : Bool) => (own,!agreed,own && dangerous)
  f true true true = (true,false,true) ∧ f true false false = (true,true,false) ∧
  f false false true = (false,true,false) := by decide

--@ 11404 11563 | 电池转运超过十日成为管理人；其他通用废物延误暂留五日不计周末与州节假，拟超四十八小时另须通知 | 第408款限适格延误已满足其余条件，十日时钟按一般计期已调整，第三项为非电池计划与实际时长较高值
theorem transferClocks :
  let f := fun (batteryDays countedDays hours : Nat) =>
    (decide (batteryDays > 10),decide (countedDays ≤ 5),decide (hours > 48))
  f 10 5 120 = (false,true,true) ∧ f 11 6 160 = (true,false,true) ∧
  f 8 2 48 = (false,true,false) := by decide

--@ 11388 11399 11407 | 大户出口也须目的国同意、符合联邦确认并交副本，承运人明知不符即不得接受且须副本随运 | 区分交付副本与随运，指定设施交付及其他出口程序另足
theorem foreignConsent :
  let f := fun (consent conforms given knows travels : Bool) =>
    (consent && conforms && given,knows && !conforms,travels)
  f true false true true true = (false,true,true) ∧ f true true true false false = (true,false,false) ∧
  f true false true false true = (false,false,true) ∧ f false true false false false = (false,false,false) := by decide

--@ 11411 11412 | 目的设施收到后拒收，仍须保留收运记录；退发货人或双方同意送另一目的设施 | 已收到且已通知协商，去向二选一，未满三年或执法未结，排其他返回路径
theorem refusedLoad :
  let f := fun (returns agreement destination : Bool) (years : Nat) (pending : Bool) =>
    (returns || (agreement && destination),decide (years < 3) || pending)
  f false false true 2 false = (false,true) ∧ f false true true 3 true = (true,true) ∧
  f true false false 3 false = (true,false) ∧ f false true false 1 false = (false,true) := by decide

--@ 11382 11393 11688 | 两类管理人停业均须清出危险废物与残余，并去污或移除受污染物；清出时转入产生者义务 | 已进入关闭，固定受污染物可全部去污或全部移走，未测混合履行、身份变更申请
theorem closingHandler :
  let f := fun (removed residues decontaminate replaceAll : Bool) =>
    (removed && residues && (decontaminate || replaceAll),removed)
  f true false true false = (false,true) ∧ f true true false true = (true,true) ∧
  f false true true true = (false,false) ∧ f true true false false = (false,true) := by decide

--@ 11416 11417 | 通用类别新增须同时满足适当、改善管理、改善实施；泛名加入特征类仅及危险部分 | 固定未列名、已入案、综合权衡已完成，第三方请求与主动启动不改变三项必要认定，非必然纳入
theorem designation :
  let f := fun (appropriate practice program hazardous : Bool) =>
    (appropriate && practice && program,appropriate && practice && program && hazardous)
  f true true true false = (true,false) ∧ f true true false true = (false,false) ∧
  f true false true true = (false,false) ∧ f true true true true = (true,true) := by decide

--@ 11419 11420 11421 | 潜在危害轻微或他机关监管充分可进入豁免范围，所请求义务须严于联邦底线，未明免除者仍适用 | 仅书面个案豁免，已提交材料，明免决定的其他条款均遵守；前项为权限，后项为仅通过此路径免除
theorem waiverLimits :
  let f := fun (slight equivalent stricter express : Bool) =>
    ((slight || equivalent) && stricter,(slight || equivalent) && stricter && express)
  f true false true false = (true,false) ∧ f false true true true = (true,true) ∧
  f true true false false = (false,false) ∧ f false false true false = (false,false) := by decide

--@ 11422 11428 | 第1103款许可例外仅及单一所列水性腐蚀事由，另一腐蚀路径单独成立不足 | 给定已合法认定的两类性质，若列名须仅因腐蚀，产生者、原址和其他适用条件均满足；不涉及处置方法
theorem singleCharacteristic :
  let f := fun (aqueous alternate otherHazard listed solely : Bool) =>
    (aqueous || alternate,aqueous && !otherHazard && (!listed || solely))
  f false true false false false = (true,false) ∧ f true false false true true = (true,true) ∧
  f true false false true false = (true,false) ∧ f true false true false false = (true,false) := by decide

-- 单一适格学校的一组实验室，抽象号为 Nat，给定每室意向，校方按号选择。
def grouped (site : Nat → Nat) (pick : Nat → Bool) : Prop :=
  ∀ i j, site i = site j → pick i = pick j

--@ 11547 | 存在逐号一致的选择表当且仅当不存在同号异选两室 | 第354款第3及4段，同一合格机构名下已分号，固定其他合规条件。Nat 仅索引；有限名单可重复末室，不涉及无号分支
theorem electionTable (site : Nat → Nat) (pick : Nat → Bool) :
    (∃ file : Nat → Bool, ∀ i, file (site i) = pick i) ↔ grouped site pick := by
  classical
  constructor
  · rintro ⟨file,h⟩ i j e
    rw [← h i, ← h j, e]
  · intro h
    refine ⟨fun key => decide (∃ i, site i = key ∧ pick i = true), ?_⟩
    intro i
    cases e : pick i with
    | true => exact decide_eq_true ⟨i,rfl,e⟩
    | false =>
      apply decide_eq_false
      rintro ⟨j,hj,yes⟩
      have eq := h j i hj
      simp [yes,e] at eq

--@ 11547 | 对任意候选方案集，逐室皆可与逐号准入的结果集相同恰在其中没有同号相异对 | 单一机构、统一时点、两条路径均可履行，逐室测试为假想宽松规则。只量化是否符合分组选项
theorem allElections (site : Nat → Nat) (pool : (Nat → Bool) → Prop) :
    (∀ picks, (pool picks ∧ grouped site picks) ↔ pool picks) ↔
    ¬ ∃ picks i j, pool picks ∧ site i = site j ∧ picks i ≠ picks j := by
  constructor
  · rintro h ⟨v,i,j,inPool,e,diff⟩
    exact diff (((h v).mpr inPool).2 i j e)
  · intro no v
    refine ⟨And.left, fun ok => ⟨ok,?_⟩⟩
    intro i j e
    exact Classical.byContradiction fun diff => no ⟨v,i,j,ok,e,diff⟩

def formPair (a b : Nat) (u v : Bool) := a ≠ b ∨ u = v

--@ 11547 | 两室从异号换到同号时逐室投影均保留两选项，恰移去一入一不入两种组合 | 固定两种合法分号事实作比较，不主张可随意换号，不是修法或实际误码，零项为不选择
theorem pairProjection (choice left right : Bool) :
    ((∃ v, formPair 7 7 choice v) ∧ (∃ u, formPair 7 7 u choice) ∧
     (∃ v, formPair 7 8 choice v) ∧ (∃ u, formPair 7 8 u choice)) ∧
    ((formPair 7 8 left right ∧ ¬ formPair 7 7 left right) ↔
      (left = true ∧ right = false) ∨ (left = false ∧ right = true)) := by
  exact ⟨⟨⟨choice,Or.inr rfl⟩,⟨choice,Or.inr rfl⟩,⟨choice,Or.inr rfl⟩,⟨choice,Or.inr rfl⟩⟩,
    by cases left <;> cases right <;> simp [formPair]⟩

--@ 11547 | 择入及退出均须逐号事前报，择入副本随适用期保存、退出证明另自通知日起三年 | 固定不同号均需选择，同一机构均持号，完整周年，执法加期另计
theorem formsKept :
  let f := fun (chosen filings : Nat) (prior active withdrawn : Bool) (elapsed : Nat) =>
    (decide (chosen = filings) && prior,active,withdrawn && decide (elapsed < 3))
  f 2 1 true true false 0 = (false,true,false) ∧ f 2 2 false false true 2 = (false,false,true) ∧
  f 1 1 true false true 3 = (true,false,false) := by decide

--@ 11539 11544 11546 11520 | 非急性一般产生者月量严格小于、同时存量可等于上限；从极小升小或大须及时书面变更 | 单一月公斤数和最高存量均已依法计入，排特殊和急性，由极小起，无保留身份限制
theorem generatorClass :
  let f := fun (month peak : Nat) =>
    let tiny := decide (month < 100 ∧ peak ≤ 1000)
    let small := !tiny && decide (month < 1000 ∧ peak ≤ 6000)
    (tiny,small,!(tiny || small),!tiny)
  f 99 1000 = (true,false,false,false) ∧ f 100 1000 = (false,true,false,true) ∧
  f 999 6000 = (false,true,false,true) ∧ f 1000 3000 = (false,false,true,true) ∧
  f 55 6001 = (false,false,true,true) := by decide

--@ 11544 11545 11546 | 急性量也并入总量，极小不得有任何急性量，少于一公斤仍可能令一般月总量达大户线 | 克数计，无特例、库存不超界、仅本月发生急性量、无其他极小排除
theorem countedAcute :
  let f := fun (other acute : Nat) =>
    (decide (other+acute < 100000 ∧ acute = 0),decide (other+acute ≥ 1000000 ∨ acute ≥ 1000))
  f 90000 1 = (false,false) ∧ f 999999 1 = (false,true) ∧
  f 999000 999 = (false,false) ∧ f 99000 0 = (true,false) := by decide

--@ 11546 | 极小资格计算中合规卫星积存只可从积存分母剔除，不可从当月产生量剔除 | 给定本月新增尚在卫星处，未重复计数，无急性与其他排除，选择允许的积存扣除
theorem satelliteError (generated satellite inventory : Nat) :
    ((generated < 100 ∧ inventory ≤ 1000) ∧ ¬ (generated+satellite < 100 ∧ inventory ≤ 1000)) ↔
    generated < 100 ∧ inventory ≤ 1000 ∧ 100 ≤ generated+satellite := by omega

--@ 11539 11710 | 大量普通原址九十日免存储证，指定特别回收分支一百八十日且最多二万公斤 | 只测两条路径，特别分支已满足材料类别、污染预防与正当外场回收，普通合规条件满足，排其他路径
theorem accumulation :
  let f := fun (special : Bool) (days kg : Nat) =>
    decide (days ≤ 90) || (special && decide (days ≤ 180 ∧ kg ≤ 20000))
  f false 90 20200 = true ∧ f false 91 3000 = false ∧ f true 180 20000 = true ∧
  f true 181 20000 = false ∧ f true 120 20001 = false := by decide

--@ 11540 11541 11542 11685 | 每周检查容器，记录与储罐检查记录按三年和终闭较晚，离职培训记录反取三年和退出监管较早 | 同日起算的假例，终闭与退出监管同日，按完整年，无执法延长；首项为整周是否至少检查一次
theorem retentionEnds :
  let f := fun (visits years close : Nat) =>
    (decide (visits ≥ 1),decide (years < max 3 close),decide (years < min 3 close))
  f 1 2 2 = (true,true,false) ∧ f 0 3 5 = (false,true,false) ∧
  f 1 2 4 = (true,true,true) ∧ f 2 5 4 = (true,false,false) := by decide

--@ 11518 11549 11576 | 国外进口者适用产生者规则和进口保密规定；设施接收仅州列废物首批另提前四周，后续同类同源免预告 | 限国外入麻州，同类同源且非首批为后续，其他预告另核，保密要求非一概不得披露
theorem importNotice :
  let f := fun (abroad stateOnly follow : Bool) (weeks : Nat) =>
    (abroad,abroad && stateOnly && !follow && decide (weeks < 4))
  f true true false 3 = (true,true) ∧ f true true true 1 = (true,false) ∧
  f true true false 4 = (true,false) ∧ f false true false 2 = (false,false) := by decide

--@ 11519 11538 | 未列名或为土地处置限制须判断特征，既有知识可替测法，另应合理期间提供主管索取且认为有关的资料 | 已过排除项，知识足作判断，未测后续成分认定与提交形式
theorem characterization :
  let f := fun (listed land checked knowledge asked relevant : Bool) =>
    ((listed && !land) || checked || knowledge,asked && relevant)
  f true true false false true true = (false,true) ∧ f false false false true true false = (true,false) ∧
  f true false false false false true = (true,false) ∧ f false true true false true true = (true,true) := by decide

--@ 11521 11570 | 交承运人须有号且持对应有效证，车辆识别装置与车身至少两面二英寸字样独立 | 限适用车辆部分，其他标识和反差等已合规，非自运
theorem vehicleMark :
  let f := fun (number license device : Bool) (sides inches : Nat) =>
    (number && license,device && decide (sides ≥ 2 ∧ inches ≥ 2))
  f true true true 2 1 = (true,false) ∧ f true false true 2 2 = (false,true) ∧
  f false true false 3 3 = (false,false) ∧ f true true true 2 2 = (true,true) := by decide

--@ 11522 11524 11576 | 备用设施也须符合收受资格，州内常规许可与初运前书面告知独立，不能交付时另指定或退回并记录上报 | 无临时及联邦特别分支，已核其他设施义务；两项输出分别为备用候选检查与均不可交付后的指令路径
theorem alternate :
  let f := fun (epa license notice replacement back logged : Bool) =>
    (epa && license && notice,(replacement || back) && logged)
  f true true false false true true = (false,true) ∧ f true false true true false false = (false,false) ∧
  f true true true false false true = (true,false) ∧ f true true true true false true = (true,true) := by decide

--@ 11524 11525 11527 11528 | 纸本联单主表及必要续页、登记者印前批准与启运减量证明各自独立 | 固定二〇二四年，取二〇一九年七月一日表制且其他项目齐备，分别检验登记印制者和产生者
theorem paperForms :
  let f := fun (main need extraPage approved certify : Bool) =>
    (main && (!need || extraPage) && certify,approved)
  f true true false true true = (false,true) ∧ f true false false false true = (true,false) ∧
  f true true true true false = (false,true) ∧ f true true true true true = (true,true) := by decide

--@ 11526 11537 | 第三联及时寄出仍可能触发异常报告，按初运接受至设施收件、转交与回邮三个间隔精确划界 | 固定二〇二四年普通六联纸本、无顺延，单批设施在收到第三十日寄出，手签回联按实际收到日，非现行联邦时限判断
theorem exceptionWindow (outbound post : Nat) :
    let received := outbound + 30 + post
    ((35 < received ∧ received ≤ 45) ↔ 5 < outbound + post ∧ outbound + post ≤ 15) ∧
    (45 < received ↔ 15 < outbound + post) := by
  dsimp
  constructor <;> omega

--@ 11535 11537 | 收到签回联晚于三十五日要联系，晚于四十五日要报告且外州另送当地；报告留存从到期日起 | 固定大户、历史普通六联纸本，按州规算，已迁移到电子联单的联邦要求另核，未决执法另加期
theorem returnCopy :
  let f := fun (elapsed years : Nat) (outside : Bool) =>
    (decide (elapsed > 35),decide (elapsed > 45) && outside,decide (elapsed > 45 ∧ years < 3))
  f 35 0 true = (false,false,false) ∧ f 36 0 false = (true,false,false) ∧
  f 46 2 true = (true,true,true) ∧ f 46 3 false = (true,false,false) := by decide

--@ 11530 11531 11532 11533 | 离场前包装标签标记缺一不可，小于等于一百一十九加仑加专文，张贴或向首运人提供任选 | 固定应贴标运输，法规其余条件足，不判断运输方式技术规范
theorem offSite :
  let f := fun (gallons : Nat) (packed label marked words placard offer : Bool) =>
    packed && label && marked && (decide (gallons > 119) || words) && (placard || offer)
  f 119 true true true false true true = false ∧ f 120 true true true false false true = true ∧
  f 119 true true true true true false = true ∧ f 120 true false true true true false = false ∧
  f 120 false true true true true true = false ∧ f 119 true true true true false false = false := by decide

--@ 11536 11535 | 大量外运双年报告逢偶年报上年；州独有乙丙类豁免，联邦监管乙丙类仍报，留存到期起三年 | 固定合规回收活动，无出口或其他豁免，年期不含执法延长
theorem biennial :
  let f := fun (year yearsSinceDue : Nat) (federal : Bool) =>
    (decide (year % 2 = 0),year - 1,federal,federal && decide (yearsSinceDue < 3))
  f 2026 2 true = (true,2025,true,true) ∧ f 2026 3 false = (true,2025,false,false) ∧
  f 2028 3 true = (true,2027,true,false) := by decide

--@ 11551 11552 11553 | 临时活动最长四十八小时，闭后限二十四小时且限准备运输目的；常设中心仅收废油或余漆可走二十一日推准 | 中心为独立案例，申请适式、无及时缺件或书拒、无另授权，期满后方可依赖；活动无闭后存放时目的无关
theorem collectionOptions :
  let f := fun (duration tailHours : Nat) (packing restricted : Bool) (elapsed : Nat) =>
    (decide (duration ≤ 48 ∧ tailHours ≤ 24) && (decide (tailHours = 0) || packing),restricted && decide (elapsed > 21))
  f 48 24 true true 22 = (true,true) ∧ f 49 0 false true 21 = (false,false) ∧
  f 45 24 false false 23 = (false,false) ∧ f 41 25 true true 30 = (false,true) := by decide

--@ 11552 11554 | 公共主办活动须聘持证运输人，家庭至活动运输免专车及联单另看司机训练和合规及二百公斤上限 | 公共活动受聘者与家庭送交者非同一角色，其余运输要求给定
theorem householdRoute :
  let g := fun (licensed trained compliant : Bool) (kg : Nat) =>
    (licensed,trained && compliant && decide (kg ≤ 200))
  g false true true 200 = (false,true) ∧ g true true true 201 = (true,false) ∧
  g true false true 199 = (true,false) ∧ g true true false 155 = (true,false) := by decide

--@ 11556 11557 11564 | 原址产生者内部运输不适用运输节，通过本州则要有效证、号、逐车装置、两类证明且训练须含随车人员 | 固定非豁免公路运输或仅内部运输，装置均随车，训练主张只限可能接触或随行员工，许可申请或续证时检查
theorem transitLicense :
  let f := fun (internal number license vehicle certification trained : Bool) =>
    internal || (number && license && vehicle && certification && trained)
  f true false false false false false = true ∧ f false true true true true false = false ∧
  f false true true false true true = false ∧ f false true true true true true = true := by decide

--@ 11558 11560 | 从产生者受领可凭有效本州号或联邦号，另须合格纸本或电子签章联单 | 非出口、非铁路水路，联单在承运人接受前提供；只核承运人受领，不替产生者豁免
theorem acceptance :
  let f := fun (stateID federalID paper electronic : Bool) =>
    (stateID || federalID) && (paper || electronic)
  f true false false true = true ∧ f false true true false = true ∧
  f false false true true = false ∧ f true true false false = false := by decide

--@ 11559 11477 | 危险废物燃料须随联单且全量交付；备用受领限紧急不能送原设施时，另可交指定下程人 | 固定合格联单已签分送，首项为是否有随车联单，其他受领人资格另足，非另指示情形
theorem routePaper :
  let f := fun (paper full primary backUp emergency next : Bool) =>
    paper && full && (primary || (backUp && emergency) || next)
  f true true false true false false = false ∧ f true true false true true false = true ∧
  f false true true false false false = false ∧ f true false false false false true = false ∧
  f true true false false false true = true := by decide

--@ 11561 11562 | 运单保存三年从首运接受起；期末仍在途的月报看本运输人收集月，零量仍报次月底 | 历史纸本、无延期、固定同年不跨十二月，零量以零示无运单，收集按当月或年内前月，三年按完整周年
theorem operatingMonth :
  let f := fun (collection reporting years : Nat) =>
    (collection ≠ 0 ∧ years < 3,collection = 0 ∨ collection = reporting,reporting + 1)
  f 7 7 2 = (True,True,8) ∧ f 7 8 3 = (False,False,9) ∧ f 0 8 0 = (False,True,9) := by
  simp

--@ 11565 11566 | 每事保险至少百万且可加额，另有至少一万且经核准足额的保证，不能互抵 | 新证或改证，保险不计抗辩费，核准含足额及其他条件，美元整数
theorem separateCover :
  let f := fun (insured ordered bond : Nat) (approved : Bool) =>
    (decide (insured ≥ max 1000000 ordered),approved && decide (bond ≥ 10000))
  f 1000000 0 10000 true = (true,true) ∧ f 2000000 1000000 9999 true = (true,false) ∧
  f 1000000 1200000 300000 true = (false,true) ∧ f 2000000 0 12000 false = (true,false) := by decide

--@ 11567 11569 | 随车指南和联系电话是持续义务，实际在途泄漏才触发主管、地方包括警消及产生者通知 | 固定适用公路车辆，其他联邦报告与指南内容均足，第二项为漏报
theorem guideAndNotice :
  let f := fun (guide contacts event state localAgencies generator : Bool) =>
    (guide && contacts,event && !(state && localAgencies && generator))
  f true true true true true false = (true,true) ∧ f false true false false false false = (false,false) ∧
  f true false true true true true = (false,false) ∧ f true true true true false true = (true,true) := by decide

--@ 11568 | 单车识别证效力以证年为限，次年申请另有十月至十一月窗口，当年增补可不另付申请费 | 不测试窗口端点；无其他指示，已领当年装置，日期为月日数，领证年按装置适用年
theorem deviceYears :
  let f := fun (issue use requestDate : Nat) (replacement : Bool) =>
    (decide (issue = use),decide (1001 ≤ requestDate ∧ requestDate ≤ 1130),replacement && decide (issue = use))
  f 2025 2026 1015 false = (false,true,false) ∧ f 2026 2026 1201 true = (true,false,true) ∧
  f 2026 2026 930 false = (true,false,false) := by decide

--@ 11572 11540 11539 11710 | 一般大量原址积存的许可排除和设施章明文排除在第九十日分离，超过九十日才由超期条款引存储设施身份 | 依法计日，九十日内按期转出，其他普通条件具足，排特别路径，第一项只核免存储证，第二项只核第501款第2项a
theorem ninetiethDay (days : Nat) :
   ((days ≤ 90 ∧ ¬ days < 90) ↔ days = 90) ∧
   ((¬ days < 90 ∧ ¬ (days > 90)) ↔ days = 90) := by omega

--@ 11572 11547 | 选择学术替代制度须有计划且守规才可援引设施章排除，只有选择书不够 | 合格主体已适式通知，排除仅限对应积存，非豁免全章
theorem academicPlan :
  let f := fun (elected plan complies : Bool) => elected && plan && complies
  f true false true = false ∧ f true true false = false ∧ f true true true = true ∧
  f false true true = false := by decide

--@ 11573 11575 11577 | 未获号的设施须申请，书面分析计划随申请，产生过程有变或外来品与联单不符要再评估 | 普通应许设施，重复评估另无定期触发，未测技术分析标准
theorem reassess :
  let f := fun (hasID plan changed offsite mismatch : Bool) =>
    (!hasID,!plan,changed || (offsite && mismatch))
  f true true false true true = (false,false,true) ∧ f false false true false false = (true,true,true) ∧
  f false true false false false = (true,false,false) := by decide

--@ 11578 11585 | 设施进场防护例外须主管同时认定无人畜伤害与无违规风险，具体设备免配另须书面无需认定，未获安保豁免的入口警示至少二十五英尺可见 | 主管分别判断；经营人已提出证明，固定警示其他条件合格，仅测例外及可读性
theorem independentWaivers :
  let f := fun (noInjury noViolation unneeded written : Bool) (feet : Nat) =>
    ((noInjury && noViolation) || decide (feet ≥ 25),unneeded && written)
  f true false true true 24 = (false,true) ∧ f true true true false 10 = (true,false) ∧
  f false true false true 25 = (true,false) ∧ f true false true false 24 = (false,false) := by decide

--@ 11580 11540 | 新人六个月内完成训练不等于未满六个月可独立工作；原址产生者的离职记录另可于退出监管时先止 | 仅新入场且分派管理任务，新人项为当前是否能独立工作，离职保留期对照同一离职日且无执法延期
theorem trainingDates :
  let f := fun (doneTraining : Bool) (months elapsed exitYr : Nat) =>
    (doneTraining,!doneTraining && decide (months > 6),decide (elapsed < 3),decide (elapsed < min 3 exitYr))
  f false 2 2 1 = (false,false,true,false) ∧ f false 7 1 4 = (false,true,true,true) ∧
  f true 6 3 5 = (true,false,false,false) := by decide

--@ 11581 11582 11583 11584 | 设施许可修订或协调员名册变化须复核，必要时即改，修订件另送法定接收者，潜在威胁亦须即行计划 | 属三十点五百章且无豁免，只取两项复核事件，无其他事由；修订项假设复核后确认确需修改且实际完成
theorem planRevision :
  let f := fun (license roster need revised danger : Bool) =>
    (license || roster,(license || roster) && need,revised,danger)
  f true false false false true = (true,false,false,true) ∧ f false true true true false = (true,true,true,false) ∧
  f false false false false true = (false,false,false,true) := by decide

--@ 11587 11591 11592 | 适格小量闭环回收按特别联单并留三年；非闭环极小自运一至十一款免一般收件路径，第十二款另适用 | 适格始端及末端均为小或极小，闭环要求往返均回收设施自有或经营车辆且实地回收，其他收件从场外，年限不含延长
theorem specialReceipt :
  let f := fun (fleet recycled tinySelf laterRule : Bool) (years : Nat) =>
    (fleet && recycled && decide (years < 3),!(fleet && recycled) && (!tinySelf || laterRule))
  f true true false false 2 = (true,false) ∧ f false false true false 1 = (false,false) ∧
  f false false false true 1 = (false,true) ∧ f true false false false 1 = (false,true) := by decide

--@ 11588 11589 | 散装重量恰差百分之十非显著，分件件数任一差异即显著；须记明并尝试核对 | 仅量差，实际接收，无拒收、余量或性质差异，基点和件数均为绝对差
theorem discrepancyEntry :
  let f := fun (bulk : Bool) (weight pieces : Nat) (marked : Bool) =>
    let significant := if bulk then decide (weight > 1000) else decide (pieces ≠ 0)
    (significant,significant && !marked)
  f true 1000 0 false = (false,false) ∧ f true 1001 0 false = (true,true) ∧
  f false 10 1 true = (true,false) ∧ f false 0 1 false = (true,true) := by decide

--@ 11589 11727 | 已收货且当日发现显著不符，仅走未解来信筛查漏掉第十五日内已解的持证人书面报告 | 同批、持证且受两条约束，按原文区分报告触发与无法核对来信；不判断一份文件能否满足两者或其他法规
theorem distinctLetters (significant licensed : Bool) (resolvedDay : Nat) :
    ((licensed = true ∧ significant = true) ∧ ¬ (significant = true ∧ 15 < resolvedDay)) ↔
    licensed = true ∧ significant = true ∧ resolvedDay ≤ 15 := by
  cases licensed <;> cases significant <;> simp

--@ 11594 11595 11596 | 原址与外来设施均记运营档至关闭或三年较晚，未结执法自动延长，计划另存至关闭认证完成 | 仅第二款所列记录，整年计，执法在期内启动且未结，未另令延长
theorem booksAndPlans :
  let f := fun (atSite delivered : Bool) (years closure : Nat) (certified pending : Bool) =>
    let covered := atSite || delivered
    (covered && (decide (years < max closure 3) || pending),covered && (!certified || pending))
  f true false 3 2 false false = (false,true) ∧ f false true 4 3 true true = (true,true) ∧
  f true false 2 1 true false = (true,false) ∧ f false true 4 2 true false = (false,false) := by decide

--@ 11597 11536 | 需证原址设施也报双年，进口批次需外国产生者名称地址，场外收受按产生者号细列 | 大量产生者自营的需证设施，限适用年及所列数据，三月一日为名义截止，未算顺延
theorem facilityReturn :
  let f := fun (year : Nat) (offsite imported : Bool) =>
    (decide (year % 2 = 0),offsite,imported)
  f 2024 false false = (true,false,false) ∧ f 2026 true false = (true,true,false) ∧
  f 2026 true true = (true,true,true) ∧ f 2025 false false = (false,false,false) := by decide

--@ 11598 11599 | 禁烟告示涵盖潜在或实际危险，未列举不免法定分析义务 | 分别固定适用危险类别和法定分析场合，第二项为未履行应分析义务；不涉及技术方法
theorem nonExhaustive :
  let f := fun (possible actual _listed assessed : Bool) => (possible || actual,!assessed)
  f true false false false = (true,true) ∧ f false true true true = (true,false) ∧
  f false false false true = (false,false) := by decide

def individualPeaks (a b c d : Nat) := max a c + max b d
def simultaneousPeak (a b c d : Nat) := max (a+b) (c+d)

--@ 11760 | 关闭估算逐种峰值移除成本与同期总额峰值完全相同，当且仅当有一期同时达到两种峰值，含并列 | 两种、两期涵盖全部可能状态、每单位成本固定且可加，其他费用相同，排除可零计情形
theorem equalPeak (a b c d : Nat) :
    individualPeaks a b c d = simultaneousPeak a b c d ↔
    (c ≤ a ∧ d ≤ b) ∨ (a ≤ c ∧ b ≤ d) := by
  unfold individualPeaks simultaneousPeak
  omega

--@ 11760 | 反向变动时同期总额算法低估额正好是两项峰谷差的较小值 | 两期假设同上，第一项先高后低，第二项先低后高，非负整数成本
theorem crossedPeak (a b c d : Nat) (left : c ≤ a) (right : b ≤ d) :
    individualPeaks a b c d = simultaneousPeak a b c d + min (a-c) (d-b) := by
  unfold individualPeaks simultaneousPeak
  omega

--@ 11760 | 同步与错峰两组库存的逐种可能量相同，法规估算均二，改取实际同期最大和则一与二有别 | 单位移除成本一，个别量以零与一示意，考察假想算法偏差而非实际作法
theorem peakExample :
  (∀ x : Nat, (x = 1 ∨ x = 0) ↔ (x = 0 ∨ x = 1)) ∧
  (∀ y : Nat, (y = 0 ∨ y = 1) ↔ (y = 0 ∨ y = 1)) ∧
  individualPeaks 1 0 0 1 = 2 ∧ individualPeaks 0 0 1 1 = 2 ∧
  simultaneousPeak 1 0 0 1 = 1 ∧ simultaneousPeak 0 0 1 1 = 2 := by
  exact ⟨fun _ => or_comm,fun _ => Iff.rfl,by decide,by decide,by decide,by decide⟩

--@ 11758 11760 11762 | 新私营设施须在全部财务前提达成后至少六十日方可接收，关闭与照护估算通胀调整分别在周年后三十日和前六十日 | 分别从各最后完成项起算的已过整日，末两项方向已固定、各自适用；无州或联邦主体豁免
theorem assuranceDates :
  let f := fun (submitted approved paid afterClose beforeCare : Nat) =>
    (decide (60 ≤ min submitted (min approved paid)),decide (afterClose ≤ 30),decide (beforeCare ≤ 60))
  f 70 60 59 30 60 = (false,true,true) ∧ f 61 60 70 31 50 = (true,false,true) ∧
  f 60 80 90 12 61 = (true,true,false) := by decide

--@ 11761 11763 11766 | 关闭和关闭后信托各自估算更动后六十日改附表，正文和认证必须匹配规定格式并替换括号内容 | 固定两种直接信托且均有变动，正文其余一致，受托人及其他条件齐备
theorem trustText :
  let f := fun (closeLag postLag : Nat) (filled certified : Bool) =>
    (decide (closeLag ≤ 60),decide (postLag ≤ 60),filled && certified)
  f 60 61 true true = (true,false,true) ∧ f 61 60 false true = (false,true,false) ∧
  f 40 40 true false = (true,true,false) := by decide

--@ 11761 11762 11763 11764 | 两设施合并持续担保仅核逐家足额会漏掉总额缺口，缺口恰在较大单户额至两户之和之间 | 各户独立担保按关闭估算加照护年费乘已定年限，固定无分期、无其他额外要求，工具合格，忽略通胀跨期
theorem pooledFunds (a b rateA rateB years pool : Nat) :
    let first := a + rateA * years
    let second := b + rateB * years
    ((first ≤ pool ∧ second ≤ pool) ∧ ¬ first + second ≤ pool) ↔
      max first second ≤ pool ∧ pool < first+second := by
  dsimp
  omega

--@ 11765 11767 | 通常突发事故责任保证每次三百万、年度六百万，纯责任保险可免管理合同，特别路径需基金实存等条件 | 单位百万美元，第三方损害不计抗辩费，无特批调整；备选资格已含该路径专门金额和形式，不假定基金存在
theorem alternativeFund :
  let f := fun (single annual : Nat) (insurance administrator existsFund eligible : Bool) =>
    (decide (single ≥ 3 ∧ annual ≥ 6) && (insurance || administrator),existsFund && eligible && administrator)
  f 3 6 true false true true = (true,false) ∧ f 3 5 false true true true = (false,true) ∧
  f 4 7 false true false true = (true,false) ∧ f 2 6 true false false false = (false,false) := by decide

--@ 11601 11602 11603 11611 | 一般关闭需书面计划、最少维护并符合设施类别要求；指定全清场情形仍须关闭及关闭后双重备用计划 | 固定受规危险废物设施，有关潜在留存条件由第617或649款给定，其他后续事项另核
theorem contingentPlans :
  let f := fun (written lowMaintenance specific special removeAll : Bool) =>
    (written && lowMaintenance && specific,special && removeAll)
  f true true false true true = (false,true) ∧ f false true true false true = (false,false) ∧
  f true true true true false = (true,false) ∧ f true true true true true = (true,true) := by decide

--@ 11604 11605 | 末次收受后清理九十日与总关闭一百八十日分开，未妥处污染物不能算完成；九十日延期须提前三十日且另有事由 | 延期项仅取必要门槛，其他申请及保护程序满足，第二日数为相同起点，无缩期或特殊例外
theorem closureWindows :
  let f := fun (first finalDay lead : Nat) (cleared necessary capacity year incompatible : Bool) =>
    (decide (first ≤ 90),decide (finalDay ≤ 180) && cleared,
     decide (lead ≥ 30) && (necessary || (capacity && year && incompatible)))
  f 90 180 29 true true true true true = (true,true,false) ∧
  f 91 179 30 false false true true true = (false,false,true) ∧
  f 85 181 40 true false false true true = (true,false,false) := by decide

--@ 11606 11607 11612 | 土地处置单元图件不迟于认证提交，关闭后六十日内双签；首末相关单元另自认证六十日内登记，收到登记件后三十日内交副本 | 图件包括向主管及卫生委报送，首末中任一，认证提交与认证日同日，土地所有人收件时点独立
theorem deeds :
  let f := fun (plat certify recordAfter copyAfter : Nat) (both : Bool) =>
    (decide (plat ≤ certify ∧ certify ≤ 60) && both,decide (recordAfter ≤ 60 ∧ copyAfter ≤ 30))
  f 45 45 60 30 true = (true,true) ∧ f 46 45 60 30 true = (false,true) ∧
  f 45 61 47 31 true = (false,false) ∧ f 30 60 61 15 true = (true,false) := by decide

--@ 11609 11610 11614 | 留有残余进入关闭后照护，默认三十年，实际缩期须另获准，期满六十日内另交双签证明 | 已达完成关闭，未延长，固定主管确信安全且程序其余齐，附加条件全足，缩期输入不超三十年
theorem postCare :
  let f := fun (remaining allClosed requested granted : Bool) (shorter lag : Nat) =>
    (if remaining then (if allClosed && requested && granted then shorter else 30) else 0,
     remaining && decide (lag > 60))
  f true true true false 10 61 = (30,true) ∧ f true true true true 15 60 = (15,false) ∧
  f true false true false 20 60 = (30,false) ∧ f false false false false 0 61 = (0,false) := by decide

--@ 11610 11613 | 缩期须所有单元关闭，后手去除残余同样须申请且核土地使用限制，登记依据另要书面核验 | 固定均有申请、程序及其他条件齐，前两项仅测可准，第三项固定实际去除后能否依本条登记
theorem laterOwner :
  let f := fun (closed protectedUse sufficient approved verified : Bool) =>
    (closed && sufficient,protectedUse,protectedUse && approved && verified)
  f true false true false false = (true,false,false) ∧ f true true true true false = (true,true,false) ∧
  f true true false true true = (false,true,true) := by decide

--@ 11452 11453 11459 | 本应属危险废物者合规再利用才走专轨，失合规转一般规则，合规许可也必须履行明引的通知义务 | 固定须许可且已申请在该分支，非危物排除，未含处置或第202款3等特别情形；第二项取失合规回转
theorem recyclingBoundary :
  let f := fun (hazard recycle conditions notice : Bool) =>
    (hazard && recycle && conditions && notice,hazard && recycle && !(conditions && notice))
  f false true true true = (false,false) ∧ f true true true false = (false,true) ∧
  f true true false true = (false,true) ∧ f true true true true = (true,false) := by decide

--@ 11454 11455 11469 | 非豁免甲类公司外送须负责人获授权且认证，预存另述设施，接收者资料另附 | 固定甲类产生者，其他一般资料完整，非豁免，申请类别已选
theorem recyclingForm :
  let f := fun (officer authorized certified store facility recipients : Bool) =>
    officer && authorized && certified && (!store || facility) && recipients
  f true true true false false true = true ∧ f true false true true true true = false ∧
  f true true true true false true = false ∧ f true true true false true false = false ∧
  f true true false true true true = false := by decide

--@ 11456 11457 11470 | 异地收受甲类加等强安保与检查，来源变更仅在导致管理或许可改变等时须即报；未经许可移转仍违规 | 甲类持证，固定只变来源，安保可用等强替代，未测其他撤证依据
theorem offSiteDuties :
  let f := fun (outside standard equivalent inspections affects transfer : Bool) =>
    (!outside || ((standard || equivalent) && inspections),affects,transfer)
  f true false true true true false = (true,true,false) ∧ f true true false false false false = (false,false,false) ∧
  f false false false false false true = (true,false,true) := by decide

--@ 11460 11461 11462 | 甲类商品替代排除处置、能量回收及投机积存，乙一按拟作或已作处置，余归丙类 | 固定受规、只有本项甲类资格可能，无供能意图和事实、无其他乙类，处置标志限拟作与实际一致；只测互斥情形
theorem residualCategory :
  let f := fun (substitute disposal speculative : Bool) =>
    let a := substitute && !disposal && !speculative
    (a,disposal,!(a || disposal))
  f true false false = (true,false,false) ∧ f true true false = (false,true,false) ∧
  f true false true = (false,false,true) ∧ f false false false = (false,false,true) := by decide

--@ 11466 11467 | 极小产生者非急性甲类月外运二百公斤内免手续仍要满足专项标准，非豁免异州去向另核当地权源及列名 | 各取甲类一条路径，免申请仅免本项，外州仅走第222款第1项c，数量已核净值，排除其他豁免
theorem classARoutes :
  let f := fun (tiny performance authorized named : Bool) (kg : Nat) =>
    (tiny && performance && decide (kg ≤ 200),authorized && named)
  f true true true false 200 = (true,false) ∧ f true true true true 201 = (false,true) ∧
  f true false false false 150 = (false,false) ∧ f false true true true 199 = (false,true) := by decide

--@ 11468 11486 11487 | 普通甲类在专运合规时有替代路径，规格油运输仍须持证，废油及非规格油交付另核承运号与证 | 第一项排除规格油，第三项仅核产生者交付该承运人的号证，车辆等另足
theorem transporterRoutes :
  let f := fun (licensed onlyA compliant number : Bool) =>
    (licensed || (onlyA && compliant),licensed,licensed && number)
  f false true true true = (true,false,false) ∧ f true false false false = (true,true,false) ∧
  f false false true true = (false,false,false) ∧ f true false true true = (true,true,true) := by decide

--@ 11472 11473 | 属乙一须列举、未用过且通常用于土地才走特项，申请异址另报地点并列全部产生人 | 已按处置目的使用，第二项仅核申请材料，不因资料合格即入专轨
theorem landUseApplication :
  let f := fun (listed unused usual producers differs place : Bool) =>
    (listed && unused && usual,producers && (!differs || place))
  f true true true true true false = (true,false) ∧ f false true true true false false = (false,true) ∧
  f true false true false true true = (false,false) ∧ f true true false true true true = (false,true) := by decide

--@ 11475 11476 11478 11479 | 产生者拟向最终使用者要约即入乙二营销分支，联单、相对人号证与证明不同于实际许可或完整通常合规 | 固定第244款4适格者有出售意愿，未作中间处理，第一项为活动授权，第二项为营销时材料和联单同时齐
theorem fuelOffer :
  let f := fun (permit general direct manifest recipients certificates : Bool) =>
    (permit || general,manifest && (!direct || (recipients && certificates)))
  f true false true true false true = (true,false) ∧ f false true true true true true = (true,true) ∧
  f false false false true false false = (false,true) ∧ f true false true false true true = (true,false) := by decide

--@ 11480 11481 11482 | 乙二水泥窑所在市镇人口严格小于五十万且须合规；自用申报与非营销他料处理的持证或临时资格分开 | 三种独立主体，人口取最近普查，原址申请固定第246款4身份，其他材料另足；第三者非自制非运输非燃用
theorem authorizedRoles :
  let f := fun (population : Nat) (compliant ownForm license standards interim : Bool) =>
    (decide (population < 500000) && compliant,ownForm,interim || (license && standards))
  f 500000 true true true true false = (false,true,true) ∧ f 499999 true false true false false = (true,false,false) ∧
  f 400000 false true false false true = (false,true,true) := by decide

--@ 11463 11464 | 总卤素一千起有混合推定，四千表限只在已确认属再生油燃料后才用，不能直接以表限替代推定 | 固定非变压器油，数值按整数百万分比，其他项目均合格，主管认定推翻后才进入表格检验，排个案从严
theorem fuelPresumption :
  let f := fun (ppm : Nat) (rebutted : Bool) =>
    let excluded := decide (ppm ≥ 1000) && !rebutted
    (excluded,!excluded && decide (ppm ≤ 4000))
  f 999 false = (false,true) ∧ f 1000 false = (true,false) ∧ f 4000 true = (false,true) ∧
  f 4001 true = (false,false) := by decide

--@ 11484 11485 11489 | 乙三特别许可或一般合规是两条途径；规格油另有三种资格，非再生油燃料的废油不直接归入 | 分测乙三受规活动与规格油资格，固定不涉修复物等例外，未核设备与地点附加要求
theorem distinctOil :
  let f := fun (b3 general isSpec ordinary classA performance : Bool) =>
    (b3 || general,isSpec && (ordinary || classA || performance))
  f true false false true false false = (true,false) ∧ f false false true false false true = (false,true) ∧
  f false true true false true false = (true,true) ∧ f false true true false false false = (true,false) := by decide

--@ 11488 11490 11491 11492 | 产生者仅向有权者要约也可能是营销人，非规格油许可须附相对人审批和证明，未抄入证内的标准照适用 | 固定非规格油营销路线，有效一般证或有效该项许可始可进行；申请完整、持证合规及活动授权分别测
theorem marketPermission :
  let f := fun (offer approved certificates license permit duties : Bool) =>
    (offer,approved && certificates,license || permit,!permit || duties)
  f true true false false false false = (true,false,false,true) ∧
  f true true true false true false = (true,true,true,false) ∧
  f true false true true false true = (true,false,true,true) := by decide

--@ 11493 11494 | 规格油转售申请若供货人兼营销须注明及列许可；不得订约收禁收油料，实得另即报 | 固定外来规格油，通用供货人资料及其余条件已足，禁收类别已给定，订约与实际占有独立
theorem supplyContracts :
  let f := fun (both identified reference contract possession : Bool) =>
    (!both || (identified && reference),contract,possession)
  f true true false true false = (false,true,false) ∧ f true true true false true = (true,false,true) ∧
  f false false false true true = (true,true,true) := by decide

--@ 11495 11496 11497 11498 | 非规格油原址申请与外来申请同核空气批准，后者加营销者及证明，原址仍限获批油料，外来禁收品占有要即报 | 两条路径分案，不含取暖器，其他申请条件已足；分别输出申请门槛、原址限项和外来即报
theorem separateSources :
  let f := fun (air roster cert fuelAuthorized banned : Bool) =>
    (air,air && roster && cert,fuelAuthorized,banned)
  f true false true true false = (true,false,true,false) ∧ f true true true false true = (true,true,false,true) ∧
  f false true true false false = (false,false,false,false) := by decide

--@ 11500 11501 11502 | 乙四产生者许可不当然授权收其他类别；原址非投机积存限一年，外州特定去向还须指定或同等授权与双书面通知 | 固定仅乙四证、无相关他证，外州仅第272款第1项c，历月整计，双通知合并给定
theorem metalGenerator :
  let f := fun (otherReceipt speculative designated state notified : Bool) (months : Nat) =>
    (!otherReceipt,!speculative && decide (months ≤ 12),(designated || state) && notified)
  f true false false true true 12 = (false,true,true) ∧ f false true true false false 10 = (true,false,false) ∧
  f false false true false true 13 = (true,false,true) := by decide

--@ 11503 11504 | 乙四运输人可送常规持证或专项许可路线，专项申请须详述第六项对应合规，可用终品回归贸易免联单 | 仅测既有证与申请材料、联单三个条件；排其他免单及其他资料欠缺
theorem shipmentDetails :
  let f := fun (license permit described usable returned : Bool) =>
    (license || permit,described,!(usable && returned))
  f true false false true true = (true,false,false) ∧ f false false true true false = (false,true,true) ∧
  f false true true false false = (true,true,true) := by decide

--@ 11505 11506 | 乙四原址回收或收受外来并存放均入专项程序，申请要合规说明 | 固定选择专项路径而无一般证，意图与行为一致，获证后未写入条件也有约束，后项只查说明
theorem processScope :
  let f := fun (recycle external store describe : Bool) =>
    (recycle || (external && store),(recycle || (external && store)) && !describe)
  f true false false false = (true,true) ∧ f false true true true = (true,false) ∧
  f false true false false = (false,false) := by decide

--@ 11507 11377 | 废铅酸电池依法走第280款则排出通用路线，开放或泄漏回一般监管，拟回收且不预存另须丙类证 | 假定为危险废物，第三项只看有资格作乙五的完整电池，已明确回收意图
theorem batteryBranch :
  let f := fun (handled openCase leaking stored : Bool) =>
    (handled,openCase || leaking,handled && !(openCase || leaking || stored))
  f true false false false = (true,false,true) ∧ f true false false true = (true,false,false) ∧
  f false true false false = (false,true,false) ∧ f false false true false = (false,true,false) := by decide

--@ 11509 11510 11511 | 丙类回收授权不替代产生与运输两套角色义务 | 固定三重角色，第一项核专项证或通常路径，第二项核产生与运输章节均足
theorem multipleRoles :
  let f := fun (permit general generate transport : Bool) =>
    (permit || general,generate && transport,(permit || general) && generate && transport)
  f true false true false = (true,false,false) ∧ f false true true true = (true,true,true) ∧
  f false false true true = (false,true,false) ∧ f true false false true = (true,false,false) := by decide

--@ 11512 11513 11514 11515 11516 | 丙类异地预存、直入与纯原址的权限有别；直入交无预存说明，原址交不宜全封闭解释 | 每案来源单一，完整通常路径或第296及298各自有效证；材料项以申请专项时为准，不认为有表即获证
theorem recyclingPlace :
  let f := fun (external store full direct localCert : Bool) =>
    (full || (if external then !store && direct else localCert),external && !store,!external)
  f true true false true false = (false,false,false) ∧ f true false false true false = (true,true,false) ∧
  f false false false true false = (false,false,true) ∧ f false true false false true = (true,false,true) ∧
  f true true true false false = (true,false,false) := by decide

--@ 11514 11735 11739 | 丙类直入专项与一般设施的普通草案评论期及听证提前公告分别适用，三十日与二十一日不能互换 | 分属两类独立程序，听证仅测最低预告，非把第837款强加给专项，固定听证已排期且无另行期限
theorem distinctHearingNotice (comment lead : Nat) :
    ((30 ≤ comment ∧ 21 ≤ lead) ∧ ¬ (45 ≤ comment ∧ 30 ≤ lead)) ↔
    30 ≤ comment ∧ 21 ≤ lead ∧ (comment < 45 ∨ lead < 30) := by omega

--@ 11485 | 州内应对行动产生的合格含油修复物可由产生者依四十章程序并合接收证另管，但保护性强制决定优先 | 仅第2项州内两端，固定本身不属其他危险废物、无第三项与未容器化其他规定，检验替代通道
theorem alternativeOil :
  let allowed := fun (procedure facility30 facility19 overrideByAgency : Bool) =>
    procedure && (facility30 || facility19) && !overrideByAgency
  allowed true true false false = true ∧ allowed true false true true = false ∧
  allowed false true true false = false ∧ allowed true false true false = true := by decide

-- 以下 310 CMR 19，除非另列，固定不享选址豁免。
--@ 11150 11160 11161 | 受托处置适用禁令，地点整体获批仍须废物种类匹配；选址豁免保留第017项约束 | 前端为无豁免订约处置，下游为同时经营且直接处置的获豁免设施，后例只核第017项是否仍适用
theorem contractApproval :
  let f := fun (contract location kind siteExempt disposal : Bool) =>
    (contract && (!location || !kind),siteExempt && disposal)
  f true true false true true = (true,true) ∧ f true false true false true = (true,false) ∧
  f true true true true true = (false,true) ∧ f false true false true false = (false,false) := by decide

--@ 11151 11160 | 一项适用被判无效不拖累可独立实施的其他项，二十一E指令救济行动不另需第十九章授权 | 非选址豁免，原本需增证，独立性已判定，受无效影响的原项不参与第二项判断
theorem directedResponse :
  let f := fun (invalid independent response directed : Bool) =>
    ((!invalid || independent) && !(response && directed))
  f true true true false = true ∧ f true true true true = false ∧
  f true false false false = false ∧ f false false false true = true := by decide

--@ 11152 11354 | 六日以下含六与七日以下不含七在整数计期下始终同选开门日算法 | 排除其他规定，给定相同的次日起算、开门日序列、顺延后自然日结果
theorem calendarEquivalent (duration business calendar : Nat) :
    (if duration ≤ 6 then business else calendar) =
    (if duration < 7 then business else calendar) := by split <;> split <;> omega

--@ 11154 | 持部门证件入场检查不需预告，通常须控制人同意，紧急或已有许可令等授权可免同意 | 固定合理时段、适格人员、场地及目的，仅限第1项同意问题，其他法律权源另核
theorem entryCondition (consent authority emergency : Bool) :
    (consent || authority || emergency) = true ∧ consent = false ↔
      consent = false ∧ (authority = true ∨ emergency = true) := by
  cases consent <;> cases authority <;> cases emergency <;> decide

--@ 11155 11156 11157 11158 | 及时真实的呈件仍须合格签署，内部记录误导、设备篡改和交件违约各自可单独成立 | 同一设施的三份独立对象，固定记录设备均属义务范围；其余完整性、及时性及认证已足，期限已含主管另定
theorem submissionControls :
  let f := fun (accurate timely signed misleading tampered : Bool) =>
    (!(accurate && timely && signed),misleading,tampered)
  f true true false false false = (true,false,false) ∧
  f true true true true false = (false,true,false) ∧ f true true true false true = (false,false,true) ∧
  f true false true false false = (true,false,false) ∧ f false true true true true = (true,true,true) := by decide

--@ 11159 11168 11182 | 有益利用与潜在危害不显著均须证明，可采外源可信证据；普通设施申请另列法律、财务利益及运营责任者 | 前两输出为有益利用申请人应证事实与另证可采性，末项为同一人列报的普通设施申请，非推定认可
theorem claimantProof :
  let f := fun (useful minimal credible competent legal financial operational : Bool) =>
    (useful && minimal,credible && competent,legal || financial || operational)
  f true false true true false true false = (false,true,true) ∧
  f true true true false false false false = (true,false,false) ∧
  f false true false true false false true = (false,false,true) := by decide

--@ 11165 | 过渡期后旧证较密则保留，另有从严间隔两者共同制约，普通检查其他义务不因旧证而去 | 限此前已发证的适用设施，正数同单位均匀检查间隔，从严间隔已经依法确定；只比较间隔
theorem inspectionInterval (old base strict next : Nat) :
    next ≤ min (if old < base then old else base) strict ↔
    next ≤ old ∧ next ≤ base ∧ next ≤ strict := by split <;> omega

--@ 11163 11167 11216 | 填埋场封场后用途的两项程序列举在且仅在覆盖层与附属物条件恰一命中时字面交叉，依专条限缩推定路径后消失 | 仅比较第029项第2与3款扣除互指例外前的列举；专条第016及143要求书面同意；固定非转运站、无其他酌定归类
theorem coverCross (onCover affects : Bool) :
    let written := onCover || affects
    let listed := !affects || !onCover
    let residual := listed && !written
    (written = true ∧ listed = true ↔ onCover ≠ affects) ∧
    (residual = true ↔ onCover = false ∧ affects = false) ∧
    (written && residual) = false := by cases onCover <;> cases affects <;> decide

--@ 11163 11167 11171 11216 | 仅因符合推定列举而在单支案免书面许可，会放入即便提前四十五日两端申报也未获必需书面同意的用途 | 表中先列误读再列专条，封场填埋场已交使用计划，固定无否决或补件信、无物理改造，已过完整审查期，无其他许可障碍
theorem noLetter :
  let f := fun (cover affects written : Bool) (lead : Nat) =>
    let pres := (!cover || !affects) && decide (45 ≤ lead)
    (pres || written,if cover || affects then written else pres)
  f true false false 46 = (true,false) ∧ f false true false 46 = (true,false) ∧
  f true true false 46 = (false,false) ∧ f false false false 46 = (true,true) ∧
  f true false true 46 = (true,true) := by decide

--@ 11167 11171 | 生产设备微调与行政变更均有事前四十五日、部门来信及完工后补件关口，无物理变更可免末项 | 核定走推定程序，固定双方同日收件，主管函指不适用或要求补件，首项为完成后合规复核，次项为逾期补件
theorem minorChange :
  let f := fun (lead report : Nat) (letter physical : Bool) =>
    (decide (lead ≥ 45) && !letter && (!physical || decide (report ≤ 45)),
      physical && decide (report > 45))
  f 44 45 false true = (false,false) ∧ f 45 46 false false = (true,false) ∧
  f 46 46 false true = (false,true) ∧ f 46 44 true true = (false,false) ∧
  f 46 45 false true = (true,false) := by decide

--@ 11153 11162 11166 11175 11176 | 转运站看许可日收拆建废物量是否满五十吨，营运证与一般认证分途；新建与持变更证的改造不能同免书面施工，许可条件也须守 | 非拆建站新建仍须施工证，改造仅测第041项列举；按新建已获许可或属有变更证的改造，营运另测，未放弃其余授权
theorem transferClass :
  let f := fun (capacity : Nat) (newBuild operating certified conditions : Bool) =>
    let cd := decide (capacity ≥ 50)
    (newBuild || cd, if cd then operating else certified,
      conditions && (if cd then operating else certified))
  f 49 true false true true = (true,true,true) ∧
  f 49 false true false true = (false,false,false) ∧
  f 50 false true false false = (true,true,false) ∧
  f 50 false false true true = (true,false,false) := by decide

--@ 11167 11172 11178 | 普通站收购另交移转认证，收购后认证与计划改造前认证须择早，若相隔不足六十日仅守收购上限会放迟件 | 固定适格有效证，移转认证在收购时已完成，不替代本认证；无更早五年、历史或其他期限。起点为收购日，改造至少三十日后，临界日均开门
theorem earlierCertificate (change : Nat) (h : 30 ≤ change) :
    (∃ file : Nat, file ≤ 30 ∧ ¬ (file ≤ 30 ∧ file + 30 ≤ change)) ↔
      change < 60 := by
  constructor
  · rintro ⟨file,hf,hl⟩
    omega
  · intro hlt
    exact ⟨30,by omega,by omega⟩

--@ 11172 11178 11181 | 普通转运站有效认证后证内届满日失效；特定担保要求仍能阻却移转及营运 | 陈述移转认证已申交且其他记载真实，分别核认证的期限效果与受让人担保门槛；担保需足额且持续
theorem transferee :
  let f := fun (validAtFiling validForm required maintained : Bool) =>
    (validAtFiling && validForm,!required || maintained)
  f true true true false = (true,false) ∧ f false true false false = (false,true) ∧
  f true true true true = (true,true) := by decide

--@ 11169 11170 | 通常许可与修改均有终局决定起三十日救济，未出临时决定的修改申请人漏二十一日请求即放弃；单提起诉讼不使通常许可自动停止 | 其他程序、诉权已足，固定修改申请人不服；请求成功后按另发终局算，普通许可未另定效期，仅以准予停止为例外
theorem judicialPath :
  let f := fun (requestDays finalDays : Nat) (stay : Bool) =>
    (decide (finalDays ≤ 30),decide (requestDays ≤ 21 ∧ finalDays ≤ 30),!stay)
  f 22 29 false = (true,false,true) ∧ f 21 30 true = (true,true,false) ∧
  f 21 31 false = (false,false,true) := by decide

--@ 11152 11169 | 起诉前五日预告按开门日计，终局后三十日按日历计再顺延，仅按自然日会误放的充要条件为日数差额超过余量 | 同一终局普通许可，已依式给适格机关，给定最晚可诉日与预告次日起至该日的计数，末日开门，假定第五个开门日可以起诉
theorem noticeDeficit (days offices : Nat) (h : offices ≤ days) :
    (5 ≤ days ∧ ¬ (5 ≤ offices)) ↔ (5 ≤ days ∧ 5 + (days - offices) > days) := by omega

--@ 11169 | 通常许可听证公告不足二十一日即失一项，行政中未及时提出的问题仍有重大且尽责不能提出或环境关键例外 | 前一判断仅对已排期听证，后一为独立诉中事项保留检验，按关键性独立分支读，非保证受理
theorem retainedIssue :
  let f := fun (lead : Nat) (preserved material diligence critical : Bool) =>
    (decide (lead ≥ 21),preserved || (material && diligence) || critical)
  f 20 false true true false = (false,true) ∧ f 21 false true false false = (true,false) ∧
  f 21 false false false true = (true,true) ∧ f 20 true false false false = (false,true) := by decide

--@ 11173 11177 11186 | 三类对象分别或共同列为追究对象需看违法性质及处罚条件；撤销等另需威胁认定与听证 | 固定三人不同，主管处罚已评定，前项只问所选对象组合是否非空且属本项授权，并非法定必行；其他依据另论
theorem threatHearing :
  let f := fun (againstOwner againstOperator holder ownerDuty permitScope threat hearing : Bool) =>
    ((againstOwner || againstOperator || holder) && (!(againstOwner || againstOperator) || ownerDuty)
      && (!holder || permitScope),threat && hearing)
  f true false false true false true false = (true,false) ∧
  f false true true true false false true = (false,false) ∧
  f true true true true true true true = (true,true) ∧
  f false false true false true true true = (true,true) ∧
  f true true false false true false false = (false,false) := by decide

--@ 11174 11168 | 新建或扩建填埋场与燃烧设施、处置外处理设施审核标准分流；身份材料完整不能抵标准缺项 | 顺序为填埋、燃烧、处理，通项除第十二项外已足，均走第032项，第十二项缺失在处理分支可不影响，未判准许
theorem criteriaSplit :
  let f := fun (identity a12 b c d : Bool) =>
    (identity && a12 && c && d, identity && a12 && b, identity && b)
  f true false true true true = (false,false,true) ∧ f true true false true true = (true,false,false) ∧
  f true true true true false = (false,true,true) ∧ f false true true true true = (false,false,false) := by decide

--@ 11183 11172 | 特别废物接受前四十五日新要求，若与普通站三十日改造同日生效，要同时满足两关；特定排除仅移去前者 | 固定第061项第3款、非第4款，指定排除来自第2款；改造另需普通站认证，该项材料及双方送达已足，未推单一表单通用
theorem overlappingSubmissions (lead : Nat) (excluded : Bool) :
    (30 ≤ lead ∧ ¬ ((excluded = true ∨ 45 ≤ lead) ∧ 30 ≤ lead)) ↔
    excluded = false ∧ 30 ≤ lead ∧ lead < 45 := by
  cases excluded <;> simp <;> omega

--@ 11184 11181 | 示范证初期不超过两年，再申请至多获准续两次各一年；如要求担保，单备清场费用不足以担保研究完成 | 限已足额且连续有效的普通担保和固定同址许可，按整年、无提前撤回、每次满额续算，申请中不当已批准
theorem demonstration :
  let f := fun (renewals : Nat) (required removal study : Bool) =>
    (2 + min 2 renewals,!required || (removal && study))
  f 0 true true false = (2,false) ∧ f 2 true true true = (4,true) ∧
  f 1 false false false = (3,true) ∧ f 3 true false true = (4,false) := by decide

--@ 11185 | 法定要求不可依本条变通，独特负担、等效保护、公益与规范宗旨均须顾及，另加论证仅在要求时检验 | 适时适式，额外两项分别指无合理替代与压倒公益，固定其余门槛，非必准
theorem varianceEvidence :
  let f := fun (statutory burden equal interest alternatives need altProof needProof : Bool) =>
    !statutory && burden && equal && interest && (!alternatives || altProof) && (!need || needProof)
  f false true true true false false false false = true ∧
  f false true true true true false false true = false ∧
  f false true true true true true true false = false ∧
  f true true true true true true true true = false ∧
  f false true true true true true true true = true := by decide

--@ 11187 | 每日独立违反时，逐日行政罚区间能推出总额区间，反向不保逐日合规 | 两日分别确实决定行政处罚，固定一项持续违反，按本项未调整面额，不含其他罚和裁量
theorem dailyFine (first second : Nat) :
    ((100 ≤ first ∧ first ≤ 25000 ∧ 100 ≤ second ∧ second ≤ 25000) →
       200 ≤ first + second ∧ first + second ≤ 50000) ∧
    (∃ x y : Nat, 200 ≤ x + y ∧ x + y ≤ 50000 ∧ x > 25000 ∧ 100 ≤ y) := by
  exact ⟨by omega,⟨25001,100,by decide⟩⟩

--@ 11188 | 回收比例不足的两条特别接收途径均要预告批准，混装另需通知与防重犯，通常收受方拒收另看合理期内替代 | 仅按第083项文字，固定材料通常可回收且例外事实均已查明，未补写第038项引号对应的比例义务，也不排其他禁令
theorem recyclingException :
  let f := fun (prior mixed warned prevention refusal alternative : Bool) =>
    prior && ((mixed && warned && prevention) || (refusal && !alternative))
  f true true true false false false = false ∧ f true true true true false true = true ∧
  f true false false false true false = true ∧ f true false false false true true = false ∧
  f false true true true true false = false := by decide

--@ 11189 11190 11193 | 入地填埋按一般与专章叠加，普通申请表不足以替代地质研究及概念封场计划；跑道不足万英尺须列距离 | 适格填埋场，无有益利用明示豁免；其他材料齐，首项核专章适用，后二项分别核主件与附项
theorem additionalPlan :
  let f := fun (land general study closure : Bool) (runway : Nat) =>
    (land,general && (!land || (study && closure)),land && decide (runway < 10000))
  f true true false true 9999 = (true,false,true) ∧ f true true true true 10000 = (true,true,false) ∧
  f true false true true 3500 = (true,false,true) ∧ f true true true false 7500 = (true,false,true) := by decide

--@ 11153 11191 11179 11213 | 定义上的封场与完成认定日不可直接等同，先批后续监测计划的事实分支会令定义先成立 | 第102项一般引入第006项定义，假设语境未另指；定期义务起算仍按第140项，非断言实务允许先批；第045项一般完成标准与书面认定一致
theorem closedDefinition (written monitorPlan : Bool) :
    let broad := written || monitorPlan
    ((broad ≠ written) ↔ (written = false ∧ monitorPlan = true)) ∧
    ((written && !broad) = false) := by cases written <;> cases monitorPlan <;> decide

--@ 11192 11222 | 填埋场有特定情况可加设计要求，收市政固废还可特令合联邦准则；处理场就新发情况另可命监测 | 前二项与第三项分别为两处设施，特定需要、情况与必要性由主管认定，均为本项权限，非法定必作
theorem specialOversight :
  let f := fun (siteConcern municipal arisen necessary : Bool) =>
    (siteConcern,municipal,arisen && necessary)
  f false true true false = (false,true,false) ∧ f true false true true = (true,false,true) ∧
  f true true false true = (true,true,false) := by decide

--@ 11195 11197 11199 | 两组件检验分别量化可复现仍不替代运行及封场后防地下水污染和沉降后持续隔离 | 固定两组件各用一种材料，其余组件与功能达标，逐一核质保、覆盖和防护的必要项
theorem assessedMaterials :
  let f := fun (liner cap covered subsidence active after : Bool) =>
    (liner && cap,covered && subsidence,active && after)
  f false true true true true true = (false,true,true) ∧
  f true true true false true true = (true,false,true) ∧
  f true true true true true false = (true,true,false) := by decide

--@ 11198 11200 11201 | 地下水防护替代须证明等效，终盖替代另有场址评估决定路径，部件豁免却排市政垃圾与焚烧灰 | 仅替代设计审批的本项资格，假设两系统等效证明状态相同，已书面申请且已证明部件非必要，终盖材料另合限值
theorem distinctAlternatives (equiv site municipal ash : Bool) :
    let groundwater := equiv
    let finalCap := equiv || site
    let waiver := !(municipal || ash)
    (finalCap = true ∧ groundwater = false ∧ waiver = false ↔
      equiv = false ∧ site = true ∧ (municipal = true ∨ ash = true)) := by
  cases equiv <;> cases site <;> cases municipal <;> cases ash <;> decide

--@ 11202 11223 11203 | 雨水标准列举阶段中填埋场含停运后，处理场只列建设运营；填埋直接排放例外按州证加联邦证读 | 两种场各自合用途假定，第三输出限填埋场实际污染径流直接排至地表水，文内转引疑点另列，未认其他期间可随意排放
theorem dischargePermits :
  let f := fun (postOperation adverse state federal : Bool) =>
    (adverse,!postOperation && adverse,state && federal)
  f true true true false = (true,false,false) ∧ f false true false true = (true,true,false) ∧
  f false false true true = (false,false,true) ∧ f true false false false = (false,false,false) := by decide

--@ 11204 11208 11193 | 填埋气回收建造另申许可，场图只引特定子项，回收设施不能免州与联邦空气合规证明 | 固定第121项申请、已列基准及界址，核监测点与第九项，未列跑道不单因第121项转引而缺；对照填埋场普通申请近跑道分支
theorem recoveryApplication :
  let f := fun (monitors ninth runway state federal : Bool) =>
    (monitors && ninth,monitors && ninth && runway,state && federal)
  f true true false true true = (true,false,true) ∧
  f false true true true false = (false,false,false) ∧
  f true true true false true = (true,true,false) := by decide

--@ 11205 11211 11212 | 三类监测系统完整仍可能漏主管指定媒体，仪器发现损坏后十四日内书面告知与下轮前修好独立 | 固定已交修复计划，介质额外指定且到期，限仪器损坏，按整日事件不同于采样日时刻先后，等时不算在前
theorem environmentalRound :
  let f := fun (ground surface gas other : Bool) (notification repair sampling : Nat) =>
    (ground && surface && gas,ground && surface && gas && other,decide (notification ≤ 14),decide (repair < sampling))
  f true true true false 14 11 11 = (true,false,true,false) ∧
  f true false true true 15 4 6 = (false,false,false,true) ∧
  f true true true true 14 4 5 = (true,true,true,true) := by decide

--@ 11206 11209 11210 | 灰渣填埋场升级适用附加设计，存量未升级也有附加运营义务与合格人员管理 | 市政固废焚烧灰专场，无其他设计触发，后项抽检完全熄灭与合格监督，未判断其余条件
theorem ashExpansion :
  let f := fun (newSite upgraded expanded supervisor extinguished : Bool) =>
    (newSite || upgraded || expanded,supervisor && extinguished)
  f false false false true false = (false,false) ∧
  f false true false false true = (true,false) ∧
  f false false true true true = (true,true) ∧
  f false false false true true = (false,true) := by decide

--@ 11207 11201 | 木废物区域总量严格低于二百方码且良好管理减污才适用其他小场豁免；单收木料且无危险可另走设计，但非自动部件豁免 | 排单户住宅与农场，固定仅收木废物且非市政固废及焚烧灰；非小场才比较设计和已书面申请的豁免
theorem woodArea :
  let f := fun (volume : Nat) (managed noThreat unnecessary : Bool) =>
    let exempt := decide (volume < 200) && managed
    (exempt,!exempt && noThreat,!exempt && unnecessary)
  f 199 true true true = (true,false,false) ∧ f 200 true true false = (false,true,false) ∧
  f 180 false false false = (false,false,false) ∧ f 201 true true true = (false,true,true) := by decide

--@ 11179 11213 11214 | 自愿停收须预告六个月，登记须早于封场完成认定与用途批准，封场后期间始于有登记证明的完成认定 | 固定决定均发出，后两项测试登记先后与书面完成认定启动条件，月份按日历，事件按先后序号，未以停收代替封场
theorem closureClock :
  let f := fun (months record determination usePermit : Nat) (documented : Bool) =>
    (decide (6 ≤ months),decide (record < min determination usePermit),
     documented && decide (record < determination))
  f 5 9 10 15 true = (false,true,true) ∧ f 6 11 10 14 false = (true,false,false) ∧
  f 6 9 10 15 false = (true,true,false) ∧ f 7 9 10 15 true = (true,true,true) := by decide

--@ 11215 | 原三十年最低期缩短须申请且足以保护，延展则须在原届满前并有必要认定 | 仅测权限，拟缩短至不足三十年；原期固定三十年，整年已满时刻，延展必要含减轻负效应
theorem aftercare :
  let f := fun (year : Nat) (request sufficient necessary : Bool) =>
    (request && sufficient,decide (year < 30) && necessary)
  f 28 false true true = (false,true) ∧ f 30 false false true = (false,false) ∧
  f 29 true true false = (true,false) := by decide

--@ 11213 11217 11218 | 封场前评估无须另证渗漏超标，设有系统且超设计渗漏量亦独立触发；修复先批设计再实施 | 其他评估事由皆无，另有已确定待实施修复项目，核提交设计与进度计划及实施前批准顺序
theorem designFirst :
  let f := fun (closure system : Bool) (measured design : Nat) (submitted scheduled approved executing : Bool) =>
    (closure || (system && decide (design < measured)),submitted && scheduled && (!executing || approved))
  f true true 3 3 true true false true = (true,false) ∧
  f false true 4 3 true true true true = (true,true) ∧
  f false false 0 3 false true false false = (false,false) ∧
  f false true 3 3 true true false false = (false,true) := by decide

--@ 11219 11220 11224 11225 | 适格处理设施叠加两套一般与特别规则，选址豁免排除本组特别要求；另准露天处理未免值守和来人权限 | 处理拆建废物设施；本题以核查通用程序、室内要求、处置者进场的抽检为一体，选址豁免单列，未判第017项
theorem handlingAccess :
  let f := fun (exempt ordinary indoors departPermission attendant authorized : Bool) =>
    (exempt, !exempt && ordinary && (indoors || departPermission) && attendant && authorized)
  f false true false true false true = (false,false) ∧ f false true false true true true = (false,true) ∧
  f false false true false true true = (false,false) ∧ f false true true false true false = (false,false) ∧
  f true false false false false false = (true,false) := by decide

--@ 11227 11228 11229 | 二类项目在一九九七年末界日前已运营且合两证规才入适用；发电单元另看常规技术与项目获准，变更申请要独立人合约 | 固定市政废物发电，首运日有效，第二项只看定义两要素，第三项为合约抽验每三个月至少十个随机日且未预告
theorem recyclingDates :
  let f := fun (date : Nat) (air solid conventional approved : Bool) (randomDays : Nat) (secretDays : Bool) =>
    (decide (date < 19971231) && air && solid,conventional && approved,
      decide (10 ≤ randomDays) && secretDays)
  f 19971230 true true true true 10 true = (true,true,true) ∧
  f 19971231 true true true false 10 true = (false,false,true) ∧
  f 19971230 false true true true 9 true = (false,true,false) ∧
  f 19971230 true false false true 10 false = (false,false,false) := by decide

--@ 11229 | 项目完工报告迟交与未来年度受资禁令不恒等，补报可使禁令停止并不改历史逾期 | 固定已获资助、审查在后年且三十日已过，按法定表实报，无其他障碍
theorem lateFunding :
  let f := fun (sent : Bool) (elapsed : Nat) =>
    (!sent || decide (elapsed > 30),!sent)
  f true 30 = (false,false) ∧ f true 31 = (true,false) ∧ f false 31 = (true,true) := by decide

--@ 11370 | 修法新入须证设施即使符合通知仍须甲部申请，早于八九年九月十五日的联邦临时身份有独立续存条件，初指缺件从收件三十日答 | 所有设施在生效日已存在，第二个门槛只看旧批且未终止，第三项按已收到书面缺件通知另算
theorem interimClock :
  let f := fun (notice partA : Bool) (oldGrant : Nat) (ended : Bool) (reply : Nat) =>
    (notice && partA,decide (oldGrant < 19890915) && !ended,decide (reply ≤ 30))
  f true false 19890914 false 30 = (false,true,true) ∧
  f true true 19890915 false 31 = (true,false,false) ∧
  f false true 19880914 true 29 = (false,false,true) := by decide

--@ 11418 11423 11424 11440 | 确立特征要求危害与可检测两组同时足，列名另有急毒或毒性标准；未列未显废物在检查中另须法定紧迫威胁信念 | 危害概括第111项第1款各支，检测为标准测试或合理知识，列名按已依法确定三种标准，外项指另件现场有理由相信特征标准得到满足
theorem identificationGates :
  let f := fun (hazard standard knowledge recognized acute toxic imminent : Bool) =>
    let trait := hazard && (standard || knowledge)
    let listing := recognized || acute || toxic
    (trait,listing,trait || listing,trait && imminent)
  f true false true false false false false = (true,false,true,false) ∧
  f false false true false true false true = (false,true,true,false) ∧
  f true true false false false false true = (true,false,true,true) ∧
  f true false false false false false true = (false,false,false,false) := by decide

--@ 11376 11389 11378 | 未豁免的列名与特征两支任一可入，第104项明定废物不合豁免条件即纳管；双重命中时列名标准涵盖致因才替代特征处置标准 | 非混合非衍生，固定其他排除和特设皆无，后项仅问第750项适用时双码替代，非删除一般记录
theorem combinedCode :
  let f := fun (listed characteristic conditional met covers : Bool) =>
    let covered := if conditional then !met else listed || characteristic
    (covered,covered && listed && characteristic && covers)
  f true false false false true = (true,false) ∧ f false true false false false = (true,false) ∧
  f true true false false false = (true,false) ∧ f true true false false true = (true,true) ∧
  f false false true false false = (true,false) ∧ f true true true true true = (false,false) := by decide

--@ 11400 | 所列介电设备仅州列名可使整章豁免失效而仍有只用州代码路径，联邦列名则两者皆失 | 固定二〇〇二年联邦版适用且唯一特征代码属所列区间，州列名特指没有联邦列名者，简化路径仅在不豁免时才输出
theorem dielectric :
  let f := fun (federalListed stateListed : Bool) =>
    (!(federalListed || stateListed),stateListed && !federalListed)
  f false true = (false,true) ∧ f true false = (false,false) ∧ f false false = (true,false) := by decide

--@ 11408 11436 11437 | 达法定空标准的容器内残留先不入管，首移出仍具特征始纳入，仅凭特征入管者特征消失后该身份终止 | 固定非列名残留、特征一直存在到移出时，另案非空容器内仍具特征，保留土地处置独立限制
theorem residueTimeline :
  let f := fun (empty removed characteristicNow : Bool) =>
    ((!empty || removed) && characteristicNow)
  f true false true = false ∧ f true true true = true ∧ f true true false = false ∧
  f false false true = true := by decide

--@ 11431 11436 | 生产来源列名始于首次满足，商用品纯品或次品的列名还看决定丢弃与实际丢弃中较早者 | 固定已是废物或到点即成废物，非混合、无其他特征或设备特别期间，符合描述后持续，三事件均发生
theorem commercialOnset (description decision disposal now : Nat) :
    (description ≤ now ∧ ¬ (max description (min decision disposal) ≤ now)) ↔
    description ≤ now ∧ now < decision ∧ now < disposal := by omega

--@ 11437 11438 | 联邦除名仍受州加严或禁止约束，州单独编号的获准豁免不自动延及同主另一工厂 | 固定纯列名且无其他管辖基础，第一项为联邦编号，第二项为已获州核准的同种废物
theorem delistLimit :
  let f := fun (federal stricter blocked samePlant : Bool) =>
    (!federal || stricter || blocked,!samePlant)
  f true false false false = (false,true) ∧ f true true false true = (true,false) ∧
  f true false true false = (true,true) ∧ f false false false false = (true,true) := by decide

--@ 11439 11616 11410 | 通用废物合规管理人享范围有限的章段豁免，转入目的设施后该设施仍受适用设施规则；实验室须择入、合规和计划并具 | 仅测第143项第2款列举且受通用规则者；目的设施有实际适用要求且无其他豁免，实验室另案适格
theorem facilityExceptions :
  let f := fun (listed compliant destination choose labs plan : Bool) =>
    (listed && compliant && !destination, destination, choose && labs && plan)
  f true true false false true true = (true,false,false) ∧
  f true true true true true false = (false,true,false) ∧
  f true false false true true true = (false,false,true) := by decide

--@ 11426 11441 11361 11447 | 代表性与分析程序分开，适用联邦附录方法或等价方法可承认代表性，分析另按指定版本，另行查阅为建议 | 固定性质相似且要求检验，分析方法以第012项纳入的第三版及指定更新和第157项第二章为准，未判其他证据当然无效
theorem evidenceVersion :
  let f := fun (appendix equivalent chapter versioned consult : Bool) =>
    (appendix || equivalent, chapter && versioned,!consult)
  f false true true false true = (true,false,false) ∧
  f true false true true false = (true,true,true) ∧ f false false true true true = (false,true,false) := by decide

--@ 11616 11618 11620 | 制造一体化排出废水单位专项，原址合规单位另有专规；仅为便于处置的指定非反应流程豁免不延周边环节 | 首项为制造例外、次项为专规路径，固定原址处理、无314 CMR 3水证等且专规实质条件满足，后项固定独立的第603项第1款流程且非第2款，前后仍适用
theorem manufacturing :
  let f := fun (integral source sole : Bool) =>
    (integral,!integral,source && sole)
  f true true true = (true,false,true) ∧ f false true false = (false,true,false) ∧
  f false false true = (false,true,false) := by decide

--@ 11617 11621 | 杂项单元仅处置也纳入许可条件及空气监测权限，单凭处置不在第602项第2款地下水加管列举 | 假定需要且适当、无其他例外，限杂项单元，未排地下水另有独立依据
theorem disposalPower (treat store dispose : Bool) :
    let misc := treat || store || dispose
    let groundwaterOrder := treat || store
    let airOrder := treat || store || dispose
    (misc = true ∧ airOrder ≠ groundwaterOrder) ↔
      dispose = true ∧ treat = false ∧ store = false := by
  cases treat <;> cases store <;> cases dispose <;> decide

--@ 11619 11623 11645 | 原址池与堆即短期仍作存储，池另有合规性禁令；井禁注不因池合规而撤 | 三独立对象，堆未留物封场，池只按适用第610项不涉土地处理，首输出为是否可援用普通积存分类，后为池与井禁令
theorem storageException :
  let f := fun (pond pile conforming inject : Bool) =>
    (!(pond || pile),pond && !conforming,inject)
  f true false true true = (false,false,true) ∧ f false true false false = (false,false,false) ∧
  f true false false false = (false,true,false) := by decide

--@ 11623 11624 11625 11629 | 现有池旧部分可依许可期达双衬等项或四年内合规封闭，新部分无此选择；旧池封闭替代方案另须认定不可行并获准 | 排第613项第2款乙与第4款等例外，第二输出只看第617项第2款替代资格，许可期以整年计
theorem existingPortion :
  let f := fun (old : Bool) (allowed years : Nat) (met closed impracticable permission : Bool) =>
    (old && ((met && decide (years ≤ allowed ∧ allowed ≤ 4)) || (closed && decide (years ≤ 4))),
      old && impracticable && permission)
  f true 3 4 false true true true = (true,true) ∧
  f true 3 4 true false false true = (false,false) ∧
  f false 2 2 true true true true = (false,false) ∧
  f true 4 5 false true true false = (false,false) := by decide

--@ 11627 11630 | 不明原因液位下降或堤漏须停用，原址无替代另触发停产；应急专用池地下水豁免未免其他规定，七日补报独立 | 已有个案豁免、应急动用、清退要求已足、固定原址，后项仅指可恢复地下水要求的迟漏报依据
theorem emergencyScope :
  let f := fun (drop explained leak alternate immediate : Bool) (written : Nat) =>
    let stop := (drop && !explained) || leak
    (stop,stop && !alternate,!immediate || decide (written > 7))
  f true true false false true 8 = (false,false,true) ∧
  f true false false false true 7 = (true,true,false) ∧
  f false false true true false 7 = (true,false,true) := by decide
end MA.Permits64.Permits
#print axioms MA.Permits64.Permits.possibleMeeting
#print axioms MA.Permits64.Permits.lostMeetingDates
#print axioms MA.Permits64.Permits.gapOnOpenDays
#print axioms MA.Permits64.Permits.requestTriggers
#print axioms MA.Permits64.Permits.accessibleMeeting
#print axioms MA.Permits64.Permits.commentAccess
#print axioms MA.Permits64.Permits.noticeTracks
#print axioms MA.Permits64.Permits.presumptiveChange
#print axioms MA.Permits64.Permits.renewalError
#print axioms MA.Permits64.Permits.fiveYearTerm
#print axioms MA.Permits64.Permits.continuationReference
#print axioms MA.Permits64.Permits.siteForms
#print axioms MA.Permits64.Permits.changeOfOperator
#print axioms MA.Permits64.Permits.additionalListing
#print axioms MA.Permits64.Permits.edition
#print axioms MA.Permits64.Permits.reports
#print axioms MA.Permits64.Permits.bothApplicants
#print axioms MA.Permits64.Permits.distinctSubmissions
#print axioms MA.Permits64.Permits.retainData
#print axioms MA.Permits64.Permits.relatedPersons
#print axioms MA.Permits64.Permits.licenseBurden
#print axioms MA.Permits64.Permits.unwrittenTerms
#print axioms MA.Permits64.Permits.sevenDays
#print axioms MA.Permits64.Permits.additionalResponse
#print axioms MA.Permits64.Permits.administrativeGates
#print axioms MA.Permits64.Permits.draftCopies
#print axioms MA.Permits64.Permits.finalAction
#print axioms MA.Permits64.Permits.interimEffect
#print axioms MA.Permits64.Permits.interimReview
#print axioms MA.Permits64.Permits.constructionLetter
#print axioms MA.Permits64.Permits.timetable
#print axioms MA.Permits64.Permits.classOne
#print axioms MA.Permits64.Permits.sixtyDays
#print axioms MA.Permits64.Permits.alliedSanctions
#print axioms MA.Permits64.Permits.urgentPermit
#print axioms MA.Permits64.Permits.limitedWaiver
#print axioms MA.Permits64.Permits.importRoute
#print axioms MA.Permits64.Permits.statusYear
#print axioms MA.Permits64.Permits.batteryNotice
#print axioms MA.Permits64.Permits.shipmentArchives
#print axioms MA.Permits64.Permits.workerStandard
#print axioms MA.Permits64.Permits.commonProhibitions
#print axioms MA.Permits64.Permits.cleanup
#print axioms MA.Permits64.Permits.selfTransport
#print axioms MA.Permits64.Permits.transferClocks
#print axioms MA.Permits64.Permits.foreignConsent
#print axioms MA.Permits64.Permits.refusedLoad
#print axioms MA.Permits64.Permits.closingHandler
#print axioms MA.Permits64.Permits.designation
#print axioms MA.Permits64.Permits.waiverLimits
#print axioms MA.Permits64.Permits.singleCharacteristic
#print axioms MA.Permits64.Permits.electionTable
#print axioms MA.Permits64.Permits.allElections
#print axioms MA.Permits64.Permits.pairProjection
#print axioms MA.Permits64.Permits.formsKept
#print axioms MA.Permits64.Permits.generatorClass
#print axioms MA.Permits64.Permits.countedAcute
#print axioms MA.Permits64.Permits.satelliteError
#print axioms MA.Permits64.Permits.accumulation
#print axioms MA.Permits64.Permits.retentionEnds
#print axioms MA.Permits64.Permits.importNotice
#print axioms MA.Permits64.Permits.characterization
#print axioms MA.Permits64.Permits.vehicleMark
#print axioms MA.Permits64.Permits.alternate
#print axioms MA.Permits64.Permits.paperForms
#print axioms MA.Permits64.Permits.exceptionWindow
#print axioms MA.Permits64.Permits.returnCopy
#print axioms MA.Permits64.Permits.offSite
#print axioms MA.Permits64.Permits.biennial
#print axioms MA.Permits64.Permits.collectionOptions
#print axioms MA.Permits64.Permits.householdRoute
#print axioms MA.Permits64.Permits.transitLicense
#print axioms MA.Permits64.Permits.acceptance
#print axioms MA.Permits64.Permits.routePaper
#print axioms MA.Permits64.Permits.operatingMonth
#print axioms MA.Permits64.Permits.separateCover
#print axioms MA.Permits64.Permits.guideAndNotice
#print axioms MA.Permits64.Permits.deviceYears
#print axioms MA.Permits64.Permits.ninetiethDay
#print axioms MA.Permits64.Permits.academicPlan
#print axioms MA.Permits64.Permits.reassess
#print axioms MA.Permits64.Permits.independentWaivers
#print axioms MA.Permits64.Permits.trainingDates
#print axioms MA.Permits64.Permits.planRevision
#print axioms MA.Permits64.Permits.specialReceipt
#print axioms MA.Permits64.Permits.discrepancyEntry
#print axioms MA.Permits64.Permits.distinctLetters
#print axioms MA.Permits64.Permits.booksAndPlans
#print axioms MA.Permits64.Permits.facilityReturn
#print axioms MA.Permits64.Permits.nonExhaustive
#print axioms MA.Permits64.Permits.equalPeak
#print axioms MA.Permits64.Permits.crossedPeak
#print axioms MA.Permits64.Permits.peakExample
#print axioms MA.Permits64.Permits.assuranceDates
#print axioms MA.Permits64.Permits.trustText
#print axioms MA.Permits64.Permits.pooledFunds
#print axioms MA.Permits64.Permits.alternativeFund
#print axioms MA.Permits64.Permits.contingentPlans
#print axioms MA.Permits64.Permits.closureWindows
#print axioms MA.Permits64.Permits.deeds
#print axioms MA.Permits64.Permits.postCare
#print axioms MA.Permits64.Permits.laterOwner
#print axioms MA.Permits64.Permits.recyclingBoundary
#print axioms MA.Permits64.Permits.recyclingForm
#print axioms MA.Permits64.Permits.offSiteDuties
#print axioms MA.Permits64.Permits.residualCategory
#print axioms MA.Permits64.Permits.classARoutes
#print axioms MA.Permits64.Permits.transporterRoutes
#print axioms MA.Permits64.Permits.landUseApplication
#print axioms MA.Permits64.Permits.fuelOffer
#print axioms MA.Permits64.Permits.authorizedRoles
#print axioms MA.Permits64.Permits.fuelPresumption
#print axioms MA.Permits64.Permits.distinctOil
#print axioms MA.Permits64.Permits.marketPermission
#print axioms MA.Permits64.Permits.supplyContracts
#print axioms MA.Permits64.Permits.separateSources
#print axioms MA.Permits64.Permits.metalGenerator
#print axioms MA.Permits64.Permits.shipmentDetails
#print axioms MA.Permits64.Permits.processScope
#print axioms MA.Permits64.Permits.batteryBranch
#print axioms MA.Permits64.Permits.multipleRoles
#print axioms MA.Permits64.Permits.recyclingPlace
#print axioms MA.Permits64.Permits.distinctHearingNotice
#print axioms MA.Permits64.Permits.alternativeOil
#print axioms MA.Permits64.Permits.contractApproval
#print axioms MA.Permits64.Permits.directedResponse
#print axioms MA.Permits64.Permits.calendarEquivalent
#print axioms MA.Permits64.Permits.entryCondition
#print axioms MA.Permits64.Permits.submissionControls
#print axioms MA.Permits64.Permits.claimantProof
#print axioms MA.Permits64.Permits.inspectionInterval
#print axioms MA.Permits64.Permits.coverCross
#print axioms MA.Permits64.Permits.noLetter
#print axioms MA.Permits64.Permits.minorChange
#print axioms MA.Permits64.Permits.transferClass
#print axioms MA.Permits64.Permits.earlierCertificate
#print axioms MA.Permits64.Permits.transferee
#print axioms MA.Permits64.Permits.judicialPath
#print axioms MA.Permits64.Permits.noticeDeficit
#print axioms MA.Permits64.Permits.retainedIssue
#print axioms MA.Permits64.Permits.threatHearing
#print axioms MA.Permits64.Permits.criteriaSplit
#print axioms MA.Permits64.Permits.overlappingSubmissions
#print axioms MA.Permits64.Permits.demonstration
#print axioms MA.Permits64.Permits.varianceEvidence
#print axioms MA.Permits64.Permits.dailyFine
#print axioms MA.Permits64.Permits.recyclingException
#print axioms MA.Permits64.Permits.additionalPlan
#print axioms MA.Permits64.Permits.closedDefinition
#print axioms MA.Permits64.Permits.specialOversight
#print axioms MA.Permits64.Permits.assessedMaterials
#print axioms MA.Permits64.Permits.distinctAlternatives
#print axioms MA.Permits64.Permits.dischargePermits
#print axioms MA.Permits64.Permits.recoveryApplication
#print axioms MA.Permits64.Permits.environmentalRound
#print axioms MA.Permits64.Permits.ashExpansion
#print axioms MA.Permits64.Permits.woodArea
#print axioms MA.Permits64.Permits.closureClock
#print axioms MA.Permits64.Permits.aftercare
#print axioms MA.Permits64.Permits.designFirst
#print axioms MA.Permits64.Permits.handlingAccess
#print axioms MA.Permits64.Permits.recyclingDates
#print axioms MA.Permits64.Permits.lateFunding
#print axioms MA.Permits64.Permits.interimClock
#print axioms MA.Permits64.Permits.identificationGates
#print axioms MA.Permits64.Permits.combinedCode
#print axioms MA.Permits64.Permits.dielectric
#print axioms MA.Permits64.Permits.residueTimeline
#print axioms MA.Permits64.Permits.commercialOnset
#print axioms MA.Permits64.Permits.delistLimit
#print axioms MA.Permits64.Permits.facilityExceptions
#print axioms MA.Permits64.Permits.evidenceVersion
#print axioms MA.Permits64.Permits.manufacturing
#print axioms MA.Permits64.Permits.disposalPower
#print axioms MA.Permits64.Permits.storageException
#print axioms MA.Permits64.Permits.existingPortion
#print axioms MA.Permits64.Permits.emergencyScope
