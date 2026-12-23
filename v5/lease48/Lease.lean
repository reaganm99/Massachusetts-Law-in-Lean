import Std
namespace MA.Lease48

-- All monetary inputs in cents. Options are passed separately only for error tests.
def consumer (regular individual home : Prop) (base : Nat) :=
  regular ∧ individual ∧ home ∧ base ≤ 2500000
def finance (independent acquired abc notice consumerLease : Prop) :=
  independent ∧ acquired ∧ (abc ∨ notice ∧ ¬consumerLease)
def homeDeal := consumer True True True
def mustWrite (base : Nat) := 100000 ≤ base
def automatic (fin cons accepted : Prop) := fin ∧ ¬cons ∧ accepted
--@ 29527 29534 | 消费租赁同时达到书面金额门槛的闭区间为一千至二万五千美元 | 经常出租或销售、自然人主要家用；总支付额不含续租或购买选择权，未裁定例外
theorem band (x : Nat) : (homeDeal x ∧ mustWrite x) ↔ 100000 ≤ x ∧ x ≤ 2500000 := by
  simp [homeDeal, consumer, mustWrite, and_comm]
--@ 29527 29534 | 错加选项费能同时把小额免书面改为达线、把消费者改判非消费者，恰在初额不足千且合计超过二万五千 | 只比较同一总额算法的两处错误
theorem doubleFlip (x fee : Nat) :
    (homeDeal x ∧ ¬mustWrite x ∧ ¬homeDeal (x+fee) ∧ mustWrite (x+fee)) ↔
      x < 100000 ∧ 2500000 < x+fee := by
  simp [homeDeal, consumer, mustWrite]; omega
--@ 29527 29534 29427 | 同额交易书面测试只触发买卖篇而不触发租赁篇恰为五百至不满一千美元 | 标的价等于净租赁支付额，均不判断其他要件
theorem saleOnly (x : Nat) : (50000 ≤ x ∧ ¬mustWrite x) ↔ 50000 ≤ x ∧ x < 100000 := by
  unfold mustWrite; omega
def openTerms (intent remedy : Prop) := intent ∧ remedy
--@ 29534 29537 | 虽以行为达成且留空条款有可确定救济基础，达到金额线时仍可能只因书面所示期限不足不能覆盖全请求 | 数量足，其余书面要素齐，无其他例外
theorem shortWriting (base stated wanted : Nat) (h : mustWrite base) :
    (openTerms True True ∧ ¬(¬mustWrite base ∨ wanted ≤ stated)) ↔ stated < wanted := by simp [h,openTerms]
--@ 29534 | 两份备选书面情景不能拼接较优数量与较长期限来证明任一路径充分 | 每份均有一项短缺，假定不能合并解释
theorem splitWriting (units term u₁ t₁ u₂ t₂ : Nat)
    (h₁ : u₁ < units) (h₂ : t₂ < term) (h₃ : units ≤ u₂) (h₄ : term ≤ t₁) :
    units ≤ max u₁ u₂ ∧ term ≤ max t₁ t₂ ∧
    ¬((units ≤ u₁ ∧ term ≤ t₁) ∨ (units ≤ u₂ ∧ term ≤ t₂)) := by omega
--@ 29527 29530 | 消费租赁选法因三十日内迁入而不受此条阻却，选庭仍可能被阻却 | 初始非住所、非使用地，法院无其他管辖依据；只看法定阻却
theorem forumSplit (x d : Nat) (h : x ≤ 2500000) :
    (¬(homeDeal x ∧ ¬(False ∨ d ≤ 30 ∨ False)) ∧ (homeDeal x ∧ ¬False)) ↔ d ≤ 30 := by
  simp [homeDeal, consumer, h]

def feeL (c found : Prop) := c ∧ found
def feeR (c found criteria : Prop) := c ∧ ¬ found ∧ criteria
--@ 29532 | 消费租赁显失公平诉讼，双方都未获得本款费用恰在未认定且另案法定标准也未满足 | 承租人主张；法院已给举证机会，231章6E至6G标准外部判断
theorem neitherFee (found criteria : Prop) :
    (¬feeL True found ∧ ¬feeR True found criteria) ↔ ¬found ∧ ¬criteria := by
  unfold feeL feeR; grind
--@ 29527 29533 29532 | 加速条款善意举证落在行使方同时承租人进入费用路径，要求金额未越界且法院认定显失公平 | 其他消费条件和诉讼条件满足，认定不由负担推出
theorem burdenAndFee (x : Nat) (found : Prop) :
    (homeDeal x ∧ feeL (homeDeal x) found) ↔ x ≤ 2500000 ∧ found := by
  simp [homeDeal, consumer, feeL]

-- A/B/C = one of the first three statutory routes. D = all disclosures for the fourth.
--@ 29527 | 仅依签前书面告知D，在其余融资条件均满足时，家用租赁越过消费金额上限才满足该融资定义 | 其余三入口均无，告知全部内容具备
theorem disclosureOnly (x : Nat) :
    finance True True False True (homeDeal x) ↔ 2500000 < x := by simp [finance, homeDeal, consumer]
--@ 29527 29573 | 仅用D路径且已接受时，错误纳入选项费可同时改变融资分类和承诺独立性 | 没有其他独立承诺约款，家用其他条件齐
theorem optionLock (x o : Nat) :
    (¬finance True True False True (homeDeal x) ∧
      automatic (finance True True False True (homeDeal (x+o))) (homeDeal (x+o)) True) ↔
        x ≤ 2500000 ∧ 2500000 < x+o := by simp [finance, automatic, homeDeal, consumer]
--@ 29527 29542 29573 | 供应保证可延伸而承诺未自动独立的区间，恰是通过前三种融资入口的消费租赁 | 已接受、租赁利益内存在相关保证，抗辩另计，无其他约定
theorem extensionWithoutLock (abc disclosure cons : Prop) :
    let f := finance True True abc disclosure cons
    (f ∧ ¬ automatic f cons True) ↔ abc ∧ cons := by
  dsimp [finance, automatic]; grind

def supplierChange (received changed : Nat) := ¬ received < changed
--@ 29542 | 供应商未事先接到通知即变更时由出租人接替旧保证；同时到达按非事前处理 | 已有融资租赁，原保证可用且本次确实修改，严格先后
theorem switchPoint (r m : Nat) : supplierChange r m ↔ m ≤ r := by unfold supplierChange; omega
--@ 29542 29589 | 变更有效且出租人接替旧保证时，旧保证通知测试只看出租人是否获通知 | 接受后违约及时通知测试，排除第三人诉因，未判断其他抗辩
theorem notifyWrongParty (r m : Nat) (h : m ≤ r) (lessor supplier : Prop)  :
    ¬ ((supplierChange r m ∧ lessor) ∨ (¬supplierChange r m ∧ supplier)) ↔ ¬lessor := by
  rw [switchPoint]; simp [h]
def warranties (fin merchant purpose reliance : Prop) :=
  (¬fin ∧ merchant) ∧ (¬fin ∧ purpose ∧ reliance)
def ordinaryMerchant (f regular : Prop) := ¬f ∧ regular
def ordinaryFitness (f purpose reliance : Prop) := ¬f ∧ purpose ∧ reliance
def ordinaryInfringement (f dealer : Prop) := ¬f ∧ dealer
--@ 29544 29545 29546 29542 | 融资租赁可有供应保证而不从出租人这三款推定适销、特定用途或无侵权保证 | 供应保证存在且延伸，出租人为该类经常交易商人；其他来源除外
theorem financeWarranties (f : Prop) :
    (f ∧ ¬ordinaryMerchant f True ∧ ¬ordinaryFitness f True True ∧ ¬ordinaryInfringement f True) ↔ f := by
  unfold ordinaryMerchant ordinaryFitness ordinaryInfringement; grind
--@ 29545 29546 | 非融资条件下特定用途与适销性同时触发还须商人、特定用途及依赖三条件 | 用途与依赖均按缔约时有理由知悉，未处理排除
theorem pairedImplied (merchant purpose reliance : Prop) :
    warranties False merchant purpose reliance ↔ merchant ∧ purpose ∧ reliance := by simp [warranties]
def leaseDisclaimer (mention written conspicuous cons injury : Prop) :=
  mention ∧ written ∧ conspicuous ∧ ¬cons ∧ ¬injury
--@ 29547 29548 29452 | 买卖与租赁通常适销性排除措辞的差异恰在提及适销性且为口头 | 非消费者非人伤，排除按现状、查验和惯例等独立路径
theorem oralDifference (m w c : Prop) :
    ((m ∧ (w → c)) ∧ ¬ leaseDisclaimer m w c False False) ↔ m ∧ ¬w := by
  unfold leaseDisclaimer; grind
--@ 29547 29548 29527 | 已有显著书面且提及适销性，通常排除门槛仍受消费者资格和人伤双重限制 | 家用、自然人、经常出租者，组织内分担另论
theorem disclaimerBarrier (x : Nat) (injury : Prop) :
    ¬leaseDisclaimer True True True (homeDeal x) injury ↔ x ≤ 2500000 ∨ injury := by
  unfold leaseDisclaimer homeDeal consumer; grind
--@ 29543 29549 | 样本构成交易基础且能压过一般描述，也可能被冲突技术规格排除 | 已无法协调，现有整批中的样本，假定冲突与适用排序已核
theorem sampleSurvival (basis specsConflict genericConflict : Prop) :
    ((basis ∧ genericConflict) ∧ ¬(basis ∧ ¬specsConflict)) ↔
    basis ∧ genericConflict ∧ specsConflict := by grind

def identified (already shipped marked designated : Prop) := already ∨ shipped ∨ marked ∨ designated
def bothInsured (idn bought passed : Prop) := idn ∧ ¬(bought ∧ passed)
--@ 29551 29552 | 新制货先标记后发运，即使不合格，在未行购买选择权时双方保险利益可并存 | 货物已存在，标记指向本合同，非动物，未另约
theorem marking (risk : Prop) : bothInsured (identified False False True False) False risk := by
  simp [identified, bothInsured]
--@ 29552 29553 | 融资租赁风险已转移并不足以终结出租人保险利益的法定保留期 | 已特定化，终点还取决于购买权行使，不推断其他保险利益
theorem insuredAfterRisk (b : Prop) : bothInsured True b True ↔ ¬b := by simp [bothInsured]
def transit (dest handed tendered : Prop) := (dest ∧ tendered) ∨ (¬dest ∧ handed)
def shifted (financeLease trigger rejectable cured accepted : Prop) :=
  financeLease ∧ trigger ∧ (¬rejectable ∨ cured ∨ accepted)
--@ 29553 29554 | 已交承运人未到目的地时，只在无目的地交付要求且无拒收障碍或已补救或接受时转险 | 融资租赁、未约定转移时间，未另有撤回或违约分配
theorem shipmentGate (dest r c a : Prop) :
    shifted True (transit dest True False) r c a ↔ ¬dest ∧ (¬r ∨ c ∨ a) := by
  simp [shifted, transit]
--@ 29553 29554 29582 | 融资租赁虽到目的地妥为提出，可拒收不符让风险暂留供应商 | 非分批，无补救或接受，约定时间除外
theorem supplierRisk : ¬shifted True (transit True True True) True False False := by
  simp [shifted]
def deficiency (loss cover : Nat) := loss - cover
--@ 29554 | 正当撤回时保险缺口与承租人就合格货违约时对方的缺口在相同损失下何时不同 | 两次独立情景，比较可选择转移部分，不合并
theorem insuranceGap (loss own other : Nat) :
    deficiency loss own < deficiency loss other ↔ other < own ∧ other < loss := by
  unfold deficiency; omega
def abatement (f c : Prop) := ¬(f ∧ ¬c)
--@ 29527 29555 29573 | 两类融资租赁都可能转险，但部分无过错灭失后减租接受与接受后法定独立承诺属于相反类别 | 订约时特定、交付及转险前事故，另以接受情景测试承诺，非同时发生
theorem casualtyPartition (f c : Prop) : abatement f c ↔ ¬automatic f c True := by
  simp [abatement, automatic]

def allocNotice (fin known fromL toL toTenant : Prop) :=
  fromL ∧ (fin → toL ∧ (known → toTenant))
def quota (substitutePossible excuse fair notified fin cons : Prop) :=
  ¬substitutePossible ∧ excuse ∧ fair ∧ notified ∧ ¬(fin ∧ ¬cons)
--@ 29570 29571 29572 | 融资消费租赁中供应商漏通知已知承租人会截断配额替代模型，即使出租人已通知 | 无替代运输、合格事由、公平分配，假定通知内容含预计额度；依全链合规筛查
theorem knownRecipient (known informed : Prop) :
    quota False True True (allocNotice True known True True informed) True True ↔
      ¬known ∨ informed := by unfold quota allocNotice; grind
--@ 29571 29572 29555 | 分配通知齐备也不能让非消费融资租赁以配额改约，与部分灭失减租排除范围相同 | 仅比较共同类别门槛，事故和履行困难是两个情景
theorem matchingException (f c : Prop) :
    quota False True True (allocNotice f True True True True) f c ↔ abatement f c := by
  simp [quota, allocNotice, abatement]
--@ 29570 29571 29572 | 存在必须提出的合理运输替代时，同一运输故障不能直接走分配改约链 | 无过错运输障碍，单一原因，其他条件不得替代
theorem priorSubstitute (n f c : Prop) : ¬quota True True True n f c := by simp [quota]
--@ 29572 29583 | 分批租赁配额替代可以覆盖整体的筛查要求整体实质受损且非受排除融资类别 | 及时书面选择，未发生恢复，配额和通知合格
theorem wholeQuota (f c whole : Prop) :
    (quota False True True True f c ∧ whole) ↔ whole ∧ (¬f ∨ c) := by unfold quota; grind

def accepted (inspection signal timely notified : Prop) :=
  inspection ∧ (signal ∨ ¬(timely ∧ notified))
--@ 29582 29588 29573 | 无明示接受的非消费融资租赁在检查机会后，拒收逾时或通知缺失均能引发独立承诺 | 普通非分批，可拒收，无其他接受行为
theorem failedRejection (t n : Prop) :
    automatic True False (accepted True False t n) ↔ ¬t ∨ ¬n := by unfold automatic accepted; grind
--@ 29588 29489 | 买卖无检查机会下的所有权抵触行为分支不能照搬到租赁接受 | 对照买卖中违法行为经追认路径，其他接受途径不存在
theorem noInspection (ratified : Prop) :
    ((True ∧ (¬True ∨ ratified)) ∧ ¬accepted False True False False) ↔ ratified := by simp [accepted]
def revokeDefect (fin cureExpected uncured hidden induced difficulty : Prop) :=
  (¬fin ∧ cureExpected ∧ uncured) ∨ (hidden ∧ (induced ∨ ¬fin ∧ difficulty))
--@ 29589 29590 | 已知瑕疵且合理期待补救但未补救，融资属性使瑕疵撤回路径失效 | 实质减损、及时通知、无独立重大变化，排除其他违约
theorem cureSplit (f assurance difficulty : Prop) :
    revokeDefect f True True False assurance difficulty ↔ ¬f := by simp [revokeDefect]
--@ 29590 29573 | 非消费融资租赁中，接受触发承诺独立仍可与未发现且由出租人保证诱导的撤回条件并存 | 仅检测两个前提，非终止独立承诺；实质减损与程序假定
theorem inducedRevocation (assurance difficulty : Prop) :
    (automatic True False True ∧ revokeDefect True False False True assurance difficulty) ↔
    assurance := by simp [automatic, revokeDefect]
--@ 29589 29590 | 融资消费租赁明知不符的瑕疵撤回入口关闭，但另外的重大违约可打开第二款 | 其他独立违约、通知及时间等已给定，不把明知瑕疵重复算作其他违约
theorem otherDefault (c : Prop) :
    (¬revokeDefect True True True False True True ∧ ¬(True ∧ ¬c)) ↔ c := by simp [revokeDefect]
--@ 29573 29581 | 对已接受货物，即使欲抵扣同约租金且给过通知，在独立承诺阻却模型下仍取决于融资消费分类 | 无权利人同意或外部独立约款；仅按第六款受407约束的读法
theorem deductionClass (f c : Prop) : ¬automatic f c True ↔ ¬f ∨ c := by unfold automatic; grind

def recover (idn conform paid tender : Prop) (lag : Nat) :=
  idn ∧ conform ∧ paid ∧ tender ∧ lag ≤ 10
def possessionOrder (idn failed futile : Prop) := idn ∧ (failed ∨ futile)
--@ 29581 29594 29595 | 出租人逾十日破产时，承租人仍可在无法补购时单独满足占有返还条件 | 未按约交付或拒履、标的已特定，首期租金和保证金收妥后计日
theorem replevinOutside (d : Nat) (h : d > 10) (failed futile : Prop) :
    (possessionOrder True failed futile ∧ ¬recover True True True True d) ↔ failed ∨ futile := by
  simp [possessionOrder, recover, Nat.not_le.mpr h]
--@ 29595 29470 | 非本人特定化且不合格时，买卖破产取回筛查可过而租赁取回不过 | 两个独立交易，均已部分支付并维持余款给付、十日内破产，无家用分支
theorem conformitySplit (d : Nat) (h : d ≤ 10) :
    ((¬False ∨ False) ∧ d ≤ 10) ∧ ¬recover True False True True d := by simp [h, recover]

-- §2A–504 before offsets, in fifths of a cent. PV is an input, not a total-payment proxy.
def rebate (c : Bool) (pv paid : Nat) :=
  5 * paid - (if c then min pv 250000 else pv)
--@ 29577 29598 | 发现破产而正当拒绝交付，无约定损害时，消费者规则严格增加返还额恰需余租现值超过二千五百且已付超过五百 | 美元表述，程序输入分，扣抵前，两个独立合同
theorem strictRefund (v p : Nat) :
    rebate false v p < rebate true v p ↔ 250000 < v ∧ 50000 < p := by simp [rebate]; omega
--@ 29577 29527 | 错把续租选项算进消费金额门槛会漏掉返还额，恰在跨过消费上限且两项返还数值条件都满足时 | 家用自然人其余条件齐，无有效预定额，无抵销，剩余租金现值单列
theorem optionLoss (x o v p : Nat) :
    rebate (decide (x+o ≤ 2500000)) v p < rebate (decide (x ≤ 2500000)) v p ↔
    x ≤ 2500000 ∧ 2500000 < x+o ∧ 250000 < v ∧ 50000 < p := by
  by_cases h : x ≤ 2500000 <;> by_cases g : x+o ≤ 2500000 <;> simp [h, g, rebate] <;> omega
--@ 29577 29517 | 同金额基数的买卖与非消费租赁默认返还之差是已付额和两成基数中较小者超过五百美元的部分 | 买卖总履约价值假设等于租赁余租现值，均正当扣货，无约定或抵销
theorem salesExcess (v p : Nat) :
    (5*p - min v 250000) - rebate false v p = min (5*p) v - 250000 := by simp [rebate]; omega
def liquidFallback (reasonable limited failed : Prop) := ¬reasonable ∨ limited ∧ failed
def exclusiveFallback (exclusive failed unconscionable : Prop) :=
  exclusive ∧ (failed ∨ unconscionable)
--@ 29577 29576 | 约定预定赔偿额合理仍可能回到法定救济，原因是约定的唯一或限制性救济落空 | 无其他显失公平，按两个条款并集测试
theorem fallback (limited exclusive failed : Prop) (h : exclusive → limited) :
    (liquidFallback True limited failed ∨ exclusiveFallback exclusive failed False) ↔ limited ∧ failed := by
  unfold liquidFallback exclusiveFallback; grind
def tenantPV (newRent oldRent extra saved : Nat) := newRent + extra - (oldRent + saved)
def ownerPV (oldRent newRent accrued incident saved : Nat) :=
  oldRent + accrued + incident - (newRent + saved)
def alternateRent (unavailable reasonable adjusted notice : Prop) :=
  unavailable ∧ reasonable ∧ adjusted ∧ notice
def coveredByLease (leasing similar good reasonable : Prop) := leasing ∧ similar ∧ good ∧ reasonable
--@ 29591 29592 | 以购买替代租赁时即使善意且商业合理仍回到市场租金算法 | 属可补购违约，无约定替代计算
theorem purchaseFallback (similar : Prop) : ¬coveredByLease False similar True True := by
  simp [coveredByLease]
--@ 29591 29592 29593 | 较高替代租金仍可能对应较低净损害，恰在同额附带费用下原租金基数差超过替代差且市场法为正 | 两个评价时点分别输入现值，假设后果损失和节省均零，替代法与市场法分情景
theorem dateReversal (newRent market oldNew oldDefault extra : Nat) (h : market < newRent) :
    tenantPV newRent oldNew extra 0 < tenantPV market oldDefault extra 0 ↔
      oldDefault + (newRent-market) < oldNew ∧ oldDefault < market+extra := by
  unfold tenantPV; omega
--@ 29580 29592 29601 | 租期不同的市场证据在调整额合格时，两方市场路径同受充分通知约束 | 分别核法定时期地点与同租期证据是否不易得，其他证据门槛外置
theorem substituteEvidence (t l r n : Prop) :
    (alternateRent t r True n ∧ alternateRent l r True n) ↔ t ∧ l ∧ r ∧ n := by
  unfold alternateRent; grind
--@ 29600 29601 29602 | 收款前且租期内处分，抵减判决后余额是原判和新回收数的较低者 | 适用重新出租或市租法，法定另计项目已折入，非新增判决
theorem netJudgment (judgment recalculated : Nat) :
    judgment - (judgment - recalculated) = min judgment recalculated := by omega
--@ 29600 29602 29603 | 假设判决日与合格再出租起租日相同，应抵减额恰为新租金现值与正判决中较小者 | 相同已到期额、余租现值、附带支出与节省，收款前余期内，实际时间不同则不套
theorem sameDayCredit (old newRent accrued costs saved : Nat) :
    ownerPV old 0 accrued costs saved - ownerPV old newRent accrued costs saved =
    min newRent (ownerPV old 0 accrued costs saved) := by unfold ownerPV; omega
--@ 29600 29601 29602 | 重新出租与市场法给出同一抵减额的条件包括两次回收都已不低于判决额 | 分别先按适用路径核算，不重复抵扣
theorem sameCredit (j a b : Nat) : j-a = j-b ↔ a=b ∨ j ≤ min a b := by omega
--@ 29601 29580 | 已占有后返还提出早于收回时点使市租参考日提前，跨过某市价变动日的条件 | 实际日期以整数序比较，同时点按已变动，按时点报价不套替代证据
theorem earlierTender (offer possession change : Nat) :
    (min offer possession < change ∧ change ≤ possession) ↔ offer < change ∧ change ≤ possession := by omega

def serviceFirst (ordinary possession lien contrary : Prop) := ordinary ∧ possession ∧ lien ∧ ¬contrary
--@ 29561 29562 | 原应受租约约束的承租人债权人在通常业务材料留置权例外中还要持有货物且无法源反向规定 | 合法材料留置权，未另约顺位
theorem artisanPriority (held contrary : Prop) :
    serviceFirst True held True contrary ↔ held ∧ ¬contrary := by simp [serviceFirst]
def purchaseFixture (prior realEstate construction : Prop) (lag window : Nat) :=
  prior ∧ realEstate ∧ ¬construction ∧ lag ≤ window
--@ 29564 29916 | 租赁与担保两条购置款附着物登记路径只在第十一至二十日出现后者独过 | 各自符合购置款、在先冲突、不动产占有及完善要件，排除施工抵押与其他优先，附着后整日
theorem fixtureGap (d : Nat) :
    (purchaseFixture True True False d 20 ∧ ¬purchaseFixture True True False d 10) ↔
      11 ≤ d ∧ d ≤ 20 := by simp [purchaseFixture]; omega
--@ 29564 29916 | 在登记时间差窗口，先存冲突或不动产关联缺失或优先施工抵押足以消除该双路径差异 | 比较两个独立场景，取共同事实输入；不及替代路径
theorem fixtureBlock (p r c : Prop) (d : Nat) (h : d > 10) (g : d ≤ 20) :
    (purchaseFixture p r c d 10 ↔ purchaseFixture p r c d 20) ↔ ¬p ∨ ¬r ∨ c := by
  simp only [purchaseFixture, Nat.not_le.mpr h, g]; grind
--@ 29564 29916 | 可随时移走的办公机器，租约在附着前可执行与担保权益在附着前完善是不同要件 | 两场景独立，其他资格已满足，只看两条可移除机器路径
theorem removable (enforce perfect fixture : Nat) :
    (enforce < fixture ∧ ¬perfect < fixture) ↔ enforce < fixture ∧ fixture ≤ perfect := by omega
def generalClock (injuryClaim : Prop) (defaultDay discovered filing : Nat) :=
  ¬injuryClaim ∧ max defaultDay discovered ≤ filing ∧ filing ≤ max defaultDay discovered + 48
def injuryClock (injuryClaim : Prop) (injury filing : Nat) :=
  injuryClaim ∧ injury ≤ filing ∧ filing ≤ injury+36
--@ 29550 29579 | 按216起诉时506明确不适用，两种时效测试不会共同适用于同一已分类诉因 | 诉因分类外置，普通违约非补偿请求，按月周年日
theorem noStack (kind : Prop) (d i k t : Nat) :
    ¬(injuryClock kind i t ∧ generalClock kind d k t) := by unfold injuryClock generalClock; grind
--@ 29550 29579 | 误套普通合同四年时效会把第三十七至第四十八月的216之诉算入 | 受伤、违约、发现同月，默认期限，无中止，月周年日
theorem extraYear (start t : Nat) :
    (generalClock False start start t ∧ ¬injuryClock True start t) ↔
      start+37 ≤ t ∧ t ≤ start+48 := by simp [generalClock, injuryClock]; omega
--@ 29579 29524 | 同时违约、交付而延后发现，普通租赁违约比普通销售担保多出的截止月数是发现延迟正部 | 无未来履行例外，发现指实际或应当发现的法律判断，月序不计算日历
theorem discoveryDelta (defaultDay discovered : Nat) :
    (max defaultDay discovered + 48) - (defaultDay+48) = discovered-defaultDay := by omega

def window (arrival reasonable due : Nat) := arrival + min reasonable 30 < due
--@ 29567 29568 29569 | 未给担保超时后仍在下一履行期前可撤回拒履的整数日存在条件 | 未到期实质减损，承诺清楚并补足担保，无取消或变位等，超时按末日后计
theorem retractWindow (a r due : Nat) :
    (∃ d, window a r d ∧ d < due) ↔ a + min r 30 + 2 ≤ due := by
  unfold window
  constructor
  · rintro ⟨d,h⟩; omega
  · intro h; exact ⟨a + min r 30 + 1, by omega⟩
--@ 29567 29572 | 同日收到担保请求与分配通知时，担保已超时而配额仍可修改的日期数 | 两个独立合格情景，非融资，双方均无行动，首日不计
theorem differentLags (a r s : Nat) :
    (a + min s 30) - (a + min r 30) = min (s-r) (30-r) := by omega
def takeBack (trigger agreed peaceful : Prop) := (trigger ∨ agreed) ∧ peaceful
def assignAfter (trigger agreed conform control : Prop) := (trigger ∨ agreed) ∧ conform ∧ control
--@ 29596 29597 29598 | 已有法定违约时，可特定化未指定合格货但不能自行取回另一已交付批的条件 | 同一违约涉及两批，得知时出租人或供应商控制；取回限无司法程序
theorem routesAfterDefault (control peaceful : Prop) :
    (assignAfter True False True control ∧ ¬takeBack True False peaceful) ↔ control ∧ ¬peaceful := by
  simp [assignAfter, takeBack]
--@ 29531 29578 | 取消用语未明确放弃既有违约权利，另行书面无对价弃权还需签署并交付 | 只对比独立书面路径，完整弃权，非默示弃权结论
theorem waiverAfter (signed delivered : Prop) :
    ¬(False ∨ True ∧ signed ∧ delivered) ↔ ¬signed ∨ ¬delivered := by grind

-- Two independent hypotheticals using the same payment data. No acceptance before withholding.
--@ 29527 29577 | 计入一分选项费的错误使返还额由两千美元降至五百美元 | 家用其余条件齐，总支付二万五千美元，余租现值一万，已付二千五，正当停交，无约定或抵销
theorem pennyWitness :
    rebate (decide (2500000 ≤ 2500000)) 1000000 250000 = 5*200000 ∧
    rebate (decide (2500000+1 ≤ 2500000)) 1000000 250000 = 5*50000 := by decide
--@ 29527 29577 29573 | 同一选项错误导致返还低估时，若改在已接受且仅有D告知的独立场景，必同时误触发承诺独立 | 两种假设交易，不将未交付与已接受并为一案，融资其他条件齐
theorem linkedMistake (x o v paid : Nat)
    (h : rebate (decide (x+o ≤ 2500000)) v paid < rebate (decide (x ≤ 2500000)) v paid) :
    ¬finance True True False True (homeDeal x) ∧
    automatic (finance True True False True (homeDeal (x+o))) (homeDeal (x+o)) True := by
  obtain ⟨h₁,h₂,_⟩ := (optionLoss x o v paid).mp h
  exact (optionLock x o).mpr ⟨h₁,h₂⟩
--@ 29527 29577 29573 | 反方向不成立，分类错误可改变承诺独立性却未改变返还额 | 同样的消费金额边界，已付仅四百美元，两个独立场景
theorem reverseFails :
    (¬finance True True False True (homeDeal 2500000) ∧
     automatic (finance True True False True (homeDeal (2500000+1))) (homeDeal (2500000+1)) True) ∧
    rebate false 1000000 40000 = rebate true 1000000 40000 :=
  ⟨(optionLock 2500000 1).mpr (by decide),by decide⟩

end MA.Lease48
#print axioms MA.Lease48.band
#print axioms MA.Lease48.doubleFlip
#print axioms MA.Lease48.saleOnly
#print axioms MA.Lease48.shortWriting
#print axioms MA.Lease48.splitWriting
#print axioms MA.Lease48.forumSplit
#print axioms MA.Lease48.neitherFee
#print axioms MA.Lease48.burdenAndFee
#print axioms MA.Lease48.disclosureOnly
#print axioms MA.Lease48.optionLock
#print axioms MA.Lease48.extensionWithoutLock
#print axioms MA.Lease48.switchPoint
#print axioms MA.Lease48.notifyWrongParty
#print axioms MA.Lease48.financeWarranties
#print axioms MA.Lease48.pairedImplied
#print axioms MA.Lease48.oralDifference
#print axioms MA.Lease48.disclaimerBarrier
#print axioms MA.Lease48.sampleSurvival
#print axioms MA.Lease48.marking
#print axioms MA.Lease48.insuredAfterRisk
#print axioms MA.Lease48.shipmentGate
#print axioms MA.Lease48.supplierRisk
#print axioms MA.Lease48.insuranceGap
#print axioms MA.Lease48.casualtyPartition
#print axioms MA.Lease48.knownRecipient
#print axioms MA.Lease48.matchingException
#print axioms MA.Lease48.priorSubstitute
#print axioms MA.Lease48.wholeQuota
#print axioms MA.Lease48.failedRejection
#print axioms MA.Lease48.noInspection
#print axioms MA.Lease48.cureSplit
#print axioms MA.Lease48.inducedRevocation
#print axioms MA.Lease48.otherDefault
#print axioms MA.Lease48.deductionClass
#print axioms MA.Lease48.replevinOutside
#print axioms MA.Lease48.conformitySplit
#print axioms MA.Lease48.strictRefund
#print axioms MA.Lease48.optionLoss
#print axioms MA.Lease48.salesExcess
#print axioms MA.Lease48.fallback
#print axioms MA.Lease48.purchaseFallback
#print axioms MA.Lease48.dateReversal
#print axioms MA.Lease48.substituteEvidence
#print axioms MA.Lease48.netJudgment
#print axioms MA.Lease48.sameDayCredit
#print axioms MA.Lease48.sameCredit
#print axioms MA.Lease48.earlierTender
#print axioms MA.Lease48.artisanPriority
#print axioms MA.Lease48.fixtureGap
#print axioms MA.Lease48.fixtureBlock
#print axioms MA.Lease48.removable
#print axioms MA.Lease48.noStack
#print axioms MA.Lease48.extraYear
#print axioms MA.Lease48.discoveryDelta
#print axioms MA.Lease48.retractWindow
#print axioms MA.Lease48.differentLags
#print axioms MA.Lease48.routesAfterDefault
#print axioms MA.Lease48.waiverAfter
#print axioms MA.Lease48.pennyWitness
#print axioms MA.Lease48.linkedMistake
#print axioms MA.Lease48.reverseFails
