import Std
namespace MA.Homes51
/- All events, intervals, procedural stages and identities are within the same matter
unless an example explicitly compares different cases. A false trigger never decides
an unmodelled alternative cause of action. -/
inductive PropertyIssue where
 | descentOrDevise | fiduciarySale | execution | qualifiedRedemption | unrelated
 deriving DecidableEq
def longDemise (original elapsed : Nat) (holds : Bool) (issue : PropertyIssue) :=
 let threshold := decide (100≤original ∧ 50≤original-elapsed)
 (threshold && issue != .unrelated,threshold && holds)
--@ 40312 | 期限百年且恰余五十年，所列继承等事项按完全所有权处理，承租或受让人身份另有独立效果 | 整年边界，存续土地租赁，holds指承租人或受让人，赎回限抵押或执行；不得推广一般所有权
theorem decliningEstate :
 longDemise 99 0 true .execution=(false,false) ∧
 longDemise 100 50 true .descentOrDevise=(true,true) ∧
 longDemise 100 51 true .fiduciarySale=(false,false) ∧
 longDemise 100 50 true .unrelated=(false,true) ∧
 longDemise 100 50 false .qualifiedRedemption=(true,false) := by decide
--@ 40312 | 最后仍取得自由地产权人拟制的年点等于原期限减五十 | 自始不少于一百年，固定承租身份、未提前终止，不将年度网格替代年中时点
theorem lastFreehold (n t : Nat) (h : 100≤n) :
 (longDemise n t true .execution).2=true ↔ t≤n-50 := by
 simp [longDemise,h];omega
structure Slice where
 sufferance : Bool
 possesses : Bool
 occupies : Bool
 detains : Bool
 attributable : Nat
def periodDue (s : Slice) :=
 if s.sufferance && s.possesses && (s.occupies || s.detains) then s.attributable else 0
def recoverPartial (possesses : Bool) (allocated : Nat) :=
 if possesses then allocated else 0
--@ 40324 40327 | 无权继续占有期间，扣留一部分而不实际居住仍可能负担租金；仅收回该部分应分担额 | 假定占有及容忍租赁身份已证，每个不重叠租段逐项核，份额依法外定，非面积等分或按原约自动定价
theorem partialDetention (portion remainder : Nat) (h : 0<remainder) :
 periodDue ⟨true,true,false,true,portion⟩ = recoverPartial true portion ∧
 periodDue ⟨true,true,false,true,portion⟩ < portion+remainder ∧
 periodDue ⟨true,false,false,false,portion⟩ = 0 := by
 simp [periodDue,recoverPartial,h]
def necessaries (dwelling debtor family : Bool) := dwelling && (debtor || family)
--@ 40293 40324 | 占有租金责任和生活必需品债权不能合并为一个测试，家人单独居住足以改变分类 | 已有住房租金债，第一例纯扣留无人居住，第二例保留占有并由家人住，非断定优先受偿或免责
theorem occupiedFamily :
 periodDue ⟨true,true,false,true,60⟩=60 ∧ necessaries true false false=false ∧
 necessaries true false true=true ∧ necessaries false true true=false := by decide
def proofRoute (due writing showsTerms : Bool) :=
 (due, writing && showsTerms, writing && showsTerms)
def representative (qualified creditorDecedent accruedLifetime : Bool) :=
 (qualified && creditorDecedent && accruedLifetime,qualified && !creditorDecedent && accruedLifetime)
--@ 40327 40328 40329 | 分担租金可诉合同，未有载明租约条款的文书不抹去请求权，由合格遗产代表按应收或应付方向承接生前欠款 | 任一当事人可用适格书证，后两位按原告和被告，限定一方死亡，文书不自动证明数额
theorem eitherSide :
 recoverPartial true 125=125 ∧ proofRoute true false false=(true,false,false) ∧
 proofRoute true true true=(true,true,true) ∧ representative true true true=(true,false) ∧
 representative true false true=(false,true) ∧ representative true true false=(false,false) := by decide
def routes (own lawfulAlternative : Bool) :=
 (own,lawfulAlternative)
--@ 40328 40329 40330 | 排除死后才发生的欠租进入生前欠款程序并不剥夺原本另有的房东合法追租权 | 仅保留已合法成立的替代权利，不创设诉因，不允许重复受偿；限前述合同义务范围
theorem retainedRemedy :
 routes (representative true false false).2 true=(false,true) ∧
 routes (proofRoute true false false).1 false=(true,false) ∧
 routes (representative true true true).1 true=(true,true) := by decide
inductive Cause where
 | surrender | impliedSurrender | nonpaymentNotice | death | other
 deriving DecidableEq
def endsHere (lifeOrContingency writtenOrWill : Bool) (why : Cause) :=
 lifeOrContingency || (writtenOrWill && why != .other)
def parts (applies prepaid : Bool) (period elapsed : Nat) :=
 if applies && decide (elapsed<period) then
    (elapsed, if prepaid then period-elapsed else 0)
 else (0,0)
--@ 40331 40332 | 预付租金的提前终止情形，已过段与可主张返还的未过段恰好穷尽本租期 | parts输出占同一期租金的份额分子，分母为期间长度。第一位为归属份额，不再向已付清者另收
theorem conserve (period elapsed : Nat) (h : elapsed<period) :
 (parts true true period elapsed).1+(parts true true period elapsed).2=period := by
 simp [parts,h];omega
--@ 40331 40332 | 正的可退时长恰要求列明事由成立、预先付清、在租期截止前终止 | 只认终止前付清这一支，未处理部分预付、抵销、费用与金额舍入
theorem prepaidIff (applies prior : Bool) (period elapsed : Nat) :
 0<(parts applies prior period elapsed).2 ↔ applies=true ∧ prior=true ∧ elapsed<period := by
 cases applies <;> cases prior <;> simp [parts] <;> split <;> omega
--@ 40331 40332 | 普通书面租约的合意交回、法律上交回与不付租金通知分别适格，此外的普通原因不自动获比例返还 | 第一标志专指出租人的生存或偶发事件可终止地产按条件实际届终。第二支须实际依法终止，不是仅曾发信
theorem endSource :
 endsHere false true .surrender=true ∧ endsHere false true .impliedSurrender=true ∧
 endsHere false true .nonpaymentNotice=true ∧ endsHere false true .death=true ∧
 parts (endsHere false true .other) true 30 12=(0,0) ∧
 parts (endsHere true false .other) true 30 12=(12,18) ∧
 parts (endsHere false true .death) false 30 12=(12,0) ∧
 parts (endsHere false true .death) true 30 30=(0,0) := by decide
def shield (tenantTerm property effect wrong relatedLoss place accessory : Bool) :=
 tenantTerm && property && effect && wrong && relatedLoss && (place || accessory)
def childTerm (tenantTerm property parent childOccupies automatic landlordOption : Bool) :=
 tenantTerm && property && parent && childOccupies && (automatic || landlordOption)
--@ 40300 40307 | 第三人因相连楼梯处房东过失受伤的免责和以孩子入住为由允许房东终止的约款各自无效 | 只判约款效力。前者含赔偿及免责等实际效果，后者含现有或将有孩子，承租人已订约，终止权限须以此为触发
theorem invalidTerms :
 shield true true true true true false true=true ∧
 shield true true true false true false true=false ∧
 childTerm true true true true false true=true ∧
 childTerm true true true true true false=true ∧
 childTerm true true true false false true=false := by decide
--@ 40307 40331 40332 | 仅凭无效子女条款不能构成有效终止再求比例分配，另有独立有效交回则可触发 | 无其他或有地产消灭原因，按三十天中十二天前付清本期，比较另行交回与只援引条款
theorem noSyntheticEnd :
 childTerm true true true true true false=true ∧
 parts (endsHere false true .other) true 30 12=(0,0) ∧
 parts (endsHere false true .surrender) true 30 12=(12,18) := by decide
structure Stay where
 schoolGroup : Bool := false
 licensed : Bool := true
 overThirty : Bool := false
 threeMonths : Bool := false
 shortRate : Bool := true
 nuisance : Bool := false
 damage : Bool := false
 interference : Bool := false
structure Quit where
 days : Nat
 written : Bool := true
 delivered : Bool := true
 operator : Bool := true
 statesNuisanceOrInterference : Bool := false
 statesDamage : Bool := false

def will17 (s : Stay) := !s.schoolGroup && s.licensed && s.threeMonths
def middle (s : Stay) := s.schoolGroup || (s.overThirty && !s.threeMonths)
def served (q : Quit) := q.written && q.delivered && decide (7≤q.days)
def minimum17 (s : Stay) (q : Quit) := middle s && served q && q.operator
def specific (s : Stay) (q : Quit) :=
 (s.nuisance || s.interference) && q.statesNuisanceOrInterference
def exception17 (s : Stay) (q : Quit) (damageCounts : Bool) :=
 will17 s && s.shortRate && served q && (specific s q || (s.damage && damageCounts && q.statesDamage))
--@ 40308 | 学生团体例外与三月成就时间相互区分，第二句七日门槛与第一句任意租赁不能同一时点同时触发 | 学生团体限条列兄弟会、姊妹会及教育机构宿舍。两种时长均为连续实住，三个月按日历，不用九十天替换
theorem disjointPeriods (s : Stay) : will17 s=true → middle s=false := by
 simp [will17,middle];grind
def midCase : Stay := {overThirty:=true}
def longCase : Stay := {midCase with threeMonths:=true}
--@ 40308 | 第三十一日才进入普通短住占用七日门槛，满第三个月转出，宿舍不问时长，后句不以领照为文义条件 | 第二句只检运营人给占用者书面七日通知必要条件。未领照合法性另审，不推定此前无任何保护
theorem shortLodging :
 minimum17 {} {days:=7}=false ∧ minimum17 midCase {days:=7}=true ∧
 minimum17 midCase {days:=6}=false ∧ minimum17 midCase {days:=7,operator:=false}=false ∧
 minimum17 {midCase with licensed:=false} {days:=7}=true ∧
 minimum17 longCase {days:=7}=false ∧ will17 longCase=true ∧
 minimum17 {schoolGroup:=true} {days:=7}=true ∧ will17 {longCase with schoolGroup:=true}=false := by decide
--@ 40308 | 七日特例中的重大损坏有列举而末尾具体说明仅点名妨害或干扰，双读分歧的充要条件 | 两支均要求七日书面送达及日付或周付。宽读把重大损坏的具体说明也视为足够。已述另一合格原因时无差
theorem damageOnly (s : Stay) (q : Quit) :
 (exception17 s q true=true ∧ exception17 s q false=false) ↔
 will17 s=true ∧ s.shortRate=true ∧ served q=true ∧ specific s q=false ∧
 s.damage=true ∧ q.statesDamage=true := by
 simp [exception17]
 grind
def ordinaryShort (interval notice : Nat) := max interval 30 ≤ notice
def damageStay : Stay := {longCase with damage:=true}
def week : Quit := {days:=7,statesDamage:=true}
--@ 40308 40296 | 实住满三月周付、仅重大损坏明载时，七日特例双读分歧而普通三十日尚未届满 | 已证为重大损坏但未另证妨害。普通任意租赁按短于三个月租期、书面已送且终止日适格，排除欠租
theorem listedDamage :
 exception17 damageStay week true=true ∧ exception17 damageStay week false=false ∧
 ¬ordinaryShort 7 7 ∧ ordinaryShort 7 30 ∧ ¬ordinaryShort 45 30 := by
 unfold ordinaryShort;decide
--@ 40308 40296 | 同一明确妨害和七日书面通知仍须支付周期为日或周；普通书面时距对周付和半月付均不少于三十日 | 持续制造或容许妨害，例中支付间隔短于三个月，其他送达条件已真
theorem weeklyNuisance :
 exception17 {longCase with nuisance:=true} {days:=7,statesNuisanceOrInterference:=true} false=true ∧
 exception17 {longCase with nuisance:=true} {days:=7} true=false ∧
 exception17 {longCase with nuisance:=true,shortRate:=false} {days:=7,statesNuisanceOrInterference:=true} true=false ∧
 ¬ordinaryShort 15 7 := by unfold ordinaryShort;decide
def rentQuit (written noticeToPay previousWithinYear properTender : Bool)
 (noticeDays tenderDay answerDay : Nat) :=
 written && decide (14≤noticeDays) &&
 !(properTender && !previousWithinYear && decide (tenderDay≤if noticeToPay then 10 else answerDay))
--@ 40296 40308 | 满三月成任意租赁不自动适用七日欠租通知。非重复欠租给足十四日也受十日内付清补救限制 | 正常欠租、书面送达、无政府迟发。未附告知按法定答辩日延长，例已起诉且当日不早于第十日，前件限定过去十二月同类房东通知
theorem noticeOmission :
 will17 longCase=true ∧ rentQuit true true false false 7 0 23=false ∧
 rentQuit true true false true 14 10 23=false ∧ rentQuit true true false true 14 11 23=true ∧
 rentQuit true false false true 14 23 23=false ∧ rentQuit true false true true 14 10 23=true := by decide
def voucherDelay (publicDelay salary : Bool) (continuance paidDay : Nat) (rent interest costs : Bool) :=
 (publicDelay && !salary && decide (7≤continuance),
 publicDelay && !salary && decide (7≤continuance ∧ paidDay≤continuance) && rent && interest && costs)
--@ 40296 | 政府住房券迟交造成欠租时，法庭延期与视作从未终止所需条件不同；工资例外 | 占有诉讼，法庭已通知机关，续期内全额向房东提出租金、利息、诉费，第一位仅检实际延期是否达到下限
theorem tenderCosts :
 voucherDelay true false 7 7 true true false=(true,false) ∧
 voucherDelay true false 7 7 true true true=(true,true) ∧
 voucherDelay true false 7 8 true true true=(true,false) ∧
 voucherDelay true true 7 7 true true true=(false,false) := by decide
def holdover (entitled lessee terminated still noRight : Bool) :=
 entitled && lessee && terminated && still && noRight
def lawfulRecovery (entryAuthorized peaceable through239 otherProcess : Bool) :=
 entryAuthorized && peaceable && (through239 || otherProcess)
--@ 43066 40094 40296 | 住宅任意租赁仅指称故意损坏且仅过四日，普通通知不足，不能由此触发期满无权留居这一路径。期限足也不能自行强行进入 | Bech案检验法律前提，排除特别房屋和独立法定原因。即便占有请求成立仍须合法程序；peaceable为实际和平进入
theorem noInstantWaste :
 ¬ordinaryShort 7 4 ∧ holdover true true false true true=false ∧
 holdover true true true true true=true ∧ lawfulRecovery true true false false=false ∧
 lawfulRecovery true false true false=false ∧ lawfulRecovery true true true false=true := by
 unfold ordinaryShort;decide
def decreeRoute (decree improvement reasonableTitle : Bool) (years : Nat) :=
 decree && !(improvement && (decide (6≤years) || reasonableTitle))
--@ 43066 | 登记确认裁判的特别追占例外中，六年和善信权源为选择，改建条件的位置影响结论 | 改建者及其继受身份已核。六年为紧接裁判的实际占有，善信指裁判时有理由相信有效，按改建同时限定两支的读法
theorem registrationException :
 decreeRoute true true false 5=true ∧ decreeRoute true true false 6=false ∧
 decreeRoute true true true 1=false ∧ decreeRoute true false true 1=true := by decide
structure Residence where
 unrelated : Bool
 boardLodging : Bool
 nursingMedicalOrHealth : Bool
 lifetime : Bool
 exceedsYear : Bool
def continuing (r : Residence) :=
 r.unrelated && r.boardLodging && r.nursingMedicalOrHealth && (r.lifetime || r.exceedsYear)
def inScope17A (r : Residence) (excludedTreatment facility71 : Bool) :=
 !(continuing r || excludedTreatment || facility71)
--@ 24817 40309 | 恰一年、超过一年和终身协议改变持续照护机构排除，住宿与服务地点不同本身不解除排除 | 餐宿和护理、医疗或健康服务同一约定，为无亲属关系者提供，比较没有其他排除的单一同质机构
theorem continuityException :
 inScope17A ⟨true,true,true,false,false⟩ false false=true ∧
 inScope17A ⟨true,true,true,false,true⟩ false false=false ∧
 inScope17A ⟨true,true,true,true,false⟩ false false=false ∧
 inScope17A ⟨false,true,true,true,false⟩ false false=true ∧
 inScope17A ⟨true,true,false,false,true⟩ false true=false := by decide
structure Coverage where
 lawful : Bool := true
 licensed : Bool := false
 funded : Bool := false
 operated : Bool := false
 paysProgram : Bool := true
 kitchen : Bool := true
 bathroom : Bool := true
 aloneFamily : Bool := true
def ordinary17A (s : Coverage) :=
 s.lawful && (s.licensed || s.funded || s.operated) && s.paysProgram &&
 s.kitchen && s.bathroom && s.aloneFamily
inductive Applicability where
 | preserved | excluded | unresolved
 deriving DecidableEq
def coverageResult (s : Coverage) (proceduresBefore : Bool) :=
 if ordinary17A s then Applicability.preserved
 else if proceduresBefore then .excluded else .unresolved
--@ 40309 40094 40308 43066 | 在范围内的合格服务对象保留三套明引保障，欠缺独用或家庭条件者须在驱逐前取得完整程序才触发明文排除 | 先排除特殊机构且核实住宅项目及客户。保留只指转引适用，仍须各法自有要件；未满足排除时不反推全部保障当然适用
theorem proceduralSavings :
 coverageResult {licensed:=true} true = .preserved ∧
 coverageResult {licensed:=true,aloneFamily:=false} false = .unresolved ∧
 coverageResult {licensed:=true,aloneFamily:=false} true = .excluded ∧
 coverageResult {funded:=true,kitchen:=false} true = .excluded ∧
 coverageResult {operated:=true} false = .preserved ∧
 lawfulRecovery true true false false=false ∧ will17 midCase=false ∧
 holdover true true false true true=false := by decide
structure Process where
 posted : Bool := true
 occupantNotice : Bool := true
 departmentNotice : Bool := true
 reasonsFactsSources : Bool := true
 rightsAndLaw : Bool := true
 requested : Bool := false
 fileAccess : Bool := false
 neutralPrompt : Bool := true
 convenient : Bool := true
 partiesHeard : Bool := true
 providerRequests : Bool := false
 occupantRequests : Bool := false
 agreedDateKept : Bool := false
 businessDays : Nat := 4
 writtenDecision : Bool := true
 copiesAndAppeal : Bool := true
 afterClosing : Nat := 10
def hearingGate (s : Process) :=
 decide (4≤s.businessDays ∧ s.businessDays≤14) ||
 (s.providerRequests && s.occupantRequests && s.agreedDateKept)
def safeguards (s : Process) :=
 s.posted && s.occupantNotice && s.departmentNotice && s.reasonsFactsSources && s.rightsAndLaw &&
 (!s.requested || s.fileAccess) && s.neutralPrompt && s.convenient && s.partiesHeard &&
 hearingGate s && s.writtenDecision && s.copiesAndAppeal && decide (s.afterClosing≤10)
--@ 40309 | 提出调档要求后，不让查阅复制即使送达、听证及裁决都及时也不满足程序门槛，另须给主管部门通知 | 含每处显著浅白张贴、书面送达、事实来源、条款及代理权告知、公允主持和双方质证、书面认定结论和救济告知。卷宗含拟用不利资料
theorem accessBefore :
 safeguards {}=true ∧ safeguards {requested:=true}=false ∧
 safeguards {requested:=true,fileAccess:=true}=true ∧
 safeguards {departmentNotice:=false}=false ∧ safeguards {copiesAndAppeal:=false}=false := by decide
--@ 40309 | 四至十四个工作日含端点，任一单方延迟请求均不足以容许第十五工作日，决定另从听证结束算十日 | 听证从主管机关收到通知算，双方改期须共同要求且实际遵守另定日期，例无顺延或更早有效听证
theorem hearingWindows :
 safeguards {businessDays:=3}=false ∧ safeguards {businessDays:=4}=true ∧
 safeguards {businessDays:=14}=true ∧
 safeguards {businessDays:=15,providerRequests:=true,agreedDateKept:=true}=false ∧
 safeguards {businessDays:=15,providerRequests:=true,occupantRequests:=true,agreedDateKept:=true}=true ∧
 safeguards {businessDays:=14,afterClosing:=11}=false := by decide
def merits (preponderance withinNotice written essential substantial likelyDespiteAccommodation : Bool) :=
 preponderance && withinNotice && ((written && essential && substantial) || likelyDespiteAccommodation)
--@ 40309 | 容纳措施后仍极可能损及他人时可不依赖书面重大违约，但不能避开原通知所列事由和提供方优势举证 | harm涵盖其他住户、员工或邻人的身心福祉，实质程度、可能性和合理便利属外部事实
theorem separateGrounds :
 merits true true false false false true=true ∧
 merits true false true true true true=false ∧ merits false true true true true true=false ∧
 merits true true true true false false=false ∧ merits true true true true true false=true := by decide
def delayOpening (lateWithoutAlternative : Bool) (entitled actualTermination : Bool) :=
 (lateWithoutAlternative,holdover entitled true actualTermination true true)
--@ 40309 43066 | 机关迟延未及时听证时提供方不因本条受阻，但尚未合法终止不足以用承租人留居支取得占有 | 请求启动与实体权利分开；不处理其他诉因或临时移送，先核双方未改期及迟延已发生
theorem proceduralNotMerits :
 hearingGate {businessDays:=15}=false ∧ delayOpening true true false=(true,false) ∧
 delayOpening true true true=(true,true) := by decide
def pendingAid (s : Coverage) (beforeDecision requested : Bool) :=
 (s.funded || s.operated) && beforeDecision && requested
def rehousing (client confirmed homeless : Bool) := client && confirmed && homeless
--@ 40309 | 仅持许可不足以开启裁决前增援途径，确认驱逐后另有本部门将无家可归客户安置义务 | 限(c)程序，持许可各例缺普通条件。请求为保护所列人员，及时援助按机关合理判断。安置为协助取得适当可得且限制最小住房
theorem assistanceSplit :
 pendingAid {licensed:=true,paysProgram:=false} true true=false ∧
 pendingAid {funded:=true,paysProgram:=false} true true=true ∧
 pendingAid {operated:=true,paysProgram:=false} false true=false ∧
 rehousing true true true=true ∧ rehousing true true false=false := by decide
def courtReview (notice denial filed : Nat) (rehearing extension agencyStay courtStay : Bool) :=
 let start := if rehearing then denial else notice
 (decide (start≤filed) && (decide (filed≤start+30) || extension),agencyStay || courtStay)
--@ 40309 22323 | 及时申请复听将通常三十日审查钟改从收到拒绝通知算，及时向高等法院起诉不当然停止执行 | 受不利最终裁决且可审。复听分支限已拒，extension指期限内请求并因正当理由获准且实际未过延期，执行停止另有有效决定
theorem appealShift :
 courtReview 1 25 40 true false false false=(true,false) ∧
 courtReview 1 25 40 false false false false=(false,false) ∧
 courtReview 1 25 55 true false false true=(true,true) ∧
 courtReview 1 25 56 true false false false=(false,false) := by decide
structure Site where
 zoneOK : Bool := true
 exempt : Bool := false
 administeringOwner : Bool := false
 hasRoom : Bool := true
 available : Bool := true
 reserved : Bool := true
 lawful : Bool := true
def premises (s : Site) :=
 (s.zoneOK || s.exempt) && !s.administeringOwner
def unitBase (s : Site) :=
 s.hasRoom && s.available && s.reserved && s.lawful
def linked (s : Site) (building unit : Bool) :=
 building=(premises s && unit) ∧ unit=(unitBase s && building)
def greatestPair (s : Site) := premises s && unitBase s
--@ 15605 15606 | 单栋只有一个候选住房时，所有独立条件成立仍有真假两组互相自洽解 | 对房产须有合格住房、住房须位于合格房产的互指作布尔等式试验。不能只用这种递归决定资格
theorem circularQualification :
 linked {} true true ∧ linked {} false false ∧
 ¬linked {administeringOwner:=true} true true ∧
 linked {zoneOK:=false,exempt:=true} true true := by
 unfold linked premises unitBase;decide
--@ 15605 15606 | 存在同时为真的资格解恰等于独立房产条件与独立住房条件同时满足 | 单个候选而无同栋其他合格住房。以最大解为筛选约定，不是主管机关解释，入住前核验仍须另过
theorem greatestIff (s : Site) : linked s true true ↔ greatestPair s=true := by
 simp [linked,greatestPair]
def roomStatus (approved occupied grace : Bool) := approved && (occupied || grace)
def lodgingShape (kitchen bath sharedKitchen sharedBath : Bool) := (kitchen || sharedKitchen) && (bath || sharedBath)
--@ 15604 15605 40309 | 有共用厨房卫浴的单室住房可过设施定义与居住门槛，却不一定满足第十七A条户内厨房卫浴条件 | 个人单间，符合卫生和项目要求，厨房卫浴限定同一法定住房单元，若整套共用部分也属本单元则须改判，未排除程序救济
theorem sharedServices :
 lodgingShape false false true true=true ∧ roomStatus (greatestPair {}) true false=true ∧
 ordinary17A {funded:=true,kitchen:=false,bathroom:=false}=false ∧
 ordinary17A {funded:=true}=true := by decide
inductive Lessee where
 | provider | client
 deriving DecidableEq
def inspection (who : Lessee) (dmh annualDmh city agent : Bool) :=
 match who with
 | .provider => dmh && annualDmh
 | .client => city || agent
def contractDocs (who : Lessee) (lease payment voucher occupancy participant : Bool) :=
 lease && payment && voucher && (if who=.provider then occupancy else participant)
def preLease (request authorization finalAgency execute : Nat) :=
 request≤authorization ∧ authorization≤finalAgency ∧ finalAgency<execute
--@ 15604 15606 15610 15611 | 客户自租和提供方承租的单据与检查路径不可互换，核准必须先于签租约 | 已至首个年度再检日，DMH首检和年检、地方卫生或管理机构首检均指批准；三份共同文件须分别使用相应当事人及附录，非由管理机构代签
theorem signBeforeUse :
 inspection .client false false true false=true ∧ inspection .provider true false true false=false ∧
 inspection .provider true true false false=true ∧
 contractDocs .provider true true true true false=true ∧
 contractDocs .client true true true true false=false ∧
 contractDocs .client true true true false true=true ∧
 preLease 1 2 4 5 ∧ ¬preLease 1 2 4 4 := by unfold preLease;decide
def initialDMH (money support owner manager related cohabitsRelative selection : Bool) :=
 money && support && !(owner || manager || related || cohabitsRelative) && selection
--@ 15604 15607 15608 | 即便入选且经济适格，与业主近亲同住仍阻初始资格；不具直接承租资格本身不能排除通过服务方居住 | 支持服务或个案管理及机关核准已具备，亲属限本规则定义，最后一例由服务方独立选择且无其他失格
theorem householdExclusion :
 initialDMH true true false false false true true=false ∧
 initialDMH true true false true false false true=false ∧
 initialDMH true true false false false false false=false ∧
 initialDMH true true false false false false true=true := by decide
def charge100 (net : Nat) (utilities : Bool) :=
 if utilities then 30*net else 35*net
def sixMonth (net limit contract elapsed : Nat) (utilities : Bool) :=
 limit<net ∧ 100*contract≤charge100 net utilities ∧ 6≤elapsed
--@ 15607 15609 15604 | 单人整套且金额持续不变时，免缴公用费而达六个月失格线、自负公用费却未达线的精确区间 | 同口径月净收入和月限额，乘百避免舍入，公用费含自付任一合格项。elapsed从两项首次同时成就起算，反事实同起日检验
theorem utilityInterval (income limit rent months : Nat) :
 (sixMonth income limit rent months false ∧ ¬sixMonth income limit rent months true) ↔
 limit<income ∧ 6≤months ∧ 30*income<100*rent ∧ 100*rent≤35*income := by
 simp [sixMonth,charge100];omega
--@ 15607 15609 | 收入严格超过而居住费达到合同租金即可计时；第五个月、收入恰平、公用费自付分别改变门槛 | 单人全套，3500为按净收入一万计算的百分之三十五，另有失格事由另审
theorem lossLimit :
 sixMonth 10000 9999 3500 6 false ∧ ¬sixMonth 10000 10000 3500 6 false ∧
 ¬sixMonth 10000 9999 3500 5 false ∧ ¬sixMonth 10000 9999 3500 6 true := by
 unfold sixMonth charge100;decide
def subsidyHundred (prorated monthly : Nat) : Int := (100:Int)*prorated-monthly
--@ 15609 15607 | 一间居住单元分摊租金低于居住费而整套租金更高，可同时出现字面负差与整套失格门槛未触发 | 不把负差当应追回款，不擅自截零。整套两千、分摊五百，居住费六百，其他收入条件满足。实际按指导核
theorem negativeRaw :
 subsidyHundred 500 (charge100 2000 true) = -10000 ∧
 ¬sixMonth 2000 1900 2000 6 true ∧ sixMonth 2000 1900 500 6 true := by
 unfold sixMonth charge100;decide
def vacancy (prorated : Nat) (inGrace : Bool) :=
 if inGrace then (prorated,0) else (0,prorated)
--@ 15605 15609 15611 | 服务方承租空房在宽限内由管理机构全付，过期后补助归零且对应租金负担转给服务方 | 已核准整套住房的空房情形，单间分摊时只表示该室对应部分，其他居住房间分别核。宽限期由指导确定
theorem graceConservation (rent : Nat) (grace : Bool) :
 (vacancy rent grace).1+(vacancy rent grace).2=rent ∧
 (roomStatus true false grace=true ↔ grace=true) ∧
 (grace=true → (vacancy rent grace).1=rent) ∧
 (grace=false → (vacancy rent grace).2=rent) := by cases grace <;> simp [roomStatus,vacancy]
def changedDMH (old current : Nat) :=
 130*old≤100*current ∨ 100*current≤70*old
def notifyChange (who : Lessee) (clientReport providerReport : Bool) (day : Nat) :=
 decide (day≤30) && if who=.client then clientReport else providerReport
--@ 15609 15611 | 增减三成按原值比较且恰三成均要报告，三十日期限由承租方承担，管理机构核定另行通知 | 原月收入正数，天数从变更开始，另须按时复核和通知三方，未因收入信息转交服务方就视作机构收妥
theorem swing :
 changedDMH 1000 1300 ∧ changedDMH 1000 700 ∧
 ¬changedDMH 1000 1299 ∧ ¬changedDMH 1000 701 ∧
 notifyChange .provider true false 30=false ∧ notifyChange .provider false true 30=true ∧
 notifyChange .client true false 31=false := by unfold changedDMH;decide
def firstChargeMonth (report verify : Nat) (increase : Bool) :=
 max report verify + if increase then 2 else 1
--@ 15609 | 每月一日固定缴款时，报告和核验中较晚事项后的上调比下调晚一个缴款月 | 按同一档案的月份序数，两事件均在当月缴款后。排除追溯调整和其他缴款安排
theorem adjustmentMonth (report verify : Nat) :
 firstChargeMonth report verify true = firstChargeMonth report verify false + 1 := by
 simp [firstChargeMonth]
def otherStart (documents newPayments : Bool) := documents && newPayments
def alternate (samePlace documents newPayments searchEnded renewed : Bool) :=
 otherStart documents newPayments || (!samePlace && searchEnded && !renewed)
--@ 15607 15608 | 获得另一住房补贴时，同址与异地方案在已过寻房期、未重新转介且新补贴文件和付款未齐时才分叉 | 均已申请且获给，异地须另含有效新租约。renewed限因另项补贴失去而获DMH转介，未将转介推为必然续发
theorem exchangeGap (docs paid expired referred : Bool) :
 (alternate true docs paid expired referred=false ∧ alternate false docs paid expired referred=true) ↔
 (docs=false ∨ paid=false) ∧ expired=true ∧ referred=false := by
 cases docs <;> cases paid <;> cases expired <;> cases referred <;> decide
def lossEffect (who : Lessee) (lost validIndependentEnd : Bool) (rent reduction : Nat) :=
 (if lost then if who=.client then rent else min reduction rent else 0,validIndependentEnd)
--@ 15608 15610 15607 43066 | 客户自租失去补贴时承担全租但租赁不因该事实终止；由服务方签约时服务方负担相应余额 | 已依各自补贴终止程序，无替代补贴，提供方例净余额按凭证外定。第二位只记录独立有效终止原因
theorem rentNotEviction :
 lossEffect .client true false 1350 500=(1350,false) ∧
 lossEffect .provider true false 1350 500=(500,false) ∧
 holdover true true (lossEffect .client true false 1350 500).2 true true=false := by decide
def waiver38 (interest purposes statutory granted : Bool) :=
 interest && purposes && !statutory && granted
--@ 15603 15612 40309 | 补贴实施规定的专门例外与裁量免除不能取消与其相冲突的法定听证保障 | 仅DMH租赁补助，在第十七A条替代程序已经适用时测试。前两参数均为主管机关认定严格遵从将相悖
theorem statutoryFloor (a b c : Bool) :
 waiver38 a b true c=false ∧ hearingGate {businessDays:=3}=false := by simp [waiver38,hearingGate]
structure Applicant where
 applied : Bool := true
 intends : Bool := true
 relevant : Bool := true
 mhProgram : Bool := false
 dtaProgram : Bool := false
def within57 (r : Applicant) := r.relevant && (r.applied || r.intends)
def enrollment (r : Applicant) := r.applied && within57 r && (r.mhProgram || r.dtaProgram)
def ceilingPct (risk : Bool) := if risk then 60 else 50
def overLimit (stated ami : Nat) (risk : Bool) :=
 decide (ceilingPct risk*ami<100*stated)
def incomeRoutes (r : Applicant) (matchVerified risk : Bool) (stated ami : Nat) :=
 let selected := enrollment r && matchVerified
 (selected,selected && !overLimit stated ami risk,selected && overLimit stated ami risk)
--@ 15700 15701 15702 | 有意申请者已在适用范围，但未申请不触发申请人收入推定。仅参加非可比项目亦不足 | RAFT或确认同类项目。两项program指已由主管机关认定收入门槛可比且确实参加，非泛指所有医保或福利
theorem applicantLimit :
 within57 {applied:=false}=true ∧ enrollment {applied:=false,mhProgram:=true}=false ∧
 enrollment {}=false ∧ enrollment {dtaProgram:=true}=true ∧
 enrollment {relevant:=false,mhProgram:=true}=false := by decide
--@ 15702 15707 | 同一家庭的已核匹配不问申报超限与保留明列例外两种收入推定程序异判，恰在匹配且申报高于适用线 | 限2027财年行政方案第22至23页，57.08只转引。第三位为该情形追加核查，不是最终拒绝。另核法律位阶及推定能否反证
theorem incomeDisagreement (r : Applicant) (matched risk : Bool) (stated ami : Nat) :
 incomeRoutes r matched risk stated ami=(true,false,true) ↔
 enrollment r=true ∧ matched=true ∧ ceilingPct risk * ami < 100 * stated := by
 simp [incomeRoutes,overLimit];grind
def verifiedExample : Applicant := {mhProgram:=true}
--@ 15702 15707 | 家暴风险口径与一般口径恰在严格超过半数且不超过六成的区间改变是否继续推定 | 仅取自动核验成功的RAFT申请；风险须符合方案的住房不稳事实，正数同域家庭规模年中位收入，未舍入
theorem dvInterval (income ami : Nat) :
 ((incomeRoutes verifiedExample true false income ami).2.2=true ∧
  (incomeRoutes verifiedExample true true income ami).2.1=true) ↔
 50*ami<100*income ∧ 100*income≤60*ami := by
 simp [incomeRoutes,overLimit,ceilingPct,verifiedExample,enrollment,within57]
--@ 15702 15707 | 一般五万元相等不除推定，多一元或五万五千元则双读分流；风险路径六万元相等仍保留，匹配未核另办 | 假设中位十万元、同一家庭、同一时点，未核匹配不等于无资格，排除另有住房补贴文件推定
theorem verificationCliff :
 incomeRoutes verifiedExample true false 50000 100000=(true,true,false) ∧
 incomeRoutes verifiedExample true false 50001 100000=(true,false,true) ∧
 incomeRoutes verifiedExample true false 55000 100000=(true,false,true) ∧
 incomeRoutes verifiedExample true true 55000 100000=(true,true,false) ∧
 incomeRoutes verifiedExample true true 60000 100000=(true,true,false) ∧
 incomeRoutes verifiedExample true true 60001 100000=(true,false,true) ∧
 incomeRoutes verifiedExample false false 50000 100000=(false,false,false) := by decide
inductive Owner57 where
 | health | transition | unemployment | revenue
 deriving DecidableEq
inductive Field57 where
 | status | coverage | plan | benefit | householdIncome | insurancePayment | wageMatch | other
 deriving DecidableEq
def enumerated57 (o : Owner57) (f : Field57) :=
 match o with
 | .health => f == Field57.status || f == Field57.coverage || f == Field57.plan || f == Field57.benefit
 | .transition => f == Field57.status || f == Field57.benefit || f == Field57.householdIncome
 | .unemployment => f == Field57.insurancePayment
 | .revenue => f == Field57.wageMatch
def channel57 (o : Owner57) (f : Field57) (need request routed lawful : Bool) :=
 enumerated57 o f && need && request && routed && lawful
--@ 15703 15704 15705 | 资格资料清单按持有机关区分，四家共同入口仍须住房部门提出及合法、必要和指定流向 | 仅审明列资料适格，不排除另有个人信息依据。按明示目的，收件方为主管部门或受托机构，另须适用州和联邦规则，允许不等于命令
theorem dataMatrix :
 channel57 .health .benefit true true true true=true ∧
 channel57 .transition .householdIncome true true true true=true ∧
 channel57 .health .householdIncome true true true true=false ∧
 channel57 .revenue .wageMatch true true true true=true ∧
 channel57 .unemployment .wageMatch true true true true=false ∧
 channel57 .unemployment .insurancePayment true true true true=true ∧
 channel57 .revenue .wageMatch true false true true=false ∧
 channel57 .health .plan true true true false=false := by decide
--@ 15703 15704 15705 | 失业保险付款与工资匹配有且只有各自一个明列通道 | 比较资格信息封闭清单，不把其他必要个人资料的宽泛条款自动并入
theorem uniqueSource (o : Owner57) :
 ((enumerated57 o .wageMatch=true ↔ o=.revenue) ∧
  (enumerated57 o .insurancePayment=true ↔ o=.unemployment)) := by cases o <;> decide
def safeguarded (received secured : Bool) := !received || secured
--@ 15703 15705 15706 | 资格数据获准传输不能抵消受托方收件后的保密保护义务，即使事实收到时形式路径不全 | 已收到即触发本项核查，独立审查其他法、存取保护与后续披露，不因未收件免除其他规则
theorem privacyIndependent :
 channel57 .health .plan true true true true=true ∧ safeguarded true false=false ∧
 channel57 .health .plan true true false true=false ∧ safeguarded true true=true := by decide
def personal (natural identified publicRecord intelligence evaluative offender : Bool) :=
 natural && identified && !(publicRecord || intelligence || evaluative || offender)
def holder (agency handles arrangement : Bool) := handles && (agency || arrangement)
def authorityHolder (authority writtenPublicArrangement : Bool) := authority || writtenPublicArrangement
def outsourced (agreement status obligations : Bool) := agreement && status && obligations
--@ 26655 15876 15879 | 合格公共代持事实可能已达成成文法身份，地方住房机构缺书面安排仍未满足委托条件 | 同一受托人仅就代办公共职能资料，arrangement可为事实安排，规章另查书面地位及义务告知。私人业务资料另判
theorem unwrittenGap :
 holder false true true=true ∧ authorityHolder false false=false ∧
 outsourced false true true=false ∧ outsourced true false true=false ∧ outsourced true true true=true := by decide
--@ 26655 15876 15879 | 身份可识别仍须排除公开记录或刑事记录等法定类别；不能用普通公开记录法豁免直接挡住本人查阅非公开个人资料 | 已核自然人及可直接联结，排除项限法定类别，排除仅针对本编个人资料定义，其他保护另核
theorem personalScope :
 personal true true false false false false=true ∧
 personal true true true false false false=false ∧ personal true true false false false true=false ∧
 personal false true false false false false=false ∧ personal true false false false false false=false := by decide
def secondUse (unrelated statute order explained recipients objections withholding signs : Bool) :=
 !unrelated || statute || order || (explained && recipients && objections && withholding && signs)
--@ 15877 15879 | 资料主体同意外部查阅不当然允许另一无关用途，只有签字而缺拒交后果告知不成知情书面同意 | 书面四项依次含用途保管、收件身份和保密、答询及异议、义务及后果，另有法条或司法命令专门允许则例外
theorem purposeSpecific :
 secondUse true false false true true true false true=false ∧
 secondUse true false false true true true true true=true ∧
 secondUse true false true false false false false false=true ∧
 secondUse true false false true true true true false=false := by decide
def logPair (outside automated feasible : Bool) :=
 (outside && (automated || feasible),outside)
--@ 26655 26656 15879 | 人工系统外部访问记录中，规章未明列的可行性限定造成较强义务的差集恰为外部访问且纯人工不可行 | 同一持有机构、资料主体身份可检索、仅访问而非后续独立使用，非电子纯人工，机构有能力时两者均要求
theorem auditDifference (external automated feasible : Bool) :
 logPair external automated feasible=(false,true) ↔ external=true ∧ automated=false ∧ feasible=false := by
 cases external <;> cases automated <;> cases feasible <;> decide
def urgent (physician emergency noConsent requested : Bool) :=
 physician && emergency && noConsent && requested
def laterNotice (access ended : Bool) := access && ended
--@ 26656 15879 | 治疗医生提出紧急请求时，须紧急状态阻碍授权才可走专门支，紧急结束后发生通知义务 | 医疗或精神资料，医生治疗本人，既无普通同意也无独立渠道。后段access指已实际依该例外访问
theorem followUp :
 urgent true true false true=false ∧ urgent true true true true=true ∧ urgent true true true false=false ∧
 laterNotice true false=false ∧ laterNotice true true=true ∧ laterNotice false true=false := by decide
def withhold (active prejudice : Bool) (now firstAnniversary bothDone : Nat) :=
 active && prejudice && decide (now<min firstAnniversary bothDone)
--@ 26656 15879 | 调查例外的时间上界等于一周年和调查完成且据此启动程序两个时刻中的较早者 | 给定仍在调查和可能严重损害有效执法至公开不合公益的个案判断。仅核时间上限，调查已结束或程序另有调取权时不能机械拒绝
theorem earlierEnd (now year proceedings : Nat) (active prejudice : Bool) :
 withhold active prejudice now year proceedings=true ↔
 active=true ∧ prejudice=true ∧ now<year ∧ now<proceedings := by
 simp [withhold, and_assoc] <;> grind
def response8 (day : Nat) (valid corrected offer recorded attached : Bool) :=
 decide (day≤30) && if valid then corrected else offer && (!recorded || attached)
--@ 15879 15880 26656 | 不成立的查阅异议仍应给陈述机会，已记陈述须随后附送；成立者不能只给陈述机会 | 已向本人发书面拒绝理由及上诉告知，三十日内调查异议，附送指后续同份资料。纠正包含应当开放查阅；争议内容更正另审法定标记义务
theorem objection :
 response8 30 false false true true true=true ∧ response8 30 false false true true false=false ∧
 response8 31 false false true true true=false ∧ response8 30 true false true true true=false ∧
 response8 30 true true false false false=true := by decide
def compulsory (barNotice feasible alreadyAware copyPossible : Bool) :=
 (!barNotice,!barNotice && !alreadyAware && copyPossible,feasible)
--@ 15879 26656 | 主体明知只明示影响附副本，并不自动免除立即通知；禁止通知时保留上位法程序张力 | 已送达强制命令，未发生其他可独立披露路径。第三位为法律及实际允许争取撤销的时间，另核州法合理通知前不得交付的规定
theorem priorKnowledge :
 compulsory false true true true=(true,false,true) ∧
 compulsory false true false true=(true,true,true) ∧
 compulsory true false false true=(false,false,false) := by decide
def officer (localBody : Bool) (named : Nat) (needed : Bool) :=
 (!localBody || decide (named=1),needed)
def filing (system created terminated character : Bool) := system && (created || terminated || character)
--@ 15876 15878 15881 26655 26656 22294 | 指定一名直接负责人不能免除系统变更通知和必要性审查；不按个人身份检索的普通汇总表不因含统计字段就成为该系统 | 以有效期内住房局为例，第一位仅本规章个体指定，needed为所收内容无过量；新建、终止或性质变化于一九七六年后
theorem systemNotice :
 officer true 1 false=(true,false) ∧ officer true 2 true=(false,true) ∧
 filing true false false true=true ∧ filing false true false false=false ∧
 filing true false true false=true ∧ filing true false false false=false := by decide
def report63 (name purpose count categories policy sources users compliance responsible : Bool) :=
 name && purpose && count && categories && policy && sources && users && compliance && responsible
--@ 22294 15881 15706 | 公告公开的是系统通知与汇编报告，不把应守密的逐人住房福利资料变成公开数据。漏自动化类别或责任人信息均不完整 | 限同时合格持有者。九位覆盖名称、性质目的、人数、种类和自动化、存留处置、来源、用途用户、合规措施和负责人三项资料
theorem reportVsRecord :
 report63 true true true true true true true true true=true ∧
 report63 true true true false true true true true true=false ∧
 report63 true true true true true true true true false=false ∧ safeguarded true false=false := by decide
def enforcement (deficient violation proposed : Bool) := (deficient,violation || proposed,violation)
--@ 15881 26657 41743 | 住房机关制定规则、审查后纠正与法庭预防性救济有别，仅拟违法可能足以申请预防措施 | 住房与再开发机构属专门规则范围，第一位指主管机关已认定程序缺陷，后两位为六十六A章预防救济与既成违法责任入口，损害另证
theorem preventive :
 enforcement true false false=(true,false,false) ∧
 enforcement false false true=(false,true,false) ∧ enforcement false true false=(false,true,true) := by decide
def time3B (ordinaryEnd discoveryEnd filed : Nat) (materialOrWillful disclose relevant : Bool) :=
 filed≤ordinaryEnd ∨ (materialOrWillful=true ∧ disclose=true ∧ relevant=true ∧ filed≤discoveryEnd)
--@ 41743 15881 | 一般责任起算三年已过时，发现起算仍有效须三重限定及发现后三年内 | 日期为已依法换算到期日。实质或故意滥用的是本应向主体披露且对证明责任重要的资料，已实际发现后起诉，排除其他中止
theorem discoveryWindow (a b d : Nat) (m s r : Bool) (late : a<d) :
 time3B a b d m s r ↔ m=true ∧ s=true ∧ r=true ∧ d≤b := by simp [time3B,Nat.not_le.mpr late]
--@ 41743 15881 | 每项惩罚性赔偿下限一百美元，确认两项独立违法时不能只按一次计算 | 已确认责任和诉权，不推断动议或不同访问必计两项，不含实际损害、诉费与合理律师费
theorem floorPerViolation (violations : Nat) (h : 2≤violations) :
 100*violations≥200 ∧ 100*(violations+1)=100*violations+100 := by omega
def asset2 (gross : Nat) := max (3*gross) 50000
def assets (other insured appraised market received : Nat) (withinTwo : Bool) :=
 other+max insured appraised+(if withinTwo then market-received else 0)
def admitMR (net limit gross measured : Nat) (ownsHousing : Bool) :=
 net≤limit ∧ 2*measured≤asset2 gross ∧ ownsHousing=false
--@ 15641 | 申请时可计资产上限在总收入一万六千六百六十七美元首次高于两万五千美元 | 收入以整美元比较，资产阈值使用双倍避免舍入，净收入限额独立计算，不把资产限制移到续期
theorem assetBreakpoint (gross : Nat) :
 50000<asset2 gross ↔ 16667≤gross := by unfold asset2;omega
--@ 15641 | 豪华物品取保险与估价较高者，近两年低价处置计差额，住宅产权为独立门槛 | other为已去除合格退休账户及特殊需要信托的其余资产，交易不重复计算，假设净额与适用限额已证
theorem lookBack :
 admitMR 15000 15000 16000 (assets 22000 3000 2200 2000 1900 false) false ∧
 ¬admitMR 15000 15000 16000 (assets 22000 3000 2200 2000 1900 true) false ∧
 ¬admitMR 15000 15000 16000 0 true ∧ admitMR 15000 15000 20000 30000 false := by
 unfold admitMR assets asset2;decide
def damageBar (proven intentional : Bool) (amount monthly : Nat) :=
 proven && intentional && decide (2*monthly<amount)
def previousDebt (due agreement current : Bool) := due && !(agreement && current)
--@ 15641 15669 | 恰两个月租金的故意损坏未超过该门槛，但有未按期履行的欠款协议可独立影响两个项目资格 | 单个一年窗口、合同单元、月租固定，欠款已证且属于地方住房局，AHVP另有反复迟付规则
theorem debtAndDamage :
 damageBar true true 2400 1200=false ∧ damageBar true true 2401 1200=true ∧
 damageBar true false 2401 1200=false ∧ previousDebt true true false=true ∧
 previousDebt true true true=false := by decide
def incomeStep (net limit share contract months : Nat) :=
 limit<net ∧ contract≤share ∧ 6≤months
--@ 15641 15643 15607 15609 | MRVP和DMH两项持续收入退出测试在净额、标准和时点相同且费用同值时等价 | MRVP份额已依当期预算与指引独立核出，限定两项条件持续成立六个月的首次区间，无其他终止原因；金额统一乘百
theorem exitComparison (n l rent m : Nat) (utility : Bool) :
 incomeStep n l (charge100 n utility) (100*rent) m ↔ sixMonth n l rent m utility := by rfl
def business100 (receipts qualifying : Nat) :=
 receipts*100-min (85*receipts) (qualifying*100)
--@ 15643 | 业务扣除费用以收入百分之八十五为界，剩余收入至少百分之十五，达到下界恰在合格费用足够 | 扣除先排除家中经营的合同住宅租金及水电，仅普通必要支出，预算未另定，金额乘百
theorem businessFloor (r e : Nat) :
 15*r≤business100 r e ∧ (business100 r e=15*r ↔ 85*r≤100*e) := by
 unfold business100;omega
def recurring (years annualCount amount : Nat) :=
 2≤years ∧ (2≤annualCount ∨ (annualCount=1 ∧ 2000<amount))
--@ 15643 | 每年一次恰两千美元与超过两千、每年两次、不足两年区分 | 同一户外赠与来源，各年次数及金额相同，非其他收入种类，不扩展至不规则跨年收款
theorem giftLine :
 ¬recurring 2 1 2000 ∧ recurring 2 1 2001 ∧ recurring 2 2 500 ∧
 ¬recurring 1 4 5000 := by unfold recurring;decide
def wages2 (age wages : Nat) (dependent reset : Bool) :=
 if age<18 then 0 else if age≤20 ∧ dependent=true ∧ reset=false then wages else 2*wages
--@ 15643 15649 | 主管机关二〇二六年指引中的十九岁受扶养人例，在指定复核或搬迁节点前后折算工资相差一万二千五百美元 | 非全日制、无其他排除。reset指已触发新指引，独立保留原规则、预算与书面豁免是否授权的审查，不能由网页推定规章变更
theorem dependentReset :
 wages2 19 25000 true false=25000 ∧ wages2 19 25000 true true=50000 ∧
 wages2 21 25000 true false=50000 ∧ wages2 17 25000 true true=0 := by decide
def intake (openList submitted : Bool) :=
 (submitted,submitted && !openList)
--@ 15642 | 一般受理用语和名单关闭禁受理用语相遇的充要条件为关闭期间仍递交申请 | 已用核准表格。若将前者解释为仅限开放期间，或区分收件和正式受理，即消解
theorem closedList (isOpen submitted : Bool) :
 intake isOpen submitted=(true,true) ↔ submitted=true ∧ isOpen=false := by
 cases isOpen <;> cases submitted <;> decide
def targeted (approved authorized discretionary : Bool) (months : Nat) :=
 authorized && approved && discretionary && decide (6≤months)
--@ 15642 15646 | 特定人群获准例外不当然取消六个月下限，免于队列顺序与计划使用期限分开 | 有经费且对象收入合格，主管机关已核准并行使例外，不审其他书面豁免
theorem targetFloor :
 targeted true true true 5=false ∧ targeted true true true 6=true ∧
 targeted false true true 7=false := by decide
def nextOffer (accepted documented : Bool) (day : Nat) :=
 (accepted && decide (day≤7),!accepted && documented && decide (day≤7),
 !((accepted || documented) && decide (day≤7)))
--@ 15644 | 固定项目书面邀约起七日内接受、举证获得再邀可能、逾时除名三类结果 | 适当户型、举证可靠且证明不适合并会导致严重不合理困难。除名按接受或证明任一及时即可阻却的读法，未许诺第二套
theorem timelyAlternative :
 nextOffer false true 7=(false,true,false) ∧ nextOffer false true 8=(false,false,true) ∧
 nextOffer true false 7=(true,false,false) ∧ nextOffer false false 8=(false,false,true) := by decide
def pausedSearch (deadline submitted processed nextRequest : Nat) :=
 submitted≤deadline ∧ submitted≤processed ∧ processed≤nextRequest ∧
 nextRequest<processed+(deadline-submitted)
--@ 15645 15642 | 首次付款申请送达至处理不消耗寻房时钟，拒件后再申请严格早于剩余期结束等价于扣除暂停时间 | 限有效首次提交、同一凭证、时点已排序，按实际到期时刻而非最后可提交日计算，另核指引延长
theorem searchIdentity (deadline submitted processed nextRequest : Nat)
 (h : submitted≤deadline ∧ submitted≤processed ∧ processed≤nextRequest) :
 pausedSearch deadline submitted processed nextRequest ↔
 nextRequest-(processed-submitted)<deadline := by unfold pausedSearch;omega
def approvalCert (state hqs leadRequired leadProof : Bool) :=
 (state || hqs) && (!leadRequired || leadProof)
def executedLease (prescribed addendum owner agency : Bool) :=
 (prescribed || addendum) && owner && agency
--@ 15645 15644 15647 | 两种MRVP路径住房检验给出替代选择，另有铅要求时不能以质量检验代替。合规租约不能替代业主与机构签付款合同 | 证明均由适格检查方给出，费用归业主。租约或附录指双方已签规定文本，后两位为付款合同签署，其他材料已备
theorem nonSubstitution :
 approvalCert false true true false=false ∧ approvalCert false true true true=true ∧
 approvalCert true false false false=true ∧ executedLease true false true false=false ∧
 executedLease false true true true=true := by decide
def conflicts (writtenRequest goodCause permitted granted : Bool) :=
 writtenRequest && goodCause && permitted && granted
def generalDispense (writing reasonable purpose granted : Bool) := writing && reasonable && purpose && granted
--@ 15649 15650 | 一般豁免与利益冲突特别放行的要求不可互换，书面决定不补欠缺书面请求或法令禁止 | 有直接或间接利益的合同或决策已入范围。一般由副主管或其授权人决定，特别由部门在州联邦均许可时裁量，重叠时取双重符合为保守检查
theorem noOverride :
 generalDispense true true true true=true ∧ conflicts false true true true=false ∧
 conflicts true true false true=false ∧ conflicts true true true true=true := by decide
def wageUse (applicant participant purpose agencyChooses : Bool) :=
 (applicant || participant) && purpose && agencyChooses
--@ 15651 15704 15705 | MRVP在册参与人可进入工资匹配核验，不因此成为RAFT案件或获得失业保险资料 | 限第62E章机制，核工资及财务资格授权另依该章。第二项测试仅指税务部门的明列信息
theorem useLimits :
 wageUse false true true true=true ∧ wageUse false true false true=false ∧
 channel57 .revenue .insurancePayment true true true true=false ∧
 channel57 .revenue .wageMatch true false true true=false := by decide
def twoClocks (sent given filed : Nat) :=
 (decide (given≤filed ∧ filed≤given+7),decide (sent≤filed ∧ filed≤sent+14))
--@ 15735 15648 | 同日发出并交付MRVP拟终止通知的两程序，书面申诉第八至十四日只落入十四日支 | 限同时为LHA与管理机构，给与和发出同日，书面在同一总办递交，未用逾期裁量。转引的6.08见原PDF第18页，不重复登记
theorem grievanceWeek (sent filed : Nat) :
 twoClocks sent sent filed=(false,true) ↔ sent+7<filed ∧ filed≤sent+14 := by
 simp [twoClocks];omega
--@ 15735 15648 | 如给予解释为收到且投递超过七日，短期支的实际末日反而晚于长期支。存在反向实例的充要条件为送收相差超过七天 | 两支均不早于各自起点，给与含当日已先送达。存在性证明取实际给予后第七日，不判生效送达定义
theorem serviceInversion (sent given : Nat) (h : sent≤given) :
 (∃ filed, twoClocks sent given filed=(true,false)) ↔ sent+7<given := by
 constructor
 · rintro ⟨f,hf⟩
   simp [twoClocks] at hf
   omega
 · intro gt
   refine ⟨given+7,?_⟩
   simp [twoClocks];omega
def lateMR (late good noPrejudice discretion : Bool) :=
 (late && good && noPrejudice, !late || (good && noPrejudice) || discretion)
def payPending (terminated stillPursuing courtInvalid : Bool) :=
 !(terminated && !stillPursuing) && !courtInvalid
--@ 15648 15735 | 迟交有好理由且无不利须给额外时间；凭证终止后仍合规申诉且法院未否定租户地位时须继续代付 | lateMR第二位只表示时效入口，非补送自动成功。支付针对同一当事人和单元；另一程序是否接受迟件另核
theorem keepPaying :
 lateMR true true true false=(true,true) ∧ lateMR true true false false=(false,false) ∧
 lateMR true false false true=(false,true) ∧
 payPending true true false=true ∧ payPending true false false=false ∧ payPending true true true=false := by decide
def reviewMR (boardDays sinceMail : Nat) (material written : Bool) :=
 (decide (45<boardDays),material && written && decide (sinceMail≤14))
--@ 15648 | 委员会四十五日后决定需解释无不当迟延，部门十四日书面复核请求窗口从邮寄或其他交付起算 | 前者从请求委员会审查时起。重大改变方开启部门审查，未声明迟延自动撤销
theorem furtherReview :
 reviewMR 46 14 true true=(true,true) ∧ reviewMR 45 14 true true=(false,true) ∧
 reviewMR 46 15 true true=(true,false) ∧ reviewMR 46 14 false true=(true,false) := by decide
def eligibleAH (qualifiedMember : Bool) (age : Nat) (money allQualified : Bool) :=
 qualifiedMember && decide (age<60) && money && allQualified
def transferAH (resident667 request eligible : Bool) := resident667 && request && eligible
--@ 15669 15670 | 六十岁界线针对符合条件成员，家庭资格另需财务和全员合格，行政调房必须现居指定项目 | 限仅一个候选成员，符合残障定义。调房为有效请求后的裁量选择，非自动分配。年龄与分配均按固定版本
theorem transferAge :
 eligibleAH true 59 true true=true ∧ eligibleAH true 60 true true=false ∧
 eligibleAH true 59 true false=false ∧ transferAH false true true=false ∧ transferAH true true true=true := by decide
def moveAH (crossTown : Bool) (residents low : Nat) :=
 crossTown && decide (0<residents ∧ 40*residents≤100*low)
def moveMR (project moved approved written : Bool) :=
 (project && moved,!project && moved && approved && written)
--@ 15671 15644 15645 | 跨市镇AHVP迁移资格与九〇年普查区付款限制不同，流动MRVP获准书面搬迁与项目凭证离开后果也不同 | 历史法规，低收入人数不超过居民总数，低于或等于当年贫困线，不替代当前指导或判别个体收入
theorem moveDifference :
 moveAH true 1000 399=false ∧ moveAH true 1000 400=true ∧
 moveAH false 1000 400=false ∧ moveMR true true true true=(true,false) ∧
 moveMR false true true true=(false,true) ∧ moveMR false true false true=(false,false) := by decide
def voucherAH (net rent cap : Nat) (allIncluded : Bool) : Option Nat :=
 let share := if allIncluded then 30*net else 25*net
 if rent≤cap ∧ share≤100*rent then some (100*rent-share) else none
--@ 15672 15609 | 在有效租金域，AHVP含全公用费与未全含时给付相差净收入百分之五，不能误套DMH比例 | 金额乘百，正负域明确。仅取规定缴费部分，收入已由各自规则另行核定，同一净收入为比较假设
theorem rentSplit (net rent cap : Nat) (h : rent≤cap ∧ 30*net≤100*rent) :
 voucherAH net rent cap false=some (100*rent-30*net+5*net) ∧
 voucherAH net rent cap true=some (100*rent-30*net) ∧
 charge100 net false=30*net+5*net := by
 have h25 : 25*net≤100*rent := by omega
 simp [voucherAH,h.1,h.2,h25,charge100];omega
def ahIncrease (old current : Nat) := 110*old≤100*current
--@ 15672 15609 | 月收入上升时AHVP达到报告门槛而DMH未达恰为增幅一成至未满三成 | 限独立同额收入、旧值正，两者均从变动起三十日，主管机关政策可能另有一般性全报要求，未判迟报当然终止
theorem incomeBand (old current : Nat) (hp : 0<old) :
 ahIncrease old current ∧ ¬changedDMH old current ↔
 110*old≤100*current ∧ 100*current<130*old := by unfold ahIncrease changedDMH;omega
def ahTime (pause elapsed : Nat) (priorPause hardship evidence granted : Bool) :=
 let ok := !priorPause && hardship && evidence && granted && decide (pause≤30)
 (decide (elapsed≤120+(if ok then pause else 0)),decide (elapsed≤120))
--@ 15673 | 一次困难暂停若仅延凭证有效期而未延交件时间，会在第一百二十一至一百五十日出现有效却过交件钟 | 已有困难、不能寻房、已举证获准足三十日且无先前暂停。另一解释统一顺延两钟，保留第五款另到期问题
theorem suspensionGap (elapsed : Nat) :
 ahTime 30 elapsed false true true true=(true,false) ↔ 120<elapsed ∧ elapsed≤150 := by
 simp [ahTime];omega
def requestAH (address beds utilities lessor rent : Bool) :=
 address && beds && utilities && lessor && rent
--@ 15673 15674 | 已找到单元也须提交含水电负担等字段的付款请求，证明困难未获批准或已使用暂停均无自动顺延 | 出租人字段含姓名地址。另需房屋检查、适用时铅证明和支付合同，不把完整请求等于立即拨款
theorem timelyContents :
 requestAH true true false true true=false ∧ requestAH true true true true true=true ∧
 ahTime 30 121 true true true true=(false,false) ∧ ahTime 30 121 false true true false=(false,false) ∧
 ahTime 31 121 false true true true=(false,false) := by decide
def grievancePath (participates otherApproved : Bool) :=
 (participates,participates && !otherApproved)
--@ 15735 15675 | AHVP参加者在新规章明列适用范围，旧转引的另准程序选择不自动消除这项范围 | 第一位为6.08适用，第二位为53.09未另获准时指向3.00。保留历史条号是否已替代与过渡，不断言两次听证
theorem scopeBeforePriority :
 grievancePath true true=(true,false) ∧ grievancePath true false=(true,true) ∧
 grievancePath false false=(false,false) := by decide
def public689 (managed individual : Bool) := managed && individual
def askPet (resident667 fishTank cagedQuiet : Bool) := resident667 && !(fishTank || cagedQuiet)
--@ 15735 15740 | 特需住房直接管理且个人租约可入一般范围，不自动适用老人残障住房宠物规则。缸鱼及非过度噪声笼鸟免该申请 | 仅审普通宠物、非协助动物，申请含拟签约租户。适用范围外不推定一般自由
theorem petScope :
 public689 true true=true ∧ public689 true false=false ∧ askPet false false false=false ∧
 askPet true false true=false ∧ askPet true true false=false ∧ askPet true false false=true := by decide
def appealPet (days rent willing : Nat) (complete explained : Bool) :=
 days≤14 ∧ (complete=true ∨ explained=true) ∧ min 160 rent ≤ willing
--@ 15740 | 月租少于一百六十时准备金表示按月租，收拒绝第十四日仍可附合理缺件说明 | 以美元计，限准备金声明已提供，其他必需材料完整或各有无法合理取得说明。最终批准仍须按要求实际缴存
theorem petReview :
 appealPet 14 120 120 false true ∧ ¬appealPet 15 120 120 true false ∧
 ¬appealPet 14 120 119 true false ∧ appealPet 14 200 160 true false := by unfold appealPet;decide
def panel (existsPanel binding material : Bool) :=
 (!existsPanel,existsPanel && binding && material)
--@ 15740 40094 | 缺宠物专门小组可走一般申诉，有具约束力决定而实质不遵守可为驱逐理由，但不授权强行收回 | 第二位为足够事由及据此起诉前无该项再听权，非免除起诉和裁判
theorem panelCause :
 panel false false false=(true,false) ∧ panel true true false=(false,false) ∧
 panel true true true=(false,true) ∧ lawfulRecovery true false false false=false := by decide
def veteran (active released : Bool) := active && released
def homeless (without helpRequired transitionNoDomicile releasedUnstable atRisk : Bool) :=
 (without && helpRequired) || transitionNoDomicile || releasedUnstable || atRisk
def groups70 (qualifies withoutHome unmet challenge extra : Bool) :=
 qualifies && ((withoutHome && unmet) || challenge || extra)
--@ 15826 15827 20402 | 服过现役且退离人员不以服役天数为先决条件；过渡住处无永久居所可入无家可归支，但尚须需求未满足 | 家庭至少一人，另核资格指导及特定退伍限制。无家可归且有需求与有身心障碍或生活挑战按并列群体理解，后者无需先无家可归
theorem distinctVeteranGroups :
 veteran true true=true ∧ veteran true false=false ∧
 homeless false false true false false=true ∧
 groups70 true true false false false=false ∧ groups70 true true true false false=true ∧
 groups70 true false false true false=true ∧ groups70 false true true true true=false := by decide
def nonprofit (priv experienceTransition experiencePermanent commitment : Bool) :=
 priv && experienceTransition && experiencePermanent && commitment
def fundedService (meets wrap : Bool) := meets && wrap
--@ 15825 15826 20402 | 有过渡和永久住房两类经验且承诺终结无家可归的合格非营利机构，项目仍须提供综合支持 | 私营非营利，经验含开发或运营成功，职责按州法落实在机构。未把符合条件推为必然获约
theorem servicesRequired :
 nonprofit true true true true=true ∧ nonprofit true true false true=false ∧
 fundedService (nonprofit true true true true) false=false ∧
 fundedService (nonprofit true true true true) true=true := by decide
def bounds70 (years payment cap months agencyMonths : Nat) :=
 years≤5 ∧ payment≤min cap 20000 ∧ months≤min agencyMonths 24
--@ 20402 15829 | 书面非强制事项豁免不能使五年长约、每人每年两万上限或两年筹资要求越界 | 五年含端点，续约另计。经济给付按同一合格老兵同一公历年已合并。参考外部第70.04节，假设指引上界与期限已核，月取周年网格
theorem statutoryCaps :
 bounds70 5 20000 25000 24 36 ∧ ¬bounds70 6 20000 25000 24 36 ∧
 ¬bounds70 5 20001 25000 24 36 ∧ ¬bounds70 5 20000 25000 25 36 ∧
 ¬bounds70 5 20000 19000 24 36 := by unfold bounds70;decide
def mayWaive70 (mandatory writing authorized reasonable purpose : Bool) :=
 !mandatory && writing && authorized && reasonable && purpose
--@ 15829 15825 20402 | 有权代理人书面且认定合理符合目的，仍不得以一般授权豁免法定综合服务义务 | 只核豁免门槛，认定由住房主管机关作出，代理人仅行使获授权部分
theorem noWaiverWrap (w a r p : Bool) :
 mayWaive70 true w a r p=false ∧ fundedService true false=false := by simp [mayWaive70,fundedService]
def increasePolicy (writtenByApril16 startsSinceJuly mobile renewal : Bool)
 (old next : Nat) :=
 writtenByApril16 || !startsSinceJuly ||
 ((!mobile || renewal) && decide (100*next≤103*old))
--@ 15649 15645 15644 | 新旧政策比较的租金增幅测试中，流动凭证还看续约日，项目凭证仍看百分之三 | 外部二〇二六年主管机关政策说明，仅测试新增限制。以七月一日起生效且四月十六日前含当日已书面批准的过渡例外分支，原审批及豁免效力另核
theorem changeBoundary :
 generalDispense false true true true=false ∧ moveMR true true true true=(true,false) ∧ moveMR false true true true=(false,true) ∧
 increasePolicy false true true true 3000 3090=true ∧
 increasePolicy false true true true 3000 3091=false ∧
 increasePolicy false true true false 3000 3090=false ∧
 increasePolicy false true false false 3000 3090=true ∧
 increasePolicy true true true false 3000 3200=true := by decide
def reduceMonth (regular submit : Nat) (recentDrop newPolicy : Bool) :=
 if newPolicy then some (submit+2) else if recentDrop then none else some regular
--@ 15643 15649 15672 | 旧MRVP非近期回升的工资增加至年度复核才减补助的最早时点，与新政策及AHVP次二月路径可差多月 | 旧规则补引外部PDF第49.05(7)(b)2，非误标49.02。假设增幅至少一成、及时提交、有足够通知、无家庭变化，旧例到复核实际调整，近期回升支时点留空
theorem paymentGap (next submit : Nat) (h : submit+2<next) :
 ahIncrease 320 400 ∧ generalDispense false true true true=false ∧
 reduceMonth next submit false false=some next ∧
 reduceMonth next submit false true=some (submit+2) ∧
 reduceMonth next submit false false≠reduceMonth next submit false true := by
 simp [reduceMonth,ahIncrease,generalDispense];omega
def clocksRaise (submit calculate : Nat) := (submit+2,calculate+2)
--@ 15672 15649 15643 | 主管机关2026年实例与次二月文字有一个月差别，按提交起算和重算起算恰在两月序号不同时异判 | 以工资320至400、八月提交九月重算为例。AHVP规章单列提交，网页为MRVP新政策，不能以实例改写任一项目固定法条
theorem recalculation (submit calculate : Nat) :
 ((clocksRaise submit calculate).1=(clocksRaise submit calculate).2 ↔ submit=calculate) ∧
 clocksRaise 8 9=(10,11) ∧ ahIncrease 320 400 ∧ generalDispense false true true true=false ∧
 wages2 26 400 false false=800 := by
 simp [clocksRaise,ahIncrease,generalDispense,wages2]




end MA.Homes51
#print axioms MA.Homes51.decliningEstate
#print axioms MA.Homes51.lastFreehold
#print axioms MA.Homes51.partialDetention
#print axioms MA.Homes51.occupiedFamily
#print axioms MA.Homes51.eitherSide
#print axioms MA.Homes51.retainedRemedy
#print axioms MA.Homes51.conserve
#print axioms MA.Homes51.prepaidIff
#print axioms MA.Homes51.endSource
#print axioms MA.Homes51.invalidTerms
#print axioms MA.Homes51.noSyntheticEnd
#print axioms MA.Homes51.disjointPeriods
#print axioms MA.Homes51.shortLodging
#print axioms MA.Homes51.damageOnly
#print axioms MA.Homes51.listedDamage
#print axioms MA.Homes51.weeklyNuisance
#print axioms MA.Homes51.noticeOmission
#print axioms MA.Homes51.tenderCosts
#print axioms MA.Homes51.noInstantWaste
#print axioms MA.Homes51.registrationException
#print axioms MA.Homes51.continuityException
#print axioms MA.Homes51.proceduralSavings
#print axioms MA.Homes51.accessBefore
#print axioms MA.Homes51.hearingWindows
#print axioms MA.Homes51.separateGrounds
#print axioms MA.Homes51.proceduralNotMerits
#print axioms MA.Homes51.assistanceSplit
#print axioms MA.Homes51.appealShift
#print axioms MA.Homes51.circularQualification
#print axioms MA.Homes51.greatestIff
#print axioms MA.Homes51.sharedServices
#print axioms MA.Homes51.signBeforeUse
#print axioms MA.Homes51.householdExclusion
#print axioms MA.Homes51.utilityInterval
#print axioms MA.Homes51.lossLimit
#print axioms MA.Homes51.negativeRaw
#print axioms MA.Homes51.graceConservation
#print axioms MA.Homes51.swing
#print axioms MA.Homes51.adjustmentMonth
#print axioms MA.Homes51.exchangeGap
#print axioms MA.Homes51.rentNotEviction
#print axioms MA.Homes51.statutoryFloor
#print axioms MA.Homes51.applicantLimit
#print axioms MA.Homes51.incomeDisagreement
#print axioms MA.Homes51.dvInterval
#print axioms MA.Homes51.verificationCliff
#print axioms MA.Homes51.dataMatrix
#print axioms MA.Homes51.uniqueSource
#print axioms MA.Homes51.privacyIndependent
#print axioms MA.Homes51.unwrittenGap
#print axioms MA.Homes51.personalScope
#print axioms MA.Homes51.purposeSpecific
#print axioms MA.Homes51.auditDifference
#print axioms MA.Homes51.followUp
#print axioms MA.Homes51.earlierEnd
#print axioms MA.Homes51.objection
#print axioms MA.Homes51.priorKnowledge
#print axioms MA.Homes51.systemNotice
#print axioms MA.Homes51.reportVsRecord
#print axioms MA.Homes51.preventive
#print axioms MA.Homes51.discoveryWindow
#print axioms MA.Homes51.floorPerViolation
#print axioms MA.Homes51.assetBreakpoint
#print axioms MA.Homes51.lookBack
#print axioms MA.Homes51.debtAndDamage
#print axioms MA.Homes51.exitComparison
#print axioms MA.Homes51.businessFloor
#print axioms MA.Homes51.giftLine
#print axioms MA.Homes51.dependentReset
#print axioms MA.Homes51.closedList
#print axioms MA.Homes51.targetFloor
#print axioms MA.Homes51.timelyAlternative
#print axioms MA.Homes51.searchIdentity
#print axioms MA.Homes51.nonSubstitution
#print axioms MA.Homes51.noOverride
#print axioms MA.Homes51.useLimits
#print axioms MA.Homes51.grievanceWeek
#print axioms MA.Homes51.serviceInversion
#print axioms MA.Homes51.keepPaying
#print axioms MA.Homes51.furtherReview
#print axioms MA.Homes51.transferAge
#print axioms MA.Homes51.moveDifference
#print axioms MA.Homes51.rentSplit
#print axioms MA.Homes51.incomeBand
#print axioms MA.Homes51.suspensionGap
#print axioms MA.Homes51.timelyContents
#print axioms MA.Homes51.scopeBeforePriority
#print axioms MA.Homes51.petScope
#print axioms MA.Homes51.petReview
#print axioms MA.Homes51.panelCause
#print axioms MA.Homes51.distinctVeteranGroups
#print axioms MA.Homes51.servicesRequired
#print axioms MA.Homes51.statutoryCaps
#print axioms MA.Homes51.noWaiverWrap
#print axioms MA.Homes51.changeBoundary
#print axioms MA.Homes51.paymentGap
#print axioms MA.Homes51.recalculation
