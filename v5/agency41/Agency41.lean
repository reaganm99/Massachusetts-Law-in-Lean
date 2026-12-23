import Std
namespace MA.Agency41
-- Massachusetts c.30A and 801 CMR 1.00. Gates are partial tests.
-- Day indices run forwards. Unless specified, endpoints are open business days.
inductive Limited where
  | correction | youth | parole | criminalRecord
def limitedScope (x : Limited) (s : Nat) :=
  match x with
  | .correction | .youth | .parole | .criminalRecord => 1 ≤ s ∧ s ≤ 8
--@ 22313 22329 22330 22331 22332 22351 22323 | 四个特列机构受第一至八节约束，不能由适用第七节直接推得第十四节裁决复审 | 章节号仅取整数，限本章准用范围，其他诉权另核
theorem excludedBodies (x : Limited) : limitedScope x 7 ∧ ¬limitedScope x 14 := by
  cases x <;> simp [limitedScope]

def regulation (general future advisory internal substantial signs decision : Prop) :=
  general ∧ future ∧ ¬advisory ∧ ¬(internal ∧ ¬substantial) ∧ ¬signs ∧ ¬decision
--@ 22313 22353 22351 | §8咨询答复不能仅据具有一般未来影响即走§7规章之诉 | 咨询答复身份已核实，未排除其他复审
theorem advisoryNotRule (i s p d : Prop) : ¬regulation True True True i s p d := by
  simp [regulation]
--@ 22313 | 纯内部管理事项若实质影响公众权利或程序，内部管理排除不再适用 | 假定一般适用、未来效力、法定实施目的，无其他排除
theorem internalEffect (s : Prop) : regulation True True False True s False False ↔ s := by
  classical
  simp [regulation]
def intervention (total residents : Nat) (water damage papers : Prop) :=
  10 ≤ total ∧ (water → 5 ≤ residents) ∧ damage ∧ papers
--@ 22315 22314 | 十人环境介入在第91章案件另有五名当地居民门槛，与普通酌情介入分开 | 限恰十人、涉及或可能涉及法定环境损害、事实理由救济及逐人宣誓齐备
theorem waterGroup (r : Nat) :
    intervention 10 r True True True ↔ 5 ≤ r := by simp [intervention]
--@ 22315 | 总人数已达十且仅四名当地居民，环境介入的专条路径按是否第91章案件分化 | 非普通介入，不扩展至环境损害与消除减轻以外议题
theorem waterWitness :
    intervention 10 4 False True True ∧ ¬ intervention 10 4 True True True := by
  simp [intervention]
--@ 22315 22323 | 环境介入者有当事人程序权，未必能立即提起司法复审 | 第十四节一般门槛，尚无最终决定时，不推定不受理其他救济
theorem noImmediateReview (party aggrieved barred final : Prop)
    (rights : party) (pending : ¬ final) :
    party ∧ ¬(aggrieved ∧ final ∧ ¬barred) :=
  ⟨rights, fun q => pending q.2.1⟩
def namedParty (named entitled appeared allowed : Prop) :=
  named ∨ (entitled ∧ appeared) ∨ allowed
--@ 22313 22314 22323 | 获准作有限陈述并不自动成为可在司法复审中依权介入的当事人 | 非指名、未经准许作为当事人、无充分参与权者，法院酌情许可另论
theorem limitedSpeech (spoke : Prop) (s : spoke) :
    spoke ∧ ¬ namedParty False False True False := by
  exact ⟨s,by simp [namedParty]⟩
--@ 22314 22316 | 仅凭前次听证记录的机关内上诉可免一般听证程序，仍保留第11节第7及8款 | 限第11节整数款次，前次听证机会已给
theorem retainedParagraphs (p : Nat) (range : 1≤p ∧ p≤8) :
    ¬(p=7 ∨ p=8) ↔ p≤6 := by omega

def proposedRequired (panel unfamiliar : Nat) (adverse optIn asked : Prop) :=
  panel < 2*unfamiliar ∧ adverse ∧ (optIn → asked)
--@ 22316 22314 | 最终决定者恰半数既未听也未读证据，尚不触发不利决定前的拟议决定专门程序 | §11(7)，其他权利不变，未听亦未读取交集
theorem splitPanel (n u : Nat) (h : 2*u=n) (a r w : Prop) :
    ¬proposedRequired n u a r w := fun ok => by have k := ok.1; omega
--@ 22316 | 多数未听读且对机关外当事人不利时，机关有效采用事前书面请求规则后按是否请求分流 | 不处理其他发给拟议决定义务
theorem priorRequest (n u : Nat) (maj : n<2*u) (asked : Prop) :
    proposedRequired n u True True asked ↔ asked := by simp [proposedRequired,maj]

def decisionMedium (written onRecord : Prop) := written ∨ onRecord
--@ 22316 15974 | 只记入案卷而无书面决定可过§11(8)载体门槛，却不足以满足非正式程序书面结案 | 仅载体，理由、通知与时限另核
theorem oralRecord (written onRecord : Prop) :
    decisionMedium written onRecord ∧ ¬written ↔ onRecord ∧ ¬written := by
  unfold decisionMedium
  grind
def factUse (offered entered judicial specialized notified contest : Prop) :=
  (offered ∧ entered) ∨ ((judicial ∨ specialized) ∧ notified ∧ contest)
--@ 22316 15974 | 机关掌握的专业事实未循普通举证入卷时，依职权认知路径仍须通知与争辩机会 | 仅§11(4)(5)，事实属可认知范围，非正式听证仍须形成记录
theorem expertNotice (j n c : Prop) :
    factUse False False j True n c ↔ n ∧ c := by simp [factUse]
--@ 22316 15974 | 证据适于严肃事务中通常依赖也不能越过法律特权限制 | 特权有效且未放弃，限通常规则
theorem privilege (reliable privileged : Prop) (p : privileged) :
    ¬(reliable ∧ ¬privileged) := fun h => h.2 p
--@ 22318 | 涉及地方用地的研究，已通知但尚未提供合理参与机会时不能先作决定或先公开结果 | 限列举州机关，通知对象按组织形式确定
theorem studyBarrier (determined released notice chance : Prop)
    (duty : determined ∨ released → notice ∧ chance) (no : ¬chance) :
    ¬determined ∧ ¬released :=
  ⟨fun d => no (duty (Or.inl d)).2,fun r => no (duty (Or.inr r)).2⟩
def regionalHearing (towns requests lead : Nat) (adjudicatory : Prop) :=
  ¬adjudicatory ∧ towns < 2*requests ∧ 14 ≤ lead
--@ 22319 22313 | 仅涉特定区域且过半地方机关提前十四日书面请求，若属裁决听证仍不触发§11C地点命令 | 不排除自愿选址，无适当场所时便利替代规则另核
theorem siteException (n k : Nat) (majority : n < 2*k) (adjudicatory : Prop) :
    regionalHearing n k 14 adjudicatory ↔ ¬adjudicatory := by
  simp [regionalHearing,majority]
--@ 22319 22333 | 一般规章法定公开听证提前21日通知，至区域请求截止至少留七日 | 非紧急、未另定期限、仅涉该区域，假定通知当天送达
theorem localLead (notice hearing : Nat) (time : notice+21≤hearing) :
    notice+7 ≤ hearing-14 := by omega

def subpoenaCourt (failed revoked modified agency requester : Prop) :=
  failed ∧ ¬revoked ∧ ¬modified ∧ (agency ∨ requester)
--@ 22320 15974 | 当事人申请的原传票已修改，不能径据未遵原文走§12(5)法院命令路径 | 非正式程序同引本条，不处理修改后重新发出
theorem changedSubpoena (r : Prop) : ¬subpoenaCourt True r True False True := by
  simp [subpoenaCourt]
--@ 22320 15974 | 拒绝遵守未修改撤销的传票可达申请执行门槛，不等于已有违抗法院命令的藐视前提 | 仅申请人提出，尚无法院命令
theorem contemptStage (courtOrder : Prop) (no : ¬courtOrder) (disobeyed : Prop) :
    subpoenaCourt True False False False True ∧ ¬(courtOrder ∧ disobeyed) := by
  simp [subpoenaCourt,no]

def hearingLicense (express mandatoryJudgment filingOnly insurer : Prop) :=
  ¬(express ∨ mandatoryJudgment ∨ filingOnly ∨ insurer)
--@ 22321 22314 22316 22320 | 逾期申报并非唯一理由时，不能仅以逾期省掉撤销前的听证机会 | §13第3项仅看列举理由，不存在其他排除，另一理由在清单外
theorem mixedGrounds (listed other : Prop) (late : listed) :
    hearingLicense False False (listed ∧ ¬other) False ↔ other := by
  classical
  simp [hearingLicense,late]
--@ 22321 | 及时充分续期而未最终决定时有不失效保护，不等于已经获准续期 | 假设适用本条，区分到期和另有权限的即时暂停
theorem renewalPending (timely sufficient final granted : Prop)
    (t : timely) (s : sufficient) (p : ¬final) (needs : granted → final) :
    (timely ∧ sufficient ∧ ¬final) ∧ ¬granted := ⟨⟨t,s,p⟩,fun h => p (needs h)⟩
--@ 22322 22321 | 依法获准在证面用其他号码仍须提供并登记社保号 | §13A所覆盖许可，数据报送义务另核，不使用个人数据
theorem alternateNumber (given stored alt permitted : Prop) (law : permitted) :
    (given ∧ stored ∧ (alt → permitted)) ↔ given ∧ stored := by simp [law]

def reviewClock (received denial : Nat) (timely : Bool) :=
  (if timely then denial else received) + 30
--@ 22323 15973 | 及时申请重听后以拒绝通知收件日起算，截止差恰为两次收件日差 | §14(1)一般民事复审，拒绝重听，无延长和特别法
theorem rehearingShift (r d : Nat) :
    reviewClock r d true - reviewClock r d false = d-r := by
  simp [reviewClock]
--@ 22323 | 第40日提起复审在第15日收到拒绝时可因及时重听而达标，迟提重听不能给出同一期限 | 最终决定通知第零日收到，无另行延长
theorem rehearingWitness :
    40≤reviewClock 0 15 true ∧ ¬40≤reviewClock 0 15 false := by simp [reviewClock]
--@ 22323 | 启动司法复审本身不自动停止行政执行 | 限一般程序且法院和机关均未命令停止
theorem noAutomaticStay (suit court agency : Prop) (f : suit) (c : ¬court) (a : ¬agency) :
    suit ∧ ¬(court ∨ agency) := ⟨f,fun h => h.elim c a⟩
def stayLimits (days : Nat) (court written good : Prop) :=
  days ≤ 60 ∨ (court ∧ written ∧ good)
--@ 22323 | 特定最终分类停止令超过60日，法院例外须书面认定且有正当理由，登记机关无同样例外 | §14(3)性犯罪登记最终分类，法院快速听审义务另核
theorem longStay (days : Nat) (c w g : Prop) (long : days>60) :
    stayLimits days c w g ↔ c ∧ w ∧ g := by
  simp [stayLimits,Nat.not_le_of_lt long]
--@ 22323 22316 | 法院直接听取记录外程序瑕疵证言与命机关补取实质证据可分离 | §14(5)(6)两种酌情门槛，缺乏未能早交证据的正当理由
theorem evidenceRoutes (irregular shown material reason : Prop)
    (i : irregular) (out : ¬shown) (n : ¬reason) :
    (irregular ∧ ¬shown) ∧ ¬(material ∧ reason) :=
  ⟨⟨i,out⟩,fun h => n h.2⟩
--@ 22323 22313 | 仅主张无实质证据而不存在重要权利可能受损，不能据此越过撤改门槛 | §14(7)(e)，不排除发回或其他独立理由
theorem substantialGate (reasonableSupport prejudice : Prop) (safe : ¬prejudice) :
    ¬(¬reasonableSupport ∧ prejudice) := fun q => safe q.2
--@ 22323 22324 22325 | 对高等法院裁判的上诉审查程序作变更的并行授权不等于两法院均获第16节补充规则授权 | 仅列名法院，§15条件与§211A限制另核
theorem rulePower (sjc appeals : Prop) :
    (sjc ∨ appeals) ∧ ¬sjc ↔ appeals ∧ ¬sjc := by
  grind

-- Distinct filing clocks and procedure-specific consequences.
def initialClaim (sent arrived filed : Nat) (formal inaction : Bool) :=
  if formal then filed ≤ sent + 30
  else if inaction then filed ≤ sent + 120
  else filed ≤ arrived + 60
--@ 15973 15974 | 同日寄出不利通知且第三日推定收到，两类默认程序的提出窗口差集恰为寄出后第31至63日 | 正式按发出、非正式按收到，合法邮送且无反证，无特别期限或顺延，两类按案适用
theorem claimDifference (s f : Nat) :
    initialClaim s (s+3) f false false ∧ ¬ initialClaim s (s+3) f true false ↔
    s+31≤f ∧ f≤s+63 := by
  simp only [initialClaim,if_true,Bool.false_eq_true,if_false]
  omega
--@ 15974 | 申请后不作为的120日截止与对实际行动的60日截止，后者较晚当且仅当通知收到已超过申请后60日 | 分支反事实比较，非任选期限，无更长期间
theorem inactionComparison (applied received : Nat) :
    applied+120<received+60 ↔ applied+60<received := by omega
--@ 15973 15974 | 最后营业日收件但已过通常营业时间，按下一营业日提交会逾期 | 文件适用电子提交，排除延长、其他期限与邮戳途径
theorem afterHours (due nextDay : Nat) (later : due<nextDay) (after : Bool) :
    ((if after then nextDay else due) ≤ due) ↔ after=false := by
  cases after <;> simp [Nat.not_le_of_lt later]
--@ 15973 15974 | 正式程序经有效邮送后第三日推定收到，答辩自收件算21日，早于发出后30日的默认主张期限六天 | 只比两种同日寄出文件的截止，排除机关免答辩及特别期限；时间规则亦为非正式引用
theorem responseClock (s : Nat) : (s+30)-(s+3+21)=6 := by omega
--@ 15973 15974 | 非正式程序引用电子提交一般规则，同时听证申请条款写明机关酌准，缺少酌准时两种读法分开 | 1.02(4)(6)(c)，有足够电子条件且未另命方式，非裁判结论
theorem emailFork (email permission : Prop) :
    email ∧ ¬(email ∧ permission) ↔ email ∧ ¬permission := by grind
--@ 15973 15974 | 法定期间未许可延长时，及时提出机关延期动议也不能援用规章的自动停钟 | 1.01(4)(e)和1.02(4)，不涉及法院期限
theorem statutoryLimit (timely statutory allowed : Prop) (s : statutory) (n : ¬allowed) :
    ¬(timely ∧ (¬statutory ∨ allowed)) :=
  fun h => h.2.elim (fun no => no s) n
--@ 15974 | 不利行动已通知且经批准电子提交，初次听证请求仍有签名、日期及形式要求 | 1.02(5)(6)，识别充分时收件不等于实体满足请求格式
theorem filingVsRequest (identified prescribed signed dated : Prop)
    (info : identified) (missing : ¬dated) :
    identified ∧ ¬(prescribed ∧ signed ∧ dated) :=
  ⟨info,fun h => missing h.2.2⟩

def ceaseBenefit (validityOnly moot freshRequest correctTermination : Prop) :=
  validityOnly ∨ (moot ∧ ¬freshRequest) ∨ correctTermination
--@ 15974 | 争议因新变化失去意义时，及时另请听证只封闭第二种停发理由 | 限已依法继续的福利，另两种理由须在听证中确定
theorem timelyNewIssue (v c : Prop) :
    ceaseBenefit v True True c ↔ v ∨ c := by simp [ceaseBenefit]
--@ 15974 | 新变化使原请求失效且未按期就新事项申请时，即使原停发未被认定正确也可触发终止继续给付 | 无纯挑战规范效力情形，只看规章所列条件
theorem mootOnly (m r : Prop) :
    ceaseBenefit False m r False ↔ m ∧ ¬r := by simp [ceaseBenefit]
--@ 15974 | 依书面材料初看事实相同可合并，后来发现个别事实则须分离 | 先后两阶段，适用1.02(9)
theorem sever (same lawOnly unique : Prop) (initial : same ∨ lawOnly)
    (special : unique) : (same ∨ lawOnly) ∧ ¬((same ∨ lawOnly) ∧ ¬unique) :=
  ⟨initial,fun h => h.2 special⟩
--@ 15974 | 首次未到场后十日内提交改期动议仍须获准，改期后再次未到场会转入驳回 | 不涉及正当理由撤销，首通知日起，无闭门顺延
theorem defaultSequence (days : Nat) (granted missedAgain : Prop) (t : days≤10) :
    ((days≤10 ∧ granted) ∧ ¬missedAgain) ↔ granted ∧ ¬missedAgain := by
  simp [t]
--@ 15974 22314 | 仅有拟议调整不足以延期或取消听证，满意后撤回仍要书面签署及批准 | 仅由调整引起的延期与1.02(7)撤回，不含其他理由
theorem proposedAdjustment (asked written approved : Prop) (no : ¬asked) :
    (asked ∨ (written ∧ approved)) ↔ written ∧ approved := by simp [no]
--@ 15974 22314 22316 | DALA不利决定按特则请求复核但未请求新听证时，仅限记录，不因复核请求自动获得新听证 | 限邮寄后15日内合规书面申请，记录审查仍保留§11(7)(8)
theorem reviewNotNew (filed mailed : Nat) (newHearing : Prop)
    (onTime : mailed≤filed ∧ filed≤mailed+15) (no : ¬newHearing) :
    (filed≤mailed+15 ∧ ¬newHearing) ∧ ¬(filed≤mailed+15 ∧ newHearing) :=
  ⟨⟨onTime.2,no⟩,fun h => no h.2⟩

def objectionDue (tentative corrected : Nat) := max tentative corrected + 30
--@ 15973 | 若更正笔录晚于拟议决定150日，以较晚日起算的异议截止会越过未发最终决定的180日节点 | 1.01(11)(c)，纯时间关系，未断言迟延更正一定允许
theorem lateCorrection (tentative corrected : Nat) :
    tentative + 180 < objectionDue tentative corrected ↔ tentative + 150 < corrected := by
  unfold objectionDue
  omega
--@ 15973 | 在异议最后日同步收件，20日答复截止先于或等于180日节点恰要求更正不晚于第130日 | 无重新发回与重交，无顺延，不推定决定机关必须等满答复期
theorem responseFit (d c : Nat) :
    objectionDue d c + 20 ≤ d + 180 ↔ c ≤ d + 130 := by
  unfold objectionDue
  omega
--@ 15973 22323 | 拟议决定180日转最终的时点，不应机械等同于复审收到通知的时点 | 仅假设第185日收到最终通知且无及时重听；不判自动生效时的法定通知推定
theorem noticeShift : 180+30 < (214:Nat) ∧ 214 ≤ reviewClock 185 0 false := by
  simp [reviewClock]
--@ 15973 15974 22316 | 若最终决定只以电子邮件发给当事人，规章默认方式与§11(8)本人或邮寄的狭义读法不同 | 1.01(4)(c)经1.02(4)引用；未判断电子送达是否构成邮寄或受其他法承认
theorem emailOnly (email personal paper : Prop) :
    email ∧ ¬(personal ∨ paper) ↔ email ∧ ¬personal ∧ ¬paper := by grind

def exParte (initiated knowledge contact : Nat) (outsider merits : Prop) :=
  min initiated knowledge ≤ contact ∧ outsider ∧ merits
--@ 15975 | 实际知悉或应知即将启动后至正式启动前已可能落入单方接触禁令 | 适格决策参与人、外部利害人私下实体交流，已知悉时点有事实依据
theorem earlyBar (i k c : Nat) (before : c<i) :
    exParte i k c True True ↔ k≤c := by
  simp only [exParte,and_true]
  omega
--@ 15975 | 仅依正式启动日会漏掉第2日应知、第4日私下实体交流、第7日启动的情形 | 不把禁止接触等同于自动驳回或回避
theorem preFiling : exParte 7 2 4 True True ∧ ¬(7≤(4:Nat)) := by simp [exParte]
--@ 15975 | 主持人有间接利益时，既不得主持也不得参与决定，即使已经披露私下通信 | 1.03(5)独立冲突条款，不依赖1.03(6)所引1.04(5)
theorem disclosureNotCure (heard decided disclosed : Prop) (recorded : disclosed)
    (conflict : ¬(heard ∨ decided)) : disclosed ∧ ¬heard ∧ ¬decided :=
  ⟨recorded,fun h => conflict (Or.inl h),fun h => conflict (Or.inr h)⟩
--@ 15976 | 内部调解名单至少三人，两方各删一人仍至少剩一人 | 按不同被删人计，不假设双方删除相异
theorem mediatorLeft (size struck : Nat) (pool : 3≤size) (two : struck≤2) :
    1 ≤ size-struck := by omega
--@ 15976 | 若三方各删不同人且名单只有三人，最低名单规模不能保证有人可选 | 仅内部调解，未推定调解必然终止
theorem threeStrikes :
    ∃ size parties distinctVeto : Nat, 3 ≤ size ∧ parties=3 ∧ distinctVeto≤parties ∧
      distinctVeto≤size ∧ size-distinctVeto=0 :=
  ⟨3,3,3,by decide⟩
--@ 15976 | 调解最初排定日后超过30日，单方同意延长不足以继续 | 不把十日内作排期的期限当作实际召开期限
theorem mediationExpiry (first day : Nat) (one other : Prop)
    (long : first+30<day) (agree : one) :
    (day≤first+30 ∨ (one ∧ other)) ↔ other := by
  simp [Nat.not_le_of_lt long,agree]
--@ 15976 15975 | DALA内部调解未全案解决返回听证时，即使无一般利益冲突也须另派行政法官 | 1.04(4)(b)9及(d)2，限原调解人为DALA法官
theorem differentMagistrate (same conflict : Prop) (clean : ¬conflict) :
    (¬conflict ∧ ¬same) ↔ ¬same := by simp [clean]

def agencyNotice (issued hearing action : Nat) (required : Bool) :=
  issued + 21 ≤ if required then hearing else action
--@ 22333 22340 | 默认21日提前通知分别锚定法定听证与拟采取行动，满足前者的时间也满足较晚行动的时间 | 非紧急且无另定期限，比较假设路径，非双重义务
theorem noticeOrder (n h a : Nat) (early : h<a) (ok : agencyNotice n h a true) :
    agencyNotice n h a false := by
  simp [agencyNotice] at ok ⊢
  omega
--@ 22333 22340 22341 | 拟行动前21日才发通知，如中间第14日须听证，州务卿提前一周刊登达标仍不补机关自身时限 | 假设机关第零日通知、州务卿第七日刊登
theorem publicationGap :
    agencyNotice 0 14 21 false ∧ ¬agencyNotice 0 14 21 true ∧ 7+7≤(14:Nat) := by
  simp [agencyNotice]
--@ 22342 22353 22313 | 申请制定规章和请求个别适用咨询均可由利害关系人提出，但只有前者指向规章变动 | 两种请求对象相互区分，均不推定必然采纳
theorem petitionTarget (interested change applicability : Prop) (who : interested) :
    (interested ∧ change) ∧ ¬(interested ∧ applicability) ↔ change ∧ ¬applicability := by
  simp [who]

def emergencyContinuation (months : Nat) (notice hearing comments filed : Prop) (mustHear : Bool) :=
  months ≤ 3 ∨ (notice ∧ (if mustHear then hearing else comments) ∧ filed)
--@ 22333 22340 22345 | 紧急规章超过备案后三个月，仅告知、征求意见并报备不足以维持原本须公开听证的规章 | 条件均指前三个月内依法完成，假定紧急理由和其他批准有效
theorem emergencySplit (m : Nat) (over : 3<m) :
    emergencyContinuation m True False True True false ∧
    ¬emergencyContinuation m True False True True true := by
  simp [emergencyContinuation,Nat.not_le_of_lt over]
--@ 22333 22340 22345 | 紧急规章若延后生效，未完成延续条件时剩余时间不足备案起三个月 | 按整月差，非90日换算，限有正延迟
theorem emergencyDelay (delay : Nat) (positive : 0<delay) : 3-delay<3 := by omega
--@ 22343 22345 | 普通规章已完成备案文件且无另定更晚生效日，仍不能早于公布日生效 | §6规章范围，其他批准齐备；公布与指定日期取较晚
theorem publishLater (filed published specified : Nat) (gap : filed < published) :
    filed < max published specified := by omega
def fiscalGate (estimate none rates impact : Prop) := (estimate ∨ none) ∧ (rates ∨ impact)
--@ 22343 22333 22340 | 定价例外只消掉§5生效前的小企业说明条件，财政影响资料仍需满足 | 不据此豁免§2或§3通知时同日说明及§5另列的修订文本要求
theorem ratesException (e n s : Prop) :
    fiscalGate e n True s ↔ e ∨ n := by simp [fiscalGate]
--@ 22344 22343 | 发布后首次十二年复核期限以最终公布为基准，提前备案日不能替代 | 整年模型，首次复核；仍须交影响说明，未评内容充分性
theorem reviewYear (filed published : Nat) (gap : filed<published) :
    filed+12<published+12 ∧ (published+12)-filed>12 := by omega
--@ 22345 22346 | 定名收费对象的费率规章若以定价为主要目的和效果，同时排除于第6节和6A节的规章范围 | 另有引用文件的排除，非第1节一般定义
theorem ratesScope (principal effect named : Prop) (purpose : principal) (price : effect) :
    ¬(principal ∧ effect ∧ named) ↔ ¬named := by simp [purpose,price]
--@ 22345 22341 | 双周刊因繁重而延期30日出增刊，不能仅凭增刊期限证明听证一周前已刊告 | 在未以摘要先刊的假设下检验期限错位，不认定迟刊当然获准
theorem delayedSupplement (issue event : Nat) (lead : event=issue+21) :
    issue+7≤event ∧ ¬issue+30+7≤event := by omega
def reportFailures (foundCopy foundPlan governor attorney : Prop) :=
  (foundCopy → governor ∧ attorney) ∧ (foundPlan → governor ∧ attorney)
--@ 22347 22348 22349 22350 | 发现分处查阅义务或立规计划义务任一违反时，单向州长报告不足 | 仅共同收件人条件，分别报告具体事项，须州务卿已认定违反
theorem bothOfficials (copy plan g a : Prop) (violation : copy ∨ plan) :
    reportFailures copy plan g a ↔ g ∧ a :=
  ⟨fun h => violation.elim h.1 h.2, fun h => ⟨fun _ => h,fun _ => h⟩⟩
--@ 22349 | 十二月计划于第六个月更新时，原有24个月回溯名单不一定仍涵盖最早六个月的法案 | 自然整月、闭区间读法、仍待立规，比较网站法案名单而非预计规章清单
theorem rollingPlan (age : Nat) (old : age≤24) : age+6>24 ↔ 18<age ∧ age≤24 := by omega
--@ 22354 15975 | 最初替代规则第60日内备案与第90日后才适用标准规则的程序启动之间至少隔31日 | §9历史过渡条款，后续修订另依§6，非今天的通用等待期
theorem transitional (filed started : Nat) (f : filed≤60) (s : 90<started) :
    filed+31≤started := by omega
--@ 22326 15975 | 一项规则失效时，其他独立可实施规定同时满足法定可分条件和规章剩余效力条件 | 假定有管辖权法院宣告，比较规范可分性文字而非裁判效力
theorem severability (other independent : Prop) (rest : other) :
    (other ∧ independent) ↔ independent := by simp [rest]

--@ 15975 15976 | 单方通信条款书面声明所引1.04(5)在本版1.04顶层条款中无对应项 | 仅核本次PDF的编号，未将其自动改写为1.03(5)
theorem missingParagraph : (5:Nat) ∉ [1,2,3,4] := by decide

def directedHearing (conditional directed requestedValid : Prop) :=
  ¬conditional ∨ directed ∨ requestedValid
--@ 22314 22316 | 听证依法仅在指令或合规请求后才需要时，没有实际触发便不能直接套用第11节 | 仅条件性听证，指令与请求均指适格路径
theorem noTrigger (conditional : Prop) :
    directedHearing conditional False False ↔ ¬conditional := by simp [directedHearing]
--@ 22321 22322 | 学贷违约不得用作拒发职业许可的理由，不代表申请人自动满足签发资料条件 | 限非银行监管部门、覆盖个人职业许可、无另行豁免，不处理隐私法
theorem independentLicense (loan soleDenial ssn : Prop)
    (prohibition : loan → ¬soleDenial) (defaulted : loan) (missing : ¬ssn) :
    ¬soleDenial ∧ ¬(ssn ∧ ¬soleDenial) :=
  ⟨prohibition defaulted,fun h => missing h.1⟩
--@ 22323 | 专门司法复审程序未规定某步骤时，该步骤可回归一般程序，而非重新审判时仍按第七款标准 | 仅有专门路径且未明文排除复审，按单步骤判断
theorem specialReview (specified deNovo : Prop) :
    (¬specified ∧ ¬deNovo) ↔ ¬(specified ∨ deNovo) := by grind
--@ 15973 15974 | 同一周四发通知且其后周末闭门，两天闭门对三日和七日期间有不同影响 | 第五日周二与第七日周四均开门，按规章短期扣中间闭门日的默认算法
theorem weeklyBoundary (n : Nat) (short : n=3 ∨ n=7) :
    (if n<7 then n+2 else n) = 5 ∨ (if n<7 then n+2 else n) = 7 := by
  split <;> omega
end MA.Agency41
#print axioms MA.Agency41.excludedBodies
#print axioms MA.Agency41.advisoryNotRule
#print axioms MA.Agency41.internalEffect
#print axioms MA.Agency41.waterGroup
#print axioms MA.Agency41.waterWitness
#print axioms MA.Agency41.noImmediateReview
#print axioms MA.Agency41.limitedSpeech
#print axioms MA.Agency41.retainedParagraphs
#print axioms MA.Agency41.splitPanel
#print axioms MA.Agency41.priorRequest
#print axioms MA.Agency41.oralRecord
#print axioms MA.Agency41.expertNotice
#print axioms MA.Agency41.privilege
#print axioms MA.Agency41.studyBarrier
#print axioms MA.Agency41.siteException
#print axioms MA.Agency41.localLead
#print axioms MA.Agency41.changedSubpoena
#print axioms MA.Agency41.contemptStage
#print axioms MA.Agency41.mixedGrounds
#print axioms MA.Agency41.renewalPending
#print axioms MA.Agency41.alternateNumber
#print axioms MA.Agency41.rehearingShift
#print axioms MA.Agency41.rehearingWitness
#print axioms MA.Agency41.noAutomaticStay
#print axioms MA.Agency41.longStay
#print axioms MA.Agency41.evidenceRoutes
#print axioms MA.Agency41.substantialGate
#print axioms MA.Agency41.rulePower
#print axioms MA.Agency41.claimDifference
#print axioms MA.Agency41.inactionComparison
#print axioms MA.Agency41.afterHours
#print axioms MA.Agency41.responseClock
#print axioms MA.Agency41.emailFork
#print axioms MA.Agency41.statutoryLimit
#print axioms MA.Agency41.filingVsRequest
#print axioms MA.Agency41.timelyNewIssue
#print axioms MA.Agency41.mootOnly
#print axioms MA.Agency41.sever
#print axioms MA.Agency41.defaultSequence
#print axioms MA.Agency41.proposedAdjustment
#print axioms MA.Agency41.reviewNotNew
#print axioms MA.Agency41.lateCorrection
#print axioms MA.Agency41.responseFit
#print axioms MA.Agency41.noticeShift
#print axioms MA.Agency41.emailOnly
#print axioms MA.Agency41.earlyBar
#print axioms MA.Agency41.preFiling
#print axioms MA.Agency41.disclosureNotCure
#print axioms MA.Agency41.mediatorLeft
#print axioms MA.Agency41.threeStrikes
#print axioms MA.Agency41.mediationExpiry
#print axioms MA.Agency41.differentMagistrate
#print axioms MA.Agency41.noticeOrder
#print axioms MA.Agency41.publicationGap
#print axioms MA.Agency41.petitionTarget
#print axioms MA.Agency41.emergencySplit
#print axioms MA.Agency41.emergencyDelay
#print axioms MA.Agency41.publishLater
#print axioms MA.Agency41.ratesException
#print axioms MA.Agency41.reviewYear
#print axioms MA.Agency41.ratesScope
#print axioms MA.Agency41.delayedSupplement
#print axioms MA.Agency41.bothOfficials
#print axioms MA.Agency41.rollingPlan
#print axioms MA.Agency41.transitional
#print axioms MA.Agency41.severability
#print axioms MA.Agency41.missingParagraph
#print axioms MA.Agency41.noTrigger
#print axioms MA.Agency41.independentLicense
#print axioms MA.Agency41.specialReview
#print axioms MA.Agency41.weeklyBoundary
