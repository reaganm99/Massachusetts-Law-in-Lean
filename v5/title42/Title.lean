import Std
namespace MA.Title42
/-- Time in whole anniversaries from the issue date, with no tolling.
    The stated issue date, if any, takes priority. -/
def actionEnd (expiry breach : Nat) := max (expiry+1) (breach+1)
--@ 29758 29767 | 写明永久与未定期限两种信用证，起诉最后周年日相差四年的充要条件是违约至迟在第一周年 | 无其他期限规定，违约为同一周年整数输入，非假定到期后一定可违约；不从发现起算
theorem fourYears (breach : Nat) :
    actionEnd 5 breach - actionEnd 1 breach = 4 ↔ breach ≤ 1 := by
  unfold actionEnd
  omega
--@ 29755 29758 29767 29768 | 永久表述不能经冲突惯例排除五年到期，违约至迟第五周年，则起诉上界第六周年 | 第五章适用，仅约定变更有效期而未另改诉限，年份为周年，非一律六年时效
theorem perpetual (breach : Nat) :
    actionEnd 5 breach = 6 ↔ breach ≤ 5 := by unfold actionEnd; omega
--@ 29758 29767 | 错用实际发送日代替较早的标明日期会推迟未定期限信用证的起诉上界，精确条件是违约早于错算到期且发送有滞后 | 以标明签发日为零，完整周年作对照，发送才发生效力
theorem issuance (lag breach : Nat) :
    actionEnd (lag+1) breach > actionEnd 1 breach ↔ lag > 0 ∧ breach < lag+1 := by
  unfold actionEnd
  omega
--@ 29756 29757 29758 | 无对价但记录按约认证的已发修改，不能仅因有形式而影响未同意的相对人 | 不可撤销且无单方修改权，假设无签名或惯例认证替代，比较形式与个别生效
theorem amendment (record agreed consent : Prop) :
    ((record ∧ agreed) ∧ ¬(record ∧ agreed ∧ consent)) ↔
      record ∧ agreed ∧ ¬consent := by grind
--@ 29754 29759 29760 | 非保兑通知人误传条款时，若按实际签发内容严格相符而按误传内容不符，开证人仍须按实际内容审单，不能改由通知人承担兑付 | 无欺诈、失效或其他例外；通知人准确转告义务与兑付义务分开
theorem advice (issued advised confirmer : Prop) :
    (issued ∧ ¬advised ∧ ¬(confirmer ∧ issued)) ↔
      issued ∧ ¬advised ∧ ¬confirmer := by grind
--@ 29754 29760 29808 | 假设单据媒介获准且可审查，把未成就的非单据条件误作额外要求会排除原本相符的交单 | 货权单据用于信用证依第五章审查，其余均相符，外给非口头媒介、可审查及获准事实
theorem oral (medium examinable permitted condition : Prop) :
    let strict := medium ∧ examinable ∧ permitted
    (strict ∧ ¬(strict ∧ condition)) ↔ medium ∧ examinable ∧ permitted ∧ ¬condition := by
  dsimp
  grind
--@ 29755 29760 29762 | 基础合同违背而单据相符时，独立兑付义务与兑付后对申请人承担的提款不违约保证可以同时出现 | 申请人与受益人间协议，已兑付，不含§5-109的欺诈，保证违反另行救济
theorem independence (strict underlyingComplied honored : Prop) :
    ((strict ∧ ¬(strict ∧ underlyingComplied)) ∧ (honored ∧ ¬underlyingComplied)) ↔
      strict ∧ honored ∧ ¬underlyingComplied := by grind
def preserved (day reasonable : Nat) (listed exceptional : Prop) :=
  exceptional ∨ (day ≤ min 7 reasonable ∧ listed)
--@ 29760 29761 | 普通不符点未能保留而法定欺诈、伪造或提示前届期仍能提出的条件，包含七个营业日内但已不合理的迟延 | 日期从收件日零起，合理期限外给，保留抗辩不代表可拒绝受保护请求人
theorem discrepancy (day r : Nat) (listed : Prop) :
    (preserved day r listed True ∧ ¬preserved day r listed False) ↔
      day > 7 ∨ day > r ∨ ¬listed := by unfold preserved; grind
--@ 29754 29760 | 迟于七个营业日才完成付款时，在限期内承兑或承担延期义务能否补足中间行动，取决于约定完成日是否确实超过七日 | 假设严格相符且开证另定完成期限，合理期为七个营业日，无其他违约；排除到期正常付款
theorem deferred (due accepted : Nat) :
    (due > 7 ∧ accepted ≤ 7 ∧ accepted < due) ↔
      due ≥ 8 ∧ accepted ≤ 7 := by omega
def protectedParty (honoredConfirmer dueHolder qualifyingAssignment nominatedValue : Prop) :=
  honoredConfirmer ∨ dueHolder ∨ qualifyingAssignment ∨ nominatedValue
--@ 29759 29760 29761 | 伪造文件抗辩不因漏列而失权，仍可与受保护请求人的强制兑付同时成立，并排除同项禁令门槛 | 表面严格相符，变量各含善意、时间等全套资格，受保护身份仅由已善意兑付的保兑行提供
theorem forgery (day r : Nat) (conf : Prop) (h : conf) :
    preserved day r False True ∧ protectedParty conf False False False ∧
    ¬(¬protectedParty conf False False False ∧ day ≤ 7) := by
  unfold preserved protectedParty
  grind
--@ 29765 29761 29760 | 无冒名继受人核验义务并不消灭伪造评价；受保护请求人存在时，须兑付而受益人必需签名被伪造使一般履行免责例外触发 | 假设冒名者非原受益人及真继受人，表面相符，未判返还或实际损害
theorem falseSuccessor (impostor required protectedClaim : Prop) :
    ((impostor ∧ protectedClaim) ∧ ¬(protectedClaim ∧ ¬(required ∧ impostor))) ↔
      impostor ∧ protectedClaim ∧ required := by grind
--@ 29763 | 错误拒付损害中，附带损害可被实际避免的金额完全抵销的分界是避免额至少等于附带额 | 金钱给付、无约定损害额，避免额已证明，不计后果性损害、费用与利息
theorem avoided (face incident saved : Nat) :
    face+incident-saved ≤ face ↔ incident ≤ saved := by omega
--@ 29764 29765 29766 | 禁止普通提款权转让与允许预先让与收益不矛盾，且披露的法定继受人另有承认路径 | 已符合继受程序与偿付保护，收益仍附条件且未获开证人同意，不认定收益受让人有提款权
theorem assignment (transferable successor proceeds consent : Prop) :
    (¬transferable ∧ (transferable ∨ successor) ∧ proceeds ∧ ¬(consent ∧ proceeds)) ↔
      ¬transferable ∧ successor ∧ proceeds ∧ ¬consent := by grind
--@ 29755 29766 29768 | 受让人持有并出示信用证且兑付要求出示时，不可不合理拒绝同意，冲突惯例不能据此直接当成已同意 | 第五章适用，§5-114(d)不可变更，尚无实际同意，未裁断拒绝理由是否合理
theorem consentGap (possess showLC required consent : Prop) :
    ((possess ∧ showLC ∧ required) ∧ ¬(possess ∧ showLC ∧ consent)) ↔
      possess ∧ showLC ∧ required ∧ ¬consent := by grind
--@ 29755 29769 29770 | 开证人已付款而申请人只部分偿还的区间中，单据担保仍有余额，不能把申请人预先承诺当作付款前代位权 | 开证人实际支付，未另有回收，单据内价值充分；只核付款时间和担保余额
theorem unrecovered (payment now value repaid : Nat) :
    (payment ≤ now ∧ value-repaid > 0) ↔ now ≥ payment ∧ repaid < value := by omega
--@ 29770 29808 | 电子交单与有形货权单据都可满足信用证，后者却不在普通有形材料自动完善担保的类别内 | 开证人已给付未获偿，非有形媒介与实体货权单据对照，不排除第九章其他完善方式
theorem media (electronic title debtorHas : Prop) (h : title) :
    ((electronic ∨ (¬electronic ∧ ¬title ∧ ¬debtorHas)) ↔ electronic) := by grind

/-- Clock for a non-merchant warehouse sale. Days are integers, with first
    advertisement strictly after the demand period. Model weekly insertion
    exactly seven days apart as a feasible subcase of consecutive weeks. -/
def newspaper (received due first second sale : Nat) :=
  received+10 ≤ due ∧ due < first ∧ second = first+7 ∧ first+15 ≤ sale
def posting (received due posted sale sites : Nat) :=
  received+10 ≤ due ∧ due < posted ∧ posted+10 ≤ sale ∧ 6 ≤ sites
--@ 29786 | 非商事寄存报纸拍卖，在两次相隔七日的安排下存在合规日期当且仅当出售至少在收通知后第二十六日 | 按整日、付款到期次日才刊登，排除危险或贬损快捷路径，其他通知与地点要求均满足
theorem paper (received sale : Nat) :
    (∃ d f s, newspaper received d f s sale) ↔ received+26 ≤ sale := by
  unfold newspaper
  constructor
  · rintro ⟨d,f,s,k⟩
    omega
  · intro h
    exact ⟨received+10,received+11,received+18,by omega⟩
--@ 29786 | 无普发报纸时张贴替代的最早整日为收到通知后第二十一日，且须至少六处 | 沿用付款期限届满后才张贴的读法，均为附近显眼位置，非认定必须选择该日期
theorem posts (received sale sites : Nat) :
    (∃ d f, posting received d f sale sites) ↔ received+21 ≤ sale ∧ 6 ≤ sites := by
  unfold posting
  constructor
  · rintro ⟨d,f,h⟩
    omega
  · intro h
    exact ⟨received+10,received+11,by omega⟩
--@ 29782 29786 | 普通无固定期仓储若先留足三十日再另发拍卖通知，最短分段报纸时程为第五十六日 | 第二次通知在移出期限届满当日稍后收到，整日序数，分段不是唯一解释，未处理提前并行通知
theorem sequence (sale : Nat) :
    (∃ r d f s, 30 ≤ r ∧ newspaper r d f s sale) ↔ 56 ≤ sale := by
  unfold newspaper
  constructor
  · rintro ⟨r,d,f,s,h⟩
    omega
  · intro h
    exact ⟨30,40,41,48,by omega⟩
--@ 29782 29786 | 善意相信货值将低于留置额的缩期分支，若移出截止后次日首次公告，比普通分段最早日至少早十九日 | 七日后公开销售，合理短期另给，仓储期未定，比较最短日而非认定可适用
theorem declining (short : Nat) (h : short < 30) :
    (56-(short+1+7) > 18) ∧ short+1+7 < 56 := by omega
--@ 29782 | 寄存时不知的危险物可免广告出售仍要合理通知；合理努力卖不掉才另有合法处置路径 | 已满足危险、合法处置与已知权利人通知前提，不与贬损分支混同
theorem hazard (unknown reasonable failed : Prop) :
    (unknown ∧ ¬(unknown ∧ reasonable ∧ failed)) ↔
      unknown ∧ (¬reasonable ∨ ¬failed) := by grind
--@ 29786 29794 | 仓库与承运人均不得在变卖前足额清偿后继续变卖，仅付留置额不含合理执行费用会差多少 | 变卖前已主张权利，实付不少于本金，合理费用外给
theorem redemption (paid lien fee : Nat) (h : lien ≤ paid) :
    (paid < lien+fee ↔ paid-lien < fee) := by omega
--@ 29786 29794 29798 | 善意买方可排除原权利主张并不自动满足保管人合法执行留置的交付抗辩 | 留置对原主张人有效，手续不合规，限定该项交付抗辩，损害另计
theorem saleDefect (valid good complied : Prop) :
    (valid ∧ good ∧ ¬(valid ∧ complied)) ↔ valid ∧ good ∧ ¬complied := by grind
--@ 29782 29786 29794 | 出售所得先清偿留置，余额与不足额不能同时为正，差额守恒 | 无其他分配或费用，余额依请求交付，不从差额推导债权
theorem surplus (price lien : Nat) :
    price+(lien-price)=lien+(price-lien) ∧
      ¬(0 < price-lien ∧ 0 < lien-price) := by omega

--@ 29786 29794 | 同为非商人货物，承运人可另选商业合理程序，仓库普通执行留置只能走特别拍卖程序 | 假定普通商业出售条件已核，未触发危险或贬损分支，两种程序分别输入
theorem carrierChoice (ordinary special merchant : Prop) :
    ((ordinary ∨ special) ∧ ¬(special ∨ (merchant ∧ ordinary))) ↔
      ordinary ∧ ¬special ∧ ¬merchant := by grind
--@ 29786 29794 | 数量超过表观必要量并非总能排除商业合理，通常市场方式、当时市价、交易商合理做法三者任一可阻断数量否定 | 仅一般路径，包括商人营业中寄存，未推定缺乏安全港就当然无效
theorem excess (amount need : Nat) (usual price dealers : Prop) :
    (amount > need ∧ ¬(amount > need ∧ ¬(usual ∨ price ∨ dealers))) ↔
      amount > need ∧ (usual ∨ price ∨ dealers) := by grind
--@ 29780 29795 | 仓库和承运人的限额均不能保护自行侵占，普通运输限额另要求依价值定价及给机会并告知 | 比较两类已约定有效限额的额外障碍，不从一方条件推定另一方免责
theorem limit (converted variableRate opportunity advised : Prop) :
    (¬converted ∧ ¬(¬converted ∧ variableRate ∧ opportunity ∧ advised)) ↔
      ¬converted ∧ (¬variableRate ∨ ¬opportunity ∨ ¬advised) := by grind
--@ 29773 29777 29778 29796 | 法定保函或许可仓储下，货主虽非仓库仍可被视为签发仓单，格式违法不当然免除签发义务，漏列自有属性仍可另生损害 | 其他定义满足，因遗漏受损另证；未判处罚
theorem owner (bond license owner disclosure harm : Prop) :
    ((bond ∨ license) ∧ owner ∧ ¬disclosure ∧ harm ∧ ¬bond) ↔
      license ∧ ¬bond ∧ owner ∧ ¬disclosure ∧ harm := by grind
--@ 29774 29778 | 现场仓储非流通仓单声明现场安排可替代费率；若本为指示交付，醒目不可流通记载决定这一替代路径 | 发行时记载，确为现场仓储，未列费率，只测第5项
theorem field (order legend statement : Prop) (h : order) :
    (¬(order ∧ ¬legend) ∧ statement) ↔ legend ∧ statement := by grind
--@ 29778 29785 | 可流通仓单未列费用，纵然一般留置涵盖其他货物欠费，对正当流转受让人的上限仍限本批出单后合理仓储费 | 主债对照计入本批合理费用，另批有交叉约定，均未清偿；不免除漏列责任
theorem lienCap (storage other earlier : Nat) :
    (storage+other+earlier > storage) ↔ other > 0 ∨ earlier > 0 := by omega
--@ 29785 29793 29798 | 拒绝交货曾有正当理由与从无正当理由的两案，留置权是否丧失仅在没有另行自愿交付时可由拒绝理由区分 | 原均有有效留置，一次拒绝另可有其后自愿交付，不认定所有未付款拒绝均正当
theorem retention (delivered justified : Prop) :
    ((delivered ∨ ¬justified) ∧ ¬delivered) ↔ ¬delivered ∧ ¬justified := by grind
--@ 29779 29787 | 真实但不醒目的未知说明，在仓单和提单的不实描述抗辩文字间可产生差别 | 对照7-203与7-301(a)，已符合信赖、损失与善意身份，未知说明真实且提单已表示，无其他知情，未适用装货特别条款
theorem contents (indicates truthful conspicuous known : Prop) :
    (indicates ∧ truthful ∧ ¬((indicates ∧ truthful ∧ conspicuous) ∨ known)) ↔
      indicates ∧ truthful ∧ ¬conspicuous ∧ ¬known := by grind
--@ 29787 | 托运人装散货且备足称重设施，书面要求触发核实数量；真实托运人装载说明仍可独立涉及装载不当 | 记录要求与签发人已知事实，区分重量和装载损害，不判断总体赔偿
theorem loading (bulk facilities request marking : Prop) (h : bulk) :
    ((bulk ∧ facilities ∧ request) ∧ marking) ↔
      facilities ∧ request ∧ marking := by grind
--@ 29788 | 全程单据签发人向实际履行人追偿的金额在有合理抗辩费用时严格高于对外应付，且费用差额可逆推 | 实际履行人占有时违约、无特别约定，抗辩费用已认合理，不把其他人过错移给该履行人
theorem recourse (external defense paid : Nat) (h : paid ≤ external) :
    external+defense-paid = external-paid+defense ∧
      (external+defense > external ↔ defense > 0) := by omega
--@ 29784 29792 | 未授权填空的可流通有形仓单可被特定买受人视为获准，提单按原文；两份数量会在填值与原值不等时分离 | 只比较选择适用仓单保护的情形，填空有约定缺省数而非伪造整份文件
theorem inserted (prior added : Nat) (qualifies : Bool) :
    ((if qualifies then added else prior) ≠ prior) ↔
      qualifies = true ∧ added ≠ prior := by cases qualifies <;> simp
--@ 29783 29797 | 可替代物混存因超发不足，后批正当流转持有人仍进入共有请求群；出现总量不足但原单足额的准确区间 | 严格分开普通重复单与超发例外，不给出具体分摊规则
theorem mass (available first extra : Nat) :
    (first ≤ available ∧ available < first+extra) ↔
      first ≤ available ∧ available-first < extra := by omega
--@ 29781 29801 29783 | 仓库还经营同种货物买卖时，普通经营买受人的已交付可替代物例外能阻却仅凭仓单正当流转对该买方主张 | 同种可混存物，不讨论仓库对持有人赔偿，无其他抗辩
theorem ordinary (due sells fungible delivered : Prop) :
    (due ∧ ¬(due ∧ ¬(sells ∧ fungible ∧ delivered))) ↔
      due ∧ sells ∧ fungible ∧ delivered := by grind
--@ 29775 29776 29791 29797 | 运输中换发有形替代提单，单有电子副本未交还控制不满足替代条件，已交还还须标明替代 | 已由有权控制在途货物的人提出，控制按可靠系统判断；普通重复单不另生货权
theorem switchMedium (control returned marked : Prop) :
    (control ∧ ¬(control ∧ returned ∧ marked)) ↔
      control ∧ (¬returned ∨ ¬marked) := by grind
--@ 29776 29800 29805 | 指示式电子单据已交付时无需背书，有形单据在必要背书补足前仍未流转，存在分离时点恰因背书后补 | 两案交付同时，非原始指定人受领、电子控制已移转，其他要件满足，时点整数
theorem indorse (delivery signature : Nat) :
    (∃ n : Nat, delivery ≤ n ∧ ¬(delivery ≤ n ∧ signature ≤ n)) ↔
      delivery < signature := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨delivery,by omega⟩
--@ 29790 29797 29798 | 成套有形可流通提单，先正当流转人有优先权而先提示另一份的人可先提货，二者交错的最早四个不同事件要跨三格 | 合法分套、各份均先流转后提示，后手善意，保管人按第四部分交付免责；权属与交付分开
theorem race (first last : Nat) :
    (∃ later earlierPresentation, first < later ∧ later < earlierPresentation ∧ earlierPresentation < last) ↔
      first+3 ≤ last := by
  constructor
  · rintro ⟨l,p,h⟩
    omega
  · intro h
    exact ⟨first+1,first+2,by omega⟩
def reroute (contrary arrived holds independent : Prop) :=
  (¬contrary ∧ (arrived ∨ holds)) ∨ independent
--@ 29789 29798 | 不可流通提单下托运人反对会改变收货人改道权限，恰在已到或持有控制且无独立处分权时 | 默认条款，另有相对托运人的处分权可越过该反对条件，未评其他变更
theorem instructions (arrived holds independent : Prop) :
    (reroute False arrived holds independent ∧ ¬reroute True arrived holds independent) ↔
      (arrived ∨ holds) ∧ ¬independent := by unfold reroute; grind
--@ 29789 29803 | 依托运人改道未向收货人交付，收货人对保管人的权利受阻与货权丧失可分离 | 不可流通提单，未交普通经营买受人或承租人时只说本款未触发货权消灭
theorem diverted (changed buyer tenant : Prop) :
    (changed ∧ ¬(changed ∧ (buyer ∨ tenant))) ↔ changed ∧ ¬buyer ∧ ¬tenant := by grind
--@ 29772 29799 | 代理人具表见签发权时，交付给无权收货者仍可能满足善意按单免责的列明条件 | 非真授权、代理人以被代理人名义签发，善意收货并按单交付，无其他责任裁定
theorem apparent (actual apparentAuthority good terms : Prop) (h : ¬actual) :
    ((actual ∨ apparentAuthority) ∧ good ∧ terms) ↔ apparentAuthority ∧ good ∧ terms := by grind
--@ 29785 29802 29798 | 在先权利人既未合格委托又未默许取得单据，则仓库留置对抗与单据对抗均受阻，且免一般交单要求 | 不含家庭用品特则，先存法律权益或完善担保，免交单不自动取得交货令
theorem prior (interest entrusted assent : Prop) :
    (interest ∧ ¬(entrusted ∨ assent)) ↔ interest ∧ ¬entrusted ∧ ¬assent := by grind
--@ 29801 29802 29772 | 未承兑交付令的签发人是命令方，保管人直接义务尚待接受，另有已正当流转仓单时该令货权受制 | 交付令已正当流转，仓单涉及同批货物，仅检§503(b)优先条件
theorem deliveryOrder (accepted receipt due : Prop) :
    let issuerMustProcure := due ∧ ¬accepted
    let rankedBehind := ¬accepted ∧ receipt
    (issuerMustProcure ∧ rankedBehind) ↔ due ∧ receipt ∧ ¬accepted := by dsimp; grind
--@ 29774 29800 29803 | 不可流通单据加背书不变流通性，受让人权利可被正常交易买受人排除的时间窗止于保管人收通知之前 | 买受人已收货或保管人已知其权利，同刻不算之前，限此项排除路径
theorem nonnegotiable (transfer notice : Nat) :
    (∃ n : Nat, transfer ≤ n ∧ n < notice) ↔ transfer < notice := by
  constructor
  · rintro ⟨n,h⟩
    omega
  · intro h
    exact ⟨transfer,by omega⟩
--@ 29804 29806 29807 29762 | 直接有偿转让的单据真实性保证不由单纯背书的前手违约担保取代，已知代收中介的交付保证范围较窄 | 非另约，比较第七章保证，信用证受益人已兑付时第五章保证另加；不把保管人违约归责背书人
theorem warranties (genuine good authorized : Prop) :
    (good ∧ authorized ∧ ¬(genuine ∧ good ∧ authorized)) ↔
      good ∧ authorized ∧ ¬genuine := by grind
--@ 29504 29599 29803 29798 | 卖方或出租人发现相对人无力清偿时不必达到整车规模，仅因到期未付而无此情形时小批货物被排除 | 两种合同分别适用，不可流通单据，通知及时且未交货或承认代持，违约限交货前到期
theorem stop (insolvent full unpaid : Prop) :
    ((insolvent ∨ full ∧ unpaid) ∧ ¬(full ∧ (insolvent ∨ unpaid))) ↔
      insolvent ∧ ¬full := by grind
--@ 29504 29599 29801 | 可流通单据已流转给买方是买卖条文明确列出的停止界点，租赁条文的对应清单未列同项 | 只比列明界点，未收货或承认代持，不能推出出租人一定可阻断正当流转人的权利
theorem endpoints (taken acknowledged negotiated : Prop) :
    ((taken ∨ acknowledged ∨ negotiated) ∧ ¬(taken ∨ acknowledged)) ↔
      negotiated ∧ ¬taken ∧ ¬acknowledged := by grind
--@ 29809 29798 | 遗失流通单据未获法院令时，善意交付有双倍担保仍可对受损者负一般责任，一单位之差改变排除侵占安全条款的准确条件 | 按交担保时货值，一年内通知、担保内容合规，不由不足反推侵占
theorem bond (goods posted : Nat) (h : 0 < goods) (injured good : Prop) :
    let safe := fun amount => good ∧ amount ≥ 2*goods
    (injured ∧ safe posted ∧ ¬safe (posted-1)) ↔
      injured ∧ good ∧ posted = 2*goods := by dsimp; grind
--@ 29809 | 流通与非流通单据在无担保时法院发令门槛的分离，发生于没有认定充分保护时 | 非流通支线法院可要求担保，流通支线的替代保护须由法院认定，不断言实际发令
theorem lost (posted adequate : Prop) :
    (¬posted ∧ ¬(posted ∨ adequate)) ↔ ¬posted ∧ ¬adequate := by grind
--@ 29810 29798 | 禁止流转令可排除司法留置的特定障碍，仍不替代为强制交付向法院或保管人交单 | 合法处分人原始交货且流通单据未结，不推定留置已成立
theorem attach (bailee court enjoined : Prop) :
    ((bailee ∨ enjoined) ∧ ¬(bailee ∨ court)) ↔
      enjoined ∧ ¬bailee ∧ ¬court := by grind
--@ 29811 29798 | 竞争请求人数从一增至二才触发核实或提存诉讼所需的合理时间抗辩 | 仍在合理期，权属或占有请求计人数，未判实体归属
theorem interpleader (n : Nat) :
    (n+1 > 1 ∧ ¬ n > 1) ↔ n = 1 := by omega

/-- Compare a joint notice (one notice meeting both sets of requirements)
    with the stricter sequence. Treat the end of removal as a separate event.
    Nothing here decides whether joint notice is legally sufficient. -/
def combined (due first second sale : Nat) :=
  newspaper 0 due first second sale ∧ 30 < sale
--@ 29782 29786 | 允许同日发出两套合规通知且到三十日后才出售，与移出期满后才通知拍卖相比，仅前者有排期的区间恰为第三十一日至五十五日 | 普通非商事、无固定期、收发同日，假定准许并行且可事先刊登，两广告差七日，不判断并行是否合法
theorem schedulesDiverge (sale : Nat) :
    ((∃ d f s, combined d f s sale) ∧
     ¬(∃ r d f s, 30 ≤ r ∧ newspaper r d f s sale)) ↔
      31 ≤ sale ∧ sale ≤ 55 := by
  rw [sequence]
  unfold combined newspaper
  constructor
  · rintro ⟨⟨d,f,s,h⟩,later⟩
    omega
  · rintro h
    exact ⟨⟨10,11,18,by omega⟩,by omega⟩
--@ 29782 29786 | 若可同步通知但不得在三十日移出期结束前或当天刊登，普通公开拍卖第三个可比下界为第四十六日 | 整日、假设届满次日最早首刊；只比两时限并行方式且付款时间仍足
theorem intermediate (sale : Nat) :
    (∃ d f s, combined d f s sale ∧ 30 < f) ↔ 46 ≤ sale := by
  unfold combined newspaper
  constructor
  · rintro ⟨d,f,s,h⟩
    omega
  · intro h
    exact ⟨10,31,38,by omega⟩
--@ 29782 29786 | 第四十五日拍卖可在期满前刊登模型通过，但不可能在禁止提前刊登模型通过 | 通知同时送达且均给足时间，广告传达与其他条件外给，属于解释敏感性测试
theorem sale45 :
    combined 10 29 36 45 ∧ ¬∃ d f s, combined d f s 45 ∧ 30 < f := by
  rw [intermediate]
  unfold combined newspaper
  decide
--@ 29790 29798 29799 | 第一份先正当流转但第二份先提示并获得善意交付时，单据优先人与保管人免责交付对象分离 | 国际惯例下合法成套，交单手续完整，流转与提示各自无同刻，时间顺序不等于主观善意
theorem twoHolders (a b timeA timeB : Nat) (aFirst : a < b)
    (validA : a < timeA) (validB : b < timeB) :
    (a < b ∧ timeB < timeA) ↔
      a+3 ≤ timeA ∧ b < timeB ∧ timeB < timeA ∧ a < timeA := by omega
--@ 29760 29761 29762 | 已作必要兑付不消灭受益人欺诈担保，因请求人具保护资格而无法满足禁令条件时，受益人担保责任仍可单独核查 | 表面相符、已兑付、实体欺诈已另行认定；请求人系受保护主体，禁令其他条件外给
theorem concurrent (facial fraud protectedDemand honored : Prop) :
    let must := facial ∧ fraud ∧ protectedDemand
    let warrantyIssue := honored ∧ fraud
    let possibleOrder := fraud ∧ ¬protectedDemand
    (must ∧ warrantyIssue ∧ ¬possibleOrder) ↔ facial ∧ fraud ∧ protectedDemand ∧ honored := by
  dsimp
  grind

end MA.Title42
#print axioms MA.Title42.fourYears
#print axioms MA.Title42.perpetual
#print axioms MA.Title42.issuance
#print axioms MA.Title42.amendment
#print axioms MA.Title42.advice
#print axioms MA.Title42.oral
#print axioms MA.Title42.independence
#print axioms MA.Title42.discrepancy
#print axioms MA.Title42.deferred
#print axioms MA.Title42.forgery
#print axioms MA.Title42.falseSuccessor
#print axioms MA.Title42.avoided
#print axioms MA.Title42.assignment
#print axioms MA.Title42.consentGap
#print axioms MA.Title42.unrecovered
#print axioms MA.Title42.media
#print axioms MA.Title42.paper
#print axioms MA.Title42.posts
#print axioms MA.Title42.sequence
#print axioms MA.Title42.declining
#print axioms MA.Title42.hazard
#print axioms MA.Title42.redemption
#print axioms MA.Title42.saleDefect
#print axioms MA.Title42.surplus
#print axioms MA.Title42.carrierChoice
#print axioms MA.Title42.excess
#print axioms MA.Title42.limit
#print axioms MA.Title42.owner
#print axioms MA.Title42.field
#print axioms MA.Title42.lienCap
#print axioms MA.Title42.retention
#print axioms MA.Title42.contents
#print axioms MA.Title42.loading
#print axioms MA.Title42.recourse
#print axioms MA.Title42.inserted
#print axioms MA.Title42.mass
#print axioms MA.Title42.ordinary
#print axioms MA.Title42.switchMedium
#print axioms MA.Title42.indorse
#print axioms MA.Title42.race
#print axioms MA.Title42.instructions
#print axioms MA.Title42.diverted
#print axioms MA.Title42.apparent
#print axioms MA.Title42.prior
#print axioms MA.Title42.deliveryOrder
#print axioms MA.Title42.nonnegotiable
#print axioms MA.Title42.warranties
#print axioms MA.Title42.stop
#print axioms MA.Title42.endpoints
#print axioms MA.Title42.bond
#print axioms MA.Title42.lost
#print axioms MA.Title42.attach
#print axioms MA.Title42.interpleader
#print axioms MA.Title42.schedulesDiverge
#print axioms MA.Title42.intermediate
#print axioms MA.Title42.sale45
#print axioms MA.Title42.twoHolders
#print axioms MA.Title42.concurrent
