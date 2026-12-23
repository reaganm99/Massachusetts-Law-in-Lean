import Std
namespace MA.Securities44
/- Article 8. Whole months on matching calendar dates, not a conversion
   to a fixed number of days. Notice is tested separately for each object. -/
def adverseClock (cashReady : Bool) : Nat := if cashReady then 6 else 12
def defenseClock (ready : Bool) : Nat := if ready then 12 else 24
--@ 29816 29830 | 付款日有现金备付的交券取款，单凭时间触发相反请求通知而尚未触发发行瑕疵或抗辩通知的区间恰为第六个月后至满一年 | 指定付款交券同日、未撤销，按整月观察，无其他通知来源，非诉讼时效
theorem cashGap (m : Nat) :
    (adverseClock true < m ∧ ¬defenseClock true < m) ↔ 7 ≤ m ∧ m ≤ 12 := by
  simp [adverseClock, defenseClock]; omega
--@ 29816 29830 | 交回赎回而指定日无备付、也无可交证券时，两种通知分歧的整月变为13至24 | 符合赎回交回日条款，非撤销赎回，起算日相同，§8-203(2)兜底
theorem unpaidGap (m : Nat) :
    (adverseClock false < m ∧ ¬defenseClock false < m) ↔ 13 ≤ m ∧ m ≤ 24 := by
  simp [adverseClock, defenseClock]; omega
--@ 29816 29830 | 要求交券换券且届时替代证券可得，不是交券取钱，两个通知时钟同步 | 同一指定交换日、无现金分支、未撤销，比较两条时间测试
theorem exchange (m : Nat) :
    (adverseClock false < m) ↔ (defenseClock true < m) := by rfl
--@ 29816 29830 29840 29829 | 第十二个月末相同位置，现金已备付比纯换券更早阻断受保护购买人资格，而两者均尚未按时间推定知悉发行抗辩 | 对价和控制均有，唯一可能通知为该事件，到期日后整十二个月；不推断发行人无实际抗辩
theorem anniversary :
    (adverseClock true < 12 ∧ ¬adverseClock false < 12) ∧ ¬defenseClock true < 12 := by decide
--@ 29816 29840 29913 | 仅有担保公示登记不等于知悉相反请求，刻意回避与法定调查义务却可各自排除受保护地位 | 有对价与控制，无实际知悉或其他通知；高概率迹象和法定调查本可揭示均需分别认定
theorem inquiry (risk avoid duty reveals : Prop) :
    ¬(risk ∧ avoid ∨ duty ∧ reveals) ↔ (risk → ¬avoid) ∧ (duty → ¬reveals) := by grind
--@ 29818 29816 29840 | 代表违背义务不必使背书失效，但购买人知道代表自利可独立阻断保护 | 代表有权且背书有效，其余保护条件齐全，除自利知悉无其他通知
theorem representative (effective knows : Prop) :
    (effective ∧ ¬(effective ∧ ¬knows)) ↔ effective ∧ knows := by grind
--@ 29818 29820 29819 | 事后追认或禁止否认能使无实际代理权的指令有效，不能补成作出时代理权保证 | 非本人，比较证券权益指令与无券证券过户指令，代理人无其他权力，保证时点固定
theorem warranty (authority ratified estoppel : Prop) :
    ((authority ∨ ratified ∨ estoppel) ∧ ¬authority) ↔
    ¬authority ∧ (ratified ∨ estoppel) := by grind
--@ 29819 29820 29827 | 为客户确立权益的中介取得有偿购买地位，交券人对无相反请求的保证仍可能落空，即使本人不知 | 直接交券入账，无代理交付例外，比较绝对保证与知悉条件
theorem deliveryWarranty (received credited claim knows : Prop) :
    (received ∧ credited ∧ ¬knows ∧ ¬(¬claim ∧ ¬knows)) ↔
    received ∧ credited ∧ claim ∧ ¬knows := by grind

/-- Direct acquisition, custody and control are separate tests. -/
def direct (named toOrder special toAgent blank : Prop) :=
  (named ∨ toOrder ∨ special) ∧ ¬toAgent ∧ ¬blank
--@ 29814 29815 29852 | 非上市且未约定适用第八编、亦非投资公司证券的有限责任公司权益，记入证券账户仍可经权益路径取得 | 账户合格，无直接持有例外；未把金融资产一律当作证券
theorem llc (entry traded elect fund : Prop) :
    (entry ∧ ¬(traded ∨ elect ∨ fund)) ↔ entry ∧ ¬traded ∧ ¬elect ∧ ¬fund := by grind
--@ 29813 29814 29852 | 不属于证券的清算机构期权仍可产生证券权益；仅发行而没有三种取得事由不够 | 清算机构对参与者发行，已属金融资产，无直接持有例外
theorem optionCredit (entry accepted obligation : Prop) :
    (¬entry ∧ (entry ∨ accepted ∨ obligation)) ↔ ¬entry ∧ (accepted ∨ obligation) := by grind
--@ 29838 29852 29815 | 中介代持记名券且已做账，单凭向购买人有效特别背书走直接交付分支要求未另背给中介也未空白背书 | 未登记在其名下且非凭其指示，假定交付给中介，比较直接持有与账户例外
theorem custody (special agent blank : Prop) :
    direct False False special agent blank ↔ special ∧ ¬(agent ∨ blank) := by
  unfold direct; grind
--@ 29813 29817 29841 | 记名券有效空白背书后亲自受领可取得控制，不能单靠背书把票面形态变成无记名 | 非本人名下，未特别背书，票面不向持票人付款
theorem bearer (delivered blank face : Prop) (h : ¬face) :
    (delivered ∧ blank ∧ ¬(delivered ∧ face)) ↔ delivered ∧ blank := by grind
--@ 29817 29838 29841 29840 | 对转让人已受领但缺必要背书时，可主张补背书而尚不能凭此成为受保护购买人的时段长度为背书滞后正部 | 记名券亲自交付，背书单独送达，未登记、无通知、有对价，整数时点
theorem deliveryDelay (delivery endorsement : Nat) :
    max delivery endorsement - delivery = endorsement - delivery := by omega
--@ 29816 29817 29840 29841 | 交券后补背书前出现通知，能使最早成为受保护购买人时已不再符合无通知条件 | 有对价、唯一控制路径是交付加有效背书，收到通知时刻起持续，起点严格晚于交付
theorem intervening (delivered supplied notice : Nat) :
    (delivered < notice ∧ ¬max delivered supplied < notice) ↔
    delivered < notice ∧ notice ≤ supplied := by omega
--@ 29839 29841 29840 | 仅部分可拆分单位背书，取得对抗相反请求的保护不扩张所购有限权益，两个限额联合截断 | 单位同质可独立转让，处分权充足、背书有效、初次购买且受保护，比较数量上界
theorem units (bought endorsed issued : Nat) :
    min (min bought issued) endorsed = min issued (min endorsed bought) := by omega
--@ 29817 29838 29868 | 无券证券未完成名册交付，仍可通过经同意的无需再同意指示协议取得第九编控制 | 无代理登记；已有协议已获初次同意，注册人保留替代权不妨碍控制
theorem noDelivery (registered consent agreed : Prop) :
    ((registered ∨ consent ∧ agreed) ∧ ¬registered) ↔ ¬registered ∧ consent ∧ agreed := by grind
--@ 29817 29868 29896 | 账户仅含两项证券权益，单项受控不足以走全部权益受控推及账户的路径 | 只检验§9-106(c)充分条件，担保权已附着，控制型完善无其他路径
theorem account (first second : Prop) :
    ((first ∨ second) ∧ ¬(first ∧ second)) ↔ ¬(first ↔ second) := by grind
--@ 29817 29868 29895 29896 29910 | 记名券亲自交付而未背书也未登记，交付型完善可优先于仅备案，却未取得控制优先 | 双方担保已附着，同一券、对手只备案，排除中介特则
theorem deliveryRank (delivery endorsed named : Prop) :
    (delivery ∧ ¬(delivery ∧ (endorsed ∨ named))) ↔
    delivery ∧ ¬endorsed ∧ ¬named := by grind
--@ 29868 29896 29910 | 证券权益控制已失而债务人尚非权益人时，可能仍按控制方式完善却已无对抗现控制人的控制优势 | 初始控制完善、状态单调，失控及债务人取得时点可异，普通担保人且无中介特则
theorem lingering (loss debtor now : Nat) :
    (loss ≤ now ∧ now < max loss debtor) ↔ loss ≤ now ∧ now < debtor := by omega
--@ 29896 29910 | 债务人在失控当时或之前已具备法定身份，控制型完善不会产生失控后尾期 | 证券权益，取得后持续且无其他完善途径，只计整数时段
theorem noTail (loss debtor : Nat) :
    max loss debtor - loss = 0 ↔ debtor ≤ loss := by omega
--@ 29817 29861 29910 | 本行账户中介取得权益上的权利可反转普通先控制顺序，两个编的适用场景分开 | 两方控制，非第九编购买人与第九编担保权分别比较，中介未另约，无并列
theorem houseFirst (other house now : Nat) :
    (other < house ∧ max house other ≤ now) ↔ other < house ∧ house ≤ now := by omega
--@ 29821 29887 29889 | 证券账户备案完善适用个人债务人所在地法，普通优先顺序适用约定中介法域，两者分歧在住所地不合条件时取决于哥伦比亚特区 | 普通自然人，无特殊身份，适用当地公示条件外给；法域用编号且零指特区，账户明定中介法域
theorem situs (localFiling : Bool) (home intermediary : Nat) :
    ((if localFiling then home else 0) ≠ intermediary) ↔
     (localFiling = true ∧ home ≠ intermediary ∨ localFiling = false ∧ intermediary ≠ 0) := by
  cases localFiling <;> simp <;> omega

/- Registration and loss. Day zero is presentation or notification as specified. -/
--@ 29845 29846 29847 | 法院任命证明在提示时满足六十日，若误改为等待终了时重验会翻转结果的证龄区间 | 证明早于提示，提示即通知，最长三十日等待，按包含第六十日，原文未要求重验
theorem stale (age hold : Nat) (h : hold ≤ 30) :
    (age ≤ 60 ∧ ¬age+hold ≤ 60) ↔ 60-hold < age ∧ age ≤ 60 := by omega
--@ 29846 29847 | 同日提示和通知，合法证龄与等待叠加可达九十日且仅两个上界均用尽时达到 | 未断定等待必须三十日，未排除另要合理保证
theorem ninety (age hold : Nat) (a : age ≤ 60) (b : hold ≤ 30) :
    age+hold ≤ 90 ∧ (age+hold = 90 ↔ age = 60 ∧ hold = 30) := by omega
--@ 29834 29845 29847 | 及时异议后通知延迟若干日，按错从提示起算三十日会提前放行的完整区间 | 及时沟通认定为外给，最长等待，自通知起算，届满次日放行，其余无阻却
theorem delayed (lag day : Nat) :
    (30 < day ∧ ¬lag+30 < day) ↔ 31 ≤ day ∧ day ≤ 30+lag := by omega
--@ 29843 29846 29845 | 仅签名保证与特别签名保证的内容在未列负担存在时可分离，发行人不得把后者作为过户条件 | 无券指令，签名、授权、能力及登记人均合格，仅比较过户无负担承诺
theorem guaranty (regular clear : Prop) :
    (regular ∧ ¬(regular ∧ clear)) ↔ regular ∧ ¬clear := by grind
--@ 29844 29845 | 无偿转让仅在购买人支付必要费用时，才进入本款逾期未交过户证明的撤销路径 | 有正当要求且已过合理期，无另约，转让人未履行
theorem proofCost (value expenses : Prop) :
    (¬value ∧ (value ∨ expenses)) ↔ ¬value ∧ expenses := by grind
--@ 29847 29848 29851 | 已按停转通知等待且未取得禁令或担保，仍不能消除无效背书导致的错误过户责任 | 错登无权人、无迟报阻却或串通，过户代理只在同一职能内比较
theorem invalid (effective complied : Prop) :
    (complied ∧ (¬effective ∨ ¬complied)) ↔ complied ∧ ¬effective := by grind
--@ 29849 29850 29848 | 即便请求早于发行人得知受保护购买人，失主仍可能因迟报且过户在先而两种请求均被阻却 | 报失兼补发请求，同一时间尺度，合理期自失主知悉起，其他补发条件齐
theorem missing (reasonable transfer report notice : Nat) :
    (report < notice ∧ reasonable < report ∧ transfer < report) ↔
      max reasonable transfer < report ∧ report < notice := by omega
--@ 29849 29850 | 迟报阻却与提前补发请求交集非空的必要充分条件是两个界限间能容一个整数时点 | 排除同时通知，不断定实际知悉
theorem canLose (reasonable transfer notice : Nat) :
    (∃ report, max reasonable transfer < report ∧ report < notice) ↔
    max reasonable transfer + 1 < notice := by
  constructor
  · rintro ⟨r,h,g⟩;omega
  · intro h;exact ⟨max reasonable transfer + 1,by omega⟩
--@ 29837 29849 29848 | 补发后原券由受保护者提示，超发未补正且无合理可购同券时转入价金利息救济 | 有权获券，错误过户与补发两条路径独立引用同一超发分支
theorem substitute (used extra cap : Nat) (within : used ≤ cap) :
    (cap < used+extra) ↔ cap-used < extra := by omega
--@ 29831 29836 29845 | 同一有券购买人实际知道转让限制却无醒目标注时，限制可能约束他而发行人留置权仍缺标注 | 两项均未标示，限制其他条件满足且被违反，仅考察对抗条件
theorem legend (known printed : Prop) :
    ((known ∨ printed) ∧ ¬printed) ↔ known ∧ ¬printed := by grind
--@ 29829 29832 29835 29828 | 受托签署人越权签名对无通知有偿买家仍可有效，却可能同时违反签署授权保证 | 发行过程中、受托过户代理，仅以代理身份签署，不因此视同发行人
theorem authority (entrusted actual notice : Prop) :
    ((actual ∨ entrusted ∧ ¬notice) ∧ ¬actual) ↔ entrusted ∧ ¬notice ∧ ¬actual := by grind
--@ 29833 29842 | 已签空白券误填与完整券改写对买家可执行金额的差异，以无券指令误填时可依赖完成文本为对照 | 有偿无通知、必要签名齐备，金额整数，指令由适格者作出，仅比表面金额
theorem alteration (face filled : Nat) :
    min face filled < max face filled ↔ face ≠ filled := by omega
--@ 29853 29861 29854 | 受让人可继受原权益人相反请求抗辩而自己未获控制，不能仅此满足另款财产权抗辩 | 前手按账户有偿无通知取得，后手有偿无串通，非第九编优先级争议
theorem shelter (prior control clean : Prop) :
    (prior ∧ ¬control ∧ (prior ∨ control ∧ clean)) ↔ prior ∧ ¬control := by grind
--@ 29854 29855 29862 | 资产足够覆盖权益人总额却不足兼顾担保债权时，可进入优先权比较但尚不满足对买家追索的短缺要件 | 非清算机构，无并行资产，数量同质，不断定中介已履行注意义务
theorem shortPool (held holders lien : Nat) :
    (held < holders+lien ∧ ¬held < holders) ↔
    holders ≤ held ∧ held-holders < lien := by omega
--@ 29854 29862 | 若控制担保人先受偿，权益人可分总量比通常顺位低的精确条件 | 非清算机构，二类权利均按余额足额优先分配的数值模型，忽略其他请求
theorem poolFlip (held holders lien : Nat) :
    min held holders > min (held-lien) holders ↔
    0 < held ∧ 0 < holders ∧ 0 < lien ∧ held < holders+lien := by omega
--@ 29856 29858 29860 | 无效权益指令导致错转，应补分配数额与中介实际收到的分配可不同 | 无抵销、无其他法例限制，错转导致权益人全失，按同一分配总量比较
theorem diverted (owed received : Nat) :
    owed - received > 0 ↔ received < owed := by omega
--@ 29857 29859 29860 | 让权益人直接行使权利可满足无约定下行权要求，却不能代替另项受指示转户的注意义务 | 两项分别获指示，外法未禁止亦未另定标准，无扣留权
theorem switch (directly care move : Prop) :
    ((directly ∨ care) ∧ ¬care ∧ ¬move) ↔ directly ∧ ¬care ∧ ¬move := by grind

--@ 29822 29855 29814 | 清算机构自己负担的参与者期权即使存在内部规则冲突，也不由一般足额维持条款直接要求备付 | 规则只管清算机构与参与人，比较自负期权例外，未认定对第三人有直接约束
theorem clearing (internal obligor optionLike : Prop) :
    (internal ∧ ¬(internal ∧ ¬(obligor ∧ optionLike))) ↔
    internal ∧ obligor ∧ optionLike := by grind
--@ 29823 29852 29838 | 中介代持但满足直接持券例外时，不可仅按针对证券权益的送达方法替代实物扣押 | 非担保权人占有、未交回发行人，无另行法院协助，实物凭证直接持有或普通账户二分
theorem levy (held seized served : Prop) :
    (served ∧ ¬((held ∧ seized) ∨ (¬held ∧ served))) ↔ served ∧ held ∧ ¬seized := by grind
--@ 29824 29841 29838 | 超一年无签字买卖仍可执行，而独立背书文件与证券分送造成的未完成期间可独立存在 | 合同其余成立，时间以订立为零，超过一年履行不构成形式障碍，比较背书转让所需两件齐备
theorem contractGap (cert paper now : Nat) :
    (min cert paper ≤ now ∧ now < max cert paper) ↔
    ((cert ≤ now ∧ now < paper) ∨ (paper ≤ now ∧ now < cert)) := by omega
--@ 29825 29829 29832 | 持有人提交证书且签名已承认，被告证成抗辩后，原告仍可证明自己或前手不受该抗辩约束 | 非政府普通发行瑕疵，非真伪抗辩，未用签名推定代替抗辩证明
theorem priorHolder (defense own prior : Prop) :
    ((¬defense ∨ own ∨ prior) ∧ defense ∧ ¬own) ↔ defense ∧ ¬own ∧ prior := by grind
--@ 29826 29816 29858 | 中介按有效指令转走被盗券，知道相反请求可排除免责，却不会仅因此触发无效指令恢复条款 | 无串通、无禁令，盗窃与通知分别认定，排除免责不证明赔偿责任
theorem stolen (valid theft notice : Prop) :
    (valid ∧ ¬(valid ∧ ¬(theft ∧ notice))) ↔ valid ∧ theft ∧ notice := by grind
--@ 29854 29855 29862 | 全体应有一百单位、实有八十、担保债权三十时，控制优先可把两名持有人按六四比例分配的数量从48与32改成30与20 | 普通中介，先足额满足优先层，余量按比例，无其他权利与舍入
theorem allocation :
    (48 + 32 = 80 ∧ 48*40 = 32*60) ∧
    (30 + 20 + 30 = 80 ∧ 30*40 = 20*60) := by decide
--@ 29854 29862 | 可分总量固定且权益比为六比四时，每个能整分的方案唯一，十单位中六单位归第一人 | 单一同质资产，仅两人，整数可分且实际按比例，未设舍入规则
theorem uniqueRatio (x y n : Nat) (total : x+y=10*n) (ratio : 40*x=60*y) :
    x=6*n ∧ y=4*n := by omega
--@ 29854 29855 29853 | 中介破产资产不足且违法转移给有偿控制买家，有相反请求通知却无串通仍可满足财产权益保护条款 | 区分从中介取得账户权益的无通知条款和资产买家无串通条款，其他门槛满足
theorem collusion (value control notice colludes : Prop) :
    (value ∧ control ∧ ¬colludes ∧ ¬(value ∧ ¬notice)) ↔
    value ∧ control ∧ ¬colludes ∧ notice := by grind
--@ 29817 29896 29910 | 首方失控时点至债务人成为权益人期间若次方已控制，首方仍完善而次方优先的见证时点存在恰在两者均早于债务人取得时 | 两项担保已附着，控制状态单次转换，非中介，首方原按控制完善
theorem laterWins (loss second debtor : Nat) :
    (∃ now, loss ≤ now ∧ now < max loss debtor ∧ second ≤ now) ↔
    loss < debtor ∧ second < debtor := by
  constructor
  · rintro ⟨n,h,g,k⟩;omega
  · intro h;exact ⟨max loss second,by omega⟩
--@ 29817 29896 29910 | 第三日失控、第五日另一方取得控制、第九日债务人成为权益人，排名已反转但原完善仍持续的整数观察日恰有四个 | 第二方取得后持续控制、无其他完善路径，时间点为日初，优先仅依控制
theorem fourDates (day : Nat) :
    (3 ≤ day ∧ day < max 3 9 ∧ 5 ≤ day) ↔
    day=5 ∨ day=6 ∨ day=7 ∨ day=8 := by omega

/- Test the timing of notice against control, with value already given.
   A first opportunity at the boundary is allowed. -/
def opportunity (cash : Bool) (delivery signed : Nat) : Prop :=
  ∃ m : Nat, delivery ≤ m ∧ signed ≤ m ∧ ¬adverseClock cash < m
--@ 29816 29817 29838 29840 29841 | 交回取现且当日备付，价值已给，只有交券与补背书均不迟于第六个月才能在时间通知前取得保护 | 票面记名，未登记到购买人，单独背书，两个时点从指定交回日算，唯一通知为时间，整月观察
theorem opportunityCash (delivery signed : Nat) :
    opportunity true delivery signed ↔ max delivery signed ≤ 6 := by
  unfold opportunity
  simp only [adverseClock, if_true]
  constructor
  · rintro ⟨m,h,k,g⟩; omega
  · intro h; exact ⟨6,by omega⟩
--@ 29816 29817 29830 29840 29841 | 同一交易若把发行人抗辩的一年门槛错套到相反请求，恰在交券和背书较晚者落在第7至12个月时高估保护机会 | 两指定日重合且当日现金可得，无其他抗辩或通知，比较两种时间测试
theorem wrongClock (delivery signed : Nat) :
    ((∃ m : Nat, delivery ≤ m ∧ signed ≤ m ∧ ¬defenseClock true < m) ∧
      ¬opportunity true delivery signed) ↔
    7 ≤ max delivery signed ∧ max delivery signed ≤ 12 := by
  rw [opportunityCash]
  unfold defenseClock
  simp only [if_true]
  constructor
  · rintro ⟨⟨m,h,k,g⟩,late⟩; omega
  · intro h; exact ⟨⟨12,by omega⟩, by omega⟩
--@ 29816 29830 29840 29841 | 第5个月亲自收券第7个月才收到必要背书，对转让人虽完成却已错过无通知的保护机会 | 单一备付现金事件、无名册登记，第5至第7个月按整月时点
theorem monthSeven :
    5 < 7 ∧ ¬opportunity true 5 7 ∧ ¬defenseClock true < 7 := by
  rw [opportunityCash]
  decide

end MA.Securities44
#print axioms MA.Securities44.cashGap
#print axioms MA.Securities44.unpaidGap
#print axioms MA.Securities44.exchange
#print axioms MA.Securities44.anniversary
#print axioms MA.Securities44.inquiry
#print axioms MA.Securities44.representative
#print axioms MA.Securities44.warranty
#print axioms MA.Securities44.deliveryWarranty
#print axioms MA.Securities44.llc
#print axioms MA.Securities44.optionCredit
#print axioms MA.Securities44.custody
#print axioms MA.Securities44.bearer
#print axioms MA.Securities44.deliveryDelay
#print axioms MA.Securities44.intervening
#print axioms MA.Securities44.units
#print axioms MA.Securities44.noDelivery
#print axioms MA.Securities44.account
#print axioms MA.Securities44.deliveryRank
#print axioms MA.Securities44.lingering
#print axioms MA.Securities44.noTail
#print axioms MA.Securities44.houseFirst
#print axioms MA.Securities44.situs
#print axioms MA.Securities44.stale
#print axioms MA.Securities44.ninety
#print axioms MA.Securities44.delayed
#print axioms MA.Securities44.guaranty
#print axioms MA.Securities44.proofCost
#print axioms MA.Securities44.invalid
#print axioms MA.Securities44.missing
#print axioms MA.Securities44.canLose
#print axioms MA.Securities44.substitute
#print axioms MA.Securities44.legend
#print axioms MA.Securities44.authority
#print axioms MA.Securities44.alteration
#print axioms MA.Securities44.shelter
#print axioms MA.Securities44.shortPool
#print axioms MA.Securities44.poolFlip
#print axioms MA.Securities44.diverted
#print axioms MA.Securities44.switch
#print axioms MA.Securities44.clearing
#print axioms MA.Securities44.levy
#print axioms MA.Securities44.contractGap
#print axioms MA.Securities44.priorHolder
#print axioms MA.Securities44.stolen
#print axioms MA.Securities44.allocation
#print axioms MA.Securities44.uniqueRatio
#print axioms MA.Securities44.collusion
#print axioms MA.Securities44.laterWins
#print axioms MA.Securities44.fourDates
#print axioms MA.Securities44.opportunityCash
#print axioms MA.Securities44.wrongClock
#print axioms MA.Securities44.monthSeven
