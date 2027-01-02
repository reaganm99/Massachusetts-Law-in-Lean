import Std

namespace MA.Rights72

/- Two overlapping 2014 insertions. This is a two-row concordance, not a
   consolidation of the entire chapter. Read a grant as a textual edge
   only, not as an order to disclose or the grant of a new permission. -/
structure SourceKey where
  year : Nat
  chapter : Nat
  sectionNo : Nat
deriving DecidableEq

inductive ReaderClass where
  | navigator | licensee
deriving DecidableEq

inductive Target where
  | L | M
deriving DecidableEq

structure Edge where
  origin : SourceKey
  printed : Nat
  recipient : ReaderClass
  crossRef : Target
deriving DecidableEq

structure DutyRow where
  origin : SourceKey
  printed : Target
  recipient : ReaderClass
deriving DecidableEq

def navGrant : Edge := ⟨⟨2014,165,8⟩,31,.navigator,.L⟩
def preGrant : Edge := ⟨⟨2014,284,2⟩,31,.licensee,.L⟩
def postGrant : Edge := ⟨⟨2015,10,3⟩,32,.licensee,.M⟩
def navDuty : DutyRow := ⟨⟨2014,165,10⟩,.L,.navigator⟩
def preDuty : DutyRow := ⟨⟨2014,284,3⟩,.L,.licensee⟩
def postDuty : DutyRow := ⟨⟨2015,10,4⟩,.M,.licensee⟩

def updateGrant (e : Edge) : Edge :=
  if e.printed = 31 ∧ e.origin = ⟨2014,284,2⟩ then postGrant else e
def updateDuty (q : DutyRow) : DutyRow :=
  if q.printed = .L ∧ q.origin = ⟨2014,284,3⟩ then postDuty else q
def oldRows (navFirst : Bool) :=
  if navFirst then [navGrant,preGrant] else [preGrant,navGrant]
def afterRows (navFirst : Bool) :=
  if navFirst then [navGrant,postGrant] else [postGrant,navGrant]

--@ 21135 21148 21149 | 2015 c.10 §§3、4按增补法来源同时改写授权边与义务条，保留导航组织，授权行重排不影响身份 | 两组同号行据2014 c.165 §§8、10与c.284 §§2、3，比较插入与替换，不由汇编残留推现行许可
theorem targetedRepair (order : Bool) :
    (oldRows order).map updateGrant = afterRows order ∧
    [navDuty,preDuty].map updateDuty = [navDuty,postDuty] ∧
    navGrant.crossRef = (updateDuty navDuty).printed ∧
    (updateGrant preGrant).crossRef = (updateDuty preDuty).printed := by
  cases order <;> decide

--@ 21135 21148 21149 | 仅见重复序号或同名条，不足替换其他来源的任意授权或义务行。两条来源键不可互换 | 本模型的来源键限定法案年章条，非一般法律合并算法，不推其他同号冲突
theorem preserveOrigins (e : Edge) (q : DutyRow)
    (he : e.origin ≠ ⟨2014,284,2⟩) (hq : q.origin ≠ ⟨2014,284,3⟩) :
    updateGrant e = e ∧ updateDuty q = q := by
  simp [updateGrant,updateDuty,he,hq]

def firstOnly : List Edge → List Edge
  | [] => []
  | e::tail => if e.printed = 31 then postGrant::tail else e::firstOnly tail
def labelOnly (e : Edge) := if e.printed = 31 then postGrant else e

--@ 21135 | 仅替首个31恰在持证人行先列时成功，导航行在先时同时误删与漏删。全部同号替换必失导航 | 反例针对假设的数码编辑器，比较两插入行，未指称官方系统使用该算法
theorem positionalLoss (order : Bool) :
    (firstOnly (oldRows order) = afterRows order ↔ order = false) ∧
    (navGrant ∉ firstOnly (oldRows order) ↔ preGrant ∈ firstOnly (oldRows order)) ∧
    (preGrant ∈ firstOnly (oldRows order) ↔ order = true) ∧
    (oldRows order).map labelOnly = [postGrant,postGrant] := by
  cases order <;> decide

def grants (es : List Edge) (who : ReaderClass) (toSection : Target) :=
  es.any fun e => decide (e.recipient = who ∧ e.crossRef = toSection)

def correctedEdges := [navGrant,postGrant]
def displayedEdges := [navGrant,preGrant,postGrant]

--@ 21135 21148 21149 | 显示三行与据修法保留两行的主体投影、目标投影均相等，但联合关系精确多出持证人指向172L | 固定汇编及2015 c.10 §§3、4所涉两类人和两目标，测引用关系，不承认多一项授权或新增义务
theorem equalMarginalsLostPair (who : ReaderClass) (target : Target) :
    displayedEdges.any (fun e => decide (e.recipient = who)) =
      correctedEdges.any (fun e => decide (e.recipient = who)) ∧
    displayedEdges.any (fun e => decide (e.crossRef = target)) =
      correctedEdges.any (fun e => decide (e.crossRef = target)) ∧
    (grants displayedEdges who target ≠ grants correctedEdges who target ↔
     who = .licensee ∧ target = .L) ∧
    (grants correctedEdges who target = true → grants displayedEdges who target = true) := by
  cases who <;> cases target <;> decide

def joinCount (e : Edge) (ds : List DutyRow) :=
  (ds.filter fun d => decide (d.printed = e.crossRef)).length

def matched (e : Edge) (ds : List DutyRow) :=
  ds.any fun d => decide (d.printed = e.crossRef ∧ d.recipient = e.recipient)

--@ 21135 21148 21149 | 两处替换只做其一均有悬空的特定主体转引。两处均未替换时，按条号联接每个授权各匹配两份同号义务 | 以2015年初两次插入均已生效的文字为基线，仅检验承接一致性
theorem coupledEdit (editGrant editDuty : Bool) :
    let e := if editGrant then updateGrant preGrant else preGrant
    let ds := [navDuty, if editDuty then updateDuty preDuty else preDuty]
    (matched e ds = true ↔ editGrant = editDuty) ∧
    (joinCount navGrant ds = 2 ↔ editDuty = false) ∧
    (joinCount e ds = 2 ↔ editGrant = false ∧ editDuty = false) ∧
    (joinCount e ds = 0 ↔ editGrant = true ∧ editDuty = false) := by
  cases editGrant <;> cases editDuty <;> decide


/- For these tests assume an entity exclusively in the role stated. The
   omitted administrative discretion is not represented by a negative
   fact. Renewal looks only at the statutory three-year outside limit. -/
def dueAt (target : Target) (newHire coveredContact : Bool) (years : Nat) : Bool :=
  match target with
  | .L => newHire || decide (3 ≤ years)
  | .M => newHire && coveredContact

def viaEdges (es : List Edge) (who : ReaderClass)
    (newHire coveredContact : Bool) (years : Nat) :=
  es.any fun e => decide (who = e.recipient) && dueAt e.crossRef newHire coveredContact years

--@ 21135 21148 21149 | 将显示的授权引用自动升格为被引条全部义务，误增持证人无相关接触的新聘检查，或在职已满三年的重复检查，导航行不变 | 两类互斥，前者只问接受新雇事件，后者只测导航定期义务三年外限。排2014 c.284 §99过渡及其他独立依据
theorem staleEdgeAsDuty (who : ReaderClass) (newHire contact : Bool) (years : Nat) :
    (viaEdges displayedEdges who newHire contact years ≠
      viaEdges correctedEdges who newHire contact years ↔
      who = .licensee ∧ ((newHire = true ∧ contact = false) ∨
                        (newHire = false ∧ 3 ≤ years))) := by
  cases who <;> cases newHire <;> cases contact <;>
    simp [viaEdges,displayedEdges,correctedEdges,navGrant,preGrant,postGrant,dueAt]

--@ 21135 21136 21148 21149 | 免请求费的导航组织按认证身份识别；只看引用172L的程序会错误覆盖仅具122许可且无其他免收依据者 | 比较导航组织不收费分支，保留其他不收费情形。不推实际费率、另行减免或实际错误
theorem feeIdentity (who : ReaderClass) (otherExempt : Bool) :
    ((otherExempt || grants displayedEdges who .L) ≠
     (otherExempt || decide (who = .navigator)) ↔
      who = .licensee ∧ otherExempt = false) ∧
    grants correctedEdges who .L = decide (who = .navigator) := by
  cases who <;> cases otherExempt <;> decide

def grantCriteria (age : Nat) (prohibited unsuitable trained : Bool) : Prop :=
  21 ≤ age ∧ prohibited = false ∧ unsuitable = false ∧ trained = true

def employerGate (issued decides interacts : Bool) : Prop :=
  issued = true ∧ (decides = true ∨ interacts = true)

--@ 21122 21149 34101 | 许可申请条件达标与实持122许可有别，替换后雇前门槛假阳性恰在实际未获发证且有决策或直接互动等情形 | 固定同一自然人、初发决定时点且无既有许可，其他许可要件与本次新聘接触前提成立。167人定义按通常文义，保留语境例外
theorem credentialsNotIssuance (age : Nat) (prohibited unsuitable trained issued decides interacts : Bool)
    (legalGrant : issued = true → grantCriteria age prohibited unsuitable trained) :
    let usingStatus := employerGate issued decides interacts
    let usingChecklist := grantCriteria age prohibited unsuitable trained ∧
      (decides = true ∨ interacts = true)
    (usingStatus → usingChecklist) ∧
    ((usingChecklist ∧ ¬ usingStatus) ↔
     21 ≤ age ∧ prohibited = false ∧ unsuitable = false ∧ trained = true ∧ issued = false ∧
     (decides = true ∨ interacts = true)) := by
  unfold employerGate grantCriteria at *
  grind

def coveredObject (included antique permanentlyInoperable : Bool) :=
  included && !antique && !permanentlyInoperable

--@ 21149 34094 | 单一潜在直接接触客体须先经121定义的两项排除，仅取肯定列举恰在命中至少一排除且其他触发条件齐备时过度触发 | 客体归类由外部提供，适用2024 c.135修订后定义，其他物品和其他核查事由不计
theorem objectExclusions (hire122 mayDirect included antique permanentlyInoperable : Bool) :
    ((hire122 && mayDirect && included) ≠
      (hire122 && mayDirect && coveredObject included antique permanentlyInoperable) ↔
      hire122 = true ∧ mayDirect = true ∧ included = true ∧
       (antique = true ∨ permanentlyInoperable = true)) := by
  cases hire122 <;> cases mayDirect <;> cases included <;> cases antique <;>
    cases permanentlyInoperable <;> decide

--@ 16116 16118 21149 | 无雇员申报与对首名新雇员的法定事前筛查同时适用的精确条件；申报状态不能直接用作未来雇前事件的豁免 | 固定无雇员状态认定和拟录用均在接受前，申报义务不假定重复频率。仅比较两项文字条件，不论执法
theorem firstHire (licensed hire contact : Bool) (existing : Nat) :
    let attest := licensed = true ∧ existing = 0
    let priorCheck := licensed = true ∧ hire = true ∧ contact = true
    let permanentWaiver := priorCheck ∧ ¬ attest
    ((attest ∧ priorCheck) ↔ (licensed = true ∧ hire = true ∧ contact = true ∧ existing = 0)) ∧
    ((priorCheck ∧ ¬ permanentWaiver) ↔ (attest ∧ priorCheck)) := by
  grind

-- A modeled duty to report noncompliance is about that event. The record
-- itself is not inferred to be part of that report.
--@ 16118 21149 | 把规章违规报告错误限定为已收到记录，会漏报的精确条件。违规事件与按172M所得内容的传播限制可以分离 | 假设10.05所列背景检查违规已另认定，报告对象为原发证地方机关。未把所有172M争议直接视作规章违规
theorem reportWithoutResult (failure obtained outsidePurpose shareContent : Bool) :
    let report := failure
    let contentBar := obtained && outsidePurpose && shareContent
    ((report ≠ (report && obtained)) ↔ failure = true ∧ obtained = false) ∧
    ((report = true ∧ obtained = false) → contentBar = false) ∧
    ((report = true ∧ contentBar = true) ↔
      failure = true ∧ obtained = true ∧ outsidePurpose = true ∧ shareContent = true) := by
  cases failure <;> cases obtained <;> cases outsidePurpose <;> cases shareContent <;> decide


/- Use only a common subset of the statutory definition and CORI
   regulations. A negative indicator about a sealed record is not a
   free substitute for excluding its existence. -/
inductive Matter where
  | conviction | nonconviction | qualifying58A | pendingAppearance
  | sealedRecord | existenceOfSealed
deriving DecidableEq

def inAll : Matter → Bool
  | .sealedRecord | .existenceOfSealed => false
  | _ => true

def convictionFilter (item : Matter) : Bool := decide (item = .conviction)
def redactRecordAlone (item : Matter) : Bool := decide (item ≠ .sealedRecord)

--@ 21122 21149 | 仅核定罪会漏非定罪、合格58A听证事项和待出庭事项。只删封存正文会误留其存在标记 | 六类互斥示例，前三个非定罪分支分别取满足通用定义的独立成人事项，不外推所有少年、未起诉或听证记录。封存限167列举法源
theorem allAvailableSlice (item : Matter) :
    (inAll item ≠ convictionFilter item ↔
     item = .nonconviction ∨ item = .qualifying58A ∨ item = .pendingAppearance) ∧
    (redactRecordAlone item ≠ inAll item ↔ item = .existenceOfSealed) ∧
    (convictionFilter item = true → inAll item = true) := by
  cases item <;> decide

--@ 16143 16145 21122 21149 | 只看非定罪字样会错误纳入不合一般CORI定义或已被排除的记录；五项额外过滤条件中任一成立即足以排除 | 只取成人、可识别、州机关刑事程序普通非定罪记录且无其他不利条件，提前不起诉限规章明确类别，未指定部门实际访问层级
theorem nonconvictionFilters (dismissedBefore nolleBefore incarcerable sealedItem expunged : Bool) :
    let general := !dismissedBefore && !nolleBefore && incarcerable
    let inSlice := general && !sealedItem && !expunged
    (inSlice = false ↔ dismissedBefore = true ∨ nolleBefore = true ∨
      incarcerable = false ∨ sealedItem = true ∨ expunged = true) ∧
    ((general = true ∧ inSlice = false) ↔
     general = true ∧ (sealedItem = true ∨ expunged = true)) := by
  cases dismissedBefore <;> cases nolleBefore <;> cases incarcerable <;>
    cases sealedItem <;> cases expunged <;> decide

--@ 16143 21122 21149 | 2013年9月18日以后的未成年人事项在两种明列成人裁判路径下通过年龄门，唯按行为年龄会漏两路径 | 只判年龄条件，排一般少年裁判及早年记录，不从年龄通过推可取得完整内容
theorem adultTreatment (age : Nat) (adultSuperior adultAfterTransfer : Bool) :
    let pass := 18 ≤ age ∨ adultSuperior = true ∨ adultAfterTransfer = true
    ((pass ∧ ¬ 18 ≤ age) ↔
     age < 18 ∧ (adultSuperior = true ∨ adultAfterTransfer = true)) ∧
    ((¬ pass) ↔ age < 18 ∧ adultSuperior = false ∧ adultAfterTransfer = false) := by
  grind

--@ 16143 16145 21122 21135 21149 | 发证机关为法定发证用途可及特定封存记录，持证雇主的172M路径不含该记录。法院令已消除项不得从访问分级复原 | 固定同一普通成人可监禁定罪，发证机关与持证雇主互斥，仅比较所给两条路径且排其他法源。法院消除项只判规章三级
theorem authorityNotLicensee (licensingAuthority sealedItem expunged : Bool) :
    let included := !expunged && (licensingAuthority || !sealedItem)
    ((included ≠ !expunged) ↔
      expunged = false ∧ licensingAuthority = false ∧ sealedItem = true) ∧
    ((included ≠ (!expunged && !sealedItem)) ↔
      expunged = false ∧ licensingAuthority = true ∧ sealedItem = true) := by
  cases licensingAuthority <;> cases sealedItem <;> cases expunged <;> decide

/- Pointwise coverage over an arbitrary finite or infinite set of required
   records. The transaction flag records receipt of the department's
   response, including a completed negative search. -/
def completeFile (required received : Nat → Bool) : Prop :=
  ∀ i, required i = true → received i = true

def priorReceipt (required received : Nat → Bool) (dcjis suitability : Bool)
    (answer acceptance : Nat) : Prop :=
  dcjis = true ∧ suitability = true ∧ answer < acceptance ∧ completeFile required received

--@ 21122 21149 | 已从部门为适任目的及时收件时，雇前完整性失败等价于存在至少一条应得未得事项。空清单不能代替及时部门答复 | 一次核查固定可得集，用序号表示事项。否定结果按已完成部门核查建模，非额外法定证明格式
theorem missingMatter (required received : Nat → Bool) (answer acceptance : Nat)
    (early : answer < acceptance) :
    (¬ priorReceipt required received true true answer acceptance ↔
       ∃ i, required i = true ∧ received i = false) ∧
    (completeFile (fun _ => false) received ∧
     ¬ priorReceipt (fun _ => false) received false true answer acceptance) := by
  constructor
  · simp [priorReceipt,completeFile,early]
  · simp [priorReceipt,completeFile]

--@ 16118 21122 21149 | 以提交申请时点替代获得时点，误判通过区间恰为已申请而接受时间不晚于答复时间；先获得必先申请 | 单次请求、合法适任目的、部门答复完备。时点为严格有序事件而非仅日期，未引入固定提前天数
theorem timelyResponse (required received : Nat → Bool) (request answer acceptance : Nat)
    (causal : request ≤ answer) (complete : completeFile required received) :
    let ok := priorReceipt required received true true answer acceptance
    (ok → request < acceptance) ∧
    ((request < acceptance ∧ ¬ ok) ↔ request < acceptance ∧ acceptance ≤ answer) := by
  simp only [priorReceipt,complete]
  grind

--@ 16150 21135 21149 | 申请人自带副本不替代从部门取得的雇前核查，雇主索取本人副本与部门正确核取可同时出现 | 无172授权例外。区分主动提供与雇主索取，不从索取直接推刑事定罪
theorem wrongSource (asked supplied dcjis : Bool) (required received : Nat → Bool)
    (complete : completeFile required received) :
    let meets := priorReceipt required received dcjis true 0 1
    let demandsOwn := asked = true
    ((supplied = true ∧ ¬ meets) ↔ supplied = true ∧ dcjis = false) ∧
    ((demandsOwn ∧ meets) ↔ asked = true ∧ dcjis = true) := by
  simp [priorReceipt,complete]


/- Second sentence. A purpose bar is not its converse. The actor and
   transaction flags refer to the holder who obtained THIS information
   pursuant to the indicated section, not necessarily every later holder. -/
def barredM (pursuantToM dissemination nonSafetyPurpose : Bool) :=
  pursuantToM && dissemination && nonSafetyPurpose

def barredL (pursuantToL dissemination nonServicePurpose : Bool) :=
  pursuantToL && dissemination && nonServicePurpose

--@ 21148 21149 | 交换导航服务对象保护与公共安全两种目的测试，仅在确有相应传播且两目的分类不一致时改变禁止结论 | 分别假设两类原取得人就本条资料的一项拟传播，同一目的如何分类是外部输入。非禁止不推出许可
theorem purposesDistinct (inScope disseminates protectsClients publicSafety : Bool) :
    (barredL inScope disseminates (!protectsClients) ≠
      barredM inScope disseminates (!publicSafety) ↔
     inScope = true ∧ disseminates = true ∧ protectsClients ≠ publicSafety) := by
  cases inScope <;> cases disseminates <;> cases protectsClients <;> cases publicSafety <;> decide

--@ 21149 | 将存在任一公共安全目的当作足够条件，与逐一排除其他目的的严格读法恰在混合目的传播上分歧 | 保留竞争解释。取得人、所传信息与172M关系另判，未声称法院选择其中之一
theorem mixedPurposes (inScope disseminates safety other : Bool)
    (stated : disseminates = true → safety = true ∨ other = true) :
    let strictBar := barredM inScope disseminates other
    let permissiveBar := inScope && disseminates && !safety
    (strictBar ≠ permissiveBar ↔
     inScope = true ∧ disseminates = true ∧ safety = true ∧ other = true) ∧
    (permissiveBar = true → strictBar = true) := by
  unfold barredM
  grind

def unlawfulReceiptBar (directBreach intermediaryBreach : Bool) :=
  directBreach || intermediaryBreach

--@ 21135 21149 | 明确非法取得，虽是公共安全传播仍被172(l)挡下。只测直接违法链漏掉仅经中间人违法取得的精确区间 | 已独立认定违反168至175而取得，含主张同时约束的原取得人或其他收受者，不凭目的本身推定取得违法
theorem intermediaryRule (covered nonSafety direct unlawfulViaOther : Bool) :
    let purpose := barredM covered true nonSafety
    let both := purpose || unlawfulReceiptBar direct unlawfulViaOther
    ((both ≠ (purpose || direct)) ↔
      unlawfulViaOther = true ∧ direct = false ∧ (covered = false ∨ nonSafety = false)) ∧
    ((nonSafety = false ∧ (direct = true ∨ unlawfulViaOther = true)) → both = true) := by
  cases covered <;> cases nonSafety <;> cases direct <;> cases unlawfulViaOther <;> decide

def staffChannel (needsForOriginal authorized evaluates : Bool) :=
  needsForOriginal && authorized && evaluates

--@ 21135 21149 16157 16159 | 单测公共安全目的会误放缺原目的知悉必要、未获授权或非求职评估的内部传递。仅测内部通道又会漏掉额外非安全目的 | 固定原取得人、合法取得及内部传播，在172(f)与2.17(4)求职评估路径同时核对，无其他授权。比较合并筛查而非最终许可
theorem internalTransfer (needsForOriginal authorized evaluates other : Bool) :
    let purposePass := !(barredM true true other)
    let staff := staffChannel needsForOriginal authorized evaluates
    let joint := staff && purposePass
    ((purposePass ≠ joint) ↔
       other = false ∧ (needsForOriginal = false ∨ authorized = false ∨ evaluates = false)) ∧
    ((staff ≠ joint) ↔
       needsForOriginal = true ∧ authorized = true ∧ evaluates = true ∧ other = true) := by
  cases needsForOriginal <;> cases authorized <;> cases evaluates <;> cases other <;> decide

--@ 16157 16158 21135 21149 | 门槛不足五查时仍有内部知悉名单维护义务。即使授权、就业评估、安全目的及名单更新完好，具体接收人仍须有原目的知悉必要 | 只比内部人员传递与维护门槛，名单按既有有效名单的更新月数，暂不认定更新频率的全部细节
theorem rosterNotNeed (annual months : Nat) (needs : Bool) :
    let thresholdPolicy := 5 ≤ annual
    let lateList := 6 < months
    let staffPass := staffChannel needs true true && !barredM true true false
    ((lateList ∧ ¬ thresholdPolicy) ↔ 6 < months ∧ annual < 5) ∧
    ((¬ lateList ∧ staffPass = false) ↔ months ≤ 6 ∧ needs = false) := by
  simp [staffChannel,barredM]

/- Hold the recipient and the method of transfer fixed. A clash in this
   two-rule fragment exists when neither sending nor declining satisfies
   BOTH postulated readings. This is not a priority rule. -/
def possibleAction (mustSend barred : Prop) : Prop :=
  ∃ send : Bool, (mustSend → send = true) ∧ (barred → send = false)

private theorem clash (mustSend barred : Prop) :
    ¬ possibleAction mustSend barred ↔ mustSend ∧ barred := by
  constructor
  · intro h
    constructor
    · apply Classical.byContradiction; intro hn
      exact h ⟨false,fun hx => False.elim (hn hx),fun _ => rfl⟩
    · apply Classical.byContradiction; intro hn
      exact h ⟨true,fun _ => rfl,fun hx => False.elim (hn hx)⟩
  · rintro ⟨hm,hb⟩ ⟨send,yes,no⟩
    exact Bool.noConfusion ((yes hm).symm.trans (no hb))

def oversightCommon (regulatorRequests employeeOrLicenseeOnly forCompliance : Bool) :=
  regulatorRequests = true ∧ employeeOrLicenseeOnly = true ∧ forCompliance = true

--@ 21135 21149 16156 | 监督机关请求时，在两处均要求移交的交集，二选一无解须同时认定该移交属于传播且带其他目的。限定规章外的请求不能仅凭规章沉默否定172(f) | 固定合法172M原取得人、特定同一传递、监管人员、无其他条款及优先规则，只找文义相遇条件，不判现实违法
theorem oversightClash (request staffRecords compliance disseminates other : Bool) :
    let common := oversightCommon request staffRecords compliance
    let purpose := barredM true disseminates other = true
    (¬ possibleAction common purpose ↔
      request = true ∧ staffRecords = true ∧ compliance = true ∧
      disseminates = true ∧ other = true) ∧
    ((request = true ∧ ¬ common) ↔
       request = true ∧ (staffRecords = false ∨ compliance = false)) := by
  simp only [clash,oversightCommon,barredM,Bool.and_eq_true]
  grind

def applicantCopy (beforeQuestions adverseBased samePreviouslySupplied : Bool) : Prop :=
  beforeQuestions = true ∨ (adverseBased = true ∧ samePreviouslySupplied = false)

--@ 21134 21135 21149 | 求职者交付路径，面询前交付或不利决定尚未给同一副本的义务，与172M目的限制发生二选一无解的精确附加条件 | 固定172M资料及雇佣情境，副本是否构成传播、目的性质及解释优先均待判。仅问成文法副本义务
theorem applicantClash (beforeQuestions adverseBased earlierSame dissemination other : Bool) :
    let copy := applicantCopy beforeQuestions adverseBased earlierSame
    let barred := barredM true dissemination other = true
    (¬ possibleAction copy barred ↔
      dissemination = true ∧ other = true ∧
       (beforeQuestions = true ∨ (adverseBased = true ∧ earlierSame = false))) ∧
    (earlierSame = true → beforeQuestions = false → possibleAction copy barred) := by
  dsimp only [applicantCopy,barredM]
  rw [clash]
  constructor
  · simp only [Bool.and_eq_true]
    grind
  · intro h1 h2
    exact ⟨false,by simp [h1,h2],fun _ => rfl⟩

--@ 21134 21135 21149 16156 16160 | 依172M完成核取并在面询前给同一副本，不能由此推断不利决定前的来源、争议机会与更正途径三项手续齐备 | 固定iCORI普通雇主、记录为决定依据、先前副本已给且移交可行。只测三项并保留2.20其余要求
theorem adverseSteps (identified opportunity correctionInstructions : Bool) :
    let duplicate := applicantCopy false true true
    let omitted := identified = false ∨ opportunity = false ∨ correctionInstructions = false
    let trio := identified && opportunity && correctionInstructions
    ¬ duplicate ∧ ((¬ duplicate ∧ trio = false) ↔ omitted) := by
  cases identified <;> cases opportunity <;> cases correctionInstructions <;>
    simp [applicantCopy]


/- A second loss of joint information. Hold the common 16.01 procedure
   and all eligibility facts constant and change the dollar amount only.
   A unit is ONE full authorization for a single eligible hire, one per
   distinct employer in this model, no carry-in, no renewals and no
   actual tax liability calculation. The 2024 change was retroactive to
   the tax-year boundary. No old-rate issuance practice is inferred. -/
inductive CreditRoute where
  | passThrough | corporation
deriving DecidableEq

def routeOf (taxedAsBusinessCorporation : Bool) : CreditRoute :=
  if taxedAsBusinessCorporation then .corporation else .passThrough

def procedureIncludes (route : CreditRoute) :=
  decide (route = .passThrough ∨ route = .corporation)

def certificateFiling (route : CreditRoute) (receipt numberOnReturn : Bool) :=
  procedureIncludes route && receipt && numberOnReturn

--@ 5413 5415 5416 23312 23602 | 同一认证和填证号程序涵盖两种互斥税路。若只对公司路检查，漏拦恰在穿透路缺认证或缺证号 | 16.01只用首句，16.03不推合格必发证。固定其他条件满足且初次申领，应纳63章税的商业公司与非此类的合伙企业
theorem bothFilingLanes (taxed certified numberOnReturn : Bool) :
    let route := routeOf taxed
    let required := certificateFiling route certified numberOnReturn
    let onlyCorp := if route = .corporation then certified && numberOnReturn else true
    (required ≠ onlyCorp ↔
     taxed = false ∧ (certified = false ∨ numberOnReturn = false)) ∧
    (required = true → onlyCorp = true) := by
  cases taxed <;> cases certified <;> cases numberOnReturn <;> decide

def sharedLimit (dollars pass corp : Nat) : Prop :=
  dollars * pass + dollars * corp ≤ 1000000

def separateLimits (dollars pass corp : Nat) : Prop :=
  dollars * pass ≤ 1000000 ∧ dollars * corp ≤ 1000000

--@ 5413 5415 23312 23602 | 两路共用同一认证程序，错分为两个百万上限的假阳性恰在两路各不超400而合数超400；共用后单路上限冗余 | 每份2500美元完整授权，日历税年2024，汇总全体申请。未混入16.02，也不把证书张数等同受雇人数
theorem separateBudgets (pass corp : Nat) :
    (sharedLimit 2500 pass corp → separateLimits 2500 pass corp) ∧
    ((separateLimits 2500 pass corp ∧ ¬ sharedLimit 2500 pass corp) ↔
     pass ≤ 400 ∧ corp ≤ 400 ∧ 400 < pass + corp) := by
  unfold sharedLimit separateLimits
  omega

--@ 5413 5415 23312 23602 | 固定同一滚动程序和百万共用额度，将每份2000改为2500，整份授权的可纳入组合恰少合计401至500 | St.2017 c.47 §§33、35及St.2024 c.178 §§25、27、153，只置换金额。未认定发证实践实际先按旧额办理
theorem rateRevision (pass corp : Nat) :
    (sharedLimit 2500 pass corp → sharedLimit 2000 pass corp) ∧
    ((sharedLimit 2000 pass corp ∧ ¬ sharedLimit 2500 pass corp) ↔
      401 ≤ pass + corp ∧ pass + corp ≤ 500) := by
  unfold sharedLimit
  omega

def nextFull (dollars prior : Nat) := dollars * (prior + 1) ≤ 1000000

--@ 5413 5415 23312 23602 | 固定同一已排序申请队列，第1至400个整额单位仍可获额，401至500改变，500之后两模型皆无额 | 单一合格队列、每申请一份且预算足即发；以先于本人的申请数为秩。此结论不同于变换排序下的可能结果
theorem fixedRanking (earlier : Nat) :
    (nextFull 2500 earlier ↔ earlier < 400) ∧
    (nextFull 2000 earlier ↔ earlier < 500) ∧
    ((nextFull 2000 earlier ∧ ¬ nextFull 2500 earlier) ↔
      400 ≤ earlier ∧ earlier < 500) := by
  unfold nextFull
  omega

/- The observed applicants consist of an arbitrary named yes block and
   a disjoint named no block. Any order of the fixed eligible queue is
   allowed. Realize the pattern by scheduling, in this order,
   yes | chosen outsiders | no | remaining outsiders.
   Every admissible full-budget order also decomposes into these four
   cardinalities. Identity within a block has no effect on this model. -/
def schedule (price yesCount noCount outside : Nat) : Prop :=
  ∃ ahead behind : Nat,
    ahead + behind = outside ∧
    price * (yesCount + ahead) = 1000000 ∧
    (yesCount + ahead) + (noCount + behind) = yesCount + noCount + outside

--@ 5413 5415 23312 23602 | 允许任意排序，指定一组人获额、另一组未获额的精确条件是获额组不超容量且加未观察者足以填满容量 | 同一足额排队模型，只问用满预算的顺序，分成四个互斥块。无同序号、部分额度、先后优先或机会概率假设
theorem queueCharacterization (yesCount noCount outside : Nat) :
    (schedule 2000 yesCount noCount outside ↔
     yesCount ≤ 500 ∧ 500 ≤ yesCount + outside) ∧
    (schedule 2500 yesCount noCount outside ↔
     yesCount ≤ 400 ∧ 400 ≤ yesCount + outside) := by
  constructor
  · constructor
    · rintro ⟨a,b,h1,h2,_⟩
      omega
    · intro h
      exact ⟨500 - yesCount, outside - (500 - yesCount), by omega, by omega, by omega⟩
  · constructor
    · rintro ⟨a,b,h1,h2,_⟩
      omega
    · intro h
      exact ⟨400 - yesCount, outside - (400 - yesCount), by omega, by omega, by omega⟩

--@ 5413 5415 23312 23602 | 至少500个未观察申请时，任意不超过400名观察者的获额与落空组合在两种金额下完全相同；401人首次出现差异且只差全部获额 | 只观察当年全额授权与否。固定合格名单，遍历排列，不断言单份金额、概率或固定队列结果相同
theorem observationBoundary (yesCount noCount outside : Nat)
    (spare : 500 ≤ outside) (bounded : yesCount + noCount ≤ 401) :
    let old := schedule 2000 yesCount noCount outside
    let revised := schedule 2500 yesCount noCount outside
    (yesCount + noCount ≤ 400 → old ∧ revised) ∧
    ((old ∧ ¬ revised) ↔ yesCount = 401 ∧ noCount = 0) ∧
    (revised → old) := by
  obtain ⟨h1,h2⟩ := queueCharacterization yesCount noCount outside
  dsimp only
  rw [h1,h2]
  omega

--@ 5413 5415 23312 23602 | 对同一足额名单且未观察者不足500时，修订也可能新增集体落空组合。旧有新无及新有旧无的完整双向差集 | 总需求至少500份，全部合格且不跨年度。充分的未观察者条件不可省略，绝不从金额高直接推可行组合只缩不增
theorem sparseOutside (yesCount noCount outside : Nat)
    (full : 500 ≤ yesCount + noCount + outside) :
    let old := schedule 2000 yesCount noCount outside
    let revised := schedule 2500 yesCount noCount outside
    ((old ∧ ¬ revised) ↔
      400 < yesCount ∧ yesCount ≤ 500 ∧ 500 ≤ yesCount + outside) ∧
    ((revised ∧ ¬ old) ↔
      yesCount ≤ 400 ∧ 400 ≤ yesCount + outside ∧ yesCount + outside < 500) ∧
    (revised ∧ ¬ old → 0 < noCount) := by
  obtain ⟨h1,h2⟩ := queueCharacterization yesCount noCount outside
  dsimp only
  rw [h1,h2]
  omega

--@ 5413 5415 23312 23602 | 901份固定合格申请任抽不超400份，联合选项不变。401份同获在旧额可行、新额不可行。反向核对500份名单中单人落空从不可能变可能 | 只作合格队列的构造性见证，金额适用以2024税年为比较点，无真实申请数据、资格认定或获发概率结论
theorem concreteQueue (yesCount noCount : Nat) (small : yesCount + noCount ≤ 400) :
    let unobserved := 901 - (yesCount + noCount)
    (schedule 2000 yesCount noCount unobserved ∧
     schedule 2500 yesCount noCount unobserved) ∧
    (schedule 2000 401 0 500 ∧ ¬ schedule 2500 401 0 500) ∧
    (¬ schedule 2000 0 1 499 ∧ schedule 2500 0 1 499) := by
  dsimp only
  refine ⟨(observationBoundary yesCount noCount _ (by omega) (by omega)).1 small, ?_, ?_⟩
  · exact (observationBoundary 401 0 500 (by decide) (by decide)).2.1.mpr ⟨rfl,rfl⟩
  · obtain ⟨ho,hn⟩ := queueCharacterization 0 1 499
    rw [ho,hn]
    decide


def sameChoices (observed outside : Nat) :=
  ∀ yesCount noCount : Nat, yesCount + noCount = observed →
    (schedule 2000 yesCount noCount outside ↔ schedule 2500 yesCount noCount outside)

--@ 5413 5415 23312 23602 | 全部获额与落空模式不变，当且仅当观察不超400且未观察不少于500；不满足时分别构造丢失的获额模式和新增的落空模式 | 总量至少500的共同滚动程序，所有单位同额，比较两种单价可实现的二值联合结果，非金额
theorem exactProjection (observed outside : Nat) (full : 500 ≤ observed + outside) :
    sameChoices observed outside ↔ observed ≤ 400 ∧ 500 ≤ outside := by
  constructor
  · intro same
    let top := min observed 500
    obtain ⟨a,b⟩ := queueCharacterization top (observed-top) outside
    have high := same top (observed-top) (by omega)
    rw [a,b] at high
    let low := 400 - outside
    obtain ⟨c,e⟩ := queueCharacterization low (observed-low) outside
    have bottom := same low (observed-low) (by omega)
    rw [c,e] at bottom
    omega
  · rintro ⟨h1,h2⟩ yes no hab
    obtain ⟨a,b⟩ := queueCharacterization yes no outside
    rw [a,b]
    omega

--@ 5413 5415 23312 23602 | 在总申请数至少500时，修订的最小可见观察组规模恰为401与总数减499二者较小值；仅看单人结果在501人起必漏 | 对任意同一份合格名单，比较全额获证与否，所有排列可选。首个变化指模式集合，不是首个被拒的人
theorem firstDetectable (total groupSize : Nat) (saturated : 500 ≤ total)
    (subset : groupSize ≤ total) :
    (sameChoices groupSize (total - groupSize) ↔
      groupSize < min 401 (total - 499)) ∧
    (sameChoices 1 (total - 1) ↔ 501 ≤ total) ∧
    ¬ sameChoices (min 401 (total-499)) (total - min 401 (total-499)) := by
  rw [exactProjection _ _ (by omega), exactProjection _ _ (by omega),
      exactProjection _ _ (by omega)]
  omega

--@ 5413 5415 23312 23602 | 观察两类税路中的两组雇主，另有至少500申请时，各组内部的全部模式分别保持但合并后变化，恰在各不超400而合计超400 | 两组以外可来自任一路，每个单位只归一路；各组单查时另一组也属于未观察者。没有实际分组或政策实施数据
theorem groupsHideLoss (pass corp rest : Nat) (competition : 500 ≤ rest) :
    (sameChoices pass (corp+rest) ∧ sameChoices corp (pass+rest) ∧
      ¬ sameChoices (pass+corp) rest ↔
     pass ≤ 400 ∧ corp ≤ 400 ∧ 400 < pass + corp) := by
  rw [exactProjection _ _ (by omega), exactProjection _ _ (by omega),
      exactProjection _ _ (by omega)]
  omega

--@ 23602 | 同一应缴最低消费税的公司在两种金额下均获一份全额授权，若可抵空间不超2000，本期实际抵用上限不变，否则严格上升且最多增500 | 假定其他税额调整不变且全额抵至最低额，限38GG(c)本期使用，不将结转、退款或公司最低税视为认证总额
theorem minimumExcise (before floor : Nat) (minimum : floor ≤ before) :
    let usedOld := min 2000 (before - floor)
    let usedNew := min 2500 (before - floor)
    (usedNew = usedOld ↔ before ≤ floor + 2000) ∧
    (usedOld < usedNew ↔ floor + 2000 < before) ∧
    (usedNew - usedOld ≤ 500) ∧
    (usedNew - usedOld = 500 ↔ floor + 2500 ≤ before) ∧
    floor ≤ before - usedNew := by
  omega


/- End-to-end fragment, intentionally short of an entire-section
   certification. Keep a record's statutory provenance separate from
   whether a particular acquisition was timely and complete. -/
def mustObtain (licensed decides interacts accepting possibleDirect objectInScope : Bool) :=
  employerGate licensed decides interacts ∧ accepting = true ∧
    possibleDirect = true ∧ objectInScope = true

def meetsTwoSentences (trigger : Prop) (required received : Nat → Bool)
    (fromDepartment suitable : Bool) (answer acceptance : Nat)
    (underM dissemination otherPurpose : Bool) :=
  (trigger → priorReceipt required received fromDepartment suitable answer acceptance) ∧
    barredM underM dissemination otherPurpose = false

--@ 21122 21149 34094 34101 | 两句合读的局部失败分解。雇前触发后缺部门答复、目的不符、未先收齐任一项，或另有受限信息的其他目的传播 | 普通雇佣，167人定义、122持证与121客体分类外给并分别核查，仅问一对事件。传播所用信息来源独立给定，不凭未触发或未按时核查推出解除限制
theorem twoSentences (licensed decides interacts accepting possible inScope
    department suitability obtainedM action other : Bool)
    (answer acceptance : Nat) (required received : Nat → Bool) :
    let trigger := mustObtain licensed decides interacts accepting possible inScope
    (¬ meetsTwoSentences trigger required received department suitability answer acceptance
        obtainedM action other ↔
       (licensed = true ∧ (decides = true ∨ interacts = true) ∧ accepting = true ∧
        possible = true ∧ inScope = true ∧
        (department = false ∨ suitability = false ∨ acceptance ≤ answer ∨
         ∃ i, required i = true ∧ received i = false)) ∨
       (obtainedM = true ∧ action = true ∧ other = true)) := by
  have file : ¬ completeFile required received ↔ ∃ i, required i = true ∧ received i = false := by
    simp [completeFile]
  dsimp only [mustObtain,employerGate,meetsTwoSentences,priorReceipt,barredM]
  simp only [Bool.and_eq_false_iff]
  grind

--@ 21122 21149 | 错误地把第二句限制也绑定于当前的录用事件，恰在当前未触发但已依本条取得的信息拟作其他用途传播时漏拦 | 例为先前已核取并留存的资料，当前无新雇。资料仍依法保有与传播属性明确为前提，未假定所有后手亦受同一限制
theorem laterUse (hiringNow priorUnderM action other : Bool)
    (required received : Nat → Bool) (full : completeFile required received) :
    let current := mustObtain true true false hiringNow true true
    let combined := meetsTwoSentences current required received true true 0 1 priorUnderM action other
    ((current → combined) ∧ ¬ combined ↔
       hiringNow = false ∧ priorUnderM = true ∧ action = true ∧ other = true) := by
  simp only [mustObtain,employerGate,meetsTwoSentences,priorReceipt,barredM,full,Bool.and_eq_false_iff]
  grind

--@ 21149 16118 16144 16151 | 先注册、取得签字确认、验明身份和签日后方提交。申请早于接受仍可能缺一准备或答复过晚，合取顺序的精确失败域 | 一次直接iCORI首次查询，不含后续核验豁免和代理。登记、表格、核验、签日均指各节点已实质完成，部门内容已另审
theorem directRequest (account signed identified certified submit reply accept : Nat)
    (chronology : submit ≤ reply) :
    let ready := max (max account signed) (max identified certified)
    let process := ready < submit ∧ reply < accept
    (process → submit < accept) ∧
    ((submit < accept ∧ ¬ process) ↔ submit < accept ∧
      (submit ≤ account ∨ submit ≤ signed ∨ submit ≤ identified ∨
       submit ≤ certified ∨ accept ≤ reply)) := by
  omega

--@ 21149 16118 16162 16163 | 委托渠道不能替代因审计不配合而已被撤销的访问，也不能用确认表代替单独书面授权。仅验确认表的误放精确条件 | 委托可适用为条件，雇前核查义务成立、登记指定、单独通知及身份核实已满足。未判172M当然允许委托或撤销自动发生
theorem delegationBarrier (signed separateConsent revokedForAudit : Bool) :
    let route := signed && separateConsent && !revokedForAudit
    ((signed ≠ route) ↔ signed = true ∧ (separateConsent = false ∨ revokedForAudit = true)) ∧
    (revokedForAudit = true → route = false) := by
  cases signed <;> cases separateConsent <;> cases revokedForAudit <;> decide

--@ 16118 16125 21149 | 假定10.05(1)单独被判无效，无雇员申报与法定首雇检查仍可重合。把整章关闭会漏规章申报，法条触发对规章失效保持不变 | 只比较独立失效对象，不称已有无效裁判，排同一判决另及申报或成文法。第一人拟接受前无员工
theorem severedAttestation (licensed mayDirect invalidScreen invalidAttestation : Bool) :
    let remaining := licensed && !invalidAttestation
    let global := licensed && !(invalidScreen || invalidAttestation)
    let statutory := mustObtain licensed true false true mayDirect true
    ((remaining ≠ global) ↔
      licensed = true ∧ invalidScreen = true ∧ invalidAttestation = false) ∧
    ((statutory ∧ remaining = true ∧ global = false) ↔
      licensed = true ∧ mayDirect = true ∧ invalidScreen = true ∧ invalidAttestation = false) := by
  unfold mustObtain employerGate
  grind

--@ 16159 21135 21149 | 允许的外部传播有获批备忘录路径，但若172(f)的一年日志另行适用，单凭备忘录恰在未留足一年时只过规章路径 | 已依法通过172M目的和传递通道，比较另行保留法定日志的模型。规章七年限实际建立的二次传播日志条目，未认定法定要求可被规章免除
theorem logAndMemorandum (approvedMOU logged : Bool) (years : Nat) :
    let one := logged = true ∧ 1 ≤ years
    let reg := (approvedMOU = true ∨ logged = true) ∧ (logged = true → 7 ≤ years)
    ((reg ∧ ¬ one) ↔ approvedMOU = true ∧ logged = false) ∧
    ((reg ∧ one) ↔ logged = true ∧ 7 ≤ years) ∧
    ((one ∧ ¬ reg) ↔ logged = true ∧ 1 ≤ years ∧ years < 7) := by
  grind


/- Source is a relation argument, not a record attribute. Bynes, 411
   Mass. at 266–69, addressed the § 4(9) request issue, not § 172M.
   Compare only a department check with asking the candidate personally
   about a protected disposition. No inference on hiring from the record. -/
def sourceSensitive (mustCheck barPersonal askAgency askPerson : Bool) : Bool :=
  (!mustCheck || askAgency) && (!barPersonal || !askPerson)
def allSourcesBarred (mustCheck barPersonal askAgency askPerson : Bool) :=
  (!mustCheck || askAgency) && (!barPersonal || !(askAgency || askPerson))

--@ 21122 21149 35595 35600 | 受4(9)(i)保护的非定罪处分，六人以上普通私营持证雇主在172M触发下只向部门核取、不向本人索取，是两位动作唯一合规组合 | 按Bynes限请求来源，申请人未主动披露。部门核取含及时收齐及手续，求职者询问限索取受保护详情，不含签授权。未裁录用结果
theorem twoChannels (staff : Nat) (trigger dept personal : Bool) :
    let protectedApplicant := decide (6 ≤ staff)
    let complies := sourceSensitive trigger protectedApplicant dept personal
    (complies = true ↔ (trigger = false ∨ dept = true) ∧ (staff < 6 ∨ personal = false)) ∧
    (6 ≤ staff → trigger = true → (complies = true ↔ dept = true ∧ personal = false)) := by
  simp [sourceSensitive]
  grind

--@ 21122 21149 35595 35600 | 将禁止向本人索取扩成禁止向任何来源核取，出现无可行请求组合恰在持证核查、六人门槛和保护事项同时成立。保留来源后始终有见证 | 与Bynes被否定读法作对照。普通私企、其余条件和合法部门渠道给定，无172O指纹等特殊路径。只比较请求范围，未先用优先级消解
theorem manufacturedClash (staff : Nat) (trigger protectedItem : Bool) :
    let prohibited := decide (6 ≤ staff) && protectedItem
    sourceSensitive trigger prohibited true false = true ∧
    ((¬ ∃ dept personal, allSourcesBarred trigger prohibited dept personal = true) ↔
      trigger = true ∧ 6 ≤ staff ∧ protectedItem = true) := by
  dsimp only
  simp [sourceSensitive,allSourcesBarred,Bool.exists_bool]

--@ 21149 35600 | 只保留是否请求的单一布尔值，任何分类函数均无法还原两通道模型，除非本次既无部门核验义务又无向本人询问限制 | 固定适用人和信息后比较四个请求组合，仅问能否通过这对检查。判例未涉及抽象分类算法
theorem noUnlabelledChecker (mustCheck bar : Bool) :
    (∃ rule : Bool → Bool, ∀ dept personal,
      rule (dept || personal) = sourceSensitive mustCheck bar dept personal) ↔
    mustCheck = false ∧ bar = false := by
  constructor
  · rintro ⟨rule,h⟩
    have good := h true false
    have bad := h false true
    simp [sourceSensitive] at good bad
    grind
  · rintro ⟨hm,hb⟩
    exact ⟨fun _ => true,by simp [sourceSensitive,hm,hb]⟩

--@ 21149 35600 | 只因负核查义务便在初次书面申请增加定罪问题，误放恰在该义务成立、问题不受第9款另禁且两项法定例外都不成立 | 六人以上普通持证雇主。例外分别为职位定罪强制或推定失格、雇主或关联方受定罪禁雇约束。第9款禁项始终保留
theorem checkNotDisqualification (check positionDisqualification noEmploymentRule protectedByNine : Bool) :
    let statutory := (positionDisqualification || noEmploymentRule) && !protectedByNine
    let extended := (positionDisqualification || noEmploymentRule || check) && !protectedByNine
    (statutory ≠ extended ↔ check = true ∧ positionDisqualification = false ∧
      noEmploymentRule = false ∧ protectedByNine = false) ∧
    (protectedByNine = true → statutory = false ∧ extended = false) := by
  cases check <;> cases positionDisqualification <;> cases noEmploymentRule <;>
    cases protectedByNine <;> decide

--@ 21149 21135 | 雇前及时取得不能推出九十日责任条款期限内作决定；九十日内决定的日期也未必晚于取得日。精确刻出前后两类错差 | 固定接纳时点即受雇决定，部门答复及身份核验程序完备。按自然日差0至90且同日不分先后，第二方向仅指同日粗化，未判免责
theorem dayPrecision (answer decideDay : Nat) :
    let precedingDay := answer < decideDay
    let ninety := answer ≤ decideDay ∧ decideDay ≤ answer + 90
    ((precedingDay ∧ ¬ ninety) ↔ answer + 90 < decideDay) ∧
    ((ninety ∧ ¬ precedingDay) ↔ answer = decideDay) := by
  omega

--@ 21135 | 部门记录有错而未录用时，只核九十日和身份程序会遗漏即使资料准确仍可能担责的条件，不能把雇前查验当作歧视免责 | 固定要求且收到部门错误记录并据此拒聘，按错误信息抗辩的反事实要件作为外部输入，不裁151B责任或损害
theorem discriminationCondition (elapsed : Nat) (verified noLiabilityIfAccurate : Bool) :
    let process := elapsed ≤ 90 ∧ verified = true
    let guard := process ∧ noLiabilityIfAccurate = true
    ((process ∧ ¬ guard) ↔ elapsed ≤ 90 ∧ verified = true ∧ noLiabilityIfAccurate = false) ∧
    (guard → process) := by
  grind


--@ 5413 5415 5416 23312 23602 | 同一申报实体和同一雇佣事项，在有63章消费税义务的商业公司与受62章调整的合伙企业两类内，两路不能同时授权；身份只决定路径，未当然获额 | 两类税务身份在该税年固定，其他条件给定。无税务身份变更、另一雇主或第二年新证，不对同一退伍者在不同单位作绝对排除
theorem disjointApplicants (isCorporation taxedUnder63 fullEligibility available : Bool)
    (classes : isCorporation = taxedUnder63) :
    let procedurallyEligible := fullEligibility && available &&
      procedureIncludes (routeOf taxedUnder63)
    let pass := !taxedUnder63 && procedurallyEligible
    let corp := isCorporation && procedurallyEligible
    (pass && corp) = false ∧
    ((pass || corp) = true ↔ fullEligibility = true ∧ available = true) := by
  subst isCorporation
  cases taxedUnder63 <;> cases fullEligibility <;> cases available <;> decide

--@ 5413 5415 5416 23312 23602 | 按同一发证日历年跨两税路汇总，本年续聘新证同样占额；若把上年余额的本期抵税再算作新授权，误挡下一份的精确条件 | 从1月1日开始的单一签发年度，每份2500，续聘为获批的第二次，余额按美元。未认定证书、税务申报及就业起点总在同年
theorem authorizationYear (firstPass firstCorp renewPass renewCorp priorBalance : Nat) :
    let units := firstPass + firstCorp + renewPass + renewCorp
    let counted := 2500 * (firstPass + renewPass) + 2500 * (firstCorp + renewCorp)
    let mistaken := counted + priorBalance + 2500 ≤ 1000000
    (counted = 2500 * units) ∧
    ((nextFull 2500 units ∧ ¬ mistaken) ↔
      units < 400 ∧ 1000000 - 2500 * (units+1) < priorBalance) ∧
    ((nextFull 2500 (firstPass+firstCorp) ∧ ¬ nextFull 2500 units) ↔
      firstPass+firstCorp < 400 ∧ 400 ≤ units) := by
  dsimp only [nextFull]
  omega

end MA.Rights72

#print axioms MA.Rights72.targetedRepair
#print axioms MA.Rights72.preserveOrigins
#print axioms MA.Rights72.positionalLoss
#print axioms MA.Rights72.equalMarginalsLostPair
#print axioms MA.Rights72.coupledEdit
#print axioms MA.Rights72.staleEdgeAsDuty
#print axioms MA.Rights72.feeIdentity
#print axioms MA.Rights72.credentialsNotIssuance
#print axioms MA.Rights72.objectExclusions
#print axioms MA.Rights72.firstHire
#print axioms MA.Rights72.reportWithoutResult
#print axioms MA.Rights72.allAvailableSlice
#print axioms MA.Rights72.nonconvictionFilters
#print axioms MA.Rights72.adultTreatment
#print axioms MA.Rights72.authorityNotLicensee
#print axioms MA.Rights72.missingMatter
#print axioms MA.Rights72.timelyResponse
#print axioms MA.Rights72.wrongSource
#print axioms MA.Rights72.purposesDistinct
#print axioms MA.Rights72.mixedPurposes
#print axioms MA.Rights72.intermediaryRule
#print axioms MA.Rights72.internalTransfer
#print axioms MA.Rights72.rosterNotNeed
#print axioms MA.Rights72.oversightClash
#print axioms MA.Rights72.applicantClash
#print axioms MA.Rights72.adverseSteps
#print axioms MA.Rights72.bothFilingLanes
#print axioms MA.Rights72.separateBudgets
#print axioms MA.Rights72.rateRevision
#print axioms MA.Rights72.fixedRanking
#print axioms MA.Rights72.queueCharacterization
#print axioms MA.Rights72.observationBoundary
#print axioms MA.Rights72.sparseOutside
#print axioms MA.Rights72.concreteQueue
#print axioms MA.Rights72.exactProjection
#print axioms MA.Rights72.firstDetectable
#print axioms MA.Rights72.groupsHideLoss
#print axioms MA.Rights72.minimumExcise
#print axioms MA.Rights72.twoSentences
#print axioms MA.Rights72.laterUse
#print axioms MA.Rights72.directRequest
#print axioms MA.Rights72.delegationBarrier
#print axioms MA.Rights72.severedAttestation
#print axioms MA.Rights72.logAndMemorandum
#print axioms MA.Rights72.twoChannels
#print axioms MA.Rights72.manufacturedClash
#print axioms MA.Rights72.noUnlabelledChecker
#print axioms MA.Rights72.checkNotDisqualification
#print axioms MA.Rights72.dayPrecision
#print axioms MA.Rights72.discriminationCondition
#print axioms MA.Rights72.disjointApplicants
#print axioms MA.Rights72.authorizationYear
