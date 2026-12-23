import Std
namespace MA.Bank40
/-- References in the frozen text. The index records 167D §§26–36 as repealed,
    so §27 is a pointer only. The reverse edge from §7 has its own legal text.
    A request here concerns at least 25 eligible items in one calendar year. -/
inductive Source where
  | bank7 | old27 | union31
  deriving DecidableEq
def outgoing (s : Source) := s = .old27 ∨ s = .union31
def back (s : Source) := s = .bank7 ∨ s = .union31
def copies (s : Source) (free : Nat) := back s → 25 ≤ free
--@ 29709 37887 38105 | 仅沿§4-406(g)所列条号正向检索，两个反向明确约束它的规定中恰会漏掉银行§7；信用社§31双向可达 | 固定快照只比较指引，§27所在26至36为废止索引；不以失效编号登记新原文，不推定条号自动替换
theorem missing (s : Source) :
    (back s ∧ ¬outgoing s) ↔ s = .bank7 := by
  cases s <;> simp [back,outgoing]
--@ 29709 37887 38105 | 已按编号、金额、付款日充分识别并及时提供所求副本，单向模型放过而双向模型拒绝的唯一分支为银行且免费件数小于25 | 受涵盖账户，至少25件、同年首批请求，核对正反两面合格副本，仅检最低免费数，另行便利不在内
theorem missFee (s : Source) (free : Nat) :
    ((outgoing s → copies s free) ∧ ¬copies s free) ↔ s = .bank7 ∧ free < 25 := by
  cases s <;> simp [copies,back,outgoing] <;> omega
--@ 29709 37887 38105 | 银行及时交齐25张双面清晰副本但仅24张免费，能区分两种引文追踪，信用社做同样处理时单向检索也会发现 | 假设银行与信用社分别有符合条件的请求，未判断收费救济
theorem twentyFour : (outgoing .bank7 → copies .bank7 24) ∧
    ¬ copies .bank7 24 ∧ ¬(outgoing .union31 → copies .union31 24) := by
  simp [outgoing,copies,back]
--@ 37887 38105 | 两年各有足额请求，合并免费总数达50仍可能至少一年低于25；恰好50时两年均满足须各25 | 银行或信用社分别核算，非盲人额外安排，未声称25是上限
theorem years (a b : Nat) (h : a + b = 50) :
    ((25 ≤ a ∧ 25 ≤ b) ↔ a = b) ∧ ((a < 25 ∨ b < 25) ↔ a ≠ b) := by omega

def shifted (cut close minute : Nat) := cut < minute ∨ close < minute
--@ 29664 29675 29681 | 截止时刻相同且合法，仅银行营业终了条款另使递延成为可能的区间是关门后至截止时刻（含） | 两章适用时按第4章优先，仅比较明文选项，时刻为当日分钟，非推定必须递延
theorem override (cut close now : Nat) (ok : 840 ≤ cut) :
    (shifted cut close now ∧ ¬ (840 ≤ cut ∧ cut < now)) ↔
      close < now ∧ now ≤ cut := by unfold shifted; omega
--@ 29677 29680 29681 29683 | 电子提示跨越分行截止时刻时，误用发出时间恰在发出不晚于截止而收件在截止之后时漏掉顺延选项 | 同一分行同一营业日，未提前关门，约定有效电子提示，分行单算
theorem transmitted (sent received cut close : Nat) (h : cut ≤ close) :
    (shifted cut close received ∧ ¬shifted cut close sent) ↔
      sent ≤ cut ∧ cut < received := by unfold shifted; omega
def midnight (receipt start : Nat) := max receipt start + 1
--@ 29677 29681 29686 | 银行选择将收件顺延至下一营业日，仅当另一个起算点不晚于原收件日时，次营业日午夜界线也后移一天 | 连续营业日序数，另起算点固定，普通注意的及时安全路径，超时并非当然过失
theorem laterStart (day start : Nat) :
    midnight (day+1) start - midnight day start = 1 ↔ start ≤ day := by
  unfold midnight
  omega
--@ 29678 29679 | 假设首收且非柜台，即使受款银行也是首收行，payable at 与 payable through 仍可分别落入付款行和托收行 | 银行没有另行授权，through仅指定托收，at等同以该行为受票行；两类分开测试
theorem throughBank (first counter through : Prop) :
    let deposit := first ∧ ¬counter
    let drawee := ¬through
    let collect := through ∧ ¬drawee
    (deposit ∧ ¬collect ∧ drawee) ↔ first ∧ ¬counter ∧ ¬through := by dsimp; grind
--@ 29687 29688 29711 | 获清算规则授权但未获转让人授权时，直接发给非银行付款人的通路仅对非跟单项目开放 | 只看§4-204(b)明示路径，无其他指令、侵占或限制背书，不排除其他合法交单
theorem dispatch (doc rule transferor : Prop) :
    ((transferor ∨ (¬doc ∧ rule)) ∧ ¬transferor) ↔
      ¬transferor ∧ rule ∧ ¬doc := by grind
--@ 29682 29666 29667 | 不可控原因导致逾期时，仅证明原因消除后合理勤勉而未证明全程情势所需勤勉，两章迟延抗辩所列条件可分离 | 托收退票通知，两个勤勉事实独立输入，非裁断何者适用；无另行两日延长
theorem diligence (cause afterCare situational : Prop) :
    ((cause ∧ afterCare) ∧ ¬(cause ∧ situational)) ↔
      cause ∧ afterCare ∧ ¬situational := by grind
--@ 29682 29696 | 原第三营业日界线加至多两日，存在足以涵盖额外等待的延长当且仅当新等待止于第四或第五营业日 | 非银行付款的即期票，善意争取特定项目付款，无相反指令，假定采§4-109(a)且仅检延长期
theorem extend (waitDay : Nat) :
    (3 < waitDay ∧ ∃ k : Nat, k ≤ 2 ∧ waitDay ≤ 3+k) ↔
      waitDay = 4 ∨ waitDay = 5 := by
  constructor
  · rintro ⟨a,k,h⟩
    omega
  · intro h
    exact ⟨by omega,2,by omega⟩
--@ 29664 29696 | 即期书面提示发出后三个营业日内收到核验要求且次营业日合规截止晚于第三日，唯一可能是第三日获悉 | 非银行地点、当日知悉，核验要求阻止直接走无回应分支，日末截止
theorem request (day : Nat) : (day ≤ 3 ∧ 3 < day + 1) ↔ day = 3 := by omega
--@ 29657 29658 | 从支票日期算已过三十日但从背书算仍及时的交存区间长度等于背书滞后天数（滞后不超三十日） | 无更早提示或交存，出票人仍须有付款行停付与损失及权利让与，非自动免责
theorem twoDates (lag : Nat) (h : lag ≤ 30) :
    lag + 30 - max 30 lag = lag := by omega
--@ 29657 29658 29691 | 无追索声明可排除背书人义务但不能排除有对价托收转让义务，也不能令支票出票人按同一声明免责 | 分别审查三个资格，未承兑支票已拒付，受让人为善意且有权执行，未有其他免责
theorem noRecourse (disclaims consideration check : Prop) :
    let indorser := ¬disclaims
    let drawer := ¬disclaims ∨ check
    (¬indorser ∧ drawer ∧ consideration) ↔
      disclaims ∧ consideration ∧ check := by dsimp; grind
--@ 29666 29667 29658 | 放弃提示连带放弃拒付通知，单纯提示获免而未放弃不能当然救济通知欠缺 | 拒付既定，无明示通知豁免或迟延抗辩，比较两条义务是否因缺通知解除
theorem waiver (excused waived notice : Prop) :
    ((excused ∨ waived) ∧ ¬(notice ∨ waived)) ↔ excused ∧ ¬waived ∧ ¬notice := by grind

def accountable (deposit retained unsettled late defense : Prop) :=
  ((¬deposit ∧ retained ∧ unsettled) ∨ late) ∧ ¬defense
--@ 29678 29702 29692 | 首收兼付款的身份会改变承担票额责任的条件，恰为跨收件日午夜持有未结算、未越下一界线且无抗辩 | 非跟单即期，late为未及时支付退回或通知，抗辩含提示担保违反与欺诈，依设定其他事实不变比较
theorem dual (held unsettled late defense : Prop) :
    (accountable False held unsettled late defense ∧
     ¬accountable True held unsettled late defense) ↔
      held ∧ unsettled ∧ ¬late ∧ ¬defense := by unfold accountable; grind
--@ 29665 29701 29702 | 及时退票与逾期承担票额责任均可能构成拒付；未及时退票且未迟于最终界线时仍有第一午夜路径 | 适式非柜台提示、非跟单未承兑支票、无及时通知，非首收行且无抗辩
theorem dishonor (returned held unpaid late : Prop) (h : ¬late) :
    ((returned ∨ accountable False held unpaid late False) ∧ ¬returned) ↔
      held ∧ unpaid ∧ ¬returned := by unfold accountable; grind
--@ 29701 29699 | 票据仍可退回时只寄书面通知，无法满足票据不可退条件，若无其他撤销路径到期则临时结算转最终 | 收件当日午夜前临时结算，非柜台、非跟单即期，通知及时，排除另约及其他最终支付方式
theorem writtenOnly (available returned : Prop) :
    (¬(returned ∨ (True ∧ ¬available)) ∧ ¬returned) ↔ available ∧ ¬returned := by grind
--@ 29697 29699 | 用银行本票结算，及时转送和未及时转送两种最终结算时点不同，落差区间恰在截止时点至本票最终付款之前 | 本票最终付款晚于收款人午夜界线，按§4-213(c)；与实际清算时刻分开
theorem cashier (deadline paid now : Nat) (h : deadline < paid) :
    ((deadline ≤ now ∧ ¬paid ≤ now) ∨ (paid ≤ now ∧ ¬deadline ≤ now)) ↔
     deadline ≤ now ∧ now < paid := by omega
--@ 29685 29698 29699 | 已支取且迟延通知，仍可追扣并承担迟延损失的路径依赖未获最终结算；贷记已支取并不使之最终 | 托收行，已临时贷记、因退票未最终收款，通知超过所有合理期限，有因果损失；不净额抵销
theorem chargeback (drawn late finalReceipt : Prop) :
    (drawn ∧ ¬finalReceipt ∧ late ∧ ¬(¬drawn ∧ ¬finalReceipt)) ↔
      drawn ∧ late ∧ ¬finalReceipt := by grind
--@ 29699 29700 | 停业时已从下游最终收款的托收行对客户负入账责任，尚未向客户最终结算则另有优先债权 | 实际收款与自动到期转最终分别输入，停业不阻止自动生效，客户即所有人
theorem insolvency (received auto customerSettled : Prop) :
    ((received ∨ auto) ∧ ¬customerSettled ∧ ¬(received ∧ ¬customerSettled)) ↔
      auto ∧ ¬received ∧ ¬customerSettled := by grind
--@ 29699 29681 | 同行已最终付款票据与现金在同一选择顺延下有一个营业日的默认可取日差 | 双重身份、最终付款已满足，无其他可用期法或抵债，按开门时点，非现实可用日建议
theorem availability (day n : Nat) :
    (day+1 ≤ n ∧ ¬day+2 ≤ n) ↔ n = day+1 := by omega

--@ 29689 29690 29685 | 客户未背书仍可能使首收行取得持票身份并以约定识别办法再转让，但仅限银行背书仍限制非银行继受 | 客户交付时持票，未退回，未由银行特背给非银行；只检持票与识别，不判所有权
theorem unendorsed (holder method identifies bankOnly nextBank : Prop) :
    ((holder ∧ method ∧ identifies) ∧ ¬(¬bankOnly ∨ nextBank)) ↔
      holder ∧ method ∧ identifies ∧ bankOnly ∧ ¬nextBank := by grind
--@ 29694 29695 29633 | 可依法支取的贷记即使未支取也计担保及给付价值，若仅有担保且抗辩成立，正确计入全部贷记相比只计已支取数能提高模型上界的条件 | 票额至少为贷记，其他善意持票条件满足，不另有预支，未最终收款，未清债务非负
theorem secured (credit debt drawn : Nat) (h : drawn ≤ credit) :
    (min credit debt > min drawn debt) ↔ drawn < credit ∧ drawn < debt := by omega
--@ 29694 | 两笔贷记按先贷先用，第二笔被用而未用完的区间等价于提取超过第一笔且小于合计 | 同时交存按先后贷记，部分支取，不把归算误当第一件担保已解除
theorem fifo (first second taken : Nat) :
    (0 < taken-first ∧ taken-first < second) ↔ first < taken ∧ taken < first+second := by omega
--@ 29676 29691 | 普通注意损害额扣除本不可实现额，另有恶意时近因损害使之超过票面上限加费用利息的条件 | 将§4-103(e)与转让保证责任上界作比较，两条并非同一请求，未相加
theorem fault (face unrecoverable extra costs : Nat) (h : unrecoverable ≤ face) :
    face - unrecoverable + extra > face + costs ↔ extra > unrecoverable + costs := by omega
--@ 29691 29692 | 未授权出票签名客观存在而担保人不知时，转让保证与提示保证的签名条件不同 | 善意受让或付款，未承兑汇票，其他保证均满足，签名真实权利以外不评价
theorem signature (unauthorized known : Prop) (sound : known → unauthorized) :
    (¬known ↔ ¬unauthorized) ↔ (unauthorized → known) := by grind
--@ 29691 29692 29684 | 担保人身份晚于知悉违约时，依双知悉起算的通知仍可能在独立三年起诉期之后才届满，精确条件为身份日加三十天超过三周年日 | 知悉违约为零，三周年输入日序不作固定天数换算；迟报仅按延误损失免责，通知不是起诉
theorem warrantyClock (identity anniversary : Nat) :
    (∃ n, identity ≤ n ∧ n ≤ identity+30 ∧ anniversary < n) ↔
      anniversary < identity+30 := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨identity+30,by omega⟩
--@ 29691 29692 | 只从知悉违约起算三十日会误扣担保责任，须同时有迟延所致损失、错过前一界线且未错过双知悉界线 | 违约日这里指应知日，担保人应知身份日较晚，损失为反事实输入且不超可赔额
theorem noticeLoss (identity report loss : Nat) (h : identity ≤ report) :
    ((if report > 30 then loss else 0) > (if report > identity+30 then loss else 0)) ↔
      30 < report ∧ report ≤ identity+30 ∧ 0 < loss ∧ identity ≤ report := by
  split <;> split <;> omega
--@ 29692 29709 | 对同一变造，若§4-406(f)失权则担保追偿也被阻断；不失权时从付款额扣可向出票人收回额，仍可能剩费用利息 | 设其他追偿条件与期限满足，仅讨论相关变造，未纳普通注意分摊与特别法
theorem barred (paid recover costs : Nat) (h : recover ≤ paid) (bar : Bool) :
    (0 < (if bar then 0 else paid-recover+costs)) ↔
      bar = false ∧ (recover < paid ∨ costs > 0) := by cases bar <;> simp <;> omega
--@ 29691 29693 | 若编码损失超过票额且两类费用利息相同，编码担保的损失加费用公式会超过转让担保上限 | 仅对照不同诉由，损失不含另列费用，不判双重给付
theorem encoding (face loss costs : Nat) :
    (loss + costs > face + costs ↔ face < loss) := by omega
--@ 29683 29693 | 客户既编码又依电子提示约定保管时，首收行同时负两项保证；仅有电子提示协议不推出其负保管保证 | 只看客户行为触发的附加保证，非自营编码，保管指实际承诺
theorem storage (encode agreement retain : Prop) :
    (encode ∧ agreement ∧ ¬(encode ∧ agreement ∧ retain)) ↔
      encode ∧ agreement ∧ ¬retain := by grind
--@ 29698 37886 | 家庭账户收款人存入他人签发的支票因余额不足退票，追扣本金并不自动允许附加超过直接成本的处理费 | 无最终结算，假定允许追扣；收费只测金额，合理性与年度核定另给，整笔本金
theorem chargeLimit (principal fee direct : Nat) :
    (principal+fee > principal+direct ∧ principal ≤ principal+direct) ↔ fee > direct := by omega

def firstEvent (cert cash settle liable cutoff : Nat) :=
  min (min cert cash) (min settle (min liable cutoff))
--@ 29703 29706 29704 | 合理反应时间计入后才错过最早阻断事件的收件区间可由五个界线统一决定，止付与远期通知共用 | 以严格在事件前完成为及时，同刻未定，不把未提前直接当成§303所说之后；五个时间均存在
theorem reaction (cert cash settle liable cut receive delay : Nat) :
    let e := firstEvent cert cash settle liable cut
    (receive < e ∧ ¬ receive+delay < e) ↔
      (receive < cert ∧ receive < cash ∧ receive < settle ∧ receive < liable ∧ receive < cut) ∧
      e-receive ≤ delay := by unfold firstEvent; dsimp; omega
--@ 29703 29681 | 下个营业日止付界线可合法设在下午二点之前，而二点是收件截止设定下限，存在这种选点的精确条件 | 当日开门时间起至少一小时，不晚于关门，分钟为单位
theorem distinctCutoff (op close : Nat) :
    (∃ n, op+60 ≤ n ∧ n ≤ close ∧ n < 840) ↔ op < 780 ∧ op+60 ≤ close := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨op+60,by omega⟩
--@ 29704 29706 | 口头远期通知在第十四日内书面确认与十五日确认产生差异的区间，同样适用于止付 | 取未续期且原通知有效的场景，六个月截止输入，按期内含端点，未裁断迟确认是否形成新通知
theorem oral (day six : Nat) (h : 14 ≤ six) :
    (day ≤ six ∧ ¬(day ≤ min 14 six)) ↔ 14 < day ∧ day ≤ six := by omega
--@ 29704 29705 | 一张授权且合约相符的票据既能由银行选择透支付款也能拒付，而未签未受益的客户另有免责 | 余额不足、无约定必须垫款；代签有效授权外给，未判其他人责任
theorem overdraft (authorized conforms short promised signed benefit : Prop) :
    let payable := authorized ∧ conforms
    let wrongful := payable ∧ ¬(short ∧ ¬promised)
    (payable ∧ ¬wrongful ∧ ¬(signed ∨ benefit)) ↔
      authorized ∧ conforms ∧ short ∧ ¬promised ∧ ¬signed ∧ ¬benefit := by dsimp; grind
--@ 29703 29705 | 两张各自都够付的支票，银行选择先后会改变哪张可因不足拒付，当且仅当合计超过余额 | 均适付，无其他优先事件、无垫付协议，依序扣账即时复核余额
theorem order (balance x y : Nat) (a : x ≤ balance) (b : y ≤ balance) :
    (balance-x < y ∧ balance-y < x) ↔ balance < x+y := by omega
--@ 29704 29705 29706 | 违规提前支付或违反止付后，原能覆盖后票的余额不足所需首票金额下界 | 后票适付，先付款不超过余额，无中途其他变动，实际损失及因果另证
theorem laterDishonor (balance first second : Nat) (h : first ≤ balance) :
    (second ≤ balance ∧ balance-first < second) ↔
      second ≤ balance ∧ balance-second+1 ≤ first := by omega
--@ 29705 | 付款行最初认定不足后若主动复查，新增存款使拒付依据消失的最小值 | 仅适付、无必须垫款约定、复查时存款已可用，无其他拒付事由
theorem recheck (initial amount added : Nat) (short : initial < amount) :
    (¬(initial+added < amount)) ↔ amount-initial ≤ added := by omega
--@ 29706 29707 | 签票同日书面止付六个月后，非保付支票陈旧规则与单次止付到期同时发生，但有效续期能重新分开 | 提示日在第二个六个月以内，按连续区间届满续期模型，相同月界，假定有效书面续期；无义务支付不等于禁止
theorem renewal (first second : Nat) (renewed : Prop) (h : first < second) :
    (∃ day, day > first ∧ (day ≤ first ∨ (renewed ∧ day ≤ second))) ↔ renewed := by
  constructor
  · rintro ⟨day,k⟩
    grind
  · intro r
    exact ⟨first+1,by omega,Or.inr ⟨r,by omega⟩⟩
--@ 29708 29706 | 声称账户利益者不必属于通常授权签字人就可排除死后十日特别付款路径 | 假定银行已知死亡且可反应，支票在死亡日或以前签发，止付及时，独立权限另核
theorem death (day : Nat) (interest authorized : Prop) :
    (day ≤ 10 ∧ ¬(day ≤ 10 ∧ ¬interest) ∧ ¬authorized) ↔
      day ≤ 10 ∧ interest ∧ ¬authorized := by grind
--@ 29709 | 同一行为人再次变造，合理审阅期后且在银行收到报告前存在整日付款窗口的充要条件 | 银行已证明客户失责、善意支付，审阅期不超过30天，不含一年绝对界线
theorem repeatWindow (review report : Nat) (ok : review ≤ 30) :
    (∃ day, review < day ∧ day < report) ↔ review+2 ≤ report ∧ review ≤ 30 := by
  constructor
  · rintro ⟨day,h⟩
    omega
  · intro h
    exact ⟨review+1,by omega⟩
--@ 29709 29692 | 一年内未发现并报告与30日同人再犯规则相互独立，付款行欠缺善意在此模型中仅阻断(d)路径，不能仅依(e)否定(f)明文 | 按两项文字分列测试，非裁定恶意可否另诉；未触发特别保护，针对变造
theorem annual (repeatFacts goodFaith timely : Prop) :
    ((¬timely ∨ (repeatFacts ∧ goodFaith)) ∧ ¬goodFaith) ↔
      ¬timely ∧ ¬goodFaith := by grind
--@ 29710 29706 | 违反止付后主张代位，防止银行损失的必要限度能低于原权利金额，已有回收须计入缺口 | 假定有避免不当得利之必要，止付损失另证，净损失界限非自动受偿
theorem subrogate (rights paid recovered : Nat) (h : recovered ≤ paid) :
    (min rights (paid-recovered) < rights) ↔ paid < rights+recovered := by omega
--@ 29711 29712 29713 | 到货提示因未到货遭拒需通知转让人，但不触发以拒付为前提的查因程序 | 拒绝仅因未到货，未有新指示或到货消息，区分事实告知与正式拒付
theorem arrival (refused noGoods instructions learned : Prop) :
    (refused ∧ ¬(refused ∧ ¬noGoods) ∧ ¬(instructions ∨ learned)) ↔
      refused ∧ noGoods ∧ ¬instructions ∧ ¬learned := by grind
--@ 29713 | 跟单汇票见票后超过三日付款，承兑即交单，与恰好三日付款需待支付的分界 | 已承兑未付款，无另指令及第五章例外
theorem documents (days : Nat) :
    (3 < days+1 ∧ ¬3 < days) ↔ days = 3 := by omega
--@ 29712 29713 29714 | 即使及早请示且合理期内未获答复，仅因未到货拒绝仍不足以启动拒付后货物处置及费用留置路径 | 比较真实拒付与未到货，假设合理处置、合理开支；不否定其他授权
theorem goods (refusal arrivalOnly requested silent expenses : Prop) :
    ((refusal ∧ requested ∧ silent ∧ expenses) ∧
     ¬(refusal ∧ ¬arrivalOnly ∧ requested ∧ silent ∧ expenses)) ↔
     refusal ∧ arrivalOnly ∧ requested ∧ silent ∧ expenses := by grind

end MA.Bank40
#print axioms MA.Bank40.missing
#print axioms MA.Bank40.missFee
#print axioms MA.Bank40.twentyFour
#print axioms MA.Bank40.years
#print axioms MA.Bank40.override
#print axioms MA.Bank40.transmitted
#print axioms MA.Bank40.laterStart
#print axioms MA.Bank40.throughBank
#print axioms MA.Bank40.dispatch
#print axioms MA.Bank40.diligence
#print axioms MA.Bank40.extend
#print axioms MA.Bank40.request
#print axioms MA.Bank40.twoDates
#print axioms MA.Bank40.noRecourse
#print axioms MA.Bank40.waiver
#print axioms MA.Bank40.dual
#print axioms MA.Bank40.dishonor
#print axioms MA.Bank40.writtenOnly
#print axioms MA.Bank40.cashier
#print axioms MA.Bank40.chargeback
#print axioms MA.Bank40.insolvency
#print axioms MA.Bank40.availability
#print axioms MA.Bank40.unendorsed
#print axioms MA.Bank40.secured
#print axioms MA.Bank40.fifo
#print axioms MA.Bank40.fault
#print axioms MA.Bank40.signature
#print axioms MA.Bank40.warrantyClock
#print axioms MA.Bank40.noticeLoss
#print axioms MA.Bank40.barred
#print axioms MA.Bank40.encoding
#print axioms MA.Bank40.storage
#print axioms MA.Bank40.chargeLimit
#print axioms MA.Bank40.reaction
#print axioms MA.Bank40.distinctCutoff
#print axioms MA.Bank40.oral
#print axioms MA.Bank40.overdraft
#print axioms MA.Bank40.order
#print axioms MA.Bank40.laterDishonor
#print axioms MA.Bank40.recheck
#print axioms MA.Bank40.renewal
#print axioms MA.Bank40.death
#print axioms MA.Bank40.repeatWindow
#print axioms MA.Bank40.annual
#print axioms MA.Bank40.subrogate
#print axioms MA.Bank40.arrival
#print axioms MA.Bank40.documents
#print axioms MA.Bank40.goods
