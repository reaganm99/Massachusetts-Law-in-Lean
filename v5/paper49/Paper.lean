import Std
namespace MA.Paper49

-- Article 3, selected screens only. Facts such as good faith are external.
def paper (unconditional fixed bearer order demand definite extra check optOut : Prop) :=
  unconditional ∧ fixed ∧ (bearer ∨ order ∨ check) ∧ (demand ∨ definite) ∧ ¬extra ∧ (check ∨ ¬optOut)
def unconditional (express governed externalTerms exemptReference : Prop) :=
  ¬express ∧ ¬governed ∧ (¬externalTerms ∨ exemptReference)
--@ 29609 29611 | 只引用外部担保品条款不妨碍无条件性，但若另明确受其他文书支配则失去该资格 | 仅针对普通指示票据，固定金额与确定日期具备，无额外承诺
theorem collateralReference (governed : Prop) :
    paper (unconditional False governed True True) True False True False True False False False ↔
    ¬governed := by simp [paper, unconditional]
--@ 29609 29613 29614 | 未列收款人、未列付款时间可同时满足持票人及见票两门槛，仍受显著排除语约束 | 非支票，固定金额，无其他障碍，不讨论未完成文书
theorem noPayee (excluded : Prop) :
    paper True True (False ∨ True ∨ False) False (False ∨ True) False False False excluded ↔
    ¬excluded := by simp [paper]
--@ 29609 29614 | 有特定收款人但无指示措辞兼有显著排除语，符合支票特别项时仍能过筛 | 其他形式条件满足，支票按独立要件识别
theorem checkCarveOut (check : Prop) :
    paper True True False False True False False check True ↔ check := by simp [paper]
def cleanStatus (holder value good regular noNotice mandatoryLegend : Prop) :=
  holder ∧ value ∧ good ∧ regular ∧ noNotice ∧ ¬mandatoryLegend
--@ 29609 29611 29633 | 法定保留抗辩声明不单独造成附条件，却可排除善意持票人特别地位 | 其他地位条件具备，限强制声明
theorem mandatoryLegend (legend : Prop) :
    (paper True True False True True False False False False ∧
     ¬cleanStatus True True True True True legend) ↔ legend := by simp [paper, cleanStatus]
--@ 29609 29611 | 样签人未副签可产生出票人抗辩，却不消灭旅行支票的无条件性 | 旅行支票其他定义及流通要素已具，不判抗辩对抗范围
theorem countersignature (signed : Prop) :
    (paper True True False True True False False False False ∧ (True ∧ ¬signed)) ↔ ¬signed := by simp [paper]
def issueDefense (issued conditional failed : Prop) := ¬issued ∨ conditional ∧ failed
def agreementDefense (admissible reliance sameTransaction modifies : Prop) :=
  admissible ∧ (reliance ∨ sameTransaction) ∧ modifies
--@ 29610 29622 | 交付附带条件已满足不排除另约抗辩，其仍要求另约关联及可举证 | 确有变更范围，仅比较两条抗辩入口
theorem separateAgreement (a r s : Prop) :
    (¬issueDefense True True False ∧ agreementDefense a r s True) ↔ a ∧ (r ∨ s) := by
  simp [issueDefense, agreementDefense]
--@ 29610 29611 | 交付所附外部条件失败与票面无条件性可并存 | 票面未附任何条件，不推论免除所有责任
theorem deliveryCondition (condition failed : Prop) :
    (unconditional False False False False ∧ issueDefense True condition failed) ↔ condition ∧ failed := by
  simp [unconditional, issueDefense]
def accountPayee (hasName : Bool) (named owner : Nat) := if hasName then named else owner
--@ 29615 | 账号与姓名并列时，删姓名才改换收款人的充要条件是姓名与账户权属不同 | 仅就确定持票人，数字表示身份标识
theorem accountConflict (named owner : Nat) :
    accountPayee true named owner ≠ accountPayee false named owner ↔ named ≠ owner := by simp [accountPayee]
def authorizedPayees (alternative ambiguous first second : Prop) :=
  ((alternative ∨ ambiguous) ∧ (first ∨ second)) ∨ (first ∧ second)
--@ 29615 29629 | 特别背书给两人，歧义推定选择式与明确共同式只在一人行动时产生差异 | 限两人，具备占有，行动指两位具名人各自实际参与
theorem ambiguityEffect (a b : Prop) :
    (authorizedPayees False True a b ∧ ¬authorizedPayees False False a b) ↔
    (a ∧ ¬b) ∨ (b ∧ ¬a) := by unfold authorizedPayees; grind
def negotiate (entire moved bearer endorsed : Prop) := entire ∧ moved ∧ (bearer ∨ endorsed)
def enforce (holder possession rights lost mistake : Prop) :=
  holder ∨ (possession ∧ rights) ∨ (¬possession ∧ (lost ∨ mistake))
--@ 29625 29627 29632 | 已完整交付并承继持票人权利可作为占有的非持票人执行，即使记名票缺背书尚未流通 | 非出票人、非汇款人，转让旨在给执行权；不判断抗辩
theorem transferNotNegotiation (rights : Prop) :
    (enforce False True rights False False ∧ ¬negotiate True True False False) ↔ rights := by
  simp [enforce, negotiate]
--@ 29627 29625 29629 | 即使空白背书转为持票人票据，部分转让仍阻断流通 | 签署人为持票人，交付只转部分票据权利，不否定普通受让权
theorem partialBlock (endorsement : Prop) : ¬negotiate False True True endorsement := by simp [negotiate]
--@ 29614 29629 29625 | 空白背书后再次特别背书，能否仅凭交付继续流通由最后背书性质决定 | 无后续记名人背书，无异常背书改变，非汇款人
theorem lastEndorsement (special : Prop) :
    negotiate True True (¬special) False ↔ ¬special := by simp [negotiate]
--@ 29628 29625 | 持票人以转担保权益作背书，即使不是一般转让背书，也可满足记名票持票人测试 | 仅认定受让人成为持票人，已转移占有，非部分转让
theorem securitySignature (ordinary security : Prop) :
    (negotiate True True False (ordinary ∨ security) ∧ ¬negotiate True True False ordinary) ↔
    security ∧ ¬ordinary := by unfold negotiate; grind
def shield (laterHDC pays good unaware : Prop) := laterHDC ∨ pays ∧ good ∧ unaware
--@ 29626 29637 | 受欺诈取得的流通仍可有效，付款人免责屏障与后手特别保护不同 | 另法允许撤销，付款人为非善意持票人，未讨论普通受让人继受
theorem rescissionShield (good unaware : Prop) :
    (shield False True good unaware ∧ ¬shield False False good unaware) ↔ good ∧ unaware := by simp [shield]
--@ 29627 29633 29637 | 未独立取得特别地位的继受人通过前手权利排除物权请求，取决于是否参与相关欺诈或违法 | 转让全部，前手有充分特别权利，除外法另核
theorem inheritedRights (fraud illegal : Prop) :
    (¬cleanStatus False True True True True False ∧ (True ∧ ¬(fraud ∨ illegal))) ↔
    ¬fraud ∧ ¬illegal := by unfold cleanStatus; grind
def conversion (covered applied received : Prop) := covered ∧ ¬(applied ∨ received)
--@ 29630 29663 | 限存入背书下不当购入导致侵占不意味着未获交付的记名人能起诉 | 非银行购买，未向背书人支付且用途不符，代理或共同收款人受交付也计
theorem standingApart (direct agent co : Prop) :
    (conversion True False False ∧ ¬(direct ∨ agent ∨ co)) ↔ ¬direct ∧ ¬agent ∧ ¬co := by
  unfold conversion; grind
--@ 29663 | 善意非存款行代理责任上限与原告权益上限叠加后，未付出款项何时再降低上限 | 票面推定未被反证，仅比较三重上限
theorem agentLimit (face interest retained : Nat) :
    min (min face interest) retained < min face interest ↔ retained < face ∧ retained < interest := by omega

def lostRoute (possessed entitled transferred seized unobtainable : Prop) :=
  possessed ∧ entitled ∧ ¬transferred ∧ ¬seized ∧ unobtainable
def judgmentScreen (route terms right protection : Prop) := route ∧ terms ∧ right ∧ protection
--@ 29632 29640 | 丢失前有占有与执行资格，因转让或合法扣押失占仍不能走遗失文书路径 | 限本版，无法合理取回，无错误付款返还
theorem lossOrigin (tr seized : Prop) :
    enforce False False False (lostRoute True True tr seized True) False ↔ ¬tr ∧ ¬seized := by
  simp [enforce, lostRoute]
--@ 29639 29640 | 已证票据条款与执行权仍有重复索偿保护的独立判决门槛 | 签名与其他证明均通过，无抗辩，保护由法院认定
theorem doubleClaim (prot : Prop) :
    (lostRoute True True False False True ∧ ¬judgmentScreen True True True prot) ↔ ¬prot := by
  simp [lostRoute, judgmentScreen]
--@ 29639 29636 29632 | 仅证明一般执行权不排除遗失或被盗抗辩 | 占有并享有持票人权利，义务人证明遗失或被盗，无其他抗辩，特别权利另判
theorem stolenDefense (special proof : Prop) :
    (enforce False True True False False ∧ ¬(¬special ∧ proof)) ↔ special ∨ ¬proof := by
  unfold enforce; grind
def payable (right real ordinary special : Prop) := right ∧ ¬real ∧ (¬ordinary ∨ special)
--@ 29636 29639 | 特别权利证明只在普通抗辩存在且无第一类抗辩时翻转测试 | 已出示、签名成立、无第三人抵销，特别权利覆盖全部
theorem decisiveStatus (real ordinary : Prop) :
    (payable True real ordinary True ∧ ¬payable True real ordinary False) ↔ ¬real ∧ ordinary := by
  unfold payable; grind
--@ 29633 29634 | 履行价值比例封顶与担保债务上限同时适用的算例，何者先收紧取决于未清债务与已履行价值的倍数 | 票面为承诺价值三倍，部分履行，担保人与义务人之间有适格抗辩，两上限并用为模型假设
theorem partialPerformance (promised performed debt : Nat) (h : performed < promised) :
    min (3*performed) debt < min (3*promised) debt ↔ 3*performed < debt := by omega
--@ 29634 29636 | 已到期未履行的抗辩与部分给值可并存，转受人抵减限起诉时尚欠额 | 价值按同单位计，假设另满足对原收款人的同交易抵减要件，非自动抵销
theorem partialRecoup (done due outstanding : Nat) (h : 0 < done) (j : done < due) :
    0 < done ∧ (outstanding - min outstanding (due-done) = 0 ↔ outstanding+done ≤ due) := by omega
def presumption (denied signerAction unavailable : Prop) :=
  denied ∧ ¬(signerAction ∧ unavailable)
--@ 29639 | 签名被具体否认时，主张有效者仍负举证责任而真实性推定消失还要求向签署人追责且其死亡或无能力 | 以签名有效性审理时点为准
theorem deniedSignature (s u : Prop) : ¬presumption True s u ↔ s ∧ u := by simp [presumption]
def signerExposure (clear named checkAccount protectedHolder contrary : Prop) :=
  ¬(clear ∧ named) ∧ ¬checkAccount ∧ (protectedHolder ∨ ¬contrary)
--@ 29644 29645 | 代理人自签虽未显身份，符合本人具名账户支票特例时不承担个人票据责任 | 有权签署，本人受约束，支票从被代理人账户支付
theorem accountException (h c : Prop) :
    ¬signerExposure False True True h c := by simp [signerExposure]
--@ 29645 29639 | 隐名被代理人的责任证明与代理人排除个人责任的证明可以并存 | 本人签名约束力由原告证明，代理人证明原当事人无个人担责意思，非无通知特别持票人
theorem twoBurdens (principal contrary : Prop) :
    (principal ∧ ¬signerExposure False False False False contrary) ↔ principal ∧ contrary := by
  simp [signerExposure]
--@ 29645 | 形式不清楚或未具名时，证明原当事人无意让代理人负责只改变普通相对人路径 | 无支票例外，代理有权，特别持票人无通知
theorem proofMatters (clear named : Prop) :
    (signerExposure clear named False True True ∧ ¬signerExposure clear named False False True) ↔
    ¬clear ∨ ¬named := by unfold signerExposure; grind
def organization (first second ratified : Prop) := (first ∧ second) ∨ ratified
--@ 29646 29644 | 组织要求双签而仅一人签字，默认无权与追认后有效须分开 | 仅缺第二签，第一签其他条件齐，假定追认有效，无其他例外
theorem missingSignature (ratified : Prop) : organization True False ratified ↔ ratified := by
  simp [organization]
def effective (good trigger sameName sameAccount : Prop) := good ∧ trigger ∧ (sameName ∨ sameAccount)
def presentDefense (impostor employee precluded : Prop) := impostor ∨ employee ∨ precluded
--@ 29647 29648 29660 | 冒名与雇员两路径都未同名签署，存入近似户名仍可能满足提示保证抗辩 | 真实受领人善意且符合身份，雇员有职责并欺诈背书，近似性外置，无其他失权
theorem accountName (imposter entrusted account : Prop) :
    presentDefense (effective True imposter False account)
      (effective True entrusted False account) False ↔ account ∧ (imposter ∨ entrusted) := by
  unfold presentDefense effective; grind
--@ 29648 29660 | 仅有接触权限不等于承担票据职责，即使同名也不足成立雇员抗辩 | 排除冒名及出票人失权，雇员身份和欺诈已给定
theorem accessOnly (account : Prop) :
    ¬presentDefense False (effective True False True account) False := by simp [presentDefense, effective]
def preclusion (careFailure substantial good eligible : Prop) := careFailure ∧ substantial ∧ good ∧ eligible
def discharged (fraud affected assent barred : Prop) := fraud ∧ affected ∧ ¬assent ∧ ¬barred
--@ 29649 29650 | 欺诈变造影响义务且未同意，受影响方自己失慎仍须有重大促成才阻止免责 | 相对人善意且符合身份，排除407(c)等其他路径
theorem alterationCare (failed causal : Prop) :
    discharged True True False (preclusion failed causal True True) ↔ ¬failed ∨ ¬causal := by
  unfold discharged preclusion; grind
--@ 29649 29660 | 出票人失权可支持提示保证抗辩，同时主张者自己的重大失慎又能打开损失分配入口 | 对失权与分担分别举证，仅限变造，其他条件满足
theorem sharedLoss (drawer payer cause : Prop) :
    let bar := preclusion drawer True True True
    (presentDefense False False bar ∧ (bar ∧ payer ∧ cause)) ↔ drawer ∧ payer ∧ cause := by
  dsimp [preclusion, presentDefense]; grind
def enforceAmount (incomplete : Bool) (original completed : Nat) :=
  if incomplete then completed else original
--@ 29620 29650 | 未授权填补空白与已完整后变造在受保护取得者路径产生不同金额恰因填入值不同 | 限善意有偿无通知、欺诈变造，原金额与填入金额均可量化
theorem completionAmount (a b : Nat) :
    enforceAmount true a b ≠ enforceAmount false a b ↔ a ≠ b := by simp [enforceAmount, ne_comm]
--@ 29620 29650 29649 | 仅证无权加字能建立变造，但未证明欺诈时不自动解除义务 | 影响义务的未完成文书，缺权由主张者证明，不判完成金额
theorem proofOfFraud (assent bar : Prop) : ¬discharged False True assent bar := by simp [discharged]

def late (breach identity sent : Nat) := max breach identity + 30 < sent
def balance (breach identity sent gross delayLoss : Nat) :=
  if max breach identity + 30 < sent then gross - delayLoss else gross
--@ 29659 29660 | 转让保证与提示保证的三十日通知同看知悉违约及保证人身份两项，错从违约单独起算会在哪些日期过早认迟 | 整数日，知悉均指有理由知道，第三十日可通知，收件法律判断外置
theorem premature (b i d : Nat) :
    (b+30 < d ∧ ¬late b i d) ↔ b+31 ≤ d ∧ d ≤ i+30 := by unfold late; omega
--@ 29659 29660 | 同一通知日，转让路径已迟而提示路径未迟的日期存在恰在两起算点严格有序时 | 独立适格保证案件，可有不同保证人，非同一债务
theorem splitDeadline (b i c j : Nat) :
    (∃ d, late b i d ∧ ¬late c j d) ↔ max b i < max c j := by
  unfold late
  constructor
  · rintro ⟨d,h⟩; omega
  · intro h; exact ⟨max c j + 30,by omega⟩
--@ 29659 29660 | 迟延并非当然全免，正责任被清零恰需迟延且所致损失至少覆盖责任 | 量化前已独立确定毛额，损失因果关系外置
theorem totalRelief (b i d gross loss : Nat) (h : 0 < gross) :
    balance b i d gross loss = 0 ↔ late b i d ∧ gross ≤ loss := by
  unfold balance late; split <;> omega
--@ 29659 29660 | 两者同日有理由知悉违约且同日通知，较晚知道身份不会减少扣除迟延损失后的余额 | 毛额和因迟延损失固定的敏感性测试
theorem identityMonotone (b i j d gross loss : Nat) (h : i ≤ j) :
    balance b i d gross loss ≤ balance b j d gross loss := by
  unfold balance; split <;> split <;> omega
--@ 29659 29660 29623 | 保证诉因自有理由知悉违约起算，晚知身份可使通知窗口晚于三年诉讼截止 | 截止周年日由外部日历给定，非分担或补偿特别规则；不认为通知能延展诉期
theorem separateClocks (b i expiry : Nat) (h : b+30 ≤ expiry) :
    (∃ d, expiry < d ∧ ¬late b i d) ↔ expiry < i+30 := by
  unfold late
  constructor
  · rintro ⟨d,g⟩; omega
  · intro g; exact ⟨expiry+1,by omega⟩
--@ 29659 29660 | 转让保证的实际损失封顶与付款人提示保证净额比较，后者较低恰因可回收额超过封顶后差额 | 等额支付，费用利损为零，出票人返还额不超支付，迟延前
theorem warrantyGap (face loss back : Nat) (h : back ≤ face) :
    face-back < min face loss ↔ face - min face loss < back := by omega
def transferBreach (unauthorized otherBadSignature : Prop) := unauthorized ∨ otherBadSignature
def presentationBreach (knew otherDefect : Prop) := knew ∨ otherDefect
--@ 29659 29660 | 出票签名无权而保证人不知时，转让的授权保证与提示的知悉保证结果分离 | 非承兑汇票，只比较出票签名项目，无追认或其他有效化
theorem signatureSplit (unauth knowsUnauthorized : Prop) :
    (transferBreach unauth False ∧ ¬presentationBreach knowsUnauthorized False) ↔
    unauth ∧ ¬knowsUnauthorized := by simp [transferBreach, presentationBreach]
def restitutionBar (takesGood value reliesGood changed : Prop) :=
  takesGood ∧ value ∨ reliesGood ∧ changed
--@ 29660 29661 | 善意给值受领人可阻却错误付款返还，却不当然免除提示保证责任 | 错认出票签名有权，另有提示保证违反，第三款不限制该救济
theorem warrantySurvives (good value breach : Prop) :
    (restitutionBar good value False False ∧ breach) ↔ good ∧ value ∧ breach := by
  unfold restitutionBar; grind
--@ 29661 29632 | 无偿受领仍可因善意信赖而变位阻却返还；实际追回后无占有人可有执行权 | 分别测试抗辩和实际追回的法律效果，不从无抗辩推断已追回
theorem postRecovery (changed recovered : Prop) :
    (¬restitutionBar True False True changed ∧ enforce False False False False recovered) ↔
    ¬changed ∧ recovered := by simp [restitutionBar, enforce]

def paidOut (entitled claim injunction exempt indemnity knownStolen knownWrong : Prop) :=
  entitled ∧ ¬(claim ∧ (injunction ∨ ¬exempt ∧ indemnity)) ∧ ¬(knownStolen ∧ knownWrong)
--@ 29670 29632 29637 | 明知第三人主张但无禁令或赔偿保证时，向有执行权的占有人付款，盗票例外还需两项明知 | 义务人付款，仅筛查本条，不等同收款人有所有权
theorem doubleKnowledge (s w : Prop) :
    paidOut (enforce True True False False False) True False False False s w ↔ ¬s ∨ ¬w := by
  unfold paidOut enforce; grind
--@ 29670 29609 | 本票式银行支票等三类排除赔偿保证分支恰在第三人权利可执行且无禁令、有赔偿保证时改变结果 | 对比普通票与法列三种支票，排除盗票分支
theorem checkIndemnity (claim injunction indemnity : Prop) :
    (paidOut True claim injunction True indemnity False False ∧
    ¬paidOut True claim injunction False indemnity False False) ↔
    claim ∧ ¬injunction ∧ indemnity := by unfold paidOut; grind
--@ 29631 29669 29672 | 重新取得后注销后续背书的明文后手效果，与普通解除的无通知保护出现差异的条件 | 分情景比较，限取消后续背书人责任，不抹去由背书产生的地位，未裁定规范优先
theorem subsequentHolder (special notified : Prop) :
    (True ∧ ¬(¬special ∨ notified)) ↔ special ∧ ¬notified := by grind
--@ 29621 29662 | 同负连带责任的一般分担路径遇被担保人向融通人追索时受排除，融通人付款方向保留偿还 | 纯双方结构，同一签署地位，付款人为其中一方，无另约
theorem recourseDirection (payerAccommodated : Prop) :
    ((True ∧ ¬payerAccommodated) ∧ ¬(True ∧ ¬(¬payerAccommodated))) ↔
      ¬payerAccommodated := by simp
def collection (unsatisfied insolvent unserved futile : Prop) :=
  unsatisfied ∨ insolvent ∨ unserved ∨ futile
def borrowed (available bankruptcy infancy incapacity : Prop) :=
  available ∧ ¬bankruptcy ∧ ¬infancy ∧ ¬incapacity
--@ 29662 29636 | 明确只担保收取且另三项均无时，主债务人破产状态可单独打开付款必要入口，但其破产免责不能仅由融通人援引 | 区分进入程序和获得免责，假定主债务人提出的是破产免责，其他抗辩保留
theorem insolvencyDistinction (proceeding available : Prop) :
    (collection False proceeding False False ∧ ¬borrowed available True False False) ↔ proceeding := by
  simp [collection, borrowed]
def bound (timely invite warning joined : Prop) := timely ∧ invite ∧ warning ∧ ¬joined
--@ 29624 29639 | 共同事实拘束的书面通知须兼有参加及不参加后果说明，及时收到且实际参加不触发缺席拘束 | 第三人负追偿责任，假设共同事实是争议签名有效性
theorem vouchedSignature (invite warning joined : Prop) :
    (bound True invite warning joined ∧ ¬bound False invite warning joined) ↔
    invite ∧ warning ∧ ¬joined := by simp [bound]

--@ 29659 29660 | 两份保证通知各在第43日给出，身份分别在第12和第13日才有理由知悉，只对前一笔按可归因损失减责 | 违约均第零日知悉，毛额均100，可归因损失输入40，非当然比例
theorem oneDayDifference :
    late 0 12 43 ∧ ¬late 0 13 43 ∧
    balance 0 12 43 100 40 = 60 ∧ balance 0 13 43 100 40 = 100 := by
  simp [late, balance]
--@ 29659 29660 | 同一通知日两笔相同正毛额与损失的保证，余额严格不同的充分必要边界 | 同日有理由知悉违约，无先后预设；仅把身份知悉日作为变量
theorem strictNotice (b i j d gross loss : Nat) (g : 0 < gross) (l : 0 < loss) :
    balance b i d gross loss < balance b j d gross loss ↔
    max b i + 30 < d ∧ d ≤ j+30 := by
  unfold balance; split <;> split <;> omega

end MA.Paper49
#print axioms MA.Paper49.collateralReference
#print axioms MA.Paper49.noPayee
#print axioms MA.Paper49.checkCarveOut
#print axioms MA.Paper49.mandatoryLegend
#print axioms MA.Paper49.countersignature
#print axioms MA.Paper49.separateAgreement
#print axioms MA.Paper49.deliveryCondition
#print axioms MA.Paper49.accountConflict
#print axioms MA.Paper49.ambiguityEffect
#print axioms MA.Paper49.transferNotNegotiation
#print axioms MA.Paper49.partialBlock
#print axioms MA.Paper49.lastEndorsement
#print axioms MA.Paper49.securitySignature
#print axioms MA.Paper49.rescissionShield
#print axioms MA.Paper49.inheritedRights
#print axioms MA.Paper49.standingApart
#print axioms MA.Paper49.agentLimit
#print axioms MA.Paper49.lossOrigin
#print axioms MA.Paper49.doubleClaim
#print axioms MA.Paper49.stolenDefense
#print axioms MA.Paper49.decisiveStatus
#print axioms MA.Paper49.partialPerformance
#print axioms MA.Paper49.partialRecoup
#print axioms MA.Paper49.deniedSignature
#print axioms MA.Paper49.accountException
#print axioms MA.Paper49.twoBurdens
#print axioms MA.Paper49.proofMatters
#print axioms MA.Paper49.missingSignature
#print axioms MA.Paper49.accountName
#print axioms MA.Paper49.accessOnly
#print axioms MA.Paper49.alterationCare
#print axioms MA.Paper49.sharedLoss
#print axioms MA.Paper49.completionAmount
#print axioms MA.Paper49.proofOfFraud
#print axioms MA.Paper49.premature
#print axioms MA.Paper49.splitDeadline
#print axioms MA.Paper49.totalRelief
#print axioms MA.Paper49.identityMonotone
#print axioms MA.Paper49.separateClocks
#print axioms MA.Paper49.warrantyGap
#print axioms MA.Paper49.signatureSplit
#print axioms MA.Paper49.warrantySurvives
#print axioms MA.Paper49.postRecovery
#print axioms MA.Paper49.doubleKnowledge
#print axioms MA.Paper49.checkIndemnity
#print axioms MA.Paper49.subsequentHolder
#print axioms MA.Paper49.recourseDirection
#print axioms MA.Paper49.insolvencyDistinction
#print axioms MA.Paper49.vouchedSignature
#print axioms MA.Paper49.oneDayDifference
#print axioms MA.Paper49.strictNotice
