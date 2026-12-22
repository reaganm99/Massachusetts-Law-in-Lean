import Std
namespace MA.Nice30
/- 950 CMR 65.00 incorporates the Nice classification for c. 110B.
   Its reference to the 1957 Agreement names no edition. These are two
   explicit version inputs, not a finding that the reference updates itself.
   WIPO, Nice 8th ed., Part I, PDF p.32 and 9th ed., Part I, PDF p.34.
   https://www.wipo.int/export/sites/www/classifications/nice/en/pdf/8_alphabetical_list.pdf#page=32
   https://www.wipo.int/documents/d/classification-nice/docs-en-9engp1.pdf#page=34
   https://www.uspto.gov/sites/default/files/trademarks/law/Classification-2007-FinalRule.pdf#page=1
   https://malegislature.gov/Laws/SessionLaws/Acts/2006/Chapter195
   https://www.mass.gov/regulations/950-CMR-6500-classification-of-goods-and-services
   We use only the headings relevant to these three services. -/
inductive Service where
 | softwareDesign
 | legalServices
 | protectiveSecurity
 deriving Repr, DecidableEq
inductive Edition where
 | eighth
 | ninth
 deriving Repr, DecidableEq

open Service Edition

def niceClass (v : Edition) : Service → Nat
 | softwareDesign => 42
 | legalServices => if v == eighth then 42 else 45
 | protectiveSecurity => 45

def grouped (v : Edition) (x y : Service) : Bool :=
 niceClass v x == niceClass v y

--@ 17549 | 历史110B尼斯分类中，限定三类服务，两个版本恰在一项为法律服务另一项非法律服务时改变同类关系 | WIPO第八版与第九版为两种明确外部输入，未断定自动更新或现行适用
theorem groupingChange (x y : Service) :
 (grouped eighth x y ≠ grouped ninth x y) ↔
 ((x = legalServices ∧ y ≠ legalServices) ∨ (y = legalServices ∧ x ≠ legalServices)) := by
 cases x <;> cases y <;> decide

--@ 17549 | 仅统一重编号无法把第八版对三项服务的分类变成第九版，即使容许多对一重编码 | 第八版同为42的两项在新版拆开，限行政分类，需保留服务描述
theorem cannotRelabel : ¬ ∃ f : Nat → Nat, ∀ s, f (niceClass eighth s) = niceClass ninth s := by
 rintro ⟨f, h⟩
 have x : f 42 = 42 := h softwareDesign
 have y : f 42 = 45 := h legalServices
 omega
--@ 17549 | 反向也不能仅凭第九版类别复原第八版分类 | 第九版同为45的两种服务在旧版分开
theorem cannotReverse : ¬ ∃ f : Nat → Nat, ∀ s, f (niceClass ninth s) = niceClass eighth s := by
 rintro ⟨f, h⟩
 have x : f 45 = 42 := h legalServices
 have y : f 45 = 45 := h protectiveSecurity
 omega

def recover (c : Nat) (legal : Bool) := if legal then 45 else c
--@ 17549 | 三服务范围中，保留一个是否法律服务的标记足以无损完成八至九版的类号更新 | 以服务项目为单位，未扩展到整张尼斯表
theorem sufficientFlag (s : Service) :
 recover (niceClass eighth s) (s == legalServices) = niceClass ninth s := by
 cases s <;> decide

/- For this historical scope test, the pending-case protection comes from
   St. 2006 c.195 §§1,2,5. The classification time, potentially different
   from the filing time, is left as an explicit input. -/
def legacyClass (oldMatter priorToRepeal pendingAtRepeal rollForward afterRevision : Bool)
    (s : Service) : Option Nat :=
 if oldMatter && (priorToRepeal || pendingAtRepeal) then
   some (niceClass (if rollForward && afterRevision then ninth else eighth) s)
 else none

--@ 17549 | 废止后若按处理时版本动态引入，和固定第八版的差别恰限于旧制待决事项、已修订且为法律服务 | 2006年第195章第5节旧案保护作外部条件，未断言待决案实际随版本切换
theorem grandfather (old pending later : Bool) (s : Service) :
 (legacyClass old false pending true later s ≠ legacyClass old false pending false later s)
 ↔ old = true ∧ pending = true ∧ later = true ∧ s = legalServices := by
 cases old <;> cases pending <;> cases later <;> cases s <;> decide

--@ 17549 | 新制案件不从旧规章直接取得类别，即便其类号恰与新版尼斯分类相同 | 仅依110B限定和废止建模，不判断另行采纳或旧规延续
theorem noAutomaticImport (p r a : Bool) (s : Service) :
 legacyClass false false p r a s = none := by simp [legacyClass]

/- The following is a different question under c.110H. The table in
   950 CMR 62.20 is read directly, not inferred from 950 CMR 65.00.
   The second table is a counterfactual substitution, not a federal fee.
   https://www.mass.gov/doc/950-cmr-62-trademark-administration-general-provisions-and-definitions/download#page=9
   https://www.sec.state.ma.us/divisions/corporations/filing-by-subject/trademarks/corporations-about-trademarks.htm
   https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110H/Section10 -/
def printedClass : Service → Nat
 | softwareDesign => 42
 | legalServices => 42
 | protectiveSecurity => 45

--@ 17541 30269 | 州表填写的类别与采用第九版作对照的表恰在法律服务这项不同 | 仅三项，§10在可行范围建议一致，不据此否定州表或裁定权利
theorem stateDelta (s : Service) :
 (printedClass s ≠ niceClass ninth s) ↔ s = legalServices := by cases s <;> decide

structure Uses where
 software : Bool
 legal : Bool
 security : Bool
 deriving DecidableEq, Repr

def needed (f : Service → Nat) (u : Uses) (c : Nat) : Bool :=
 (u.software && f softwareDesign == c) ||
 (u.legal && f legalServices == c) ||
 (u.security && f protectiveSecurity == c)

def bit (b : Bool) : Nat := if b then 1 else 0
def classes (f : Service → Nat) (u : Uses) :=
 bit (needed f u 42) + bit (needed f u 45)

--@ 17541 17534 30278 | 已列类号集合与对照表恰在未使用法律服务，或另外两项服务都在使用时一致 | 仅核类号集合，仍须说明每项服务及使用方式
theorem sameSet (u : Uses) :
 ((∀ c, needed printedClass u c = needed (niceClass ninth) u c) ↔
  (u.legal = false ∨ (u.software = true ∧ u.security = true))) := by
 constructor
 · intro h
   have a := h 42
   have b := h 45
   rcases u with ⟨x,y,z⟩
   cases x <;> cases y <;> cases z <;> simp [needed,printedClass,niceClass] at *
 · intro h c
   rcases u with ⟨x,y,z⟩
   cases x <;> cases y <;> cases z <;> simp [needed,printedClass,niceClass] at *
   all_goals cases (42 == c) <;> cases (45 == c) <;> simp_all

def ordinary (f : Service → Nat) (u : Uses) := classes f u * 50
--@ 17541 17532 30269 | 同一实际使用的服务商标从州表切换至对照表，普通申请费上升恰因同时有法律与软件设计而无安保 | 按每类50美元单一申请，无额外规费或特例，非联邦收费预测
theorem more (u : Uses) :
 ordinary printedClass u < ordinary (niceClass ninth) u ↔
 u.legal = true ∧ u.software = true ∧ u.security = false := by
 rcases u with ⟨x,y,z⟩; cases x <;> cases y <;> cases z <;> decide

--@ 17541 17532 30269 | 费用反而下降恰因同时有法律与安保而无软件设计 | 假设服务和费率不变，只替换分类
theorem less (u : Uses) :
 ordinary (niceClass ninth) u < ordinary printedClass u ↔
 u.legal = true ∧ u.security = true ∧ u.software = false := by
 rcases u with ⟨x,y,z⟩; cases x <;> cases y <;> cases z <;> decide

--@ 17541 17532 30269 | 同一类号改变可带来50美元增加、50美元减少或价格不变三个见证 | 用州内普通申请费，对照采用第九版类号，不预测受理决定
theorem threeDirections :
 (ordinary printedClass ⟨true,true,false⟩, ordinary (niceClass ninth) ⟨true,true,false⟩) = (50,100) ∧
 (ordinary printedClass ⟨false,true,true⟩, ordinary (niceClass ninth) ⟨false,true,true⟩) = (100,50) ∧
 (ordinary printedClass ⟨false,true,false⟩, ordinary (niceClass ninth) ⟨false,true,false⟩) = (50,50) := by decide

--@ 17541 17532 17534 | 缴费相同但类号集合有差异，在限定服务中只有单用法律服务 | 每类列号，已缴足金额不等于列明正确类别
theorem hiddenError (u : Uses) :
 (ordinary printedClass u = ordinary (niceClass ninth) u ∧
 ¬(∀ c, needed printedClass u c = needed (niceClass ninth) u c)) ↔
 u = ⟨false,true,false⟩ := by
 rw [sameSet]
 rcases u with ⟨x,y,z⟩
 cases x <;> cases y <;> cases z <;> decide

--@ 17541 17532 30269 | 有不受本次替换影响的其他类别时，申请总费的上下差额仍不超过一类的费用 | 比较额外类别均不在42和45且两边相同，不含传真
theorem stableBound (u : Uses) (other : Nat) :
 let x := ordinary printedClass u + 50*other
 let y := ordinary (niceClass ninth) u + 50*other
 x ≤ y + 50 ∧ y ≤ x + 50 := by
 have h : ordinary printedClass u ≤ ordinary (niceClass ninth) u + 50 ∧
          ordinary (niceClass ninth) u ≤ ordinary printedClass u + 50 := by
   rcases u with ⟨x,y,z⟩; cases x <;> cases y <;> cases z <;> decide
 dsimp only; omega
/- Statutory initial application versus administrative sufficiency.
   All samples counted here show the mark actually used.
   The regulatory one-sample standard is NOT an upper bound.
   St. 2006 c.195 §2 (inserting c.110H §3(e)) and 950 CMR 62.07(5).
   https://www.sec.state.ma.us/divisions/corporations/download/trademark_regs_950_cmr_62.pdf#page=3 -/
structure Submission where
 samples : Nat
 width100 : Nat
 height100 : Nat
 deriving Repr

def statute (s : Submission) := s.samples = 3
def sizeOK (s : Submission) := s.width100 ≤ 300 ∧ s.height100 ≤ 300
def office (s : Submission) := 1 ≤ s.samples ∧ sizeOK s
def operative (waiverEffective : Prop) (s : Submission) :=
 office s ∧ (¬waiverEffective → statute s)

--@ 30278 17528 17534 | 首次申请的三个实际使用样本与只须一个的办理标准可同时满足，共同空间为三个样本且指定样本长宽各不超三英寸 | 将法条3读作恰好，规章作最低量；尺寸按百分之一英寸，未判豁免效力
theorem jointly (s : Submission) :
 statute s ∧ office s ↔ s.samples = 3 ∧ sizeOK s := by
 unfold statute office; grind

--@ 30278 17528 17534 | 一个合尺寸真实样本足以改变两项数量测试的结果，多交到三个又可以共同通过 | 计数差异并非无解，额外样本未见明禁
theorem oneOrThree :
 (office ⟨1,300,300⟩ ∧ ¬statute ⟨1,300,300⟩) ∧
 (office ⟨3,300,300⟩ ∧ statute ⟨3,300,300⟩) := by
 simp [statute,office,sizeOK]

--@ 30278 17528 | 若成文法按至少三份而非恰好三份解释，两种读法共有的材料缺口恰为一或二份 | 限尺寸合格、无其他缺陷、未由豁免排除门槛的首次申请
theorem robustDeficit (s : Submission) (h : sizeOK s) :
 office s ∧ ¬statute s ∧ ¬(3 ≤ s.samples) ↔ s.samples = 1 ∨ s.samples = 2 := by
 unfold office statute; grind

--@ 30278 17528 | 办理标准与成文数量不符时，合并判断会随是否承认豁免而反转的充要条件 | 显式两种规范选择，未赋予任何机关未证实权限
theorem sensitive (s : Submission) :
 operative True s ∧ ¬operative False s ↔ office s ∧ ¬statute s := by
 unfold operative; grind

--@ 17522 17528 30278 | 特定例外须符合法律，若把同一限制施于样本豁免且认定不合，则仅授权事实不能令一份样本达标 | 第62.01第3项是对规章的例外，能否用于第62.07第5项是额外假设
theorem authority (authorized conforms : Prop) :
 operative (authorized ∧ conforms) ⟨1,300,300⟩ ↔ authorized ∧ conforms := by
 unfold operative statute office sizeOK; simp

--@ 17534 17528 | 面积九平方英寸并不能替代两条边分别不超三英寸的检查 | 用实际使用的矩形样本，2.25乘4
theorem rectangle : 225*400 = (300*300 : Nat) ∧ ¬office ⟨3,225,400⟩ := by
 simp [office,sizeOK]

def renewal (s : Submission) (verified previous current : Prop) :=
 verified ∧ previous ∧ current ∧ 1 ≤ s.samples ∧ sizeOK s
--@ 30281 17528 | 一份样本用于续展时仍须经核实的过去与持续使用声明，三份也不能替代这一要求 | 第6条第d项覆盖旧法注册的续展，其他手续费用假设满足
theorem renewed (past now : Prop) :
 (renewal ⟨1,300,300⟩ True past now ↔ past ∧ now) ∧
 ¬renewal ⟨3,300,300⟩ False past now := by simp [renewal,sizeOK]

/- Distinguish the act of filing, the compliance determination and a
   priority contest. No definition equating the first two is assumed. -/
def tender (weekday openDay : Prop) (minute : Nat) :=
 weekday ∧ openDay ∧ 525 ≤ minute ∧ minute < 960
def searchRoom (weekday openDay : Prop) (minute : Nat) :=
 weekday ∧ openDay ∧ 525 ≤ minute ∧ minute < 1020
--@ 17527 17530 | 工作日16时至17时可查询但已不能依通常营业时间当面送件 | 本地午夜起分钟，采用关门时刻不含的半开区间，休假日排除
theorem lateHour (m : Nat) (weekday opened : Prop) :
 searchRoom weekday opened m ∧ ¬tender weekday opened m ↔
 weekday ∧ opened ∧ 960 ≤ m ∧ m < 1020 := by
 unfold searchRoom tender; grind
inductive Channel where
 | mail | fax | email | hand
 deriving DecidableEq
def delivered (via : Channel) (identified authorized duringHours : Prop) :=
 match via with
 | .mail => identified
 | .fax => authorized
 | .email => False
 | .hand => duringHours
--@ 17526 17530 | 允许电子邮件一般查询不打开正式申请通道，授权传真与电子邮件结果不同 | 邮寄已正确寻址，传真须依官网授权方式
theorem email (label hours : Prop) :
 delivered .fax label True hours ∧ ¬delivered .email label True hours ∧
 (delivered .mail label True hours ↔ label) := by simp [delivered]

def document (official letterSize matchesFormat : Prop) (font : Nat) :=
 (¬official → letterSize ∧ matchesFormat) ∧ 10 ≤ font
--@ 17529 17534 | 不用官表，纸张规格、格式和十号字均满足时不会仅因自制被尺寸格式门槛排除 | 限格式，未推断申请被登记
theorem optionalForm (pt : Nat) :
 (document False True True pt ↔ document True True True pt) ∧
 ¬document False True False pt := by unfold document; grind

--@ 30279 17531 | 若以合规生效替代递交排序，两件同类并行申请次序反转的精确延误差 | 假定先递交者优先且竞争条件齐备，未认定递交即filing
theorem priorityFlip (first second reviewA reviewB : Nat) (h : first < second) :
 second+reviewB < first+reviewA ↔ second-first+reviewB < reviewA := by omega
--@ 30279 17531 | 前件先提交后合规，按哪一日期排序能决定哪一件在先 | 日序仅为反例，不推同日规则和先件必获准
theorem reversedExample (first : Nat) (delay : Nat) (late : delay ≥ 2) :
 first < first+1 ∧ first+1+0 < first+delay := by omega

def competing (parallel similarMark relatedGoods earlierRegistered : Prop) :=
 parallel ∧ similarMark ∧ relatedGoods ∧ earlierRegistered
--@ 30279 30269 | 同类号不当然触发在先申请获准后的驳回路径，类别相异也不能替代相关性判断 | 只看第4条g款，实际相同或关联商品服务由案情给定，另可诉请撤销
theorem noClassProxy (classEqual : Prop) :
 ¬(∀ related : Prop, competing True True related True ↔ classEqual) := by
 intro h
 have yes := (h True).mp ⟨trivial,trivial,trivial,trivial⟩
 exact (h False).mpr yes |>.2.2.1

/- Substantive rejection is separate from failure to respond.
   Day 1 is the day after notice. An applicable hearing is assumed timely. -/
inductive Step where
 | reexamine | abandoned | hearing | finalNotice
 deriving DecidableEq
def nextStep (intent timelyReply hearingRequested : Bool) :=
 if intent then (if hearingRequested then Step.hearing else Step.finalNotice)
 else if timelyReply then Step.reexamine else Step.abandoned
--@ 17536 30279 | 普通补正中逾期未答导致视为放弃，与已通知拟最终拒绝但未申请听审的后续步骤不同 | 模型从各自答复期届满观察，拟拒绝阶段20日届满，未涵盖已受理听审的后续裁决
theorem fork (reply heard : Bool) :
 nextStep false false heard = .abandoned ∧
 nextStep true reply false = .finalNotice ∧ nextStep false true heard = .reexamine := by
 simp [nextStep]
def openDeadline (notice closedRun : Nat) := notice + 20 + closedRun
--@ 17533 17536 | 二十日听审申请期限只在末日连续闭门顺延，原截止后仍可按时的完整区间 | 假定连续闭门始于第20日且随后开门，零表示末日开门；非五日内短期算法
theorem lastDay (d k t : Nat) :
 d+20 < t ∧ t ≤ openDeadline d k ↔ 1 ≤ t-(d+20) ∧ t-(d+20) ≤ k := by
 unfold openDeadline; omega
--@ 17533 17536 | 同一第22日申请遇末日起两天闭门可按期，第23日才提出则迟延 | 第20、21日闭门第22日开门，不判其他法规定的听审权
theorem closedWeekend : openDeadline 0 2 = 22 ∧ 23 > openDeadline 0 2 := by decide
def grantGate (finalRefusal truthful otherwiseEntitled : Prop) :=
 finalRefusal ∧ truthful ∧ otherwiseEntitled
--@ 30279 17536 | 具有申请强制令的最终拒绝事实仍不足以跨过全部陈述真实及有权注册的审查 | 只核可授令前提，未推出必须授予或判给费用
theorem relief (truth eligible : Prop) :
 ¬grantGate False truth eligible ∧ (grantGate True truth eligible ↔ truth ∧ eligible) := by
 simp [grantGate]

def initialFee (classes vendor : Nat) (fax : Bool) :=
 if fax then 45*classes + vendor else 50*classes
--@ 17532 | 传真申请总价低于普通申请恰在第三方加急费低于每类五美元的合计差额 | 每类先计45对50，未认定额外服务费固定或实际可退
theorem facsimile (n v : Nat) : initialFee n v true < initialFee n v false ↔ v < 5*n := by
 simp [initialFee]; omega
--@ 17532 | 变更姓名地址的传真项未写每类，按固定45与按每类45分歧区间 | 至少一类，两读同一第三方费用
theorem amendment (n v : Nat) (h : n ≥ 1) : 45+v < 45*n+v ↔ n ≥ 2 := by omega

def refund (specified : Prop) (paid : Nat) := specified ∧ 0 < paid
--@ 30276 17532 | 按每类收费的已付申请即使缴费为正也没有自动退费路径 | 适用默认不退规则，另行指定允许退费与否为输入；不核实际退款权
theorem noAutomaticRefund (n : Nat) (positive : 0 < n) (allowed : Prop) :
 refund allowed (initialFee n 0 false) ↔ allowed := by
 simp [refund,initialFee,positive]

end MA.Nice30
#print axioms MA.Nice30.groupingChange
#print axioms MA.Nice30.cannotRelabel
#print axioms MA.Nice30.cannotReverse
#print axioms MA.Nice30.sufficientFlag
#print axioms MA.Nice30.grandfather
#print axioms MA.Nice30.noAutomaticImport
#print axioms MA.Nice30.stateDelta
#print axioms MA.Nice30.sameSet
#print axioms MA.Nice30.more
#print axioms MA.Nice30.less
#print axioms MA.Nice30.threeDirections
#print axioms MA.Nice30.hiddenError
#print axioms MA.Nice30.stableBound
#print axioms MA.Nice30.jointly
#print axioms MA.Nice30.oneOrThree
#print axioms MA.Nice30.robustDeficit
#print axioms MA.Nice30.sensitive
#print axioms MA.Nice30.authority
#print axioms MA.Nice30.rectangle
#print axioms MA.Nice30.renewed
#print axioms MA.Nice30.lateHour
#print axioms MA.Nice30.email
#print axioms MA.Nice30.optionalForm
#print axioms MA.Nice30.priorityFlip
#print axioms MA.Nice30.reversedExample
#print axioms MA.Nice30.noClassProxy
#print axioms MA.Nice30.fork
#print axioms MA.Nice30.lastDay
#print axioms MA.Nice30.closedWeekend
#print axioms MA.Nice30.relief
#print axioms MA.Nice30.facsimile
#print axioms MA.Nice30.amendment
#print axioms MA.Nice30.noAutomaticRefund
