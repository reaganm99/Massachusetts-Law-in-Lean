import Std
namespace MA.Transfer43
/- Days from receipt of the statement. The reporting deadline uses reasonable
   time bounded by 90 days. The objection period uses a calendar anniversary. -/
def due (reasonable : Nat) := min reasonable 90
--@ 29726 29750 | 已付款且未经授权又不生效，退本异议尚未被一年条款阻却但已丧失利息的通知日，恰在合理期与九十日较短者之后至周年 | 同一合格通知、同一次兼具异议的报告，迟延构成未尽普通注意，假设无其他抗辩
theorem openPrincipal (day reasonable anniversary : Nat) :
    (day ≤ anniversary ∧ ¬ (day ≤ reasonable ∧ day ≤ 90)) ↔
      due reasonable < day ∧ day ≤ anniversary := by unfold due; omega
--@ 29726 29750 | 上一区间按整日计至少有275天，且合理期少于九十日或跨闰期会扩张 | 一周年实际落在第365或366日，日期独立给定
theorem gapDays (reasonable anniversary : Nat) (h : anniversary = 365 ∨ anniversary = 366) :
    275 ≤ anniversary - due reasonable ∧
    (275 < anniversary - due reasonable ↔ reasonable < 90 ∨ anniversary = 366) := by
  unfold due; omega
--@ 29726 29727 29738 29741 | 同为第91日才报告，错执行在银行获知后仍余计息期，未经授权情形则失去利息，误发迟报损失可达订单总额 | 独立情形均失普通注意、未及时知悉，银行第91日获知第100日退款；误发订单100银行另证因果损失150，无其他救济
theorem lateCases :
    91 > due 90 ∧ (100 - 91 : Nat) = 9 ∧ min 100 150 = (100 : Nat) := by decide
--@ 29737 29738 29741 29726 | 两种迟报下错执行比未授权多出的可计息日数为正，当且仅当退款晚于付款与银行获知两者 | 已有退款义务、按时间差计，未授权无利息，错执行仅切除知悉前利息
theorem retainedDays (paid learned refund : Nat) :
    0 < refund - max paid learned ↔ paid < refund ∧ learned < refund := by omega
--@ 29727 29738 | 误发迟报因果损失责任与错执行迟报不得追偿的差额超过误发超付部分，当且仅当本意金额非零且损失超过超付 | 已证迟报失职，误发超额已全收，损失金额单独举证，非退款额
theorem lossCap (intended order loss : Nat) (h : intended ≤ order) :
    order - intended < min order loss ↔ 0 < intended ∧ order-intended < loss := by omega
--@ 29728 29727 | 非联储系统放大金额且银行未检出，系统转交数额扣除发件人免责部分正好等于本意金额 | 约定检错程序、发件侧遵守、银行若遵守即可发现，收款人足额收款
theorem changedInTransit (intended forwarded : Nat) (h : intended < forwarded) :
    forwarded - (forwarded - intended) = intended := by omega
--@ 29716 29718 29722 | 已有部分受联邦电子资金法管辖时，汇款转账例外仍纳入州编的必要条件是并非联邦定义的电子资金转账 | 已属本编资金转账，联邦类别作为输入，只比适用范围
theorem scope (covered remittance eft : Prop) (h : covered) :
    (¬covered ∨ remittance ∧ ¬eft) ↔ remittance ∧ ¬eft := by grind
--@ 29721 29722 | 在汇款例外内，只排除联储规范与电子转账法实有冲突的部分；一个规范无冲突不能单独保留州项 | 比较单个州法效果，假定联邦规则各自适用，不排联邦规则彼此优先级
theorem federal (reserve act : Prop) : ¬(reserve ∨ act) ↔ ¬reserve ∧ ¬act := by grind
--@ 29717 29718 29731 | 一条合格多笔指示分成多令，受益行仅接受其中部分时，至少一笔已完成且至少一笔未完成的精确边界 | 每笔独立单一路径，接受有效且未撤销，不把发出视为完成
theorem splitOrder (payments accepted : Nat) :
    (∃ rest : Nat, rest > 0 ∧ accepted > 0 ∧ payments = accepted + rest) ↔
      0 < accepted ∧ accepted < payments := by
  constructor
  · rintro ⟨x,h,g,k⟩; omega
  · intro h; exact ⟨payments-accepted,by omega⟩
--@ 29723 29724 | 仅比对签字即使善意也不能单走约定安全程序使未经授权指令生效；代理约束仍可独立成立 | 无本人授权，未设其他验证程序，限本条两路
theorem specimen (agency adequate good : Prop) (h : ¬adequate) :
    (agency ∨ adequate ∧ good) ↔ agency := by grind
--@ 29724 29725 29726 | 未获授权却按程序生效的指令，如客户证明已排除两类来源，银行仍须全退；否则书面限额可产生部分退款 | 接受且已全收，排除包括间接来源，假定无其他限权或追偿
theorem limited (amount cap : Nat) (exclude : Bool) :
    (0 < amount - (if exclude then 0 else min cap amount) ∧
     amount - (if exclude then 0 else min cap amount) < amount) ↔
    exclude = false ∧ 0 < cap ∧ cap < amount := by cases exclude <;> simp <;> omega
--@ 29729 29730 | 两种冲突中，非银行发件人预先通知举证只成功一种，当且仅当受益人按号付款义务与中介行号码依赖的通知门槛结论不同 | 各自比较姓名与号码冲突，均不知冲突，受款人无权已证，两个通知分别举证
theorem noticeSplit (benNotice bankNotice : Prop) :
    ((¬benNotice ∧ bankNotice) ∨ (benNotice ∧ ¬bankNotice)) ↔
      ¬(benNotice ↔ bankNotice) := by grind
--@ 29729 | 错付号码指向者且无权已证，非银行发起人的付款义务与发起行取得返还请求权互斥 | 受益行依号善意付款，追索主体依(c)(d)分配，未决不当得利抗辩
theorem restitution (notice : Prop) (payer bankClaim : Prop)
    (h : payer ↔ notice) (g : bankClaim ↔ ¬payer) :
    (bankClaim ↔ ¬notice) ∧ ¬(bankClaim ∧ payer) := by grind
--@ 29730 29736 | 明知银行名称号码冲突时，无论选名称或号码均违反依令执行要求；不知冲突仍可依名称 | 双标识冲突，不判断损害
theorem badRoute (knows useName : Prop) :
    (knows ∧ useName ∨ knows ∧ ¬useName) ↔ knows := by grind

/-- Absolute minutes on a shared timeline. Only the next-opening fallback
    in 4A-209(b)(3), no earlier acceptance or independent bar. -/
def lastReject (bank sender : Nat) := max bank sender + 60
def effective (reasonable : Bool) (sent received : Nat) :=
  if reasonable then sent else received
--@ 29719 29731 | 获授权账户足额且仅靠次日开门自动接受时，发件人次日较晚开门给拒绝增加的分钟数等于开门差额的正部 | 两个时点换算同一时间轴，无更早接受，假定一小时含端点
theorem extraTime (bank sender : Nat) :
    lastReject bank sender - (bank+60) = sender - bank := by unfold lastReject; omega
--@ 29731 29732 | 同一拒绝通知改换合理与不合理的发送手段，恰在发出不晚于拒绝界限而收到晚于界限时改变自动接受结果 | 合理方式发出即通知，其他方式收到生效，无其他接受或拒绝
theorem noticeRace (bank sender sent received : Nat) (h : sent ≤ received) :
    (¬ ((lastReject bank sender < effective true sent received) ↔
       lastReject bank sender < effective false sent received)) ↔
    sent ≤ lastReject bank sender ∧ lastReject bank sender < received := by
  simp [effective]
  omega
--@ 29719 29731 29732 | 受益行九点开、发件人十点开，十点五十九发送十一点零一收到，拒绝方式可改变是否自动接受 | 无更早接受，未关闭的合格账户余额充足，不合理方式以收到为准，合理性外给
theorem minuteExample :
    effective true 659 661 ≤ lastReject 540 600 ∧
      lastReject 540 600 < effective false 659 661 := by decide
--@ 29719 29731 | 以账户余额足额为唯一次日接受基础，未指定账户时扣掉受限制余额可精确翻转接受结果 | 自有账户全额与排除禁用账户后余额比较，无替代支付和拒绝，已符合收款账户条件
theorem accountGate (amount balance designatedBalance : Nat) :
    (amount ≤ balance ∧ ¬amount ≤ designatedBalance) ↔
      designatedBalance < amount ∧ amount ≤ balance ∧ balance > 0 := by omega
--@ 29720 29735 29740 | 同一营业日两种截止时点对原令和撤回可导致不同的次日归属；在无另定日期时也推移收令行的执行日或受益行的付款日 | 各自行使顺延权，均在营业日内、无付款另期，比较相同收到时刻
theorem cutoff (clock orderCut cancelCut : Nat) :
    (orderCut < clock ∧ ¬cancelCut < clock) ↔ orderCut < clock ∧ clock ≤ cancelCut := by omega
--@ 29732 29733 | 非受益行未执行且未及时通知，持续足额的无息账户按未接受自动取消截断计息，晚获知多出的日数可精确求出 | 日历日差，取消日为第五个后续转账营业日结束，日历位置由输入给出
theorem fifth (learn cancel : Nat) :
    learn - min learn cancel = learn - cancel := by omega
--@ 29731 29733 | 受益行接受后即使系统允许撤销，若无未经授权或列举错误，仍过不了附加门槛 | 撤回通信验证通过；未授权、重复、错人、超额均作独立事实
theorem cannotUndo (rule unauth dup wrong excess : Prop) :
    (rule ∧ ¬(rule ∧ (unauth ∨ dup ∨ wrong ∨ excess))) ↔
      rule ∧ ¬unauth ∧ ¬dup ∧ ¬wrong ∧ ¬excess := by grind
--@ 29733 29743 29745 | 接受后有效撤销消灭仅以接受为基础的付款效果，尝试撤销费用却可保留 | 银行同意、确有费用、无变更约定或系统例外；不判返还
theorem undoCost (accepted agree expense valid : Prop) :
    (accepted ∧ agree ∧ expense ∧ ¬(accepted ∧ ¬valid)) ↔
      accepted ∧ agree ∧ expense ∧ valid := by grind
--@ 29731 29734 29735 | 非受益行负明确接受义务却未执行可构成违约且无基于接受的责任 | 已到执行日，无别的免责约定，未计算救济
theorem failure (promised issued : Prop) :
    (promised ∧ ¬issued ∧ ¬(promised ∧ issued)) ↔ promised ∧ ¬issued := by grind

--@ 29736 29737 29741 | 银行少发未纠正，已付全款中应退还部分等于短款；补发纠正则归零 | 误发非按指示扣费，转账已完成且其余付款条件成立
theorem shortfall (ordered sent : Nat) (corrected : Bool) (h : sent < ordered) :
    (ordered - (if corrected then ordered else sent) = 0 ↔ corrected = true) ∧
    (corrected = false → ordered - sent > 0) := by cases corrected <;> simp <;> omega
--@ 29737 29741 29745 | 多发或重复执行导致受款超出原令，不增加原发件人向行付款额，超出部分也不进入发起人付款额 | 初始发件人、全额收讫、其余付款条件成立，不断定错误返还必成功
theorem excessPaid (ordered actual : Nat) (h : ordered < actual) :
    min ordered actual = ordered ∧ actual - min ordered actual > 0 := by omega
--@ 29736 29737 29745 | 依指令扣费且受益人未要求补足时，用于债务清偿的视同付款额可以超过接受金额，差额正好是费用 | 费用不超本金，清偿无拒绝例外，不适用少发错误规则
theorem deducted (fee amount : Nat) (h : fee ≤ amount) :
    amount - min amount (amount-fee) = fee := by omega
--@ 29736 29739 | 违令迟延同时引起其他损失，同一笔利息损失已按迟延赔付的部分不得再计 | 两项责任触发，数字只限相同受偿人的重叠利息、无附加书约
theorem noDouble (delay loss : Nat) :
    delay + (loss-delay) = max delay loss := by omega
--@ 29734 29739 | 明约未执行诉前索赔被拒时，约内规定损害赔偿可阻断本款律师费路径而不当然排除交易支出 | 明约要求执行且确有支出；仅比较(d)(e)路径
theorem fees (breach refusal provides : Prop) :
    (breach ∧ refusal ∧ ¬(breach ∧ refusal ∧ ¬provides)) ↔
    breach ∧ refusal ∧ provides := by grind
--@ 29731 29740 29741 29743 | 非发起行的受益行可在指定付款日前全额结算而提前接受，已负付款义务却未到付款日 | 开放合格账户、已收令、无撤销，付款日以后不适用，忽略当日闭市内细分
theorem beforeDue (receipt settlement payment : Nat) :
    (∃ atTime : Nat, receipt ≤ atTime ∧ settlement ≤ atTime ∧ atTime < payment) ↔
    max receipt settlement < payment := by
  constructor
  · rintro ⟨x,h,g,k⟩; omega
  · intro h; exact ⟨max receipt settlement, by omega⟩
--@ 29736 29741 29744 | 净额结算失败撤去接受时，遵指经指定中介的上游行仍可因中介依法不能退款保留款项 | 符合多边净额及损失分摊条件，退款义务已定，仅比较遵指例外
theorem routeException (failed routed blocked : Prop) :
    (failed ∧ (¬failed ∨ routed ∧ blocked)) ↔ failed ∧ routed ∧ blocked := by grind
--@ 29742 29749 | 余额不足覆盖两令时，改变扣记顺序恰在余额大于零、小于合计且两令均正时改变首笔已支付数额 | 同一发件人，固定观察第一张指令，扣款均实际发生，无补款，支付限于可提款余额
theorem orderMatters (balance one two : Nat) :
    min balance one > min (balance-two) one ↔
    balance > 0 ∧ balance < one + two ∧ one > 0 ∧ two > 0 := by omega
--@ 29742 | 两行互发期末轧差后，净付总额小于毛额当且仅当双向均有正额，减少量为较小数两倍 | 双边约定到期全数抵销，排除多边清算
theorem netting (x y : Nat) :
    x-y + (y-x) + 2 * min x y = x+y ∧
    (x-y + (y-x) < x+y ↔ x>0 ∧ y>0) := by omega
--@ 29743 29744 29745 | 受益行接受入账已产生发起人付款效果却尚未履行自身付款，恰在未通知提款权、未依法抵债且未另行提供资金时 | 已接受且入账，三路径均按全部或零，未撤销，无暂付例外
theorem twoPayments (notice applied available : Prop) :
    ¬(notice ∨ applied ∨ available) ↔ ¬notice ∧ ¬applied ∧ ¬available := by grind
--@ 29743 29744 29746 | 仅向受益人预先通知系统规则可改变通知权，却不满足暂付退款的双向预告要求 | 规则已通知受益人，受益人及两行受约束，银行未获偿，系统未要求另一端预告
theorem provisional (bothRequired bound unpaid : Prop) (h : bound) (g : unpaid) :
    ¬(bothRequired ∧ bound ∧ unpaid) ↔ ¬bothRequired := by grind
--@ 29745 29749 | 账户先进先出使违反合同方式的付款尚可适用拒收例外，直至累计取款超过旧余额 | 旧款后仅一新正额，已及时拒收、有可避免损失、无抵债、无透支
theorem fifo (old credit drawn : Nat) (h : credit > 0) :
    min credit (drawn-old) = 0 ↔ drawn ≤ old := by omega
--@ 29742 29747 | 发件人账户遭迟到扣押时，其他途径已付部分减少拟制扣减，最多保留原余额 | 已接受，送达未留合理机会，余额足够，其他付款不超过指令
theorem creditor (balance order paid : Nat) (h : order ≤ balance) (g : paid ≤ order) :
    balance - (order-paid) = balance-order+paid := by omega
--@ 29747 29748 | 对发起行可依法申请限制执行、受益行可被限制放款，与仅针对转账付款债权向该行送达即需行动并不等同 | 发起行与受益行不同，正当理由及程序满足，不涉及发件人账户扣押
theorem injunction (origin destination intermediate target : Nat)
    (different : origin ≠ destination) (mid : intermediate ≠ origin) :
    ((target = origin ∨ target = destination) ∧ target ≠ destination) ↔
      target = origin ∧ target ≠ intermediate := by grind
--@ 29747 29732 | 受益账户执行文书已送达且有合理机会，仅因文书拒绝不获允许；即便另有理由也不能在接受后拒绝 | 只有已否接受及理由是否独立两个过滤条件
theorem process (accepted independent : Prop) :
    ¬(¬accepted ∧ independent) ↔ accepted ∨ ¬independent := by grind
--@ 29741 29751 | 无过错未完成转账的退款利息按准备金率扣减，两个计息日第二日缺报价沿用首日，分母放大后与逐日求和相同 | 无协议规则，首日有报价，利率与准备金用整数百分数；已付须退，未扣迟报期；未约分
theorem reserve (principal rate pct : Nat) (_h : pct ≤ 100) :
    (principal * (rate + rate)) * 100 - (principal * (rate + rate)) * pct =
      principal * (rate + rate) * (100 - pct) := by
  exact (Nat.mul_sub _ _ _).symm
--@ 29746 29752 | 当事人另选法优先于冲突的系统选择，两系统冲突无约定时改比最密切联系 | 各选择有效且已通知、两系统均有适用连接，法律以整数标识
theorem priority (agreed : Bool) (chosen closest : Nat) :
    ((if agreed then chosen else closest) ≠ closest) ↔ agreed = true ∧ chosen ≠ closest := by
  cases agreed <;> simp

/- Article 3 distinguishes lateness, enforceability and discharge. -/
--@ 29613 29618 29635 | 未来日期的见票付款支票，合法提前于九十日门槛逾期的最后请求日为票面日起第88日 | 无提前付款例外，整数日、请求不早于票面日，按次日逾期
theorem early (dated demand : Nat) (h : dated ≤ demand) :
    min (demand+1) (dated+90) < dated+90 ↔ demand-dated ≤ 88 := by omega
--@ 29635 29643 29652 | 保付支票票面日起第九十日按日期已逾期但挂失请求未可执行，恰在较晚保付或较晚报失时 | 票面日为零，已有效保付且不早于票面日，合格申报，尚未付款
theorem twoNineties (certified filed : Nat) :
    90 < max filed (certified+90) ↔ certified > 0 ∨ filed > 90 := by omega
--@ 29635 29643 | 银行本票逾期至挂失可执行相隔天数等于请求提前造成的逾期提前量与申报拖后量之和 | 票面日为零，单独设有效付款请求日与合格挂失申报日，尚未付款
theorem lost (demand filed : Nat) :
    max filed 90 - min (demand+1) 90 = (89-demand) + (filed-90) := by omega
--@ 29643 29652 | 挂失先于提示而免付票据要求严格早于，同时点不满足该路径 | 保付支票、无在先付款、合格挂失，时点精确，未决定同时发生的其他效果
theorem presentation (certified filed presented : Nat) :
    max filed (certified+90) < presented ↔
      filed < presented ∧ certified+90 < presented := by omega
--@ 29623 29618 | 未承兑汇票到期拒付后三年受票面十年截断的条件是拒付在第七周年以后 | 年数按周年，无特别支票或时效中止，票面为零
theorem draftBar (dishonor : Nat) :
    dishonor+3 - min (dishonor+3) 10 = dishonor-7 := by omega
--@ 29623 29635 | 非分期定期本票本金加速，使六年起诉截止提前相同周年数，且加速到期次日早于原到期次日 | 周年数比较，次日用次日所在的同一周年序列标号，无中止及跨闰日差，不计利息单独违约
theorem accelerate (scheduled sooner : Nat) (h : sooner < scheduled) :
    (scheduled+6)-(sooner+6) = scheduled-sooner ∧
    sooner < scheduled := by omega
--@ 29619 29652 | 手写数字和印刷文字金额冲突时，两条优先规则若分别作最高优先级会给出不同承兑金额 | 两套候选消解顺序，票据已按其文义承兑，不裁定优先顺序
theorem typography (ink text dueAmount : Nat) (h : ink ≠ text) :
    ¬(dueAmount = ink ∧ dueAmount = text) := by omega
--@ 29641 29652 29745 | 银行仅拒绝保付时未保付支票原债仍暂停，而同金额已接受转账可消灭原债 | 尚无拒付或实付，未另约、无转账拒收例外，原债数额为上限
theorem channels (sum debt : Nat) :
    debt - min debt sum < debt ↔ sum > 0 ∧ debt > 0 := by omega
--@ 29651 29652 | 付款人只签字却未依指示通知亦未为赋权交付，与已有资金并存仍未生效 | 设唯一承兑方式为票面签字，资金不自动转让
theorem unsignedNotice (signed notified delivered : Prop) :
    (signed ∧ ¬(signed ∧ (notified ∨ delivered))) ↔
    signed ∧ ¬notified ∧ ¬delivered := by grind
--@ 29653 29652 | 承兑仅加美国付款地点，限定只能在该处且持票人同意时才可能因变更解除未明示同意背书人 | 唯一文字差异为地点与排他性，承兑生效
theorem place (onlyHere holder endorser : Prop) :
    ¬(onlyHere ∧ holder ∧ ¬endorser) ↔ ¬onlyHere ∨ ¬holder ∨ endorser := by grind
--@ 29671 29641 | 拒收部分清偿使有追索权背书人责任和到期后计息本金同时缩减；清偿原债本身不消灭背书责任 | 同一到期额、合格受领人拒收、只看该票背书责任与利息，不判简单合同后果
theorem tender (amount offered : Nat) :
    amount - (amount-offered) = min amount offered := by omega

/- Composed timing model. On the rejection branch no cancellation follows
   from the fallback in the model. A suspension of payments is excluded.
   On the acceptance branch a later compliant cancellation is an input. -/
def pays (bank sender sent received : Nat) (proper annulled : Bool) : Prop :=
  lastReject bank sender < effective proper sent received ∧ annulled = false
--@ 29719 29731 29732 29733 29744 29745 | 同一通知因拒绝方式不同，最终发起人付款效果只在通知跨界且接受未被消灭时分歧 | 只靠次日开门接受、受款账户合格足额，未暂停支付；撤销、暂付退款、分摊系统结算失败的后果合并为接受失效输入
theorem finalRace (bank sender sent received : Nat) (annulled : Bool) (h : sent ≤ received) :
    (¬(pays bank sender sent received true annulled ↔
        pays bank sender sent received false annulled)) ↔
      sent ≤ lastReject bank sender ∧ lastReject bank sender < received ∧ annulled = false := by
  cases annulled
  · simpa [pays] using noticeRace bank sender sent received h
  · simp [pays]
--@ 29742 29749 29719 29731 | 两笔争同一授权余额，另一笔先扣足后会改变未扣目标令的开门足额测试的充要条件，比部分付款数额改变更窄 | 另一笔可全付、无补款，目标令开门前尚未扣款，比较仅另一笔已扣或未扣；排除其余接受方式及及时拒绝
theorem coverageRace (balance target other : Nat) (h : other ≤ balance) :
    (target ≤ balance ∧ ¬target ≤ balance-other) ↔
    target ≤ balance ∧ balance < target+other := by omega
--@ 29742 29749 29731 | 两笔扣序影响目标令可支付额却不能改变足额与否，恰在余额为正但连目标令本身也不足且另一笔非零 | 另一笔可全扣，无补款。扣序试验和开门余额试验为两组独立观察
theorem partialOnly (balance target other : Nat) (h : other ≤ balance) :
    (min balance target > min (balance-other) target ∧
     ¬(target ≤ balance ∧ ¬target ≤ balance-other)) ↔
    0 < balance ∧ balance < target ∧ 0 < other := by
  rw [orderMatters, coverageRace balance target other h]
  omega
--@ 29726 29738 29741 29750 | 若退款和获知先后有间隔，且发送通知日落在九十日之后至周年，错执行迟报仍可有利息而未经授权迟报不能据此保留利息 | 两笔分别满足退款条件的对照，均在零日收到银行通知、迟报兼异议，银行在报告日首次获知，付款日为零，普通注意违背已定
theorem remedies (day refund anniversary : Nat) :
    (90 < day ∧ day ≤ anniversary ∧ 0 < refund-day) ↔
    91 ≤ day ∧ day ≤ min anniversary (refund-1) := by omega

end MA.Transfer43
#print axioms MA.Transfer43.openPrincipal
#print axioms MA.Transfer43.gapDays
#print axioms MA.Transfer43.lateCases
#print axioms MA.Transfer43.retainedDays
#print axioms MA.Transfer43.lossCap
#print axioms MA.Transfer43.changedInTransit
#print axioms MA.Transfer43.scope
#print axioms MA.Transfer43.federal
#print axioms MA.Transfer43.splitOrder
#print axioms MA.Transfer43.specimen
#print axioms MA.Transfer43.limited
#print axioms MA.Transfer43.noticeSplit
#print axioms MA.Transfer43.restitution
#print axioms MA.Transfer43.badRoute
#print axioms MA.Transfer43.extraTime
#print axioms MA.Transfer43.noticeRace
#print axioms MA.Transfer43.minuteExample
#print axioms MA.Transfer43.accountGate
#print axioms MA.Transfer43.cutoff
#print axioms MA.Transfer43.fifth
#print axioms MA.Transfer43.cannotUndo
#print axioms MA.Transfer43.undoCost
#print axioms MA.Transfer43.failure
#print axioms MA.Transfer43.shortfall
#print axioms MA.Transfer43.excessPaid
#print axioms MA.Transfer43.deducted
#print axioms MA.Transfer43.noDouble
#print axioms MA.Transfer43.fees
#print axioms MA.Transfer43.beforeDue
#print axioms MA.Transfer43.routeException
#print axioms MA.Transfer43.orderMatters
#print axioms MA.Transfer43.netting
#print axioms MA.Transfer43.twoPayments
#print axioms MA.Transfer43.provisional
#print axioms MA.Transfer43.fifo
#print axioms MA.Transfer43.creditor
#print axioms MA.Transfer43.injunction
#print axioms MA.Transfer43.process
#print axioms MA.Transfer43.reserve
#print axioms MA.Transfer43.priority
#print axioms MA.Transfer43.early
#print axioms MA.Transfer43.twoNineties
#print axioms MA.Transfer43.lost
#print axioms MA.Transfer43.presentation
#print axioms MA.Transfer43.draftBar
#print axioms MA.Transfer43.accelerate
#print axioms MA.Transfer43.typography
#print axioms MA.Transfer43.channels
#print axioms MA.Transfer43.unsignedNotice
#print axioms MA.Transfer43.place
#print axioms MA.Transfer43.tender
#print axioms MA.Transfer43.finalRace
#print axioms MA.Transfer43.coverageRace
#print axioms MA.Transfer43.partialOnly
#print axioms MA.Transfer43.remedies
