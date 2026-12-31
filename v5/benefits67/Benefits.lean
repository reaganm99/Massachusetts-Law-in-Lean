import Std
namespace MA.Benefits67.Benefits
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section6B
-- https://www.mass.gov/regulations/101-CMR-1000-transitional-planning-services
-- https://www.mass.gov/regulations/101-CMR-1500-criminal-offender-record-checks
-- https://www.mass.gov/regulations/101-CMR-2800-disability-employment-tax-credit
-- https://www.mass.gov/regulations/101-CMR-3000-statewide-long-term-care-ombudsman-program
-- https://www.mass.gov/regulations/108-CMR-1000-medical-care
-- https://www.mass.gov/regulations/108-CMR-1200-districts-and-duties-of-veterans-agents
-- https://www.mass.gov/regulations/108-CMR-1300-reimbursements-to-municipalities-regulatory-authority
-- https://www.mass.gov/regulations/108-CMR-1500-criminal-offender-record-checks
-- https://www.mass.gov/regulations/108-CMR-300-eligibility-for-veterans-benefits
-- https://www.mass.gov/regulations/108-CMR-500-determination-of-benefits
-- https://www.mass.gov/regulations/108-CMR-600-alternative-sources-of-income
-- https://www.mass.gov/regulations/108-CMR-700-payments-to-applicants-in-special-circumstances
-- https://www.mass.gov/regulations/108-CMR-800-investigations-appeals-terminations-and-refunds
-- https://www.mass.gov/regulations/108-CMR-900-annuities-and-burials

--@ 5356 | 已享退伍福利且需医助时合格须申请州医助，等批期间仍有本章医助。收入只漏计法定年金时，给定上限下误入带可精确界定 | 仅未申与已申且待批两种状态，后者代理已协助，普通115福利与6B年金分开。另测不违反申请义务又无待批告知义务的交集。按10.01原文及独立假设的含等号收入线，不代替具体MassHealth分类
theorem veteranAnnuity (other pension ordinary line : Nat) (eligible pending : Bool) :
    let breach := eligible = true ∧ pending = false
    let notice := pending = true
    let corrected := other+pension ≤ line
    let omitted := other ≤ line
    let allBenefits := other+pension+ordinary ≤ line
    ((¬ breach ∧ ¬ notice) ↔ eligible = false ∧ pending = false) ∧
    ((omitted ∧ ¬corrected) ↔ other ≤ line ∧ line < other+pension) ∧
    ((corrected ∧ ¬allBenefits) ↔ other+pension ≤ line ∧ line < other+pension+ordinary) ∧
    (allBenefits → corrected ∧ omitted) := by
  cases eligible <;> cases pending <;> simp <;> omega

--@ 5357 5358 5378 5379 | 医疗章与其他退伍章冲突时本章优先。未列手术由代理必转而医师宜送审，已列且按表付款不得向受助人再收费 | 普通专业服务，推荐与标准另足。有无他章更高上限作输入，非冲突时按本章原率；无更高位法冲突。后三列限已列项目，末列为误用他章上限会误放的费用申请，政府按核定价已付
theorem listedSurgery :
  let f := fun (listed : Bool) (fee cap other billed : Nat) =>
    (!listed,!listed,listed && decide (fee ≤ cap),listed && decide (billed = 0),listed && decide (cap < fee ∧ fee ≤ other))
  f false 0 0 70 0 = (true,true,false,false,false) ∧
  f true 120 100 120 0 = (false,false,false,true,true) ∧
  f true 100 100 120 20 = (false,false,true,false,false) := by decide

--@ 5359 5372 | 预期复工而仅限医助者的急症或止痛一般门，与必要牙科服务的基础修复或预防免前请门独立 | 限因失业患病领取普通救济，牙科确属必要且非美容、非自选。一般门外另需部长预批，牙科特殊门外另随完整计划申请，不预判最后准付
theorem dentalGates :
  let f := fun (urgent pain routine preventive : Bool) =>
    (!(urgent || pain),!(routine || preventive))
  f false false true false = (true,false) ∧ f false true false false = (false,true) ∧
  f true false false true = (false,false) ∧ f false false false false = (true,true) := by decide

--@ 5360 5361 5377 | 交通距离等致替代途径不合理时的一般例外与门诊心理福利先用可适用资源分列，需康复时代理仍须查找指引 | 固定退伍人、获批心理计划。首列只核同意使用列举替代来源义务，后两列为康复责任及已有拨款并先用其他可用资源。两类来源可不同
theorem mentalResources :
  let f := fun (age health distance rehab funds available used : Bool) =>
    (!(age || health || distance),rehab,funds && (!available || used))
  f true false false true true true false = (false,true,false) ∧
  f false false true false true false false = (false,false,true) ∧
  f false false false true false true true = (true,true,false) ∧
  f false true false true true true true = (false,true,true) := by decide

--@ 5362 5363 | 居家助理待治疗计划识别和事先核准，卧床护理家属不能供给时还须医嘱、完整说明与预批。前者可给，后者适格时应给 | 同人卧床确需，医师已交计划、内容、时量与预计次数；只比供给条件，不代定费率
theorem homeNursing :
  let f := fun (inPlan aideApproval familyAble referral nurseApproval : Bool) =>
    (inPlan && aideApproval,!familyAble && referral && nurseApproval)
  f true true true true true = (true,false) ∧ f false true false true true = (false,true) ∧
  f true false false true false = (false,false) ∧ f true true false false true = (true,false) := by decide

--@ 5364 5365 | 核准长期照护自付保留个人需要额，余额由代理付。追溯调费不改变自付时，两次净额差与追缴方向一致 | 已适格、执照费率均核，收入不少于保留额且自付未超过两期核定账单。只改同一期间核定金额，不推保留额可购费内项目
theorem careArrears (income reserve previous updated : Nat)
    (ok : reserve ≤ income) (oldBill : income-reserve ≤ previous) (newBill : income-reserve ≤ updated) :
    let charge := income-reserve
    let oldPay := previous-charge
    let newPay := updated-charge
    (charge+reserve = income ∧ oldPay+charge = previous ∧ newPay+charge = updated) ∧
    ((newPay > oldPay) ↔ previous < updated) ∧
    (newPay-oldPay = updated-previous ∧ oldPay-newPay = previous-updated) ∧
    ((newPay = oldPay) ↔ previous = updated) := by
  dsimp; omega

--@ 5366 5367 5370 | 住院有保险时VS-1详报，医保以非必要拒付不能径按零赔款算DVS应付。常规住院账单基数须扣险赔 | 固定有保险，已属适格且其余形式全，预先给定按比例算妥的公助账单。医疗必要性作为已给拒付理由。仅比较本款，非医师单独账
theorem hospitalBalance :
  let f := fun (company people detail denied : Bool) (publicDue insured : Nat) =>
    (company && people && detail,if denied then 0 else publicDue-insured)
  f true true true true 100 0 = (true,0) ∧
  f true false true false 100 40 = (false,60) ∧
  f true true true false 100 0 = (true,100) := by decide

--@ 5368 5369 | 医师费用有保时须逐次附保险公司书面准驳，书面已赔也可能满足提交要件但阻付款，另有联邦B补充险障碍 | 有效保险，账单抬头编码均合，限非联邦医保或B加补充险者。末位只查两种不许付款事由，不从拒赔反推须付
theorem separateProof :
  let f := fun (letter attached paid supplementary : Bool) =>
    (letter && attached,supplementary || (!supplementary && paid))
  f true true true false = (true,true) ∧ f true false false false = (false,false) ∧
  f true true false true = (true,true) ∧ f true true false false = (true,false) := by decide

--@ 5371 | 医院主诊不惯向同情形无险私患收费、无法律责任、无控制或未履行任一即可落入排除项。把无责任、无控制合并为且会漏的恰是异向两类 | 限该款(3)，其他参与条件符合，无雇佣与兼职报酬等别项，负责与控制按字面分别否定
theorem hospitalExclusion (bills liable controls performs : Bool) :
  let actual := !bills || !liable || !controls || !performs
  let reduced := !bills || (!liable && !controls) || !performs
  (reduced = true → actual = true) ∧
  ((actual = true ∧ reduced = false) ↔ bills = true ∧ performs = true ∧ liable ≠ controls) := by
  cases bills <;> cases liable <;> cases controls <;> cases performs <;> decide

--@ 5373 5374 | 药房专业及行政费用已在核定价内。月报为宜，续配标明第几次是单独强制门 | 仅看10.18–19采用的既定费表，非确定现行费率。固定药房供续配，其余内容齐，未由格式瑕疵推拒付
theorem refill :
  let f := fun (base admin : Nat) (monthly whichRefill : Bool) =>
    (decide (base+admin ≤ base),monthly,whichRefill)
  f 100 1 true true = (false,true,true) ∧ f 100 0 false true = (true,false,true) ∧
  f 100 0 true false = (true,true,false) := by decide

--@ 5375 5376 | 足科与整脊均需医师必要说明与事先批准，足科每月一次之外另加记录和复核，需手术转咨询 | 固定适格且确属必要，同一人同月两类独立申请，说明、预批分别给定，末列为足科手术额外转介，不推多次已可报账
theorem footReview :
  let f := fun (footLetter footOK otherLetter otherOK : Bool) (visits : Nat) (surgical : Bool) =>
    (footLetter && footOK,otherLetter && otherOK,decide (1 < visits),surgical)
  f true true false true 2 false = (true,false,true,false) ∧
  f true false true true 1 true = (false,true,false,true) ∧
  f false true true false 3 true = (false,false,true,true) := by decide

--@ 5430 32846 32867 | 2024年8月8日起预备役仍套用训练排除会漏掉其他门槛满足且获服役相关伤残认定者。未及一日时另须分别检验州联系与免等待 | 仅在世本人、光荣退役、短于九十日，固定无第(a)(b)(e)替代认定，无死亡路径。输入为有效申请日、新法生效后争点、入伍或服役地点、服役时住州、现在州内住所及现已连续居住天数。所有旧日输出仅表新法争点未触发
theorem trainingAward (file days : Nat) (entered served whileServing current award trainingOnly : Bool) :
    let nexus := entered = true ∨ served = true ∨ 1 ≤ days
    let waiting := whileServing = true ∨ 1 ≤ days
    let statutory := 20240808 ≤ file ∧ award = true ∧ nexus ∧ current = true ∧ waiting
    let oldFilter := statutory ∧ trainingOnly = false
    ((statutory ∧ ¬oldFilter) ↔ trainingOnly = true ∧ 20240808 ≤ file ∧ award = true ∧ current = true ∧
       (1 ≤ days ∨ ((entered = true ∨ served = true) ∧ whileServing = true))) ∧
    (days = 0 → entered = false → served = false → ¬statutory) := by
  dsimp
  cases trainingOnly <;> simp <;> grind

--@ 5430 32846 32867 | 仅预备役训练、获军务相关伤残、已实际居州一天的本人在新法首日发生筛选差；无认定或无州联系则无差 | 同日比较新定义与另行叠加训练排除。例中没有其他军务、非州内入伍服役且无免等待，固定其他居住、费用需要、资格均足。不主张发生实际拒付
theorem trainedReservist :
  let f := fun (file days : Nat) (training disability : Bool) =>
    let gate := decide (20240808 ≤ file ∧ 1 ≤ days) && disability
    (gate,gate && !training)
  f 20240808 1 true true = (true,false) ∧ f 20240808 1 true false = (false,false) ∧
  f 20240809 0 true true = (false,false) ∧ f 20240809 1 false true = (true,true) := by decide

--@ 5429 5432 32846 | 无住所须具结，非以永久居留为必要。住过渡住所跨一周年时，当前镇与前镇不同才改变本款认定地；邻镇代收不转责任 | 固定实际在州、无近期离开意图且非专为救济入州；无住所申请和过渡住所两个独立分支。未另向机构镇申报，满年按周年而非365日，第三位为代收方恰也是原责任镇时，非其他付款裁决
theorem residence :
  let f := fun (identity previous intent same : Bool) (months : Nat) (agentAtOrigin : Bool) =>
    (identity && previous && intent,(!same && decide (12 ≤ months)),agentAtOrigin && (same || decide (months < 12)))
  f true true true false 11 true = (true,false,true) ∧
  f false true true false 12 true = (false,true,false) ∧
  f true false true true 15 true = (false,false,true) ∧
  f true true false false 10 false = (false,false,false) := by decide

--@ 5433 5435 32846 | 代行父母须紧接战时服役前五年，公档或知情人等陈述可证；未完成五年不因具文件补足 | 非生身父母，固定材料符合别项，月为完整连续月份，假设文件能证明实际时长。末位只判断举证种类
theorem fosterParent :
  let f := fun (months : Nat) (record veteran informed : Bool) =>
    let evidence := record || veteran || informed
    (decide (60 ≤ months) && evidence,evidence)
  f 59 true false false = (false,true) ∧ f 60 false true false = (true,true) ∧
  f 61 false false false = (false,false) ∧ f 60 false false true = (true,true) := by decide

--@ 5433 5434 32846 32867 | 仅分居不当然排除，生前未扶养致不合格不得独自阻却身故后遗属。无任何麻州联系则幸存配偶即使本人居州也不跨越Ortiz门 | 身故分支限已具配偶资格，当前在州，只有生前疏于扶养一项行为问题。对照完全无联系与服役时居州且州内入伍的明确联系，部长无另裁。无其他条件争议，首位另列在世已分居仍同户者须个案裁，末列为误加未扶养障碍的对照
theorem survivor :
  let f := fun (separated together death connection neglect : Bool) =>
    (separated && together && !death,death && connection,death && connection && !neglect)
  f true true false true false = (true,false,false) ∧
  f false false true false false = (false,false,false) ∧
  f false false true true true = (false,true,false) ∧
  f false false true true false = (false,true,true) := by decide

--@ 5459 5463 32857 | 代理作出书面不利行动后，旧规字面按文书日后廿一日内寄，上位法按收件后九十日内提交。修订稿按署期与寄发较晚者起九十日内邮寄，三种条件可在同一案中分离 | 限已签、适格并递交部长的首次不利决定申诉，无修正通知、周末延展、中止，寄交分日时把实际收到作为提交假设。有效自然日顺序，送达后寄。修订稿仅为政策对照
theorem threeClocks :
  let f := fun (written sent received mailed filed : Nat) =>
    (decide (mailed ≤ written+21),decide (filed ≤ received+90),decide (mailed ≤ max written sent+90))
  f 0 0 0 22 23 = (false,true,true) ∧
  f 0 0 5 92 93 = (false,true,false) ∧
  f 0 0 2 90 93 = (false,false,true) ∧
  f 0 0 5 21 22 = (true,true,true) := by decide

--@ 5463 32857 | 若修订稿改成九十日，所有送达后投寄时点的判断仍只在来信与回信两段迟延相等或均超过九十日时全不变 | 同一不利通知，来信段从署期与寄出较晚者算至收件，回信段从投寄算至实际提交。均为固定非负日数，排延展，只看普通邮寄，收件当日可寄
theorem timingInvariant (incoming outgoing : Nat) :
    (∀ elapsed : Nat, incoming + elapsed ≤ 90 ↔ elapsed + outgoing ≤ 90) ↔
      incoming = outgoing ∨ (90 < incoming ∧ 90 < outgoing) := by
  constructor
  · intro h
    have left := h (90-incoming)
    have right := h (90-outgoing)
    omega
  · intro h t; omega

--@ 5462 5463 32857 | 退款状态不申请宽免、不提申诉的续付窗口若按收到算廿一日，与旧一般申诉按文书算产生不同末日。续付未到期但旧寄发门已过的带恰由两日差决定 | 固定其余资格仍满足，观察日在收到后。对照当日投寄当日提交给部长的假设，续付窗口未被直接改作九十日。终日计入，无延展，非恢复权裁断
theorem refundWindow (lag elapsed : Nat) :
    let still := elapsed ≤ 21
    let oldMail := lag+elapsed ≤ 21
    let statute := elapsed ≤ 90
    (oldMail → still) ∧ (still → statute) ∧
    ((still ∧ ¬oldMail) ↔ elapsed ≤ 21 ∧ 21 < lag+elapsed) ∧
    (0 < lag → 21+lag > 21 ∧ 21 ≤ (90:Nat)) := by
  dsimp; omega

--@ 5434 5458 5459 5461 | 持续自愿失业终止案的意向告知须写十四日内，实际行动须至少间隔十四日且再提前二十一日。若同时兑现两句便锁定第十四日。单纯不合作不能直接套用最短十四日 | 意向与行动均按当天寄达且无延展，告知内容作为兑现条件，非当然的最迟行动期限。失业另经授权人咨询，有因果且无豁免，另例已判定持续不合理不合作，只比这里的最早界
theorem intentPromise (issued effective : Nat) :
    let conduct := 14 ≤ issued ∧ issued+21 ≤ effective
    let promised := issued ≤ 14
    let cooperation := 0 < issued ∧ issued+21 ≤ effective
    ((conduct ∧ promised) ↔ issued = 14 ∧ 35 ≤ effective) ∧
    ((cooperation ∧ promised ∧ ¬conduct) ↔ 1 ≤ issued ∧ issued < 14 ∧ issued+21 ≤ effective) := by
  dsimp; omega

--@ 5457 5460 5464 | 单凭传闻不支持不合格。争实质事实初审续付至书面决定，进一步上诉非自动停止。代理按支付令续付且其上诉成功，和违背停令续付且败诉的州报销各异 | 限在领者，排申请人放弃续付和特别退款程序，无另获停止。前三列为尚未听毕且书决前依争议事实规则续付（包括听毕未出决定）、DALA期间依令须付、两种已付后的全额报销对照，第四列为证据是否超出仅传闻。报销列仅考已付且最终令均有利于停付，初审后已获另行中止时排除本例
theorem disputed :
  let f := fun (material heard written orderPay paid independent : Bool) =>
    (material && !(heard && written),orderPay,paid && orderPay,independent)
  f true true false false true true = (true,false,false,true) ∧
  f false true true true true true = (false,true,true,true) ∧
  f true true true true false false = (false,true,false,false) := by decide

--@ 5465 32857 | 案件未决四十五日不作为申诉与已批准收到书面付款令十四日未付或拒付后的转州付款分别起算，不能互代 | 同一时刻未决与已获命令两类分开，按期末次日观察，未决申请完整无其他申诉由。已批准案件指已收到部长书令，拒付即时触发按独立事由读
theorem cashier :
  let f := fun (pending refused : Bool) (days : Nat) =>
    (pending && decide (45 < days),!pending && (refused || decide (14 < days)))
  f true false 45 = (false,false) ∧ f true false 46 = (true,false) ∧
  f false false 15 = (false,true) ∧ f false true 3 = (false,true) ∧
  f false false 14 = (false,false) := by decide

--@ 5466 32871 | 已持续具资格者按新版法八月一笔二千五百。假定仍分两期而年额相同的模型，年度总额相同不能推出各期一致 | 限2026完整年度已核准本人，§6B前两段，非初申补付、过渡年，假设两期模型二月与八月分付，具体比例不由规章推出。第一期为正才是实质两期
theorem annuityProfile (first : Nat) (valid : first ≤ 2500) :
    let second := 2500-first
    (first+second = 0+2500) ∧ ((first,second) = (0,2500) ↔ first = 0) ∧
    (0 < first → second < 2500) := by
  dsimp; simp; omega

--@ 5444 32868 | 受助父母不动产权益超过一千五百才触发，认证邮寄后三个排除周末假日的日子后登记，法定负担只及超额 | 限一个未注册地块且无他项债权，其他要件齐，按录入当日比较，区分门槛和超额，不判执行或优先顺序
theorem realLien :
  let f := fun (value elapsed exclusions : Nat) =>
    (decide (1500 < value),if 3 ≤ elapsed-exclusions then value-1500 else 0)
  f 1500 5 2 = (false,0) ∧ f 1800 4 2 = (true,0) ∧
  f 1800 5 2 = (true,300) := by decide

--@ 5445 32867 | 因伤病需救助且有可转赔偿时，代理按规章取得让与，在章法给的权能下按全额让与计算，所付救助或赔款较小者限制受偿 | 固定同人同一事由已作有效让与，无第三人费用或优先权。排除直接让与救助金本身。本条不假定州法酌情用语独自创设强制责任
theorem recourse (damages grants : Nat) :
    let secured := min damages grants
    secured ≤ grants ∧ ((secured = damages) ↔ damages ≤ grants) ∧
    (damages-secured = damages-grants) ∧ (grants-secured = grants-damages) := by
  dsimp; omega

--@ 5440 5442 | 先扣可计净工资，四周平均乘4.33减工作激励二百，周薪与双周薪失业救助在末薪后第八和十五日起，足额复工薪前一天截止 | 仅周薪案计算月工资，四张金额均为法定扣除后同额整美元，月值美分，高于激励。双周薪只对照起点，无欠额、追溯及例外
theorem weeks :
  let f := fun (net afterWage firstNew : Nat) =>
    (433*net-20000,decide (8 ≤ afterWage ∧ afterWage < firstNew),decide (15 ≤ afterWage ∧ afterWage < firstNew))
  f 100 8 16 = (23300,true,false) ∧ f 120 15 16 = (31960,true,true) ∧ f 150 15 15 = (44950,false,false) := by decide

--@ 5442 5356 | 同一笔第6B年金在退伍预算中不扣，在10.01对州医助收入描述中计入；套同一界线时差异恰限跨线收入 | 只对比这两款。已领年金者、其他可计收入相同，退伍预算要低于需求，另一独立假设比较器也取严格小于。非声称MassHealth均用此标准
theorem pensionUse (other annuity need : Nat) :
    let veterans := other < need
    let medical := other+annuity < need
    ((veterans ∧ ¬medical) ↔ other < need ∧ need ≤ other+annuity) ∧
    ((∀ n : Nat, other < n ↔ other+annuity < n) ↔ annuity = 0) := by
  refine ⟨by omega,?_,?_⟩
  · intro h; specialize h (other+1); omega
  · intro h n; omega

--@ 5447 5449 5434 | 无前景且收入不足的自雇者另需就业计划与求职；修读非全日制大学课程、非自愿失业并证明有需要才具该款普通补助报销路径 | 假设自雇同时在读，申请资格另核。经审认为未善意求职即属自愿失业。签署报告三身份之一，未把报税扣除当终局认定
theorem partStudent :
  let f := fun (owner audit books poor prospect part goodFaith : Bool) =>
    (owner || audit || books,poor && !prospect,part && goodFaith && poor)
  f false true false true false true false = (true,true,false) ∧
  f false false true true true true true = (true,false,true) ∧
  f false false false true false false true = (false,true,false) := by decide

--@ 5448 | 成瘾康复经讨论且合理相信本人认识问题并有真诚意愿方可有利建议；一经首次有利建议即开始、两月期满复查 | 已选定处理者，初次建议只作条件许可。复查后另定，不将其当作自动终止
theorem initialSupport :
  let f := fun (talk aware effort : Bool) (months : Nat) =>
    let ok := talk && aware && effort
    (ok,ok && decide (months < 2),ok && decide (months = 2))
  f true true false 0 = (false,false,false) ∧ f true true true 0 = (true,true,false) ∧
  f true true true 2 = (true,false,true) := by decide

--@ 5450 5456 | 跨州迁出随身物品费不付，交通可有预批；离州超过七日另触发往返通报，迁移费用规则不待第八日 | 固定需要预批的最经济方案，是否获批独立输入，移动必要、从未受移动补助、资源不足，州内另有持证承运与三报价。短期离州的通报例仅观察离州期，未推住所仍合格
theorem moveAway :
  let f := fun (leaves approval : Bool) (days : Nat) =>
    (!leaves && approval,approval,leaves && decide (7 < days))
  f true true 7 = (false,true,false) ∧ f true false 8 = (false,false,true) ∧
  f false true 0 = (true,true,false) := by decide

--@ 5451 5455 | 无住所缺证而主张退伍者有可信性兼危急才可先发限一月凭券；灾难失所或异常困苦须立即救援，不同于凭券门 | 固定缺件并主张c.4 §7适格，另同一灾后求助。代理已查，救灾后续转介另足；发券分支最迟下一工作日通知
theorem aidPaths :
  let f := fun (credible acute loss hardship : Bool) (months lag : Nat) =>
    (credible && acute && decide (months ≤ 1),loss || hardship,decide (lag ≤ 1))
  f false true true false 1 1 = (false,true,true) ∧ f true true false false 1 2 = (true,false,false) ∧
  f true true false true 2 1 = (false,true,true) := by decide

--@ 5452 5453 | 住宅抵押和公用费欠三月时，近三年各有一次给付后部长例外只在公用费重开。防驱逐租金按欠额与三月租较小者 | 三个替代申请条件。抵押已穷尽其他来源，公用费已尽力谈计划且为保可住，租金另无曾付、已获书承与逐出证明。三类其他批件、理由与适格均足
theorem arrears :
  let f := fun (months : Nat) (recent override : Bool) (rent : Nat) =>
    (decide (3 ≤ months) && !recent,decide (3 ≤ months) && (!recent || override),min (months*rent) (3*rent))
  f 2 false false 500 = (false,false,1000) ∧ f 4 true true 700 = (false,true,2100) ∧
  f 3 false false 200 = (true,true,600) ∧ f 5 true false 900 = (false,false,2700) := by decide

--@ 5454 | 应急自住房修复五百按正文可给，超五百需预批，超过千元另查替代和三报价，超二千另须担保还款 | 固定费用已核，无他项门槛。五百依正文含本数读，小标题严格低于另见说明。仅比较三道附加手续
theorem repairs :
  let f := fun (cost : Nat) => (decide (500 < cost),decide (1000 < cost),decide (2000 < cost))
  f 500 = (false,false,false) ∧ f 1000 = (true,false,false) ∧
  f 2000 = (true,true,false) ∧ f 2001 = (true,true,true) := by decide

--@ 5385 5386 5388 | 新区须事先请求并交中央办公室资料，即使未设鼓励性的分处仍须时段一致。另委非退伍事务须批准、常时可用且不得兼第二全职 | 固定拟定区所属市镇和其全职代理，申报内容另齐，时段比主市政楼，三项独立，不推批准
theorem districtPlan :
  let f := fun (prior office matched approved ready second : Bool) =>
    (prior && office,office && matched,approved && ready && !second)
  f true true false true true false = (true,false,true) ∧
  f false true true true true true = (false,true,false) ∧
  f true false false true false false = (false,false,false) := by decide

--@ 5389 5391 | 纪念旗年报销数量最多超墓数百分之五，合格费七成五。月度三十日、VS6末行附收据和双署不等于一年多次报销 | 每面四美元，墓数200，支出月有其他给付且其他报表要件另足。假定审查足额核准上限，超量次年留用，末列履行月报
theorem flags :
  let f := fun (count lag : Nat) (signed last receipt : Bool) =>
    (3 * min 210 count,count-200,decide (lag ≤ 30) && signed && last && receipt)
  f 211 30 true true true = (630,11,true) ∧ f 210 31 true true true = (630,10,false) ∧
  f 204 14 false true true = (612,4,false) ∧ f 200 8 true false true = (600,0,false) := by decide

--@ 18 19 20 5400 5402 | 转岗申请也在两套背景审查候选定义内。另具资格与有条件录用产生候选身份，记录相关性是政策筛查，幼教持牌供应岗位另排101章 | 并列候选身份、政策门、两者兼具。分别比较EOHHS及EOVS雇员，各按本章。101普通岗位均可能无人监督接触，其他门另足，末项仅101检查范围，不排另法
theorem candidateStatus :
  let f := fun (qualified offer relevant earlyEd : Bool) =>
    (qualified && offer,qualified && relevant,qualified && offer && relevant,!earlyEd)
  f true false true false = (false,true,false,true) ∧
  f true true false false = (true,false,false,true) ∧
  f true true true true = (true,true,true,false) := by decide

--@ 22 23 5403 5404 | 两类雇佣初表不得问，合格有条件录用后才可另问；无记录六十工作日证据门，待核临时任职限规定范围外 | 固定有权询问的记录类型及合规同意，按108的101交叉引用字面。三项为另问、另已有无记录证据的第几工作日、待审时临时安排
theorem employment :
  let f := fun (initial condition outside : Bool) (elapsed : Nat) =>
    (!initial && condition,decide (elapsed ≤ 60),outside && condition)
  f true true false 60 = (false,true,false) ∧ f false true true 61 = (true,false,true) ∧
  f false false true 40 = (false,true,false) := by decide

--@ 24 31 5405 5412 | 域外认定相似且归B表的孤立定罪，无后续及待决才适用十年或五年不考虑，未撤通缉另阻 | 限两表对应分类一致，108的15.15按15.14条件性校读，已合法取得。年数自全部监管结束，取整周年日比较。第二位为通缉门，不推录用
theorem foreignRecord :
  let f := fun (similar felony later pending warrant : Bool) (age : Nat) =>
    (similar && !later && !pending && decide ((if felony then 10 else 5) < age),warrant)
  f true true false false false 10 = (false,false) ∧ f true false false false true 6 = (true,true) ∧
  f true true false true false 15 = (false,false) ∧ f true true false false false 11 = (true,false) := by decide

--@ 25 26 5406 5407 | 两章A表拟录用须书决送审，收表后获明确不否不索资可提前。但若另因合规疑虑已被要求全案五工作日审查，仅解除前道等待无效 | 同一适格A表定罪人分别申请两类机构，表已递交指定代表。两审时钟同启，按已过完整工作日，提前放行只指第一道；额外审查坚持足期且无否决补件
theorem hiringWait (days : Nat) (early separately : Bool) :
    let primary := 5 ≤ days ∨ early = true
    let both := primary ∧ (separately = true → 5 ≤ days)
    ((primary ∧ ¬both) ↔ days < 5 ∧ early = true ∧ separately = true) ∧
    (5 ≤ days → both) := by
  cases early <;> cases separately <;> simp <;> omega

--@ 27 28 5408 5409 | 两体系散发仅给获指定且在需知名册者。已有记录的员工被指伤害客户须立即报告并附雇用决定 | 各取适用雇主收到指控，向适格总法律顾问报告，第一位另问CORI能否交给指定个人。报告附件非当然授权披露原始记录
theorem limitedAccess :
  let f := fun (designated roster recorded allegation now docs : Bool) =>
    (designated && roster,recorded && allegation,!(recorded && allegation) || (now && docs))
  f true false true true true false = (false,true,false) ∧ f false true true true true true = (false,true,true) ∧
  f true true false true false false = (true,false,true) := by decide

--@ 29 5410 | 两类雇用背景审查优先范围不同。EOHHS条文覆盖下属规章，退伍系统明确及于承包人使用政策 | 分别对各自系统假设下规或承包人政策冲突，两列只测明文覆盖，不推其他位阶或合同效力
theorem precedence :
  let f := fun (employment agency contractor : Bool) =>
    (employment && agency,employment && (agency || contractor))
  f true false true = (false,true) ∧ f false true true = (false,false) ∧ f true true false = (true,true) := by decide

--@ 1 2 5 6 | 因毕业或满廿二岁失去特教资格的过渡计划，推迟终止或服务未就位可准延期；计划已制且列明服务已给才终止，跨机构另设首席经理 | 固定法定残障人士，年龄为达到该龄已失资格，已请求，推迟须来自地方教育机关、法院或上诉局。各状态取独立时点，多机构按原定服务
theorem transitions :
  let f := fun (graduation : Bool) (age : Nat) (deferred plan service : Bool) (providers : Nat) =>
    (graduation || decide (22 ≤ age),deferred || !service,plan && service,decide (1 < providers))
  f true 18 false true false 2 = (true,true,false,true) ∧
  f false 22 false true true 1 = (true,false,true,false) ∧
  f false 21 true false true 3 = (false,true,false,true) := by decide

--@ 120 122 123 23608 | 残障雇用抵免规章生效日并非最早雇用日或最早申报税年。2021年7月1日后雇用、例示跨年满连续十二月才过日期门 | 州内适格公司，住所和工作地均在州内且薪资达到同类通常标准，已取证，无断续；按规章明例2022年7月1日至2023年6月30日，未算年度抵免
theorem employmentDates :
  let f := fun (hired asOf taxYear months : Nat) (bothYears : Bool) =>
    (decide (20220708 ≤ asOf),decide (20210701 < hired),decide (20230101 ≤ taxYear ∧ 12 ≤ months) && bothYears)
  f 20220701 20230630 20230101 12 true = (true,true,true) ∧
  f 20210701 20220707 20220101 12 true = (false,false,false) ∧
  f 20220701 20230531 20230101 11 true = (true,true,false) := by decide

--@ 121 124 125 23608 | 启动过渡期外，首日后收证仍可能过门。若同次申请经核发且申请不晚于发证，删除单列上岗前发证的例外不改变结果，迟申请只有正当理由及九十日内才补 | 本州雇主、MRC办理合格个人认证，申请递交不晚于发证、发证不晚于收证，均基于同次有效申请，非证书跨雇主沿用，排过渡。法规列举按择一，比较时间门
theorem redundantCertification (application issued received start : Nat) (good : Bool)
    (ordered : application ≤ issued) (delivered : issued ≤ received) :
    let relief := good = true ∧ application ≤ start+90
    let all := received ≤ start ∨ issued < start ∨ application < start ∨ relief
    ((all ↔ received ≤ start ∨ application < start ∨ relief) ∧
      ((all ∧ start < application) ↔ start < application ∧ good = true ∧ application ≤ start+90)) := by
  dsimp; cases good <;> simp <;> omega

--@ 122 124 126 | 住所认定不以固定地址为必要，无法提供其他列举材料且无固定地址才可用本人签字说明，504或个别教育计划另要就业重大障碍佐证 | 固定实际居州、拟留且无回迁计划，另足。其他材料含收容所证明。第三位为单一列举教育计划途径的住所与障碍证明齐备
theorem noFixedHome :
  let f := fun (fixed other signed extra : Bool) =>
    let self := !fixed && !other && signed
    (self,other || self,(other || self) && extra)
  f false false true true = (true,true,true) ∧ f false true true false = (false,true,false) ∧
  f true false true true = (false,false,false) ∧ f true true false true = (false,true,true) := by decide

--@ 124 127 | 不认定资格应在完整申请后三十日内书告，申诉须从通知签发起三十历日内书交。若误以收件起算，多收的恰为迟于签发后三十日却仍在收件窗的件 | 同一认证拒绝，送达之后申诉。首个三十日按普通日期，非受理迟申报争议，不用28.08(1)(b)错位转引
theorem decisionAppeal (issue receive file : Nat) (ordered : issue ≤ receive) (post : receive ≤ file) :
    ((file ≤ receive+30 ∧ ¬file ≤ issue+30) ↔ 30 < file-issue ∧ file-receive ≤ 30) ∧
    (issue ≤ 30 → file ≤ issue+30 → file ≤ 60) ∧
    (issue = receive → (file ≤ issue+30 ↔ file ≤ receive+30)) := by omega

--@ 128 129 | 残障抵免实施政策咨询两机关，核证协议由部长咨询康复机关且为必要合规，认定项目指引权限不能替代 | 固定EOHHS系统，实施政策与核证协议两种权力分别看，非断定必须行使
theorem consultations :
  let f := fun (rehab tax necessary : Bool) => (rehab && tax,rehab && necessary)
  f true false true = (false,true) ∧ f true true false = (true,false) ∧
  f false true true = (false,false) := by decide

--@ 131 132 135 142 | 合格长期护理或认证辅助居所，转出相关投诉仍可进入；营业日口头也受理、须入书面档案。作为、不作为或决定可能损及权利即可落入该职能 | 限本人或代诉，服务对象资格覆盖该阶段，非机构自行启动，排节假日。首列属职能，次列按普通时段收，末列为收后归档
theorem spokenComplaint :
  let f := fun (nursing assisted risk business oral letter filed : Bool) =>
    let covered := (nursing || assisted) && risk
    let received := covered && business && (oral || letter)
    (covered,received,!received || filed)
  f false true true true true false false = (true,true,false) ∧
  f true false true false false true false = (true,false,true) ∧
  f false false true true true false false = (false,false,true) ∧
  f true false true true false true true = (true,true,true) := by decide

--@ 133 134 136 | 州拨款或联邦款其一触发设立与任命，州专员须全职全责；州对其雇员和托管方对地方员工志愿者人事管理分开，托管方不得接管项目监督 | 分别核设立、任职、州雇员人事与托管方权限，预设其他专业条件合格
theorem hostAuthority :
  let f := fun (appropriation federal full only government hostPersonnel program : Bool) =>
    (appropriation || federal,full && only,government,hostPersonnel && !program)
  f false true true true true true true = (true,true,true,false) ∧
  f true false true false false true false = (true,false,false,true) ∧
  f false false false true true false false = (false,false,true,false) := by decide

--@ 137 146 | 托管指定最多一年。非营利仍不得指定给许可主管或有其他组织利益冲突者，负责任用州专员者的直系家庭冲突另检 | 固定具能力、非设施协会等，组织被要求做表面抵触项目目标行为即有冲突。末项为任用者家庭冲突政策，非单凭家属关系否决托管
theorem designation :
  let f := fun (nonprofit regulator appearance family : Bool) (months : Nat) =>
    (nonprofit && !regulator && !appearance && decide (months ≤ 12),!family)
  f true true false false 6 = (false,true) ∧ f true false false true 12 = (true,false) ∧
  f true false true true 10 = (false,false) ∧ f true false false false 13 = (false,true) := by decide

--@ 139 140 | 地方主任正式或临时受训认证可上任，正式条件须完成基础培训，后续参训要纳入重新指定与再认证考量 | 其余任职条件齐。任职、正式基础门与后续考量分别观察，未由考量推出必不续任
theorem directorTraining :
  let f := fun (cert trainee basic consideredProgram consideredDirector : Bool) =>
    (cert || trainee,basic,consideredProgram && consideredDirector)
  f false true false true true = (true,false,true) ∧ f false false true false true = (false,true,false) ∧
  f true false true true false = (true,true,false) := by decide

--@ 141 142 145 | 无同意能力且无代表时应调查；有必要也须州专员授权查档。即使假定查档与披露均获授权，住户反对披露的证据仍能挡住披露例外 | 无法定另路或法院命令，必要、无代表、查档和披露两项审批同值，流程另足。仅验证30.15(2)(b)必要条件，不直接推出可披露；拍录仍另要书面知情同意
theorem unrepresented :
  let f := fun (approved reasonable best opposition written consent : Bool) =>
    (true,approved,approved && reasonable && best && !opposition,written && consent)
  f true true true true false false = (true,true,false,false) ∧
  f true true true false false false = (true,true,true,false) ∧
  f false true true false false false = (true,false,false,false) := by decide

--@ 141 | 失能者无代表或代表拒绝且有合理理由认为不为最佳利益，仍需专员授权。将拒绝直接当作没有代表会增加查档 | 已有必要，排本人及代表同意，拒绝只在确有代表时发生，授权单列
theorem accessRecords (representative refused doubt approved : Bool) :
  let actual := approved && (!representative || (refused && doubt))
  let expanded := approved && (!representative || refused)
  (actual = true → expanded = true) ∧
    ((expanded = true ∧ actual = false) ↔ approved = true ∧ representative = true ∧ refused = true ∧ doubt = false) := by
  cases representative <;> cases refused <;> cases doubt <;> cases approved <;> decide

--@ 143 144 | 团体请求时提供权益倡导支持与机关协议内可报告潜在违法不同。已进入后续调查还须有协调程序 | 限住户或家属团体，已有可能违法的正式结论时只测协议需覆盖的报告路径，不假定须实际报或公开身份
theorem communityVoice :
  let f := fun (resident family possible enforcement : Bool) =>
    (resident || family,possible,possible && enforcement)
  f false true false false = (true,false,false) ∧ f false false true true = (false,true,true) ∧
  f true false true false = (true,true,false) := by decide

--@ 147 148 | 住户服务与合格求职者雇佣均列残障等事由，只有前者明列受公共救助。将两份清单当相同时，纯救助动机产生差别 | 限地方项目或托管组织，同一人分别寻求服务和合格职位，动机为既定因果且只有列举诸项。仅比较明文清单，不推出就业歧视合法，不将151B住房部分全部移入
theorem discrimination (disability shared aid : Bool) :
  let service := disability || shared || aid
  let employment := disability || shared
  ((service ≠ employment) ↔ aid = true ∧ disability = false ∧ shared = false) ∧
  (employment = true → service = true) := by
  cases disability <;> cases shared <;> cases aid <;> decide
end MA.Benefits67.Benefits
#print axioms MA.Benefits67.Benefits.veteranAnnuity
#print axioms MA.Benefits67.Benefits.listedSurgery
#print axioms MA.Benefits67.Benefits.dentalGates
#print axioms MA.Benefits67.Benefits.mentalResources
#print axioms MA.Benefits67.Benefits.homeNursing
#print axioms MA.Benefits67.Benefits.careArrears
#print axioms MA.Benefits67.Benefits.hospitalBalance
#print axioms MA.Benefits67.Benefits.separateProof
#print axioms MA.Benefits67.Benefits.hospitalExclusion
#print axioms MA.Benefits67.Benefits.refill
#print axioms MA.Benefits67.Benefits.footReview
#print axioms MA.Benefits67.Benefits.trainingAward
#print axioms MA.Benefits67.Benefits.trainedReservist
#print axioms MA.Benefits67.Benefits.residence
#print axioms MA.Benefits67.Benefits.fosterParent
#print axioms MA.Benefits67.Benefits.survivor
#print axioms MA.Benefits67.Benefits.threeClocks
#print axioms MA.Benefits67.Benefits.timingInvariant
#print axioms MA.Benefits67.Benefits.refundWindow
#print axioms MA.Benefits67.Benefits.intentPromise
#print axioms MA.Benefits67.Benefits.disputed
#print axioms MA.Benefits67.Benefits.cashier
#print axioms MA.Benefits67.Benefits.annuityProfile
#print axioms MA.Benefits67.Benefits.realLien
#print axioms MA.Benefits67.Benefits.recourse
#print axioms MA.Benefits67.Benefits.weeks
#print axioms MA.Benefits67.Benefits.pensionUse
#print axioms MA.Benefits67.Benefits.partStudent
#print axioms MA.Benefits67.Benefits.initialSupport
#print axioms MA.Benefits67.Benefits.moveAway
#print axioms MA.Benefits67.Benefits.aidPaths
#print axioms MA.Benefits67.Benefits.arrears
#print axioms MA.Benefits67.Benefits.repairs
#print axioms MA.Benefits67.Benefits.districtPlan
#print axioms MA.Benefits67.Benefits.flags
#print axioms MA.Benefits67.Benefits.candidateStatus
#print axioms MA.Benefits67.Benefits.employment
#print axioms MA.Benefits67.Benefits.foreignRecord
#print axioms MA.Benefits67.Benefits.hiringWait
#print axioms MA.Benefits67.Benefits.limitedAccess
#print axioms MA.Benefits67.Benefits.precedence
#print axioms MA.Benefits67.Benefits.transitions
#print axioms MA.Benefits67.Benefits.employmentDates
#print axioms MA.Benefits67.Benefits.redundantCertification
#print axioms MA.Benefits67.Benefits.noFixedHome
#print axioms MA.Benefits67.Benefits.decisionAppeal
#print axioms MA.Benefits67.Benefits.consultations
#print axioms MA.Benefits67.Benefits.spokenComplaint
#print axioms MA.Benefits67.Benefits.hostAuthority
#print axioms MA.Benefits67.Benefits.designation
#print axioms MA.Benefits67.Benefits.directorTraining
#print axioms MA.Benefits67.Benefits.unrepresented
#print axioms MA.Benefits67.Benefits.accessRecords
#print axioms MA.Benefits67.Benefits.communityVoice
#print axioms MA.Benefits67.Benefits.discrimination
