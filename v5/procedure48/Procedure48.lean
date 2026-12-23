import Std
namespace MA.Procedure48
-- Procedural gates only. Dates share an origin only where explicitly assumed.
def withinDays (start day limit : Nat) := start ≤ day ∧ day ≤ start+limit
def waiverSafe (service affidavit : Prop) (mail entry : Nat) :=
  service ∨ (mail+7 ≤ entry ∧ affidavit)
def quantified (liquidated calculated sworn : Prop) := (liquidated ∨ calculated) ∧ sworn

--@ 42532 | 涉及送达放弃的案件中没有通常送达且登记时提交宣誓书，提前量不足七日仍不过替代路径 | 挂号寄出符合法定内容，被告已动议，限第一款
theorem waiverNotice (m e : Nat) (a : m ≤ e) :
    ¬waiverSafe False True m e ↔ e-m ≤ 6 := by simp [waiverSafe]; omega

--@ 42532 | 通常送达可以满足放弃条款的例外，但不能补救依据自认判决条款取得的判决 | 两个独立撤销根据，已动议并分别符合各自前提
theorem confession (m e : Nat) (affidavit confessionBasis : Prop) :
    (waiverSafe True affidavit m e ∧ ¬(waiverSafe True affidavit m e ∧ ¬confessionBasis)) ↔
      confessionBasis := by simp [waiverSafe]

--@ 42533 42576 | 金额已确定且有知情宣誓计算说明可过一般诉状金额例外，医疗过失诉状另有无金额要求 | 仅比较载明金额条件，非审判时律师建议，未断言冲突效力
theorem complaintAmounts (amountStated liquidated sworn : Prop) (a : liquidated) (b : sworn) :
    ((amountStated → quantified liquidated False sworn) ∧ ¬(¬amountStated)) ↔ amountStated := by
  unfold quantified; grind

--@ 42533 42652 | 金额易算不替代诉状宣誓说明，诉状对己有拘束也不自动成为庭审证据 | 仅第13B的诉状例外和第87的诉状身份，非附件独立证据
theorem swornCalculation (calculable sworn : Prop) (a : calculable) :
    ¬quantified False calculable sworn ↔ ¬sworn := by simp [quantified,a]

--@ 42550 42551 | 无本州共同原告且无起诉前背书时，因疏忽获得法院许可并补背书可修复该缺陷 | 责任合格背书人，法院许可与实际补正分开
theorem laterCure (resident before inadvertent allowed cured : Prop)
    (a : ¬resident) (b : ¬before) :
    (resident ∨ before ∨ (inadvertent ∧ allowed ∧ cured)) ↔
    inadvertent ∧ allowed ∧ cured := by simp [a,b]

--@ 42550 42552 | 原告起诉时居州内可免初始背书，起诉后迁出且他方动议会另行触发要求 | 单一原告，区分法院依职权裁量
theorem subsequentMove (resident moved motion : Prop) (a : resident) :
    (resident ∧ moved ∧ motion) ↔ moved ∧ motion := by grind

--@ 42553 42555 | 背书人迁出或不再可靠可导致重新背书命令，但须实际有命令且未遵守才进入驳回路径 | 限因该变更所发命令，未计其他驳回事由
theorem missingEndorser (moved unfit ordered obtained : Prop) (change : moved ∨ unfit) :
    ¬((moved ∨ unfit) ∧ ordered ∧ ¬obtained) ↔ ¬ordered ∨ obtained := by grind

--@ 42550 42556 | 经许可更替背书人后，起诉至更替前的费用仍在时间范围内，追偿诉另受原判后一年限制 | 原告逃避或无力，周年日外给，按含端点比较
theorem replacementCosts (start incurred changed judgment anniversary claim : Nat)
    (a : start ≤ incurred) (b : incurred < changed) (c : judgment ≤ claim) :
    ((start ≤ incurred ∧ ¬changed ≤ incurred) ∧ judgment ≤ claim ∧ claim ≤ anniversary) ↔
    claim ≤ anniversary := by omega

--@ 42558 42559 42606 42607 | 两套民事规则均不适用时，审前修正可有特别路径但不由此排除一般修正权 | 只比适用范围，已提出抗辩且裁量未行使，不假定按第52节的修正当然回溯
theorem amendmentScope (massRules localRules : Prop) :
    ¬(¬massRules ∧ ¬localRules) ↔ massRules ∨ localRules := by grind

--@ 42558 42571 | 第51节准许回溯修正和第59G节恢复原起诉日可分别避免以后续事件重算造成逾期 | 原诉状与启动同日，假定两条分别成立，未判具体时效
theorem originalDate (initial amendment vacated limit : Nat)
    (a : initial ≤ limit) (b : limit < amendment) (c : amendment ≤ vacated) :
    initial ≤ limit ∧ ¬amendment ≤ limit ∧ ¬vacated ≤ limit := by omega

--@ 42563 | 车险担保的未出庭缺席案件，在通知与宣誓书同日完成假设下，无特别命令至少四日后方可过金额评估时间门槛 | 仅日序，未处理两手续日期不同
theorem assessmentWait (notice assess : Nat) (a : notice ≤ assess) :
    ¬notice+4 ≤ assess ↔ assess-notice ≤ 3 := by omega

--@ 42565 42567 42568 42569 42570 | 仅当其他方申请时，法定选举争议、列举医疗和住房案件的请求人与65岁优先路径不同 | 各案主体及法院分别合格，劳动报酬专款和依职权裁量另核
theorem applicantDistinction (self other : Prop) (age : Nat) (eligible : 65 ≤ age) :
    ((self ∨ other) ∧ ¬(65 ≤ age ∧ self)) ↔ other ∧ ¬self := by grind

--@ 42570 | 起诉时未满65岁者审理期间达到65岁，本人动议可从生日时取得提前审理年龄条件 | 以生日而非365天倍数计算，案件仍系属
theorem ageDuringSuit (start birthday motion finish : Nat) (a : start < birthday)
    (b : motion < finish) :
    (birthday ≤ motion ∧ ¬birthday ≤ start) ↔ birthday ≤ motion ∧ birthday < finish := by omega

--@ 42571 | 超期未申请审判的驳回救济从判决登记而非通知计算三十日，迟延通知会缩短剩余窗口 | 区院含波士顿市院，通知后同时申请恢复及审判，无顺延
theorem delayedJudgment (e n f : Nat) (a : e ≤ n) (b : n ≤ f) :
    (withinDays n f 30 ∧ ¬withinDays e f 30) ↔ e+31 ≤ f ∧ f ≤ n+30 := by
  unfold withinDays; omega

--@ 42571 | 判决通知若晚于登记第三十日则没有既在通知后又在登记日起三十日内的提交日 | 字面同时满足，允许通知当日，不排除其他救济
theorem restorationFeasible (e n : Nat) (a : e ≤ n) :
    (∃ f, n ≤ f ∧ withinDays e f 30) ↔ n ≤ e+30 := by
  unfold withinDays
  constructor
  · rintro ⟨f,h⟩; omega
  · intro h; exact ⟨n,by omega⟩

--@ 42572 | 特别驳回动议过送达后六十日时须另有法院迟交许可，即使期限内也不能消除第12章例外 | 已满足请愿权前提，非实体胜败判断
theorem lateSpecial (s d : Nat) (permit excluded : Prop) (h : s+60 < d) :
    ((withinDays s d 60 ∨ permit) ∧ ¬excluded) ↔ permit ∧ ¬excluded := by
  have n : ¬withinDays s d 60 := by unfold withinDays; omega
  simp [n]

--@ 42572 | 特别动议提交至裁定登记通知之间，已有动议及充分理由仍须听证且法院批准特定取证 | 例外条件必要，未判断是否裁量许可
theorem discoveryException (motion hearing cause ordered : Prop)
    (m : motion) (c : cause) :
    ¬(motion ∧ hearing ∧ cause ∧ ordered) ↔ ¬hearing ∨ ¬ordered := by grind

--@ 42572 42516 | 特别动议可使取证暂停，但上诉法院中间申请本身不暂停执行 | 独立案件对照，无特别取证令或上诉法官暂停令，未处理判例扩展
theorem interimContrast (filed noticed petition stay : Prop) (a : filed) (b : petition) :
    ((filed ∧ ¬noticed) ∧ ¬(petition ∧ stay)) ↔ ¬noticed ∧ ¬stay := by grind

-- Healthcare litigation. Textual deadline tests distinguish giving and receiving notice.
def preNotice (sent received filed : Nat) (short silence : Prop) :=
  ((short ∧ sent+90 ≤ filed) ∨ sent+182 ≤ filed ∨ (silence ∧ received+150 ≤ filed))

--@ 42585 42575 | 普通182日和先前已通知其他提供者后90日路径的差异恰为第90至181日 | 明确被告，及时收回应，无书面不和解及期间将届满等例外，同日起算
theorem previousNotice (s f : Nat) :
    (preNotice s s f True False ∧ ¬preNotice s s f False False) ↔
    s+90 ≤ f ∧ f ≤ s+181 := by simp [preNotice]; omega

--@ 42585 | 对方未回应的150日从收到起，若邮程少于32日，才可能严格早于按发出日起的182日 | (a)给通知按寄出、(g)(h)按收到的假设，未延长且无其他路径
theorem silenceAdvantage (sent receipt : Nat) (a : sent ≤ receipt) :
    (∃ f, preNotice sent receipt f False True ∧ f < sent+182) ↔ receipt-sent < 32 := by
  simp only [preNotice,false_and,false_or,true_and]
  constructor
  · rintro ⟨f,h⟩; omega
  · intro h; exact ⟨receipt+150,by omega⟩

--@ 42585 | 寄送后三十二日收到时静默期届满与普通182日外限重合 | 同上起点读法，届满即允许，无书面拒绝或其他例外
theorem receiptTie (s f : Nat) :
    preNotice s (s+32) f False True ↔ s+182 ≤ f := by simp [preNotice]

--@ 42585 | 缩短路径第90日起诉可能早于法定回应截止至少60日 | 被告收件不早于发出，未延长，不将早诉等同逾期不回应
theorem shortenedClock (s r f : Nat) (h : s ≤ r) (a : f = s+90) :
    f+60 ≤ r+150 := by omega

--@ 42585 | 病历提供或授权56日外限比缩短起诉第90日早至少34天，不能移至收件日起算 | 按发出给通知，已知且有关联的资料，未建模资料内容
theorem recordsLead (s provided f : Nat) (a : provided ≤ s+56) (b : s+90 ≤ f) :
    provided+34 ≤ f := by omega

--@ 42585 | 事前未实际识别潜在被告，若可合理识别则仍欠缺免予通知的第二项 | 仅(d)双重标准，排除其他豁免
theorem identification (identified reasonable : Prop) (h : ¬identified) :
    ¬(¬identified ∧ ¬reasonable) ↔ reasonable := by grind

--@ 42585 42577 | 靠近时效或最长起诉期的通知豁免按或连接，一个先进入窗口即可满足 | 月年界线由外部日历给出，起诉未过实体期限，异物例外另审
theorem expiryWindow (sixMonths oneYear filed : Nat) :
    (sixMonths ≤ filed ∨ oneYear ≤ filed) ↔ min sixMonths oneYear ≤ filed := by omega

--@ 42577 | 六岁前受损按九岁生日路径，非异物七年上限先到恰在行为早于二岁生日时 | 周年对齐的整数年龄示例，发生时即起算，无中止
theorem childRepose (age : Nat) :
    min 9 (age+7) < 9 ↔ age < 2 := by omega

--@ 42577 | 异物例外仅去除七年上限时，通常三年自发生请求权路径因例外获益须起算延迟超过四年 | 六岁以上未成年，按周年索引，不推断请求权发生日
theorem accrualGap (act accrual : Nat) (a : act ≤ accrual) :
    min (accrual+3) (act+7) < accrual+3 ↔ 4 < accrual-act := by omega

--@ 42575 | 答辩后十五日听审且同日作出不利认定时，原告保证金外限最迟为答辩后第四十五日 | 仅法条日序，未假定实际程序均按此排庭，未加法院规则变动
theorem tribunalSequence (answer hearing finding bond : Nat) (a : withinDays answer hearing 15)
    (b : hearing = finding) (c : withinDays finding bond 30) : bond ≤ answer+45 := by
  unfold withinDays at a c; omega

--@ 42575 | 若听审与认定不同日，仅靠十五日和三十日两个时限不能推出答辩后四十五日保证金上限 | 仅给定文字时钟，日序反例，不断言实际庭务
theorem findingLag :
    withinDays 0 15 15 ∧ 15 < (16:Nat) ∧ withinDays 16 46 30 ∧ 45 < (46:Nat) := by
  unfold withinDays; decide

--@ 42575 | 书记员向注册委员会报送认定最迟日比保证金最迟日早十五天 | 不利认定且继续诉讼，非最终处置另行报送钟
theorem reportingGap (finding report last : Nat)
    (a : report ≤ finding+15) (b : last = finding+30) : report+15 ≤ last := by omega

--@ 42578 42575 | 分庭已命中立检查则不满足庭审另行指定的未下令条件，即使有当事人申请 | 仅第60E路径，必要性、资格外给，法官可依职权
theorem secondExam (prior request court : Prop) (a : request) :
    ¬(¬prior ∧ (request ∨ court)) ↔ prior := by grind

--@ 42575 42583 | 医疗不利认定保证金按案六千，酒类过失不利简易判决上诉按每名对方两千，仅三人时相等 | 独立场景，默认金额，无增加减免
theorem bondComparison (adverse : Nat) :
    (2000*adverse = 6000 ↔ adverse = 3) ∧ (6000 < 2000*adverse ↔ 4 ≤ adverse) := by omega

--@ 42575 42583 | 贫困认定后允许将保证金降至零的文字仅出现在酒类上诉路径 | 两种申请均符合条件且法官愿意减免，以正数余额区分不得取消
theorem zeroBond (amount : Nat) (a : amount ≤ 2000) :
    ((amount ≤ 2000) ∧ ¬(0 < amount ∧ amount ≤ 6000)) ↔ amount = 0 := by omega

--@ 42583 | 九十日宣誓说明提交期与额外取证期若后者晚启动，届满点不相同 | 无再次命令，假设额外取证期完整九十日，非推断一定获准
theorem separateNineties (complaint enlargement d : Nat) (a : complaint < enlargement)
    (b : d = enlargement+90) : ¬withinDays complaint d 90 ∧ withinDays enlargement d 90 := by
  unfold withinDays; omega

-- Damages. Rates in basis points. Fee cap expressed in sixtieths of a dollar.
def fee60 (recovery : Nat) :=
  24*min recovery 150000 + 20*min (recovery-150000) 150000 +
  18*min (recovery-300000) 200000 + 15*(recovery-500000)
def medicalFee (recovery costs unpaid fee : Nat) :=
  60*fee ≤ fee60 recovery ∧ (costs+fee+unpaid ≤ recovery ∨ 5*fee ≤ recovery)

--@ 42582 | 医疗风险代理费折点累计上限分别为六万、十一万、十七万美元 | 只计分级比例，金额单位美元，不作个案合理性推定
theorem feeKnots :
    fee60 150000 = 60*60000 ∧ fee60 300000 = 60*110000 ∧ fee60 500000 = 60*170000 := by
  unfold fee60; decide

--@ 42582 | 超过五十万美元部分仅按四分之一递增，不把四分之一回套既有金额 | 以六十分之一美元表示比例界，未作舍入
theorem lastTier (r : Nat) (a : 500000 ≤ r) :
    fee60 r = 60*170000 + 15*(r-500000) := by unfold fee60; omega

--@ 42582 | 裁判时净额不足支付纳入赔偿的欠付医疗费，分档合格仍可能超过20%例外 | 已考虑合理费用和最终降费，例为十万获赔、三万收费、八万欠费
theorem shortfall : 60*30000 ≤ fee60 100000 ∧ ¬medicalFee 100000 0 80000 30000 := by
  unfold medicalFee fee60; decide

--@ 42582 | 最终收费不超过二成时必过两项数额筛选，仍不保证法院认为合理 | 比例用精确整数倍，判决情形，含费用已减至最终值
theorem fifthEnough (r c u f : Nat) (a : 5*f ≤ r) :
    medicalFee r c u f := by unfold medicalFee fee60; omega

--@ 42579 42581 | 同一事件一般损害受限不等于医疗费和收入损失也共享五十万上限 | 无特殊认定，非第229章死亡请求，经济项为独立合格损害
theorem economicSeparate (general economic : Nat) (g : 500000 ≤ general) (e : 0 < economic) :
    min 500000 (general+economic) < min 500000 general + economic := by omega

--@ 42581 | 两位原告各四十万和二十万，逐人封顶会比合并比例封顶多十万 | 同一事件，无特别认定，只计算一般损害合计，未分配分币余数
theorem commonOccurrence :
    min 400000 500000 + min 200000 500000 = min (400000+200000) 500000 + (100000:Nat) := by decide

--@ 42581 | 两人原一般损害比例三比二，五十万总额按比唯一分为三十万及二十万 | 原合计超过上限、同一事件、无例外且比例整除
theorem proRata (x y : Nat) (sum : x+y = 500000) (ratio : 2*x = 3*y) :
    x = 300000 ∧ y = 200000 := by omega

def credit (amount premium : Nat) (excluded : Bool) :=
  if excluded then 0 else amount-premium

--@ 42579 42580 | 裁判前经济损失已由可扣来源替代，扣除前一年合格保费后按净额冲减 | 假定保费不高于替代额且不超判赔，未涵盖未来损失
theorem netSource (award amount premium : Nat) (a : premium ≤ amount) (b : amount ≤ award) :
    award - credit amount premium false = award-amount+premium := by simp [credit]; omega

--@ 42580 | 联邦代位来源或列举公共援助不冲减时，与可扣来源算法仅在替代额高于保费时有正差 | 给定排除标志，赠与和工伤来源也另排，未推断实际代位权
theorem protectedCredit (amount premium : Nat) :
    credit amount premium true < credit amount premium false ↔ premium < amount := by
  simp [credit]; omega

--@ 42580 | 被告提出续保费用并被原告收妥才发生本款维持义务，不能只取保单存在 | 案件系属中，原告不愿或不能承担，个人医疗选择另保留
theorem insuranceTender (policy offered received : Prop) (a : policy) (b : offered) :
    ¬(policy ∧ offered ∧ received) ↔ ¬received := by grind

def publicRate (yieldBp : Nat) := min 1000 yieldBp
def medRate (yieldBp : Nat) := min 1200 (yieldBp+200)

--@ 42596 42597 42603 42584 | 同一非负国债收益率下，医疗利率比州政府无约定合同利率恒高两个百分点 | 独立适用场景，按同一判决前周整数基点，排除医疗死亡特款和既定合同利率
theorem parallelRates (y : Nat) : medRate y = publicRate y + 200 := by
  unfold medRate publicRate; omega

--@ 42584 42596 | 医疗利率恰在基础收益率达到百分之十后与一般人身利率上限重合 | 特别条文生效后案件，单位基点
theorem rateCeiling (y : Nat) : medRate y = 1200 ↔ 1000 ≤ y := by unfold medRate; omega

--@ 42597 42602 42596 | 无约定利率的私人合同时，即使同为12%，已证明的较早违约或请求日期使期间更长 | 给定较早依法适用日期，兜底仅作反事实比较
theorem rateOrigin (breach filed judgment : Nat) (a : breach < filed) (b : filed ≤ judgment) :
    judgment-filed < judgment-breach := by omega

--@ 42584 42585 | 医疗提供者逾期未回应且法院获知，通知备案较起诉早时，起息期间恰增加两日点间隔 | 只对照第60L(h)与第60K起点，未将寄出收到和备案自动等同
theorem noticeInterest (noticed sued judgment : Nat) (a : noticed ≤ sued) (b : sued ≤ judgment) :
    judgment-noticed = judgment-sued+(sued-noticed) := by omega

--@ 42599 42600 42597 | 符合第6F条抗辩特别认定且第6C基准为12%时，未付部分利率为18% | 适用法院与程序，无缺席、已备案和解等排除，按基点，不叠加利息
theorem enhancedRate (rate : Nat) (a : 100*rate = 150*1200) : rate = 1800 := by omega

--@ 42600 42575 | 医疗分庭意见可作第6F证据仍不能单以新颖论点或未出庭缺席判决取得通常认定 | 限普通当事人，其他认定要素已给定，非在押人员支路
theorem sanctionsGate (evidence novelOnly defaultNoAppearance : Prop) (a : evidence) :
    ¬(evidence ∧ ¬novelOnly ∧ ¬defaultNoAppearance) ↔ novelOnly ∨ defaultNoAppearance := by grind

--@ 42600 42601 | 第6F裁定上诉结束仍可能处于相关其他上诉的支付暂停期 | 裁定未被撤销，两项相关上诉，完成时点已给
theorem allAppeals (sanction other now : Nat) (a : sanction ≤ now) :
    now < max sanction other ↔ now < other := by omega

--@ 42601 42516 | 第6G收通知后十日与第118节登记后三十日外限先后关系在迟收二十日处翻转 | 独立程序同日登记假设，非选择救济，实际规则顺延另审
theorem appealOrigins (entry receipt : Nat) (a : entry ≤ receipt) :
    entry+30 < receipt+10 ↔ 20 < receipt-entry := by omega

--@ 42620 | 原告与所有被告合计过失为百分之百时，原告不超过被告合计恰等价于不超过一半 | 单原告整数比例，未处理其他阻却原因
theorem negligenceCut (claimant defendants : Nat) (a : claimant+defendants = 100) :
    claimant ≤ defendants ↔ claimant ≤ 50 := by omega

--@ 42620 | 原告40、被告各30时逐人比较会排除本可通过的合计比较，比例扣减剩六成 | 单原告两被告，同一损害，基准百分之一百
theorem aggregateComparison : ∃ p a b : Nat, p+a+b = 100 ∧ p > a ∧ p > b ∧
    p ≤ a+b ∧ 100-p = 60 := ⟨40,30,30,by decide⟩

--@ 42598 42620 | 机动车疼痛损害恰二千美元费用，原告零过失也不能代替超过二千或列举伤害条件 | 州内适用侵权，仅比较两个必要门槛
theorem painThreshold (exceptional : Prop) :
    (((0:Nat) ≤ 100) ∧ (2000 < (2000:Nat) ∨ exceptional)) ↔ exceptional := by simp

--@ 42626 42628 42620 | 若仅凭亲子或车主乘客身份错误加算他人过失，跨过一半界线会翻转门槛结果 | 两类案件分别假设，从被告份额错误转至原告，身份以外无归责基础
theorem improperImputation (own foreign : Nat) (a : own ≤ 50) (b : own+foreign ≤ 100) :
    ¬own+foreign ≤ 100-(own+foreign) ↔ 50-own < foreign := by omega

--@ 42629 42637 | 未独立子女故意侵害的父母责任年龄区间与十八岁合同能力门槛不重叠 | 同一时点精确年龄，未判未成年合同效力，另排法院裁定无监护权
theorem distinctAge (age : Nat) (h : 7 < age ∧ age < 18) :
    ¬18 ≤ age ∧ age ≤ 17 := by omega

--@ 42629 | 实损不足五千不得按上限收满，超过时仅收五千 | 子女未独立、故意行为、年龄与监护前提均满足，仅该款
theorem parentalLimit (loss : Nat) :
    (min loss 5000 < 5000 ↔ loss < 5000) ∧ (min loss 5000 < loss ↔ 5000 < loss) := by omega

--@ 42633 42596 | 直接慈善活动一般责任二万上限不含利息，若本金达上限且依法加息总额可超二万 | 非主要商业活动、非医疗和机动车，无费用
theorem charityInterest (loss interest : Nat) (a : 20000 ≤ loss) (b : 0 < interest) :
    20000 < min loss 20000 + interest := by omega

--@ 42633 42581 | 非营利医疗主体十万责任上限与五十万一般损害上限若同时适用，较低上限决定仅有一般损害的截断值 | 假设二者覆盖同一主体同一损害，无例外，不裁定适用顺序
theorem twoCaps (damages : Nat) :
    min 100000 (min 500000 damages) = min 100000 damages := by omega

--@ 42537 42538 | 保险人预付不作为责任自认仍可依被告动议抵扣金钱判决 | 原告胜诉，预付不超过判决，非审判时减损证据
theorem advanceCredit (judgment advance : Nat) (a : advance ≤ judgment) :
    judgment-advance+advance = judgment ∧ (judgment-advance < judgment ↔ 0 < advance) := by omega

--@ 42537 | 未依法告知时后补书面通知日起算会晚于损害日起算 | 保险人已预付且实际后补，同一时长作为比较参数
theorem accrualNotice (injury notice length : Nat) (a : injury < notice) :
    injury+length < notice+length ∧ notice+length-(injury+length) = notice-injury := by omega

--@ 42536 42539 | 无实体听审的车祸协议判决须区分被告本人签字与任一方申请多人签署的和解审查 | 比较独立签字条件，不据两款认定既判力
theorem settlementSigners (personal others petition : Prop) (a : personal) :
    ¬(petition ∧ personal ∧ others) ↔ ¬petition ∨ ¬others := by grind

-- Restricted procedural regimes and evidence.
--@ 42586 42588 | 两套程序规则均不管辖时，书面询问总量不超三十也不足以授权第二轮 | 已开始案件，无法院许可，双方相同
theorem secondRound (questions rounds : Nat) (a : questions ≤ 30) :
    ¬(questions ≤ 30 ∧ rounds ≤ 1) ↔ 2 ≤ rounds := by omega

--@ 42586 | 含从属问题的计数超过三十，恰在从属数超过主问题后剩余额度 | 第61节适用，无额外许可，按问题而非编号
theorem dependentCount (main subsidiary : Nat) (a : main ≤ 30) :
    30 < main+subsidiary ↔ 30-main < subsidiary := by omega

--@ 42586 42587 42590 | 未成年人不能理解宣誓时应由适格代诉人回答，并不取消书面宣誓签署要求 | 两套程序规则均不适用，代诉人已出庭，另核调查义务
theorem substituteAnswer (understands guardian sworn signed : Prop) (a : ¬understands) :
    ((understands ∨ guardian) ∧ sworn ∧ signed) ↔ guardian ∧ sworn ∧ signed := by grind

--@ 42586 42588 42589 | 二十日答复期限届满次日发未答判决书面通知，至少至第26日才满足五日等待 | 书记员发通知，无其他命令，限两套规则均不适用的未答情形
theorem unanswered (sent warning judgment : Nat)
    (a : sent+20 < warning) (b : warning+5 ≤ judgment) : sent+26 ≤ judgment := by omega

--@ 42586 42592 42593 | 引用并依赖的文书可受查阅，不表示无关部分依法院指示保护后仍须全部展示 | 无占有和其他免责争议，两套规则排除，受保护部分非空
theorem redaction (total hidden : Nat) (a : 0 < hidden) (b : hidden ≤ total) :
    total-hidden < total ∧ total-hidden+hidden = total := by omega

--@ 42586 42594 | 要求承认事实于审前恰十日寄出，通常答复期末日与审判日相同 | 区院特殊程序，通知宣誓已完成，无延期，按邮寄而非收到
theorem admissionTrial (mail trial reply : Nat) (a : mail+10 = trial) :
    withinDays mail reply 10 ↔ mail ≤ reply ∧ reply ≤ trial := by unfold withinDays; omega

--@ 42586 42591 42594 | 拒绝承认虽产生证明费用，法官证明拒绝合理则不按该特别机制转嫁 | 区院特殊程序，简易听审已核实，其他费用命令独立
theorem proofExpense (refusal reasonable : Prop) (expense : Nat)
    (a : refusal) (b : 0 < expense) :
    ¬(refusal ∧ 0 < expense ∧ ¬reasonable) ↔ reasonable := by grind

--@ 42652 42653 42654 | 未接受判决要约与诉状均不同于由对方宣读的询问答复，部分宣读可触发同主题完整宣读 | 仅答复同主题，其他证据排除另审
theorem remainder (read total : Nat) (a : 0 < read) (b : read ≤ total) :
    (0 < total-read ↔ read < total) ∧ total-read < total := by omega

--@ 42606 42607 | 规则不适用案件中，律师口头同意不满足修正协议的书面门槛 | 双方同意且由律师处理，区分同意与签署书面形式
theorem consentOrder (agreement written signed : Prop) (a : agreement) :
    ¬(agreement ∧ written ∧ signed) ↔ ¬written ∨ ¬signed := by grind

-- Appeal, preservation and review.
--@ 42507 42508 42509 | 全案移报上诉人取原告，中间命令移报取受损者，两者不同时选错路径会换人 | 高等法院或最高司法法院法官的有效移报，双方身份以编号给定
theorem reportRole (plaintiff aggrieved : Nat) (different : plaintiff ≠ aggrieved) (whole : Bool) :
    (if whole then plaintiff else aggrieved) = plaintiff ↔ whole = true := by
  cases whole <;> simp [Ne.symm different]

--@ 42510 42518 42528 | 无机会异议而不因缺少异议受损，仍须另有实质权利受害才能突破无害错误限制 | 两个必要门槛，未推断必然重审
theorem preservedHarmless (opportunity objected harm : Prop) (a : ¬opportunity) :
    ¬((¬opportunity ∨ objected) ∧ harm) ↔ ¬harm := by grind

--@ 42511 42512 42513 | 已有执行令时，上诉通知提交与上诉完成之间即使原令早已签发仍有暂停区间 | 适格终局上诉，执行令在先，非衡平禁令
theorem priorExecution (issued appeal finish : Nat) (a : issued < appeal) :
    (∃ t, issued < t ∧ appeal ≤ t ∧ t < finish) ↔ appeal < finish := by
  constructor
  · rintro ⟨t,h⟩; omega
  · intro h; exact ⟨appeal,by omega⟩

--@ 42514 42515 42516 42517 | 终局禁令保护命令与中间申请有不同暂停依据，单递中间申请不能代替独任法官另令 | 两个中间渠道均有同类文字，终局命令假定尚未被修改
theorem noAutomaticStay (finalProtection petition ordered : Prop) (h : finalProtection) (a : petition) :
    (finalProtection ∧ ¬(petition ∧ ordered)) ↔ ¬ordered := by grind

--@ 42516 42517 | 普通中间申请登记后三十日与特定区院衡平命令十日的差异为第十一至三十日 | 分别适用法院，同日登记假想，排除顺延
theorem interlocutoryGap (e f : Nat) :
    (withinDays e f 30 ∧ ¬withinDays e f 10) ↔ e+11 ≤ f ∧ f ≤ e+30 := by
  unfold withinDays; omega

--@ 42516 | 取证命令救济申请遭拒也不能忽略充分正当性或费用不公例外 | 只测可能判给反方合理费用的条件，裁量和听审另核
theorem discoveryCosts (denied justified unjust : Prop) (a : denied) :
    ¬(denied ∧ ¬justified ∧ ¬unjust) ↔ justified ∨ unjust := by grind

--@ 42520 42521 42522 | 法律问题所需事实不足不能仅凭缺漏就走非陪审补证路径，还须排除陪审争议与实质不公 | 仅第125节遗漏事实分支，衡平或遗嘱检验追加事实报告另行判断
theorem supplementLimits (omitted jury unfair : Prop) (a : omitted) :
    ¬(omitted ∧ ¬jury ∧ ¬unfair) ↔ jury ∨ unfair := by grind

--@ 42518 42526 42528 | 若仅部分争点受损，可保留其余部分，未受损部分数量严格在零与总数之间 | 以可分争点计，重审与费用均属裁量，不推断必然重审
theorem partialRemedy (affected total : Nat) (a : 0 < affected) (b : affected < total) :
    0 < total-affected ∧ total-affected < total := by omega


--@ 42526 42528 | 只有未损及实质权利的程序错误而新审被拒，仍可有对动议人附加条件的裁量 | 无其他新审理由，计入诉讼成本与否取决于实际命令
theorem refusedMotion (harm refusal order : Prop) (a : ¬harm) (b : refusal) :
    (¬harm ∧ refusal ∧ order) ↔ order := by grind

--@ 42522 42520 | 衡平或遗嘱检验上诉按令补充事实报告，书记员提交六份仍少于七份 | 法条文本的打字副本数，非现行电子立卷建议，假设命令已作出
theorem factualCopies (copies : Nat) (a : copies < 7) :
    1 ≤ 7-copies ∧ copies+(7-copies) = 7 := by omega

--@ 42565 42567 | 仅追讨本人劳动报酬的强制优先与一般有因申请的裁量路径不同，列举医疗案件另有请求路径 | 高等法院已动议，利息不使单纯劳动请求变成其他请求
theorem priorityMotion (labor medical other : Prop) (h : ¬medical) :
    ¬((labor ∧ ¬other) ∨ medical) ↔ ¬labor ∨ other := by grind

--@ 42652 42653 42654 | 未接受的判决要约和诉状本身不能代替对方宣读询问答复这一证据渠道 | 仅比较三种材料本身，诉状拘束效力另存
theorem offeredMaterial (pleadingAdmitted offerAdmitted answerRead : Prop)
    (a : ¬pleadingAdmitted) (b : ¬offerAdmitted) :
    (pleadingAdmitted ∨ offerAdmitted ∨ answerRead) ↔ answerRead := by grind

--@ 42575 42585 | 若普通通知日后第182日起诉，答辩不早于起诉，并在答辩后第15日听审，则听审距通知至少197日 | 仅法条顺序试算，排除提前路径，未假定听审实务固定期限
theorem tribunalLowerBound (sent suit answer hearing : Nat)
    (a : suit = sent+182) (b : suit ≤ answer) (c : hearing = answer+15) :
    sent+197 ≤ hearing := by omega

--@ 42581 42582 | 若赔偿仅为五十万封顶一般损害，代理费分档上限为十七万，逐项误按四成会高三万 | 无特别认定，假定费用基数等于实际收回额，未处理合理性裁量
theorem feeAfterLimit (g : Nat) (a : 500000 ≤ g) :
    fee60 (min g 500000) + 60*30000 = 24*500000 := by
  rw [Nat.min_eq_right a]
  unfold fee60
  decide
end MA.Procedure48
#print axioms MA.Procedure48.waiverNotice
#print axioms MA.Procedure48.confession
#print axioms MA.Procedure48.complaintAmounts
#print axioms MA.Procedure48.swornCalculation
#print axioms MA.Procedure48.laterCure
#print axioms MA.Procedure48.subsequentMove
#print axioms MA.Procedure48.missingEndorser
#print axioms MA.Procedure48.replacementCosts
#print axioms MA.Procedure48.amendmentScope
#print axioms MA.Procedure48.originalDate
#print axioms MA.Procedure48.assessmentWait
#print axioms MA.Procedure48.applicantDistinction
#print axioms MA.Procedure48.ageDuringSuit
#print axioms MA.Procedure48.delayedJudgment
#print axioms MA.Procedure48.restorationFeasible
#print axioms MA.Procedure48.lateSpecial
#print axioms MA.Procedure48.discoveryException
#print axioms MA.Procedure48.interimContrast
#print axioms MA.Procedure48.previousNotice
#print axioms MA.Procedure48.silenceAdvantage
#print axioms MA.Procedure48.receiptTie
#print axioms MA.Procedure48.shortenedClock
#print axioms MA.Procedure48.recordsLead
#print axioms MA.Procedure48.identification
#print axioms MA.Procedure48.expiryWindow
#print axioms MA.Procedure48.childRepose
#print axioms MA.Procedure48.accrualGap
#print axioms MA.Procedure48.tribunalSequence
#print axioms MA.Procedure48.findingLag
#print axioms MA.Procedure48.reportingGap
#print axioms MA.Procedure48.secondExam
#print axioms MA.Procedure48.bondComparison
#print axioms MA.Procedure48.zeroBond
#print axioms MA.Procedure48.separateNineties
#print axioms MA.Procedure48.feeKnots
#print axioms MA.Procedure48.lastTier
#print axioms MA.Procedure48.shortfall
#print axioms MA.Procedure48.fifthEnough
#print axioms MA.Procedure48.economicSeparate
#print axioms MA.Procedure48.commonOccurrence
#print axioms MA.Procedure48.proRata
#print axioms MA.Procedure48.netSource
#print axioms MA.Procedure48.protectedCredit
#print axioms MA.Procedure48.insuranceTender
#print axioms MA.Procedure48.parallelRates
#print axioms MA.Procedure48.rateCeiling
#print axioms MA.Procedure48.rateOrigin
#print axioms MA.Procedure48.noticeInterest
#print axioms MA.Procedure48.enhancedRate
#print axioms MA.Procedure48.sanctionsGate
#print axioms MA.Procedure48.allAppeals
#print axioms MA.Procedure48.appealOrigins
#print axioms MA.Procedure48.negligenceCut
#print axioms MA.Procedure48.aggregateComparison
#print axioms MA.Procedure48.painThreshold
#print axioms MA.Procedure48.improperImputation
#print axioms MA.Procedure48.distinctAge
#print axioms MA.Procedure48.parentalLimit
#print axioms MA.Procedure48.charityInterest
#print axioms MA.Procedure48.twoCaps
#print axioms MA.Procedure48.advanceCredit
#print axioms MA.Procedure48.accrualNotice
#print axioms MA.Procedure48.settlementSigners
#print axioms MA.Procedure48.secondRound
#print axioms MA.Procedure48.dependentCount
#print axioms MA.Procedure48.substituteAnswer
#print axioms MA.Procedure48.unanswered
#print axioms MA.Procedure48.redaction
#print axioms MA.Procedure48.admissionTrial
#print axioms MA.Procedure48.proofExpense
#print axioms MA.Procedure48.remainder
#print axioms MA.Procedure48.consentOrder
#print axioms MA.Procedure48.reportRole
#print axioms MA.Procedure48.preservedHarmless
#print axioms MA.Procedure48.priorExecution
#print axioms MA.Procedure48.noAutomaticStay
#print axioms MA.Procedure48.interlocutoryGap
#print axioms MA.Procedure48.discoveryCosts
#print axioms MA.Procedure48.supplementLimits
#print axioms MA.Procedure48.partialRemedy
#print axioms MA.Procedure48.refusedMotion
#print axioms MA.Procedure48.factualCopies
#print axioms MA.Procedure48.priorityMotion
#print axioms MA.Procedure48.offeredMaterial
#print axioms MA.Procedure48.tribunalLowerBound
#print axioms MA.Procedure48.feeAfterLimit
