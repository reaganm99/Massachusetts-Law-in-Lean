import Std
namespace MA.Licensing72.Licensing
-- https://www.mass.gov/regulations/105-CMR-12000-the-control-of-radiation

--@ 1713 1722 1764 | 一份自愿书面告知含法定估算日期，产生特别声明状态。在仍属同一次妊娠且没有书面撤回时延续。书面撤回或妊娠结束会停止该状态，不能据此解除对已产生声明的存档义务 | 同一原已成立的.267(D)记录，相关许可仍有一项有效且主管机关未终止。仅考察.218所称已声明人员的状态门，不推定事后撤回消除历史记录或独立安全义务。oral为仅口头表示。
theorem writtenWithdrawal :
    ∀ stillPregnant withdrawn oral kept : Bool,
      let active := stillPregnant && !withdrawn
      let informal := active && !oral
      let mistakenFile := !active || kept
      (active = true ∧ informal = false ↔
        stillPregnant = true ∧ withdrawn = false ∧ oral = true) ∧
      (mistakenFile = true ∧ kept = false ↔
        (withdrawn = true ∨ stillPregnant = false) ∧ kept = false) ∧
      ((∀ record : Bool, (!active || record) = record) ↔
        stillPregnant = true ∧ withdrawn = false) := by intro stillPregnant; cases stillPregnant <;> decide

--@ 1713 1764 | 初始声明要自愿、书面且含所需估算日期。已有效声明的既存两份相关记录须合并存放，声明本身却可以另存。把三份都要求同档和把三份都允许分档会产生方向相反的错误 | 假设已向正确持证人或登记人告知，其他内容充分，未结束或撤回。仅在声明成立且其余两份法定记录已产生时比较存档。三个文件都在保有期且已保存。排除更严的附加限制。
theorem declarationDoesNotMergeFiles :
    ∀ voluntary written dated paired declarationTogether : Bool,
      let start := voluntary && written && dated
      let proper := start && paired
      let strict := proper && declarationTogether
      (proper = true ∧ strict = false ↔
        start = true ∧ paired = true ∧ declarationTogether = false) ∧
      (start = true ∧ proper = false ↔
        voluntary = true ∧ written = true ∧ dated = true ∧ paired = false) ∧
      ((∀ file : Bool, (proper && file) = proper) ↔
        voluntary = false ∨ written = false ∨ dated = false ∨ paired = false) := by intro voluntary written; cases voluntary <;> cases written <;> decide

--@ 1713 1722 1764 | 晚声明的视为满足仅针对.218(A)。即使该特别条件全部成立，(B)另列的努力义务和.267已生记录仍须单核。把特别规则套到三项整体，恰在该规则成立而至少一项独立要求不满足时误放 | 固定.203有效声明持续、文书保有义务持续。ordinary为(A)直接满足，deemed为(D)明列的全部条件已由专业人员独立核定，effort为(B)义务履行。只建模法律效果和合规记录，无技术判断。
theorem deemingClauseHasAScope :
    ∀ ordinary deemed effort records : Bool,
      let substantive := ordinary || deemed
      let allChecks := substantive && effort && records
      let broad := (ordinary && effort && records) || deemed
      (allChecks = true → broad = true) ∧
      (broad = true ∧ allChecks = false ↔
         deemed = true ∧ (effort = false ∨ records = false)) ∧
      (allChecks = true ∧ ordinary = false ↔
         deemed = true ∧ ordinary = false ∧ effort = true ∧ records = true) ∧
      ((∀ d : Bool, ((ordinary || d) && effort && records) =
          (ordinary && effort && records)) ↔
         ordinary = true ∨ effort = false ∨ records = false) := by intro ordinary; cases ordinary <;> decide

--@ 1619 1784 1786 1817 | 备案义务分别及于持牌人或登记人。把两种身份同时要求会漏掉恰有一种者。把事实登记直接当作法定登记人又会误及只有登记事实、无法定登记义务且不持牌者 | 只核工业放射照相业务下.367的主体。licensed为有效法定持牌，entered为向主管机关已登记，required为法定登记义务。exempt仅指.303的整类排除。其余适用事项、活动和已有.319测试均固定，不以未登记推断经营合法。
theorem whoMustKeep :
    ∀ licensed entered required exempt : Bool,
      let registrant := entered && required
      let either := !exempt && (licensed || registrant)
      let dual := !exempt && licensed && registrant
      let allEntries := !exempt && (licensed || entered)
      (either = true ∧ dual = false ↔
         exempt = false ∧ licensed ≠ registrant) ∧
      (allEntries = true ∧ either = false ↔
         exempt = false ∧ licensed = false ∧ entered = true ∧ required = false) ∧
      (dual = true → either = true) ∧ (either = true → allEntries = true) := by intro licensed; cases licensed <;> decide

--@ 1784 1796 1817 | 记录条并列两类测试。按.319(C)实际应测且已经实施来分项判断，把并列误读为同一测试必须同时属于两类，会漏掉其中一种。反向忽略转引会多计同名但非该条所要求的测试 | 主体与非豁免的常设场所已核定。alarm和entrance分别标记一项已实施测试的性质，mandated为经单独核实的.319法定要求。是否实际按时完成另查，缺测或未测不作已合规。
theorem whatCountsAsATest :
    ∀ alarm entrance mandated : Bool,
      let byType := alarm || entrance
      let covered := mandated && byType
      let merged := mandated && alarm && entrance
      (covered = true ∧ merged = false ↔
         mandated = true ∧ alarm ≠ entrance) ∧
      (byType = true ∧ covered = false ↔
         mandated = false ∧ (alarm = true ∨ entrance = true)) ∧
      ((∀ requirement : Bool, (requirement && byType) =
           (requirement && alarm && entrance)) ↔ alarm = entrance) := by decide

--@ 1796 1817 | 任意多项已实施的应测事件都须有对应记录，且每份应留记录都须完整保有。逐测试审计失败的充要条件为有应记事件无记录，或有已归属的应留记录未完整保有。只扫描已存在的文件无法排除第一种故障 | 以自然数索引测试与独立法定记录。inScope已合并主体、场所、实际完成且属.319要求的测试范围。recordOf表示法定记录对应关系，不要求一对一，排除自愿副本。whole为该记录自制作到三年届满的连续保有事实。只核.367，未把其他记录规则消去。
theorem everyRequiredFile (inScope : Nat → Bool) (recordOf : Nat → Nat → Bool)
    (whole : Nat → Bool) :
    let complete := ∀ i, inScope i = true →
      (∃ r, recordOf i r = true) ∧ (∀ r, recordOf i r = true → whole r = true)
    let missing := ∃ i, inScope i = true ∧ ∀ r, recordOf i r = false
    let loss := ∃ i r, inScope i = true ∧ recordOf i r = true ∧ whole r = false
    (¬complete ↔ missing ∨ loss) ∧
    ((¬loss ∧ ¬complete) ↔ missing ∧ ¬loss) := by
  classical
  intro complete missing loss
  have h : ¬complete ↔ missing ∨ loss := by
    constructor
    · intro failed
      by_cases m : missing
      · exact Or.inl m
      by_cases l : loss
      · exact Or.inr l
      apply False.elim
      apply failed
      intro i hScope
      constructor
      · by_cases e : ∃ r, recordOf i r = true
        · exact e
        apply False.elim
        apply m
        refine ⟨i,hScope,?_⟩
        intro r
        cases hr : recordOf i r with
        | false => rfl
        | true => exact False.elim (e ⟨r,hr⟩)
      · intro r hr
        cases hw : whole r with
        | false => exact False.elim (l ⟨i,r,hScope,hr,hw⟩)
        | true => rfl
    · intro failure ok
      rcases failure with ⟨i,hi,m⟩ | ⟨i,r,hi,hr,l⟩
      · obtain ⟨r,hr⟩ := (ok i hi).1
        cases hr.symm.trans (m r)
      · cases ((ok i hi).2 r hr).symm.trans l
  refine ⟨h,?_,?_⟩
  · exact fun hc => ⟨(h.mp hc.2).resolve_right hc.1,hc.1⟩
  · exact fun hm => ⟨hm.2,h.mpr (.inl hm.1)⟩

--@ 1817 1822 | 对每份法定记录，制作日至三周年前持续可读与保有，遇一次断档时恰好等价于断档完全落在期间外。只在起点和届满点查一次，会漏掉哪些断档可以在任意日序上精确描述 | made为记录制作时点，anniversary为同一记录制作后三周年，计算由日历外部提供，按左闭右开期间。仅一次半开断档[first,back)，可因遗失或不可读。未把三周年当成其他保存义务的终点。
theorem continuousCustody (made anniversary first back : Nat)
    (time : made < anniversary) (loss : first < back) :
    let available := fun n : Nat => n < first ∨ back ≤ n
    let continuous := ∀ i, made ≤ i → i < anniversary → available i
    let snapshots := available made ∧ available anniversary
    (continuous ↔ back ≤ made ∨ anniversary ≤ first) ∧
    (¬continuous ↔ max made first < min anniversary back) ∧
    ((snapshots ∧ ¬continuous) ↔ made < first ∧ back ≤ anniversary) := by
  intro available continuous snapshots
  have h : continuous ↔ back ≤ made ∨ anniversary ≤ first := by
    constructor
    · intro all
      by_cases overlap : max made first < anniversary
      · have ok := all (max made first) (by omega) overlap
        dsimp [available] at ok
        omega
      · omega
    · intro outside i lower upper
      dsimp [available]
      omega
  refine ⟨h,?_,?_⟩
  · rw [h]
    omega
  · rw [h]
    dsimp [snapshots,available]
    omega

--@ 1817 1822 | 同一应留记录可以有多种合式载体。只有普通复制件或缩微件时，要验证授权认证，缩微件还要持续可清晰复制。若仅存电子件，清晰、准确、完整能力各自必要；其中一项失败不能由认证本身补足 | 固定.367三年期间内记录应连续存在，原件已不在，认可各份可替代且法定内容、保障和可读性另核。paper与micro是所持复制件或缩微件，auth表示其共同认证状态。electronic表示有电子件，quality表示电子件可持续产出清晰准确完整记录。
theorem readableCopiesAndMedia :
    ∀ paper micro auth clear electronic quality : Bool,
      let physical := auth && (paper || (micro && clear))
      let digital := electronic && quality
      let available := physical || digital
      let formatsOnly := paper || micro || electronic
      (available = true → formatsOnly = true) ∧
      (formatsOnly = true ∧ available = false ↔
        formatsOnly = true ∧ (auth = false ∨ (paper = false ∧
         (micro = false ∨ clear = false))) ∧
         (electronic = false ∨ quality = false)) ∧
      (paper = false → micro = false → electronic = true →
         (available = true ↔ quality = true)) ∧
      ((∀ valid : Bool, (physical || (electronic && valid)) = physical) ↔
        electronic = false ∨ physical = true) := by intro paper micro auth; cases paper <;> cases micro <;> cases auth <;> decide

--@ 1817 1822 | 仅有电子档时，能够制出可读版本仍不够。载体能力中的准确与完整，相关印记、签字等信息，以及防篡改与防遗失保障均分别检查 | 固定.367记录已在整个期间保存；readable、accurate、complete表示可持续产生的记录质量，details是全部有关的附属资料，tamper及loss分别表示已有适当保障。不要求不存在的签字，也不以确实未遗失反推保障已到位。
theorem completeElectronicRecord :
    ∀ readable accurate complete details tamper loss : Bool,
      let copy := readable && accurate && complete
      let guarded := tamper && loss
      let proper := copy && details && guarded
      (readable = true ∧ copy = false ↔
        readable = true ∧ (accurate = false ∨ complete = false)) ∧
      (copy = true ∧ proper = false ↔
        copy = true ∧ (details = false ∨ tamper = false ∨ loss = false)) ∧
      (copy = true ∧ details = true ∧
        (tamper || loss) = true ∧ proper = false ↔
        copy = true ∧ details = true ∧ tamper ≠ loss) := by intro readable accurate complete; cases readable <;> cases accurate <;> cases complete <;> decide

--@ 1786 1796 1808 1817 | 认证柜式系统受明文排除。.337(C)(2)援引.319并另设保管至获准处置，不能把一般三年写作充分条件。若还把.319五年视作导入的义务，两个解释只在已获授权而尚未满五年时分歧 | 只对认证柜式专用记录测试.337(C)(2)两种解释。获准处置是已生效的外部事实，age为制作后周年，制作和被记录事件同日。假设未混入(C)(3)另一类评价档案。未判断.319是否导入、未把期间条件当处置许可。
theorem certifiedCabinetIsSeparate (age : Nat) (authorized : Bool) :
    let special := authorized = true
    let imported := special ∧ 5 ≤ age
    let borrowed := 3 ≤ age
    ((special ∧ ¬imported) ↔ authorized = true ∧ age ≤ 4) ∧
    ((borrowed ∧ ¬special) ↔ 3 ≤ age ∧ authorized = false) ∧
    (imported → borrowed) ∧
    ((∀ elapsed : Nat, (5 ≤ elapsed ∧ special) ↔ special) ↔
      authorized = false) := by
  dsimp
  refine ⟨?_,?_,by omega,?_⟩
  · cases authorized <;> simp <;> omega
  · cases authorized <;> simp
  · cases authorized
    · simp
    · constructor
      · intro h
        have impossible := (h 0).mpr rfl
        omega
      · intro h
        cases h

--@ 1796 1817 | 若五年从测试至制档之间任一周年起算，比较“至少一种起算读法过期”与“每种读法均过期”。两者分歧的连续周年点个数恰为制档延迟与两年之较小者。延迟再长也不会扩大为三年 | 仅在同一份一般记录上合取五年与制作后三年。五年起算未明，待选起点仅为测试至制档的整数周年日，不主张允许迟做。周年点表示已走完整年，未把达到期限当成处置许可。
theorem uncertainCommencement (tested made : Nat) (chronology : tested ≤ made) :
    let allowed := fun origin : Nat => tested ≤ origin ∧ origin ≤ made
    let elapsed := fun origin date : Nat => origin + 5 ≤ date ∧ made + 3 ≤ date
    let uncertain := fun date : Nat =>
      (∃ origin, allowed origin ∧ elapsed origin date) ∧
      ¬ (∀ origin, allowed origin → elapsed origin date)
    let earliest := max (tested + 5) (made + 3)
    (∀ date, uncertain date ↔ earliest ≤ date ∧ date < made + 5) ∧
    (made + 5 - earliest = min (made - tested) 2) ∧
    ((∀ date, ¬ uncertain date) ↔ made = tested) := by
  intro allowed elapsed uncertain earliest
  have h : ∀ date, uncertain date ↔ earliest ≤ date ∧ date < made + 5 := by
    intro date
    dsimp [uncertain,allowed,elapsed,earliest]
    constructor
    · rintro ⟨⟨origin, bounds, past⟩, notAll⟩
      by_cases enough : made + 5 ≤ date
      · exfalso
        apply notAll
        intro i hi
        omega
      · omega
    · intro bounds
      refine ⟨⟨tested,by omega⟩,?_⟩
      intro all
      have last := all made (by omega)
      omega
  refine ⟨h,by dsimp [earliest]; omega,?_⟩
  constructor
  · intro never
    have no := never earliest
    rw [h] at no
    dsimp [earliest] at no
    omega
  · intro same date
    rw [h]
    dsimp [earliest]
    omega

--@ 1797 1817 1818 | 培训条所印.367是测试记录，培训档案另见.368。若误把测试三年移给培训并完全替代培训五年，只在同起点的第3至第5周年前放宽。若五年门仍独立适用，额外三年不会改变任何期限结论 | 限同一合资格人员培训档案，培训日与制档日相同，以培训日起算五年为假设。wrong指把.320(F)交叉编号移为唯一期限。common表示.368要求的其他档案内容已合格。未断言转引一定排印有误。
theorem trainingPointerAndDuration (age : Nat) (common : Bool) :
    let five := common = true ∧ 5 ≤ age
    let three := common = true ∧ 3 ≤ age
    ((five ∧ three) ↔ five) ∧
    ((three ∧ ¬five) ↔ common = true ∧ 3 ≤ age ∧ age ≤ 4) ∧
    ((∀ years : Nat, (common = true ∧ 3 ≤ years) ↔
        (common = true ∧ 5 ≤ years)) ↔ common = false) := by
  dsimp
  refine ⟨?_,?_,?_⟩
  · cases common <;> simp <;> omega
  · cases common <;> simp <;> omega
  constructor
  · intro all
    have diff := all 3
    cases common <;> simp at diff ⊢
  · intro h years
    simp [h]

--@ 1801 1817 1819 1821 | 现行程序副本按.369保存至许可或登记终止；.325(B)所印另两条分别是测试及调查记录。若把两种定期门拼成替代，等价于五年。再与终止条件合并，在所有检查点均不改变终止门的充要条件为终止不早于第五周年 | 限定同一天制成、仍为现行程序的副本，终止日已确定，在共同周年轴比较何时不再因这一项而需保留。排除被新版替代的材料，后者有另一个从变更日算的五年。仅讨论按编号提取期限的假想逻辑。
theorem whichClockForCurrentProcedures (ended : Nat) :
    let byPointer := fun age : Nat => 3 ≤ age ∧ 5 ≤ age
    let bySubject := fun age : Nat => ended ≤ age
    (∀ age, byPointer age ↔ 5 ≤ age) ∧
    ((∀ age, (byPointer age ∧ bySubject age) ↔ bySubject age) ↔ 5 ≤ ended) ∧
    ((∀ age, bySubject age ↔ byPointer age) ↔ ended = 5) ∧
    ((∃ age, bySubject age ∧ ¬byPointer age) ↔ ended < 5) ∧
    ((∃ age, byPointer age ∧ ¬bySubject age) ↔ 5 < ended) := by
  dsimp
  refine ⟨by intro age; omega,?_,?_,?_,?_⟩
  · constructor
    · intro all
      have z := all ended
      omega
    · intro h age
      omega
  · constructor
    · intro all
      have h1 := all ended
      have h2 := all 5
      omega
    · intro h age
      omega
  · constructor
    · rintro ⟨age,h⟩
      omega
    · exact fun h => ⟨ended,by omega⟩
  · constructor
    · rintro ⟨age,h⟩
      omega
    · exact fun h => ⟨5,by omega⟩

--@ 1787 1816 1817 1823 | 总存档地址已有.367测试文件，与适用分站另有现行副本是两个条件。.373(B)(5)按记录名称查与机械按.366查，若(B)(4)已独立检查本案全部.366问题文件，后者恰好漏掉应有却缺少测试副本的分站 | 仅取申请注明一个存档地点及另一处适用分站，两地不同。issues为(B)(4)涉及的日查问题文件齐全，排除其他.366问题文件。required指(B)(5)文末的适用性经另核，station为已持该测试现行副本。按编号把问题文件再查一遍是假想代码。
theorem alarmAtSeparateLocation :
    ∀ central issues required station : Bool,
      let other := central && issues
      let title := other && (!required || station)
      let number := other && (!required || issues)
      (title = true → number = true) ∧
      (number = true ∧ title = false ↔
        central = true ∧ issues = true ∧ required = true ∧ station = false) ∧
      ((∀ copy : Bool, (other && (!required || copy)) = number) ↔
        central = false ∨ issues = false ∨ required = false) := by intro central; cases central <;> decide

--@ 1807 1820 1821 1823 | 现场调查记录在.373(B)(10)指向.370，另有.371实质档案。若临时地点的同一调查记录已由.334(D)独立要求，机械查编号与查名称的差异会被吸收；普通分站未必如此 | 只取同一.333(E)档案和同一期间、同一副本。temporary表示适用临时作业地点，否则是非临时的适用分站。其他手续齐备，.370相关文件均已交，按号再查不增加门。未认定每个分站都存在调查。
theorem surveyPointerAtTwoSites :
    ∀ temporary applicable central survey : Bool,
      let independent := !temporary || !applicable || survey
      let byNumber := central && independent
      let byName := byNumber && (!applicable || survey)
      (byName = true → byNumber = true) ∧
      (byNumber = true ∧ byName = false ↔
        central = true ∧ temporary = false ∧ applicable = true ∧ survey = false) ∧
      ((∀ copy : Bool,
         (central && (!temporary || !applicable || copy)) = (central && (!applicable || copy))) ↔
         central = false ∨ applicable = false ∨ temporary = true) := by intro temporary; cases temporary <;> decide

--@ 1807 1819 1820 1823 | (B)(6)与(9)都写.369，若据此只重复查看现行程序副本，可能同时漏掉两种.370文件。临时地点独立检查相同读数会吸收第(6)项的差异，但仍可能漏第(9)项的最近检查记录 | 固定两种资料都适用，(B)(7)及.369现行程序已齐。reading为恰与.334(E)同一份记录，checks仅取(9)后半记录且在.334(F)另有的校准资料之外。(9)首项和其他文件均齐。temporary为适用的临时地点，否则为普通适用分站。
theorem parallelPointersDoNotCancel :
    ∀ temporary reading checks : Bool,
      let printed := !temporary || reading
      let named := reading && checks
      (named = true → printed = true) ∧
      (printed = true ∧ named = false ↔
        (reading = false ∧ temporary = false) ∨
        (reading = true ∧ checks = false)) ∧
      (temporary = true →
        (printed = true ∧ named = false ↔ reading = true ∧ checks = false)) ∧
      ((∀ copy : Bool, (!temporary || copy) = (copy && checks)) ↔
        temporary = true ∧ checks = true) := by decide

--@ 1787 1817 1823 | 同一测试记录有一个申报存档点及两个适用分站。将各站应备改为任一站有即可，恰会漏掉中央齐全而两站不同的案例。若有任一地点的现行副本可同时满足两站要求，共用性必须另行查明 | 将.373(B)(5)的记录名称读成.367所述测试副本，两个分站适用性均已确认，三个地址不同，其他条件齐备。shared为一份合式副本已经依法在两站同时可用的外部事实，非假设技术共享必然合规。
theorem commonArchiveAndTwoStations :
    ∀ archive one two shared : Bool,
      let strict := archive && ((one || shared) && (two || shared))
      let loose := archive && (one || two || shared)
      (strict = true → loose = true) ∧
      (loose = true ∧ strict = false ↔
        archive = true ∧ shared = false ∧ one ≠ two) ∧
      ((∀ first second : Bool,
         (archive && ((first || shared) && (second || shared))) =
         (archive && (first || second || shared))) ↔
        archive = false ∨ shared = true) := by intro archive; cases archive <;> decide

--@ 1785 1797 1802 | 实习人员同时作为助手，定义所列现场资质与.326列明的亲自在场、及时协助、直接观察结合检查。仅以在场代替个人监督，会漏掉同一监督者不能兼具资质、协助能力、观察事实的人员档案 | 固定同一人同时落入助手与实习人员范围且处于.326所述情形，指定同一名监督者。certified已含认证资格且监督者具人员资格，available指可及时提供协助。未从.326(C)的实习字样认定所有助手均为实习者。
theorem coincidentTraineeAndAssistant :
    ∀ certified present available observing : Bool,
      let complete := certified && present && available && observing
      let glance := certified && present
      (present = true ∧ complete = false ↔
        present = true ∧ (certified = false ∨ available = false ∨ observing = false)) ∧
      (glance = true ∧ complete = false ↔
        certified = true ∧ present = true ∧ (available = false ∨ observing = false)) ∧
      ((∀ attends : Bool, (certified && attends && available && observing) = attends)
         ↔ certified = true ∧ available = true ∧ observing = true) := by intro certified; cases certified <;> decide

--@ 1785 1802 | 同一受监督人有两名具证并在场的监督者，逐项分别找观察者和可协助者不保证同一人兼具两项。遗漏恰为两人能力交错，互无全套的两种情况 | 在.326特定助手同时为实习者的场景，按一位监督者具备本人完整监督能力读取，另与团队按项目合并作比较。未判断法律可否将团队分工视为共同履行，未要求两位监督者。
theorem noPoolingSupervisors :
    ∀ observeOne assistOne observeTwo assistTwo : Bool,
      let person := (observeOne && assistOne) || (observeTwo && assistTwo)
      let pooled := (observeOne || observeTwo) && (assistOne || assistTwo)
      (person = true → pooled = true) ∧
      (pooled = true ∧ person = false ↔
        ((observeOne = true ∧ assistOne = false ∧ observeTwo = false ∧ assistTwo = true) ∨
         (observeOne = false ∧ assistOne = true ∧ observeTwo = true ∧ assistTwo = false))) := by intro observeOne; cases observeOne <;> decide

--@ 1797 1803 | 第一人独自拥有两套凭证不能算另一名合资格者。对照.320(C)第二人路径，书面或口试满足理解门，另有实践考核。把两种理解考核改成同时要求，会排除只通过一种者 | 只审.328(A)非永久场所的人事前提。第一人合格，第二人的观察与协助等事实均另核。separate表示另一个人，credential为第一种独立资质，instruction含(C)(1)(3)全部条件，考试由持牌人或登记人按规定组织。未判断其他适用门。
theorem secondPersonIsAnotherPerson :
    ∀ separate credential instruction written oral practical : Bool,
      let background := instruction && practical
      let actual := separate && (credential || (background && (written || oral)))
      let strict := separate && (credential || (background && written && oral))
      let pooled := credential || (background && (written || oral))
      (actual = true ∧ strict = false ↔
        separate = true ∧ credential = false ∧ background = true ∧ written ≠ oral) ∧
      (pooled = true ∧ actual = false ↔
        separate = false ∧ pooled = true) ∧
      (strict = true → actual = true) := by intro separate credential instruction; cases separate <;> cases credential <;> cases instruction <;> decide

--@ 1803 1809 1811 | 特定类别业务既有程序获准门，也有州主管机关签发的专门许可门。.340(A)所印.360另规定证件及修订存档。把其他认可机关的程序批准当作州许可，或以保存普通证件代之，均会扩大文书通过集合 | 固定.328(D)与.340(A)共同覆盖的一项活动。州、联邦、其他认可州的批准均限相同程序。license表示州主管机关明确的特许，file表示现有普通证照和已并入文件、修订均妥存，非独立许可证明。其他手续另核，未认定.360创设授权。
theorem procedureApprovalAndSpecificLicense :
    ∀ state federal partner license file : Bool,
      let procedure := state || federal || partner
      let complete := procedure && license && file
      let mistaken := (state && license || federal || partner) && file
      (complete = true → mistaken = true) ∧
      (mistaken = true ∧ complete = false ↔
        file = true ∧ license = false ∧ (federal = true ∨ partner = true)) ∧
      (file = true ∧ complete = false ↔
        file = true ∧ (license = false ∨ procedure = false)) ∧
      (license = true ∧ procedure = true → complete = file) := by intro state federal; cases state <;> cases federal <;> decide

--@ 1809 1810 1811 | 三类特别许可用语不能只凭同一普通证件互相替代。将甲档专门授权当作乙、丙档均已获授权，恰在甲项已获准而至少另一项未明确载入时多放；全部已准不免修订归档 | 同一持牌人三宗独立行政档案，分别已落入.340(A)、.350(A)、.350(B)。只按明确覆盖各档的许可或条件审查，不推断所需许可数量，允许一证涵盖多项。原许可未终止且未有获认可替代文件。
theorem nonInterchangeableLicenseTerms :
    ∀ first second third filed : Bool,
      let authorizations := first && second && third
      let audit := authorizations && filed
      let borrowed := first && filed
      (borrowed = true ∧ audit = false ↔
        first = true ∧ filed = true ∧ (second = false ∨ third = false)) ∧
      (authorizations = true ∧ audit = false ↔
        first = true ∧ second = true ∧ third = true ∧ filed = false) ∧
      ((∀ b c : Bool, (first && b && c && filed) = borrowed) ↔
        first = false ∨ filed = false) := by intro first; cases first <;> decide

--@ 1639 1641 1843 1975 1977 1978 | 医疗类登记程序中，一般表格指定、缴费、另行任命与有条件委员会均有各自门槛，且受专门.430要求。把.701列举的另一章当成可直接替代.704专门条件，会在一般条件齐、另一章合格、专门要求不满足时误放 | 仅限需登记且属于.430范围的治疗用类别，不涉及专门豁免。表格指定与正式任命分别核实，允许同一人兼任。need为主管机关明确要求委员会，committee为已设，special是独立核定.430文书门，other表示另一组额外要求。此处固定其余一般事项和另一组额外要求的适用性，未推定审查通过即已签发。
theorem registrationIsCumulative :
    ∀ form paid appointed need committee special other : Bool,
      let common := form && paid && appointed && (!need || committee)
      let selected := common && special && other
      let alternate := common && (special || other)
      (selected = true → alternate = true) ∧
      (alternate = true ∧ selected = false ↔ common = true ∧ special ≠ other) ∧
      (other = true → (alternate = true ∧ selected = false ↔
         form = true ∧ paid = true ∧ appointed = true ∧
         (need = false ∨ committee = true) ∧ special = false)) := by intro form paid appointed need; cases form <;> cases paid <;> cases appointed <;> cases need <;> decide

--@ 1843 1845 1978 | 负责执业者的专业资格与操作人员的州执照及个人训练文件分别审查。任一方合格不能代替另一方，合格牌照也不能替代在档姓名与相应训练记录 | 限.704所引.430的治疗用途场景，受所需监督并有单独操作人员。practitioner表示负责人员满足.431(B)执业及所引全部标准，license为操作人员特定州照。只问对.433(E)现职者要求的独立满足，不推成治疗或登记授权。
theorem professionalAndPersonnelFiles :
    ∀ practitioner license nameOnFile training : Bool,
      let qualified := practitioner && license
      let personnel := license && nameOnFile && training
      let combined := practitioner && personnel
      (qualified = true ∧ combined = false ↔
        practitioner = true ∧ license = true ∧
        (nameOnFile = false ∨ training = false)) ∧
      (personnel = true ∧ combined = false ↔
        practitioner = false ∧ license = true ∧ nameOnFile = true ∧ training = true) ∧
      (practitioner = true ∧ combined = false ↔
        practitioner = true ∧ (license = false ∨ nameOnFile = false ∨ training = false)) := by intro practitioner; cases practitioner <;> decide

--@ 1845 1978 | 在.704所引的治疗用途文件中，访问医师的日历年60日门和末次访问后五年保管期有不同起点。跨年合算会错拒逐年各未超却合计超过60日者。前操作人员的两年保有期也不能挪作访客档案期 | 访问者已获事先书面许可，相关委员会与资格条件均另核。两历年日数分别计，各为同一登记人同一访问医师。前操作员与访问医师为不同个案，其最后授权、末次到访可各异；age与otherAge分别为相应周年数，只核最低期。
theorem visitorCountAndArchive (yearOne yearTwo age otherAge : Nat) :
    let annual := yearOne ≤ 60 ∧ yearTwo ≤ 60
    let pooled := yearOne + yearTwo ≤ 60
    (pooled → annual) ∧
    ((annual ∧ ¬pooled) ↔
      yearOne ≤ 60 ∧ yearTwo ≤ 60 ∧ 61 ≤ yearOne + yearTwo) ∧
    (annual → yearOne + yearTwo ≤ 120) ∧
    ((2 ≤ otherAge ∧ 2 ≤ age ∧ ¬(2 ≤ otherAge ∧ 5 ≤ age)) ↔
      2 ≤ otherAge ∧ 2 ≤ age ∧ age ≤ 4) := by
  dsimp
  omega

--@ 1983 1984 | 机关检查可取、资料保持现行、每处操作人员可获得三项分别成立。场所齐存另一类档案不补足操作人员在某处无法获得资料的缺陷 | 固定两个适用场所，资料均为.709(D)文书，authority指机关可查，other指.710(H)其他法定记录已在两处可供检查。只比较文书保管与信息获取，不涉及设备运行或技术合规。
theorem inspectionAndWorkerAccess :
    ∀ current authority first second other : Bool,
      let archival := current && authority && other
      let both := archival && first && second
      let any := archival && (first || second)
      (archival = true ∧ both = false ↔
        current = true ∧ authority = true ∧ other = true ∧
        (first = false ∨ second = false)) ∧
      (any = true ∧ both = false ↔ archival = true ∧ first ≠ second) ∧
      ((∀ a b : Bool, (archival && a && b) = archival) ↔ archival = false) := by intro current authority; cases current <;> cases authority <;> decide

--@ 1941 1942 | 书面程序已编制和全体工作人员均可取得是两项要求。再加个人受指导及能力已证明，若只看人员通过，会漏掉没有书面版本或至少一人无法取得的情形 | 固定两个受指派工作人员，training与competence分别表示两人接受规定指导及完成能力证明。排除特别事项和例外审批，只核.605(A)首句与.606(A)的独立行政条件。
theorem writtenAndAvailable :
    ∀ written first second training competence : Bool,
      let published := written && first && second
      let personal := training && competence
      let both := published && personal
      (personal = true ∧ both = false ↔
        training = true ∧ competence = true ∧ (written = false ∨ first = false ∨ second = false)) ∧
      (published = true ∧ both = false ↔
        written = true ∧ first = true ∧ second = true ∧
        (training = false ∨ competence = false)) ∧
      ((written && (first || second) && personal) = true ∧ both = false ↔
        written = true ∧ personal = true ∧ first ≠ second) := by intro written first; cases written <;> cases first <;> decide

--@ 1898 1907 | 两类病患或研究参与者的房门警示均为独立要求，访客地点和时长则可记于门上或病历。把两件事都准许只记病历会漏缺房门警示者，反向一概要求访客细节上门又会拒掉病历已齐且门上有警示者 | 分别适用于.554(A)已满足所列住院前提的一类人，或.563(A)不能依.540解除的一类人。其他条件固定。door与chart均指该处同时具备访客地点与时长，信息拆放的争议另列。无临床判断。
theorem patientSpecificNotation :
    ∀ sign door chart : Bool,
      let required := sign && (door || chart)
      let everythingOnDoor := sign && door
      let anyFile := everythingOnDoor || chart
      (required = true ∧ everythingOnDoor = false ↔
        sign = true ∧ door = false ∧ chart = true) ∧
      (anyFile = true ∧ required = false ↔ sign = false ∧ chart = true) ∧
      (everythingOnDoor = true → required = true) ∧
      (required = true → anyFile = true) := by decide

--@ 1898 1907 | 访客地点及停留时长均有记录，能否把两项分写在门和病历上。要求同处完整与逐项任选的解释恰在两种交错记录时相异，缺任一项目均不会仅因换解释而变齐 | 两款各自的主体和前提均按其规定独立认定。房门必要警示已另有，不要求重复。只比较信息位置，不把两种理解中的任何一个当成法律裁判或院方真实做法。
theorem splitVisitorFields :
    ∀ doorPlace doorTime chartPlace chartTime : Bool,
      let together := (doorPlace && doorTime) || (chartPlace && chartTime)
      let fields := (doorPlace || chartPlace) && (doorTime || chartTime)
      (fields = true ∧ together = false ↔
       ((doorPlace = true ∧ chartTime = true ∧ doorTime = false ∧ chartPlace = false) ∨
        (chartPlace = true ∧ doorTime = true ∧ chartTime = false ∧ doorPlace = false))) ∧
      ((doorPlace = false ∧ chartPlace = false) ∨
       (doorTime = false ∧ chartTime = false) → together = false ∧ fields = false) := by intro doorPlace; cases doorPlace <;> decide

--@ 1739 1886 1907 | 第.239(C)(1)项以可解除条件为判断，第.563(A)项则使用不能解除。已具备条件但尚未行使许可的案件，若误以实际解除代替资格，两项文字适用会同时反转 | 限同一医院内、同属(C)(1)与.563所述治疗类别。资格与实际解除由专业人员及机关独立确认，实际解除蕴含已具备条件。只比较.239(C)列举的一般警示例外和.563专门义务的主体门，排除.239(B)可疑.242转引，不推任何实际豁免或临床许可。
theorem releaseEligibilityIsNotExercise :
    ∀ eligible acted : Bool,
      let generalException := eligible
      let specialCoverage := !eligible
      (acted = true → eligible = true) →
      (generalException = true → specialCoverage = false) ∧
      ((generalException ≠ acted ∨ specialCoverage ≠ !acted) ↔
        eligible = true ∧ acted = false) ∧
      ((generalException ≠ acted ∧ specialCoverage ≠ !acted) ↔
        eligible = true ∧ acted = false) := by decide

--@ 1738 1739 1740 | 房间层的一般告知与登记人逐台明示是两个对象。.239(E)只限所列诊断用途本身，不能消去另一独立房间事由，更不能一并消去.240(C)的逐件告知 | 已确认属于(E)明列的用途且逐台规则适用，other为经专门认定的另一.238独立区域告知义务，posted与marked分别指房间和各件均已合式告知。不推实际设备资格和其他例外。
theorem roomAndObjectAreSeparate :
    ∀ other posted marked : Bool,
      let room := !other || posted
      let proper := room && marked
      (room = true ∧ proper = false ↔ marked = false ∧
        (other = false ∨ posted = true)) ∧
      (marked = true ∧ proper = false ↔
        marked = true ∧ other = true ∧ posted = false) ∧
      ((∀ warning : Bool, ((!other || warning) && marked) = marked) ↔
        other = false ∨ marked = false) := by decide

--@ 1737 1738 1940 | 特别告知条款可用意思相同的措辞，但保留符号、醒目程度和另有的一般告知要求。误把相似措辞的弹性扩大到符号会多放；反之把原词当唯一表达会误拒同义警示 | 仅审.604(C)文字要件。exact或similar为该专门文字合格。general表另有.238时也已满足，symbol为符合.237或经批准的等效符号；醒目与酌情补充信息均另核。未从特别措辞倒推一般条也可任意改写。
theorem theWordsAndTheSymbol :
    ∀ exact similar symbol conspicuous general : Bool,
      let other := conspicuous && general
      let proper := other && symbol && (exact || similar)
      let loose := other && ((symbol && exact) || similar)
      let strict := other && symbol && exact
      (proper = true ∧ strict = false ↔
        other = true ∧ symbol = true ∧ similar = true ∧ exact = false) ∧
      (loose = true ∧ proper = false ↔
        other = true ∧ similar = true ∧ symbol = false) ∧
      (strict = true → proper = true) ∧ (proper = true → loose = true) := by intro exact similar; cases exact <;> cases similar <;> decide

--@ 1737 1738 1740 | 一般补充信息按适当性提出，既不能替代必要标识，也不要求一律附在同一张牌上。把可邻近告知错限为牌面本身，恰在基础完整、需补充、仅就近另示时误拒 | 固定.238所引必备区域标识和.240(A)所引必备标签，均不在列明免除范围内。base表示两处一般内容已齐。needed为主管方对额外信息适当性的判断。on与near按对全部相关处所分别满足读取。
theorem extraNoticeIsSupplementary :
    ∀ base needed on near : Bool,
      let proper := base && (!needed || on || near)
      let strict := base && (!needed || on)
      let substitute := base || (needed && (on || near))
      (proper = true ∧ strict = false ↔
        base = true ∧ needed = true ∧ on = false ∧ near = true) ∧
      (substitute = true ∧ proper = false ↔
        needed = true ∧ ((base = false ∧ (on = true ∨ near = true)) ∨
        (base = true ∧ on = false ∧ near = false))) ∧
      (needed = false → proper = base) := by intro base; cases base <;> decide

--@ 1939 | 一份申请列出两个已评估对象。给出一个理由或总共给出两段理由，都不保证逐项有可对应的说明。只在每项均有说明、其余法定文书齐全时达到这一完整性门 | 仅审.603(A)申请文书，不讨论技术条件或审批结果。identified表示两个实际评估对象均列明。first和second分别表示有可归属理由，允许一份说明同时涵盖两项。rest为其他整组说明齐备。
theorem eachReasonMustMatch :
    ∀ identified first second rest : Bool,
      let complete := identified && first && second && rest
      let single := identified && (first || second) && rest
      (single = true ∧ complete = false ↔
        identified = true ∧ rest = true ∧ first ≠ second) ∧
      ((first && second) = true ∧ complete = false ↔
        first = true ∧ second = true ∧ (identified = false ∨ rest = false)) ∧
      ((∀ a b : Bool, (identified && (a || b) && rest) =
         (identified && a && b && rest)) ↔ identified = false ∨ rest = false) := by intro identified; cases identified <;> decide

--@ 1890 1893 1895 1899 | 若.556按已具有该项授权读取，.551(B)已接受该授权且满足被引第7目的组合。于此读法，再把该组合列作.544(B)(2)和.547(B)(2)的备选，对全部资格判断均无增加。把末项上提到两分支则可能排掉独立符合.551的医师 | 固定已具授权用户身份的医师，排除.528与其他特殊路径。independent为经.551其他路径已合格，active为依.556授权且资格另核，item为.551(C)(1)(b)7.，equivalent仅指.551(B)承认的等值认定。仅比资格文义。
theorem qualificationAbsorption :
    ∀ independent active item equivalent : Bool,
      let viaB := active && (item || equivalent)
      let first := independent || viaB
      let extra := active && item
      let split := first || extra
      let outer := (first || active) && item
      split = first ∧
      (outer = true → split = true) ∧
      (split = true ∧ outer = false ↔
        item = false ∧ (independent = true ∨ (active = true ∧ equivalent = true))) := by intro independent; cases independent <;> decide

--@ 1890 1893 1895 1896 1899 | 若把符合.556资格与已经依.556取得授权分开，备选项增加结果必须同时具备资格、满足第7目、尚无该种授权且无独立.551路径。.552(B)省去末项又有另一差集 | 比较不同领域同一医师的资格文字，不假设一次活动同时适用。authorized为已按.556获授权，eligible仅为相应资格已核定。排除.528特殊途径，假设授权蕴含资格。医师已另有授权用户身份。未断言现实存在仅符合资格而未取得该授权的人。
theorem eligibilityIsNotActualAuthorization :
    ∀ independent authorized eligible item equivalent : Bool,
      let first := independent || (authorized && (item || equivalent))
      let qualified := first || (eligible && item)
      let broader := first || eligible
      (authorized = true → eligible = true) →
      (qualified = true ∧ first = false ↔
        eligible = true ∧ item = true ∧ authorized = false ∧ independent = false) ∧
      (broader = true ∧ qualified = false ↔
        eligible = true ∧ item = false ∧ independent = false ∧
        (authorized = false ∨ equivalent = false)) ∧
      ((∀ evidence : Bool, (independent || (authorized && (evidence || equivalent)) ||
          (eligible && evidence)) = (independent || (authorized && (evidence || equivalent)))) ↔
        eligible = false ∨ authorized = true ∨ independent = true) := by intro independent authorized; cases independent <;> cases authorized <;> decide

--@ 1890 1893 1895 1899 | 存在独立认可路径或共同前提未满足时，两种括号口径的差异不改变最终结果。完整比较时，差异只在其余条件齐备、无独立资格、满足.551却未满足所引第7目时出现 | first为完整.551路径，active为已依.556授权，item为引文所列要求。other为在该档案上确有法律效力的另一完整途径，须逐件另认，不推定.528一概满足。shared包含其余共同限制，不把括号判断当作充分许可。
theorem independentExceptionAndGrouping :
    ∀ first active item shared other : Bool,
      let split := shared && (other || first || (active && item))
      let outer := shared && (other || ((first || active) && item))
      (outer = true → split = true) ∧
      (split = true ∧ outer = false ↔
        shared = true ∧ other = false ∧ first = true ∧ item = false) ∧
      ((∀ sh : Bool, (sh && (other || first || (active && item))) =
          (sh && (other || ((first || active) && item)))) ↔
        other = true ∨ first = false ∨ item = true) := by intro first active; cases first <;> cases active <;> decide

--@ 1868 1890 1893 1896 | 指定药师和医师是两种监督资格路径。把两者改成必须兼有会漏掉只满足一条路径的文书。另有在场规则时，不能以一般联络条件取代人员在场 | 分别按三款(B)取受监督人员的法定关系。pharmacist和physician为对应完整资格，可能是不同监督者。general是一般联络要求已核定，strict为明确另有亲自在场的条件。申请者已另审.519(D)责任。只问人员文书。
theorem supervisedQualification :
    ∀ pharmacist physician general strict present : Bool,
      let qualifying := pharmacist || physician
      let attention := if strict then present else general
      let proper := qualifying && attention
      let narrowed := pharmacist && physician && attention
      (proper = true ∧ narrowed = false ↔ attention = true ∧ pharmacist ≠ physician) ∧
      ((qualifying && general) = true ∧ proper = false ↔
        qualifying = true ∧ general = true ∧ strict = true ∧ present = false) ∧
      ((∀ onsite : Bool, (qualifying && (if strict then onsite else general)) =
          (qualifying && general)) ↔ strict = false ∨ qualifying = false) := by intro pharmacist physician; cases pharmacist <;> cases physician <;> decide

--@ 1872 1903 1913 1915 | 三组研究文件均明指.523(A)。仅有.523(B)的普通文书不能单独满足该转引。联邦申请还须区分已获接受和持续有效两个事实，缺其一不能据其余文书推定该研究条件已满足 | 分别就.559(B)、.568(C)、.570(A)(2)及(B)(2)的文书交集比较。direct为(A)要求含认可的等值路径全部满足，alternative为(B)路径独立成立。active与accepted表示联邦申请状态，未认定两者可任意变化。仅查交叉引用的文件条件，未认定任何活动授权。
theorem researchReferencesAreNarrower :
    ∀ direct alternative active accepted : Bool,
      let pathway := direct && active && accepted
      let expanded := (direct || alternative) && active && accepted
      let pending := direct && (active || accepted)
      (expanded = true ∧ pathway = false ↔
        direct = false ∧ alternative = true ∧ active = true ∧ accepted = true) ∧
      (pending = true ∧ pathway = false ↔
        direct = true ∧ active ≠ accepted) ∧
      ((∀ b : Bool, ((direct || b) && active && accepted) = pathway) ↔
        direct = true ∨ active = false ∨ accepted = false) := by intro direct; cases direct <;> decide

--@ 1903 1913 1915 | 登记核准、使用类别是否逐项列明及附带条件是不同问题。两类对象均须核准时，错误地只核其一会多放，仅以缺逐项列明而拒绝又会扩大限制 | 限.568(B)，并对照.559(A)与.570(B)(1)中同样区分已核准与逐项列明的文字。one和two为.568(B)两个对象分别核准。conditions为所列全部条件已由外部核实。排除研究分支和.570(A)另行要求，只比较文书效力。
theorem registryAndExplicitListing :
    ∀ one two listed conditions : Bool,
      let approved := one && two && conditions
      let listOnly := approved && listed
      let single := (one || two) && conditions
      (approved = true ∧ listOnly = false ↔
        one = true ∧ two = true ∧ conditions = true ∧ listed = false) ∧
      (single = true ∧ approved = false ↔ conditions = true ∧ one ≠ two) ∧
      (listed = true ∧ approved = false ↔
        listed = true ∧ (one = false ∨ two = false ∨ conditions = false)) := by intro one; cases one <;> decide

--@ 1919 1868 | 在.574(F)(1)的两个阶段，人员到场及可联系性的资格文字不同。将后一阶段的替代人员身份复制到前一阶段，会把不具医师身份的人也当成可接受。另款明示全程在场时，单独联络事实不足 | 仅审法律角色。固定授权医学物理师在各段均满足要求。authorized为另有直接授权人员满足前段，proxy为受监督且各项培训已另核的另一人员。reachable为一般联络条件另核通过。present为第(1)项开始时在场，throughout为第(3)项另一范围内持续在场。只比较候选条件，分别另核活动类别和人员资质。排除技术操作。
theorem presenceAndAvailability :
    ∀ authorized proxy doctor present reachable throughout : Bool,
      let early := authorized || (proxy && doctor && present)
      let broad := authorized || (proxy && present)
      let allTime := reachable && throughout
      (broad = true ∧ early = false ↔
        authorized = false ∧ proxy = true ∧ doctor = false ∧ present = true) ∧
      (reachable = true ∧ allTime = false ↔
        reachable = true ∧ throughout = false) ∧
      ((∀ physician : Bool, (authorized || (proxy && physician && present)) = broad) ↔
        authorized = true ∨ proxy = false ∨ present = false) := by intro authorized proxy doctor; cases authorized <;> cases proxy <;> cases doctor <;> decide

--@ 1619 1784 1786 1796 1817 | 把.367全句的主体、两类应测事件、每份记录与各自制作后三年的连续保有联立。审计失败当且仅当有范围内主体、某次已做的法定测试及一种见证，即该次完全无对应记录，或有一份应留记录在其保有区间的某一时点缺失 | 固定同一主体和同一常设场所。part为.301业务适用，excluded为.303已核排除。测试索引限已经实施的事件，mandated另查.319，covered文件排除自愿复本。made和limit分别为外部日历确定的制作日及三周年，区间左闭右开，未建模漏测责任、档案形成期限、其他更长期限和记录质量。
theorem retentionAuditAsCounterexample (licensed registered required part excluded : Bool)
    (mandated alarm entrance : Nat → Bool) (covered : Nat → Nat → Bool)
    (made limit : Nat → Nat) (available : Nat → Nat → Bool) :
    let subject := (licensed = true ∨ (registered = true ∧ required = true)) ∧
      part = true ∧ excluded = false
    let test := fun i => mandated i = true ∧ (alarm i = true ∨ entrance i = true)
    let kept := fun r => ∀ day, made r ≤ day → day < limit r → available r day = true
    let complies := subject → ∀ i, test i →
      (∃ r, covered i r = true) ∧ ∀ r, covered i r = true → kept r
    let defect := ∃ i, test i ∧
      ((∀ r, covered i r = false) ∨
       (∃ r day, covered i r = true ∧ made r ≤ day ∧ day < limit r ∧ available r day = false))
    (¬complies ↔ subject ∧ defect) ∧ (¬subject → complies) := by
  classical
  intro subject test kept complies defect
  constructor
  · constructor
    · intro fail
      have scope : subject := by
        by_cases h : subject
        · exact h
        · exact False.elim (fail (fun s => False.elim (h s)))
      refine ⟨scope,?_⟩
      by_cases h : defect
      · exact h
      exfalso
      apply fail
      intro _ i selected
      constructor
      · by_cases r : ∃ r, covered i r = true
        · exact r
        apply False.elim
        apply h
        refine ⟨i,selected,Or.inl ?_⟩
        intro j
        cases e : covered i j with
        | false => rfl
        | true => exact False.elim (r ⟨j,e⟩)
      · intro j link day lower upper
        cases e : available j day with
        | false => exact False.elim (h ⟨i,selected,.inr ⟨j,day,link,lower,upper,e⟩⟩)
        | true => rfl
    · rintro ⟨scope,i,selected,bad⟩ ok
      obtain ⟨existsRecord,continuous⟩ := ok scope i selected
      rcases bad with missing | ⟨r,day,link,lo,hi,gone⟩
      · obtain ⟨r,e⟩ := existsRecord
        cases e.symm.trans (missing r)
      · cases (continuous r link day lo hi).symm.trans gone
  · exact fun h s => False.elim (h s)

--@ 1619 1716 1720 1721 | 成年与未成年两组以18周岁为界。错误用超过18周岁才算成年，只在恰满18岁且两项年度认定不同的档案改变结果。把适用比例条引回成人规则，不会同时引入限成年人的另行授权路径 | 只比较同一时点年龄，排除跨年生日。ordinary及minor为相同事实按两套标准分别独立审定的年度结果。special只表示.216其他前提成立，不表明已获准。未提供实际剂量或测算。
theorem workerAgeBoundary (age : Nat) (ordinary minor special : Bool) :
    let atEighteen := if 18 ≤ age then ordinary else minor
    let pastEighteen := if 18 < age then ordinary else minor
    let adultOnly := 18 ≤ age ∧ special = true
    (atEighteen ≠ pastEighteen ↔ age = 18 ∧ ordinary ≠ minor) ∧
    ((special = true ∧ ¬adultOnly) ↔ age ≤ 17 ∧ special = true) ∧
    (age < 18 → ¬adultOnly) := by
  cases ordinary <;> cases minor <;> cases special <;> simp <;> omega

--@ 1619 1721 1727 | 年度标准和个体监测门是两类行政判断。若两分支都将18岁落入未成年栏，两项合并结果改变恰在18周岁且至少一项分类判断有差异。若只错一个分支，另一项可能掩盖变化 | 监测义务按.226(A)两年龄分组，adultMonitor和minorMonitor各为相应年龄档另核的监测合规结论，年度标准也独立外部核定。两项相与只作假想档案汇总。仅核年龄路由，已排除其他独立监测事由。未从达到年度标准推断是否需要监测或任何安全结论。
theorem ageAndIndividualReview (age : Nat) (adultYear minorYear adultMonitor minorMonitor : Bool) :
    let full := if 18 ≤ age then (adultYear, adultMonitor) else (minorYear, minorMonitor)
    let wrong := if 18 < age then (adultYear, adultMonitor) else (minorYear, minorMonitor)
    (full ≠ wrong ↔ age = 18 ∧ (adultYear ≠ minorYear ∨ adultMonitor ≠ minorMonitor)) ∧
    (age = 18 → ((adultYear && adultMonitor) ≠ (minorYear && adultMonitor) ↔
       (adultYear ≠ minorYear ∧ adultMonitor = true))) := by
  constructor
  · split <;> split <;> simp <;> grind
  · intro _
    cases adultMonitor <;> simp

--@ 1962 1969 | 不要求具备某类完整操作员资格时，被保留的两个培训要求仍分别作用。若把不要求资格误作全免，恰会漏掉缺少至少一项培训的人员。年度复核允许口试，不能仅因缺书面考试而判未考 | 只限.685(C)点名的非操作员角色。first及second为.671(F)(G)相应完整培训，oral和written为(G)本年度合式复测，其他前提独立满足。资格是否具备不替代保留的培训与年度复测。
theorem trainingSurvivesProfessionalException :
    ∀ qualified first second oral written : Bool,
      let trained := first && second
      let checked := trained && (oral || written)
      let excuse := !qualified || trained
      (excuse = true ∧ trained = false ↔
        qualified = false ∧ (first = false ∨ second = false)) ∧
      (checked = true ∧ (trained && written) = false ↔
        first = true ∧ second = true ∧ oral = true ∧ written = false) ∧
      (trained = true ∧ checked = false ↔
        trained = true ∧ oral = false ∧ written = false) := by intro qualified first; cases qualified <;> cases first <;> decide

--@ 2094 2098 | 指定雇员可承担列举的监督任务，不因此直接成为合资格监督员。满足现场职责人员与满足监督员本人在场由不同身份约束，跨人合并会错误放行 | 只核.951(A)(B)两项均已独立触发且无离场例外。qualified为.931(A)明确要求的监督员资质，present为该人亲自在场，personally与delegated分别为其本人履行及另一位在场获指定员工履行。未以附录纠正原印20.960。
theorem designationDoesNotConferTitle :
    ∀ qualified present personally delegated : Bool,
      let office := qualified && present
      let original := office && (personally || delegated)
      let substitute := (office && personally) || delegated
      (original = true → substitute = true) ∧
      (substitute = true ∧ original = false ↔
        delegated = true ∧ (qualified = false ∨ present = false)) ∧
      (original = true ∧ (office && personally) = false ↔
        qualified = true ∧ present = true ∧ personally = false ∧ delegated = true) := by intro qualified; cases qualified <;> decide

--@ 1998 1999 2001 2002 | 承运人定义同时含普通、合同和私人类型。符合.775(B)者与.776(A)所指未豁免者无法在同一受审活动同时成立。将定义直接当作豁免会错及私人或不具备外部监管及业务范围条件者 | 仅对.772的陆路主体进行法规分流，common为普通或合同承运人，否则为私人承运人。federal表示已独立确认适用所列外部监管，ordinary须属其日常为他人承运或相应仓储事项。排除其他豁免及机关另行决定。other为(A)的其他要件，privateFile仅标(B)资格审查，未据此判断许可。
theorem carrierIsNotOneStatus :
    ∀ common federal ordinary other : Bool,
      let exempt := common && federal && ordinary
      let reviewA := common && ordinary && !exempt && other
      let privateFile := !common
      (exempt = true → reviewA = false ∧ privateFile = false) ∧
      (reviewA = true ↔
        common = true ∧ ordinary = true ∧ other = true ∧ federal = false) ∧
      (exempt = false ↔ common = false ∨ federal = false ∨ ordinary = false) ∧
      ((exempt || reviewA || privateFile) = false ↔
        common = true ∧ (ordinary = false ∨ (other = false ∧ federal = false))) := by intro common; cases common <;> decide

--@ 1998 2001 2002 | 把明确限于承运活动的.776(C)效果按人员整体推广，会同时误及同一人另一独立业务。只把保留义务理解成尚无该人员身份也会误分类 | 限定同一主体两份业务分类，status表示在相关范围已有.776(A)或(B)身份。first和second为各档属于该身份下承运事实。仅审.776(C)对其列举两部分的范围，不并入.775(B)另一范围的独立豁免。
theorem activityIsNotAnEntity :
    ∀ status first second : Bool,
      let one := status && first
      let two := status && second
      (one ≠ two ↔ status = true ∧ first ≠ second) ∧
      ((one = status ∧ two = status) ↔
        status = false ∨ (first = true ∧ second = true)) ∧
      ((one || two) = true ∧ (one && two) = false ↔
        status = true ∧ first ≠ second) := by decide

--@ 1999 2004 2016 | 旧章所印一般许可于2008年10月1日到期。忽略终止条，仅核历史材料是否齐全，在到期后且没有另一依据时会多算一条可用依据。即使该项资料齐全，存在其他依据也能掩盖该错误对总体判断的影响 | 历史文本敏感性比较。date为合法日期YYYYMMDD整数，排除到期日当天。archive把既往批准、质量计划和其余必要手续全部作为外部确认事实，other为独立的另一许可或豁免依据。未使用混入的脚注，未核历史存续起日或推断当前业务合法。
theorem printedExpiryDate (date : Nat) (archive other : Bool) (boundary : date ≠ 20081001) :
    let limited := other = true ∨ (archive = true ∧ date < 20081001)
    let timeless := other = true ∨ archive = true
    (limited → timeless) ∧
    ((timeless ∧ ¬limited) ↔
      other = false ∧ archive = true ∧ date > 20081001) ∧
    (date > 20081001 → (limited ↔ other = true)) := by
  cases archive <;> cases other <;> simp <;> omega

--@ 2006 2007 2016 2017 | 两个一般许可分款均以机关批准的质量计划为必要前提。提交说明和委托执行均与取得批准分开。把已提交或已外包当作批准，且忽略主体责任，会放过哪些档案由两项条件决定 | 分属.781(B)或.782(B)的一份档案，固定质量计划制度适用，均排除.791(D)等其他路径。filed为提交计划说明，approved为已批准，responsible为持牌人持续担责并实际履行其余计划职责，delegated为已委托。条件通过不等于取得许可。
theorem programApprovalAndDelegation :
    ∀ filed approved responsible delegated : Bool,
      let proper := filed && approved && responsible
      let assumed := filed || delegated
      (proper = true → assumed = true) ∧
      (assumed = true ∧ proper = false ↔
        (filed = false ∧ delegated = true) ∨
        (filed = true ∧ (approved = false ∨ responsible = false))) ∧
      ((∀ contractor : Bool, (filed && approved && (responsible || contractor)) = proper)
        ↔ filed = false ∨ approved = false ∨ responsible = true) := by intro filed; cases filed <;> decide

--@ 2006 2007 2016 2019 | 原质量计划批准仍在档案内，不保证后来降低承诺的变更已获事前批准。不降低承诺的分支仍有24个月提交及变更记录要求。两类程序不能互相替代 | 固定合法原批准和相应计划持续义务，拟议事项已实际实施且首个相关报送周期届满。reduces为已认定降低承诺，prior含完整说明及实施前获批，periodic为适用周期内已合规报送。只比较文书义务。
theorem approvalDoesNotReplaceAChangeFile :
    ∀ reduces prior periodic retained : Bool,
      let current := if reduces then prior else periodic
      let proper := retained && current
      let mixed := retained && (prior || periodic)
      (proper = true → mixed = true) ∧
      (mixed = true ∧ proper = false ↔
        retained = true ∧ ((reduces = true ∧ prior = false ∧ periodic = true) ∨
          (reduces = false ∧ prior = true ∧ periodic = false))) ∧
      ((∀ change : Bool, (retained && (if change then prior else periodic)) = mixed)
        ↔ retained = false ∨ prior = periodic) := by intro reduces; cases reduces <;> decide

--@ 2006 2007 2022 | 同一审计领域，执行人员不得有直接责任，而复核管理层须有相应责任。若假设这里只有直接负责和完全无责任两类人员，将审计、复核合并给同一人会使条件不能同时成立 | 限两种许可均要求通过的质量制度，审计主体已受训，文书流程完整。假设在本例组织内管理责任等同该领域的直接责任，若管理职能属于间接责任则不能套用该结论。followUp包含已要求时的复查。
theorem auditIndependenceAndManagement :
    ∀ same auditorDirect managerResponsible indicated followUp : Bool,
      let separation := !auditorDirect && managerResponsible
      let valid := separation && (!indicated || followUp)
      (same = true → auditorDirect = managerResponsible) →
      (valid = true → same = false) ∧
      (separation = true ∧ valid = false ↔
        auditorDirect = false ∧ managerResponsible = true ∧
        indicated = true ∧ followUp = false) ∧
      ((∀ doReview : Bool, (separation && (!indicated || doReview)) = separation)
        ↔ separation = false ∨ indicated = false) := by intro same auditorDirect; cases same <;> cases auditorDirect <;> decide

--@ 1619 1796 1817 | 若.319五年从测试日算，.367三年比较三个终点，即制作月份的三周年、含当年的第三个合规年末、制作后满三个完整合规年的终点。三者合取五年门后对每个月的结果都一致，恰在制作于年初，或测试日不早于制作所在年年初之前十二个月时 | 仅检验三种假想计年方式的敏感性。固定每年一月一日开始，不启用.005允许的合规年变更。日历以各月首日为样本，yearStart为制档所在年首日的月序，shift为该档当年月偏移，tested为发生测试的月序。仅看同一普通记录期限，不确定五年应从何时起算，不主张可迟作、可处置，亦未认定.005改变.367的明示文义。
theorem yearReadingsAndOtherRetention (yearStart shift tested : Nat)
    (month : shift < 12) (order : tested ≤ yearStart + shift) :
    let baseline := tested + 60
    let included := max baseline (yearStart + 36)
    let anniversary := max baseline (yearStart + shift + 36)
    let complete := max baseline (yearStart + (if shift = 0 then 36 else 48))
    (included ≤ anniversary ∧ anniversary ≤ complete) ∧
    ((∀ day : Nat, ((included ≤ day) ↔ (anniversary ≤ day)) ∧
      ((anniversary ≤ day) ↔ (complete ≤ day))) ↔
       shift = 0 ∨ yearStart ≤ tested + 12) ∧
    (tested = yearStart + shift → included = baseline ∧
       anniversary = baseline ∧ complete = baseline) ∧
    (complete - included ≤ 12) := by
  intro baseline included anniversary complete
  have h : included ≤ anniversary ∧ anniversary ≤ complete ∧
      (included = complete ↔ shift = 0 ∨ yearStart ≤ tested + 12) ∧
      (tested = yearStart + shift → included = baseline ∧
        anniversary = baseline ∧ complete = baseline) ∧
      complete - included ≤ 12 := by
    dsimp [included,anniversary,complete,baseline]
    split <;> omega
  refine ⟨⟨h.1,h.2.1⟩,?_,h.2.2.2⟩
  constructor
  · intro all
    obtain ⟨a,b⟩ := all included
    exact h.2.2.1.mp (by omega)
  · intro either day
    have eq := h.2.2.1.mpr either
    omega

--@ 2025 2029 2031 | 把.813所列特定事项从一般转引中分离后，.811的公众结果与另外的努力义务都要检查。.801(H)仅在独立冲突成立时适用。从严若已由独立适用的一般规则赢出，遗漏.813例外的错误可能被掩盖 | 只审同一事项的法规分类。固定所有共同事项均已核定。ordinary为一般要求达到，publicResult为.811全部公众门已另核，releaseWork和exposureWork分别是法条分列的努力义务。separate是同一更严一般标准另有独立依据且已确定适用，不能据此反推实际冲突。非技术模型。
theorem specificReferenceAndStricterRules :
    ∀ specified ordinary publicResult releaseWork exposureWork separate : Bool,
      let particular := publicResult && releaseWork
      let directed := if specified then particular else ordinary
      let right := exposureWork && directed && (!separate || ordinary)
      let stacked := exposureWork && directed && ordinary
      (stacked = true → right = true) ∧
      (right = true ∧ stacked = false ↔ specified = true ∧
        exposureWork = true ∧ publicResult = true ∧ releaseWork = true ∧
        separate = false ∧ ordinary = false) ∧
      ((∀ standard : Bool, (exposureWork && (if specified then particular else standard) &&
          (!separate || standard)) = (exposureWork &&
          (if specified then particular else standard) && standard)) ↔
          specified = false ∨ exposureWork = false ∨ publicResult = false ∨
          releaseWork = false ∨ separate = true) := by intro specified ordinary publicResult; cases specified <;> cases ordinary <;> cases publicResult <;> decide

--@ 2027 2030 2062 | 同一关闭后的无授权普通活动进入者，.812保护时点按主动控制已经结束读取。将控制开始的移交日直接当作结束日，恰会多圈入二者之间且满足进入者及占用或接触条件的时点 | 固定一名主体的一次活动，假设进入和占用或接触在同一日，该日严格在关闭之后。handoff、removed是移交及主动控制移除后首个时点，移除另据事实核定，不从.871所指整个控制期终止推算。许可、术语和其他保护独立核定。仅讨论保护对象。
theorem transferIsNotRemoval (handoff removed day : Nat) (chronology : handoff ≤ removed)
    (authorized ordinary occupying contact : Bool) :
    let covered := authorized = false ∧ ordinary = true ∧ (occupying = true ∨ contact = true)
    let afterRemoval := fun whenAt : Nat => covered ∧ removed ≤ whenAt
    let afterTransfer := fun whenAt : Nat => covered ∧ handoff ≤ whenAt
    (afterRemoval day → afterTransfer day) ∧
    (afterTransfer day ∧ ¬afterRemoval day ↔ covered ∧ handoff ≤ day ∧ day < removed) ∧
    ((∀ whenAt, afterRemoval whenAt ↔ afterTransfer whenAt) ↔
        ¬covered ∨ handoff = removed) := by
  intro covered afterRemoval afterTransfer
  constructor
  · exact fun h => ⟨h.1, Nat.le_trans chronology h.2⟩
  constructor
  · constructor
    · rintro ⟨⟨inScope,here⟩,no⟩
      exact ⟨inScope, here, Nat.lt_of_not_ge (fun later => no ⟨inScope,later⟩)⟩
    · rintro ⟨inScope,here,early⟩
      exact ⟨⟨inScope,here⟩, fun h => Nat.not_le_of_gt early h.2⟩
  · constructor
    · intro all
      by_cases yes : covered
      · have before := ((all handoff).mpr ⟨yes, Nat.le_refl _⟩).2
        exact Or.inr (Nat.le_antisymm chronology before)
      · exact Or.inl yes
    · intro h whenAt
      dsimp [afterRemoval,afterTransfer]
      rcases h with no | eq
      · simp [no]
      · rw [eq]

--@ 2032 2058 2061 | 关闭许可中的.814保证指向关闭后观察维护和机构控制两个时期。移交时另须满足.811到.814。若只拿.814代替整个移交绩效审查，漏掉的是.814满足但其他目标至少一类未满足的案件 | 按阶段各审一份档案。early与late已分别核定长期稳定、切实可行限度及剩余照管的保证。laterFinding是移交时另核的.814事实，rest为.811至.813均符合。只比绩效要件，无其他要件已完成的推断。排除获准豁免。
theorem closureAndLicenseTransfer :
    ∀ early late laterFinding rest : Bool,
      let assurance := early && late
      let transfer := laterFinding && rest
      (early = true ∧ assurance = false ↔ early = true ∧ late = false) ∧
      (laterFinding = true ∧ transfer = false ↔ laterFinding = true ∧ rest = false) ∧
      (assurance ≠ transfer ↔
        (early = true ∧ late = true ∧ (laterFinding = false ∨ rest = false)) ∨
        (laterFinding = true ∧ rest = true ∧ (early = false ∨ late = false))) := by intro early; cases early <;> decide

--@ 2032 2058 | 消除长期主动维护需求附有切实可行限定。.814仍明列监视、监测或轻微照管。要求绝无剩余照管的假想审核，恰在仍有列举范围内照管且其他条件已满足时拒绝；只看稳定则另有反向遗漏 | 只取关闭后其中一段期间，另一期间的.814保证已核，按.852(C)只比较这项保证成分。stable长期稳定，practicable已经达到切实可行的程度，listed表示剩余需求至多为明列类别，noneNeeded表示无任何剩余需求。固定无豁免。未判断法定保证的证据是否充分。
theorem stabilityAndResidualCare :
    ∀ stable practicable listed noneNeeded : Bool,
      let rule := stable && practicable && listed
      let zero := stable && practicable && noneNeeded
      (noneNeeded = true → listed = true) →
      (zero = true → rule = true) ∧
      (rule = true ∧ zero = false ↔
        stable = true ∧ practicable = true ∧ listed = true ∧ noneNeeded = false) ∧
      (stable = true ∧ rule = false ↔ stable = true ∧
        (practicable = false ∨ listed = false)) := by intro stable; cases stable <;> decide

--@ 2027 2033 2046 | 经营者须允许所在地社区参与特定规划。部门就年度报告举行公开会议的条件不同。非所在地社区若有其行政首长请求且仅有受影响或相邻一项资格，将两类理解为必须同时满足会使会议门从是变为否，而规划参与门不变 | 仅比.815(C)的经营者义务与.831(N)(2)的部门年度程序，假设两事由都在审查范围，无豁免，时间门另核。affected是已按报告认定且符合显著影响，neighbor是按普查的法定范围，二者均排除所在地。未判断哪种解释正确，亦非个人到会资格。
theorem planningAndReportMeeting :
    ∀ site affected neighbor requested : Bool,
      let plan := site
      let listed := site || (requested && !site && (affected || neighbor))
      let both := site || (requested && !site && affected && neighbor)
      (plan = true → both = true) ∧
      (both = true → listed = true) ∧
      (listed = true ∧ both = false ↔
        plan = false ∧ requested = true ∧ affected ≠ neighbor) ∧
      ((∀ decision : Bool, (site || (decision && !site && (affected || neighbor))) =
           (site || (decision && !site && affected && neighbor))) ↔
       site = true ∨ affected = neighbor) := by intro site; cases site <;> decide

--@ 2027 2033 2046 | 任取一组可行社区情景，观察经营者允许参与与部门召开年度会议两项义务。分列与交集两种读法各自的单项可能结果相同而二元联合结果不同时，情景组恰需含所在地、两项皆无、仅一类有请求三种，且不含已请求并同时属两类的其他社区 | 同一情景内两项义务对应同一社区。跨情景可变，四个标志表示各类情景能否出现。site为所在地，both为非所在地已请求且两类兼有，one为非所在地已请求仅一类，absent为其余非所在地情景。请求均由该社区行政首长提出。只审.815(C)与.831(N)(2)，不外推总权益。
theorem twoCommunityDuties :
    ∀ site both one absent : Bool,
      let listed := fun (p h : Bool) =>
        (site && p && h) || ((both || one) && !p && h) || (absent && !p && !h)
      let joint := fun (p h : Bool) =>
        (site && p && h) || (both && !p && h) || ((absent || one) && !p && !h)
      let samePlan := ∀ p, (∃ h, listed p h = true) ↔ (∃ h, joint p h = true)
      let sameHearing := ∀ h, (∃ p, listed p h = true) ↔ (∃ p, joint p h = true)
      let samePairs := ∀ p h, listed p h = true ↔ joint p h = true
      samePlan ∧
      (samePairs ↔ one = false ∨ (both = true ∧ absent = true)) ∧
      (samePlan ∧ sameHearing ∧ ¬samePairs ↔
        site = true ∧ both = false ∧ one = true ∧ absent = true) := by
  intro site both one absent
  cases site <;> cases both <;> cases one <;> cases absent <;>
    simp [Bool.forall_bool,Bool.exists_bool]

--@ 2027 2033 2046 | 所在地社区的规划参与机会、部门为该地官员和居民安排监测项目参与及培训，义务主体与可行性限定不同。若把后者的可行性限制搬到前者，给定其余履行时何时改变判断可以精确界定 | 只审身份及参与机会。固定同类活动均适用。把部门任务限为一个单独环节，假设全有或全无、没有部分可行状态。feasible为该环节可全部提供，provided为部门参与培训均已提供。allowed为经营者允许社区参与特定规划。排除豁免。
theorem agencyParticipantsAreDifferent :
    ∀ site feasible provided allowed : Bool,
      let agency := !site || !feasible || provided
      let duty := !site || allowed
      let diluted := !site || !feasible || allowed
      let both := duty && agency
      let projected := diluted && agency
      (projected = true ∧ both = false ↔
        site = true ∧ feasible = false ∧ allowed = false) ∧
      (duty = true ∧ agency = false ↔
        site = true ∧ allowed = true ∧ feasible = true ∧ provided = false) ∧
      ((∀ allowedInput : Bool, (agency && (!site || !feasible || allowedInput)) =
        (agency && (!site || allowedInput))) ↔ site = false ∨ feasible = true) := by intro site; cases site <;> decide

--@ 2033 2066 | 针对.815(C)规划参与机会的假定豁免，程序、受影响者和经营者权益的替代保障各自必要。五项认定全有仍不自动构成豁免。将可豁免等同已豁免，恰会在实体机会未给、替代条件齐备却未实际作出决定时改变这一项判定 | 仅测同一所在地社区的原参与条款，假设完整合法的豁免确可针对该条且实际发出并已生效才免原要求。others含(A)(B)(C)(E)全部，程序及两类权利均按(D)审查可提供的替代条件。替代义务本身另审，不断言有任何现实豁免。
theorem waiverCannotBePresumed :
    ∀ others process affected operator issued allowed : Bool,
      let review := others && process && affected && operator
      let effective := review && issued
      let strict := allowed || effective
      let inferred := allowed || review
      (inferred = true ∧ strict = false ↔
        others = true ∧ process = true ∧ affected = true ∧ operator = true ∧
        issued = false ∧ allowed = false) ∧
      ((others && process) = true ∧ review = false ↔
        others = true ∧ process = true ∧ (affected = false ∨ operator = false)) ∧
      ((∀ decision : Bool, (allowed || (review && decision)) = inferred) ↔
        review = false ∨ allowed = true) := by intro others process affected; cases others <;> cases process <;> cases affected <;> decide

--@ 2047 2053 | 合并.843(B)设置及适用性、.832(J)两项禁止用途。对原印310 CMR 41.27(b)的外部判断未知时，只要可见四条件有一失败，未知项无论取值均不能改变两条合取不满足的结果。全过时须保留未知，不可默认通过 | 限同一受规制设施和同一缓冲区，已确认适用且无豁免。area为法定区位及维持，capacity为.831所指要求已另核，received及stored分别为两类受限用途。外部转引依原印保持未知，未证实其版本或现行效力。只比较逻辑依赖，无场址判定。
theorem unknownReferenceAndIndependentProhibition :
    ∀ area capacity received stored : Bool,
      let locationGate := area && capacity
      let uses := !received && !stored
      let complies := fun external : Bool => locationGate && external && uses
      ((∀ answer, complies answer = false) ↔
         area = false ∨ capacity = false ∨ received = true ∨ stored = true) ∧
      (complies true ≠ complies false ↔
         area = true ∧ capacity = true ∧ received = false ∧ stored = false) ∧
      (complies true = false ∧ locationGate = true ↔
         locationGate = true ∧ (received = true ∨ stored = true)) ∧
      (¬∀ answer, complies answer = true) := by intro area; cases area <;> decide

--@ 2028 2033 2044 2047 | 处置许可的明文禁止与另列事前绩效保证分开。方法许可性都满足时，.815(B)整个期间的可行性及不损害其他目标仍可能未证。再把发证必要门推成主管发证义务，遗漏裁量 | 限同一个处置项目，.810(B)及.815(A)的两项要求取同一事实。feasibility是.815(B)整个期间均符合，closure含.832(B)设计与运营对关闭计划兼容及履行绩效目标，findings为.829其他所需先决与认定均成立。假定材料已充分反映上列事实，decision表示明示作出的许可决定。无豁免，不给出实际法律效力。
theorem futurePerformanceAndAuthority :
    ∀ retrievable monitorable feasibility closure findings decision : Bool,
      let opening := retrievable && monitorable
      let eligible := opening && feasibility && closure && findings
      let issued := eligible && decision
      (opening = true ∧ eligible = false ↔ retrievable = true ∧ monitorable = true ∧
        (feasibility = false ∨ closure = false ∨ findings = false)) ∧
      (eligible = true ∧ issued = false ↔
        opening = true ∧ feasibility = true ∧ closure = true ∧
        findings = true ∧ decision = false) ∧
      ((∀ exercise : Bool, (eligible && exercise) = eligible) ↔ eligible = false) := by intro retrievable monitorable feasibility; cases retrievable <;> cases monitorable <;> cases feasibility <;> decide

--@ 1723 1724 | 以同一申请者的现有身份审查.221(C)的申请资格与.222(C)的授权前提。仅为登记人或申请人也能通过前一身份审查，但只有持牌人且已另获批准才符合后一条件。把两个申请的批准混用会产生两个方向的差异 | 仅取两条明确列举的主体和文书，限同一当事人的不同事项，共同的其他前提另核。applicant含两类申请，firstGrant和secondGrant分别为两项决定，非技术结论。不据申请权推定已获准或身份合法。
theorem candidateIsNotALicensee :
    ∀ licensed registrant applicant firstGrant secondGrant : Bool,
      let mayFile := licensed || registrant || applicant
      let approved := licensed && secondGrant
      let swapped := licensed && firstGrant
      (approved = true → mayFile = true) ∧
      (mayFile = true ∧ licensed = false ↔
        licensed = false ∧ (registrant = true ∨ applicant = true)) ∧
      (approved ≠ swapped ↔ licensed = true ∧ firstGrant ≠ secondGrant) ∧
      ((∀ first : Bool, (licensed && first) = approved) ↔ licensed = false) := by intro licensed registrant; cases licensed <;> cases registrant <;> decide

--@ 1723 1724 | 预申请资料须包含必要性及预计期间，并另备两类法定资料。已经被许可或登记者的实际证明另有两种替代路径，均不能代替独立调查。若用两份程序里的一份通过替代另一份，档案差异有明确条件 | 固定同一主体处于两份文书各自适用的不同阶段。.221(C)(2)(3)外部核定为packet，.222(A)调查已完成为survey，.222(B)两路各自全部材料为one和two。仅审档案齐备，无实体结论。
theorem applicationAndEvidenceAreNotOne :
    ∀ need duration packet survey one two : Bool,
      let submission := need && duration && packet
      let showing := survey && (one || two)
      (submission = true ∧ showing = false ↔
        need = true ∧ duration = true ∧ packet = true ∧
          (survey = false ∨ (one = false ∧ two = false))) ∧
      (showing = true ∧ submission = false ↔
        survey = true ∧ (one = true ∨ two = true) ∧
        (need = false ∨ duration = false ∨ packet = false)) ∧
      ((submission && showing) = true ∧ (submission && survey && one && two) = false ↔
        submission = true ∧ survey = true ∧ one ≠ two) := by intro need duration packet; cases need <;> cases duration <;> cases packet <;> decide

--@ 1728 1729 | 当.227(D)的人员离开保障独立适用时，.228(A)末句对其新增要求的排除不使该保障消失。把局部排除解释成同时解除两层，恰在新增层排除且人员离开受阻时误判 | 只做文义辖域比较。.227(D)已经独立适用，其自有例外另核排除。special为.228(A)末句整项事实，extra为新增层履行。单列(B)对登记者的外部适用判定，假设(B)即使适用也仅影响新增层。两类事实是否实际可重叠未认定，不推出现实场所结论。
theorem personalProtectionDoesNotVanish :
    ∀ canLeave special registered external extra : Bool,
      let relieved := special || (registered && external)
      let limited := canLeave && (relieved || extra)
      let broad := relieved || (canLeave && extra)
      (limited = true → broad = true) ∧
      (broad = true ∧ limited = false ↔
        canLeave = false ∧ (special = true ∨ (registered = true ∧ external = true))) ∧
      ((∀ action : Bool, (canLeave && (relieved || action)) =
         (relieved || (canLeave && action))) ↔ canLeave = true ∨ relieved = false) := by intro canLeave special; cases canLeave <;> cases special <;> decide

--@ 1728 1730 | 两类替代请求的主体用语不同。只按已持牌或已登记的统一名单审核，会错过仅属于许可申请者的档案，也可能错收仅属登记人的档案。人员保护等效性另行审查 | 比较独立程序的文本，假设各自业务范围、特殊情形、可申请前提均已分别核定，未主张同一场合适用两款。.229中protection是已独立核定的等效要求，仅看资格及该要求，不把两项通过当作批准。
theorem applicantAndRegistrantInDistinctProceedings :
    ∀ licensed registered applicant protection : Bool,
      let first := licensed || registered
      let second := licensed || applicant
      let reviewed := second && protection
      (first ≠ second ↔ licensed = false ∧ registered ≠ applicant) ∧
      ((first && protection) ≠ reviewed ↔
        protection = true ∧ licensed = false ∧ registered ≠ applicant) ∧
      (second = true ∧ reviewed = false ↔
        (licensed = true ∨ applicant = true) ∧ protection = false) := by intro licensed; cases licensed <;> decide

--@ 1731 1732 | 一定程度可行与足以达到所指目标的可行性不能直接视为互补。在存在部分可行但不足以达到该目标的情形时，.231与.232(A)两层可能都需审查。若只审第一层，会漏掉第二层未满足的档案 | 固定同一持证人且两条范围已核。some表示.231的要求存在可行部分，sufficient表示.232(A)针对特定目标具有可行性，二者外部判断并假设充分可行蕴含部分可行。firstDone与secondDone是完整履行结果。仅审逻辑，不判断技术可行性或个案。
theorem partialPracticability :
    ∀ somePart sufficient firstDone secondDone : Bool,
      let first := !somePart || firstDone
      let second := sufficient || secondDone
      let joined := first && second
      let disjoint := if somePart then firstDone else secondDone
      (sufficient = true → somePart = true) →
      (joined = true → disjoint = true) ∧
      (disjoint = true ∧ joined = false ↔
        somePart = true ∧ sufficient = false ∧ firstDone = true ∧ secondDone = false) ∧
      ((∀ a b : Bool, ((!somePart || a) && (sufficient || b)) =
          (if somePart then a else b)) ↔ somePart = sufficient) := by intro somePart; cases somePart <;> decide

--@ 1750 1755 1757 | 在.258(A)明指的特定转移档案中，未归入低水平类别不能单独排除.256(B)(2)的清单记录、送交职责。收件方的特定许可又是另一事项。若按类别误删送件方两项职责，收件方本已不合格时会掩盖这一差异 | 仅审同一卷宗。假定.258(A)指明的转移情形、.256(B)(2)主体以及.251(B)(4)从他人收件事由均已另核，排除其他路径。classified为归入低水平类别的假想输入，documented与communicated为法定记录和交付另核，licensed为收件方持有所需许可。只核行政记录，不判断处置合法。
theorem oneFileOnEachSide :
    ∀ classified documented communicated licensed : Bool,
      let sender := documented && communicated
      let complete := sender && licensed
      let shortcut := (!classified || sender) && licensed
      (complete = true → shortcut = true) ∧
      (shortcut = true ∧ complete = false ↔
        classified = false ∧ licensed = true ∧
          (documented = false ∨ communicated = false)) ∧
      ((∀ writes sends : Bool,
        ((!classified || (writes && sends)) && licensed) = (writes && sends && licensed)) ↔
        classified = true ∨ licensed = false) := by intro classified; cases classified <;> decide

--@ 1751 1753 | 特别申请资料已含其他可能受影响设施情况，仍不等于主管明确批准。把完整申报当成已获批准，在没有独立直接依据、申请已齐而未获批准时恰好会多记一项 | 固定同一申请的行政档案。direct表示另有直接依据，.252只限尚未另获授权的程序。impacts为.252(C)资料，rest为该申请其余法定内容和主体已适格，granted是该项明确批准。以已批准必有完整档案为本例抽样条件。不判断实体授权范围。
theorem applicationIsNotSpecificApproval :
    ∀ direct impacts rest granted : Bool,
      let file := !direct && impacts && rest
      let complete := direct || file
      let actual := direct || granted
      (granted = true → file = true) →
      (actual = true → complete = true) ∧
      (complete = true ∧ actual = false ↔ direct = false ∧
        impacts = true ∧ rest = true ∧ granted = false) ∧
      ((∀ act : Bool, (act = true → file = true) →
        (direct || act) = complete) ↔
        direct = true ∨ impacts = false ∨ rest = false) := by intro direct; cases direct <;> decide

--@ 2077 2090 2095 | 依.903(C)提交合格概要可以与提交完整文书同样满足该项送件要求，但.926另用批准用语。若只认完整文书，会漏掉合格概要。若直接从送件推断已获批准，则可能多记 | 仅比较相应程序的文书。在.926适用性和场合另核后，full为.932完整文件，synopsis含提纲或摘要，content为已涵盖重要事项。approved为该程序已另获主管明确认可，样本内仅在送件齐全后才获批。未判定认可是否包含于其他许可决定。
theorem summaryIsNotAnApproval :
    ∀ full synopsis content approved : Bool,
      let file := full || (synopsis && content)
      (approved = true → file = true) →
      (file = true ∧ full = false ↔ full = false ∧ synopsis = true ∧ content = true) ∧
      (file = true ∧ approved = false ↔
        (full = true ∨ (synopsis = true ∧ content = true)) ∧ approved = false) ∧
      (approved = true ∧ full = false →
        synopsis = true ∧ content = true) ∧
      ((∀ quality : Bool, (full || (synopsis && quality)) = full) ↔
        full = true ∨ synopsis = false) := by intro full; cases full <;> decide

--@ 2077 2090 2095 2099 2100 | 特别程序获批后，同一期间分站与临时地点仍须各有相应程序文件可供检查。送件时允许的概要不自动是两地完整程序。只审曾有送件及批准，会遗漏至少一处文件不合要求的情景 | 仅限.926与.903(C)同一文件经审批且两地点在当日均应持有.932程序的情形，固定送件齐备。station和temporary表示当地保有或可用完整程序。same表示另有完整同版文件依法同时在两地满足要求，不能由已审批推定。未评价完整文件内容。
theorem summaryAndTwoCopies :
    ∀ approved station temporary same : Bool,
      let both := (station || same) && (temporary || same)
      let reviewed := approved && both
      (approved = true ∧ reviewed = false ↔
        approved = true ∧ same = false ∧ (station = false ∨ temporary = false)) ∧
      (reviewed = true ∧ (station && temporary) = false ↔
        approved = true ∧ same = true ∧ (station = false ∨ temporary = false)) ∧
      ((∀ common : Bool, (approved && (station || common) && (temporary || common)) =
          (approved && station && temporary)) ↔
        approved = false ∨ (station = true ∧ temporary = true)) := by intro approved; cases approved <;> decide

--@ 1745 1746 | 一般用途判断中的定量条件与尽量降低并考虑不利后果的要求相互独立。受限终止的(A)还列有净公共或环境损害证明。把该项证明当作一般用途判断的替代，恰会漏查另一独立条件 | 只比较.245及.246(A)明确列出的部分条件，未把.246(A)当成整个受限终止。limit为.245按适用范围且含指定饮用水来源的数值门另核，effort和considered为.245合理可行及损害考虑分别核定，net为按.246(A)所指进一步降低的净损害已证明，specific为受限条件下独立理由和所需考虑均具备。
theorem unrestrictedAndRestrictedFindings :
    ∀ limit effort considered net specific : Bool,
      let ordinary := limit && effort && considered
      let alternative := net || specific
      let merged := limit && ((effort && considered) || net)
      (merged = true ∧ ordinary = false ↔ limit = true ∧ net = true ∧
         (effort = false ∨ considered = false)) ∧
      (alternative = true ∧ (net && specific) = false ↔ net ≠ specific) ∧
      ((∀ harm : Bool, (limit && ((effort && considered) || harm)) = ordinary) ↔
        limit = false ∨ (effort = true ∧ considered = true)) := by intro limit effort; cases limit <;> cases effort <;> decide

--@ 1745 1747 1748 | 面对高于.245数值条件且.247另有要求均满足的备选申请，程序中的一般公众通知、另行征求适当机关意见、审查回应与机关批准仍不同。仅从已有决定和一般通知推断额外程序齐备，可能漏掉特定机关意见或审查环节 | 比较同一明确按.247提出的备选，不涉及数值测算。above为高于所列各门槛的替代条件，assured是.247(A)其余全部要件，publicNotice含计划已经提交且.248其他通知及公开评论均已完成，other表示另向合适机关征求意见，review为.247(B)完整考虑意见，approved为已取得明示决定。仅测档案完整性。
theorem alternateCriteriaAndComment :
    ∀ above assured publicNotice other review approved : Bool,
      let packet := above && assured && publicNotice && other && review
      let finalFile := packet && approved
      ((∀ extra : Bool, (above && assured && publicNotice && extra && review && approved) =
          (above && assured && publicNotice && review && approved)) ↔
          above = false ∨ assured = false ∨ publicNotice = false ∨
          review = false ∨ approved = false) ∧
      (packet = true ∧ finalFile = false ↔ packet = true ∧ approved = false) ∧
      ((above && assured && publicNotice && approved) = true ∧ finalFile = false ↔
         above = true ∧ assured = true ∧ publicNotice = true ∧ approved = true ∧
         (other = false ∨ review = false)) := by intro above assured publicNotice; cases above <;> cases assured <;> cases publicNotice <;> decide

--@ 1884 | 内件识别标记须有，外层标记的例外取决于同一内件标记可见。两件物品中只要任一内件可见就整体放行，会错及另一个内件标记被遮且无相应外层标记的组合 | 固定两件均适用条文的物品，每件各有外层且其内件标记本已合式。v和w分别指两个内件标记可见，x和y为各自外层合式，两件分别核对。不讨论技术处理。
theorem visibilityIsObjectSpecific :
    ∀ v w x y : Bool,
      let actual := (v || x) && (w || y)
      let pooled := v || w || (x && y)
      (actual = true → pooled = true) ∧
      (pooled = true ∧ actual = false ↔
        (v = true ∧ w = false ∧ y = false) ∨
        (w = true ∧ v = false ∧ x = false)) ∧
      ((∀ a b : Bool, ((v || a) && (w || b)) = (v || w || (a && b))) ↔ v = w) := by intro v; cases v <;> decide

--@ 1910 1930 | 两处定期标准分别指向具名标准或当期建议。若具名标准已满足，更新当期建议不改变这一路的判断。另一款验收清单另列适用时的(E)项，并不随定期标准通过而消失 | 固定两份不同范围的行政核验档案，仅比较文字。named为具名标准已另核，old与updated为同一档案对两版当期建议的外部判定，common为(A)至(D)等其余条件均齐，applies与met是.585(E)的适用与履行。未判断哪一版本生效、如何履行或.565无其他要求。
theorem incorporatedRecommendationAndSeparateItem :
    ∀ named old updated common applies met : Bool,
      let before := named || old
      let after := named || updated
      let listed := common && (!applies || met)
      (before ≠ after ↔ named = false ∧ old ≠ updated) ∧
      ((before && listed) ≠ (after && listed) ↔
         named = false ∧ old ≠ updated ∧ common = true ∧
         (applies = false ∨ met = true)) ∧
      ((after && common) = true ∧ (after && listed) = false ↔
         after = true ∧ common = true ∧ applies = true ∧ met = false) := by intro named old updated; cases named <;> cases old <;> cases updated <;> decide

--@ 2091 2092 2090 2101 | 两条分别使用封闭列举与一般适用扣除例外。将(A)分支里的.954报告与.926审批一并置为同一适用状态，会遗漏其中一类档案仍可能适用审批条款的差异。在(B)分支两类档案对这两个编号则一致 | 仅测对.926批准文书和.954书面报告两处的编号覆盖，不是行为许可。first真为.927，假为.928，两条不同对象的适用前提已分别另核。branch为各自(B)而非(A)。approvalCase、reportCase为下游条款各自另核的独立触发条件。未断言对象事实能同时满足。
theorem enumerationsAndExceptions :
    ∀ first branch approvalCase reportCase : Bool,
      let approval := (if first then branch else true) && approvalCase
      let report := branch && reportCase
      let uniform := branch && approvalCase
      (report = true ∧ approval = false ↔
        branch = true ∧ reportCase = true ∧ approvalCase = false) ∧
      (approval = true ∧ uniform = false ↔
        first = false ∧ branch = false ∧ approvalCase = true) ∧
      ((∀ request : Bool,
        ((if first then branch else true) && request) = (branch && request)) ↔
       first = true ∨ branch = true) := by intro first; cases first <;> decide
end MA.Licensing72.Licensing
#print axioms MA.Licensing72.Licensing.writtenWithdrawal
#print axioms MA.Licensing72.Licensing.declarationDoesNotMergeFiles
#print axioms MA.Licensing72.Licensing.deemingClauseHasAScope
#print axioms MA.Licensing72.Licensing.whoMustKeep
#print axioms MA.Licensing72.Licensing.whatCountsAsATest
#print axioms MA.Licensing72.Licensing.everyRequiredFile
#print axioms MA.Licensing72.Licensing.continuousCustody
#print axioms MA.Licensing72.Licensing.readableCopiesAndMedia
#print axioms MA.Licensing72.Licensing.completeElectronicRecord
#print axioms MA.Licensing72.Licensing.certifiedCabinetIsSeparate
#print axioms MA.Licensing72.Licensing.uncertainCommencement
#print axioms MA.Licensing72.Licensing.trainingPointerAndDuration
#print axioms MA.Licensing72.Licensing.whichClockForCurrentProcedures
#print axioms MA.Licensing72.Licensing.alarmAtSeparateLocation
#print axioms MA.Licensing72.Licensing.surveyPointerAtTwoSites
#print axioms MA.Licensing72.Licensing.parallelPointersDoNotCancel
#print axioms MA.Licensing72.Licensing.commonArchiveAndTwoStations
#print axioms MA.Licensing72.Licensing.coincidentTraineeAndAssistant
#print axioms MA.Licensing72.Licensing.noPoolingSupervisors
#print axioms MA.Licensing72.Licensing.secondPersonIsAnotherPerson
#print axioms MA.Licensing72.Licensing.procedureApprovalAndSpecificLicense
#print axioms MA.Licensing72.Licensing.nonInterchangeableLicenseTerms
#print axioms MA.Licensing72.Licensing.registrationIsCumulative
#print axioms MA.Licensing72.Licensing.professionalAndPersonnelFiles
#print axioms MA.Licensing72.Licensing.visitorCountAndArchive
#print axioms MA.Licensing72.Licensing.inspectionAndWorkerAccess
#print axioms MA.Licensing72.Licensing.writtenAndAvailable
#print axioms MA.Licensing72.Licensing.patientSpecificNotation
#print axioms MA.Licensing72.Licensing.splitVisitorFields
#print axioms MA.Licensing72.Licensing.releaseEligibilityIsNotExercise
#print axioms MA.Licensing72.Licensing.roomAndObjectAreSeparate
#print axioms MA.Licensing72.Licensing.theWordsAndTheSymbol
#print axioms MA.Licensing72.Licensing.extraNoticeIsSupplementary
#print axioms MA.Licensing72.Licensing.eachReasonMustMatch
#print axioms MA.Licensing72.Licensing.qualificationAbsorption
#print axioms MA.Licensing72.Licensing.eligibilityIsNotActualAuthorization
#print axioms MA.Licensing72.Licensing.independentExceptionAndGrouping
#print axioms MA.Licensing72.Licensing.supervisedQualification
#print axioms MA.Licensing72.Licensing.researchReferencesAreNarrower
#print axioms MA.Licensing72.Licensing.registryAndExplicitListing
#print axioms MA.Licensing72.Licensing.presenceAndAvailability
#print axioms MA.Licensing72.Licensing.retentionAuditAsCounterexample
#print axioms MA.Licensing72.Licensing.workerAgeBoundary
#print axioms MA.Licensing72.Licensing.ageAndIndividualReview
#print axioms MA.Licensing72.Licensing.trainingSurvivesProfessionalException
#print axioms MA.Licensing72.Licensing.designationDoesNotConferTitle
#print axioms MA.Licensing72.Licensing.carrierIsNotOneStatus
#print axioms MA.Licensing72.Licensing.activityIsNotAnEntity
#print axioms MA.Licensing72.Licensing.printedExpiryDate
#print axioms MA.Licensing72.Licensing.programApprovalAndDelegation
#print axioms MA.Licensing72.Licensing.approvalDoesNotReplaceAChangeFile
#print axioms MA.Licensing72.Licensing.auditIndependenceAndManagement
#print axioms MA.Licensing72.Licensing.yearReadingsAndOtherRetention
#print axioms MA.Licensing72.Licensing.specificReferenceAndStricterRules
#print axioms MA.Licensing72.Licensing.transferIsNotRemoval
#print axioms MA.Licensing72.Licensing.closureAndLicenseTransfer
#print axioms MA.Licensing72.Licensing.stabilityAndResidualCare
#print axioms MA.Licensing72.Licensing.planningAndReportMeeting
#print axioms MA.Licensing72.Licensing.twoCommunityDuties
#print axioms MA.Licensing72.Licensing.agencyParticipantsAreDifferent
#print axioms MA.Licensing72.Licensing.waiverCannotBePresumed
#print axioms MA.Licensing72.Licensing.unknownReferenceAndIndependentProhibition
#print axioms MA.Licensing72.Licensing.futurePerformanceAndAuthority
#print axioms MA.Licensing72.Licensing.candidateIsNotALicensee
#print axioms MA.Licensing72.Licensing.applicationAndEvidenceAreNotOne
#print axioms MA.Licensing72.Licensing.personalProtectionDoesNotVanish
#print axioms MA.Licensing72.Licensing.applicantAndRegistrantInDistinctProceedings
#print axioms MA.Licensing72.Licensing.partialPracticability
#print axioms MA.Licensing72.Licensing.oneFileOnEachSide
#print axioms MA.Licensing72.Licensing.applicationIsNotSpecificApproval
#print axioms MA.Licensing72.Licensing.summaryIsNotAnApproval
#print axioms MA.Licensing72.Licensing.summaryAndTwoCopies
#print axioms MA.Licensing72.Licensing.unrestrictedAndRestrictedFindings
#print axioms MA.Licensing72.Licensing.alternateCriteriaAndComment
#print axioms MA.Licensing72.Licensing.visibilityIsObjectSpecific
#print axioms MA.Licensing72.Licensing.incorporatedRecommendationAndSeparateItem
#print axioms MA.Licensing72.Licensing.enumerationsAndExceptions
