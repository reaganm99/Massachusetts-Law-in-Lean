import Std
namespace MA.Gas37

-- M.G.L. c.164 §§1,103,104,109,112. Date zero is January 1, 1981.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section103
-- 220 CMR 36.01-03 p.1-2, 36.04-07 p.2, 36.08(6)-(7) p.6-7 (December 11, 2020).
-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
-- The gas inspection in §109 and the inspection of a gas meter are different duties.
structure Purchaser where
  corporation : Bool
  formedMakeSellMA : Bool
  formedDistributeSellMA : Bool
  laterElectricAuthority : Bool

def gasCompany (p : Purchaser) :=
  p.corporation && (p.formedMakeSellMA || p.formedDistributeSellMA)

inductive Method | attributes | variables | other
  deriving DecidableEq
def methodOK (plan : Method) (chosenByDepartment : Bool) :=
  match plan with
  | .attributes | .variables => true
  | .other => chosenByDepartment

def properUse (illuminating supplied : Bool) := illuminating && supplied

def maySample (scope gasBuyer : Bool) (acquired : Int) (plan : Method) (adopted : Bool) :=
  scope ∧ gasBuyer ∧ acquired > 0 ∧ methodOK plan adopted
def newMeterRule (new residential smallCommercial : Bool) (capacity : Nat) :=
  new ∧ (residential ∨ smallCommercial) ∧ capacity ≤ 425

--@ 37276 37284 | 依第1条通常定义，原为州内配售气目的设立的公司后来获电力授权，不丧失第103条取得人资格；若一概剔除兼营者，错误恰发生于日界之后且后获授权 | 特定供照明气用途及供应对象已核，取得行为同日，按属性方案。不推定计量器获准交付
theorem dualAuthority (later : Bool) (day : Int) :
    let p : Purchaser := ⟨true,false,true,later⟩
    (maySample true (gasCompany p) day .attributes false ∧
     ¬maySample true (gasCompany p && !p.laterElectricAuthority) day .attributes false) ↔
    day > 0 ∧ later := by
  cases later <;> simp [maySample,gasCompany,methodOK]

--@ 37284 | 是否可由主管抽检取决于购入或取得日而非受检日。换用受检日会误开入口，恰在取得不晚于1981年元旦且受检日在该日之后的情形 | 共同事实已满足，两个日期按相对元旦天数表达；受检日在元旦后，未判购入与取得日不一的优先级
theorem laterInspection (acquired inspected : Int) :
    (maySample true true inspected .variables false ∧
     ¬maySample true true acquired .variables false) ↔ acquired ≤ 0 ∧ inspected > 0 := by
  simp [maySample,methodOK]; omega

--@ 37284 | 采购日等于元旦、法定用途不符或替代方案未经主管确定，任一都可截断抽检；列举的两种方法不是封闭名单 | 法律许可仅指选择样本路径，不强制抽检，也不表示任何变量方案满足具体规章
theorem openMethods :
    ¬maySample true true 0 .attributes true ∧
    ¬maySample (properUse false true) true 1 .attributes true ∧
    ¬maySample true true 1 .other false ∧ maySample true true 1 .other true := by
  unfold maySample methodOK properUse; decide

--@ 37284 | 36.01列明的新表群体与第103条抽样许可不可互代。满足主体日期的426立方英尺每小时住宅表在前者之外，425但元旦取得则时间条件未过 | 仅独立投影到两条范围，不声称2020文本在1981年有效，符合一般授权不排除其他规章限制
theorem distinctDomains :
    (maySample true true 1 .attributes false ∧ ¬newMeterRule true true false 426) ∧
    (newMeterRule true true false 425 ∧ ¬maySample true true 0 .attributes false) := by
  unfold maySample methodOK newMeterRule; decide

inductive FeeClass | first | second | third deriving DecidableEq
def feeClass (cfh : Nat) :=
  if cfh ≤ 950 then FeeClass.first else if cfh ≤ 3400 then FeeClass.second else FeeClass.third

--@ 37285 | 把第一收费容量档当作36.01新住宅表容量范围，恰在426至950立方英尺每小时多计，第二档止于3400 | 整单位容量，仅比较门槛，不假定实际收取费用、金额或按批收费
theorem capacity (cfh : Nat) :
    ((feeClass cfh = .first ∧ ¬newMeterRule true true false cfh) ↔
      426 ≤ cfh ∧ cfh ≤ 950) ∧
    (feeClass cfh = .second ↔ 951 ≤ cfh ∧ cfh ≤ 3400) := by
  unfold feeClass newMeterRule
  by_cases x : cfh ≤ 950 <;> by_cases y : cfh ≤ 3400 <;> simp [x,y] <;> omega

def gasFloor (customers inspections : Nat) := customers > 50 → 2 ≤ inspections

--@ 37284 37291 | 即使主管可改按表计样本检验，供气超过50用户的年度气质检查仍至少两次。将表计抽检次数误计入会漏判 | 第103条明引第109条，普通覆盖公司，未加主管另定更高频次，检查对象不同
theorem disjointInspections (customers gasChecks sampleChecks : Nat) :
    (gasFloor customers (gasChecks+sampleChecks) ∧ ¬gasFloor customers gasChecks) ↔
    customers > 50 ∧ gasChecks < 2 ∧ 2 ≤ gasChecks+sampleChecks := by
  unfold gasFloor; omega

def proverDuty (gas maker seller directed : Bool) (capital : Nat) :=
  maker ∨ seller ∨ (gas ∧ (100000 ≤ capital ∨ directed))

--@ 37295 | 制造商或销售商不能援引小额资本且未获命令而免设校表设备。非制造销售的燃气公司才在实缴不足十万美元且未受命令时不触发该文 | 按资本与命令修饰燃气公司而不修饰另列制造销售者的文字读法，限义务触发
theorem equipment (maker vendor required : Bool) (capital : Nat) :
    ¬proverDuty true maker vendor required capital ↔
    ¬maker ∧ ¬vendor ∧ capital < 100000 ∧ ¬required := by
  simp [proverDuty]

-- Signed differences in hundredths of a percentage point of proof from 100%.
-- A negative rule is not a biconditional. No equivalence of measurements at different times is presumed.
def withinBand (limit d : Int) := -limit ≤ d ∧ d ≤ limit
def excluded (d : Int) := d < -200 ∨ 200 < d
def lawfulFinding (d : Int) (correct : Bool) := excluded d → ¬correct

--@ 37284 | 仅用第103条超过2%即不正确的单向限定，正确与不正确两种结论均不被该句排除的区间恰为正负2%闭区间 | 纯逻辑约束，不赋予任意认定权。偏差单位万分之一，其他证据和适用规范另核
theorem oneWay (d : Int) :
    (lawfulFinding d true ∧ lawfulFinding d false) ↔ withinBand 200 d := by
  unfold lawfulFinding excluded withinBand; simp

def preserves (source target drift : Int) :=
  ∀ x y : Int, withinBand source x → withinBand drift (y-x) → withinBand target y

--@ 37284 | 把两次实测区分后，前一次达较窄规格能保证后一次不触发第103条排除，当且仅当前限与假设变化上界之和不大于200基点 | 不同时间读数统一偏差尺度，绝对变化上界为假设。未把不排除当作正确结论
theorem driftToStatute (source drift : Int) (hs : 0≤source) (hd : 0≤drift) :
    (∀ x y : Int, withinBand source x → withinBand drift (y-x) → ¬excluded y) ↔
    source+drift ≤ 200 := by
  constructor
  · intro h
    have k := h source (source+drift) (by unfold withinBand; omega) (by unfold withinBand; omega)
    unfold excluded at k; omega
  · unfold withinBand excluded; intro _ _ _ _ _; omega

--@ 37284 | 36.03厂家规格到主管标准保证达标的最大对称变化界为50基点，主管实测到第103条不触发排除至多100，厂家直接比较第103条至多150；三个保证界均最优 | 前两次均有实测，假定同基准及任意方向变化，仅数学传播，非法定宽限；未认定未抽中表经主管测量
theorem sharpStages (drift : Int) (h : 0 ≤ drift) :
    (preserves 50 100 drift ↔ drift ≤ 50) ∧
    ((∀ x y : Int, withinBand 100 x → withinBand drift (y-x) → ¬excluded y) ↔ drift ≤ 100) ∧
    ((∀ x y : Int, withinBand 50 x → withinBand drift (y-x) → ¬excluded y) ↔ drift ≤ 150) := by
  rw [driftToStatute 100 drift (by decide) h,driftToStatute 50 drift (by decide) h]
  refine ⟨?_, by omega, by omega⟩
  constructor
  · intro p
    have b := p 50 (50+drift) (by unfold withinBand; omega) (by unfold withinBand; omega)
    unfold withinBand at b; omega
  · unfold preserves withinBand; intro _ _ _ _ _; omega

--@ 37284 | 厂家达限与主管达限可以发生在不同日期，而再后一日仍可触发法定排除，三次记录并不自相矛盾 | 纯数值反例，三次偏差分别取50、100、201基点，不解释实际变化成因
theorem laterExclusion :
    withinBand 50 50 ∧ withinBand 100 100 ∧ excluded 201 ∧ ¬lawfulFinding 201 true := by
  unfold withinBand lawfulFinding excluded; decide

-- Model Department proof observations separately from latent values of meters not drawn.
-- excludedCount refers only to the §103 negative criterion, not the broader regulatory notion of "defective".
def excludedCount : List Int → Nat
  | [] => 0
  | x::xs => (if x < -200 ∨ 200 < x then 1 else 0) + excludedCount xs

def failedDpu : List Int → Nat
  | [] => 0
  | x::xs => (if x < -100 ∨ 100 < x then 1 else 0) + failedDpu xs

--@ 37284 | 任意有限主管样本，以偏差一项计，法定明确排除台数不超36.03的超差台数，后者不超样本量 | 同一时点同一测量，未把其他缺陷计入超差；主管要求只在范围内的新表适用
theorem nesting (sample : List Int) :
    excludedCount sample ≤ failedDpu sample ∧ failedDpu sample ≤ sample.length := by
  induction sample with
  | nil => simp [excludedCount,failedDpu]
  | cons x xs ih =>
    simp only [excludedCount,failedDpu,List.length_cons]
    split <;> split <;> omega

--@ 37284 | 测量记录按样本与余项分割后，法定超差台数可加，同一被抽中部分不决定余项 | 列表顺序仅表示分组，假定没有重复计量；未抽部分为数学补全，不是法定必须实测的断言
theorem appendCounts (xs ys : List Int) :
    excludedCount (xs++ys) = excludedCount xs + excludedCount ys := by
  induction xs with
  | nil => simp [excludedCount]
  | cons x xs ih => simp [excludedCount, ih, Nat.add_assoc]

--@ 37284 | 对任意未抽件数，每个零至该件数间的法定超差台数都有一致的数值补全 | 限数学信息量，取0和201基点作为两种可能偏差，未断言这些表满足制造或使用条件
theorem completeTail (n k : Nat) (h : k ≤ n) :
    ∃ latent : List Int, latent.length=n ∧ excludedCount latent=k := by
  induction n generalizing k with
  | zero => exact ⟨[],rfl,by simp [excludedCount]; omega⟩
  | succ n ih =>
    cases k with
    | zero =>
      obtain ⟨xs,len,ct⟩ := ih 0 (by omega)
      exact ⟨0::xs, by simp [len], by simp [excludedCount,ct]⟩
    | succ k =>
      obtain ⟨xs,len,ct⟩ := ih k (by omega)
      exact ⟨201::xs, by simp [len], by simp [excludedCount,ct]; omega⟩

--@ 37284 | 已测样本法定超差b台，未抽u台，仅凭已知偏差能约束的全批法定超差台数精确集合是所有b到b加u之间的整数，端点可达 | 不引入制造商记录、物理相关、抽样概率或其他限制，未知量为同一标准下潜在值；不是许可交付区间
theorem allCompletions (seen : List Int) (unknown total : Nat) :
    (∃ tail : List Int, tail.length=unknown ∧ excludedCount (seen++tail)=total) ↔
    excludedCount seen ≤ total ∧ total ≤ excludedCount seen + unknown := by
  constructor
  · rintro ⟨xs,e,c⟩
    rw [appendCounts] at c
    have h := nesting xs;omega
  · rintro ⟨lo,hi⟩
    obtain ⟨xs,e,k⟩ := completeTail unknown (total-excludedCount seen) (by omega)
    exact ⟨xs,e,by rw [appendCounts];omega⟩

--@ 37284 | 即使八台批中抽两台且两台均满足主管精度要求，也不能仅凭这两条记录推出全批无第103条超差。未抽六台可有0至6台法定超差 | 36.08(7)首档，假定抽样已合法、非精度缺陷不存在且仅观察这次实测，未把批次通过等同逐台正确
theorem twoOfEight (seen : List Int) (size : seen.length=2) (pass : failedDpu seen=0) (k : Nat) :
    (∃ xs : List Int, (seen++xs).length=8 ∧ excludedCount (seen++xs)=k) ↔ k≤6 := by
  have h := nesting seen
  have e : excludedCount seen=0 := by omega
  have l : ∀ xs : List Int, (seen++xs).length=8 ↔ xs.length=6 := by
    intro xs; rw [List.length_append]; omega
  simp only [l]
  rw [allCompletions,e]
  simp

-- 220 CMR 36.02(1)-(2) and 36.08(7): 51..90, n=13, 1/2. Only a numeric pass, no mandatory acceptance.
--@ 37284 | 抽样许可下13台样本按36.03精度一项过线仍可含一台法定明确不正确的表，且一台为最大值 | 51至90台批，单次普通抽样，假设只据精度按件且无严重缺陷；第36.04另要求处理个别不合格表
theorem acceptedNotAllCorrect :
    (∀ sample : List Int, sample.length=13 → failedDpu sample ≤ 1 → excludedCount sample ≤ 1) ∧
    (∃ sample : List Int, sample.length=13 ∧ failedDpu sample=1 ∧ excludedCount sample=1) := by
  constructor
  · intro s _ e; exact Nat.le_trans (nesting s).1 e
  · exact ⟨201::List.replicate 12 0, by decide⟩

--@ 37284 | 两批13台样本各无一台触发法定2%排除，仍可在主管按1%精度一项计件时分别落在普通接受线上及拒收线上 | 每批51至90台，普通单次样本，假定只按该要求计数，未当成作出最终决定或虚报实际样本
theorem sameStatutoryCount :
    let a := 101::List.replicate 12 (0 : Int)
    let b := 101::(-101)::List.replicate 11 (0 : Int)
    a.length=13 ∧ b.length=13 ∧ excludedCount a=0 ∧ excludedCount b=0 ∧
    failedDpu a=1 ∧ failedDpu b=2 := by decide

-- Chapter 164 §§114,115,115A and 117. In-use complaint, use conditions, replacement and records.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section114
def retestDuty (inUse customerRequests companyRequests : Bool) :=
  inUse && (customerRequests || companyRequests)

def witnessedTest (consumerWants consumerPresent equipmentSealed : Bool) :=
  equipmentSealed && (!consumerWants || consumerPresent)

--@ 37284 37297 | 可采用样本检验与在用表经消费者请求必须检测可以先后并存；把前者误当免检，仅在有抽检权限且在用请求成立时漏掉法定义务 | 同一表先由燃气公司取得，现已在用，消费者单独请求；区分最初检验与事后请求，不推断实际抽中
theorem noLastingWaiver (scope : Bool) (day : Int) (active request : Bool) :
    let permitted := maySample scope true day .attributes false
    let duty := retestDuty active request false
    (duty ∧ ¬(duty ∧ ¬permitted)) ↔ scope ∧ day > 0 ∧ active ∧ request := by
  simp [maySample, methodOK, retestDuty]; grind

--@ 37297 | 即使检测由公司请求，只要消费者要求到场，缺席仍不满足程序；消费者不求到场也不能免除仪器封印 | 在用表，分别建模触发者、到场意愿及设备状态，不判断费用
theorem attendance : retestDuty true false true ∧
    ¬witnessedTest true false true ∧ ¬witnessedTest false false false ∧
    witnessedTest false false true := by decide

inductive Party | consumer | company deriving DecidableEq
def costPayer (requester : Party) (correct : Bool) :=
  if correct then requester else Party.company
def freeNew (correct : Bool) := !correct

--@ 37297 | 在用表检测中仅知由公司负担费用，不能唯一推出免费新表义务。两个结论同由公司付费恰在公司单独请求时 | 仅对第114条二值决定及检测、拆卸费，单一请求人，不含其他救济或第115A定期更换
theorem payerNotFinding (requester : Party) :
    ((costPayer requester true = costPayer requester false) ↔ requester = .company) ∧
    freeNew true ≠ freeNew false := by cases requester <;> decide

--@ 37284 37297 | 第103条同一标准适用且检测已有二值结论时，实际偏差严格超过2%足以排除由消费者负担并触发免费新表，任何请求人均如此 | 在用照明气表，已依法请求检测。若部门尚未认定，不将观测本身当作已签发决定
theorem expense (d : Int) (requester : Party) (correct : Bool)
    (error : excluded d) (consistent : lawfulFinding d correct) :
    costPayer requester correct = .company ∧ freeNew correct := by
  have e := consistent error
  cases correct <;> simp_all [costPayer, freeNew]

--@ 37284 37297 | 消费者请求在用表检测，偏差恰2%时，只据第103条排除句无法决定由谁付费及是否免费供新表 | 对照两个与该句相容的认定，不断言主管必可任选，不套新表1%门槛
theorem expenseBoundary :
    lawfulFinding 200 true ∧ lawfulFinding 200 false ∧
    costPayer .consumer true ≠ costPayer .consumer false ∧ freeNew false ∧ ¬freeNew true := by
  unfold lawfulFinding excluded; decide

def useScreen (registersCF easilyKnown confusesPrice confusesVolume : Bool) :=
  registersCF && easilyKnown && !(confusesPrice || confusesVolume)
--@ 37284 37298 | 即使第103条精度排除未触发且立方英尺读数容易确认，价格混淆风险仍可独立阻却使用 | 供消费者用的气表，无用量混淆，混淆风险按外部事实输入，不推定直接罚则
theorem useRestriction (d : Int) (inside : withinBand 200 d) (price : Bool) :
    (¬excluded d ∧ ¬useScreen true true price false) ↔ price := by
  have h : ¬excluded d := by unfold excluded;unfold withinBand at inside;omega
  simp [h,useScreen]

-- Elapsed calendar position expressed by externally verified anniversary date.
def timelyExchange (anniversary exchanged : Nat) (removed newTests sealed stamped : Bool) :=
  exchanged ≤ anniversary ∧ removed ∧ newTests ∧ sealed ∧ stamped
def forfeiture115A (violation excusedByDepartment : Bool) :=
  if violation && !excusedByDepartment then 5 else 0

--@ 37299 | 从最近更换日重新计算七年，在原安装周年与新周年之间完成合规更换，错误沿用原截止日才会误判超期 | 燃气公司或市政照明厂用户表。参数为各自真实七周年序日，条件齐全，末日计入
theorem reset (original latest day : Nat) :
    (timelyExchange latest day true true true true ∧
     ¬timelyExchange original day true true true true) ↔ original < day ∧ day ≤ latest := by
  simp [timelyExchange];omega

--@ 37297 37299 | 第114条复测认定正确且盖复检章，不足以完成到期换表；主管认定因缺料等免责可使每台五美元免除而不会让未更换变成已更换 | 七年已届，未拆换，单表，费用另计，主管免责限法定不可避免、事故或缺料，不在费率中列支
theorem reinspectionOnly (due : Nat) : ¬freeNew true ∧
    ¬timelyExchange due due false true true true ∧
    forfeiture115A true true = 0 ∧ forfeiture115A true false = 5 := by
  simp [freeNew,timelyExchange,forfeiture115A]

def violation113 (inUse unusedAtProvision originalMarks opened retested resealed restamped : Bool) :=
  inUse && ((unusedAtProvision && !originalMarks) ||
    (opened && !(retested && resealed && restamped)))

--@ 37296 | 原已妥封盖章的表又被开启，在用时只重新检验仍不足；重新封印与盖章任一缺失即进入该分支 | 燃气公司供客户，opened特指原已封印盖章后开启，按三项须具备理解；不把一次服务中多项缺失重复计台
theorem reopening (freshSeal stamp : Bool) :
    violation113 true false true true true freshSeal stamp ↔ ¬freshSeal ∨ ¬stamp := by
  cases freshSeal <;> cases stamp <;> decide

--@ 37296 37299 | 一次未重新盖章的在用表与另一次超期未换的表均可出现五美元，但主管认可缺料只在后者条文明定例外 | 分别测两条独立事件，不累加处罚。第113条归所在地，第115A条不得列入定价成本，未处理章外抗辩
theorem sameAmount (excused : Bool) :
    let fine := if violation113 true false true true true true false then 5 else 0
    fine = 5 ∧ (fine = forfeiture115A true excused ↔ ¬excused) := by
  cases excused <;> decide

-- M.G.L. c.164 §§103 and 117 have distinct actors and different records.
def officeAccess (deptExam gasOfficer : Bool) := deptExam && gasOfficer
def readingSlip (qualifiedBuilding companyReader userRequest : Bool) :=
  qualifiedBuilding && companyReader && userRequest

--@ 37284 37304 | 用户请求当次读数书面凭据与燃气公司主管查阅部门检定记录互不蕴含，两项可分别单独发生 | 建筑由用户使用或拥有，读数主体为雇员或代理人；部门雇员检定、州内燃气公司主管身份另核，只比较明文义务
theorem separateRecords :
    (readingSlip true true true ∧ ¬officeAccess false true) ∧
    (officeAccess true true ∧ ¬readingSlip true true false) := by decide

-- 220 CMR 36.03(1), 36.07. Manufacturer testing is universal within scope. The statutory
-- record in §103 follows the Department employee's examination, not manufacturer-only testing.
def proofFile (examined : Bool) (recorded : Bool) := examined → recorded
--@ 37284 | 厂家已逐台检验且提交公司记录，不能替代主管雇员实际检验表的法定记录，错把厂家记录视同官署记录的漏判条件恰为主管已验且公署漏记 | 只核第103条记录触发，非样本也可能因实检受约束。36.03、36.07公司和主管另有职责
theorem fileGap (examined official : Bool) :
    (proofFile examined (official || true) ∧ ¬proofFile examined official) ↔
    examined ∧ ¬official := by cases examined <;> cases official <;> unfold proofFile <;> decide

-- Record counts under a hypothetical closed data set, never asserting no other tests.
def fileShortfall (allMeters examined : Nat) := allMeters-examined
--@ 37284 | 按36.08首个13台档且主管仅检样本时，厂家全检范围较主管实检记录多38至77台，区间中每一数量均可达到 | 51至90台同批，假定无额外检测、无重检、同一事件一表一记录；不代表主管少记或可免公司保存
theorem twoLedgers (n : Nat) :
    (∃ lot, 51 ≤ lot ∧ lot ≤ 90 ∧ fileShortfall lot 13 = n) ↔ 38 ≤ n ∧ n ≤ 77 := by
  constructor
  · rintro ⟨l,h,k,j⟩; unfold fileShortfall at j;omega
  · intro h; exact ⟨n+13,by omega,by omega,by unfold fileShortfall;omega⟩

-- Require all observed meters in the sample to have satisfied the earlier procurement specification.
def priorConsistent (d bound : Int) := ∃ prior, withinBand 50 prior ∧ withinBand bound (d-prior)

--@ 37284 | 若同一表先满足厂家规格，后次实测触发第103条排除，两个时点偏差变化的绝对值必大于150基点，151基点且两个方向均可达到 | 整基点，统一量纲，厂家先前合格是事实假设。未将法定阈值当作正常变化范围
theorem attainableExclusion (bound : Int) :
    ((∃ d, priorConsistent d bound ∧ excluded d) ↔ 151 ≤ bound) ∧
    priorConsistent (-201) 151 ∧ priorConsistent 201 151 := by
  refine ⟨?_,⟨-50,by unfold withinBand; omega⟩,⟨50,by unfold withinBand; omega⟩⟩
  constructor
  · rintro ⟨d,⟨p,h,k⟩,e⟩
    unfold withinBand at h k;unfold excluded at e;omega
  · intro h;exact ⟨201,⟨50,by unfold withinBand;omega⟩,by unfold excluded;omega⟩

--@ 37284 | 若余项也有可核实的先前厂家合规记录，且变化界不超过150基点，则所有可能补全均无新增法定超差。此附加信息能消除仅凭抽样留下的不确定性 | 所有未抽表均在同一比较区间内，有外部依据时才可使用。并不证明满足主管1%或已准使用
theorem identifiedTotal (seen tail : List Int) (bound : Int)
    (small : bound ≤ 150) (records : ∀ d ∈ tail, priorConsistent d bound) :
    excludedCount (seen++tail) = excludedCount seen := by
  rw [appendCounts]
  have z : excludedCount tail = 0 := by
    induction tail with
    | nil => rfl
    | cons d xs ih =>
      have p := records d (by simp)
      have h := ih (fun y k => records y (by simp [k]))
      have no : ¬excluded d := by
        intro e; have b := (attainableExclusion bound).1.mp ⟨d,p,e⟩;omega
      unfold excluded at no
      simp only [excludedCount, if_neg no,h]
  omega

end MA.Gas37
#print axioms MA.Gas37.dualAuthority
#print axioms MA.Gas37.laterInspection
#print axioms MA.Gas37.openMethods
#print axioms MA.Gas37.distinctDomains
#print axioms MA.Gas37.capacity
#print axioms MA.Gas37.disjointInspections
#print axioms MA.Gas37.equipment
#print axioms MA.Gas37.oneWay
#print axioms MA.Gas37.driftToStatute
#print axioms MA.Gas37.sharpStages
#print axioms MA.Gas37.laterExclusion
#print axioms MA.Gas37.nesting
#print axioms MA.Gas37.appendCounts
#print axioms MA.Gas37.completeTail
#print axioms MA.Gas37.allCompletions
#print axioms MA.Gas37.twoOfEight
#print axioms MA.Gas37.acceptedNotAllCorrect
#print axioms MA.Gas37.sameStatutoryCount
#print axioms MA.Gas37.noLastingWaiver
#print axioms MA.Gas37.attendance
#print axioms MA.Gas37.payerNotFinding
#print axioms MA.Gas37.expense
#print axioms MA.Gas37.expenseBoundary
#print axioms MA.Gas37.useRestriction
#print axioms MA.Gas37.reset
#print axioms MA.Gas37.reinspectionOnly
#print axioms MA.Gas37.reopening
#print axioms MA.Gas37.sameAmount
#print axioms MA.Gas37.separateRecords
#print axioms MA.Gas37.fileGap
#print axioms MA.Gas37.twoLedgers
#print axioms MA.Gas37.attainableExclusion
#print axioms MA.Gas37.identifiedTotal
