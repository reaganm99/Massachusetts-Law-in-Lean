import Std
namespace MA.Consumer39
/-- Business-day index 0 is signing. No holidays are inferred. "complete" means
    all missing terms cured and a signed copy delivered. Compare readings,
    without taking the arithmetic to decide which text controls. -/
def resetEnd (term copy : Nat) := max term copy + 3
def noticeEnd (copy : Nat) := max 0 copy + 3
def afterTransfer (term copy n : Nat) := 5 < n ∧ max term copy < n ∧ n ≤ resetEnd term copy
--@ 30383 43709 43680 16650 | 签本交付早于补齐条款时，按两项均补正重启的窗口比仅从签本交付计的窗口长，差额恰为补正时差 | 同时落入两法的上门分期，签约零日，假定把含遗漏项的交付视为§14B所称交付作对照；若不算完整则差异可消失，3.09(11)禁止曲解
theorem gap (term copy : Nat) :
    resetEnd term copy - noticeEnd copy = term - copy := by
  unfold resetEnd noticeEnd
  omega
--@ 30383 43709 43680 | 第五工作日午夜之后，仍可落在重启期的整工作日存在当且仅当至少一项在签约后第三工作日或更迟才补齐 | 取第六日起，限两法交叠的异地交易，未触发排除，转让不消灭迟补撤销权；不判转让有效性
theorem assignmentWindow (term copy : Nat) :
    (∃ n, afterTransfer term copy n) ↔ term ≥ 3 ∨ copy ≥ 3 := by
  unfold afterTransfer resetEnd
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨max 6 (max term copy + 1), by omega⟩
--@ 30383 43709 43680 16650 | 第五日补齐、第六日书面通知的例子同时通过重启时钟、错过按原签约或按初次交付计的时钟 | 初交付在首日且缺项，§14A(2)孤立读法和§14B宽认交付仅作敏感性比较，不宣布存在矛盾
theorem lateTerm : afterTransfer 5 1 6 ∧ 6 > 3 ∧ 6 > noticeEnd 1 := by unfold afterTransfer resetEnd noticeEnd; decide
--@ 30383 43709 | 有效补正使服务禁开工三日区间与原签约三日区间完全分离，当且仅当补正在第三日或其后 | 假设服务适用且从补正后次工作日起算三个完整日，未处理当日部分时间
theorem workDays (term copy : Nat) :
    (¬ ∃ n : Nat, 0 < n ∧ n ≤ 3 ∧ max term copy < n ∧ n ≤ resetEnd term copy) ↔
      3 ≤ max term copy := by
  unfold resetEnd
  constructor
  · intro h
    apply Classical.byContradiction
    intro bad
    exact h ⟨3, by omega⟩
  · rintro h ⟨n,k⟩
    omega
--@ 30383 43680 | 以投邮日误作收讫日起算十个工作日，误判迟退的日数等于收邮滞后与十日的较小值（只数收件后日） | 两法均有效撤销，按收件后第1至第10日，日差均为工作日序数
theorem refundError (mailLag : Nat) :
    mailLag + 10 - max mailLag 10 = min mailLag 10 := by omega
--@ 30383 43680 | 买方已备货而卖方未取回，二十自然日取回期已过但十工作日退款期仍未过的时点存在条件 | 通知日零，r为收讫后第十工作日对应的自然日，假定收讫不晚于第二十日，互不换算
theorem pickup (r : Nat) : (∃ n : Nat, n > 20 ∧ n ≤ r) ↔ 21 ≤ r := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨21, by omega⟩
def excluded (resc initiates emergency statement : Prop) :=
  resc ∨ (initiates ∧ emergency ∧ statement)
--@ 30383 43709 | 仅有买方发起且紧急，遗漏独立手写签署声明会改变两项异地交易排除测试， | 仅比较§48K和§9D½，声明变量合并所有格式内容；无140D，不主张§14独立适用
theorem emergency (i e h : Prop) : (i ∧ e ∧ ¬ excluded False i e h) ↔ i ∧ e ∧ ¬ h := by
  unfold excluded
  grind
--@ 43709 43680 | 纯邮购目录特例中，迟至首期到期日交备忘录，之前始终可取到一个尚未交付而到期日未到的时点；恰好到期日并非之前 | 其余目录条件满足，无另寄签本，不就逾期备忘录能否终止撤销给结论；时间为整数日
theorem catalog (due memo : Nat) (d : 0 < due) :
    (¬ (memo < due) ↔ ∀ n : Nat, n < due → n < memo) ∧
    (memo = due → ∃ n, n < due ∧ n < memo) := by
  constructor
  · constructor
    · intros; omega
    · intro h bad
      exact Nat.lt_irrefl memo (h memo bad)
  · intro he
    exact ⟨0,by omega⟩
--@ 43684 43680 | 加购备忘录在合并首期日前送达，同时存在未交付时可仅就加购撤销的日子，要求首期至少相隔三天 | 加购日零，无既持备忘录或另寄本，只取加购日后整日；原有效协议不受该项撤销影响
theorem addon (due : Nat) :
    (∃ m n : Nat, 0 < n ∧ n < m ∧ m < due) ↔ 3 ≤ due := by
  constructor
  · rintro ⟨m,n,h⟩
    omega
  · intro h
    exact ⟨2,1,by omega⟩
--@ 43684 | 两笔合并的担保债务中，早购大额和同日小额优先两种分配使已消灭担保的件数不同，区间恰在较小额至较大额之前 | 比较改变第二笔购买日期；两件各担保本债，金额正且不同，卖方收款，总债未清
theorem priority (big small paid : Nat) (sz : small < big) (h : paid < big + small) :
    ((big ≤ paid ∧ ¬ small ≤ paid) ∨ (small ≤ paid ∧ ¬ big ≤ paid)) ↔
      small ≤ paid ∧ paid < big ∧ paid - small < big := by omega

def damagesBand (base award : Nat) := 2 * base ≤ award ∧ award ≤ 3 * base
--@ 30463 | §11明知或故意倍数区间与拒绝合理单倍书面要约后单倍上限若同时硬套，仅零基数有解 | 同笔同额基数，已随答辩提出且法院认合理，金额非负，不含费用；这是未处理例外优先的模型测试
theorem incompatible (x : Nat) :
    (∃ y, damagesBand x y ∧ y ≤ x) ↔ x = 0 := by
  unfold damagesBand
  constructor
  · rintro ⟨y,h⟩
    omega
  · intro h
    exact ⟨0, by omega⟩
def capped (base award : Nat) (tender knowing : Prop) :=
  (tender → award ≤ base) ∧ (¬ tender → knowing → damagesBand base award) ∧
  (¬ tender → ¬ knowing → award = base)
--@ 30463 | 把单倍上限作为例外优先后，对任一金额、主观状态和要约状态均有允许值 | 构造单倍或二倍见证，上限本身不保证单倍全给；只测金额约束
theorem remedy (x : Nat) (cap knowing : Prop) :
    ∃ y, capped x y cap knowing := by
  unfold capped damagesBand
  by_cases h : cap
  · exact ⟨x,by grind⟩
  by_cases k : knowing
  · exact ⟨2*x,by grind⟩
  · exact ⟨x,by grind⟩
--@ 30463 30471 | 普通胜诉单倍路径消费者二十五美元下限与商业实际损害有差异的必要充分条件 | 固定同一正损害额作两类假设对照，无和解限制、证券、期货、倍数或费用；并非可任选诉权
theorem floorGap (d : Nat) (positive : 0 < d) :
    (max d 2500 > d ↔ 1 ≤ d ∧ d < 2500) := by omega
--@ 30471 | 证券或期货实际损害特则与普通二十五美元下限叠用会无解的精确区间 | 比较§9(3)末句与单倍一般句，胜诉金额美分，未纳入上限或费用，冲突为错用规则造成
theorem securities (d : Nat) :
    (¬ ∃ y, y = d ∧ y = max d 2500) ↔ d < 2500 := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro k
    exact h ⟨d,by omega⟩
  · rintro h ⟨y,k⟩
    omega
def demandExempt (counter cross place assets : Prop) :=
  counter ∨ cross ∨ ¬ place ∨ ¬ assets
--@ 30471 | 将无营业地或无资产误读成二者都无，恰在非反诉非交叉诉且仅具其一时改变需求函判断 | §9(3)免函分支，未评实际函件充分性及事后要约
theorem noDemand (co cr p a : Prop) :
    (demandExempt co cr p a ∧ ¬(co ∨ cr ∨ (¬p ∧ ¬a))) ↔
      ¬co ∧ ¬cr ∧ ((p ∧ ¬a) ∨ (a ∧ ¬p)) := by unfold demandExempt; grind
--@ 30471 | 书面要约在起诉当天提出又同时满足两个三十日时钟，当且仅当均在第三十日 | 必须发函且已发，邮寄或交付为零点，时限按含端点，不判断日内先后及实际收函
theorem simultaneous (offer suit : Nat) (h : offer = suit) :
    (offer ≤ 30 ∧ suit ≥ 30) ↔ offer = 30 := by omega
--@ 30471 | 拒绝合理及时书面要约后未交拒绝宣誓书，费用截断仍可能成立而缺少通常赔偿限制要件 | 函件必需已送、§2违反已认定，费用发生于拒绝后，按拒绝要约路径，非证券
theorem affidavit (offer reject fee : Nat) (written reasonable submitted affidavitFiled : Prop)
    (h : offer ≤ reject) (h2 : reject < fee) :
    let cut := written ∧ reasonable ∧ offer ≤ 30 ∧ reject < fee
    let cap := written ∧ reasonable ∧ offer ≤ 30 ∧ submitted ∧ affidavitFiled
    (cut ∧ ¬ cap) ↔ written ∧ reasonable ∧ offer ≤ 30 ∧ offer < fee ∧
      (¬ submitted ∨ ¬ affidavitFiled) := by dsimp; grind
--@ 30471 | 有监管利益但不足以提供大致救济时，仍可经高度可能扰乱监管路径满足暂停条件 | 假设答辩前及时申请、开听证且适格机关可收案，许可不等于必须暂停
theorem stay (disrupt interest power : Prop) (i : interest) (p : ¬power) :
    (disrupt ∨ interest ∧ power) ↔ disrupt := by grind
--@ 30471 | 暂停后未在六个月内结案与无理拖延独立，提前终止触发限于拖延或其他不合理损害 | 前六个月届满之前，输入为法院认定，月不折日，尚未终局
theorem earlyExit (m : Nat) (delay prejudice : Prop) (early : m < 6) :
    (delay ∨ prejudice ∨ m ≥ 6) ↔ delay ∨ prejudice := by grind
def evidence (ag later breach order privateAction : Prop) :=
  (ag ∧ later ∧ breach) ∨ (privateAction ∧ order)
--@ 30467 30462 30464 | 保证书违背的初步证据效力与永久禁令的私人诉讼证据路径不能互换 | §5后续总检察长程序和§10私人§9或11诉，均仅为§2初步证据，未排除其他证据
theorem evidenceSplit (breach order : Prop) :
    (evidence True True breach order False ∧ ¬evidence False True breach order True) ↔
       breach ∧ ¬order := by unfold evidence; grind
--@ 30468 | 民事调查救济的最迟整数日为指定日前一日与送达后第21日中的较早日 | 通知与送达同日，指定日至少十日，按§6(7)法院可处理时点，不宣称动议自动停止履行
theorem investigation (exam n : Nat) (h : 10 ≤ exam) :
    (n < exam ∧ n ≤ 21) ↔ n ≤ min (exam-1) 21 := by omega
--@ 30468 30469 | §6调查可在萨福克进行而§7执行申请不具此地选择的条件 | 两地均非萨福克，住所、通常及主要营业地已知，单看法院地点；主要营业地存在与州内有营业地等价，合意仅影响调查
theorem venue (resident principal consent : Prop) :
    ((consent ∨ ¬resident ∨ ¬principal) ∧ ¬ (¬resident ∨ ¬principal)) ↔
    consent ∧ resident ∧ principal := by grind
--@ 30468 30469 | 在送达后21日内但已到指定日时，仍在21日内不能单独触发§6救济，更无替代免履行法院令的机制 | 有效通知，未有变更令；时点为指定日或以后，不判罚款
theorem noAutomaticStay (exam n : Nat) (h : exam ≥ 10) (order : Prop) :
    (n ≤ 21 ∧ ¬ (n < exam ∧ n ≤ 21) ∧ ¬order) ↔ (10 ≤ exam ∧ exam ≤ n ∧ n ≤ 21 ∧ ¬order) := by grind

--@ 30461 30464 30465 16642 16643 16656 | 价签商业信息也是广告，诱使初次接触后再澄清不消除§3.02路径；§3法定许可排除会同时阻断它和关键信息遗漏路径 | 广告在商业中，前者初次接触因欺骗获得，后者遗漏可能影响放弃交易，许可为已证实的特定行为，非泛行业监管
theorem tag (deceptive omission authorized laterCorrection : Prop) (c : laterCorrection) :
    (¬authorized ∧ (deceptive ∨ omission) ∧ laterCorrection ∧
      ¬(¬authorized ∧ ((deceptive ∧ ¬laterCorrection) ∨ omission))) ↔
      ¬authorized ∧ deceptive ∧ ¬omission := by grind
--@ 16645 16646 | 无自有记录但能用同区实质竞销证明的节省宣传仍可能因标价图不指明准确产品而失败 | 价格突显且配图；竞销须符合陈述条件，仅比两个审查维度
theorem picture (own market matching exactProduct : Prop) (h : ¬own) :
    ((own ∨ market ∧ matching) ∧ ¬exactProduct) ↔
    (market ∧ matching ∧ ¬exactProduct) := by grind
--@ 16644 16649 43673 | 分期协议修改作为交易基础的明示保证即触及§10(9)，广告披露完整亦不能消除，履行失败时免责语另受§3.08限制 | 已给一般保证广告，比较披露、合同禁条、履行三个独立条件，不推断保证有效
theorem guarantee (scope performance identity alters failed : Prop) :
    ((scope ∧ performance ∧ identity) ∧ alters ∧ ¬(alters ∧ failed)) ↔
      scope ∧ performance ∧ identity ∧ alters ∧ ¬failed := by grind
def loanLink (other referral : Prop) (sales : Nat) := other ∨ referral ∧ sales ≥ 2
--@ 16648 | 旧有连接事由均无时，同年同卖方第二笔贷款使特荐路径首次触发，不可把年度计数改为跨年合计 | 用于相关买卖的消费贷款，同一债权人，其他实际联系并入other，触发只承接抗辩
theorem secondLoan (other recommendation : Prop) (n : Nat) :
    (loanLink other recommendation (n+1) ∧ ¬loanLink other recommendation n) ↔
      ¬other ∧ recommendation ∧ n = 1 := by unfold loanLink; grind
--@ 16648 | 跨年合计误触发的唯一两年分配是一年一笔 | 两年且仅特荐，没有其他关联路径
theorem splitYear (x y : Nat) :
    (x+y ≥ 2 ∧ ¬loanLink False True x ∧ ¬loanLink False True y) ↔ x=1 ∧ y=1 := by
  unfold loanLink
  grind
--@ 16649 | 习惯总价计费且声明总价可以替代明细，仍不能替代客户授权 | 已实施维修，无明细，限定§3.08(1)(b)(h)
theorem flatRate (usual flat permitted : Prop) :
    ((usual ∧ flat) ∧ ¬((usual ∧ flat) ∧ permitted)) ↔ usual ∧ flat ∧ ¬permitted := by grind
--@ 16651 | 薪资高于本州不足五年从业者均值时仅第一信息路径失效，第二路径仍须同时披露所称薪资算法与平均值 | 限广告信息条件，假定限制条件已说明，担保或显著无担保声明另计，不推定收入真实
theorem earnings (salary avg : Nat) (high : avg < salary)
    (avgBasis salaryBasis avgGiven guarantee disclaimer : Prop) :
    (((salary ≤ avg ∧ avgBasis) ∨ (salaryBasis ∧ avgGiven)) ∧ (guarantee ∨ disclaimer)) ↔
      salaryBasis ∧ avgGiven ∧ (guarantee ∨ disclaimer) := by grind
--@ 16652 16655 | 付清留货款后换交非等同且不符约定的货物，单有事先口头同意可过一般告知同意项，仍缺留货条款要求的书面批准 | 事先说明且确有原交货意图、未虚报原因，不裁断总体责任
theorem swap (notice consent written : Prop) :
    ((notice ∧ consent) ∧ ¬(notice ∧ written)) ↔
      notice ∧ consent ∧ ¬written := by grind
--@ 16655 | 接单时已知不能在四周交付且买卖双方明确约定更晚日期，只能排除接单规则，该已知原因不能满足迟交的不可知抗辩 | 已付定金且确定日期已错过，已知原因指实际阻碍，非认定四周为普遍交货期
theorem delivery (known agreed beyond : Prop) (h : known) :
    (¬(known ∧ ¬agreed) ∧ ¬(beyond ∧ ¬known)) ↔ agreed := by grind
def gouge (emergency historic market attributable : Prop) :=
  emergency ∧ (historic ∨ market) ∧ ¬attributable
--@ 16658 | 两类紧急均成立且无成本归因时，只满足石油路径恰需两项普通必需品比较都失败且至少一项石油比较成立 | 假定同一商品满足两种主体与品类，比较市场分别输入，不设武断涨幅线
theorem scarcity (h nearby other : Prop) :
    (gouge True h nearby False ∧ ¬gouge True h other False) ↔
     ¬h ∧ nearby ∧ ¬other := by unfold gouge; grind
--@ 43676 43677 | 未兑换券的全额贷记只计面值会在有金融费或保险费时产生缺口，通知文字未逐列费用不能据此删减 | 已退回未用券，非负美分，不含其他费用
theorem coupon (face finance insurance : Nat) :
    (face < face + finance + insurance) ↔ 0 < finance ∨ 0 < insurance := by omega
--@ 43678 43683 | 再融资引用§12，书面让与通知前向最后已知持有人付现并指定债务时，完整收据仍需注明指定 | 假设数笔义务及应付金额，未通知，非付错人；不推断通知后的相反结果
theorem receipt (cash designated noted complete : Prop) (c : cash) (d : designated) :
    (complete ∧ ¬(cash → complete ∧ (designated → noted))) ↔ complete ∧ ¬noted := by grind
--@ 43681 43684 43683 | 合并可排除对旧约货物担保的特定禁令，但仅再融资一份旧约不能靠重排期满足两份门槛 | 仅§15(c)，非判定无效，§18其余要件外给；同时比较合并与单笔再融资
theorem collateral (n : Nat) (valid : Prop) (v : valid) :
    (¬(n ≥ 2 ∧ valid) ∧ n ≥ 1) ↔ n = 1 := by grind
--@ 43679 | 两相邻到期日间同样近的提前还款日存在当且仅当间隔为偶数，最近规则自身未破平局 | 两日不同且已过首期、最后到期前，中间日期为整数日，非决定实际退款
theorem nearest (gap : Nat) (h : 0 < gap) :
    (∃ day, 0 < day ∧ day < gap ∧ day = gap - day) ↔ gap % 2 = 0 := by
  constructor
  · rintro ⟨day,k⟩
    omega
  · intro even
    exact ⟨gap / 2,by omega⟩
--@ 43679 43682 | 展期每月按百分之一上限等额收费，剩余月份部分达到一美元所需的本金与月数乘积边界 | 分为单位、整月、一笔，等比例退款，无其他贷记，不裁断§13C是否另计
theorem extensionRefund (amount months refund : Nat)
    (exactCharge : 100 * refund = amount * months) :
    refund ≥ 100 ↔ amount * months ≥ 10000 := by omega
--@ 43682 43688 | 已收展期费，约定宽限结束后还须达到十五日，一日偏移改变可收迟延费条件的唯一时点 | 已约定收费，单笔仍拖欠，展期后到期日零，宽限期最后一日记grace，含第十五日
theorem extension (grace late : Nat) :
    (late ≥ 15 ∧ late > grace ∧ ¬(late-1 ≥ 15 ∧ late-1 > grace)) ↔
    late = max 15 (grace+1) := by omega
--@ 43688 | 五美元封顶与百分之五上限在一百美元交汇，仅在超过该额时按比例不封顶才会超出 | 用百分之一美分单位避免舍入；不并入退票费
theorem lateFee (cents : Nat) :
    min (5*cents) 50000 < 5*cents ↔ 10000 < cents := by omega
--@ 43686 | 将相邻两半年期的书面对账单额度合并会多计一美元恰在两期都申请时 | 各期协议未清偿，普通书面请求，不含所得税信息
theorem statement (first second : Nat) :
    (first+second-1) - ((first-1)+(second-1)) = 1 ↔ first > 0 ∧ second > 0 := by omega

--@ 30383 43709 43680 16650 | 补正后发出的通知，严格晚于前五日转让禁期且超过只看原交付的截止，但未过补正后的三日，存在的精确条件为迟补条款至少在第三日且晚于初交付 | 仅检验将有缺漏的签本当成已完整之影响，若完整交付本身须补齐则该误差消失；不判撤销生效
theorem twoClocks (term copy : Nat) :
    (∃ n, afterTransfer term copy n ∧ noticeEnd copy < n) ↔
      3 ≤ term ∧ copy < term := by
  unfold afterTransfer resetEnd noticeEnd
  constructor
  · rintro ⟨n, h⟩
    omega
  · intro h
    exact ⟨term + 3,by omega⟩
--@ 30463 30471 | 已经出现实际财产损失时，商业请求符合§11的情形会从普通§9路径剔除，地域条件单独改变路由的充要条件 | 比较假定其他要件均已满足的受伤人；不含保险、仅禁令、特殊身份或司法解释，不从排除§11直接推定§9胜诉
theorem route (claimantTrade respondentTrade propertyLoss inState injured : Prop) :
    let eligible := claimantTrade ∧ respondentTrade ∧ propertyLoss
    ((injured ∧ ¬(eligible ∧ inState)) ∧ ¬ (injured ∧ ¬eligible)) ↔
      injured ∧ eligible ∧ ¬inState := by dsimp; grind

end MA.Consumer39
#print axioms MA.Consumer39.gap
#print axioms MA.Consumer39.assignmentWindow
#print axioms MA.Consumer39.lateTerm
#print axioms MA.Consumer39.workDays
#print axioms MA.Consumer39.refundError
#print axioms MA.Consumer39.pickup
#print axioms MA.Consumer39.emergency
#print axioms MA.Consumer39.catalog
#print axioms MA.Consumer39.addon
#print axioms MA.Consumer39.priority
#print axioms MA.Consumer39.incompatible
#print axioms MA.Consumer39.remedy
#print axioms MA.Consumer39.floorGap
#print axioms MA.Consumer39.securities
#print axioms MA.Consumer39.noDemand
#print axioms MA.Consumer39.simultaneous
#print axioms MA.Consumer39.affidavit
#print axioms MA.Consumer39.stay
#print axioms MA.Consumer39.earlyExit
#print axioms MA.Consumer39.evidenceSplit
#print axioms MA.Consumer39.investigation
#print axioms MA.Consumer39.venue
#print axioms MA.Consumer39.noAutomaticStay
#print axioms MA.Consumer39.tag
#print axioms MA.Consumer39.picture
#print axioms MA.Consumer39.guarantee
#print axioms MA.Consumer39.secondLoan
#print axioms MA.Consumer39.splitYear
#print axioms MA.Consumer39.flatRate
#print axioms MA.Consumer39.earnings
#print axioms MA.Consumer39.swap
#print axioms MA.Consumer39.delivery
#print axioms MA.Consumer39.scarcity
#print axioms MA.Consumer39.coupon
#print axioms MA.Consumer39.receipt
#print axioms MA.Consumer39.collateral
#print axioms MA.Consumer39.nearest
#print axioms MA.Consumer39.extensionRefund
#print axioms MA.Consumer39.extension
#print axioms MA.Consumer39.lateFee
#print axioms MA.Consumer39.statement
#print axioms MA.Consumer39.twoClocks
#print axioms MA.Consumer39.route
