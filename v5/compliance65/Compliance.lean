import Std
namespace MA.Compliance65.Compliance
-- https://www.mass.gov/regulations/301-CMR-1000-densely-developed-areas-0
-- https://www.mass.gov/regulations/301-CMR-1100-mepa-regulations-0
-- https://www.mass.gov/regulations/301-CMR-1200-areas-of-critical-environmental-concern
-- https://www.mass.gov/regulations/301-CMR-1300-public-benefit-determination
-- https://www.mass.gov/regulations/301-CMR-1500-provisions-for-administration-of-the-dam-and-sea-wall-repair-or-removal-fund
-- https://www.mass.gov/regulations/301-CMR-2300-review-and-approval-of-municipal-harbor-plans
-- https://www.mass.gov/regulations/301-CMR-2600-coastal-pollutant-remediation-program
-- https://www.mass.gov/regulations/301-CMR-2700-ocean-sanctuaries
-- https://www.mass.gov/regulations/301-CMR-2800-ocean-management-plan
-- https://www.mass.gov/regulations/301-CMR-400-provisions-for-recycling-of-beverage-containers
-- https://www.mass.gov/regulations/301-CMR-4000-toxic-use-fee
-- https://www.mass.gov/regulations/301-CMR-4100-toxic-or-hazardous-substance-list
-- https://www.mass.gov/regulations/301-CMR-500-land-and-parc-programs
-- https://www.mass.gov/regulations/301-CMR-5100-land-acquisition
-- https://www.mass.gov/regulations/310-CMR-1100-general-application-and-administration-environmental-code-title-1
-- https://www.mass.gov/regulations/310-CMR-1200-adopting-coastal-wetlands-orders-0
-- https://www.mass.gov/regulations/310-CMR-1300-adopting-inland-wetland-orders-0
-- https://www.mass.gov/regulations/310-CMR-1600-site-assignment-regulations-for-solid-waste-facilities
-- https://www.mass.gov/regulations/310-CMR-1700-part-i-recycling-industries-reimbursement-credit-grant-program
-- https://www.mass.gov/regulations/310-CMR-200-adopting-administrative-regulations
-- https://www.mass.gov/regulations/310-CMR-2100-federal-safe-drinking-water-act-assessment
-- https://www.mass.gov/regulations/310-CMR-2300-renovation-of-abandoned-cranberry-bogs-0
-- https://www.mass.gov/regulations/310-CMR-300-access-to-and-confidentiality-of-department-records-and-files
-- https://www.mass.gov/regulations/310-CMR-4200-certification-and-operation-of-environmental-analysis-laboratories-0
-- https://www.mass.gov/regulations/310-CMR-500-administrative-penalty
-- https://www.mass.gov/regulations/310-CMR-5000-toxics-use-reduction-0
-- https://www.mass.gov/regulations/310-CMR-7000-environmental-results-program-certification
-- https://www.mass.gov/regulations/310-CMR-7100-industrial-wastewater-regulations-for-photo-processors-and-printers-0
-- https://www.mass.gov/regulations/310-CMR-7200-industrial-wastewater-standard-for-dry-cleaners-0
-- https://www.mass.gov/regulations/310-CMR-7300-amalgam-wastewater-and-recycling-regulations-for-dental-facilities
-- https://www.mass.gov/regulations/310-CMR-7400-removal-and-recycling-of-mercury-added-components-in-vehicles
-- https://www.mass.gov/regulations/310-CMR-7500-collection-recycling-labeling-and-sales-ban-of-mercury-added-products
-- https://www.mass.gov/regulations/310-CMR-7700-collection-and-recycling-of-mercury-added-thermostats
-- https://www.mass.gov/regulations/310-CMR-7800-ban-of-covered-products-containing-certain-flame-retardants-0
-- https://www.mass.gov/regulations/310-CMR-800-the-prevention-andor-abatement-of-air-pollution-episode-and-air-pollution-incident-emergencies
-- https://www.mass.gov/regulations/310-CMR-8000-underground-storage-tank-ust-systems-0

--@ 11325 11347 | 商业秘密初筛不足听证后维持，决定后三十日、决定或通知后三十日、收件后三十日可得三层不同合期集合 | 限3.34(9)同一终局决定，假定通知日取寄发，通知与收件有证，按日历日排首日，末日开门，无重审、延期。末列是转引一般法候选，非断言应选哪一层
theorem appealLayers (decision notice receipt filed : Nat) (hn : decision ≤ notice) (hr : notice ≤ receipt) :
  let narrow := filed ≤ decision + 30
  let either := narrow ∨ filed ≤ notice + 30
  let general := filed ≤ receipt + 30
  (narrow → either) ∧ (either → general) ∧
  ((either ∧ ¬ narrow) ↔ decision + 30 < filed ∧ filed ≤ notice + 30) ∧
  ((general ∧ ¬ either) ↔ notice + 30 < filed ∧ filed ≤ receipt + 30) := by
    dsimp
    omega

--@ 11347 | 若把第一句二择与第二句决定日并用，结果必与决定日相同；对所有申请日与收件规则等价恰在三日重合 | 固定都是同一利害关系人和同一终局决定，先后不倒，未顺延，三个日期是决定、寄发、实际收件，不预设司法解释
theorem intersectionImpact (decision mailed arrived : Nat) (hm : decision ≤ mailed) (ha : mailed ≤ arrived) :
  let combined := fun r : Nat => ((r ≤ decision+30 ∨ r ≤ mailed+30) ∧ r ≤ decision+30)
  (∀ r, combined r ↔ r ≤ decision+30) ∧
  ((∀ r, combined r ↔ r ≤ arrived+30) ↔ decision = mailed ∧ mailed = arrived) := by
    dsimp
    refine ⟨?_,⟨?_,?_⟩⟩
    · intro r
      omega
    · intro h
      have atEnd := h (arrived+30)
      omega
    · intro h r
      omega

--@ 11347 11325 | 决定日零、三日后寄、七日后收，三条门槛逐一分离；通知日改成收件时中间单支消失 | 以日期序号计，第一列决定、第二列第一句的或、第三列收件。先完成初筛不足的听证、后作维持原判断的终局决定，非初次补件或法院延期
theorem receiptExample :
  let f := fun (letter filed : Nat) =>
    (decide (filed ≤ 30),decide (filed ≤ 30 ∨ filed ≤ letter + 30),decide (filed ≤ 37))
  f 3 30 = (true,true,true) ∧ f 3 31 = (false,true,true) ∧ f 3 34 = (false,false,true) ∧
  f 7 34 = (false,true,true) ∧ f 3 38 = (false,false,false) := by decide

--@ 11324 11325 11328 | 起算排首日且短于七日只计开门日，周一收件例六日反晚于七日；普通十日与另取十工作日并不相同 | 规章公布施行后，无其他特别规定的抽象期限、周末关门、无假期、书面调阅无需更多审查。实际是否应采用法定工作日起算另核
theorem weekdays :
  let business := fun (n : Nat) => n + 2 * (n / 5)
  let order := fun (n : Nat) =>
    if n < 7 then business n else if n % 7 = 5 then n+2 else if n % 7 = 6 then n+1 else n
  order 5 = 7 ∧ order 6 = 8 ∧ order 7 = 7 ∧ order 10 = 10 ∧ business 10 = 14 ∧
  order 12 = 14 ∧ order 13 = 14 := by decide

--@ 11326 11329 11330 11331 11332 | 对外公开推定、书面申请待决暂保和驳回后十日尚未生效并存，水污染章与普通件签字人不同 | 非21I，已请求书面保密。主任含副主任，专员含代理，驳回日起十日内取一至九日、期外取十一日，不判当日分界，末日无顺延，未延长
theorem temporarySecrecy :
  let f := fun (water signedByDirector signedByHead shown pending : Bool) (day : Nat) =>
    let signer := if water then signedByDirector else signedByHead
    (!shown,signer,pending || !signer || decide (day < 10))
  f true false true false false 11 = (true,false,true) ∧
  f true true false false false 9 = (true,true,true) ∧
  f false false true false false 11 = (true,true,false) ∧
  f false true false true true 0 = (false,false,true) := by decide

--@ 11327 11328 11333 11334 11335 | 一件含已判定秘密与普通可分部分的档案，机关须合理努力切分，公众调阅非秘部分、付费取副本与必要执法披露可独立 | 已在机关保管，固定可分且公众提出请求，无其他排除，副本要求合理费已依法核定，执法仅及必要范围
theorem partialFile :
  let f := fun (secret otherExempt supervised fee enforcement : Bool) =>
    (secret && !otherExempt,!otherExempt && supervised,!otherExempt && fee,secret && enforcement)
  f true false true false true = (true,true,false,true) ∧
  f true false false true false = (true,false,true,false) ∧
  f true true true true true = (false,false,false,true) ∧
  f false false true true false = (false,true,true,false) := by decide

--@ 11336 11337 11330 | 强制提交与政策制定保密承诺可分路，政策承诺须适格签署；六因素审查中保密措施不能单独替代其余 | 首列只判3.22提交类别，第二列查六类均已考量，其他五类合给，未把因素作为认定秘密的机械评分
theorem promise :
  let f := fun (required policy written water director head safeguards rest : Bool) =>
    let valid := written && (if water then director else head)
    (required || (!required && policy && valid),safeguards && rest)
  f true false false false false false true true = (true,true) ∧
  f false true true true false true true true = (false,true) ∧
  f false true true false false true true false = (true,false) ∧
  f false true false false true true true true = (false,true) := by decide

--@ 11339 11340 11332 | 普通秘密待决调阅须通知双方并初拒；保密已准后的复核以答复和期限先到为准，21I专章另走 | 待决与复核是不同阶段，复核已决定启动且告知，时限计入合理延长，期限用已届满后的首个时点，答复书面，未应用十日一般暂保到专章
theorem reconsider :
  let f := fun (special pending readers claimant : Bool) (endTime answer now : Nat) =>
    (!special && pending && readers && claimant,!special && decide (min endTime answer ≤ now),!special)
  f false true true false 12 7 7 = (false,true,true) ∧
  f false true true true 12 13 11 = (true,false,true) ∧
  f false true true true 12 13 12 = (true,true,true) ∧
  f true true true true 12 7 14 = (false,false,false) := by decide

--@ 11341 11342 | 旧档21C和通常档案分别按1982和1983年底截点，及时在决或书面认定均挡默认公开；运单可免提示 | 漏提示效力另核，只看各自过渡入口，21C档案均在第一次截点内；独立核对21C表格及运单，提示适用布尔不表其他效力，未重开历史期限
theorem oldFiles :
  let f := fun (chapter : Bool) (date : Nat) (kept pending manifest warning : Bool) =>
    let stop := if chapter then 19821231 else 19831231
    (decide (date ≤ stop) && !kept && !pending, manifest || warning)
  f true 19821231 false false true false = (true,true) ∧
  f false 19831231 false true false false = (false,false) ∧
  f false 19840101 false false false true = (false,true) ∧
  f true 19821120 true false false true = (false,true) := by decide

--@ 11345 11346 11337 | 21I营业竞争优势信息仍须满足未不当披露、防护、无另行法定公开义务、重大竞争损害及机关判定，排放数据不入此制度 | 隐瞒特定化学名称另需公开版写类别，双份和书面理由均须具备，有限披露例外已扣除，国防保密另排，不推保密必成
theorem toxicsClaim :
  let f := fun (business edge leak protectedUse mandated harm found emissions dual generic reason : Bool) =>
    (business && edge && !leak && protectedUse && !mandated && harm && found && !emissions,
     dual && generic && reason)
  f true true false true false true true false true true true = (true,true) ∧
  f true true false true false true true true true true true = (false,true) ∧
  f true true true true false true true false true true false = (false,false) ∧
  f true true false true true true true false true true true = (false,true) ∧
  f true true false true false true true false true false true = (true,false) := by decide

--@ 11344 11347 11348 | 21I本州居民书面指明请求与无申请时机关依职权两条启动路径，补件待决申请人阅件须法院批准，聚合不泄密与联邦先通知另判 | 仅21I或50章相关材料，依职权有理由怀疑且决定启动，法院令保护条款另核；只测部门可以使用的材料，不推强制公开
theorem disclosurePetition :
  let f := fun (resident specific writing ownMotion court aggregated federal notice : Bool) =>
    let petition := resident && specific && writing
    (petition || (!petition && ownMotion),petition && court,aggregated,federal && notice)
  f true true true false false true true false = (true,false,true,false) ∧
  f true true true false true false true true = (true,true,false,true) ∧
  f false true true true false true false true = (true,false,true,false) ∧
  f false true true false false false false false = (false,false,false,false) := by decide

--@ 11347 11349 | 补件后被否定的保密主张，及时请求听证自动中止；认定非秘密并另认轻率才走每件二万五千罚额上限 | 限3.34(7)，已通知，非初筛不足，计算单件正额候选，刑责或其他罚项不计，准罚途径另选
theorem frivolous :
  let f := fun (rejected frivolity : Bool) (day fine : Nat) =>
    (rejected && decide (day ≤ 30),rejected && frivolity && decide (0 < fine ∧ fine ≤ 25000))
  f true false 30 50 = (true,false) ∧ f true true 31 25000 = (false,true) ∧
  f true true 30 25001 = (true,false) ∧ f false false 32 500 = (false,false) := by decide

--@ 12300 12302 12303 12308 | 生效日可纳新采命令，后来制定不追及前事；联邦机构另须联邦法既承认遵州法义务也容忍州罚 | 有效年月日整数，固定唯一争议违反类型为未按时履行，州机关对要求有主管权，限市及联邦机关，其他拟罚条件另验
theorem jurisdiction :
  let f := fun (event effect : Nat) (city federalDuty sanction late : Bool) =>
    decide (19860902 ≤ event ∧ effect ≤ event) && (city || (federalDuty && sanction)) && late
  f 19860902 19860902 true false false true = true ∧
  f 19860901 19860501 true false false true = false ∧
  f 19920101 19920102 true false false true = false ∧
  f 19920102 19920102 false true false true = false ∧
  f 19920102 19920102 false true true true = true ∧
  f 19920102 19920102 false true true false = false := by decide

--@ 12307 12308 12309 12311 12312 | 前告期限内改正或交合格方案可挡通常分支；故意且非错误或重大影响可在无前告下另入，仍受共通门槛 | 限有效前告，期限届满时或其后持续或重复，以原要求为准。故意及影响两条按无前告时单测，其他例外均无。非必罚
theorem priorOpportunity :
  let f := fun (base prior fixed proposed repeats intent error impact : Bool) =>
    base && (if prior then (!fixed && !proposed && repeats) else ((intent && !error) || impact))
  f true true false true true false false false = false ∧
  f true true false false true false false false = true ∧
  f true true false false false false false false = false ∧
  f true false false false true true true false = false ∧
  f true false false false false true false false = true ∧
  f true false false false false false false true = true ∧
  f false false false false true true false true = false := by decide

--@ 12302 12309 12310 | 同一行为要求五年一次与异要求四年两次各有历史截点；前告后拟罚的旧违发生截点另算 | 左列一次，右列两次均在相应回看期内，日期为同类先前违法日及异类两例较早违法日。计入考量非自动成立模式，是否同设施与危害等仍须考虑
theorem history :
  let f := fun (sameAction : Bool) (prev earliestOther count : Nat) =>
    (sameAction && decide (19850918 ≤ prev),decide (2 ≤ count ∧ 19860626 ≤ earliestOther),decide (19850918 ≤ prev))
  f true 19850917 19860626 2 = (false,true,false) ∧
  f true 19850918 19860625 2 = (true,false,true) ∧
  f false 19850918 19860626 1 = (false,false,true) ∧
  f true 19850918 19860626 2 = (true,true,true) := by decide

--@ 12307 12313 12314 12315 12316 | 无前告时迟报、未维持永久解决或运行状态、违使用限制和明知促成不实各可独立；仅油处置的细条用语与总列有别 | 前三类事故均未经许可，油处置独项仅作抽象文字比较，现实是否落入21C、21E或另构排放未决，未推可罚。设5.11满足，文件属法定类且陈述有瑕疵
theorem separateGrounds :
  let f := fun (waste release oilOnly late loss breach knows causes : Bool) =>
    let rest := loss || breach || (knows && causes)
    ((late && (waste || release)) || rest,(late && (waste || release || oilOnly)) || rest)
  f false false true true false false false false = (false,true) ∧
  f false true false true false false false false = (true,true) ∧
  f true false false false false false true false = (false,false) ∧
  f false false false false true false false false = (true,true) ∧
  f false false false false false true false false = (true,true) ∧
  f false false false false false false true true = (true,true) := by decide

--@ 12317 12318 12319 12322 | 单项金额门与裁量考量门互不替代，知情权二百五十、无证营业二万五、其他一千上限且同受百元下限；额外合理因素要写入拟罚通知 | 三类不重合，普通档且不启经济利益特别条款，十一类必考已合并，额外仅一项。只测5章金额与因素，不推最终裁量
theorem penaltyFactors :
  let f := fun (know unlicensed studied extra listed : Bool) (dollars : Nat) =>
    let cap := if know then 250 else if unlicensed then 25000 else 1000
    (decide (100 ≤ dollars ∧ dollars ≤ cap),studied && (!extra || listed))
  f true false true true false 250 = (true,false) ∧
  f true false true false false 251 = (false,true) ∧
  f false true false false true 25000 = (true,false) ∧
  f false false true true true 1001 = (false,true) ∧
  f false false true true true 100 = (true,true) ∧
  f false true true true true 99 = (false,true) := by decide

--@ 12305 12306 12320 12321 | 每日连续违例有前告自收件至拟罚通知日，无前告先计一日；前告分支误以邮戳日为起点多计恰为邮递时差 | 限认证邮寄签收且违规贯穿，尚未另计拟罚通知后期间，无合理改正努力。拟罚通知当日算部分日。不对日期重叠双罚
theorem noticeDays (posted signed intent : Nat) (hs : posted ≤ signed) (hi : signed ≤ intent) :
  let days := fun (prior : Bool) (start : Nat) => if prior then intent - start + 1 else 1
  days true posted = days true signed + (signed-posted) ∧
  (days true signed = days false signed ↔ signed = intent) := by
    dsimp
    omega

--@ 12305 12306 12321 | 拟罚后虽须收件后仍不遵从且未合理努力，计日文字始于发出日，截止取合规与听证终结之早者，合规日部分违反也计 | 邮戳第2日签收第5日，连续违规，所有结束日均晚于签收，听证均已及时发动。仅算5.24(3)单段可计日，未确定上位法另限
theorem backwardCount :
  let f := fun (cured ended : Nat) (effort : Bool) =>
    let last := min cured ended
    if effort || last ≤ 5 then 0 else last - 2 + 1
  f 7 11 false = 6 ∧ f 12 9 false = 8 ∧ f 12 12 true = 0 := by decide

--@ 12305 12306 12324 12326 | 普通信可触发一般收件最迟推定仍不在拟罚通知列举途径；认证信未领退回与失控抗辩、职员签收不同 | 同一周一合法地址邮寄，周内无休，普通信无反证，后两列为是否有签收或退回收件根据及普通信第三营业日上界。限规章列举，不排法定电子途径
theorem delivery :
  let f := fun (certified signed returned persuaded : Bool) =>
    (certified,certified && (signed || (returned && !persuaded)),if certified then 0 else 3)
  f false false false false = (false,false,3) ∧
  f true false true false = (true,true,0) ∧ f true false true true = (true,false,0) ∧
  f true true false true = (true,true,0) := by decide

--@ 12323 12324 12325 12326 | 即使免前告也须拟罚告知，形式送达与举出金额因素、放弃听证后付款方法期限均要，知情权程序更严部分另过 | 其余告知及程序合规，仅手交或认证回执邮件，相关知情权更严约束作为输入，不断定确有某特定追加文书
theorem noticeContents :
  let f := fun (deliveryOK factors method time right stricter satisfied : Bool) =>
    deliveryOK && factors && method && time && (!(right && stricter) || satisfied)
  f true true true true false true false = true ∧ f true true true true true true false = false ∧
  f false true true true true false true = false ∧ f true true true false false false true = false ∧
  f true false true true false false true = false ∧ f true true true true true true true = true := by decide

--@ 12304 12305 12327 12328 12329 | 仅争金额也能保全听证，依5.36(2)未否认事项不要求机关证明；发出日后第21日关门可延，寄出不等于机关收文 | 拟罚认证邮戳日零，日21假日次日开门，争议书面且符合其余程序，无修正，假定保权后实际听证，单一指控，末列按法条字面逐项举证读法
theorem amountOnly :
  let f := fun (closed deny excess : Bool) (received : Nat) =>
    let hearing := (deny || excess) && decide (received ≤ if closed then 22 else 21)
    (hearing,hearing && deny,hearing)
  f true false true 22 = (true,false,true) ∧
  f false false true 22 = (false,false,false) ∧ f false true false 21 = (true,true,true) ∧
  f false false false 10 = (false,false,false) ∧ f false true true 21 = (true,true,true) := by decide

--@ 12328 12329 | 两项指控中仅争金额或未全否认时，听证下举证逐项掩码与全列模式相异的充要条件 | 及时无修正，固定同一真实听证范围，规章依否认逐项划界，法条采通知所列两项皆举证的强读，未推判决无效，若仅解释为仍在争执的指控则差异消失
theorem burdenSplit (one two excessive : Bool) :
  let preserved := one || two || excessive
  let masked := (preserved && one,preserved && two)
  let allItems := (preserved,preserved)
  (masked ≠ allItems) ↔ (one ∨ two ∨ excessive) ∧ (¬ one ∨ ¬ two) := by
    cases one <;> cases two <;> cases excessive <;> decide

--@ 12329 | 书面和解须书面批准，终局裁决须既批准又签字，假设只比较两条终结途径，缺签不能用批准代替 | 两种文书分别已经作成，不把未终结理解为自动免罚。仅5.36(4)编号
theorem effectiveEnd :
  let f := fun (writtenApproval approved signed : Bool) => (writtenApproval,approved && signed)
  f true true false = (true,false) ∧ f false true true = (false,true) ∧
  f false false true = (false,false) ∧ f true true true = (true,true) := by decide

--@ 11230 11231 11232 11233 | 涉公众程序的一般规则，签署请愿送达或委员书面建议均触发开会考虑，十日通知仅随前者，允许全程不开放观众提问 | 非纯内部、财产、裁判等除外；假定属受辖准立法机关，附文本地址并适当送达。请愿签名含律师，未令必须安排后续程序
theorem meeting :
  let f := fun (purelyInternal sig board heard : Bool) (delay : Nat) =>
    let petition := !purelyInternal && sig
    let meet := !purelyInternal && (sig || board)
    (meet,petition,meet && (!petition || decide (delay ≤ 10)) && !heard)
  f false true false false 10 = (true,true,true) ∧ f false false true false 11 = (true,false,true) ∧
  f true true true false 4 = (false,false,false) ∧ f false true true false 11 = (true,true,false) := by decide

--@ 11231 11232 11238 | 咨询请求有事项说明无需拟议条文，与改规请愿同过十日告知门；承诺答复仍可撤回，真出意见才另寄副本 | 固定有效签署、地址、收文、已开会，事项明确，咨询在会上决定答复。按时指双方各自适用时，不认为逾期自动作答
theorem ruling :
  let f := fun (proposed rescinded rendered : Bool) (after : Nat) =>
    (proposed && decide (after ≤ 10),decide (after ≤ 10),!rescinded && rendered)
  f false true false 10 = (false,true,false) ∧ f true false true 11 = (false,false,true) ∧
  f true false false 9 = (true,true,false) := by decide

--@ 11234 11236 11237 | 无听证新规双报、至少提前21日与21日内送交意见各自为门，须通知或交函者三十日处置通知，真本附授权依据归档后可另订晚期，有效规章另编印 | 第四列假定从归档至观察日60天，延后天数输入，末列为已编印事实， 未豁免，无其他时间及批准要求，书面通知同时送达、收函者固定非当然通知人，意见已签。方括号upon filing作文本基准，实效另核30A，复制费不由此推算
theorem promulgation :
  let f := fun (papers lead reply disposition : Nat) (authority published : Bool) (later : Nat) =>
    (decide (2 ≤ papers ∧ 21 ≤ lead),decide (reply ≤ 21),decide (reply ≤ 21 ∧ 30 < disposition),
      authority && decide (later ≤ 60),published)
  f 2 21 21 31 true false 61 = (true,true,true,false,false) ∧
  f 1 21 15 30 true true 60 = (false,true,false,true,true) ∧
  f 2 20 22 34 false true 50 = (false,false,false,false,true) := by decide

--@ 11236 11234 | 通知参与可依必要性判断豁免但须随归档说明，无免全章效果；办公时间外仍可请求副本，有效规章另编印 | 机关已有必要性否定判断并行使免除，归档列判断及简要理由合给。不扩至法定批准，未判断副本交付时点
theorem books :
  let f := fun (finding filed current hours request : Bool) =>
    (finding && filed,current,hours,request)
  f true true true false true = (true,true,false,true) ∧
  f true false true true false = (false,true,true,false) ∧
  f false false false true true = (false,false,true,true) := by decide

--@ 12335 12366 12367 | 不及格者先按时查卷再申请非正式会议，若21日未收失权指第二份且不指第一份，两读恰于第22至42日的合格第二份上分离 | 发出成绩日零，排首日，21、42日均开门，送交即收件，第二份在查阅后，理由等俱备。不推另获裁判听证
theorem scoreReading (first second : Nat) (hc : first ≤ second) :
  let early := first ≤ 21
  let conference := second ≤ 42
  let strict := early ∧ conference ∧ second ≤ 21
  let carried := early ∧ conference
  (strict → carried) ∧
  ((carried ∧ ¬ strict) ↔ first ≤ 21 ∧ 22 ≤ second ∧ second ≤ 42) ∧
  (strict ↔ second ≤ 21) := by
    dsimp
    omega

--@ 12367 12335 | 允许任意合资格第二份收件日集合，改用第二份21日失权读法不影响任何结果，当且仅当集合避开两有效末日之间的半开区间 | 第一份已及时且实际阅卷，两个有效末日已作关门顺延，未必不同；假设42日句仍要求按顺延后收到，不解决寄出算不算提交
theorem scoreNeutral (firstLimit lastLimit : Nat)
    (eligible : Nat → Prop) :
    (∀ d, eligible d → ((d ≤ firstLimit ∧ d ≤ lastLimit) ↔ d ≤ lastLimit)) ↔
    ¬ ∃ d, eligible d ∧ firstLimit < d ∧ d ≤ lastLimit := by
  constructor
  · rintro h ⟨d,e,x,y⟩
    have z := (h d e).mpr y
    omega
  · intro no d yes
    constructor
    · exact fun k => k.2
    · intro ok
      by_cases h : firstLimit < d
      · exact False.elim (no ⟨d,yes,h,ok⟩)
      omega

--@ 12335 12366 12367 | 出分后第七日请求、第十四日阅卷，第二十八日以算错申请会议，两读异；若两截止日都因关门顺延到第四十三日则分歧消失 | 第三列是此申请本身能否作50.60听证申请，固定非其他一般拒证；长关门是假设，未声称实际发生
theorem examCalendar :
  let f := fun (next21 next42 day : Nat) =>
    let initial := 7 ≤ next21
    let afterViewing := 14 < day
    (decide (initial ∧ afterViewing ∧ day ≤ next42 ∧ day ≤ next21),
     decide (initial ∧ afterViewing ∧ day ≤ next42),false)
  f 21 42 28 = (false,true,false) ∧ f 21 42 21 = (true,true,false) ∧
  f 21 42 43 = (false,false,false) ∧ f 43 43 43 = (true,true,false) := by decide

--@ 12357 12366 12367 | 成绩会议的错题技能理由须逐题说明怎样未测试应备技能，单纯争查卷不保全一般申请听证，后者须列理由且机关按发出后21日内收到 | 不同拒证各自适用，算术或正确答案事由假设说明完整，第二份按两读均及时，不以技能陈述推改分，听证排除考试落榜专路
theorem grounds :
  let f := fun (mathOrKey specific reasons general allReasons : Bool) (day : Nat) =>
    (mathOrKey || (specific && reasons),general && allReasons && decide (day ≤ 21))
  f false true false true true 21 = (false,true) ∧ f false true true false true 10 = (true,false) ∧
  f true false false true true 22 = (true,false) ∧ f false false true true false 9 = (false,false) := by decide

--@ 12357 12358 12360 12361 | 七年经验上限五年学历替代、全日制有学分实习排除，通用课程与考试均不早于申报前两年，有限经验路径课程抵六个月 | 月为整对应日，认可理工硕士已给足五年替代；工作为合格净月，student另列不可重复；其余有限技能说明满足，不推必批或能跨雇主
theorem experience :
  let f := fun (work student courseAge passAge reduction : Nat) (course : Bool) =>
    (decide (84 ≤ work+60),decide (84 ≤ work+60+student),
      course && decide (courseAge ≤ 24 ∧ passAge ≤ 24),
      decide (24 ≤ reduction + if course then 6 else 0))
  f 23 1 24 25 18 true = (false,true,false,true) ∧
  f 24 0 24 24 17 true = (true,true,true,false) ∧
  f 28 3 25 15 24 true = (true,true,false,true) ∧
  f 23 0 1 1 23 false = (false,false,false,false) := by decide

--@ 12359 12360 12361 | 一般执业外部客户费五百、有限通常百元、符合公务例外免费，有限经验路径给雇主设施签证另核一年相关性与承揽排除 | 两列独立核对，收费样例三类互斥，不涉收费条号有疑的升级；末列另假设已依50.55获证且系唯一固定工资付款方所属设施，不将承揽人当雇员
theorem employers :
  let f := fun (outside exempt contractor : Bool) (related : Nat) =>
    (if exempt then 0 else if outside then 500 else 100,!contractor && decide (12 ≤ related))
  f true false true 24 = (500,false) ∧ f false false false 11 = (100,false) ∧
  f false true false 12 = (0,true) ∧ f false false false 18 = (100,true) := by decide

--@ 12359 12364 12365 | 发证期至多两年，届满前提交维持到不利终局；不满足续期可成拒绝理由并可附最多三年限制 | 年月取对应日，届满日序100，排除50.58(4)(d)延期，已过原期，终局限拒续停撤，末列只看不合续期作不利处理后期限上限
theorem renewal :
  let f := fun (months day : Nat) (negative missing : Bool) (barYears : Nat) =>
    (decide (months ≤ 24),decide (day < 100) && !negative,missing && decide (barYears ≤ 3))
  f 24 99 false true 3 = (true,true,true) ∧ f 25 100 false true 4 = (false,false,false) ∧
  f 24 80 true false 1 = (true,false,false) := by decide

--@ 12362 12363 12345 | 直接竞争关系和技术利益须分别向客户披露；规划师查核程序自签证、企业报告资料自应报日各保五年 | 一份普通减毒计划，独立判断与善意合理努力均满足，同一设施不同文书，日期为年序同月日，届满前为必须仍保，届满后不排其他法继续持有
theorem independence :
  let f := fun (interest competitor : Bool) (cert due now : Nat) =>
    (interest,competitor,decide (now < cert+5),decide (now < due+5))
  f true false 2018 2019 2023 = (true,false,false,true) ∧
  f false true 2019 2018 2023 = (false,true,true,false) ∧
  f true true 2022 2021 2024 = (true,true,true,true) := by decide

--@ 12334 12338 12345 | 有证件的检查人紧急保护目的可在非常规时间进场，普通记录复制仍限合理时间，已逾合理期不交相关资料可触发执法 | 限减毒章规定的设施与保管资料，法定证件齐全，拒交单独核对，经机关认为相关且已要求，不推行政罚必成立或解决宪法授权
theorem inspection :
  let f := fun (reasonable protect relevant overdue : Bool) =>
    (reasonable || protect,reasonable,relevant && overdue)
  f false true true false = (true,false,false) ∧ f false false true true = (false,false,true) ∧
  f true false false true = (true,true,false) := by decide

--@ 12336 12337 12345 | 高危单项另降门槛与混合物微量排除相交，达到微量界本身可排但特别关注类别除外；排除仍要资料 | 单一已知混合物，普通与特别关注分案，符合50.10降低前提且无冲突联邦特别限量。假设量150、议定低额100与原额200，浓度序10代表适用微量界，非实际法定数值，另已报其他物质
theorem mixtures :
  let f := fun (lower special : Bool) (concentration : Nat) =>
    let out := decide (concentration ≤ 10) && !special
    let count := if out then 0 else 150
    (count,decide ((if lower then 100 else 200) < count),out)
  f true false 10 = (0,false,true) ∧ f true true 10 = (150,true,false) ∧
  f false false 11 = (150,false,false) ∧ f true false 11 = (150,true,false) := by decide

--@ 12340 12342 12343 12347 | 非优先或未受机关特别要求的小量或不足十全职设施仍可免报，实际申报时附费表且物量不近似平衡须说明；大户首报偶年免首轮计划 | 既往起始年以后，正面要求另已满足，有效报告已按期提交时才核附件；计划列仅普通大户且至少十人、当年须报，排除替代，平衡系外部判断
theorem smallFacilities :
  let f := fun (small : Bool) (staff : Nat) (priority ordered filed even first balanced : Bool) =>
    ((small || decide (staff < 10)) && !(priority && ordered),filed,filed && !balanced,
      !small && decide (10 ≤ staff) && even && !first)
  f true 12 true false false true false false = (true,false,false,false) ∧
  f false 9 true true true true true false = (false,true,true,false) ∧
  f false 10 false false true true true true = (false,true,false,false) ∧
  f false 10 true false true true false true = (false,true,false,true) := by decide

--@ 12348 12349 12354 12355 | 计划及摘要覆盖同日应报物质和单元，摘要附规划师证明和两类磅变化，更新逾原定进度另解释 | 固定正常两年一轮，单物质单元，摘要其他项已具，原计划列定改进项目。未解50.47指向50.44(8)的疑似错号
theorem ordinaryPlan :
  let f := fun (chemical unit cert useDelta byproductDelta onSchedule explained : Bool) =>
    (chemical && unit && cert && useDelta && byproductDelta,onSchedule || explained)
  f true true true true false true false = (false,true) ∧
  f true true true true true false false = (true,false) ∧
  f true false true true true false true = (false,true) ∧ f true true true true true false true = (true,true) := by decide

--@ 12350 12351 12352 12353 | 找不到技术或唯一路线技术不可行仍须识别各单元使用成本但免量化；明显经济不可行可停止该技术评估却不单独触发使用成本豁免 | 仅一生产单元、至多一项，已做含各类型的搜寻，技术不可能取明显者，经济不可行情形其余条件具备，不判后续采用
theorem costDuties :
  let f := fun (found impossible uneconomic : Bool) =>
    (found,found && (impossible || uneconomic),true,found && !impossible)
  f false false false = (false,false,true,false) ∧ f true true false = (true,true,true,false) ∧
  f true false true = (true,true,true,true) ∧ f true false false = (true,false,true,true) := by decide

--@ 12371 12372 | CC-01同时列塑料与金属铸模，码相同不能独自替代产品与工艺相似，分段选择另有裁量 | 样例只取表中16及17项，假定已另认某两产品不相似，未据材料名本身推不相似或优先用户资格
theorem pairedCodes :
  let f := fun (item : Nat) (similarProduct similarProcess : Bool) =>
    (decide (item = 16 ∨ item = 17),similarProduct && similarProcess)
  f 16 true true = (true,true) ∧ f 17 false true = (true,false) ∧ f 16 true false = (true,false) ∧
  f 15 true true = (false,true) := by decide

--@ 12347 12374 12375 12376 | 一计划两更新后可选环境体系，单有标准不足，须全周期、独立审计、全部受管物质列重要面向，偶年改交进度且进度不足须解释 | 其余体系条件俱备，以实际择用与报告年度为另外输入，未证明体系有效性或已获批准
theorem management :
  let f := fun (updates : Nat) (fullCycle audit allIdentified used even missed : Bool) =>
    (decide (2 ≤ updates) && fullCycle && audit && allIdentified,used && even,used && even && missed)
  f 1 true true true false true true = (false,false,false) ∧
  f 2 false true true false true false = (false,false,false) ∧
  f 2 true true false false true true = (false,false,false) ∧
  f 2 true true true true true true = (true,true,true) ∧
  f 3 true true true true false true = (true,false,false) := by decide

--@ 12368 12377 | 环境体系首份进度的合格签字人，普通规划师16学分或资质，有限另有两年实施审计路径，体系专业人员有记录训练16小时或雇主两年减毒经验 | 已有各自基础资质，比较同一假设数字分别指认可学分与有记录训练小时，两经验条件分别输入，有限仅雇主所有，专业人员雇主经营也可，非继续教育续期
theorem qualifiedSigners :
  let f := fun (amount : Nat) (credential own operates : Bool) (auditYears turYears : Nat) =>
    let general := decide (16 ≤ amount) || credential
    (general,own && (general || decide (2 ≤ auditYears)),
      decide (16 ≤ amount) || ((own || operates) && decide (2 ≤ turYears)))
  f 15 false true false 2 1 = (false,true,false) ∧ f 15 false false true 2 2 = (false,false,true) ∧
  f 15 true true true 0 1 = (true,true,false) ∧ f 16 false false false 0 0 = (true,false,true) := by decide

--@ 12369 12380 | 资源计划只聚焦列名阈下物或报告除外物可免额外教育；涉及水则初12含6、每四年追加9且三域各3 | 2010以后，已完成首四年，持续签证，额外计入总量以三域相加，其他学分已从追加项排除，不推无须规划师签字
theorem credits :
  let f := fun (chemicalOnly : Bool) (initial applied energy water waste : Nat) =>
    chemicalOnly || decide (12 ≤ initial ∧ 6 ≤ applied ∧ 9 ≤ energy+water+waste ∧ 3 ≤ energy ∧ 3 ≤ water ∧ 3 ≤ waste)
  f true 0 0 0 0 0 = true ∧ f false 12 6 4 3 2 = false ∧
  f false 12 5 3 3 3 = false ∧ f false 12 6 3 3 3 = true := by decide

--@ 12347 12379 | 相邻两次计划机会各可用资源替代，联合恰少双替代，第一次选后下一次须回减毒并交资源进度，四年后恢复可选 | 已完成首份与两更新，持续适用，偶年间隔两年，无其他替代。第一次之前无资源替代，所有法定摘要包括两签、资产、目标、基量和预计变化均在7月1日前含当日交，第二次所需进度已交
theorem twoCycles :
  let ok := fun (x y : Bool) => !(x && y)
  let duties := fun (x y : Bool) => (ok x y,!y,x && !y)
  (∀ x, ok x false = true) ∧ (∀ y, ok false y = true) ∧
    ok true true = false ∧ duties true false = (true,true,true) ∧
    (ok true false && ok false true) = true := by
    dsimp
    simp

--@ 12347 12379 | 任一三轮备选集合上，逐期检查替代资格忽略回转约束对全部组合无影响恰在集合不含相邻双选 | 首次已有资格，普通计划与资源计划二选一，依法交摘要和进度，忽略额外外部限制时用全域。反例针对省略约束的假设审核器
theorem resourceNeutral (candidates : Bool → Bool → Bool → Prop) :
    (∀ a b c, candidates a b c → (¬ (a ∧ b) ∧ ¬ (b ∧ c))) ↔
    ¬ ∃ a b c, candidates a b c ∧ b ∧ (a ∨ c) := by
  constructor
  · rintro h ⟨a,b,c,e,y,w⟩
    rcases w with x|z
    · exact (h a b c e).1 ⟨x,y⟩
    · exact (h a b c e).2 ⟨y,z⟩
  · intro h a b c e
    exact ⟨fun ⟨x,y⟩ => h ⟨a,b,c,e,y,Or.inl x⟩,fun ⟨y,z⟩ => h ⟨a,b,c,e,y,Or.inr z⟩⟩

--@ 12381 12382 12386 | 资源摘要中基线可为总量或单位量，仍须说明到下个偶年七月一日预期变化和目标，目标不能代预计量 | 固定有明确产品单位，一项水资源，完整计划另含估计方法，摘要其他项齐备，日期以0701整数表示，前提为当年提交
theorem baseline :
  let f := fun (total perUnit method target change : Bool) (day : Nat) =>
    ((total || perUnit) && method,(total || perUnit) && target && change && decide (day ≤ 701))
  f false true true true true 701 = (true,true) ∧ f true false true true false 701 = (true,false) ∧
  f true false false true true 630 = (false,true) ∧ f false true true true true 702 = (true,false) := by decide

--@ 12383 12384 12385 12386 | 资源识别清单仍列不可行候选，逐项技术评价与量化实施费节约区分；只有技术不可行候选可免量化而不清空摘要识别项 | 识别至多一项，非实施项，技术评价已进行，不能从豁免推出不必考虑其他经济影响
theorem resourceOptions :
  let f := fun (candidate infeasible listed measured : Bool) =>
    (!candidate || listed,!candidate || infeasible || measured)
  f true true false false = (false,true) ∧ f true false true false = (true,false) ∧
  f true true true false = (true,true) ∧ f false false false false = (true,true) := by decide

--@ 12513 12514 12515 12552 | 连停一年不等于废弃，须非依规临停且不完全合规；本章小容积或非废油特种废物豁免不自动排除其他应急权 | 首列仅章内弃置定义，次列限业主运营者、无其他豁免，末列另按21C或21E有授权且机关认有必要。临停合规含五年、通报等门
theorem abandoned :
  let f := fun (months gallons : Nat) (temporary compliant waste oil action : Bool) =>
    (decide (12 ≤ months) && !temporary && !compliant,decide (110 < gallons) && !(waste && !oil),action)
  f 12 111 true true false false false = (false,true,false) ∧
  f 12 110 false false false false true = (true,false,true) ∧
  f 13 120 false false true true true = (true,true,true) ∧
  f 11 120 false false true false true = (false,false,true) := by decide

--@ 12514 12517 12518 12519 12520 | 机关合理要求测试、资料和查抄，业主运营任一完成即足行为要求，但监测被改动或记录迟缺、提交失真不能靠另一方交件补足 | 两人均在适用域，要求在指定期内同一整包，核履行不分摊连带责任，记录及监测为唯一一份，各类完备准确合给
theorem jointPerformance :
  let f := fun (owner operator truth promptLogs monitored tamper : Bool) =>
    let done := owner || operator
    (done,done && truth && promptLogs && monitored && !tamper)
  f false true true true true false = (true,true) ∧ f true false true false true false = (true,false) ∧
  f true true true true true true = (true,false) ∧ f false false true true true false = (false,false) ∧
  f false true false true true false = (true,false) := by decide

--@ 12522 12560 12523 | 违反审批可触发不可弥补损害推定，可提出适格反证，不等于已推翻；有证查疑似设施普通合理时可不预告，已预告须至少48小时 | 推定、反驳机会与进入手续分开，进入目的检查，紧急已具即时必要，证件与许可问题固定，未判司法救济或最终事实
theorem presumed :
  let f := fun (violation evidence reasonable urgent announced : Bool) (prior : Nat) =>
    (violation,violation && evidence,(reasonable || urgent) && (!announced || decide (48 ≤ prior)))
  f true true true false true 47 = (true,true,false) ∧ f true false true false false 0 = (true,false,true) ∧
  f false false false true false 0 = (false,false,true) ∧ f false true true false true 48 = (false,false,true) := by decide

--@ 12524 12525 12526 12527 | 在用单层钢罐2017历史关闭门以自用或合规旧内衬附审批有效保单排除，自用罐1989后1100加仑例外只及罐型，不免适用安装资质 | 取适用本章罐种，两个时期分案。前列指2017年8月7日前含当日须关，后列就新装只判80.17(1)是否触发及厂商书面资格和清单，保单指有效质保
theorem oldSteel :
  let f := fun (consume : Bool) (reline size : Nat) (permit warranty trained checklist : Bool) =>
    (!consume && !(decide (reline < 20070808) && permit && warranty),
      !(consume && decide (size ≤ 1100)),trained && checklist)
  f true 20070808 1100 false false false true = (false,false,false) ∧
  f true 20070808 1101 false false true true = (false,true,true) ∧
  f false 20070807 1300 true true true false = (false,true,false) ∧
  f false 20070808 1300 true true true true = (true,true,true) ∧
  f false 20060808 1300 true false true true = (true,true,true) := by decide

--@ 12528 12529 12532 12558 | 管型可组合但不替代检测与防蚀，未装触发书面通知后应禁送，已装失运仅进入可禁送分支 | 适用需装系统，三种管型之外不混用，另两装置齐全；仅考80.48(1)和(3)列举门，未装与装后失效分案，已书面通知
theorem deliveryBan :
  let f := fun (pressure euro other leak corrosion working : Bool) =>
    (pressure || euro || other,!leak || !corrosion,leak && corrosion && !working)
  f true true false true true false = (true,false,true) ∧
  f false false true false true true = (true,true,false) ∧
  f true false false true false true = (true,true,false) ∧ f false false false true true true = (false,false,false) := by decide

--@ 12530 12534 12537 | 2021年10月起损坏仅换机与连连接件一起换的集液槽连续监测义务不同，既有槽目视积液也须即清，受管液另查源路，疑漏报警须回应记载 | 仅(1)(a)更换分支，无其他安装触发，后列另固定有槽，报警疑示渗放且日期、原因、纠正齐录方达标
theorem sump :
  let f := fun (both sensor visual regulated alarm logOK : Bool) =>
    let seen := sensor || visual
    (both,seen,seen && regulated,!alarm || logOK)
  f false false true true false false = (false,true,true,true) ∧
  f true true false false true false = (true,true,false,false) ∧
  f true false false false true true = (true,false,false,true) := by decide

--@ 12521 12531 12538 | 更换三加仑桶的物理不可能例外仍守三加仑和签字证明，合伙人须普通且能约束；维护盖桶无裂孔独立 | 2015年1月2日起，固定合伙，证明如实且已送部门、其余资格完备，物理不能指任何物理方法均不可，成本不足不算
theorem replacement :
  let f := fun (size : Nat) (impossible general authority intact : Bool) =>
    (decide (5 ≤ size) || (impossible && general && authority && decide (3 ≤ size)),intact)
  f 3 true true true false = (true,false) ∧ f 4 true true false true = (false,true) ∧
  f 4 false true true true = (false,true) ∧ f 2 true true true true = (false,true) ∧
  f 5 false false false true = (true,true) := by decide

--@ 12533 12546 | 普通罐从首次接收、仅应急围堵新罐从安装起三十日登记，保管现行登记本至移除或原地永久关闭，测试资料至少四年 | 2022以后安装，月日与年度分别计，首收日距安装20日，末日无顺延，四年列限应留的完整性测试资料，不将四年充作登记本统一限期
theorem registration :
  let f := fun (day : Nat) (emergency closed : Bool) (years : Nat) =>
    (decide (day ≤ if emergency then 30 else 50),!closed,decide (years < 4))
  f 31 true false 5 = (false,true,false) ∧ f 31 false false 2 = (true,true,true) ∧
  f 51 false true 1 = (false,false,true) ∧ f 30 true false 0 = (true,true,true) := by decide

--@ 12535 12547 | 2012年8月8日起三类均须指定但可一人兼多类多设施，无人运行例外只及在场，十英尺标示及常用语言另核 | 所有人均有相应资质，运行中，其他应急维护安排及醒目多处信息齐全。第三列所有常用语言且清晰最远英尺达标
theorem unmanned :
  let f := fun (a b c unmanned present allLanguages : Bool) (feet : Nat) =>
    (a && b && c,unmanned || present,allLanguages && decide (10 ≤ feet))
  f true true true true false false 12 = (true,true,false) ∧
  f true true false true false true 10 = (false,true,true) ∧
  f true true true false false true 9 = (true,false,false) ∧
  f true true true false true true 11 = (true,true,true) := by decide

--@ 12532 12539 | 防蚀测试失败后十营业日内维修复测通过可免聘专家，豁免从失败、一般聘期从知悉起算 | 适用阴极防护系统，日数为营业日距失败，维修及通过同日，另有必要的维修更换期限独立
theorem corrosion :
  let f := fun (knew fixed hired : Nat) (passes : Bool) =>
    let excepted := passes && decide (fixed ≤ 10)
    (excepted,excepted || decide (hired ≤ knew+10))
  f 3 11 14 true = (false,false) ∧ f 3 11 13 true = (false,true) ∧
  f 0 10 20 true = (true,true) ∧ f 3 9 14 false = (false,false) := by decide

--@ 12540 12551 12546 | 受管品改另一受管品，乙醇超10或生物燃料超20即移为至少提前30日并须兼容性证明，普通改后30日；变更资料至少四年 | 日期为改换日100前后，无顺延，后报按改后首日至30日，证明为独立认可实验室列证或制造商肯定书面许可并指范围，所有系统仍须兼容
theorem fuelSwitch :
  let f := fun (ethanol bio day : Nat) (lab written : Bool) (age : Nat) =>
    let high := decide (10 < ethanol ∨ 20 < bio)
    (if high then decide (day+30 ≤ 100) else decide (100 < day ∧ day ≤ 130),
      !high || lab || written,decide (age < 4))
  f 10 20 130 false false 3 = (true,true,true) ∧ f 11 12 130 true false 4 = (false,true,false) ∧
  f 10 21 70 false false 1 = (true,false,true) ∧ f 11 22 71 false true 1 = (false,true,true) := by decide

--@ 12514 12541 12546 | 非单层且无合规连续监测才有此日盘义务，手量代替限111至1000加仑，适用资料另受四年和尽速且最长七营业日调阅约束 | 除小容量外无豁免，手量仅测试用于替代本款，不判其他罐豁免。末列测试已有记录接请求后营业日上限，及时性另核
theorem inventory :
  let f := fun (size : Nat) (single continuous : Bool) (delay : Nat) =>
    let daily := decide (110 < size) && !single && !continuous
    (daily,daily && decide (size ≤ 1000),decide (delay ≤ 7))
  f 110 false false 7 = (false,false,true) ∧ f 111 false false 8 = (true,true,false) ∧
  f 1000 false false 7 = (true,true,true) ∧ f 1001 false false 4 = (true,false,true) ∧
  f 900 false true 6 = (false,false,true) := by decide

--@ 12516 12542 12543 12548 | 相同知悉时点，罐排放与渗漏的立即排空外限24或72小时，关门不顺延行为本身；厂家书面修复再证例外仍需通过满足双概率门的适当检测 | 排放与渗漏依定义互斥分类，小时达标不证明立即性。只测免永久关闭这一分支，厂家修复并书面再证或再保，试验实际通过且其余标准满足
theorem discharge :
  let f := fun (release : Bool) (hours detection falseAlarm : Nat) (fixed pass : Bool) =>
    (decide (hours ≤ if release then 24 else 72),fixed && pass && decide (95 ≤ detection ∧ falseAlarm ≤ 5))
  f true 25 95 5 true true = (false,true) ∧ f false 25 94 4 true true = (true,false) ∧
  f true 24 97 6 true true = (true,false) ∧ f false 73 99 2 false true = (false,false) := by decide

--@ 12544 12559 | 三年第三方计划中设施合规日与最近第三方报告提交先到为准，16至18月认证门误从后者起算的净差 | 用对应月日的月序，固定报告不晚于设施合规日，排除新设、迟延及特殊重设日期，按每三年一次的既定设施
theorem certificateWindow (report facility cert : Nat) (h : report ≤ facility) :
  let good := 16+report ≤ cert ∧ cert ≤ 18+report
  let later := 16+facility ≤ cert ∧ cert ≤ 18+facility
  ((good ∧ ¬ later) ↔ good ∧ cert < 16+facility) ∧
  ((later ∧ ¬ good) ↔ later ∧ 18+report < cert) ∧
  ((∀ t, (16+report ≤ t ∧ t ≤ 18+report) ↔ (16+facility ≤ t ∧ t ≤ 18+facility)) ↔ report = facility) := by
    dsimp
    refine ⟨?_,?_,⟨?_,?_⟩⟩
    · omega
    · omega
    · intro allCases
      have upper := allCases (18+facility)
      omega
    · intro hEq t
      omega

--@ 12545 12546 12534 | 每三十日目检可由受合资格人员指导者办，须查既往应答及记录；应答齐备不替代检查日志四年保管 | 固定有疑漏旧警报且无新警，直接检查资格或合格指导其一，其他例行项目完成，末列按记录年龄判断是否仍在最低保管期内
theorem checked :
  let f := fun (authorized directed response logReady : Bool) (gap age : Nat) =>
    ((authorized || directed) && response && logReady && decide (gap ≤ 30),decide (age < 4))
  f false true true true 30 3 = (true,true) ∧ f true false false true 29 5 = (false,false) ∧
  f false false true true 29 1 = (false,true) ∧ f true false true true 31 2 = (false,true) := by decide

--@ 12548 12550 | 达报告门的排放仍走应急章通报，另向机关分别列已知部件来源及已知失效原因，未知一项不免另一项 | 外部给定是否依40章须报，不推两项未知就不用通报。仅列80.40资料项，非全部文书
theorem knownCause :
  let f := fun (reportable source cause : Bool) => (reportable,reportable && source,reportable && cause)
  f true false true = (true,false,true) ∧ f true true false = (true,true,false) ∧
  f true false false = (true,false,false) ∧ f false true true = (false,false,false) := by decide

--@ 12552 12555 12559 | 临停超过五年一般关闭规则不排新业主取得后90日内复用的特别通道，第三方检查不能靠通常三年周期未到免除 | 仅判断80.45新取得途径，非追认原先拖延，现行设备、密闭、可运行和修理合给，完成后随登记另通知
theorem reentry :
  let f := fun (months days : Nat) (newOwner passes inspected : Bool) =>
    let extended := decide (60 < months)
    (extended,extended && newOwner && passes && inspected && decide (days ≤ 90))
  f 60 90 true true true = (false,false) ∧ f 61 90 true true true = (true,true) ∧
  f 72 91 true true true = (true,false) ∧ f 70 60 true true false = (true,false) ∧
  f 65 5 false true true = (true,false) := by decide

--@ 12553 12554 12557 | 移除前两套适用清理程序累积，移除后评估须24小时内且回填前；内套新罐则安装前评估，触发污染时须先通知并完成所需应对 | 两个独立工程，其他清理条件假定满足，时点按小时整数，内套评估已先做，末列仅30日通知及附评估
theorem workSequence :
  let f := fun (api epa : Bool) (assess fill : Nat) (trigger completed copyOK : Bool) (day : Nat) =>
    (api && epa && decide (assess ≤ 24 ∧ assess < fill),!trigger || completed,copyOK && decide (day ≤ 30))
  f true true 24 24 true true true 30 = (false,true,true) ∧
  f true true 24 25 true false true 31 = (true,false,false) ∧
  f false true 18 20 false false false 15 = (false,true,false) ∧
  f true true 25 26 false false true 5 = (false,true,true) := by decide

--@ 12553 12556 | 原地永久关闭在1988年12月22日前、机关裁量认有风险且通知才有本项场地评估，完成仍须覆盖最可能污染处 | 仅早期原地完全关闭，未排其他命令，第2列只测在该门内遗漏重点位置
theorem legacy :
  let f := fun (date : Nat) (risk notified priority : Bool) =>
    let assess := decide (date < 19881222) && risk && notified
    (assess,assess && !priority)
  f 19881221 true true false = (true,true) ∧ f 19881221 true true true = (true,false) ∧
  f 19881222 true true false = (false,false) ∧ f 19880101 true false false = (false,false) := by decide

--@ 12559 12560 12328 | 检查员初拒复议信三十日内邮戳或送达，机关答复从收到算三十日；及时复议再拒才开听证门。相较一般前告无听证、拟罚须按章及时争执 | 各日自各自法定事件起算，无关门顺延，独立比较初拒、违例前告、拟罚事件。拟罚按内容合格的金额争议，检查员仅证入口不推最终提交
theorem reconsiderLetter :
  let f := fun (stamp delivery answer : Nat) (again : Bool) (objection : Nat) =>
    (decide (min stamp delivery ≤ 30) && again,decide (answer ≤ 30),false,decide (objection ≤ 21))
  f 30 33 30 true 22 = (true,true,false,false) ∧ f 31 32 31 true 21 = (false,false,false,true) ∧
  f 33 30 31 false 20 = (false,false,false,true) := by decide

--@ 12561 12562 12558 | 非预期意外包括渐进事件；前历年总量120000加仑仍在单次五十万，超一即百万，罐数过百另提年度二百万，失保属裁量禁送 | 确有纠正或第三人偿付需要，固定同一保障机制受保，金额单位千美元且不含辩护。末列指80.48(3)(e)列举入口，已书面通知，不以所列最低额度限赔
theorem assurance :
  let f := fun (expected : Bool) (volume tanks : Nat) (proof upkeep : Bool) =>
    (!expected,if volume > 120000 then 1000 else 500,if tanks > 100 then 2000 else 1000,!proof || !upkeep)
  f false 120000 100 true true = (true,500,1000,false) ∧
  f false 120001 100 false true = (true,1000,1000,true) ∧
  f false 120000 101 true false = (true,500,2000,true) ∧
  f true 120001 101 true true = (false,1000,2000,false) := by decide

--@ 12562 | 假设不相交的两组各有独立保障且每组至多百罐，分组与单组年度最低额合计相同恰在总数过百；单组新增跨百逾60日方出证明期限 | 两非空组非分担同一批，适用80.52(6)，两边比较年度面额不推实际赔偿、费率或汇总可互用，新增时限另按单组
theorem annualAggregate (left right delay : Nat) (hl : left ≤ 100) (hr : right ≤ 100)
    (pl : 0 < left) (pr : 0 < right) :
  let cap := fun n : Nat => if 100 < n then 2 else 1
  ((cap left + cap right = cap (left + right)) ↔ 100 < left + right) ∧
  (((left < left+right ∧ right < left+right) ∧ cap left < cap (left+right) ∧ delay > 60) ↔
    (101 ≤ left+right ∧ 61 ≤ delay)) := by
    dsimp
    split <;> split <;> split <;> omega

--@ 12563 12564 12565 | 石油罐清理基金路径与地方政府专门路径分开，合格保险可共用；第9机制取得即须后备信托且限地方政府 | 适用石油设施，第一列按非地方政府且满足21J及503章并获保障，第二为合格险，末列假定另授权选第9时看两道条件，未定承保
theorem financialRoutes :
  let f := fun (municipal qualified policy trust : Bool) =>
    (!municipal && qualified,policy,municipal && trust)
  f false true true false = (true,true,false) ∧ f true true true false = (false,true,false) ∧
  f true false false true = (false,false,true) ∧ f false false true true = (false,true,false) := by decide

--@ 12566 12567 | 终止后六十天替补限与始终有效要求互不替代；保险因未缴费最早第十日普通第六十日，保证工具自双方较迟收件后一百二十日 | 起日为业主收件，另一收件不早，保险人有能力，无其他终止理由，固定只靠两工具且新旧当日无缝衔接，终止按最早生效，日无顺延
theorem replacementGap (days delta : Nat) :
  let standard := 60
  let early := 10
  let guarantee := delta + 120
  ((days ≤ standard ∧ ¬ days ≤ early) ↔ 11 ≤ days ∧ days ≤ 60) ∧
  (days ≤ standard → days ≤ guarantee) ∧
  ((days ≤ guarantee ∧ ¬ days ≤ standard) ↔ 61 ≤ days ∧ days ≤ delta + 120) := by
    dsimp
    omega

--@ 12568 12569 12572 | 财年资料150日起限仅在指定自保路径，另有适用会计报告；破产启动后十日认证邮寄和七营业日调取不被年报替代 | 仅80.54(10)(c)业主，适用时补会计报告，其他年报与登记齐全，已破产且触发调取，分别以财年末、破产启动、机关请求为零，七营业日为外限
theorem separateRecords :
  let f := fun (yearly : Nat) (need report cert : Bool) (filing access : Nat) =>
    (decide (yearly ≤ 150) && (!need || report),cert && decide (filing ≤ 10),decide (access ≤ 7))
  f 150 true false true 10 7 = (false,true,true) ∧ f 150 false false false 9 7 = (true,false,true) ∧
  f 151 true true true 10 8 = (false,true,false) ∧ f 120 true true true 11 4 = (true,false,true) := by decide

--@ 12569 12571 12515 | 仅临停仍须维持与证明财务保障并保有文件，完整关闭或出售日解除本项，存续其他环境义务独立 | 限卖方且不再经营或保有，旧文件其他最低保管义务另核，存续项为另有法定责任
theorem afterSale :
  let f := fun (sold closed document other : Bool) =>
    let due := !(sold || closed)
    (due,due && !document,other)
  f false false false true = (true,true,true) ∧ f false false true false = (true,false,false) ∧
  f true false false true = (false,false,true) ∧ f false true false true = (false,false,true) := by decide

--@ 12565 12570 12573 | 后备信托不足时必要纠正费用优先，余额按认证和有效裁令收件先后给付；组合担保补足或另保均看最早周年 | 适用非州担保、已指示拨款，机关确认总需可超额；单位千元，资金100、必要纠正60、两等序无并列的索赔各30，余额不足额部分支付仅作序位模拟。补足义务单独给定余额已低于要求
theorem priorityClaims :
  let f := fun (firstSecond : Bool) (annOne annTwo day : Nat) (funded alternative : Bool) =>
    let residual := 100 - 60
    let earlier := min 30 residual
    let later := min 30 (residual - earlier)
    (if firstSecond then earlier else later,if firstSecond then later else earlier,
      (funded || alternative) && decide (day ≤ min annOne annTwo))
  f true 140 200 141 true false = (30,10,false) ∧ f false 200 140 140 false true = (10,30,true) ∧
  f true 180 100 80 false false = (30,10,false) := by decide

--@ 10941 10942 10944 | 环境法典总题归档日、其他沉默题次日，地方更严自有权与罚款执行另受明示保留 | 仅按法典文本，排除更高位特别生效日，固定地方适格卫生机关已有立法权且认有必要，明文排除就两项分别给定
theorem titleTiming :
  let f := fun (general : Bool) (days : Nat) (localBar fineBar : Bool) =>
    let live := general || decide (1 ≤ days)
    (live,live && !localBar,live && !fineBar)
  f true 0 false false = (true,true,true) ∧ f false 0 false false = (false,false,false) ∧
  f false 1 true false = (true,false,true) ∧ f false 1 false true = (true,true,false) := by decide

--@ 10943 10946 10950 | 阻挠合法检查可申请令状，已出示仍阻挠才入本款十至五百；地方无报告或报告后被认不足，合理期过可代执 | 固定合理检查及书面催办在先，阻挠事实按令状前后独立，罚额仅本款，代执系权限，未推当然签发或罚款
theorem warrant :
  let f := fun (obstruction warrantShown later report inadequate : Bool) (amount : Nat) =>
    (obstruction,warrantShown && later && decide (10 ≤ amount ∧ amount ≤ 500),!report || inadequate)
  f true false true false false 500 = (true,false,true) ∧
  f true true true true false 10 = (true,true,false) ∧
  f true true true true true 501 = (true,false,true) ∧
  f false true false true false 20 = (false,false,false) := by decide

--@ 10947 10948 10949 | 居所境外且只走公告须张贴并连续五日中登报三日，七日申请与三十日开听均从送达，终局不利另可诉 | 通告方式假定行政机关已定合法送达日序零，书面申请，有理由延期且获准合并，假定末列确属受损利害人且已得有关命令的终局决定
theorem serviceHearing :
  let f := fun (posted : Bool) (ads request hearing : Nat) (extension final : Bool) =>
    let served := posted && decide (3 ≤ ads)
    (served,served && decide (request ≤ 7),served && decide (request ≤ 7) && (extension || decide (hearing ≤ 30)),final)
  f true 3 7 31 false true = (true,true,false,true) ∧ f false 5 2 25 false false = (false,false,false,false) ∧
  f true 2 1 18 false false = (false,false,false,false) ∧ f true 3 8 15 false true = (true,false,false,true) ∧
  f true 4 7 33 true false = (true,true,true,false) := by decide

--@ 10948 10950 | 七日未请或听后至少部分维持，每日不履行另成事项；三日逐项定罪金额三十至一千五百，补充罚仅无其他罚 | 履行期已满，三日均仍违反有效义务，单日单项，未处理待听期及罚则竞合，补充罚为独立另一行为
theorem daysOfBreach :
  let f := fun (petition : Nat) (upheld other : Bool) (total : Nat) =>
    let applies := decide (7 < petition) || upheld
    (applies,applies && decide (3 * 10 ≤ total ∧ total ≤ 3 * 500),!other)
  f 8 false true 30 = (true,true,false) ∧ f 7 true false 1501 = (true,false,true) ∧
  f 5 false false 900 = (false,false,true) ∧ f 3 true true 1500 = (true,true,false) := by decide

--@ 10951 10952 10948 | 个别变通须显失公正且不悖最低标准，书面授予须公示备案；非预定撤改另有书面通知与听取机会 | 公示指合理时间可调阅且已报专员。三列分别判断裁量入口、既授文书及未预定部分的程序，通过机会不强求实际出席
theorem variance :
  let f := fun (unjust consistent written available filed notified opportunity : Bool) =>
    (unjust && consistent,written && available && filed,notified && opportunity)
  f true true true true false true true = (true,false,true) ∧
  f true false true true true true false = (false,true,false) ∧
  f false true true false true false true = (false,false,false) := by decide

--@ 10956 10957 10976 10977 10979 | 同镇同时两类限制可共用说明会与听证；同一封双会通知先于说明会14日且说明会先于听证7日即涵盖21日门 | 固定应通知者、两章认证信同日同址，距离均为日历日，不免其他人各自通知。沿海12.03开头章节号可疑，按本章及130章105条语境
theorem sharedEvents (sent meeting hearing : Nat) :
  let short := sent+14 ≤ meeting ∧ meeting+7 ≤ hearing
  (short ↔ short ∧ sent+21 ≤ hearing) ∧
  ((∃ d, sent+14 ≤ d ∧ d+7 ≤ hearing) ↔ sent+21 ≤ hearing) := by
    dsimp
    refine ⟨?_,⟨?_,?_⟩⟩
    · omega
    · rintro ⟨d,h,j⟩
      omega
    · intro h
      exact ⟨sent+14, by omega⟩

--@ 10958 10978 10979 10970 10991 | 同场听证先部门后民选再获准机关再申请评论者，临场补发言仍酌定，内陆四周内送建议；两章另可办说明会不替代 | 两议题同镇并行，所有四类都有，顺序位置严格，出席补发言已获裁量许可合给，周以7日，单独状态介绍只是在相关市镇的可选活动
theorem hearingOrder :
  let f := fun (dept election agency comments days : Nat) (extraGranted formalHearing : Bool) =>
    (formalHearing && decide (dept < election ∧ election < agency ∧ agency < comments),
      formalHearing && extraGranted,formalHearing && decide (days ≤ 4*7))
  f 1 2 3 4 28 false true = (true,false,true) ∧ f 1 3 2 4 29 true true = (false,true,false) ∧
  f 1 2 3 4 26 true false = (false,false,false) := by decide

--@ 10959 10960 10966 10987 | 沿海听证记录关闭后14日请求划界与记录结束即可采令可重叠；令后更正沿海利害人和内陆所有权人资格不同，均查15日安排 | 已发拟议通知，适格有理由相信界线误画，排除迟延正当理由，令后15日指安排非完成，权限不等于当日可不顾未结请求
theorem boundaryReview :
  let f := fun (postClose : Nat) (owns : Bool) (arrange : Nat) =>
    (decide (postClose ≤ 14),decide (0 < postClose),decide (arrange ≤ 15),owns && decide (arrange ≤ 15))
  f 14 false 15 = (true,true,true,false) ∧ f 15 true 15 = (false,true,true,true) ∧
  f 2 true 16 = (true,true,false,false) := by decide

--@ 10961 10962 10963 10982 10983 10984 | 两种湿地命令登记后同寄图令予原通知利害人及书记与估价机关，内陆另有契据边注；两地索引要求各取决于是否已设 | 以非登记土地为例，合规录入含图令、名单及卷页，寄发均认证邮件，索引指申请附相关参照，不推沿海另法免边注
theorem recording :
  let f := fun (core margin mailed town coastIndex inlandIndex : Bool) =>
    (core && mailed && town,core && margin && mailed && town,coastIndex,inlandIndex)
  f true false true true true false = (true,false,true,false) ∧
  f true true true true false true = (true,true,false,true) ∧
  f true true true false false false = (false,false,false,false) := by decide

--@ 10964 10965 10985 10986 | 沿海及内陆修改均及受影响估价业主、废止均追原令所录名单，迁移后可各有一人只落一列；修改另随必要划界 | 仅特款收件人及划界明列义务，不减一般送达，通知听证已足，内陆13.13仅引13.05不视为免听证
theorem turnover :
  let f := fun (amend current original boundary : Bool) =>
    (if amend then current else original,amend && boundary)
  f true true false true = (true,true) ∧ f false true false true = (false,false) ∧
  f true false true false = (false,false) ∧ f false false true false = (true,false) := by decide

--@ 10967 10968 10988 10989 | 两类一般状态复核利害申请触发实地查看、有显变须应对；违法核查机关请求必查，内陆相邻人另有酌给路径 | 对内陆湿地非仅洪泛地，申请路径分别判，机关限保护委员会、市长或镇选举委员，非认沿海私人绝无他途
theorem inspectionRoute :
  let f := fun (generalReview interested official neighbor changed : Bool) =>
    (generalReview && interested,generalReview && interested && changed,
      !generalReview && official,!generalReview && !official && (neighbor || interested))
  f true true false true true = (true,true,false,false) ∧
  f false true false true false = (false,false,false,true) ∧
  f false false true false true = (false,false,true,false) ∧ f true true false false false = (true,false,false,false) := by decide

--@ 10969 10990 | 仅为租户且有利益时沿海90日门与内陆25年租约加90日门，差集为按时短租 | 限质疑等同未补偿征收的特别诉请，非所有人或抵押人，承租权确属一般利益，年数按租期，收到通知起算，无顺延，不推实体胜诉
theorem tenants (years days : Nat) :
  let coast := days ≤ 90
  let inland := 25 ≤ years ∧ days ≤ 90
  (inland → coast) ∧ ((coast ∧ ¬ inland) ↔ days ≤ 90 ∧ years < 25) := by
    dsimp
    omega

--@ 10971 10973 10992 10996 | 两地早前命令继续有效不妨历史桑迪例外，符合10.61启动且12月26日前含当日获证者可跨年续至次年2月界 | 仅2012年紧急文本，既有冲突命令，有效证据，示例避2013年2月23日当日歧义，未作现行通用授权
theorem sandy :
  let f := fun (started : Bool) (approval work : Nat) =>
    (true,started && decide (approval ≤ 20121226 ∧ work < 20130223))
  f true 20121226 20130222 = (true,true) ∧ f true 20121227 20130101 = (true,false) ∧
  f true 20121215 20130224 = (true,false) ∧ f false 20121225 20130101 = (true,false) := by decide

--@ 10954 10974 10993 | 沿海特定市镇列准活动仍查131章40条，内陆偶毁重建原址不增尺寸仍核越线授权 | 两宗地独立，既有建筑，越界指向水一侧形成障碍，第一列限沿海列准且另法要求已满足，不推最终施工许可
theorem restore :
  let f := fun (permitted wetlandsOK accidental sameSite enlarged across authorized : Bool) =>
    let restoreOK := accidental && sameSite && !enlarged
    (permitted && wetlandsOK,restoreOK,restoreOK && (!across || authorized))
  f true false true true false true false = (false,true,false) ∧
  f true true true true false true true = (true,true,true) ∧
  f false true true false false false true = (false,false,false) ∧
  f true true true true true false true = (true,false,false) := by decide

--@ 11138 11139 11140 | 申请时本州非薪折全员至少半数，企业与业主近三年环境定罪分开，专做中介和不在有效名单者各挡资格 | 项目现场口径、同单位FTE，有合格再生或制造活动且现守法，定罪均在三年期内不取临界，名单限本期并排金属与危险废物。无当然获款
theorem eligibleBusiness :
  let f := fun (here total : Nat) (company owners broker listed metal : Bool) =>
    (decide (total ≤ 2*here) && !company && !owners && !broker,listed && !metal)
  f 5 10 false false false true false = (true,true) ∧ f 4 9 false false false true false = (false,true) ∧
  f 5 9 true false false true false = (false,true) ∧ f 5 9 false true false true false = (false,true) ∧
  f 4 7 false false true true true = (false,false) ∧ f 4 8 false false false false false = (true,false) := by decide

--@ 11140 11142 11143 11145 | 项目发布前至少30日公告与截止后90日内对完整件评分，双方签约才成授予，原二十五万可调，授予本身无许可效果 | 已获条件授予者独立核签约，金额列限无调整，未由达标推获奖。第一时钟指发申请材料，第二自截止而非提交
theorem recyclingAward :
  let f := fun (advance rank amount : Nat) (state firm : Bool) =>
    (decide (30 ≤ advance ∧ rank ≤ 90),state && firm,decide (amount ≤ 250000),false)
  f 30 90 250000 true false = (true,false,true,false) ∧
  f 29 89 250001 true true = (false,true,false,false) ∧
  f 31 91 220000 true true = (false,true,true,false) := by decide

--@ 11143 11144 11146 | 同批多次申报再生与买而不用为调查信号，知悉违规指称可暂缓，机关认定重大证据才触发本款强制撤终，终止书面通知全退六十日 | 已签约且须报进度及列账单，只考授予舞弊或不当支出，独立给定机关认定及终止，未从信号自动推欺诈，排其他正当理由
theorem grantFraud :
  let f := fun (twice unused allegation proof ended allReturned : Bool) (elapsed : Nat) =>
    (twice || unused,allegation || proof,proof,!ended || (allReturned && decide (elapsed ≤ 60)))
  f true false true false false false 90 = (true,true,false,true) ∧
  f false true true true true true 61 = (true,true,true,false) ∧
  f false false false true true true 60 = (false,true,true,true) ∧
  f false false false false false false 0 = (false,false,false,true) := by decide

--@ 11240 11242 11243 | 计量终端按进入系统量减转售其他公共系统，未计量季节户从服务900人起按人口、核定日用量与运行天数，以下三档 | 均为公共系统直供，示例计量用千加仑210减30，估算人日100加仑开20日，未计量至少25人。输出为计费千加仑和固定档号，互斥项记零
theorem seasonalWater :
  let f := fun (meter : Bool) (count : Nat) =>
    if meter then (210-30,0) else
      if 900 ≤ count then (count*100*20/1000,0) else
        (0,if count ≤ 100 then 1 else if count ≤ 200 then 2 else 3)
  f true 900 = (180,0) ∧ f false 900 = (1800,0) ∧ f false 899 = (0,3) ∧
  f false 100 = (0,1) ∧ f false 101 = (0,2) ∧ f false 201 = (0,3) := by decide

--@ 11244 11245 11246 | 普通供水者转嫁行政费至多5%且逾期息罚自负，投资者所有另由公用事业部门定分收，均不自动免六年记录 | 固定年度费1000，整数美元，首列仅普通户转嫁门，第二列主管机构，第三列未满最低留存年限，以会计期起算。投资者具体金额另核
theorem waterUsers :
  let f := fun (investor : Bool) (admin : Nat) (interest : Bool) (age : Nat) =>
    (!investor && decide (admin*100 ≤ 5*1000) && !interest,investor,decide (age < 6))
  f false 50 false 5 = (true,false,true) ∧ f false 51 false 6 = (false,false,false) ∧
  f false 50 true 4 = (false,false,true) ∧ f true 40 false 3 = (false,true,true) := by decide

--@ 11239 11247 11248 11251 | 饮水费财政年度有效须另源州款匹配联邦额75%，收费结余只能冲未来、不能补匹配；冲突联邦条款仅替代相抵要求 | 正联邦拨款，前两列法定门与误并结余，经营及收取冲突已由外部确定，余款归指定基金另账专用，未定具体年有无拨款
theorem waterMatch (state receipts federal : Nat) (conflict rule federalRule : Bool) :
  let live := 3*federal ≤ 4*state
  let counted := 3*federal ≤ 4*(state+receipts)
  let applied := if conflict then federalRule else rule
  ((counted ∧ ¬ live) ↔ 4*state < 3*federal ∧ 3*federal ≤ 4*state+4*receipts) ∧
  ((applied ≠ rule) ↔ conflict ∧ federalRule ≠ rule) := by
    dsimp
    constructor
    · omega
    · cases conflict <;> simp

--@ 11249 11250 | 每一列举类别各占一独席时恰11人，供水人员至少六，另兼任两名不增本会席；年咨与季审不能互抵 | 两家全州环保组织分别占席，均非州雇员，人数上界独立，季审数为确有审查的不同季度数，未涉及修规前另咨
theorem waterPanel :
  let f := fun (others water dual : Nat) (annual : Bool) (distinctQ : Nat) =>
    (decide (11 ≤ others+water ∧ others+water ≤ 11 ∧ others < water ∧ dual = 2 ∧ dual ≤ water),
      annual && decide (distinctQ = 4))
  f 5 6 2 true 4 = (true,true) ∧ f 6 5 2 true 4 = (false,true) ∧
  f 5 7 2 true 4 = (false,true) ∧ f 5 6 1 true 3 = (false,false) ∧ f 4 7 2 false 4 = (true,false) := by decide

--@ 11298 11300 11302 11306 | 1997年5月2日起适用的废弃蔓越莓地整修门，弃用始于1959当日可，害珍稀栖息地或动季节池各可挡；州法特例不及营运与地方联邦 | 自1996年8月7日至申请持续农业使用，未走毗邻例外，水源、核心区、航流与面积等其余条件俱足，外部已认冲突，末列仅整修时州法相抵部分
theorem bogScope :
  let f := fun (app abandonedDate : Nat) (rare pool operation : Bool) =>
    let eligible := decide (19970502 ≤ app ∧ 19590101 ≤ abandonedDate) && !rare && !pool
    (eligible,eligible && !operation)
  f 19970502 19590101 false false false = (true,true) ∧ f 19970501 19590101 false false false = (false,false) ∧
  f 20130101 19581231 false false false = (false,false) ∧ f 20140101 19600101 false false true = (true,false) ∧
  f 20140101 19600101 true false false = (false,false) ∧ f 20140101 19600101 false true false = (false,false) := by decide

--@ 11300 | 共同权属三年内两块合计五英亩，单看各块可得全部零至五，联合只剩和不超五；已有每块上限时新并查冗余恰在上限和不超五 | 面积为十分之一英亩，包括整修施工全部改变面积，同期同一申请人，两块可独立取从零至上限任一网格点，无期间其他项目
theorem bogProjection (m n : Nat) (hm : m ≤ 50) (hn : n ≤ 50) :
  ((∀ a b, a ≤ m → b ≤ n → a+b ≤ 50) ↔ m+n ≤ 50) ∧
  (∀ a, a ≤ m → ∃ b, b ≤ n ∧ a+b ≤ 50) ∧
  (∀ b, b ≤ n → ∃ a, a ≤ m ∧ a+b ≤ 50) := by
    refine ⟨⟨?_,?_⟩,?_,?_⟩
    · intro h
      exact h m n (by omega) (by omega)
    · intro h a b ha hb
      omega
    · intro a h
      exact ⟨0, by omega⟩
    · intro b h
      exact ⟨0, by omega⟩

--@ 11301 11302 11304 | 农场计划须申请前批；十日内公告，公告起通常21日评论可明示加长，许可听证请求另从许可日核21日邮戳 | 主体已适格，采用认证信及足费足内容，给出无端点争议的评论日，三时钟各独立，非申请前公开听证提前期
theorem bogNotice :
  let f := fun (prior : Bool) (posted comments extended appeal : Nat) =>
    (prior && decide (posted ≤ 10),decide (comments < max 21 extended),decide (appeal ≤ 21))
  f true 10 23 28 22 = (true,true,false) ∧ f false 10 22 21 21 = (false,false,true) ∧
  f true 11 8 0 20 = (false,true,true) := by decide

--@ 11299 11301 11304 | 非申请人或业主的十人组有一成员按时书评即可；独立受损者另走个人门，新实质问题可免前评 | 限同一主张人或已按30A组成的本州十人组，特有损害差在种类或幅度且属保护范围，新问题源于重大改变且公告不可见，未推当然准许
theorem publicStanding :
  let f := fun (injury different covered aloneComment group memberComment newIssue : Bool) =>
    (injury && different && covered && (aloneComment || newIssue),group && (memberComment || newIssue))
  f false false false false true true false = (false,true) ∧
  f true true true true false false false = (true,false) ∧
  f true false true true true false false = (false,false) ∧
  f true true true false true false true = (true,true) := by decide

--@ 11305 12308 12309 12311 | 违反整修许可证可进入处罚程序，不等于无需前告；无其他例外时故意且非错误才可走独立分支 | 固定事发时有效且适用，违例已成立，前告分支输入代表有效前告且逾期无改正无方案仍持续，未判实际处罚
theorem bogSanction :
  let f := fun (term rule prior deliberate error : Bool) =>
    (term || rule,(term || rule) && (prior || (deliberate && !error)))
  f true false false false false = (true,false) ∧ f true false false true true = (true,false) ∧
  f false true false true false = (true,true) ∧ f true false true false true = (true,true) ∧
  f false false true true false = (false,false) := by decide

--@ 10670 10673 10675 | 河岸25英尺法定入口人口含九万、密度不含九千，原为200英尺处获密集区指定才切换，不废已发附条件令 | 限常流，排专宗；人口密度按1990人口调查，考较定界距离，指定已独立满足十英亩、1997年1月1日密集等实质要求
theorem riverLine :
  let f := fun (pop density : Nat) (designation existing : Bool) =>
    (if decide (90000 ≤ pop ∨ 9000 < density) || designation then 25 else 200,existing)
  f 90000 8000 false false = (25,false) ∧ f 89999 9000 false true = (200,true) ∧
  f 89999 9001 false false = (25,false) ∧ f 80000 8000 true true = (25,true) := by decide

--@ 10671 10673 | 河两侧地块充分关联或物理连接方可合算十英亩，铁路不计不透面、开裂但仍妨渗的铺面计入 | 每侧各小于十，除跨河外均连续，忽略跨市镇毗邻已划区的特殊小片，地表面积单位独立。面积达标不等于获指定
theorem riverBanks :
  let f := fun (related connected : Bool) (left right buildings cracked rail : Nat) =>
    ((related || connected) && decide (10 ≤ left + right),buildings+cracked,buildings+cracked+rail)
  f true false 6 4 2 1 3 = (true,3,6) ∧ f false true 5 4 0 2 1 = (false,2,3) ∧
  f false false 6 6 3 2 0 = (false,5,5) ∧ f false true 3 7 2 0 1 = (true,2,3) := by decide

--@ 10674 10676 | 任一人可书面请求既有指定纠正，与未能地方解决的边界争议归州机关专属解释不同 | 固定已核准区域，第一列可书面澄清裁量触发，第二列州专属非当然依请求改界，地图请求另列可得
theorem disputed :
  let f := fun (written boundary unresolved maps : Bool) => (written,boundary && unresolved,maps)
  f true false true false = (true,false,false) ∧ f false true true true = (false,true,true) ∧
  f true true false true = (true,false,true) := by decide

--@ 10699 10700 10701 | 环境重点区十公民或独立适格机关提名，至少四特征组且图不清须加图，四十五日初筛从提名与所要补料后到者起 | 仅提名必要条件，特征按不同组计，不拿同一组多项目凑数，初筛书面拒绝说明理由，时间零为收提名，补问无则记零
theorem nomination :
  let f := fun (people groups : Nat) (authority clear maps : Bool) (supplement answer : Nat) =>
    ((authority || decide (10 ≤ people)) && decide (4 ≤ groups) && (clear || maps),decide (answer ≤ supplement+45))
  f 10 4 false false true 6 51 = (true,true) ∧ f 9 5 false true false 0 45 = (false,true) ∧
  f 0 4 true true false 8 54 = (true,false) ∧ f 11 3 false false false 4 50 = (false,false) := by decide

--@ 10700 10703 10704 10705 | 四组提名与一个强因素可足区分，仍须检查十因素并作重要性认定，听证后60日决定与公报登载默认生效不相同 | 固定一项强因素且其余不强，已完成公开听证，决定与公布分别给定，无另订日期。不从单因强度推出认定或由迟延推无效
theorem designation :
  let f := fun (groups considered : Nat) (finding : Bool) (decision : Nat) (published : Bool) =>
    (decide (4 ≤ groups),decide (considered = 10) && finding,decide (decision ≤ 60),published)
  f 4 10 true 60 false = (true,true,true,false) ∧ f 5 1 true 59 false = (true,false,true,false) ∧
  f 6 10 false 60 false = (true,false,true,false) ∧ f 4 10 true 61 true = (true,true,false,true) := by decide

--@ 10705 10706 | 提名收件时全部许可已申或机关已开工各挡后续指定，高度审查门若把或改且，新增恰为仅满足一项者 | 固定指定已生效且为有管辖权EOEEA机关受理范围，专就指定效果，开工限机关项目，未消灭其他审查。假设误读非实际行政代码
theorem nominationXor (permits commenced : Bool) :
  let scrutiny := !(permits || commenced)
  let shifted := !(permits && commenced)
  ((shifted && !scrutiny) = true ↔ permits ≠ commenced) ∧
  (scrutiny = true → shifted = true) := by
    cases permits <;> cases commenced <;> decide

--@ 10699 10707 10708 10709 | 指定一年后原资格者可请求修废，拒绝一年后可请求重评；地图取用无须满一年，困难豁免仍受法定性与宗旨双限 | 限本州公民联名，排机关自提，沿用前规旧指定且未修废者也可要图，11与13整月避周年点，不推当然重开或豁免
theorem designationChange :
  let f := fun (existing : Bool) (months citizens : Nat) (byLaw hardship serves : Bool) =>
    let request := decide (12 < months ∧ 10 ≤ citizens)
    (existing && request,!existing && request,existing,!byLaw && hardship && !serves)
  f true 11 10 false true false = (false,false,true,true) ∧
  f false 13 10 true true false = (false,true,false,false) ∧
  f true 13 11 false true true = (true,false,true,false) ∧ f true 13 9 false false false = (false,false,true,false) := by decide

--@ 10761 10762 10763 | 沿海污染项目由适格市镇行政长官申请，公共道路径流或码头等现场须公共产权，认可措施不可替代签约前审批及图纸 | 固定Boston合格流域、财政承诺、已辨污染来源、公众利益与地方支持，地点限两类，措施含委员会另准，施工与放款另核
theorem watershed :
  let f := fun (chief civic road dock practices permits plans : Bool) =>
    (chief && civic && (road || dock) && practices,permits && plans)
  f true true false true true true false = (true,false) ∧
  f true false true false true true true = (false,true) ∧
  f true true true false true true true = (true,true) ∧ f false true true true true false false = (false,false) := by decide

--@ 10763 10764 10765 | 委员会须考虑可量效益与贝床恢复等优先项并向两人建议，建议不等于接纳；获选仍须图纸后签约 | 其余优先考量已知，获选、意见与许可分别输入，不把每项有利结果当必选条件。两人为主任与秘书
theorem coastalSelection :
  let f := fun (measured shellfish both accepted permits plans : Bool) =>
    (measured && shellfish && both,accepted,accepted && permits && plans)
  f true true true false true true = (true,false,false) ∧ f true false true true true true = (false,true,true) ∧
  f true true true true false true = (true,true,false) := by decide

--@ 10786 10787 10788 | 恰两加仑仍在规章容器定义内却不满足规章最低退款量词，超过两加仑定义排除；州法无此容量词，分销商州际客运例外另算 | 用液盎司每加仑128，固定普通不可降解可密封玻瓶汽水，州内销售或明确外州普通转售，法规只比本款正面触发，不推可免收
theorem soda (ounces : Nat) (interstate foreign : Bool) :
  let defined := ounces ≤ 256
  let rule := defined ∧ ounces < 256 ∧ ¬ interstate ∧ ¬ foreign
  let statute := ¬ interstate ∧ ¬ foreign
  ((statute ∧ ¬ rule) ↔ statute ∧ 256 ≤ ounces) ∧
  ((defined ∧ statute ∧ ¬ rule) ↔ statute ∧ ounces = 256) := by
    cases interstate <;> cases foreign <;> simp <;> omega

--@ 10788 10790 10791 10792 | 餐馆现场可选择收押，纯现场者可选择公众兑付；兑付中心既有者生效后15营业日、新设提前10营业日备案，单件罚额至千 | 1983年1月17日历史界，中心与餐馆分案，单独假定符合州法及规章处罚范围且单件确立，不从迟延自动推罚
theorem centers :
  let f := fun (onSite exclusive : Bool) (operating : Nat) (lag fine : Nat) =>
    (onSite,exclusive,if operating ≤ 19830117 then decide (lag ≤ 15) else decide (10 ≤ lag),decide (fine ≤ 1000))
  f true false 19830117 15 1000 = (true,false,true,true) ∧
  f true true 19830116 16 900 = (true,true,false,true) ∧
  f false false 20120712 9 1001 = (false,false,false,false) ∧
  f true true 19930121 10 500 = (true,true,true,true) := by decide

--@ 10807 10808 | PARC人口两支严格不等在恰35000镇留下字面空点，小镇项目定义的未达超额与前者有别，城市独立 | 仅镇且项目非区域全州、金额不超十万，除人口条件外小镇类型其余俱备；定义权不推获批。年度常住整数，未把市镇一概按镇测
theorem townBoundary (count : Nat) :
  let smallDefinition := ¬ count > 35000
  let strictRule := 35000 < count ∨ (count < 35000 ∧ smallDefinition)
  let inclusiveRule := 35000 < count ∨ smallDefinition
  (strictRule ↔ count ≠ 35000) ∧
  ((inclusiveRule ∧ ¬ strictRule) ↔ count = 35000) := by
    dsimp
    omega

--@ 10807 10808 10810 | LAND及PARC都需保护委员会和开地计划或初报草案，后者另需公园类委员会；实际无障碍或说明如何何时达标均可跨文书门 | 仅判所列共通及差异条件，民权评注和行政令已符合，类别与人口另足。第三列假定两者都能申请时选PARC，否则能申请者选LAND，报告契据托管机关，0无匹配、1保护、2公园
theorem parks :
  let f := fun (conservation park approved draft accessible howAndWhen : Bool) =>
    let core := conservation && (approved || draft) && (accessible || howAndWhen)
    (core,core && park,if core then if park then 2 else 1 else 0)
  f true false false true false true = (true,false,1) ∧ f true true true false false false = (false,false,0) ∧
  f true true true false true false = (true,true,2) ∧ f false true true false true true = (false,false,0) := by decide

--@ 10811 10812 10813 | 原资助不超九成，居民预订优待或歧视性差价各挡平等使用，部分转他用获批仍要替地同等价值、面积与用途 | 固定两人唯一差别为居民身份，其他相同，排特殊豁免，另有费制审批要求。金额比只测统一外限，转换另足97条及自然资源或公园价值，非必获批
theorem residents :
  let f := fun (pct : Nat) (priority : Bool) (resident visitor : Nat) (approved area value use : Bool) =>
    (decide (pct ≤ 90),!priority && decide (resident = visitor),approved && area && value && use)
  f 90 false 5 5 true true false true = (true,true,false) ∧
  f 89 true 5 5 true true true true = (true,false,true) ∧
  f 91 false 5 8 false true true true = (false,false,false) ∧
  f 60 false 7 7 true false true true = (true,true,false) := by decide

--@ 10812 | 相同使用的两人只因居住地分档，固定两档均可统一选择，逐人投影看不出反差价约束；任意候选集增加同价检查全不变恰在无异向组合 | 只测这一维度，不声称费制获批；申请人A居民B非居民，差别仅因居住地，无例外，不构实存政策改动
theorem nondiscrimination (proposals : Bool → Bool → Prop) :
    (∀ a : Bool, ∃ b : Bool, a = b) ∧ (∀ b : Bool, ∃ a : Bool, a = b) ∧
    ((∀ a b, proposals a b → a = b) ↔ ¬ (proposals true false ∨ proposals false true)) := by
  refine ⟨fun a => ⟨a,rfl⟩, fun b => ⟨b,rfl⟩, ?_⟩
  constructor
  · intro h both
    rcases both with ht|hf
    · exact Bool.noConfusion (h true false ht)
    · exact Bool.noConfusion (h false true hf)
  · intro h a b ok
    cases a <;> cases b <;> simp_all

--@ 10816 10817 10818 10824 | 97条目的租赁也可属收购，文书明示该目的排资本设施推定争执，受让名义与受益披露各自独立 | 依法授权的EEA机关，非明示者以机关首长认定输入，名义为州经相应机关，披露缺失限制效力及付款非自动解除其他责任
theorem acquiring :
  let f := fun (express classified stateNamed allIdentified disclosed : Bool) =>
    let scope := express || classified
    (scope,scope && stateNamed,scope && allIdentified && disclosed)
  f true false true true false = (true,true,false) ∧
  f false true false true true = (true,false,true) ∧ f false false true true true = (false,false,false) := by decide

--@ 10819 10820 10822 | 购买公告30日对签约，公职人员120日通知及听证60日对购买，通知同意免除不当然及听证；赠遗免估价与前者公告 | 无征收，购入及赠遗分案，同日各发公告通知，日零为发出，未另获秘书估价豁免，非DCAMM主持，核两份一年内估价
theorem publicPurchase :
  let f := fun (gift waiver : Bool) (sign hearing close appraisals : Nat) =>
    (gift || decide (30 ≤ sign),gift || waiver || decide (120 ≤ close),
     gift || decide (hearing+60 ≤ close),gift || decide (2 ≤ appraisals))
  f false false 30 50 110 2 = (true,false,true,true) ∧
  f false true 30 51 110 1 = (true,true,false,false) ∧
  f true false 15 10 20 0 = (true,true,true,true) := by decide

--@ 10821 10825 | 非营利受让后转卖欲报销费用，售价不超买价与评估公允价值较小者，通常公允价门单独不够 | 已有预先承诺，限机构合资格且费用合理必要与提案核准，无偏离，普通价格未超公允为常规检验，并未解释另句10%审批语义
theorem conservationSale (paid fair asking : Nat) :
  let normal := asking ≤ fair
  let reimbursement := asking ≤ min paid fair
  (reimbursement → normal) ∧
  ((normal ∧ ¬ reimbursement) ↔ paid < asking ∧ asking ≤ fair) ∧
  ((∀ p, p ≤ fair → p ≤ min paid fair) ↔ fair ≤ paid) := by
    refine ⟨?_,?_,⟨?_,?_⟩⟩
    · dsimp
      omega
    · dsimp
      omega
    · intro h
      have k := h fair (by omega)
      omega
    · intro h p hp
      omega

--@ 12463 12464 12465 12469 12470 | 加盟零售且需一二类执照方入经销商定义，拆解交废车身的书面去除确认与次年3月1日年证另有分工，资料现场五年 | 身份互斥，一年内正常交运且开关无不可及例外，单按经销身份不套拆解人年证，第三列为拆解人逾期，末列为适用章内最低保管期
theorem scrapRole :
  let f := fun (franchise license recycler shipment : Bool) (day age : Nat) =>
    let dealer := franchise && license
    (dealer,recycler && shipment,recycler && decide (day > 301),(dealer || recycler) && decide (age < 5))
  f true true false false 302 4 = (true,false,false,true) ∧ f true false false false 302 3 = (false,false,false,false) ∧
  f false false true true 301 1 = (false,true,false,true) ∧ f false false true true 302 5 = (false,true,true,false) := by decide

--@ 12465 12466 12473 | 含汞车件免一般回收计划不免专章，2007年起制造的含开关车受禁销，严重受损不可及免压前拆除，商业可替代时仍有气囊制动例外 | 仅车内含汞开关，销售、替换、报废分阶段，不处理新装与交付证明范围，不把豁免扩及其他条
theorem vehicleExceptions :
  let f := fun (year : Nat) (inaccessible alternative absOrAirbag : Bool) =>
    (false,decide (2007 ≤ year),!inaccessible,alternative && !absOrAirbag)
  f 2006 false true false = (false,false,true,true) ∧ f 2007 true true false = (false,true,false,true) ∧
  f 2008 false true true = (false,true,true,false) ∧ f 2008 true false false = (false,true,false,false) := by decide

--@ 12468 | 年度回收率从50%升90%，2007至2008同一回收数结论翻转区间恰46250至66599，2017达标绝对件数反低于2007 | 2007替代计划与随后适用计划，计入实际送授权地点数，比较不假定同一批开关
theorem capture (k : Nat) :
  let old := 50*92500 ≤ 100*k
  let next := 90*74000 ≤ 100*k
  let last := 90*36000 ≤ 100*k
  ((old ∧ ¬ next) ↔ 46250 ≤ k ∧ k ≤ 66599) ∧
  ((last ∧ ¬ old) ↔ 32400 ≤ k ∧ k < 46250) := by
    dsimp
    omega

--@ 12473 12474 12476 | 受管含汞基础体温计，3月3日为交方案期限，过后销售须启动，5月1日另禁售，医师必要或处方各免后一禁 | 限2008年仍售且不属专免，医师有照，第一列只核销售时回收计划门，第二列本类销售禁令，第三列两门均通过，未推市场合法
theorem separateBans :
  let f := fun (day : Nat) (filed started physician prescription : Bool) =>
    let plan := decide (day ≤ 303) || (filed && started)
    let banned := decide (501 ≤ day) && !(physician || prescription)
    (plan,banned,plan && !banned)
  f 303 false false false false = (true,false,true) ∧ f 304 true false false false = (false,false,false) ∧
  f 501 true true false false = (true,true,false) ∧ f 501 true true true false = (true,false,true) ∧
  f 502 true false false true = (false,false,false) := by decide

--@ 12475 12474 | 历史灯具年费替代条与下款不缴费或不报实施计划年证禁售句若机械并用，失去一项路径恰在两方案只成其一 | 限截至2023年完整收费年度且无别的免责，比较75.05(1)及(3)择路解释与(2)孤立或式不合，未判实际执法、未延用到2024年6月30日之后
theorem lampReadings (paid plan active annual : Bool) :
  let program := plan && active && annual
  let choice := paid || program
  let barred := !paid || !program
  ((choice && barred) = true ↔ paid ≠ program) ∧ ((!barred) = true → choice = true) := by
    cases paid <;> cases plan <;> cases active <;> cases annual <;> decide

--@ 12490 12491 12492 | 仅因面向未满12岁儿童属覆盖品，2021年12月31日前库存、二手销售、回收料致超标可排；一组件合量超千或列名纳米形态任量触发 | 固定非电子、非车辆且无其他类别，零售，年龄代表目标使用人群，回收项严格指因此达到禁止量，数值仅法定筛查
theorem componentTest :
  let f := fun (age made a b : Nat) (used recycled nano : Bool) =>
    let inside := decide (age < 12 ∧ 20211231 ≤ made) && !used && !recycled
    inside && (decide (1000 < a + b) || nano)
  f 11 20211231 600 400 false false false = false ∧ f 11 20211231 600 401 false false false = true ∧
  f 11 20211230 600 401 false false false = false ∧ f 12 20211231 0 1 false false true = false ∧
  f 11 20211231 0 1 false false true = true ∧ f 11 20211231 600 401 true false false = false ∧
  f 11 20211231 600 401 false true false = false := by decide

--@ 12493 12495 12496 | 销售禁项未触发仍须守记录调取及其他法规；首违同包装合计一件，分包超五十件触顶，善意勤勉迅改三项齐备认定才强制豁免 | 记录为须守章者，另有已成立可罚行为，均非明知，上限非实罚，包装数按零售单位，其他法义务固定存在
theorem retailUnits :
  let f := fun (kept supplied : Bool) (packages : Nat) (faith care prompt : Bool) =>
    (kept && supplied,if faith && care && prompt then 0 else min (100*packages) 5000,true)
  f true false 1 false true true = (false,100,true) ∧ f true true 51 true true false = (true,5000,true) ∧
  f true true 60 true true true = (true,0,true) ∧ f false false 49 true false true = (false,4900,true) := by decide

--@ 12499 12500 12501 12502 12503 | 停滞预警触发内部观察与联络而非自动外部发布，阶段条件消失但事件仍在则降级，原因全消则应宣终 | 仅区分预警、疑低通风、已公告非最低级污染事件，浓度及气象综合判断输入，阶段与终止分时，不使用损坏表格
theorem forecast :
  let f := fun (advisory suspected declared criteria cause : Bool) =>
    (advisory,advisory || suspected || declared,declared && !criteria && cause,declared && !cause)
  f true false false false false = (true,true,false,false) ∧
  f false true false false false = (false,true,false,false) ∧
  f false false true false true = (false,true,true,false) ∧
  f false false true false false = (false,true,false,true) := by decide

--@ 12504 12506 12508 | 已发布污染事件对源控制者按可行程度执行所列措施，法定机关可执；另有即时危险且专员认必要的事故紧急宣告及配合义务 | 单项已确认适用，执法限所列警消卫生人员及相应授权，后者另案，未从协助推责任或操作指令
theorem sourceOrders :
  let f := fun (episode controls possible officer danger advisable : Bool) =>
    (episode && controls && possible,officer && episode,danger && advisable)
  f true true false true false true = (false,true,false) ∧ f true true true false true false = (true,false,false) ∧
  f false false false true true true = (false,false,true) := by decide

--@ 12507 12510 | 收令后十日内书面复议应听仍须遵命；继续不合理或无必要可另撤改，不自动停 | 请求人既收令又受损，裁量处理为另一时点，固定未另终止，末列只问原状继续约束
theorem reconsiderAir :
  let f := fun (day : Nat) (written unreasonable needless modified : Bool) =>
    (written && decide (day ≤ 10),unreasonable || needless,!modified)
  f 10 true false false false = (true,false,true) ∧ f 11 true true false false = (false,true,true) ∧
  f 9 false false true true = (false,true,false) := by decide

--@ 10711 10712 10714 10715 | 2007年11月15日后潮地项目以须环境影响报告分强制与裁量公益审查，依水项目推定充足，已作决定须入第91章卷但不排独立权 | 限依9.02及9.12判定的潮地或内陆封闭潮地项目，日期为ENF递交，已许可建卷，裁量另须保护公众信托必要且选择行使。第四列原有权仍在
theorem tidelands :
  let f := fun (date : Nat) (report needed exercise dependent : Bool) =>
    let review := decide (20071115 < date) && (report || (needed && exercise))
    (decide (20071115 < date) && report,review && dependent,review,true)
  f 20071115 true true true false = (false,false,false,true) ∧
  f 20071116 true false false true = (true,true,true,true) ∧
  f 20071116 false true false true = (false,false,false,true) ∧
  f 20071116 false true true false = (false,false,true,true) := by decide

--@ 10726 10727 10729 | 资金各半下公益且有权属进场只是共同门，私人坝主只走贷款，偿付能力不带来优先，沿海结构一般状况可享首序仍过不了贷款的差或危门 | 限市镇或慈善或私坝，私人不含前二类，贷款其余核准，首序按前三情形之一。末列为固定基金100及利息20后两账各自金额，不计还本
theorem damFunds :
  let f := fun (publicOwner dam repay poor firstCriteria : Bool) =>
    (publicOwner,repay && (dam || poor),publicOwner && firstCriteria,(100+20)/2)
  f false true true false true = (false,true,false,60) ∧
  f true false true false true = (true,false,true,60) ∧
  f true false true true true = (true,true,true,60) ∧
  f true true false false false = (true,false,false,60) := by decide

--@ 10726 10728 | 两类资金可含必要培训但不含持续维护、获其他州或联邦资助、执行签约前成本，贷款还本仍回原用途 | 仅测试已认定合理必要的培训或维护，非申请或土地成本，原本金100，利息10均分，第一数为坝账，第二为其他防洪账
theorem loanFlows :
  let f := fun (dam ongoing earlier covered : Bool) =>
    (!ongoing && !earlier && !covered,if dam then 105 else 5,if dam then 5 else 105)
  f true false false false = (true,105,5) ∧ f false true false false = (false,5,105) ∧
  f false false true false = (false,5,105) ∧ f true false false true = (false,105,5) := by decide

--@ 10796 10797 10805 | 十至四十九人设施收费，第四种计费物起触顶，低危剔除一项有时完全不改变总额，报告或缴费逾30日另加一次千元 | 适用表列历史固定额，其他计费物数给定，新增项已达门槛且取41.07指定的一项，假定申报义务仍在，迟延天数分别自七月一日与指定到期日算
theorem feeLimit (others report invoice : Nat) :
  let fee := fun n : Nat => min 5550 (1850+1100*n)
  let add := if 30 < report ∨ 30 < invoice then 1000 else 0
  ((fee others + add = fee (others+1) + add) ↔ 4 ≤ others) ∧
  ((fee (others+1) - fee others = 400) ↔ others = 3) ∧
  (add = 0 ↔ report ≤ 30 ∧ invoice ≤ 30) := by
    dsimp
    split <;> omega

--@ 10803 10804 10805 10796 | 高低危每年各十的上限可同时达，编入后次年才生效；以2009各生效的一高一低测试单物质费差别 | 假设两样均超门，同一持续应报设施，限2008和2009报告期，41.06(3)与41.07(1)各选一项；给的是未套总额上限前的单项千一百
theorem annualLists :
  let f := fun (high low codified year : Nat) =>
    (decide (high ≤ 10 ∧ low ≤ 10),decide (codified < year),1100,if year < 2009 then 1100 else 0)
  f 10 10 2008 2008 = (true,false,1100,1100) ∧ f 10 10 2008 2009 = (true,true,1100,0) ∧
  f 11 1 2008 2009 = (false,true,1100,0) ∧ f 1 11 2008 2009 = (false,true,1100,0) := by decide

--@ 11115 11116 11117 11118 | 纸厂制造豁免不等于免防公害；普通再生按非纸每日250吨划一般与RCC，合格新运营事前三十日证明及副本仍要 | 仅制造环节适格纸厂或无其他豁免的再生，量外一般条件均足，RCC已依要求取得且合规，末列为证明送交并抄卫生局的履行门
theorem recyclingRoute :
  let f := fun (mill : Bool) (nonPaper paper : Nat) (nuisance : Bool) (advance : Nat) (copySent : Bool) =>
    (mill && !nuisance,!mill && decide (nonPaper ≤ 250),!mill && decide (250 < nonPaper),
      decide (250 < nonPaper + paper),mill || (copySent && decide (30 ≤ advance)))
  f true 350 90 true 5 false = (false,false,false,true,true) ∧
  f true 12 3 false 5 false = (true,false,false,false,true) ∧
  f false 250 1 false 30 true = (false,true,false,true,true) ∧
  f false 251 0 false 29 true = (false,false,true,true,false) := by decide

--@ 11119 11120 11121 11122 | 新址或扩未分配区，地方卫生局两份、图书馆一份、州机关双投与署名证明，后续均要报告号和开放查抄 | 其他送达足，双投各到正确机关，公开查抄由卫生局保障，合理复制费不算拒绝。末列限申请人后续编号文书
theorem siteCopies :
  let f := fun (board library : Nat) (both signed later number accessible : Bool) =>
    (decide (2 ≤ board ∧ 1 ≤ library) && both && signed,!later || number,accessible)
  f 2 1 true true false false true = (true,true,true) ∧ f 1 2 true true true true false = (false,true,false) ∧
  f 2 1 true false true false true = (false,false,true) ∧ f 2 1 true true true false false = (true,false,false) := by decide

--@ 11122 11123 11128 | 受理后21日查完整性须付技术费，适宜审查前21日收书面评论，公卫部门意见60日内，卫生局书请另须公卫报告 | 有技术费，第一列为完整性所需时间与缴费两门，不推自动完整。后两期限自独立审查期起算，提交区域正确，公卫报告制作与提交分开
theorem siteComments :
  let f := fun (paid : Bool) (check comment health : Nat) (written : Bool) =>
    (paid && decide (check ≤ 21),decide (comment ≤ 21),decide (health ≤ 60),written)
  f true 21 22 60 true = (true,false,true,true) ∧ f false 18 21 61 false = (false,true,false,false) ∧
  f true 23 14 31 false = (false,true,true,false) := by decide

--@ 11124 11125 11126 11134 | 场址单独或累积危险均挡适宜，数据不足单列也阻卫生局听证；报告明示不合标准的十四日申请可获酌情复议，改后须重发 | 以当前报告认定为准，无不足时其他项通过，资料不足未另认失败者仅测16.14明列，不否定16.15请求，重发为独立事实
theorem siting :
  let f := fun (solo cumulative insufficient : Bool) (motion : Nat) (changed : Bool) =>
    let failed := solo || cumulative
    (!failed && !insufficient,failed && decide (motion ≤ 14),changed)
  f false true false 14 true = (false,true,true) ∧ f false false true 11 false = (false,false,false) ∧
  f false false false 16 false = (true,false,false) ∧ f true false false 15 false = (false,false,false) := by decide

--@ 11127 11129 | 卫生局书面技术请求后协助到首次排定听证日即止，解释报告可继续；公共利益豁免不得削弱公众评议或机关履职 | 指第一部或16.21非法定要求，公益必要已认定，申请依规，非当然批准。末列为告知申请人后可非正式协作
theorem community :
  let f := fun (reached clarify impede silence informed : Bool) =>
    (!reached || clarify,!impede && !silence,informed)
  f true false false true true = (false,false,true) ∧ f true true true false false = (true,false,false) ∧
  f false false false false true = (true,true,true) := by decide

--@ 11131 11132 | 已分配场址的合规再生活动仅在与特定用途相容时免改，另有运营威胁并经通知听证仍可撤停改 | 限拟变为合格RCC的处置或处理设施，非仅一般用途，机关有权且程序符30A
theorem assigned :
  let f := fun (consistent threat notice heard : Bool) => (!consistent,threat && notice && heard)
  f true true true true = (false,true) ∧ f false true true false = (true,false) ∧
  f false false true true = (true,false) ∧ f true true false true = (false,false) := by decide

--@ 11133 11135 11122 | 默认填埋场申请技术费按总面积分段，10与25英亩边界相接，超实际准支部分结余返还，未付技术费挡完整 | 限整数英亩未选替代制度，仅技术费按最高额，听证费另项收支相抵，结余在程序完成后，不推补缴差额
theorem landfillFee :
  let f := fun (acres spent : Nat) (paid : Bool) =>
    let maximum := if acres ≤ 10 then 15000 else if acres ≤ 25 then 15000+1000*(acres-10) else 30000+200*(acres-25)
    (maximum,if paid then maximum-spent else 0,!paid)
  f 10 13500 true = (15000,1500,false) ∧ f 11 16000 false = (16000,0,true) ∧
  f 25 29000 true = (30000,1000,false) ∧ f 26 29100 true = (30200,1100,false) := by decide

--@ 12218 12225 12226 12229 | 持证项目出报告默认表明依标准，明示非依可破默认；异地分支不能沿用总部证，报告须区分资质等级 | 仅考认证身份和标示，非依标准声明不当然免其他法定义务，假定现行一年证未停撤，其他报告手续另核
theorem branchReport :
  let f := fun (head branch onSite disclaimed distinction : Bool) =>
    let held := if onSite then head else branch
    (held && !disclaimed,held && distinction,head && !onSite && !branch)
  f true false true true true = (false,true,false) ∧ f true false false false true = (false,false,true) ∧
  f false true false false false = (true,false,false) ∧ f true true false false true = (true,true,false) := by decide

--@ 12220 12231 12232 | 申请通常须查，EPA或所在地发证且标准至少同严可酌免初查，不排受辖后合理时间执法查阅 | 分类相当，限入口免查裁量与执法访问，假定机关认为执法检查必要且人员授权。未判技术达标
theorem reciprocity :
  let f := fun (epa resident stringent granted reasonable : Bool) =>
    let possible := (epa || resident) && stringent
    (possible,!(possible && granted),reasonable)
  f true false true true true = (true,false,true) ∧ f false true true false true = (true,true,true) ∧
  f true true false false true = (false,true,true) ∧ f false false true false false = (false,true,false) := by decide

--@ 12222 12225 12227 | 轻微不足仍有能力者可临证，同受期满至少45日前续证，及时延至书面终局，届满后未报须重申请 | 限每类经认定正式或临时资质，期满日100。56至100之间只判不满足45日与尚非过届满失败，不推这段必丧证或获延。终局为另时点
theorem renewStatus :
  let f := fun (minor capable : Bool) (day : Nat) (final : Bool) =>
    (minor && capable,decide (day+45 ≤ 100),decide (day+45 ≤ 100) && !final,decide (100 < day))
  f true true 55 false = (true,true,true,false) ∧ f false true 56 false = (false,false,false,false) ∧
  f true true 54 true = (true,true,false,false) ∧ f false true 101 false = (false,false,false,true) := by decide

--@ 12228 12233 12234 | 雇员曾受执行命令可作拒证依据，实际拒证或撤证才测本款听证，21日从收决定至机关收申请，须认证信或手交 | 申请方承担举证，内容与其他条件已足，送达方式真表示两种之一，未主张降级绝无其他救济
theorem labOrder :
  let f := fun (history denied revoked method : Bool) (decision request : Nat) =>
    (history,(denied || revoked) && method && decide (decision ≤ request ∧ request ≤ decision+21))
  f true false false true 3 20 = (true,false) ∧ f true true false true 6 27 = (true,true) ∧
  f false false true true 4 26 = (false,false) ∧ f false true false false 5 19 = (false,false) := by decide

--@ 12225 12235 | 证上项目须在所载地址醒示，机关每年至少刊名录列名称地点主任和项目类别，两种公开不互替 | 单个已获证场所，无变更，固定其他列项齐，未从刊名推转证
theorem registerPublication :
  let f := fun (visible correctAddress director categories : Bool) (issues : Nat) =>
    (visible && correctAddress,director && categories && decide (1 ≤ issues))
  f true false true true 1 = (false,true) ∧ f true true false true 2 = (true,false) ∧
  f true true true true 0 = (true,false) ∧ f false true true false 1 = (false,false) := by decide

--@ 12440 12442 | 公司一般代表须表决授权且总负责，越权自称与应报材料不完整、迟交各自构成违规路径 | 非列名高级人员，已对外自称负责，固定应报，无别的授权。未定实际制裁
theorem certificationRole :
  let f := fun (vote overall complete timely : Bool) =>
    let allowed := vote && overall
    (allowed,!allowed || !complete || !timely)
  f true false true true = (false,true) ∧ f true true false true = (true,true) ∧
  f true true true false = (true,true) ∧ f true true true true = (true,false) := by decide

--@ 12444 12445 12446 12449 | 商业或自动冲印可触发，住宅等除外优先；未外运且有特定许可可免章，等效许可的银限门不独自产生免证 | 2006年9月后，排自愿改证、过期及其他例外，特许指71.07列举且实际向POTW排，银限单位十分之一毫克每升，仅比较许可性质及适用后须另遵许可
theorem photo :
  let f := fun (commercial automatic home special hauled : Bool) (silverLimit : Nat) =>
    let subject := (commercial || automatic) && !home && !(special && !hauled)
    (subject,subject && decide (silverLimit ≤ 20))
  f true false false true false 20 = (false,false) ∧ f true true false true true 21 = (true,false) ∧
  f false true true false false 19 = (false,false) ∧ f false true false false false 20 = (true,true) := by decide

--@ 12451 12452 12453 | 受7.26的干洗业兼营指定洗衣类别排除；单生活污水等不属此门，工业排地或地表水证不能互替 | 限SIC7213或7218例外，所列排向分别判断，工业属性由事实给出，未排其他禁令，POTW另论
theorem cleanerPermit :
  let f := fun (code : Nat) (industrial ground surface : Bool) =>
    let covered := decide (code ≠ 7213 ∧ code ≠ 7218) && industrial
    (covered && !ground,covered && !surface)
  f 7213 true false false = (false,false) ∧ f 7218 true false false = (false,false) ∧
  f 7216 true true false = (false,true) ∧ f 7216 true false true = (true,false) ∧
  f 7216 false false false = (false,false) := by decide

--@ 12456 12457 12458 | 牙科废水章排除仅意外紧急处置或具规定POTW认证情形，2006年4月24日后新开业须开业前有合格装置 | 固定产生并排相关废水，只测新开业，排旧自愿项目，百分数为既定专业评定，其他条件已足，不推技术或医疗操作
theorem newDental :
  let f := fun (rare certified : Bool) (date score : Nat) (before : Bool) =>
    let gate := !rare && !certified && decide (20060424 < date)
    (gate,gate && !(before && decide (98 ≤ score)))
  f true false 20060425 95 false = (false,false) ∧ f false true 20060425 93 false = (false,false) ∧
  f false false 20060424 97 false = (false,false) ∧ f false false 20060425 98 true = (true,false) ∧
  f false false 20070101 97 true = (true,true) := by decide

--@ 12457 12459 12460 | 志愿项目按2005年2月28日与次日分组，先装者适用时间反晚；适用后回收凭据与维护及认证依据现场至少五年 | 两组均持续满足旧项目，安装不晚于2006年1月31日，未有其他排除。按既定合法回收与凭据保有分别测
theorem transitionRecords :
  let f := fun (installed now : Nat) (recycled support : Bool) (age : Nat) =>
    let active := decide ((if installed ≤ 20050228 then 20100201 else 20070201) ≤ now)
    (active,active && !recycled,active && decide (age < 5) && !support)
  f 20050228 20090101 false false 1 = (false,false,false) ∧ f 20050301 20090101 true false 1 = (true,false,true) ∧
  f 20050228 20100201 false true 0 = (true,true,false) ∧ f 20060131 20160201 true false 6 = (true,false,false) := by decide

--@ 12485 12486 12487 | 温控器承包商达到七人或非城区各可取得合格身份，提出请求后厂商供容器，每只一次管理费至多二十五 | 受辖州内HVAC承包商，仅按该身份，七人指技术或安装，厂商曾有本州销售等，收费仅看一只容器
theorem thermostat :
  let f := fun (team : Nat) (rural ask first : Bool) (charge : Nat) =>
    ((rural || decide (7 ≤ team)) && ask,decide (charge = 0) || (first && decide (charge ≤ 25)))
  f 6 true true true 25 = (true,true) ∧ f 7 false true false 1 = (true,false) ∧
  f 6 false true true 26 = (false,false) ∧ f 8 false false false 0 = (false,true) := by decide

--@ 10680 10683 | 环境正义社区按收入、少数群体比例、家庭英语、少数群体与市镇收入交互择一路。项目新增柴油量达150且持续满一年可把范围从一英里扩到五英里 | 比例百分整数，交通为扣除公共交通后的新日均，排空气门和专员个案增减，例中距2英里，已须MEPA审查、有此单一社区，结果为公众参与门
theorem environmentalJustice :
  let f := fun (income minority english town traffic months : Nat) =>
    let community := income ≤ 65 ∨ 40 ≤ minority ∨ 25 ≤ english ∨ (25 ≤ minority ∧ town ≤ 150)
    let radius := if 150 ≤ traffic ∧ 12 ≤ months then 5 else 1
    (decide community,radius,decide (community ∧ 2 ≤ radius))
  f 66 25 24 150 150 12 = (true,5,true) ∧ f 66 25 24 151 150 12 = (false,5,false) ∧
  f 65 24 24 151 149 12 = (true,1,false) ∧ f 67 40 20 190 150 11 = (true,1,false) ∧
  f 71 20 25 190 150 12 = (true,5,true) := by decide

--@ 10680 10683 | 不属前三项的社区漏算第四项，项目参与义务的漏报恰在25至不足40、镇收入至150及地理门同时满足 | 少数比例、家庭英语与收入为百分整数，避免距离边缘，位置用英里整数，已在程序内，不含专员特别决定、其他社区及空气门
theorem omittedEquity (income minority english town miles adt months : Nat) :
  let base := income ≤ 65 ∨ 40 ≤ minority ∨ 25 ≤ english
  let near := miles ≤ 1 ∨ (miles ≤ 5 ∧ 150 ≤ adt ∧ 12 ≤ months)
  let duty := near ∧ (base ∨ (25 ≤ minority ∧ town ≤ 150))
  ((duty ∧ ¬ (near ∧ base)) ↔ near ∧ 65 < income ∧ 25 ≤ minority ∧ minority < 40 ∧
    english < 25 ∧ town ≤ 150) := by
    dsimp
    omega

--@ 10679 10680 10683 | 适格完整生态恢复工程在指定地理范围，向MEPA提项目通知前45至90日另预告，项目通知须早于恢复意向至少60日，存在可选中点恰需总提前105日 | 限11.01(2)(b)4非有限项目，仅两个间隔。假定末日均一般工作日，无假日顺延，允许任意日历日送交；第二列一般ENF的预告时钟与本案项目通知不混同
theorem restorationClock (advance intent : Nat) :
  ((∃ project : Nat, advance+45 ≤ project ∧ project ≤ advance+90 ∧ project+60 ≤ intent) ↔
     advance + 105 ≤ intent) ∧
  (advance+105 ≤ intent → ¬ (advance+45 ≤ intent ∧ intent ≤ advance+90)) := by
    constructor
    · constructor
      · rintro ⟨p,h,k,l⟩
        omega
      · intro h
        exact ⟨advance+45,by omega⟩
    · omega

--@ 10681 10682 10690 | 土地改变25与50、增不透面5与10两级门，农林排除只随改变项，阈下还可由十人或机关或主动安全审查 | 全域管辖、无其他门，阈下潜在损害及意外性或组合、必要性、无过重负担等合给，机关未办结。末列仅酌情入口，未作实际决定
theorem thresholds :
  let f := fun (land impervious : Nat) (farm agency : Bool) (people : Nat) (safeguards : Bool) =>
    let lower := (decide (25 ≤ land) && !farm) || decide (5 ≤ impervious)
    let upper := (decide (50 ≤ land) && !farm) || decide (10 ≤ impervious)
    (lower,upper,!lower && safeguards && (agency || decide (10 ≤ people)))
  f 50 0 true false 10 true = (false,false,true) ∧ f 50 10 true false 9 true = (true,true,false) ∧
  f 25 4 false true 0 true = (true,false,false) ∧ f 24 4 false false 9 true = (false,false,false) ∧
  f 23 3 false true 0 false = (false,false,false) := by decide

--@ 10683 10684 10685 10686 10694 | 普通ENF30日、申请单一EIR的扩展ENF及EIR37日从公报起；书面ENF两份与电子一份，散发失当均可扩期或重做 | 仅向MEPA办公室份数，其余收件人与公示已足，电子途径获准，公布后按原定日无额外延期，末列EIR散发另测
theorem reviewDocuments :
  let f := fun (expanded electronic : Bool) (copies : Nat) (eirCirculated : Bool) =>
    (if expanded then 37 else 30,37,decide (copies < if electronic then 1 else 2),!eirCirculated)
  f false false 1 true = (30,37,true,false) ∧ f true true 1 false = (37,37,false,true) ∧
  f false true 0 false = (30,37,true,true) ∧ f true false 2 true = (37,37,false,false) := by decide

--@ 10687 10688 10689 | 特别程序须同意并咨询，明确另定可改变化通报，未承继措施不能用仅换业主除外；因自身迟延的困难不支持一般豁免 | 固定其他重大改变或仅换业主且全承继二选一，机关行动未完，无单独证书改变；非法定、非EIR加严项，严格履行不能减损害
theorem special :
  let f := fun (consent consult alteredTerms onlySuccessor adopted hardship delay : Bool) =>
    let eligible := consent && consult
    (eligible,!(eligible && alteredTerms) && !(onlySuccessor && adopted),hardship && !delay)
  f true true true false false true true = (true,false,false) ∧
  f false true false true true true false = (false,false,true) ∧
  f true true false false false false false = (true,true,false) := by decide

--@ 10691 10690 | 紧急开工仍须事前尽合理努力求批准并限最小行为，初报十日，全面补办取威胁消退与六十日先到 | 已属本需审查且确有迫近危险和必要性，只核本款，补办日取已提交规定文件日，无休假顺延
theorem emergencyFiling :
  let f := fun (effort minimal : Bool) (initial full abatement : Nat) =>
    (effort && minimal,decide (initial ≤ 10),decide (full ≤ min abatement 60))
  f true true 10 21 20 = (true,true,false) ∧ f true false 11 60 95 = (false,false,true) ∧
  f false true 9 61 81 = (false,true,false) ∧ f true true 6 19 19 = (true,true,true) := by decide

--@ 10686 10692 | 质疑要求EIR与质疑最终EIR合规的意向通知均60日，但各自决定公告与报告可得公告不等；同一最终案错用后出决定日会多放 | 另假定最终合规决定公告晚于报告可得公告20日，序零是各自正确法定公告，三位收件人齐，排假日；意向非实际诉讼时效
theorem challengeNotice :
  let f := fun (required : Bool) (filed : Nat) =>
    (decide (filed ≤ 60),decide (filed ≤ if required then 60 else 80))
  f false 61 = (false,true) ∧ f true 61 = (false,false) ∧
  f false 80 = (false,true) ∧ f true 60 = (true,true) := by decide

--@ 10695 10690 | 2026年1月30日前已有ENF不适用无旧件过渡，未报者全行动此前完成或其后60日内完成且具书证才排本版 | 非阈值结论。旧件与旧行动以1月29日及以前为界，过渡例限首日之后，书证含提议人及每一参与机关、先前完整申请与完成审查
theorem transition :
  let f := fun (oldENF beforeDate certified : Bool) (delay : Nat) =>
    oldENF || !(beforeDate || (certified && decide (delay ≤ 60)))
  f true true true 0 = true ∧ f false true false 0 = false ∧ f false false true 60 = false ∧
  f false false false 60 = true ∧ f false false true 61 = true := by decide

--@ 10744 10746 10747 | 两镇共同港规自愿启动，须各有规划代表交书面方案，推进通知日起两年提交，秘书书面延长仅加六个月 | 同港区，只比较启动后入口和后续时限，前列不足时后列仍独立按另已获通知者计，提前咨询属鼓励，月取对应日
theorem harbor :
  let f := fun (opted left right approved : Bool) (months : Nat) =>
    (opted && !(left && right),decide (months ≤ if approved then 30 else 24))
  f true true false false 24 = (true,true) ∧ f false false false false 25 = (false,false) ∧
  f true true true true 30 = (false,true) ∧ f true true true true 31 = (false,false) := by decide

--@ 10745 10748 10751 | 有指定港区总规时须保护增进依水工业容量且避免实质排斥，机关书面判定与DEP及时表态后的共同主持机会分开 | 假定其他标准已足，CZM政策一致仍单核，DEP书面于公开评论期提出，仅判必要条件与参与机会
theorem portIndustry :
  let f := fun (written coastal includesPort enhances excludes timely : Bool) =>
    (written && coastal && (!includesPort || (enhances && !excludes)),timely)
  f true true true true true true = (false,true) ∧ f true true true false false false = (false,false) ∧
  f true true false false true false = (true,false) ∧ f true true true true false true = (true,true) := by decide

--@ 10750 10751 | 批准后州项目不相容经书面认证，须环境影响报告时另走终稿路径，否则回通知评议，尽力后残余部分不适用的决定不得按一般授权下放 | 仅23.07既已启动者，未否定原规划其他部分。最后一列是一般其他事项且已有效委托时主任签名可用
theorem incompatibility :
  let f := fun (eir efforts remains delegated : Bool) =>
    (!eir,eir,efforts && remains,false,delegated)
  f true true true true = (false,true,true,false,true) ∧ f false true false true = (true,false,false,false,true) ∧
  f false false true false = (true,false,false,false,false) := by decide

--@ 10770 10772 10778 | 海洋保护区只占项目一部分仍受管，主要广告禁令不被取得一般许可消灭；临时船载观光另需全授权，海管计划另核地理及EIR门 | 在五区之一，同为27.05列举，限广告或纯观察，后一门只测已允许且有EIR的活动。不推反面即免全部要求
theorem sightseeing :
  let f := fun (inPart advertising approvals managed eir : Bool) =>
    let ok := inPart && !advertising && approvals
    (inPart && advertising,ok,ok && managed && eir)
  f true true true true true = (true,false,false) ∧ f true false false true true = (false,false,false) ∧
  f true false true false true = (false,true,false) ∧ f true false true true true = (false,true,true) := by decide

--@ 10769 10772 10773 | 保护区新改公共处理厂排放，适格地方申请人还须有法律能力，部门批准不代替地表许可；可选预会一旦举行须含海岸办公室 | 固定地方列举机构，其他联邦州地方手续另足，只核申请与许可文书，不含既有排放原样维护
theorem sanctuaryApproval :
  let f := fun (power approved surface conference office : Bool) =>
    (power && approved && surface,!conference || office)
  f true true false false false = (false,true) ∧ f true true true true false = (true,false) ∧
  f false true true true true = (false,true) ∧ f true true true false false = (true,true) := by decide

--@ 10771 10780 10781 | 双重管辖许可分别要求保护区措施责任人与实施表、计划一致性；减缓费不得以渔业证部分计，不减机关另定补偿权 | 已达两域且有MEPA认定并须受费的非渔许可，措施表与最大可行一致为独立门，另有合法补偿权。费额假定非渔部分和被错误加入的渔业部分均为整数
theorem oceanFiles :
  let f := fun (responsible schedule aligned : Bool) (base fish : Nat) =>
    (responsible && schedule,aligned,base,base+fish,true)
  f true false true 12 8 = (false,true,12,20,true) ∧ f true true false 15 0 = (true,false,15,15,true) ∧
  f true true true 9 4 = (true,true,9,13,true) := by decide

--@ 10777 10778 10779 | 风能区社区型须符配额上限才走该项推定，免EIR推定合规仍可能超ENF阈值需记录影响 | 项目只服务社区、已为允许活动且在规划区域，假设配额4，排其他可再生路径，不推实际许可。阈值按exceed另给定
theorem communityWind :
  let f := fun (turbines : Nat) (windArea eir above : Bool) =>
    (windArea && decide (turbines ≤ 4),!eir,above)
  f 4 true false true = (true,true,true) ∧ f 5 true false true = (false,true,true) ∧
  f 2 false true true = (false,false,true) ∧ f 2 true false false = (true,true,false) := by decide

--@ 10779 10783 | 须EIR的地图敏感区反驳中不实地图分支须地点特定且合标准，咨询建议与正式修图先咨强制有别，最终产品另要元数据 | 限举数据门与程序，另须证地图不准；不裁断28.04(2)(b)第三目的语法范围，不从图误推自动准入，正式修图不是项目内举证
theorem maps :
  let f := fun (site standard consulted metadataOK : Bool) =>
    (site && standard,consulted && metadataOK,site && standard && !consulted)
  f true true false true = (true,false,true) ∧ f false true true true = (false,true,false) ∧
  f true true true false = (true,false,false) ∧ f true false true true = (false,true,false) := by decide
end MA.Compliance65.Compliance
#print axioms MA.Compliance65.Compliance.appealLayers
#print axioms MA.Compliance65.Compliance.intersectionImpact
#print axioms MA.Compliance65.Compliance.receiptExample
#print axioms MA.Compliance65.Compliance.weekdays
#print axioms MA.Compliance65.Compliance.temporarySecrecy
#print axioms MA.Compliance65.Compliance.partialFile
#print axioms MA.Compliance65.Compliance.promise
#print axioms MA.Compliance65.Compliance.reconsider
#print axioms MA.Compliance65.Compliance.oldFiles
#print axioms MA.Compliance65.Compliance.toxicsClaim
#print axioms MA.Compliance65.Compliance.disclosurePetition
#print axioms MA.Compliance65.Compliance.frivolous
#print axioms MA.Compliance65.Compliance.jurisdiction
#print axioms MA.Compliance65.Compliance.priorOpportunity
#print axioms MA.Compliance65.Compliance.history
#print axioms MA.Compliance65.Compliance.separateGrounds
#print axioms MA.Compliance65.Compliance.penaltyFactors
#print axioms MA.Compliance65.Compliance.noticeDays
#print axioms MA.Compliance65.Compliance.backwardCount
#print axioms MA.Compliance65.Compliance.delivery
#print axioms MA.Compliance65.Compliance.noticeContents
#print axioms MA.Compliance65.Compliance.amountOnly
#print axioms MA.Compliance65.Compliance.burdenSplit
#print axioms MA.Compliance65.Compliance.effectiveEnd
#print axioms MA.Compliance65.Compliance.meeting
#print axioms MA.Compliance65.Compliance.ruling
#print axioms MA.Compliance65.Compliance.promulgation
#print axioms MA.Compliance65.Compliance.books
#print axioms MA.Compliance65.Compliance.scoreReading
#print axioms MA.Compliance65.Compliance.scoreNeutral
#print axioms MA.Compliance65.Compliance.examCalendar
#print axioms MA.Compliance65.Compliance.grounds
#print axioms MA.Compliance65.Compliance.experience
#print axioms MA.Compliance65.Compliance.employers
#print axioms MA.Compliance65.Compliance.renewal
#print axioms MA.Compliance65.Compliance.independence
#print axioms MA.Compliance65.Compliance.inspection
#print axioms MA.Compliance65.Compliance.mixtures
#print axioms MA.Compliance65.Compliance.smallFacilities
#print axioms MA.Compliance65.Compliance.ordinaryPlan
#print axioms MA.Compliance65.Compliance.costDuties
#print axioms MA.Compliance65.Compliance.pairedCodes
#print axioms MA.Compliance65.Compliance.management
#print axioms MA.Compliance65.Compliance.qualifiedSigners
#print axioms MA.Compliance65.Compliance.credits
#print axioms MA.Compliance65.Compliance.twoCycles
#print axioms MA.Compliance65.Compliance.resourceNeutral
#print axioms MA.Compliance65.Compliance.baseline
#print axioms MA.Compliance65.Compliance.resourceOptions
#print axioms MA.Compliance65.Compliance.abandoned
#print axioms MA.Compliance65.Compliance.jointPerformance
#print axioms MA.Compliance65.Compliance.presumed
#print axioms MA.Compliance65.Compliance.oldSteel
#print axioms MA.Compliance65.Compliance.deliveryBan
#print axioms MA.Compliance65.Compliance.sump
#print axioms MA.Compliance65.Compliance.replacement
#print axioms MA.Compliance65.Compliance.registration
#print axioms MA.Compliance65.Compliance.unmanned
#print axioms MA.Compliance65.Compliance.corrosion
#print axioms MA.Compliance65.Compliance.fuelSwitch
#print axioms MA.Compliance65.Compliance.inventory
#print axioms MA.Compliance65.Compliance.discharge
#print axioms MA.Compliance65.Compliance.certificateWindow
#print axioms MA.Compliance65.Compliance.checked
#print axioms MA.Compliance65.Compliance.knownCause
#print axioms MA.Compliance65.Compliance.reentry
#print axioms MA.Compliance65.Compliance.workSequence
#print axioms MA.Compliance65.Compliance.legacy
#print axioms MA.Compliance65.Compliance.reconsiderLetter
#print axioms MA.Compliance65.Compliance.assurance
#print axioms MA.Compliance65.Compliance.annualAggregate
#print axioms MA.Compliance65.Compliance.financialRoutes
#print axioms MA.Compliance65.Compliance.replacementGap
#print axioms MA.Compliance65.Compliance.separateRecords
#print axioms MA.Compliance65.Compliance.afterSale
#print axioms MA.Compliance65.Compliance.priorityClaims
#print axioms MA.Compliance65.Compliance.titleTiming
#print axioms MA.Compliance65.Compliance.warrant
#print axioms MA.Compliance65.Compliance.serviceHearing
#print axioms MA.Compliance65.Compliance.daysOfBreach
#print axioms MA.Compliance65.Compliance.variance
#print axioms MA.Compliance65.Compliance.sharedEvents
#print axioms MA.Compliance65.Compliance.hearingOrder
#print axioms MA.Compliance65.Compliance.boundaryReview
#print axioms MA.Compliance65.Compliance.recording
#print axioms MA.Compliance65.Compliance.turnover
#print axioms MA.Compliance65.Compliance.inspectionRoute
#print axioms MA.Compliance65.Compliance.tenants
#print axioms MA.Compliance65.Compliance.sandy
#print axioms MA.Compliance65.Compliance.restore
#print axioms MA.Compliance65.Compliance.eligibleBusiness
#print axioms MA.Compliance65.Compliance.recyclingAward
#print axioms MA.Compliance65.Compliance.grantFraud
#print axioms MA.Compliance65.Compliance.seasonalWater
#print axioms MA.Compliance65.Compliance.waterUsers
#print axioms MA.Compliance65.Compliance.waterMatch
#print axioms MA.Compliance65.Compliance.waterPanel
#print axioms MA.Compliance65.Compliance.bogScope
#print axioms MA.Compliance65.Compliance.bogProjection
#print axioms MA.Compliance65.Compliance.bogNotice
#print axioms MA.Compliance65.Compliance.publicStanding
#print axioms MA.Compliance65.Compliance.bogSanction
#print axioms MA.Compliance65.Compliance.riverLine
#print axioms MA.Compliance65.Compliance.riverBanks
#print axioms MA.Compliance65.Compliance.disputed
#print axioms MA.Compliance65.Compliance.nomination
#print axioms MA.Compliance65.Compliance.designation
#print axioms MA.Compliance65.Compliance.nominationXor
#print axioms MA.Compliance65.Compliance.designationChange
#print axioms MA.Compliance65.Compliance.watershed
#print axioms MA.Compliance65.Compliance.coastalSelection
#print axioms MA.Compliance65.Compliance.soda
#print axioms MA.Compliance65.Compliance.centers
#print axioms MA.Compliance65.Compliance.townBoundary
#print axioms MA.Compliance65.Compliance.parks
#print axioms MA.Compliance65.Compliance.residents
#print axioms MA.Compliance65.Compliance.nondiscrimination
#print axioms MA.Compliance65.Compliance.acquiring
#print axioms MA.Compliance65.Compliance.publicPurchase
#print axioms MA.Compliance65.Compliance.conservationSale
#print axioms MA.Compliance65.Compliance.scrapRole
#print axioms MA.Compliance65.Compliance.vehicleExceptions
#print axioms MA.Compliance65.Compliance.capture
#print axioms MA.Compliance65.Compliance.separateBans
#print axioms MA.Compliance65.Compliance.lampReadings
#print axioms MA.Compliance65.Compliance.componentTest
#print axioms MA.Compliance65.Compliance.retailUnits
#print axioms MA.Compliance65.Compliance.forecast
#print axioms MA.Compliance65.Compliance.sourceOrders
#print axioms MA.Compliance65.Compliance.reconsiderAir
#print axioms MA.Compliance65.Compliance.tidelands
#print axioms MA.Compliance65.Compliance.damFunds
#print axioms MA.Compliance65.Compliance.loanFlows
#print axioms MA.Compliance65.Compliance.feeLimit
#print axioms MA.Compliance65.Compliance.annualLists
#print axioms MA.Compliance65.Compliance.recyclingRoute
#print axioms MA.Compliance65.Compliance.siteCopies
#print axioms MA.Compliance65.Compliance.siteComments
#print axioms MA.Compliance65.Compliance.siting
#print axioms MA.Compliance65.Compliance.community
#print axioms MA.Compliance65.Compliance.assigned
#print axioms MA.Compliance65.Compliance.landfillFee
#print axioms MA.Compliance65.Compliance.branchReport
#print axioms MA.Compliance65.Compliance.reciprocity
#print axioms MA.Compliance65.Compliance.renewStatus
#print axioms MA.Compliance65.Compliance.labOrder
#print axioms MA.Compliance65.Compliance.registerPublication
#print axioms MA.Compliance65.Compliance.certificationRole
#print axioms MA.Compliance65.Compliance.photo
#print axioms MA.Compliance65.Compliance.cleanerPermit
#print axioms MA.Compliance65.Compliance.newDental
#print axioms MA.Compliance65.Compliance.transitionRecords
#print axioms MA.Compliance65.Compliance.thermostat
#print axioms MA.Compliance65.Compliance.environmentalJustice
#print axioms MA.Compliance65.Compliance.omittedEquity
#print axioms MA.Compliance65.Compliance.restorationClock
#print axioms MA.Compliance65.Compliance.thresholds
#print axioms MA.Compliance65.Compliance.reviewDocuments
#print axioms MA.Compliance65.Compliance.special
#print axioms MA.Compliance65.Compliance.emergencyFiling
#print axioms MA.Compliance65.Compliance.challengeNotice
#print axioms MA.Compliance65.Compliance.transition
#print axioms MA.Compliance65.Compliance.harbor
#print axioms MA.Compliance65.Compliance.portIndustry
#print axioms MA.Compliance65.Compliance.incompatibility
#print axioms MA.Compliance65.Compliance.sightseeing
#print axioms MA.Compliance65.Compliance.sanctuaryApproval
#print axioms MA.Compliance65.Compliance.oceanFiles
#print axioms MA.Compliance65.Compliance.communityWind
#print axioms MA.Compliance65.Compliance.maps
