import Std

namespace MA.Safeguards73

/- MA-RPO, assuming the organization negotiates contracts for a physician group.
   net is an exact whole-dollar amount after contractual adjustments.
   p counts distinct individuals over a complete 36-month interval. -/
def joins (risk : Bool) (net p : Nat) : Prop :=
  (25000000 ≤ net ∧ 15000 < p) ∨ risk

--@ 17807 17808 21484 | 在指定代表关系中，登记标准恰与法条小规模例外互补。年净收入正好两千五百万且人数超一万五时仍须登记，人数正好一万五则仅风险组织进入 | 限对同一医师组向付款人洽约的组织，两套收入与人数指标取相同事实。收入按前财年扣约定调整，人数为最近完整36个月独立患者。仅判断登记门槛，不推能签合同
theorem small (risk : Bool) (net p : Nat) :
    (¬ joins risk net p ↔ (p ≤ 15000 ∨ net < 25000000) ∧ risk = false) ∧
    (joins risk 25000000 p ↔ risk ∨ p ≥ 15001) ∧
    (joins risk net 15000 ↔ risk) := by
  unfold joins
  cases risk <;> simp <;> omega

--@ 17807 17808 21484 | 若重复就诊误作独立人头，在无风险、净收入达线时，误纳恰为人头未超线而总就诊超线。以风险资格独立触发者不受此错计影响 | 同一医师组，三十六个月内每位独立患者至少一次，extras 仅计同人的额外就诊。不扩张至第6.03(4)补充名录
theorem visits (risk : Bool) (net p extras : Nat) :
    (joins risk net (p+extras) ∧ ¬ joins risk net p) ↔
      risk = false ∧ net ≥ 25000000 ∧ p ≤ 15000 ∧ 15000 < p+extras := by
  unfold joins
  cases risk <;> simp <;> omega

def scopeOK (covered site data : Bool) : Prop :=
  covered → site → data

--@ 17806 17807 17809 19031 | 双报送框架下，若登记端只查本体地点而中心端查全部关联地点，联合义务不因登记端补列公司关联者而变。孤立本体检查恰在只由关联者服务且缺失地点资料时漏报 | 对已登记有年度义务的主体，只计本体与符合公司关联定义的实体，假定无其他关联者。固定6.04(5)(d)和§9(b)(iv)的其他服务点，排除其他条款已要求的设施与执业点。以两机关均认可的同份资料履行，无特别减免
theorem affiliates (due own related supplied : Bool) :
    let full := own || related
    let localNarrow := scopeOK due own supplied
    let center := scopeOK due full supplied
    ((localNarrow ∧ center) ↔ (scopeOK due full supplied ∧ center)) ∧
    ((localNarrow ∧ ¬ center) ↔ due ∧ own = false ∧ related ∧ supplied = false) := by
  simp [scopeOK]
  grind


def notices (atCenter atBoard : Bool) : Prop := atCenter ∧ atBoard

--@ 17806 17807 17809 19031 21483 | 同一份符合条件的其他机关资料，仅在被两路分别接受且内容齐备时才同时补足两路缺口。若只认可其中一路却据此结案，遗漏恰为另一条未有独立材料的义务 | 固定既登记又须年报的组织及一处共同必报地点，按登记手册认可与中心实际获取区分。已有独立资料情形逐路放行。不假定机关间共享必然完成或必须填报两次
theorem reuse (b c copy mb mc : Bool) :
    let board := b || (copy && mb)
    let center := c || (copy && mc)
    let joint := notices center board
    let merged := (b && c) || (copy && (mb || mc))
    ((merged ∧ ¬ joint) ↔ copy ∧
      ((mb ∧ mc = false ∧ c = false) ∨ (mc ∧ mb = false ∧ b = false))) ∧
    (joint → merged) := by
  simp [notices]
  grind

--@ 17806 17808 17809 19031 21483 | 初次登记证明的两年有效期并不把下一年度的两条报送要求一并推迟。若次年一月一日仍达标，沿用两年一报仅在登记未满24月且年报仍缺时漏查 | 限正常未暂停的登记组织，年度补报须经最高公司母体，报告期已届，有独立的章12C第9条年报要求、无缩简与免除。只比两年一次与逐年核实，不以缺报推出登记自动失效
theorem renew (risk : Bool) (net p age : Nat) (filed : Bool) :
    let normal := joins risk net p → filed = true
    let delayed := (24 ≤ age ∧ joins risk net p) → filed = true
    (delayed ∧ ¬ normal) ↔
      age < 24 ∧ filed = false ∧ (risk ∨ (net ≥ 25000000 ∧ p > 15000)) := by
  unfold joins
  grind

--@ 17806 17809 17810 19007 19031 | 在两个报告要求均适用、程序已完成并认定欠报情况下，仅审登记侧会漏发联合警告的充要条件是登记合规而中心仍有违项。中心在法定报告逾期后另有通知两机关的要求，不取决于实际处罚 | 按6.05(2)其他不符合957 CMR 11.00要求的情形。中心违规取已经独立认定的同一§9法定必报资料逾期，无减免。机关确认晚报与决定处罚分开，省略罚款不能消除晚报通知
theorem twoNotices (boardOK dataOK assessed : Bool) :
    let joint := ¬ (boardOK ∧ dataOK)
    let boardOnly := boardOK = false
    let toAgencies := dataOK = false ∨ assessed
    ((joint ∧ ¬ boardOnly) ↔ boardOK ∧ dataOK = false) ∧
    ((toAgencies ∧ assessed = false) ↔ dataOK = false ∧ assessed = false) ∧
    (boardOnly → joint) := by
  grind

--@ 17810 19007 | 仅取法定资料逾期，无正当事由，通知收讫后整周计算。将通知前两周也纳入每周上限会多算至多两周，且恰在已到第二周后多算五万美元 | 规定上限而非罚款下限，两处同一处罚路径不相加。经初审认定仍欠报且两条书面通知在同日到达，未在两周内另交材料，无中间部分周
theorem weekLimit (n : Nat) :
    let actual := 25000 * (n-2)
    25000*n - actual = 25000 * min n 2 ∧
    (25000*n - actual = 50000 ↔ 2 ≤ n) ∧
    (actual = 0 ↔ n ≤ 2) := by
  omega


/- Unresolved internal appeal. No response yet, or a timely written
   resolution upholding the restriction. Late letters and withdrawals
   deliberately lie outside this two-branch test. -/
inductive Reply where
  | waiting
  | upheld (sinceReceipt : Nat) (hasCopy : Bool)

def attached : Reply → Prop
  | .waiting => False
  | .upheld _ copy => copy = true

def writtenPath : Reply → Prop
  | .waiting => False
  | .upheld ago copy => ago ≤ 30 ∧ copy = true

def silence (expedite : Bool) (cal work : Nat) : Reply → Prop
  | .waiting => if expedite then 3 < work else 14 < cal
  | .upheld _ _ => False

def route (other expedited : Bool) (cal work : Nat) (r : Reply) : Prop :=
  other ∧ (writtenPath r ∨ silence expedited cal work r)

--@ 17699 17702 17706 17707 | 外审请求分书面维持与逾期未答两路。对所有人先强制附裁决书，后端虽保留超时但书，能过的恰只剩原书面一路。漏掉者恰为其他条件已满足、机关仍未作答且内部期限已过 | 组织内部拒绝或限制服务且争议未解。排保险人管辖、迟到书面答复与撤回。other含规定表格、签名和其余要求。结论仅为送交患者保护办公室核查的入口，未认定应作何实体裁决
theorem shield (ok rush : Bool) (d w : Nat) (r : Reply) :
    let withCopy := attached r ∧ route ok rush d w r
    (withCopy ↔ ok ∧ writtenPath r) ∧
    ((route ok rush d w r ∧ ¬ withCopy) ↔ ok ∧ silence rush d w r) := by
  cases r <;> simp [attached, route, writtenPath, silence] <;> grind

--@ 17697 17699 17702 17706 17707 | 普通案件于3月2日提出口头内申，3月16日第14日尚在期限。3月17日第15日仍无答复，表单其他项齐全，逾期入口开放。必填附件的替代系统仍拒收 | 2026年，无顺延，3月16日为周一。内申已由组织记载并交申请人副本，记录与裁决书不同。本人向患者保护办公室提出规定请求，排加急及其他障碍，假设机关已确认未及时答复
theorem noAnswer :
    ¬ route true false 14 10 .waiting ∧
    route true false 15 11 .waiting ∧
    ¬ (attached .waiting ∧ route true false 15 11 .waiting) ∧
    route true false 45 33 .waiting ∧
    ¬ route true false 45 33 (.upheld 31 true) := by
  simp [route, attached, silence, writtenPath]

--@ 17699 17702 17707 | 没有收到裁决就拿应答末日代替收到日，再套30日，会在第44日后拦下仍无答复的普通案件。已及时收维持函时，附件齐备者的30日只从收函日起算 | 暂不代入其他外部时限，只问所引收件规则是否直接提供起算点。长时间未答仍须另行联系核实，不推没有任何其他期限。不处理逾期后补发书面结论
theorem phantom (cal work lag : Nat) :
    let correct := route true false cal work .waiting
    let invented := correct ∧ cal ≤ 14 + 30
    (correct ∧ ¬ invented ↔ cal > 44) ∧
    (route true false cal work (.upheld lag true) ↔ lag ≤ 30) := by
  simp [route, silence, writtenPath]
  omega


def admitted (inside pays statutory outsider prescribed signed : Bool) : Prop :=
  inside ∧ pays ∧ statutory = false ∧ outsider = false ∧ prescribed ∧ signed

--@ 17693 17694 17695 17705 17706 17707 | 例外只解除无裁决书这一个阻挡。若把内部超期当作普遍免件，额外放行的正是欠缺规定表或授权签名的人。非本规则所指患者和属于保险人审查的问题不能靠超时转入此路 | 固定已核实的RBPO或ACO限制服务争议。inside为选择或获归入，pays为合格承保人替代支付合同，statutory仅指Medicare、Medicare Advantage或Medicaid，outsider仅指保险人权限。不推无其他申诉路径
theorem narrow (i p s o f a : Bool) :
    let base := i ∧ p ∧ s = false ∧ o = false
    let checked := admitted i p s o f a
    ((base ∧ ¬ checked) ↔ base ∧ (f = false ∨ a = false)) ∧
    (checked → s = false ∧ o = false) := by
  simp [admitted]
  grind

--@ 17699 17702 17706 17707 | 若单一路径对未答者也要求附件，取消内部逾期豁免对实际过件集合没有影响。保留独立人工入口后，变化恰在其他条件已满足且人工入口可达的逾期未答者，对及时有函者不变 | 只建模受理前路由，人工入口是假设的有效联系渠道，不预测机关如何裁决。以有函者路径为基准模拟规则变化，不主张历史上发生过撤销
theorem channel (ok human rush : Bool) (d w : Nat) (r : Reply) :
    let reach := attached r ∨ human
    let before := reach ∧ ok ∧ writtenPath r
    let after := reach ∧ route ok rush d w r
    (before → after) ∧ ((after ∧ ¬ before) ↔
        human ∧ ok ∧ silence rush d w r) := by
  cases r <;> simp [attached, route, silence, writtenPath] <;> grind

--@ 17695 17697 17699 17700 17707 | 内申先口头提出再由机构整理，误把整理日重启原申诉期限，会漏掉的无答时间窗恰位于原第14日之后到整理后第14日。已由复核人确认为加急的案件按营业日三天计算同样边界 | 正确时间从收到原申诉起，不从制作口头记录起。delay和elapsed按选定计数单位，复核人已判定类型。无其他延长期，不认定尚未制成记录可停止计时
theorem oral (fast : Bool) (elapsed delay : Nat) (hd : delay ≤ elapsed) :
    let cap := if fast then 3 else 14
    let original := elapsed > cap
    let reset := elapsed-delay > cap
    ((original ∧ ¬ reset) ↔ cap < elapsed ∧ elapsed ≤ cap + delay) ∧
    (reset → original) := by
  simp
  omega

--@ 17703 17708 17713 | 患者保护办公室以收到急件申请为拒绝通知的72小时起点，独立机构以收到分派为急件终局72小时起点，误改成收到外审申请会提前判逾期。若排序决定与分派同刻收件，24小时用满后仅余48小时 | 取患者保护办公室收到申请为零，独立机构同时收到分派与急审请求，机构已认定紧急；拒绝通知和急件审理为互斥路径。内外审加急认定分别归内部复核人和外部机构。不以内部决定替代外部决定
theorem clocks (assigned ordered final : Nat)
    (ho : assigned ≤ ordered) (hb : ordered ≤ assigned + 24)
    (hf : ordered ≤ final) :
    let due := assigned + 72
    ((final ≤ due ∧ ¬ final ≤ 72) ↔ 72 < final ∧ final ≤ 72 + assigned) ∧
    48 ≤ due - ordered ∧ due - ordered ≤ 72 ∧
    (due - ordered = 48 ↔ assigned + 24 = ordered) ∧
    (final ≤ due → final - ordered ≤ 72) := by
  omega


/- A bounded design comparison. A commission randomizes the agency;
   the agency then assigns a qualified, unconflicted individual.
   One candidate per agency in the example, and no replacement staff.
   Neither independence nor a particular distribution is inferred. -/
def available (allowedEntity fits regular prior prof family financial : Bool) : Bool :=
  allowedEntity && fits && regular && !(prior || prof || family || financial)

--@ 17694 17709 17710 17712 | 随机选机构前后有两层独立限制。仅查机构可缔约与专业匹配，漏判恰在唯一候选人曾参与先前决定、与当事人或拒绝环节参与者有任一禁列关联 | 每家只有一位候选，机构本身允许签约且无个案关联另作条件。fits含执业和同类专长，regular含通常处理相关事项。三类关联均按规章定义，非所有社会关系。只核最终配对可能性
theorem conflict (agency fits regular prior prof family money : Bool) :
    (agency ∧ fits ∧ regular ∧
       available agency fits regular prior prof family money = false) ↔
    agency ∧ fits ∧ regular ∧ (prior ∨ prof ∨ family ∨ money) := by
  simp [available]
  grind

--@ 17694 17710 17712 | 仅因临床审查人收过承保人就已提供服务的正常报酬就排除，会恰好错排没有其他冲突的这类人。但并存先前参与、受雇或独立财务关系时，报酬例外不恢复资格 | 固定机构合格且仅有一名适任临床人选。prior为曾参与相关拒绝，job为与涉及方受雇，other为禁止的其他金融利益。没有亲属或其他利益联系
theorem feeOnly (paid prior job other : Bool) :
    (available true true true prior job false other ∧
      available true true true prior job false (paid || other) = false) ↔
      paid ∧ prior = false ∧ job = false ∧ other = false := by
  simp [available]
  grind

def pick (a b coin : Bool) : Bool := a && (!b || coin)
def separate (a b c d u v : Bool) : Prop :=
  (∃ i, pick a b i = u) ∧ (∃ j, pick c d j = v)
def shared (a b c d u v : Bool) : Prop :=
  ∃ i, pick a b i = u ∧ pick c d i = v

--@ 17709 17710 17712 | 两件合资格外审、两个机构，按回避与人员约束先算各自名单。共用随机位与各取随机位后，任一人的可达机构均与单个名单相同，逐人看不见改变 | 假设每人至少有一家可用，真代表选甲，假代表选乙。只有一家时选该家，两家时按位选。以可达性比较两个假想机制。不声称机构实际算法或独立抽取有明文义务
theorem marginal : ∀ a b c d u v : Bool, (a ∨ b) → (c ∨ d) →
    ((∃ z, shared a b c d u z) ↔ (if u then a else b) = true) ∧
    ((∃ z, separate a b c d u z) ↔ (if u then a else b) = true) ∧
    ((∃ z, shared a b c d z v) ↔ (if v then c else d) = true) ∧
    ((∃ z, separate a b c d z v) ↔ (if v then c else d) = true) := by
  unfold shared separate
  decide

--@ 17709 17710 17712 | 共用随机位并且两案的甲乙顺序一致时，漏掉的联合分派恰好是两个名单都完整且结果不同的两种分派。只要任一案只剩一家，联合可行集相同 | 每机构每案仅一位合格候选，回避即可使一个格子不可用。相同次序、无容量上限、可同时处理。方案仅用作比较，不评价在某一特定规则下何者合法
theorem joint : ∀ a b c d u v : Bool, (a ∨ b) → (c ∨ d) →
    (shared a b c d u v → separate a b c d u v) ∧
    ((separate a b c d u v ∧ ¬ shared a b c d u v) ↔
      a ∧ b ∧ c ∧ d ∧ u ≠ v) := by
  unfold shared separate
  decide


/- Equal weight units, no stochastic assumption from the regulation itself. -/
def balanced (aa ab ba bb half : Nat) : Prop :=
  aa+ab=half ∧ ba+bb=half ∧ aa+ba=half ∧ ab+bb=half

--@ 17709 | 两人都能分给任一机构，逐人等频的全部联合计数由一个对角格固定。两个对角格相同，两个异格同为半数减对角格。因此分到不同机构的计数可从零到总数 | 分派计数针对同一两案的等权可能世界，非真实年度统计。half为每人分到甲或乙的世界数。等频强于只说随机，作为比较的共同前提。世界总数为两倍half
theorem coupling (aa ab ba bb half : Nat) :
    balanced aa ab ba bb half ↔
      (aa ≤ half ∧ bb = aa ∧ ab = half-aa ∧ ba = half-aa ∧
        ab+ba = 2*(half-aa)) := by
  unfold balanced
  omega

--@ 17709 | 在四倍正整数个等权世界，两个独立均匀抽取与同一均匀抽取均满足两个人各半。独立时分给不同机构占一半，共用时为零，反向共用时则为全部 | 两案名单均甲乙齐备，分派之间无容量或先后限制。只比较分派，不讨论审查结论或胜率。不假定随机条款授权指定共用算法
theorem fair (n : Nat) (hn : n > 0) :
    balanced n n n n (2*n) ∧
    balanced (2*n) 0 0 (2*n) (2*n) ∧
    balanced 0 (2*n) (2*n) 0 (2*n) ∧
    0 < n+n ∧ n+n < 2*n+2*n := by
  unfold balanced
  omega

--@ 17713 | 外审结论约束本次事项，但未来事项的相关事实重大改变与及时请求更正既有裁决的门槛彼此独立。仅以七日期限否定前者，会在事实已变且更正期过时漏掉前者 | 限同一申请人的未来新决定，有关因素发生重大变化。更正请求为有权者书面提出并已收到，错误是重大程序错误或裁决表面清楚的事实错误。主任仍有裁量，不承诺获准重审
theorem revision (changed proc clear : Bool) (day : Nat) :
    let correctable := day ≤ 7 ∧ (proc ∨ clear)
    let collapsed := changed = true ∧ correctable
    (changed = true ∧ ¬ collapsed ↔
      changed ∧ (7 < day ∨ (proc = false ∧ clear = false))) ∧
    ((correctable ∧ changed = false) ↔
      day ≤ 7 ∧ changed = false ∧ (proc ∨ clear)) := by
  grind


/- The numbering problem is treated as a source-resolution warning.
   A group long-term care certificate is not a solvency certificate.
   No entitlement is denied on the basis of an unresolved citation. -/
def shouldFlag (registration report network internal : Bool) : Prop :=
  registration ∨ report ∨ network ∨ internal

--@ 17806 17807 17809 19031 21483 39720 39729 | 已登记风险组织提供合格的偿付能力证明或获准豁免声明时，若按第176U章索引普通Certificate，会在没有团体长护险凭证时错判缺件。反向仅有团体凭证时也会误放。只换成176T风险证仍漏获准豁免 | 只核6.04(5)(i)申报项目。将两法定机关的176U转引标为待核，既不让长护险凭证顶替、也不宣称本项过关必满足两法。假设每件可用资料都已如实声明，排视同满足与其他文件
theorem kind (solvent waiver ltc : Bool) :
    let item := solvent ∨ waiver
    ((item ∧ ltc = false) ↔
        (solvent ∧ ltc = false) ∨ (waiver ∧ ltc = false)) ∧
    ((ltc ∧ ¬ item) ↔ ltc ∧ solvent = false ∧ waiver = false) ∧
    ((item ∧ solvent = false) ↔ waiver ∧ solvent = false) := by
  grind

--@ 19031 21483 39622 39603 39720 39729 | 同一组织在登记、中心申报、承保人风险合同、内部申诉四处均可能遇176U指向和凭证类型不合。只查登记后省略中心、风险合同和申诉三路，会错以为同号风险已解除。即使没有续办登记，年报或独立后续情形仍可触发警示 | 固定风险组织。reg为登记资料审查，report为已登记年报，contract为承保人新订或继续下行风险支付，appeal为内部程序设立审查。只有申诉(a)起首有此引文，未以缺号消除(c)段或其他独立权利。结论仅指引文审查，不指真实效力
theorem leftover (reg report contract appeal : Bool) :
    let before := shouldFlag reg report contract appeal
    let after := shouldFlag false report contract appeal
    ((before ∧ ¬ after) ↔
        reg ∧ report = false ∧ contract = false ∧ appeal = false) ∧
    ((after ↔ before) ↔ (reg → report ∨ contract ∨ appeal)) := by
  simp [shouldFlag]
  grind

--@ 39720 39722 17809 | 第176T章下的法定视同满足限特定合同、特定组织与偿付能力认证并存。把这项视同满足进一步作成已取得证或豁免声明，额外通过6.04(5)(i)文书检查的精确条件可判定 | 只取§3(a)已注册、与承保人或公费方接受下行风险的订立或续签。target代表符合9D或9E合同的整合或老年照护组织。只对照文字，不预断实际可否另证、保险部门是否豁免或其他规则的适用
theorem deemed (target certified actual waiver : Bool) :
    let lawOnly := target ∧ certified
    let evidence := actual ∨ waiver
    ((lawOnly ∨ evidence) ∧ ¬ evidence) ↔
      target ∧ certified ∧ actual = false ∧ waiver = false := by
  grind

--@ 39722 17809 | 豁免申请尚未获准时，不能以已申请作成已获准声明。获准后的书面转送则须书面发送给两机关，单路转送不能替代另一机构 | 只问已具备无显著下行风险论证的申请，假定没有实际证书、没有视同满足。获准不因申请而自动发生。转送合规按已履行向两方书面转送义务计，不以实际阅读或签收为额外条件
theorem waiver (applied granted hpc center : Bool) (hg : granted → applied) :
    ((applied ∨ granted) ∧ ¬ granted ↔ applied ∧ granted = false) ∧
    ((granted ∧ (hpc ∨ center) ∧ ¬ notices center hpc) ↔
       granted ∧ hpc ≠ center) ∧
    (granted → applied ∧ ((¬ notices center hpc) ↔
      hpc = false ∨ center = false)) := by
  unfold notices
  grind


--@ 17693 17694 17807 17809 39720 39722 21487 21488 | 两套定义互换的影响。申报范围内已拿豁免而未领证者，申报凭据项可陈述豁免，不能据此陈述已领证。把两类文件均作领证，增加的11.02文字入口恰为仅有豁免且无另一ACO路径者 | 限确受176T约束的组织，证、豁免均指有效状态且无历史领证歧义。ACO为已独立核实的认证事实，审查权另依§16。只验单个定义和证据，不以名单差异否定任何人的申诉权
theorem sameTerm (certificate waiver aco : Bool) :
    let declaration := certificate ∨ waiver
    let original := certificate ∨ aco
    let imported := declaration ∨ aco
    ((imported ∧ ¬ original) ↔ waiver ∧ certificate = false ∧ aco = false) ∧
    ((declaration ∧ ¬ original) → waiver ∧ ¬ aco) ∧
    (aco → (original ↔ imported)) := by
  grind

--@ 17693 17694 17707 21487 21488 39603 | 已核为ACO的组织，内部申诉计划、批准和新成员资料包是三项要求。只要有独立ACO身份，按风险组织错号把所有内部计划和外审入口一并抹去会漏掉不属付款人或原提供方审查的案件 | 一项模型判计划合规，另一项只问存在独立审查依据。假设最终决定、患者、其余表单条件均充分。§16(a)(8)与(b)中办公室受理和委员会建制职责分列。没有把范围外案件视为无救济
theorem backstop (aco plan approved packet payer provider rbpo : Bool) :
    let complies := aco → plan ∧ approved ∧ packet
    let localRoute := aco ∧ payer = false ∧ provider = false
    let mixed := localRoute ∨ rbpo
    ((aco ∧ plan ∧ ¬ complies) ↔ aco ∧ plan ∧ (approved = false ∨ packet = false)) ∧
    ((mixed ∧ ¬ rbpo) ↔ aco ∧ payer = false ∧ provider = false ∧ rbpo = false) := by
  grind

--@ 39603 17696 17697 | 未选代理时组织需提议联系患者保护办公室，办公室任命监察员仍有裁量。若强求患者书面出具申诉本身，错挡的恰含已经有效授权但口头提出者。若又以已提议联系代替告知选择权，仍欠一般通知 | 组织及申诉均在范围内。授权依法有效，形式要求已满足。限有权代表代申或患者本人，口头申诉转录寄副本另核，提议与实际联系、任命不等同
theorem advocate (chose offer informed oral repOK : Bool) :
    let support := informed ∧ (chose = false → offer = true)
    let receipt := repOK = true
    let paper := receipt ∧ oral = false
    ((offer ∧ ¬ support) ↔ offer ∧ informed = false) ∧
    ((informed ∧ ¬ support) ↔ informed ∧ chose = false ∧ offer = false) ∧
    ((receipt ∧ ¬ paper) ↔ repOK ∧ oral) := by
  grind

--@ 39603 17699 17700 | 假定内部审查完成与书面结果送交同日。紧急三日若比三营业日少算k天，前者已经限制同一行为时，再加入营业日条件完全不改变判断。只核营业日条件的差集为第一个界之后k天 | 仅在法条与规章均适用、内部复核人已认定紧急的事实下。用base保留法定期限折算，不断言周末或假日一律计入，亦不假定审查完成与送交必同时
theorem business (base k d : Nat) :
    (d ≤ base ∧ d ≤ base+k ↔ d ≤ base) ∧
    (d ≤ base+k ∧ ¬ d ≤ base ↔ 0 < d-base ∧ d-base ≤ k) ∧
    ((∀ n : Nat, n ≤ base+k → n ≤ base) ↔ k = 0) := by
  constructor
  · omega
  constructor
  · omega
  constructor
  · intro h
    have := h (base+k) (Nat.le_refl _)
    omega
  · intros; omega


/- 940 CMR 4.01, .05(3), (4), (7). A service has been supplied
   and separately charged to this resident. Coverage concerns the
   service, not mere insurance enrollment. -/
def extra (daily title : Bool) : Bool := !daily || !title
def narrowExtra (daily title : Bool) : Bool := !daily && !title

def countSeven (tag daily urgent prior : Bool) : Prop :=
  tag ∧ daily = false ∧ urgent = false ∧ prior = false

def anyCharge (tag daily personal urgent prior : Bool) : Prop :=
  daily ∨ personal ∨ countSeven tag daily urgent prior

--@ 16723 | 附加服务有两个独立的未包含条件。误把或当且，漏标集合精确为服务仅在一类保障之中，两边都含或两边都不含均不变 | 限4.01真正定义起始后的Additional Services及Social Security Act，固定长期照护机构已经提供的服务，daily为基本日费已含，title为第XVIII或XIX编至少其一已含。只检分类，不由分类推出收费许可
theorem extraXor (daily title : Bool) :
    ((extra daily title ∧ narrowExtra daily title = false) ↔ daily ≠ title) ∧
    (narrowExtra daily title → extra daily title) := by
  simp [extra, narrowExtra]
  grind

--@ 16723 16727 | 另收费时，第7项适用差异只剩一类。日费未含但项目保障已含、非紧急且没有事先书面请求时，错译会少报一项事由。分类层漏掉的另一类已被第7项自己的日费限制排除 | 取不在日费中为该项服务的必要限定。固定受规制主体向居民提供服务并另收费。urgent为急需的医疗服务，prior为居民、法定代表或最近亲的事先书面请求
theorem seventh (daily title urgent prior : Bool) :
    let good := countSeven (extra daily title) daily urgent prior
    let bad := countSeven (narrowExtra daily title) daily urgent prior
    ((good ∧ ¬ bad) ↔
      daily = false ∧ title ∧ urgent = false ∧ prior = false) ∧
    (bad → good) := by
  simp [countSeven, extra, narrowExtra]
  grind

--@ 16723 16727 | 第3、4、7项联合检查。若定义所用的项目保障均及于该居民，该次误译对任一账单是否命中至少一项都无影响。若区分项目与个人，误放条件是日费未含、项目已含而本居民未获该项保障、非紧急且欠事前书面请求 | 本题的true仅为三项中至少一项触发，非违法终局判断。第4项按for that resident，项目与个人是否同范围保留为参数。既不主张必有该类个人，也不涉及法定或合同上的其他禁止
theorem screened (daily title personal urgent prior : Bool) :
    let good := anyCharge (extra daily title) daily personal urgent prior
    let bad := anyCharge (narrowExtra daily title) daily personal urgent prior
    (bad → good) ∧
    ((good ∧ ¬ bad) ↔ daily = false ∧ title ∧ personal = false ∧
      urgent = false ∧ prior = false) ∧
    ((title → personal) → (good ↔ bad)) := by
  simp [anyCharge, countSeven, extra, narrowExtra]
  grind

--@ 16723 16727 | 将第7项的日费限定另取宽读，即便第7项覆盖到日费本已含的服务，与第3、4项合并的总判断也恒定。误译与正确译文各自都满足该性质 | 模拟修饰语范围变动，不选定哪一种为司法结论。固定实际另收款，依旧只比较三项汇总布尔值，不宣称解释变化不影响个别责任
theorem grammar (tag daily personal urgent prior : Bool) :
    anyCharge tag daily personal urgent prior ↔
      daily ∨ personal ∨ (tag ∧ urgent = false ∧ prior = false) := by
  simp [anyCharge, countSeven]
  grind


--@ 16723 16727 | 保障采用任一编纳入则算已含的读法。误把未包含于任一编写成至少一编未包含，新增的附加服务标记恰为日费中已含但只在一编覆盖的服务，另收款时这些情形仍由第3项独立触发 | 这是内部否定范围测试，和外层或误写成且分开。已提供且向该居民另收，未据此推定任何项目实际纳保
theorem nested (daily x18 x19 pers urg req : Bool) :
    let correct := extra daily (x18 || x19)
    let fused := extra daily (x18 && x19)
    ((fused ∧ correct = false) ↔ daily ∧ x18 ≠ x19) ∧
    (anyCharge correct daily pers urg req ↔ anyCharge fused daily pers urg req) := by
  simp [extra, anyCharge, countSeven]
  grind

--@ 16723 16725 | 长照设施参保协议下，持股正好10%的权利人或其雇员及实际管理人员路径可各自触发反歧视要求。只看直接持股且将门槛写成超过10%时，遗漏在管理人员或雇员路径有效以及正好到线处 | 受许可设施有Medicaid供应协议。取直接持有人的股份基点，staff为符合定义的持有人之受雇人或代理人，admin含有职务资格之管理人员及其代理或雇员。患者合格且确因支付来源受差别待遇，保持申请条件相同
theorem actors (bp : Nat) (staff admin : Bool) :
    let covered := 1000 ≤ bp ∨ staff ∨ admin
    ((covered ∧ ¬ bp > 1000) ↔
      bp = 1000 ∨ (bp < 1000 ∧ (staff ∨ admin))) ∧
    (bp > 1000 → covered) := by
  grind

--@ 16723 16725 | 慈善章程、宗教机构偏好均有同一限制。只要合格申请人受差别基于现有或未来Medicaid资格，任何一条偏好都不能单凭该条成为免责理由；不涉该因素也只是不被这一款所排除 | 限有供应协议且在定义内的管理者或持有人。两输入分别已满足4.03(5)(a)(b)其他条件。basis含有资格或没有资格。非基于来源的偏好也须核其他法，不判合法
theorem charter (faith charity basis : Bool) :
    let exception := (faith ∧ basis = false) ∨ (charity ∧ basis = false)
    ((faith ∨ charity) ∧ ¬ exception ↔ basis ∧ (faith ∨ charity)) ∧
    (basis → ¬ exception) := by
  grind

--@ 16723 16725 | 合格第三人以电话或书面请求入院表，邮寄与收到不能互换。若强求两个营业日内实际到达，会多判所有已及时寄发但运送时间超过剩余日数的情形 | 仅请求人已被授权、机构有Medicaid协议、主体符合定义，邮寄未遗失。非远程请求的立即提供另计。无其他交付规则
theorem postal (sent transit : Nat) :
    (sent ≤ 2 ∧ ¬ sent+transit ≤ 2) ↔
      sent ≤ 2 ∧ 2-sent < transit := by
  omega


def extended (stay : Nat) (sec : Nat) (repD : Bool) : Prop :=
  60 ≤ stay ∧ (sec = 1 ∨ (sec = 3 ∧ repD) ∨ (4 ≤ sec ∧ sec ≤ 6) ∨
      sec = 9 ∨ sec = 10 ∨ (12 ≤ sec ∧ sec ≤ 21))

--@ 16723 16728 | 第51条特种机构中，住满60日者才依特别入列获得列举的隐私与探视保护。以全院有一人满期代替本人满期，会把同院停留未满60天的另一人提前纳入该分支 | 仅取获许可的慢病或康复服务机构，两人均实际居住并同日开始各自服务，停留和服务天数一致。以4.06(1)为例，排除普通长照设施或其他独立保护，不推未满期者可被侵犯
theorem ward (stay other : Nat) :
    ((60 ≤ max stay other ∧ ¬ extended stay 1 false) ↔
      stay < 60 ∧ other ≥ 60) ∧
    (extended 60 1 false ∧ ¬ extended 59 1 false) := by
  unfold extended
  omega

--@ 16723 16728 | 特种机构住满60天后，4.06(1)与(3)(d)在特别清单，(2)与(3)(a)不在。把笼统的第3款整段读入，会把个人医生按该项纳入。列举机关代表仍受本人撤回同意约束 | 只对照检查时的隐私、已婚同住、个人医生与州监管机关代表四个入口，不论其他法定访问或同住权。repD只指规定的州机关代表，拒绝即时访问另无其他抗辩
theorem visitor (stay : Nat) (withdrawn : Bool) :
    (extended stay 1 false ↔ extended stay 3 true) ∧
    ¬ extended stay 2 false ∧ ¬ extended stay 3 false ∧
    ((extended stay 3 true ∧ withdrawn = false) ↔
       60 ≤ stay ∧ withdrawn = false) := by
  simp [extended]

--@ 16723 16728 | 两位已构成一般居民的配偶共同居住，拒绝同室在两人同意时才触发本项。逐位只看本人同意会在两人意见不同时给出彼此不一致的结论 | 普通长期照护机构、合法婚姻且同住该设施，排除只因特殊机构60日规则取得部分保护者。固定机构拒绝，判断4.06(2)主体和双方同意，不决定实际床位分配
theorem spouse (a b : Bool) :
    let jointRule := a ∧ b
    ((a ∨ b) ∧ ¬ jointRule ↔ a ≠ b) ∧
    ((a = true ↔ jointRule) ∧ (b = true ↔ jointRule) ↔ a = b) := by
  grind


/- Administrative annual review only. The source prints "5.15 CMR".
   The local-chapter reading is an explicitly conditional hypothesis.
   No operational provisions are translated here. -/
def review (clauseGone delegatesGone chief delegate : Bool) : Prop :=
  clauseGone = false ∧ (chief ∨ (delegatesGone = false ∧ delegate))

--@ 14391 14392 | 仅在8.04交叉号按本章理解时，若裁定只排除末尾指定人短语，主管本人完成的年度复审仍可计。裁掉指定短语所改变的恰为仅代表完成。若直接裁掉整个复审条则该条不能单独支持任何一方 | 原件正文为5.15 CMR 8.00，未擅改为515。假定效力裁判明确保留其他短语且无别项授权，全程仅问本条复审依据。非测试或实验程序，未主张真实裁判
theorem fragment (chief delegate : Bool) :
    ((review false false chief delegate ∧ ¬ review false true chief delegate) ↔
        chief = false ∧ delegate) ∧
    ((review false true chief delegate ∧ ¬ review true false chief delegate) ↔ chief) ∧
    ¬ review true true chief delegate := by
  simp [review]
  grind

--@ 14391 14392 | 同在本章内，别项被裁掉时仍逐年查合格复审者。误把整章关闭，会恰在两期各至少有主管或指定人实际完成时抹掉两期均有合格复审的结论 | 假定原印5.15意指该章。每期各一项复审事实，别项无关且裁判未触及8.04或8.05。只作效力隔离测试，不裁断年度采用哪个期间
theorem isolation (otherGone c1 g1 c2 g2 : Bool) :
    let kept := review false false c1 g1 ∧ review false false c2 g2
    let blanket := review otherGone false c1 g1 ∧ review otherGone false c2 g2
    ((kept ∧ ¬ blanket) ↔ otherGone ∧ (c1 ∨ g1) ∧ (c2 ∨ g2)) ∧
    (blanket → kept) := by
  simp [review]
  grind

--@ 14391 | 年度复审频率敏感性。连续两年各完成一次，月份位置分别x与y。两年内任意连续12个月均含一次复审恰在第二年月份不晚于第一年。分年核对不会区分这两类 | 假定原印指本章，两个均由授权者完成。零到十一为年内月份，月度离散且只计完全落在两年的窗口。不把滚动12月或自然年任何一种宣称为唯一法定口径
theorem annual (x y : Nat) (hx : x < 12) (hy : y < 12) :
    (∀ t : Nat, t ≤ 12 →
        (t ≤ x ∧ x < t+12) ∨ (t ≤ 12+y ∧ 12+y < t+12)) ↔ y ≤ x := by
  constructor
  · intro h
    have := h (x+1) (by omega)
    omega
  · intros; omega


/- Application evidence and the municipal adoption fact are different. -/
def permitPaper (plan date official owner : Bool) : Prop :=
  plan ∧ date ∧ official ∧ owner

--@ 17404 17405 44761 | 把所在地确已采纳当成申请书已填妥，会在已采纳但欠日期、欠正式说明、欠所有人或主管机关同意说明任一时漏查。工作详案不能代替这三类资料 | 限当地采纳§73A的修复计划，分析§41.01(3)申请及§41.02表一第3与7项附件、填表说明。plan为详细方案已按表提交，其他栏目齐全。不由缺资料判断地方未采纳、排除补正或决定许可结果
theorem adoption (plan date statement owner adopted : Bool) :
    let short := plan ∧ adopted
    let both := adopted ∧ permitPaper plan date statement owner
    ((short ∧ ¬ both) ↔ plan ∧ adopted ∧
      (date = false ∨ statement = false ∨ owner = false)) ∧
    (both → short) := by
  unfold permitPaper
  grind

--@ 17404 17405 44761 | 填表所需1885年之前数量，误计1885年当年的差额恰为当年数量。该数量的差异不替代实际法定例外所需的团体支持、教育取向、专业指导条件 | 只核表上计数，非批准条件。拟移走纪念物作修复或复制，当地已采纳且其他适用法规另行通过。团队条件不由墓碑年代或填表齐备推出
theorem memorial (before atCut later : Nat) (community education directed : Bool) :
    (before + atCut - before = atCut) ∧
    (before = before + atCut ↔ atCut = 0) ∧
    ((before > 0 ∧ ¬ (community ∧ education ∧ directed)) ↔
       before > 0 ∧ (community = false ∨ education = false ∨ directed = false)) ∧
    (before + atCut + later = before ↔ atCut = 0 ∧ later = 0) := by
  grind


/- Compare scope clauses and statutory conditions. No modification
   recommendation and no inference of lawful operation. -/
def way (publicRoad statutory dedicated park : Bool) : Prop :=
  publicRoad ∨ statutory ∨ dedicated ∨ park

def height (four : Bool) (gross change : Nat) : Prop :=
  four ∧ gross ≤ 10000 ∧ 200 < change

--@ 14855 14856 14857 27847 28120 | 四驱能力、原厂总重额定值和第1条的道路范围共同限定规章所述对象。若只认公共公路，会漏掉依法开设的私道、供公众使用的奉献道路和公园管理机关控制的道路中符合其余门槛者 | 只审6.01与6.02所声明的范围。总重单位磅，变动为相对原厂基准上下绝对差的百分之一英寸，原厂额定而非实际称重。§7P法定范围单独保留，不判改装或通行许可
theorem privateWay (four publicRoad statutory dedicated park : Bool) (g d : Nat) :
    let full := height four g d ∧ way publicRoad statutory dedicated park
    let reduced := height four g d ∧ publicRoad
    ((full ∧ ¬ reduced) ↔
      four ∧ g ≤ 10000 ∧ d > 200 ∧ publicRoad = false ∧
      (statutory ∨ dedicated ∨ park)) ∧ (reduced → full) := by
  unfold height way
  grind

--@ 14855 14856 14857 28120 | 四驱限制不能写回法条的机动车范围。法定阈值命中而规章所指对象未命中，差在驱动能力。将重量上端改成严格小于同时把高度强改为含端点，分别在重量和高度边界各引入一种错误 | 固定法定道路上的同类机动车。只核原厂总重额定值与变动幅度及四驱能力，不审处罚、技术允差、通行资格或其他特则
theorem boundary (g d : Nat) (four : Bool) :
    let gl := g ≤ 10000 ∧ d > 200
    let rule := height four g d
    let altered := four ∧ g < 10000 ∧ 200 ≤ d
    ((gl ∧ ¬ rule) ↔ gl ∧ four = false) ∧
    ((rule ∧ ¬ altered) ↔ four ∧ g = 10000 ∧ 200 < d) ∧
    ((altered ∧ ¬ rule) ↔ four ∧ g < 10000 ∧ d = 200) := by
  unfold height
  grind


def shop (bond own access clean tools : Bool) (lengthExtra widthExtra : Nat) : Prop :=
  bond ∧ (own ∨ access) ∧ clean ∧ tools ∧ lengthExtra ≥ 10 ∧ widthExtra ≥ 5

--@ 14739 14740 34373 | 二类经销商可有自维修场地，也可证明有权使用一处合格场地。只承认前者，会排除已具足担保和场地条件的外部使用安排。两种安排均不能弥补缺乏必要设备 | 仅取二类发证或续证的必要条件，固定同一候选场地，长宽净余量单位英尺，封闭、专用及整洁已核，bond含等价财力证明。不判最终发证，不将外包等同于转移保修责任
theorem vendor (bond own access clean tools : Bool) (l w : Nat) :
    let valid := shop bond own access clean tools l w
    ((valid ∧ ¬ shop bond own false clean tools l w) ↔
       bond ∧ own = false ∧ access ∧ clean ∧ tools ∧ l ≥ 10 ∧ w ≥ 5) ∧
    (tools = false → ¬ valid) := by
  unfold shop
  grind

--@ 14739 14740 34373 | 若自维场地与借用场地分别仅有一维达标，将两者的最大净空拼成一处会误过。假设两处均可使用，错误恰在两处长宽交叉不合的两种情形 | 明确假定同一最大待修车辆，两个候选分别有封闭专用区域，其他条件均满足，一处须同时容纳该车。单位英尺。只核同一维修区条件
theorem splitShop (a b c d : Nat) :
    ((10 ≤ max a c ∧ 5 ≤ max b d) ∧
        ¬ ((10 ≤ a ∧ 5 ≤ b) ∨ (10 ≤ c ∧ 5 ≤ d))) ↔
      (10 ≤ a ∧ b < 5 ∧ c < 10 ∧ 5 ≤ d) ∨
      (a < 10 ∧ 5 ≤ b ∧ 10 ≤ c ∧ d < 5) := by
  omega

--@ 14718 14719 28257 | 恢复原运行状态的全损车与失窃找回的全损车均有申请义务。若仅以修复标题范围筛选，会漏掉只有失窃找回事实的一侧。反过来从12.02的every vehicle扩至普通过户也超出了12.01所述场景 | 固定所有人、证书申请，restored含法定重建且恢复原状。比较12.01明确描述的修复场景与法定申请入口，不把规章未另列的找回车排除在法律检查之外。ordinary表示确无两种事实
theorem scopeTitle (restored stolen ordinary : Bool)
    (h : ordinary → ¬ (restored ∨ stolen)) :
    let request := restored ∨ stolen
    let under := restored = true
    ((request ∧ ¬ under) ↔ stolen ∧ restored = false) ∧
    (ordinary → ¬ request ∧ ¬ under) := by
  grind

--@ 14718 14719 28257 | 限修复全损车的办证检查。只见法条部分号码检查而忽略规章的里程表义务会漏掉缺里程读数检查的案。检查满意和文件、费用全部收齐才同时命中法条发证句 | 取已呈交的一辆修复车，核验车辆识别号与里程表读数的行政要求。satisfactory为官方已判断检查满意，非仅凭这两项推出。发证句不推检查结果代表道路安全
theorem restore (vin odometer satisfactory docs fees : Bool) :
    let inspected := vin ∧ odometer
    let issue := satisfactory ∧ docs ∧ fees
    ((vin ∧ ¬ inspected) ↔ vin ∧ odometer = false) ∧
    ((satisfactory ∧ ¬ issue) ↔ satisfactory ∧ (docs = false ∨ fees = false)) := by
  grind


def pupilUse (count days : Nat) (urgent staff : Bool) : Prop :=
  count ≤ 8 ∧ ¬ (urgent ∧ days ≤ 5) ∧ staff = false

--@ 14764 14767 28099 28105 | 受雇接送下，八名乘客边界与紧急代用五日边界控制额外季检。仅按人数会多纳临时紧急替代者或特定人员例外。即便第7D条例外，也不能据此免除独立的普遍检查 | 固定有偿学生接送的其他要件。staff为第7D条例外全部事实成立的非固定路线教师等情形，在固定线路上取假。司机不计，排除其他车辆分类。结论限两次附加检查，不处理安全带或行驶许可
theorem pupil (count days : Nat) (urgent staff : Bool) :
    ((count ≤ 8 ∧ ¬ pupilUse count days urgent staff) ↔
        count ≤ 8 ∧ ((urgent ∧ days ≤ 5) ∨ staff)) ∧
    ¬ pupilUse 8 5 true false ∧ pupilUse 8 6 true false := by
  simp [pupilUse]
  grind

--@ 14764 14765 14767 28099 | 每学年两次合适数量不能替代一秋一冬及现行年检证。恰好两次都落在许可月份却同季，或缺年检证，都会错过一项独立门槛 | 同一7D车辆已在有许可站检查。秋季为十月或十一月，冬季为次年二月或三月，两次均在这四个月内。只问检查安排和证件，排除笔误类瑕疵
theorem seasonal (fall winter : Nat) (valid : Bool) (total : fall + winter = 2) :
    let ok := fall ≥ 1 ∧ winter ≥ 1 ∧ valid
    (¬ ok ↔ fall = 2 ∨ winter = 2 ∨ valid = false) ∧
    (ok ↔ fall = 1 ∧ winter = 1 ∧ valid) := by
  grind

--@ 14830 14831 14832 28099 | TNC首检须在下一次年度检查与取证满12月中较早者。只看12个月会错过前者先到；同次办理不把两种检查互换。仅凭已办年检结案时还需核TNC检查和资质 | 仅取在本州登记、已有有效证贴和注册、车牌齐备的通常情况。nextDate和current为从取证日算按同日历日相隔整月，current表示提交TNC检查日。只核最迟时点与实际完成，不判提前办理能否代替同次检查
theorem network (nextDate current : Nat) (extraDone licensed : Bool) :
    let limit := min nextDate 12
    let trueCheck := extraDone ∧ licensed ∧ current ≤ limit
    ((current ≤ 12 ∧ ¬ trueCheck) ↔
      current ≤ 12 ∧ (extraDone = false ∨ licensed = false ∨ nextDate < current)) ∧
    (nextDate < 12 → ¬ (extraDone ∧ licensed ∧ 12 ≤ limit)) := by
  grind


/- Agency review, not a new fixed meaning for "regularly". -/
def reviewFiled (years : Nat) (issued factors : Bool) : Prop :=
  years ≤ 12 ∧ issued ∧ factors

--@ 9596 22344 22313 32627 | 239 CMR主管会定期复审，明引第5A条。首轮即使在最终颁布后12年内完成，若只做行业年度报告而漏小企业影响说明或应考虑因素，仍缺该项法定程序 | 只取一般适用且不触及排除的最终规章，视复审和影响说明在同日，年份按颁布周年。行业年报指第85条规定的年报，不是§5A说明。不设每年均须重审
theorem reports (year : Nat) (industry filed allSix : Bool) :
    (industry ∧ year ≤ 12 ∧ ¬ reviewFiled year filed allSix) ↔
      industry ∧ year ≤ 12 ∧ (filed = false ∨ allSix = false) := by
  unfold reviewFiled
  grind

--@ 9850 22344 22313 32548 | 验光主管会的复审句没有写明数年，依其法定制规权与一般法合看仍有首轮12年外限。若把自定定期周期N当成唯一外限，漏查年份为12之后至N；反向强塞更短周期也可能多判 | 固定一般执业规章、未属排除项，最终发布起按周年，六项影响说明已满足。只比较第5A条数值上限，非把定期二字耗尽为十二年或断言机关有N年周期
theorem regular (year n : Nat) :
    let upper := reviewFiled year true true
    ((year ≤ n ∧ ¬ upper) ↔ 12 < year ∧ year ≤ n) ∧
    ((upper ∧ n < year) ↔ n < year ∧ year ≤ 12) ∧
    ((∀ t : Nat, t ≤ n → reviewFiled t true true) ↔ n ≤ 12) := by
  simp [reviewFiled]
  constructor
  · omega
  constructor
  · omega
  constructor
  · intro h
    exact h n (Nat.le_refl _)
  · intros; omega

--@ 9596 9850 22344 | 两会不能共享复审次数充数。即使每会有各自独立发布基准，合并按最早基准只检查一次会错判第二会仍在期限的情形 | 假设两项分别由各自主管会复审，第二项晚k整年发布，复审在同年同日，说明齐全，比较按同一较早最终日计算与分别计算的第二项判定
theorem shifted (elapsed k : Nat) (h : k ≤ elapsed) :
    (reviewFiled (elapsed-k) true true ∧ ¬ reviewFiled elapsed true true) ↔
      12 < elapsed ∧ elapsed ≤ 12+k := by
  simp [reviewFiled]
  omega


/- Source of rulemaking, reporting, intervention and retaliation review. -/
--@ 14950 14955 14958 21513 | 双机关共同制规、示范政策和报告表批准分别核实。仅见同一机关做完三件事，不足以说明共同要求满足。只有培训职责由委员会单列，不能把单列结构回填三项联合事务 | 两行分别代表POST与市警培训委员会。三项输入是各自在同一程序内参与制规、共同示范政策和核准同一报告表的事实，不是任意独立文本。仅核参与主体，不认证制规效力
theorem roles (p1 p2 p3 t1 t2 t3 trained : Bool) :
    let joint := (p1 ∧ t1) ∧ (p2 ∧ t2) ∧ (p3 ∧ t3)
    let one := (p1 ∧ p2 ∧ p3) ∨ (t1 ∧ t2 ∧ t3)
    ((trained ∧ one ∧ ¬ joint) ↔
      trained ∧ (((p1 ∧ p2 ∧ p3) ∧ (t1 = false ∨ t2 = false ∨ t3 = false)) ∨
        ((t1 ∧ t2 ∧ t3) ∧ (p1 = false ∨ p2 = false ∨ p3 = false)))) ∧
    (joint → one) := by
  grind

--@ 14954 14955 21513 | 当场目击超出合理限度的实际行为，与仅有尝试不同。介入会造成迫切伤害时，介入例外不等于向主管报告例外。把二者共用危险开关会漏掉的报告恰是实际行为且有危险 | 当事人均在适用范围内，既存事实由外部认定。danger只指介入会给本人或可识别他人造成迫切伤害。只比所引文字触发，不据未触发断言无其他报告义务
theorem observe (actual attempt danger : Bool) :
    let intervene := (actual ∨ attempt) ∧ danger = false
    let report := actual = true
    ((report ∧ ¬ intervene) ↔ actual ∧ danger) ∧
    ((intervene ∧ ¬ report) ↔ attempt ∧ actual = false ∧ danger = false) := by
  grind

--@ 14955 21513 | 截止下班仍须尽快报告。若最早合理时点更早，只按下班审核会放过二者之间迟报。对实施报复的立即报告要求还覆盖有意报告或应报而未报的人 | earliest为外部给定的可行时点且不晚于下班。固定目击者、无介入行为并确有针对该人报复，只检对应报告条款。立即报告责任、反报复制度与可能撤证分开
theorem retaliation (first sent finish : Nat) (h : first ≤ finish) (hf : first ≤ sent)
    (made intends required : Bool) :
    ((sent ≤ finish ∧ sent ≠ first) ↔ first < sent ∧ sent ≤ finish) ∧
    (((made ∨ intends ∨ required) ∧ made = false) ↔
       made = false ∧ (intends ∨ required)) ∧
    (sent = first → sent ≤ finish) := by
  grind


/- Page 4 of the filed 972 CMR 1.00 PDF displays two thirds.
   The extracted token "b" is preserved in the fixed text, not a bound. -/
def amends (members present yes : Nat) : Prop :=
  4 ≤ present ∧ 2*members ≤ 3*yes

--@ 18099 18101 | 四人开会门槛与修订程序规则的成员三分之二门槛并列。误用出席者作分母只会多过，不会少过，差集为已满开会人数但赞成数落在两个门槛之间 | 972 CMR 1.05第4实体页显示⅔，字层b原样保留。members按委员会成员总数作条件解释，假定席位无争议、四人为现用法定开会数，排其他特别立法。不判断修订已生效
theorem quorum (members present yes : Nat)
    (hp : present ≤ members) (hy : yes ≤ present) :
    let wrong := 4 ≤ present ∧ 2*present ≤ 3*yes
    (amends members present yes → wrong) ∧
    ((wrong ∧ ¬ amends members present yes) ↔
      present ≥ 4 ∧ 2*present ≤ 3*yes ∧ 3*yes < 2*members) ∧
    (amends members present yes → 2*members ≤ 3*present) := by
  unfold amends
  omega

--@ 18099 18100 18101 | 四人出席，其中一人为原决定所属镇的委员，申诉事项计入法定出席但不能表决。不得把该项排除机械套用于另案修订；引入虚构出席投票分母会再改变改章判断 | 假定总员额为六、无临时替代、另案修订四人均可投。申诉程序与修订案分开举例，不假定该镇委员可对原申诉表决。例示人数不是实证在任名单
theorem voteCase :
    let present := 4
    let appealVoters := present - 1
    appealVoters < 4 ∧ 4 ≤ present ∧
    3 * 3 ≥ 2 * present ∧ ¬ amends 6 present 3 ∧ amends 6 present 4 ∧
    3*2 ≥ 2*appealVoters ∧ 3*2 < 2*present := by
  simp [amends]

--@ 14106 14117 | 生效日当天适用旧存货过渡条，但两项先行事实均严格早于当日，另有上年同期可比数量要求。若仅核交易日，会多计日期或可比性欠缺的项目 | 限批发商或零售商既有库存，2006 c.140 §§2、5。日序同一非负纪元，cut指2008年1月1日。stamp及purchase代表可证明的日期，另排联邦排除。原字层exiting与14.01及制定法existing对读，仅问历史例外，不推交易许可
theorem existing (cut sale stamp purchase : Nat) (comparable : Bool) :
    let qualifies := cut ≤ sale ∧ stamp < cut ∧ purchase < cut ∧ comparable
    ((cut ≤ sale ∧ ¬ qualifies) ↔
      cut ≤ sale ∧ (cut ≤ stamp ∨ cut ≤ purchase ∨ comparable = false)) ∧
    (sale = cut → (qualifies ↔ stamp < sale ∧ purchase < sale ∧ comparable)) := by
  grind


/- Two labels can overlap. The exclusion uses a named label, not its
   imagined complement. This is a textual eligibility test only. -/
def forProfit (taxExempt chapter180 : Bool) : Prop :=
  taxExempt = false ∨ chapter180 = false

def grantPass (taxExempt chapter180 systemForProfit : Bool)
    (price median trainees beds : Nat) : Prop :=
  ¬ forProfit taxExempt chapter180 ∧ systemForProfit = false ∧
    price ≤ median ∧ 100*trainees < 25*beds

--@ 17798 17799 21942 | 按规章文义把非营利的and/or取包容或，则两标签同时成立恰为免联邦所得税与按180章第3条设立仅满足一项。法条排除营利医院，不能用具有非营利标签替代未触发排除 | 只判两定义的字面交集。申请人已是急性医院，例示逻辑不声称四组合均实际存在。系统属性、教学与相对价另核，不判现实发放
theorem labels (exempt formed : Bool) :
    ((exempt ∨ formed) ∧ forProfit exempt formed ↔ exempt ≠ formed) ∧
    ((¬ forProfit exempt formed) ↔ exempt ∧ formed) := by
  unfold forProfit
  grind

--@ 17798 17799 21942 | 固定所有RFP发布时数据，误以非营利标签为准而多过的恰为两项身份事实有且仅有其一、无营利集团、相对价未超中位、实习及住院培训折合未达到每百床25人。价等于中位与教学等于阈值不同 | 限委员会与中心认定一致，床位数为正，FTE取整数子域，价格采用共同比例整数，无加权舍入。不保证申请完备或中选
theorem hospital (exempt formed group : Bool) (price med fte beds : Nat) (hb : 0 < beds) :
    let alt := (exempt ∨ formed) ∧ group = false ∧ price ≤ med ∧
      100*fte < 25*beds
    ((alt ∧ ¬ grantPass exempt formed group price med fte beds) ↔
       exempt ≠ formed ∧ group = false ∧ price ≤ med ∧ 4*fte < beds) ∧
    grantPass true true false med med 0 beds ∧
    ¬ grantPass true true false med med 25 100 := by
  unfold grantPass forProfit
  grind

--@ 17797 17803 17804 16417 16422 | 两机关规则共同适用时，获选通知和委员会签约不当然排除尚未归档的缺口。资格与申请完备、评选、签约及归档各是独立检查。按章而非只追5.08列出的号码，才找到现卷归档要求 | 限普通州拨款，合同已签指全部适用合同文本均合规签署。排附带小额、指定款和跨部门交易。审查为付款前若干必要门槛，第2.06(1)对细目编号的内部转引另待核，未把满足视为应支付
theorem paperwork (qualified complete selected executed filed : Bool) :
    let award := qualified ∧ complete ∧ selected
    let hpc := award ∧ executed
    let both := hpc ∧ filed
    ((hpc ∧ ¬ both) ↔ qualified ∧ complete ∧ selected ∧ executed ∧ filed = false) ∧
    ((award ∧ ¬ both) ↔ award ∧ (executed = false ∨ filed = false)) := by
  grind

--@ 17797 16421 21942 | 仅由指定对象不能推出不裁量。普通拨款中若数额仍凭申请确定就仍有竞争要求。即使把小额例外读为免去会计主管一般竞争要求，本基金仍有法条独立竞争义务，免去一般条件对总判断不产生影响 | 以本基金§2GGGG(d)年度竞争拨款为前提。指定对象、金额裁量和小额豁免仅是一般规则的压力测试，不断言本基金存在指定或小额个案，也不裁决其他指定拨款法律
theorem tender (named amount incidental competed : Bool) :
    let general := (named = false ∨ amount) ∧ incidental = false → competed = true
    ((general ∧ competed) ↔ competed) ∧
    ((general ∧ ¬ competed) ↔
      competed = false ∧ (incidental ∨ (named ∧ amount = false))) := by
  grind


/- Pluralization is defeasible. One filing action may involve more
   than one name. These tests do not calculate a legal amount owed. -/
def filingSlice (actions names fee : Nat) : Prop :=
  actions = 1 ∧ 1 ≤ names ∧ 20 + 20 * (names - 2) ≤ fee

--@ 17267 17272 17278 | 单复数互通不能覆盖明示数字。对一份初始声明单次登记，正好20美元时在其他条件齐备下可容一个或两个债务人姓名。两个名字与两次登记动作必须分开 | 只在950 CMR 140.08(1)和140.14(6)(8)的字面收费及动作检查中，排抵押、无名、加急、复制和其他拒绝事由，限定所有姓名可索引。上位收费另审，非实际应缴额
theorem names (acts people : Nat) :
    (filingSlice acts people 20 ↔ acts = 1 ∧ (people = 1 ∨ people = 2)) ∧
    ¬ filingSlice 2 1 20 ∧ filingSlice 1 2 20 := by
  unfold filingSlice
  omega

--@ 17267 17278 | 单复数默认下，增加两个此前未列的债务人同属增加姓名的修订。两个姓名地址有一组完整另一组缺件时，具体条款要求仅索引完整组并通知，不能把默认单数当作全单跳过。本题精确刻画需拆分处理的组合 | 一次增加姓名的动作，双方均机构、类别可辨。只测索引与通知文字，不裁定整单法定拒收、留置权成立或对第三人效力，排除其他缺件
theorem pairs (n1 a1 n2 a2 : Bool) :
    let first := n1 ∧ a1
    let second := n2 ∧ a2
    ((first ∨ second) ∧ ¬ (first ∧ second)) ↔
      (n1 ∧ a1 ∧ (n2 = false ∨ a2 = false)) ∨
      (n2 ∧ a2 ∧ (n1 = false ∨ a1 = false)) := by
  grind

--@ 17267 17272 17278 | 单个记录含多个姓名时，误把每个姓名都当作新的记录会高算。一个姓名无差，两个或三个时均多算二十美元 | 仅纸质普通初始文件和一至三项需索引的债务人姓名。上位法§9-525(b)另有第二姓名同时提交规定，其适用需另核，未把规章算式无条件扩展为实际费用
theorem charge (n : Nat) (h : n > 0) (hh : n ≤ 3) :
    let fee := 20 + 20*(n-2)
    (fee = 20*n ↔ n = 1) ∧
    (20*n - fee = 20 ↔ 2 ≤ n) ∧
    (filingSlice 1 n fee ∧ ¬ filingSlice 1 n (fee-1)) := by
  unfold filingSlice
  omega


/- References in the Corporations Division's general appeal clause are
   classified by remedy, not pooled into one jurisdictional grant. -/
--@ 16966 16976 16977 22323 35986 | 总述提到两法院，不能把名称特别禁令的两院文字改写成一般行政审查也可两院任选。仅按所引语句比对，当请求普通法定审查且选择最高司法法院时，未分路径的读法多给一个法院 | 一条为最终裁决后不利当事人走30A第14条默认民事路径，无另行法定途径或特别排除。另一条只看156B第11(a)名称禁令文义。其他管辖权、移送、地域与实体均不裁判
theorem forum (review supreme : Bool) :
    let general := review ∧ supreme = false
    let nameInjunction := review = false
    let untyped := supreme ∨ supreme = false
    ((untyped ∧ ¬ (general ∨ nameInjunction)) ↔ review ∧ supreme) ∧
    (¬ supreme → general ∨ nameInjunction) := by
  grind

--@ 16976 16977 22323 | 答复送达和寄发不能混用。重新听审申请及时且被拒时，默认审查时限从收到拒绝通知起算。以原邮寄日代替会在第30日之后至收件日加30日之间误判 | 只取§14(1)默认程序。day和received以原决定寄发日为零，received为决定或及时重审拒绝通知的法定实际收到日。申请在收到之后，无延期及尾日顺延，无特别法
theorem receipt (day received : Nat) (h : received ≤ day) :
    ((day - received ≤ 30 ∧ day > 30) ↔ 30 < day ∧ day ≤ received+30) ∧
    (day ≤ 30 → day-received ≤ 30) := by
  omega

--@ 16966 16977 35986 36283 | 将总述点名的156B名称异议时钟套入本应适用156D的案件，登记后第31至90日会漏收。批准撤回也有不同基准，若把固定60日套在撤回声明后，声明晚于第120日则超过另一法180日外限 | 分别假定各章适用且资格、书面、姓名争议等各自满足，只比条文字面，不对同一公司并用。156B固定60日按撤回声明备案起理解，156D限原被异议备案日后180日内指定。异议不等于司法审查
theorem nameLaw (protest filed : Nat) :
    ((protest ≤ 90 ∧ ¬ protest ≤ 30) ↔ 31 ≤ protest ∧ protest ≤ 90) ∧
    (180 < filed+60 ↔ 120 < filed) ∧
    (filed+60 = 180 ↔ filed = 120) := by
  omega


/- Campaign finance compliance only. No fundraising strategy. -/
def ticket (nominated ticketPurpose : Bool) (afterElection : Nat) : Prop :=
  nominated ∧ ticketPurpose ∧ afterElection ≤ 30

--@ 18050 18054 18059 | 同一张州长副州长竞选票只在已符合法定提名、支出主旨是整票竞选且至普选后第30日的范围内免去两项通常条件。把局部豁免读成所有经费报告豁免会漏掉未互列对方的报告 | 限麻州竞选活动，两受规制委员会共同开支，提名按第8项两类之一，排独立开支。day仅取普选当日及之后，其他合法性另查。第8项只点名(2)(4)，不豁免(6)(7)
theorem ticketDay (party joint purpose reportA reportB : Bool) (day : Nat) :
    let exc := ticket (party || joint) purpose day
    let both := reportA ∧ reportB
    ((exc ∧ ¬ both) ↔
       (party ∨ joint) ∧ purpose ∧ day ≤ 30 ∧ (reportA = false ∨ reportB = false)) ∧
    ticket true true 30 ∧ ¬ ticket true true 31 := by
  simp [ticket]
  grind

--@ 18050 18059 | 只改初级目标与分摊例外，不动披露和留档。相对于无该例外的假设规则，总核对发生变化的精确条件是整票适格、披露与留档均已满足，且原来两条件至少一项不满足 | 核第2、4、6、7和8项，其他条件固定通过。比例按既定的合理预期利益核算，不以相对人气替代。假想删除例外只供比较，不主张发生修法或具体捐款认定
theorem ticketDiff (nom target aim split disclose retained : Bool) (day : Nat) :
    let old := aim ∧ split ∧ disclose ∧ retained
    let now := (ticket nom target day ∨ (aim ∧ split)) ∧ disclose ∧ retained
    ((now ∧ ¬ old) ↔ nom ∧ target ∧ day ≤ 30 ∧ disclose ∧ retained ∧
      (aim = false ∨ split = false)) ∧ (old → now) := by
  unfold ticket
  grind

--@ 18059 | 不享豁免的两委员会若按已核等额预期利益分摊总费用，要求两边均等与合计一致。只核逐人未超总额与合计的办法会放过所有不等额划分，奇数最小单位时根本没有精确均分 | 假设无其他相关因素且合理预期利益精确相等，固定整数金额且不许拆分最小单位。未声称法规禁止舍入或规定唯一数值方法
theorem equalCost (a b total : Nat) (h : a+b = total) :
    ((a ≤ total ∧ b ≤ total ∧ ¬ (2*a = total ∧ 2*b = total)) ↔ a ≠ b) ∧
    ((∃ p q : Nat, p+q=total ∧ p=q) ↔ total % 2 = 0) := by
  constructor
  · omega
  constructor
  · rintro ⟨p,q,h₁,h₂⟩; omega
  · intro he
    exact ⟨total/2,total/2,by omega,rfl⟩


/- Historical emergency text effective July 29, 2026. Monetary facts
   are in whole cents and the threshold comparison uses no rounding. -/
def across (da pa db pb : Nat) : Prop := 496*pa < da ∧ 496*pb < db

--@ 15997 15991 21950 | 法定制订基础项目规则和指引，与负责人得更新个别指引分开。若把某次更新当作启动必要条件，会漏掉已有有效指引、两市超过既定门槛且亦满足第二条件的情形 | 2026年7月29日紧急文本和同期州指引，IDA已完成，两市人口正，金额为分。假设基础法规及咨询要求已满足、第二条件独立确认。未更新不等于项目无指引。结论只问普通启动的审查入口，非实际拨款
theorem refresh (da pa db pb : Nat) (guide update second : Bool) :
    let base := guide ∧ across da pa db pb ∧ second
    let augmented := base ∧ update
    ((base ∧ ¬ augmented) ↔
       guide ∧ update = false ∧ 496*pa < da ∧ 496*pb < db ∧ second) ∧
    (augmented → base) := by
  unfold across
  grind

--@ 15991 15997 | 同期指引每人4.96美元。紧急规章第一条件的超过不能用第二条件a的达到或超过替换。恰一市等于线、另一市高一分时，第二条件a成立仍不满足第一条件 | 假定仅两市、人口均正、地区外损失为零、联邦门槛未达、无州长特别决定。未设人口或金额舍入，仅按两地分别算术判断。第二条件不能取代第一条件
theorem towns (pa pb : Nat) (ha : 0 < pa) (hb : 0 < pb) :
    let a := 496*pa
    let b := 496*pb+1
    0 < a ∧ 1 < b ∧ a ≥ 496*pa ∧ b ≥ 496*pb ∧
    ¬ across a pa b pb ∧ across (a+1) pa b pb ∧ a+b > 496*(pa+pb) := by
  unfold across
  omega

--@ 15994 15995 15997 | 在主管可用指引细化分配方法时，单一事件四分之一上限仍按年初基金额对该事件合计。对分别未超线的两笔，累计差错恰在无特别决定且合计超线。以同额总量改分配比例不会改变这一上限检查 | 固定两笔已拟定支出、同一事件、无其他支出，例外须主管作必要性判断。指引变化为假设，不把额度通过当作受款资格或已获批
theorem fundCap (a b c d fund : Nat) (special : Bool)
    (ha : 4*a ≤ fund) (hb : 4*b ≤ fund) (h : a+b=c+d) :
    let valid := special ∨ 4*(a+b) ≤ fund
    ((4*a ≤ fund ∧ 4*b ≤ fund ∧ ¬ valid) ↔
        special = false ∧ fund < 4*(a+b)) ∧
    (valid ↔ special ∨ 4*(c+d) ≤ fund) := by
  grind


/- Petition for regulatory change. Only the printed 30-day notice limit
   is used. The "within 30 and 120 days" phrase is not silently repaired. -/
def portOK (interest signed paper contacts : Bool) : Prop :=
  interest ∧ signed ∧ paper ∧ contacts

--@ 15365 15367 15369 22342 | 就2.00局部修订向机关提出合格请求，不等于主任必须采纳修订。把可附依据变为必交材料，或仅凭主任可作解释而不安排机关审议，都会漏掉合格申请 | 机关对2.00全部或局部修订的保留权与主任备忘录澄清原文的权限分列。固定无授权法冲突、其他程序齐全，按第4条和2.03所引路径阅读，不认定最终准许或另有权力不存在
theorem petition (interested signed paper contacts evidence memo : Bool) :
    let valid := portOK interested signed paper contacts
    let shortcut := valid ∧ evidence ∧ memo = false
    ((valid ∧ ¬ shortcut) ↔
      interested ∧ signed ∧ paper ∧ contacts ∧ (evidence = false ∨ memo)) ∧
    (shortcut → valid) := by
  unfold portOK
  grind

--@ 15365 15367 15369 | 主任的解释备忘录只处理解释或澄清。对真正改变文字的请求，若只按备忘录处理会遗漏本机关保留修订程序。仅允许整体修订又会单独漏掉部分变动 | 只核2.01(2)的明确保留范围和2.05的权限列举，不排其他权限。固定确属局部或整体修订而非解释，两者互斥。表中命中代表应进入相应核查，不代表机关必须改章
theorem partialScope (allText part clarification : Bool)
    (hf : clarification → ¬ (allText ∨ part)) :
    let reserved := allText ∨ part
    let truncated := allText ∨ clarification
    ((reserved ∧ ¬ truncated) ↔ part ∧ allText = false) ∧
    ((truncated ∧ ¬ reserved) ↔ clarification) := by
  grind

--@ 15367 15372 | 有效请求的日程通知与将建议列入议程为两个动作。把his误读成仅在男性代词时才要求列入，即使都按时通知仍漏查另一代词下未上议程的案件 | 主任是同一法定职位。输入表示在文本中错误使用性别过滤的假设，非现实行政差别。只取已通知且各项程序完成的事实，对2.03(2)(c)另有歧义的30及120日期限不作判断
theorem pronoun (notice : Nat) (masculine onAgenda : Bool) :
    let due := notice ≤ 30 ∧ onAgenda
    let filtered := notice ≤ 30 ∧ (masculine → onAgenda = true)
    ((filtered ∧ ¬ due) ↔ notice ≤ 30 ∧ masculine = false ∧ onAgenda = false) ∧
    (due → filtered) := by
  grind


/- Jurisdiction, legal status and public actors only. -/
def noClaim (known claimed : Bool) : Prop := known ∧ claimed = false
def branch (office closed known claimed : Bool) : Prop :=
  office ∧ closed ∧ (noClaim known claimed ∨ known = false)

--@ 14307 14309 24499 | 两个身份入口互斥。无人认领按定义以已确认身份为必要条件，身份未明则相反。误将或写成且，结案后移交分支在所有输入上关闭。漏掉的恰是本机关管辖下结案时身份未明或已确认但无人认领的两类 | 仅判第38章第13条移交与事先认证事由。known为已积极确认身份，claimed限法定有权者已认领。固定无优先权争议、法院特别指令及其他障碍。2.03仅取实际页1定义，排除混入的下一条
theorem disjoint (office closed known claimed : Bool) :
    let mistaken := office ∧ closed ∧ noClaim known claimed ∧ known = false
    ¬ mistaken ∧ ((branch office closed known claimed ∧ ¬ mistaken) ↔
        office ∧ closed ∧ (known = false ∨ claimed = false)) := by
  unfold branch noClaim
  grind

--@ 14307 14308 14309 21189 24499 | 制规委员会与履行本案事先认证职责者不同。只以委员会已制规代替主任或受托人认证会漏掉所有已触发移交但双方均未认证的案件。若只承认主任亲自认证又会过度阻拦 | 第2.02双重授权分条追踪，§184为制度职责，§13为个案。仅审应向死亡地市镇书记员认证的主体，不对其他后续行为作判断。无特别例外
theorem certify (office closed known claimed rules chief delegated : Bool) :
    let required := branch office closed known claimed
    let complete := chief ∨ delegated
    ((required ∧ rules ∧ ¬ complete) ↔
      office ∧ closed ∧ (known = false ∨ claimed = false) ∧
        rules ∧ chief = false ∧ delegated = false) ∧
    ((required ∧ complete ∧ ¬ chief) ↔ required ∧ delegated ∧ chief = false) := by
  unfold branch noClaim
  grind

--@ 14307 14309 14311 14312 | 本章目的句列举未认领与身份未明，不能把这个范围硬套到2.05中已认领后的专门规定。若仅有2.05(3)费用豁免被判失效，2.05(1)困难名单和已认领后指定机构的权限均不得仅因此被抹去 | 固定有权、已确认身份、愿意认领但经济困难。两时间点分开，第一点提供名单为可酌情，第二点假设已认领、机构适格、其他条件满足。不预判真实裁判、收费或申请人必获服务
theorem distinct (feeVoid willing poverty : Bool) :
    let listOK := willing ∧ poverty
    let blanket := listOK ∧ feeVoid = false
    let afterClaim := listOK ∧ ¬ branch true true true true
    ((listOK ∧ ¬ blanket) ↔ willing ∧ poverty ∧ feeVoid) ∧
    (afterClaim ↔ listOK) ∧ ¬ branch true true true true := by
  simp [branch, noClaim]
  grind

end MA.Safeguards73

#print axioms MA.Safeguards73.small
#print axioms MA.Safeguards73.visits
#print axioms MA.Safeguards73.affiliates
#print axioms MA.Safeguards73.reuse
#print axioms MA.Safeguards73.renew
#print axioms MA.Safeguards73.twoNotices
#print axioms MA.Safeguards73.weekLimit
#print axioms MA.Safeguards73.shield
#print axioms MA.Safeguards73.noAnswer
#print axioms MA.Safeguards73.phantom
#print axioms MA.Safeguards73.narrow
#print axioms MA.Safeguards73.channel
#print axioms MA.Safeguards73.oral
#print axioms MA.Safeguards73.clocks
#print axioms MA.Safeguards73.conflict
#print axioms MA.Safeguards73.feeOnly
#print axioms MA.Safeguards73.marginal
#print axioms MA.Safeguards73.joint
#print axioms MA.Safeguards73.coupling
#print axioms MA.Safeguards73.fair
#print axioms MA.Safeguards73.revision
#print axioms MA.Safeguards73.kind
#print axioms MA.Safeguards73.leftover
#print axioms MA.Safeguards73.deemed
#print axioms MA.Safeguards73.waiver
#print axioms MA.Safeguards73.sameTerm
#print axioms MA.Safeguards73.backstop
#print axioms MA.Safeguards73.advocate
#print axioms MA.Safeguards73.business
#print axioms MA.Safeguards73.extraXor
#print axioms MA.Safeguards73.seventh
#print axioms MA.Safeguards73.screened
#print axioms MA.Safeguards73.grammar
#print axioms MA.Safeguards73.nested
#print axioms MA.Safeguards73.actors
#print axioms MA.Safeguards73.charter
#print axioms MA.Safeguards73.postal
#print axioms MA.Safeguards73.ward
#print axioms MA.Safeguards73.visitor
#print axioms MA.Safeguards73.spouse
#print axioms MA.Safeguards73.fragment
#print axioms MA.Safeguards73.isolation
#print axioms MA.Safeguards73.annual
#print axioms MA.Safeguards73.adoption
#print axioms MA.Safeguards73.memorial
#print axioms MA.Safeguards73.privateWay
#print axioms MA.Safeguards73.boundary
#print axioms MA.Safeguards73.vendor
#print axioms MA.Safeguards73.splitShop
#print axioms MA.Safeguards73.scopeTitle
#print axioms MA.Safeguards73.restore
#print axioms MA.Safeguards73.pupil
#print axioms MA.Safeguards73.seasonal
#print axioms MA.Safeguards73.network
#print axioms MA.Safeguards73.reports
#print axioms MA.Safeguards73.regular
#print axioms MA.Safeguards73.shifted
#print axioms MA.Safeguards73.roles
#print axioms MA.Safeguards73.observe
#print axioms MA.Safeguards73.retaliation
#print axioms MA.Safeguards73.quorum
#print axioms MA.Safeguards73.voteCase
#print axioms MA.Safeguards73.existing
#print axioms MA.Safeguards73.labels
#print axioms MA.Safeguards73.hospital
#print axioms MA.Safeguards73.paperwork
#print axioms MA.Safeguards73.tender
#print axioms MA.Safeguards73.names
#print axioms MA.Safeguards73.pairs
#print axioms MA.Safeguards73.charge
#print axioms MA.Safeguards73.forum
#print axioms MA.Safeguards73.receipt
#print axioms MA.Safeguards73.nameLaw
#print axioms MA.Safeguards73.ticketDay
#print axioms MA.Safeguards73.ticketDiff
#print axioms MA.Safeguards73.equalCost
#print axioms MA.Safeguards73.refresh
#print axioms MA.Safeguards73.towns
#print axioms MA.Safeguards73.fundCap
#print axioms MA.Safeguards73.petition
#print axioms MA.Safeguards73.partialScope
#print axioms MA.Safeguards73.pronoun
#print axioms MA.Safeguards73.disjoint
#print axioms MA.Safeguards73.certify
#print axioms MA.Safeguards73.distinct
