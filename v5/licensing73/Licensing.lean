import Std
namespace MA.Licensing73.Licensing
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter4/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleX/Chapter66/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111H/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151B/Section4
-- https://www.mass.gov/regulations/105-CMR-12000-the-control-of-radiation

--@ 2068 2070 2071 2072 31991 | 不需本部门营业许可却需进入本部门许可设施的申请人须另核年度文件。主管机关对该类已提交文件的评价明引.895。若把目标条从评价范围抹去，恰在本就在范围内且唯一未审的是该条必含活动时把审查错判完整。法定评价项目与实际批准分开。 | 限.893定义下单一对象的.896(D)(E)路径。subject为.891(B)主体，excluded为本件材料确落入(C)排除。unlicensed指依法不需该许可，access为需进入定义内设施，二者与是否实际持照不同。other为其余.895到.897适用项目已审，core为已核.895(F)所指§13必含内容。固定已有提交。只审是否逐项评价，不推断准予。
theorem reviewD :
    ∀ subject excluded unlicensed access other core : Bool,
      let covered := subject && !excluded && unlicensed && access
      let evaluated := !covered || (other && core)
      let shortened := !covered || other
      (evaluated = true → shortened = true) ∧
      (shortened ≠ evaluated ↔ subject = true ∧ excluded = false ∧
        unlicensed = true ∧ access = true ∧ other = true ∧ core = false) ∧
      ((∀ item, (!covered || (other && item)) = shortened) ↔
        covered = false ∨ other = false) := by intro subject excluded unlicensed; cases subject <;> cases excluded <;> cases unlicensed <;> decide

--@ 2071 2072 2073 31991 | 必含的审查项目与许可机关是否批准有别。应当评价全部机会、在可能时评价替代目标，与把建议的零产出目标强作发证条件，给出不同筛查结论。审批已作出时，也不能因建议未达而删除发证后件。 | 限定.896(D)已提交计划，.896(E)的发证条件只按外部认定的有效批准。base含.897的独立计划要求及§13所列机会审查，possible为.895(F)末项适用，reviewed为已评价该目标，zero为事实上达建议指标。仅作评价清单，不认定审全即获准、未审全必不准或可以省略其他要求。
theorem reviewAndGrant :
    ∀ base possible reviewed zero approved : Bool,
      let audited := base && (!possible || reviewed)
      let overStrict := audited && zero
      let issueDuty := approved
      let mistaken := overStrict && approved
      (audited ≠ overStrict ↔ base = true ∧ (possible = false ∨ reviewed = true) ∧ zero = false) ∧
      (issueDuty ≠ mistaken ↔ approved = true ∧
        (base = false ∨ (possible = true ∧ reviewed = false) ∨ zero = false)) ∧
      (approved = true → audited = true → (issueDuty ≠ mistaken ↔ zero = false)) := by intro base possible; cases base <;> cases possible <;> decide

--@ 2072 2073 | 最高负责人批准和经其指定者批准为不同路径。机构计划已通过内部签署和责任分配，仍不等于卫生部门批准。仅凭内部签署推断机关批准会多报发证义务，只认最高负责人亲签又会漏报已获机关批准的合格代签档案。 | 仅取需要详细计划且已交.896(D)审查的机构。leader、delegate为各自有效批准，assigned为已向个人或小组分配责任，schedule为有实施时间表承诺，其余计划条件固定。agency为对本项已实际有效核准。内部文件与机关决定按不同证据输入，未宣称任一缺件时能合法批准。
theorem policySigners :
    ∀ leader delegate assigned schedule agency : Bool,
      let plan := (leader || delegate) && assigned && schedule
      let chief := leader && assigned && schedule
      (plan ≠ chief ↔ leader = false ∧ delegate = true ∧ assigned = true ∧ schedule = true) ∧
      (plan = true ∧ agency = false ↔
        (leader = true ∨ delegate = true) ∧ assigned = true ∧ schedule = true ∧ agency = false) ∧
      (agency = true ∧ chief = false ∧ plan = true ↔
        agency = true ∧ leader = false ∧ delegate = true ∧ assigned = true ∧ schedule = true) := by intro leader delegate; cases leader <;> cases delegate <;> decide

--@ 2068 2071 2072 2073 31991 | 州法要求主管机关通过规则要求拟定并实施计划。将这里的计划直接等同.896(B)详细计划会抹去哪一类差异，可以按年度门槛精确定位。普通说明书和详细计划的适用不能靠.895(C)的建议目标替换。 | 仅审已在.891范围内的单一产生者。annual为全年非负整数立方英尺的限定样本，disposal表示独立认定需处置，review为已核.895(F)法定活动及其他共同项。detailed为另有符合.897的计划。比较强求详细计划和仅按(B)加此要求两种文书审核器。未断言一般计划等于说明书、.896(D)以外可核发证书或法条冲突。
theorem planThreshold (annual : Nat) (disposal review detailed : Bool) :
    let requires := 100 ≤ annual ∧ disposal = true
    let localCheck := review = true ∧ (requires → detailed = true)
    let strictCheck := review = true ∧ detailed = true
    (strictCheck → localCheck) ∧
    (localCheck ∧ ¬strictCheck ↔ review = true ∧ detailed = false ∧
      (annual ≤ 99 ∨ disposal = false)) ∧
    ((∀ docs : Bool, (review = true ∧ (requires → docs = true)) ↔
      (review = true ∧ docs = true)) ↔ review = false ∨ requires) := by
  by_cases h : 100 ≤ annual
  · cases disposal <;> cases review <;> cases detailed <;> simp [h, Bool.forall_bool] <;> omega
  · have ls : annual ≤ 99 := by omega
    cases disposal <;> cases review <;> cases detailed <;> simp [h,ls,Bool.forall_bool]

--@ 1835 35600 | 对一名有已知孕期需要的雇员，特定任务受限与整份工作不得安排不同。若另一项合法合理便利可提供且无过重负担，同时不分配该任务也不强迫休假就能满足这两项局部限制。把可选安排压成照旧分配或强制休假才会产生假性无解。 | 固定.408(C)(6)所指的孕期人员、适用本州151B的雇主及已明确的孕期需求。available为一项不涉及该任务、不移走资历更高雇员且当事人接受的合理工作调整，其他替代路径固定不存在。hardship为按法证成过重负担。只核任务排除和§4(1E)(a)(iv)，不推断所有其他用工决定均合法。
theorem roleOrLeave :
    ∀ available hardship : Bool,
      let alternative := available && !hardship
      let allowed := fun (assigned forced : Bool) => !assigned && (!forced || !alternative)
      let confined := fun assigned => allowed assigned (!assigned)
      (allowed false false = true) ∧
      ((¬ ∃ x, confined x = true) ↔ available = true ∧ hardship = false) ∧
      (alternative = true → ∀ assigned forced,
        allowed assigned forced = true ↔ assigned = false ∧ forced = false) := by decide

--@ 1835 35600 | 同一任务限制不自动排除一切录用可能。把满足全部核心职责误写成原样承担每一任务，将漏掉有适当调整、雇主无法证明过重负担且可在调整后胜任的情形。未实际拒聘或拒聘并非因受保护理由时，该错误不会改变本项拒聘筛查。 | 固定需要避免.408(C)(6)特定任务的孕期应聘者且排除不提供该便利也能胜任的情形。adjustment为已核合理且符合上述任务禁限的安排，able为按该安排仍胜任核心职能，reason为法定受保护理由导致，denial为实际拒聘。仅比较§4(1E)(a)(v)，不评价联邦法或裁判具体资格。
theorem jobChoice :
    ∀ denial reason adjustment able hardship : Bool,
      let qualified := adjustment && able && !hardship
      let restricted := denial && reason && qualified
      let originalOnly := false
      ((restricted ≠ originalOnly) ↔ denial = true ∧ reason = true ∧ adjustment = true ∧
        able = true ∧ hardship = false) ∧
      ((∀ eligible, (denial && reason && eligible && able && !hardship) = originalOnly) ↔
        denial = false ∨ reason = false ∨ able = false ∨ hardship = true) ∧
      (restricted = true → denial = true ∧ qualified = true) := by intro denial reason; cases denial <;> cases reason <;> decide

--@ 1835 35600 | 请求一项合规调整与拒绝另一项多余调整可以同时成立。既拒绝适当请求又强制接受另一项的两种问题互相独立。在强制接受这一项已有缺陷时，仅在拒绝请求本身亦有缺陷才会漏检前一项而不改变机构总判断。 | 固定.408(C)(6)特定任务禁限，雇员请求一项不含该任务的合理调整，确实不愿接受另一方案。needed为另一方案是否为履行核心职能所必要。denied为拒绝所请求方案，hardship单独审该请求。限§4(1E)(a)首句及(iii)。不假设资深者应被替换、特定安排必然合理或实际司法结论。
theorem offerVsCompulsion :
    ∀ denied hardship forced needed : Bool,
      let refusal := denied && !hardship
      let coercion := forced && !needed
      let either := refusal || coercion
      (either ≠ refusal ↔
        (denied = false ∨ hardship = true) ∧ forced = true ∧ needed = false) ∧
      (coercion = true → (either = refusal ↔ denied = true ∧ hardship = false)) ∧
      ((∀ issued, (refusal || (issued && !needed)) = refusal) ↔
        needed = true ∨ (denied = true ∧ hardship = false)) := by intro denied; cases denied <;> decide

--@ 1831 1835 1836 | 兽医机构针对特定交流要求的排除不得上提为一切义务豁免。按.404(I)所列的人用与已认证两个额外事实，确定该项持续符合责任。把机构标签直接当成只用于动物，会删去哪项持续责任可以与交流条款分开核。 | 只比较各款文字的适用触发。固定属于.404和.409所指类别，vet为.408(A)(10)适用，human为另已核人用事实，cert为.404(I)所指既有联邦认证。混合用途只是逻辑交叉测试，不断言可获得这种许可。无其他独立豁免。未核任何技术标准或提供操作建议。
theorem facilityScope :
    ∀ vet human cert : Bool,
      let communication := !vet
      let duty := human && cert
      let erased := communication && duty
      (duty ≠ erased ↔ vet = true ∧ human = true ∧ cert = true) ∧
      ((∀ certificate, (human && certificate) = (communication && human && certificate)) ↔
         vet = false ∨ human = false) ∧
      (communication = true ∧ duty = false ↔
         vet = false ∧ (human = false ∨ cert = false)) := by decide

--@ 1638 1835 1836 1840 | 将兽医机构的特定交流排除扩大到整个附录，会少查仍需审的非交流部分。反向漏掉这一排除，则只在其余必要材料均齐而某个相关交流项目未达到时造成误拒。 | 固定.024(A)已适用、无个别豁免、.409适用类别及.422(D)(4)明列情形。vet为.408(A)(10)适用，base为.422其余独立适用要求均齐，one和two分别为(D)(4)(c)及.409(B)(1)的交流项已满足。各项内容依外部审查。仅针对上述交叉条件，不把.410指引视作已解决。
theorem limitedCarveout :
    ∀ vet base one two : Bool,
      let full := base && (vet || (one && two))
      let broad := vet || (base && one && two)
      let narrow := base && one && two
      (broad = true ∧ full = false ↔ vet = true ∧ base = false) ∧
      (full = true ∧ narrow = false ↔ vet = true ∧ base = true ∧
        (one = false ∨ two = false)) ∧
      ((∀ a b, (base && (vet || (a && b))) = (base && a && b)) ↔
        vet = false ∨ base = false) := by intro vet; cases vet <;> decide

--@ 1638 1830 1839 1840 | 在.403印有.422附录B、.024印有.422附录C的情形，若独立适用的.024已要求附录C，按编号读.403会重复核C。改按字母另核B，两种读法只在其余项和C都通过而B不通过时改变合并文书结果。 | 假设两处均适用且无豁免。other为待审其余项目，B与C为不同清单的文书满足度。假定同时有.421明列的筛查项目申请材料可供比较。只比较交叉指引，不能由此推定普通装置申请人都负有.421义务。C按.422第333、334页另核，B按.421第332、333页另核，内部误指保持原印。
theorem twoLabels :
    ∀ other listB listC : Bool,
      let common := other && listC
      let number := common && listC
      let label := common && listB
      (label = true → number = true) ∧
      (number ≠ label ↔ other = true ∧ listC = true ∧ listB = false) ∧
      ((∀ c, (other && c && c) = (other && c && listB)) ↔
        other = false ∨ listB = true) := by decide

--@ 1638 1830 1839 1840 | 若某申请另依.421独立负有提交附录B材料义务，又依.024独立满足附录C审查，则.403所印的数字和字母歧义在合并审查中消失。若只核一个无独立B义务的申请，差异则可能重新出现。 | 独立B义务限依法提出.421所指单独筛查项目的同一申请人。只合并两份清单在手与否，基础审查固定，无特殊豁免。普通安装与筛查申请分别核定。没有改写.403所印交叉号。
theorem independentList :
    ∀ independentB listB listC : Bool,
      let prior := listC && (!independentB || listB)
      let byNumber := prior && listC
      let byLetter := prior && listB
      (byNumber ≠ byLetter ↔
        independentB = false ∧ listB = false ∧ listC = true) ∧
      ((∀ haveB haveC, (haveC && (!independentB || haveB) && haveC) =
        (haveC && (!independentB || haveB) && haveB)) ↔ independentB = true) := by decide

--@ 1832 1841 | 附录D从A至I共九个字母项，H下两种名称以或并列。若按每个名称分配一个索引，前八个字母正好占九个名称。把九个字母误当成只有九个名称会漏掉最后一项。只有其余审查门都通过，这一漏项才影响名单路径。 | 人工将A至G编码1至7，H的两个名称为8和9，I为10，其他不匹配者用0或大于10。以.405(H)(3)末句对附录D的明引为限。qualified为上文所列前提与禁止事由已经独立审过且允许继续审查。结论只及名单路径，不将名单直接当授权，不评估真实项目资格。
theorem appendixD (index : Nat) (qualified : Bool) :
    let heading := if index ≤ 7 then index else
      if index ≤ 9 then 8 else if index = 10 then 9 else 0
    let listed := 1 ≤ heading ∧ heading ≤ 9
    let naive := 1 ≤ index ∧ index ≤ 9
    (listed ↔ 1 ≤ index ∧ index ≤ 10) ∧
    (heading = 8 ↔ index = 8 ∨ index = 9) ∧
    ((qualified = true ∧ listed) ∧ ¬(qualified = true ∧ naive) ↔
      qualified = true ∧ index = 10) := by
  dsimp
  grind

--@ 1832 1841 | 前句可准、次句不得准和末句列举自动准许若同时作为硬条件，恰在属于附录D且禁止事由成立时出现准与不准无法并行。将自动路径限于无禁止事由者，或把名单仅当建议例示，则均有可行选择。两种消解方式何时仍不同可精确判明。 | 固定已确认满足.405(H)(3)首句前提的申请，listed为.423九个字母项之一，bar为已由机关判定成立的第二句禁止事由。不把第三句措辞视为现实中必然发证。比较给定读法的文义可行性，不提供操作、资格或许可判断。
theorem listPriority :
    ∀ listed bar : Bool,
      let clash := fun approved : Bool =>
        (listed = true → approved = true) ∧ (bar = true → approved = false)
      let qualified := fun approved : Bool =>
        ((listed = true ∧ bar = false) → approved = true) ∧ (bar = true → approved = false)
      let suggest := fun approved : Bool => bar = true → approved = false
      ((¬ ∃ approved, clash approved) ↔ listed = true ∧ bar = true) ∧
      (∃ approved, qualified approved) ∧ (∃ approved, suggest approved) ∧
      ((∀ approved, qualified approved ↔ suggest approved) ↔
        listed = false ∨ bar = true) := by decide

--@ 1832 1841 | 把附录D误当穷尽清单，和把它当符合其他条件时的自动路径，恰在批准权存在、未列名且没有禁止事由时改变可否个案批准。若其余个案均已列名或一律被其他门排除，两种读法对批准可能性没有差异。 | entry为.405(H)(3)前置条件已核，bar为次句禁止事由，listed表示附录D列名。只问许可机关的裁量空间，未把裁量误作义务，不认定名单穷尽或法院解释。
theorem listDiscretion :
    ∀ entry bar listed : Bool,
      let possible := entry && !bar
      let exhaustive := possible && listed
      (possible ≠ exhaustive ↔ entry = true ∧ bar = false ∧ listed = false) ∧
      ((∀ eligible forbidden, ((eligible && !forbidden) && listed) =
        (eligible && !forbidden)) ↔ listed = true) ∧
      ((∀ named, (possible && named) = possible) ↔ entry = false ∨ bar = true) := by decide

--@ 2071 2072 2073 32033 18697 | 依法要求的年度计划不能直接靠一般自愿提交条款保密，但法定特别条款仍可能独立排除公开。对依法提交并由卫生部按本章取得的材料，两种保密判断恰在所有人提出要求且主管认定至少一个特别理由时有差异。 | 取.896(D)中依法纳入§7(a)调查的.897计划可分部分，内容涉及.895(F)机会评价，排除其他豁免。owner为所有人或业主已要求，process与secret为卫生部已认定两类根据。policy表示若单看第4章第7节第26项(g)的商业性质、政策用途及保密承诺已齐，voluntary为另称自愿提供，法定强制在这里恒真。不推定承诺本身足够。
theorem compelledInfo :
    ∀ owner process secret policy voluntary : Bool,
      let required := true
      let voluntaryPath := policy && voluntary && !required
      let statutoryPath := owner && (process || secret)
      let excluded := voluntaryPath || statutoryPath
      let mistaken := policy && voluntary
      (excluded ≠ voluntaryPath ↔ owner = true ∧ (process = true ∨ secret = true)) ∧
      (mistaken = true ∧ excluded = false ↔ policy = true ∧ voluntary = true ∧
        (owner = false ∨ (process = false ∧ secret = false))) ∧
      (excluded = true ∧ mistaken = false ↔
        owner = true ∧ (process = true ∨ secret = true) ∧
        (policy = false ∨ voluntary = false)) := by intro owner process; cases owner <;> cases process <;> decide

--@ 32033 18697 26622 | 主管机关认定秘密工艺相关或认定公开会泄露商业秘密，满足其一即足。改写成同时满足会错放仅有其一的保密材料。缺少所有人请求、未经主管认定或另有独立法定豁免时，不能仅凭这两类理由的逻辑差异推出实际多公开。 | 仅限依法由卫生部按第111H章取得的可分记录、适当公开请求、普通公开程序前提满足。request为所有人或业主依法请求保密，determined为本件已经主管认定，process和trade为该认定两项理由，other为独立法定豁免。只判断按第66章第10节一般提供义务。
theorem secretAlternatives :
    ∀ request determined process trade other : Bool,
      let common := request && determined
      let due := !other && !(common && (process || trade))
      let erroneous := !other && !(common && process && trade)
      (due = true → erroneous = true) ∧
      (erroneous ≠ due ↔ request = true ∧ determined = true ∧
        process ≠ trade ∧ other = false) ∧
      ((∀ a b, (!other && !(common && (a || b))) =
        (!other && !(common && a && b))) ↔
        other = true ∨ request = false ∨ determined = false) := by intro request determined; cases request <;> cases determined <;> decide

--@ 2072 32033 18697 26622 | 年度调查文件中两项独立可分材料分别审查。有且仅有一项受特别保密保护时，整份扣留和整份放行都会错。逐项判断能够同时满足法定保密和剩余资料公开要求。 | 固定第111H章依法取得且已分别审定的两个片段，彼此确实可独立提供，不会由拼接反推出受保护信息。两者若无该豁免均为公开记录且请求满足条件。a、b分别包含各自所有人请求和卫生部的法定认定，排除其他障碍。不是所有文件都可如此分割。
theorem segregableParts :
    ∀ a b : Bool,
      let good := (!a, !b)
      let allClosed := (!(a || b), !(a || b))
      let allOpen := (!(a && b), !(a && b))
      (good ≠ allClosed ↔ a ≠ b) ∧
      (good ≠ allOpen ↔ a ≠ b) ∧
      ((∃ uniform, good = (uniform, uniform)) ↔ a = b) ∧
      (a ≠ b → (good.1 = true ∨ good.2 = true) ∧ (good.1 = false ∨ good.2 = false)) := by decide

--@ 2071 2072 32033 18697 | 即使被依法保密的年度资料不能公开，§7(b)本身仍不禁止将其用于准备管理计划、汇总或统计。把不属于公共记录误读成不得用于这三项内部工作，恰在法定用途存在且材料受保密保护时损失一种使用路径。 | 只审依法收集的机会评价资料用于法条列举的内部准备工作。保密条件另核。未授权公开原始资料、可反向识别的汇总或任意其他使用。这里的允许仅指本条未禁止，排除独立限制。
theorem protectedUses :
    ∀ protectedPart plan summary statistics : Bool,
      let listed := plan || summary || statistics
      let blanket := !protectedPart && listed
      (listed ≠ blanket ↔ protectedPart = true ∧
        (plan = true ∨ summary = true ∨ statistics = true)) ∧
      ((∀ m s, (plan || m || s) = (!protectedPart && (plan || m || s))) ↔
        protectedPart = false) := by intro protectedPart; cases protectedPart <;> decide

--@ 32033 18697 26622 | 特别保密事由只作用于提供范围。已决定扣留一部分时，书面说明所扣部分、具体理由和豁免依据的责任仍存在。若错误地在有豁免时停止审查，恰在扣留且三项缺一时漏报文书问题。 | 仅审已知在机关掌握中的两个可分片段和正常申请，至少一部分受§7(b)保密且拟扣留时以withheld为真。无其他扣留、延期、负担或回复事由，书面及时和其余要件另核。未假定扣留一定合法，未把具体说明义务扩大为公开秘密本身。
theorem noticeStillDue :
    ∀ withheld parts reasons basis : Bool,
      let explanation := parts && reasons && basis
      let good := !withheld || explanation
      let closed := withheld || good
      (closed ≠ good ↔ withheld = true ∧
        (parts = false ∨ reasons = false ∨ basis = false)) ∧
      ((∀ item, (!withheld || (parts && item && basis)) = good) ↔
        withheld = false ∨ parts = false ∨ basis = false) := by intro withheld; cases withheld <;> decide

--@ 2070 2072 32033 26622 | 计划提交的首次九十日期限和公开查阅程序各有计时口径。把本章九十个日历日错作九十个工作日，在无特殊顺延、每周五个工作日的模型中恰多算三十六日。公开答复的十个工作日误作日历日则少算四日。两种错误方向相反。 | 仅比较日历口径，两个独立事件各自从星期一起，不计起算日，不遇假日、紧急状态或周日终点。前者为当时已有许可者在颁布后的单次要求，不是现时年度更新。后者为卫生部收到合式请求并拟拒绝时的最迟书面答复，按一般工作周假设。无延期且已满足必要前提，未推断可无理延迟。
theorem twoCalendars (elapsed : Nat) :
    let business := (elapsed / 7) * 5 + min (elapsed % 7) 4
    let day10 := 14
    let day90 := 126
    (business ≥ 10 ↔ day10 ≤ elapsed) ∧
    (business ≥ 90 ↔ day90 ≤ elapsed) ∧
    (elapsed ≤ day90 ∧ ¬elapsed ≤ 90 ↔ 91 ≤ elapsed ∧ elapsed ≤ 126) ∧
    (elapsed ≤ day10 ∧ ¬elapsed ≤ 10 ↔ 11 ≤ elapsed ∧ elapsed ≤ 14) ∧
    (day90 - 90 = 36 ∧ day10 - 10 = 4) := by
  dsimp
  omega

--@ 1726 1964 | 人员处理机构的审查段落在.675(A)印作.225(C)，第(C)款讲另一种期限，处理者资格在(D)。另行适用(D)且.675自身有资质文字时，重复加入(D)不会改变资格判断。若以(C)的期限替代(D)，便会在两类档案状态相反且特别要求已满足时出现差异。 | 保持原印文字。固定(A)与(D)均适用且不在(D)例外，special为(A)独立资质，general为已核(D)现有资质及相应类别，calendar为假想校验器另取(C)的期限文书。三者不能互作证明。不认定法规错误、免审其他条款或印号已修订。
theorem whichParagraph :
    ∀ special general calendar : Bool,
      let duty := special && general
      let duplicate := duty && general
      let substitute := special && calendar
      (duty = duplicate) ∧
      (duty ≠ substitute ↔ special = true ∧ general ≠ calendar) ∧
      (substitute = true ∧ duty = false ↔ special = true ∧
        calendar = true ∧ general = false) ∧
      ((∀ records, (special && records) = duty) ↔ special = false) := by decide

--@ 1964 | 两件各自只登记一名受配者和一名实际使用者的载体，两个名册相同不保证逐件同人。若两名受配者不同，集合相同而关联失败恰好是互换。 | 仅审(A)已经分别界定为适用的两件档案，人员以自然数代号匿名，任一人每册只有一处。此处不把不同人误配等同于两人共同使用，另排(B)访客例外。
theorem onePerson (a b x y : Nat) (different : a ≠ b) :
    let roster := ∀ n, (n = a ∨ n = b) ↔ (n = x ∨ n = y)
    let matched := a = x ∧ b = y
    (matched → roster) ∧ (roster ∧ ¬matched ↔ a = y ∧ b = x) := by
  intro roster matched
  constructor
  · rintro ⟨rfl,rfl⟩ n
    exact Iff.rfl
  · constructor
    · rintro ⟨members,notEqual⟩
      have ha := (members a).mp (Or.inl rfl)
      have hb := (members b).mp (Or.inr rfl)
      dsimp [matched] at notEqual
      omega
    · rintro ⟨rfl,rfl⟩
      exact ⟨fun _ => or_comm,fun h => different h.1⟩

--@ 1964 | 将两个适用类别都按季汇总，会把三个月中有一月缺档但至少有一次合格记录的第一类当作完整。仅看一季总数达到三次也不够。 | 只比较.675(A)最后一句的两类行政档案。假设按自然月及自然季度分组，每月记录已去重且逐件核实。m1至m3为第一类按月计数，other为第二类同一季合计。未裁断滚动时距与自然分组的选择，也没有由记录数推断事实履行。
theorem monthAndQuarter (m1 m2 m3 other : Nat) :
    let perMonth := 0 < m1 ∧ 0 < m2 ∧ 0 < m3
    let exactRule := perMonth ∧ 0 < other
    let byQuarter := 0 < m1 + m2 + m3 ∧ 0 < other
    let byCount := 3 ≤ m1 + m2 + m3 ∧ 0 < other
    (exactRule → byCount) ∧ (byCount → byQuarter) ∧
    (byQuarter ∧ ¬exactRule ↔ 0 < other ∧ 0 < m1 + m2 + m3 ∧
      (m1 = 0 ∨ m2 = 0 ∨ m3 = 0)) ∧
    (byCount ∧ ¬exactRule ↔ 0 < other ∧ 3 ≤ m1 + m2 + m3 ∧
      (m1 = 0 ∨ m2 = 0 ∨ m3 = 0)) := by
  dsimp
  omega

--@ 1964 1965 | 同一案件的两类独立档案分别保留至主管机关终止许可和调查后三周年。若用三年作共同期限，整套档案最早同时届满的判断改变，当且仅当许可终止晚于第三周年。逐份比对应届满日则能发现更早终止的差异。 | 限.675(A)应有的人员评价和.677(A)应有的调查记录。期限来自州PDF第435页.691(E)(F)，仅作外部上下文，不登记目录ID。假设许可终止已外部核定，年份轴精确到同一月日，未计其他保留要求。只比较期限，不赋予销毁权。
theorem differentEnds (survey termination : Nat) :
    let bundle := fun now => termination ≤ now ∧ survey + 3 ≤ now
    let oneEnd := fun now => survey + 3 ≤ now
    ((∀ now, bundle now ↔ oneEnd now) ↔ termination ≤ survey + 3) ∧
    ((∀ now, termination ≤ now ↔ oneEnd now) ↔ termination = survey + 3) ∧
    (termination < survey + 3 → ∃ now, termination ≤ now ∧ ¬oneEnd now ∧ ¬bundle now) := by
  intro bundle oneEnd
  dsimp [bundle,oneEnd]
  refine ⟨⟨fun h => ((h (survey+3)).mpr (by omega)).1,by intros; omega⟩, ?_, ?_⟩
  · constructor
    · intro h
      have a := h termination
      have b := h (survey+3)
      omega
    · intros
      omega
  · exact fun h => ⟨termination, by omega⟩

--@ 1965 1967 1968 | 一次.681的检查资料可能同时记录.677和.683(B)各自要求的事项。假定三份记录共档且每份独立满足要求，只看检查记录的三年终点，会在任一另项起点较晚时低估合并终点。 | 行政记录身份和适用分别已审。依据州PDF第435至436页.691(G)(I)，两种专门记录以各自法定日期为起点，(I)仅写三年，checkAt为另行采定的假设起点。假设同一周年轴，未断定三起点实际必异或检查结果本身已满足法律。
theorem overlappingRecords (first second checkAt : Nat) :
    let due := max (max (first+3) (second+3)) (checkAt+3)
    ((∀ now, due ≤ now ↔ checkAt+3 ≤ now) ↔ first ≤ checkAt ∧ second ≤ checkAt) ∧
    (checkAt+3 < due ↔ first > checkAt ∨ second > checkAt) ∧
    (due - (checkAt+3) = (max first second) - checkAt) := by
  intro due
  dsimp [due]
  refine ⟨?_, by omega, by omega⟩
  constructor
  · intro h
    have e := h (checkAt+3)
    omega
  · intros
    omega

--@ 1967 | 频率可以见于许可证或许可申请。只取许可证版本会漏掉仅申请明列的情形。两份均有且不同的情形，许可证优先读法与全部并审读法恰在许可证条件已满足、申请条件未满足时不同。 | 仅作.681(A)文书阅读。两份完全缺载时保留待审。固定对象、各文件版本及频率达成事实均经独立审核，未认定法律确立任何优先顺序。
theorem reviewFrequency :
    ∀ license application primary fallback : Bool,
      let priority := (license && primary) || (!license && application && fallback)
      let together := (license || application) && (!license || primary) &&
        (!application || fallback)
      (priority = true ∧ license = false ↔
        license = false ∧ application = true ∧ fallback = true) ∧
      (priority ≠ together ↔ license = true ∧ application = true ∧
        primary = true ∧ fallback = false) ∧
      (together = true → priority = true) := by intro license; cases license <;> decide

--@ 1967 1968 | 检查清单第16项明确引.683(B)。只核该款年档而忽略同款独立的较短期间要求，会在年档齐、其余检查齐而短期间存在缺口时误判。按独立适用条款同时审时，删去其中一处重复引用则不改变总结果。 | 仅比较同一检查年度的文书审查。annual为年度记录事实已独立核准，weekly为该款所有短期间要求均已独立核准，含充分性，other为.681其余适用事项。未由频率文字推导实际工作办法或技术充分性。
theorem weeklyNotAnnual :
    ∀ annual weekly other : Bool,
      let full := annual && weekly
      let viaList := full && other
      let combined := viaList && full
      let collapsed := annual && other
      (viaList = combined) ∧
      (combined ≠ collapsed ↔ annual = true ∧ other = true ∧ weekly = false) ∧
      ((∀ ok, (annual && ok && other) = collapsed) ↔ annual = false ∨ other = false) := by decide

--@ 1683 | 一方的特定豁免不能替另一方证明制造资格或初次分销资格。若同一法人兼有这两个角色，已有独立制造许可仍不能满足另一角色的独立许可要求。只要其中一项缺失，按收件人豁免统一放行就得到错误文书结果。 | 固定.103(C)受益方及(D)(E)明定的两角色合一，除审查的两份文书外其他条件已独立核实。manufacture为另有合法制造资格，distribution为已取得(E)明确要求的对应联邦批准。仅判断收件人豁免的外延，不评价任何实际物项、转移或豁免资格。
theorem separateActors :
    ∀ manufacture distribution : Bool,
      let recipientOnly := true
      let file := manufacture && distribution
      (recipientOnly ≠ file ↔ manufacture = false ∨ distribution = false) ∧
      (manufacture = true ∧ file = false ↔ manufacture = true ∧ distribution = false) ∧
      ((manufacture || distribution) ≠ file ↔ manufacture ≠ distribution) := by decide

--@ 1684 1692 | 指定申请人被建议同时申请两类文件，不能从已提出其中一项推出另一项已申请，也不能从已申请注册推定发证。走本州注册申请时，.128(N)(2)的双份要求对已经提出的申请另有约束。 | 仅取.104(C)(2)所述申请建议和本州主管机关明确受理的.128(N)普通申请。前者的should按建议作对照，行政主体分别核定。fileA、fileB是建议所涉两类申请已提出。stateFile为另已在州内提出，duplicate为按双份要求。未断言不按建议办理就违反强制义务，排除其他实体许可。
theorem adviceVsFiling :
    ∀ fileA fileB stateFile duplicate : Bool,
      let followed := fileA && fileB
      let filed := !stateFile || duplicate
      let mandatory := followed && filed
      (mandatory ≠ filed ↔
        (stateFile = false ∨ duplicate = true) ∧ (fileA = false ∨ fileB = false)) ∧
      (followed = true ∧ filed = false ↔ fileA = true ∧ fileB = true ∧
        stateFile = true ∧ duplicate = false) ∧
      ((fileA || fileB) ≠ followed ↔ fileA ≠ fileB) := by intro fileA; cases fileA <;> decide

--@ 2084 1692 | (F)的独立登记要求在(A)至(D)不适用时仍须查。将已提交本州申请当成已登记，又忽略其他两地有效登记，会分别错放申请中尚未登记者、错拒只有合法外部登记者。 | 固定已确认适用.918(F)特殊类别，localReg、federalReg、otherReg为分别由本州、联邦及协议州有效登记，submitted为本州本件已申请。issued为本州登记签发。本州申请与登记假定为同一件，排除停用、失效及其他独立手续。只判断登记状态，不提供任何实际使用结论。
theorem threeRegistries :
    ∀ submitted issued federalReg otherReg : Bool,
      let localReg := submitted && issued
      let registered := localReg || federalReg || otherReg
      (submitted = true ∧ registered = false ↔ submitted = true ∧ issued = false ∧
        federalReg = false ∧ otherReg = false) ∧
      (registered = true ∧ submitted = false ↔ submitted = false ∧
        (federalReg = true ∨ otherReg = true)) ∧
      ((∀ a b, (localReg || a || b) = localReg) ↔ submitted = true ∧ issued = true) := by intro submitted; cases submitted <;> decide

--@ 1692 2084 | 审查完成且已有满足登记要求的认定，触发对请求人的发证后件。此时不能仅凭该后件视为已发证。若另一登记机关已有效登记，专门登记结果可能不变，却仍会漏报本州待履行的发证责任。 | 只核普通.128(N)(5)申请以及.918(F)多机关登记。reviewed、qualified是已完成评价及作出肯定认定，issued为已实际有效签发，external为另一路法律认可的登记。假定同一审查时点，未设定延误违法或法定期限。
theorem issuingDuty :
    ∀ reviewed qualified issued external : Bool,
      let pending := reviewed && qualified && !issued
      let actual := issued || external
      let shortcut := actual || (reviewed && qualified)
      (shortcut ≠ actual ↔ reviewed = true ∧ qualified = true ∧
        issued = false ∧ external = false) ∧
      (shortcut = actual ∧ pending = true ↔
        reviewed = true ∧ qualified = true ∧ issued = false ∧ external = true) := by intro reviewed; cases reviewed <;> decide

--@ 1882 1858 | (A)(2)的三方相互独立。只审收件人自身授权和最初主体资质，漏核再次分销人资质及获批文书，恰在前两项齐且新增两项缺一时误判。初次主体和再次分销人均有资格也不能消除随附文书的要求。 | 仅审.535(A)(2)的法定角色和文书。receiver为.506下有权主体，origin为(A)(2)承认的最初主体资质，intermediate为再次分销人已获相应授权，paper为原文明确的获批说明。全部外部类别、实物和其他适用条件另核。未认定文书足以实际授权。
theorem distinctRoles :
    ∀ receiver origin intermediate paper : Bool,
      let ordinary := receiver && origin
      let strict := ordinary && intermediate && paper
      (ordinary ≠ strict ↔ receiver = true ∧ origin = true ∧
        (intermediate = false ∨ paper = false)) ∧
      ((ordinary && intermediate) ≠ strict ↔
        receiver = true ∧ origin = true ∧ intermediate = true ∧ paper = false) ∧
      ((∀ role docs, (ordinary && role && docs) = ordinary) ↔
        receiver = false ∨ origin = false) := by intro receiver; cases receiver <;> decide

--@ 1891 1880 1933 | 特定许可资格只触发.545的独立要求。由该款转入.533的已核记录事项再受.590(G)文书字段约束。仅有完整记录不能证明仍实际具备相应资格条件，反向仅有有效状态也不能推出记录完备。 | 固定.545明定的持证人，外部已核.533及.590(G)同时适用，取三年保留期内单一记录。present为该款要求的持有和有效状态另核合格，key为型号与序列信息，dateAndResult为日期与结果，name为工作人员姓名。只作档案比对，未评估技术。
theorem scopeAndRecord :
    ∀ present key dateAndResult name : Bool,
      let file := key && dateAndResult && name
      let both := present && file
      (both ≠ file ↔ present = false ∧ key = true ∧ dateAndResult = true ∧ name = true) ∧
      (both ≠ present ↔ present = true ∧
        (key = false ∨ dateAndResult = false ∨ name = false)) ∧
      ((∀ known, (present && key && dateAndResult && known) = both) ↔
        present = false ∨ key = false ∨ dateAndResult = false) := by intro present; cases present <;> decide

--@ 1743 1804 | 原印.331(D)的.243(A)与所核.243并不对应。将一项特定告示许可扩成豁免整条，会错误删除独立的撤离书面通知要求。以足三十天为界，可以给出误差出现的全部整数天数及文书条件。 | 仅比较保留通知约束和错误地整条关掉两种编码。适用.243撤离事实由外部核准，written为另有合格的给主管机关的书面意向，active为另有.331(D)情形。固定事件日为有效日序，无顺延。原印(A)未在.243定位，不校号，不作实际告示或安全判断。
theorem differentNotice (active written : Bool) (notice vacate : Nat) :
    let onTime := written = true ∧ notice + 30 ≤ vacate
    let erased := active = true ∨ onTime
    (erased ∧ ¬onTime ↔ active = true ∧ (written = false ∨ vacate ≤ notice + 29)) ∧
    ((∀ waived : Bool, (waived = true ∨ onTime) ↔ onTime) ↔ onTime) := by
  intro onTime erased
  dsimp [erased,onTime]
  cases active <;> cases written <;> simp [Bool.forall_bool] <;> omega

--@ 1738 1742 1805 | 一般告示义务和单独的收件安排各有主体与文书。按.332(D)所印.242(A)把特定告示许可误作免除另一事项的收件安排，恰在告示部分已过、收件安排独立适用且未履行时错放。若告示部分本身有缺陷，合并结果会掩盖漏项。 | 固定.332及一般.238告示审查，许可分支只按题设存在，不作位置判断。posted为其余告示条件已核，covered为同一机构另一件事项确适用.242(A)，arranged为其文书已合格。原印另引(B)的事项也非告示，不擅改号。
theorem postingIsSeparate :
    ∀ permission posted covered arranged : Bool,
      let normal := !covered || arranged
      let exactFiles := posted && normal
      let broad := posted && (permission || normal)
      (broad ≠ exactFiles ↔ permission = true ∧ posted = true ∧
        covered = true ∧ arranged = false) ∧
      (permission = true ∧ normal = false ∧ broad = exactFiles ↔
        permission = true ∧ posted = false ∧ covered = true ∧ arranged = false) := by intro permission; cases permission <;> decide

--@ 1971 2087 | 两类特别事项都提到主管机关的事前书面决定。只核机构档案中存在一份的做法会把授权发给其他事项当成本件授权。错误恰在两项均落入假设审查范围、只有一件具备本件授权时出现。 | 仅比较两份独立法律档案。.689(A)或(B)的一件和.923(B)另件，独立核准适用，后者的明知要素固定成立。onlyFirst和onlySecond分别表示各件专属事前书面决定在案。内容和事实另核，排除一份决定明确同时涵盖两件。只审必要文书，不评价实际许可或技术。
theorem separateLetters :
    ∀ onlyFirst onlySecond : Bool,
      let proper := (onlyFirst, onlySecond)
      let anyFile := onlyFirst || onlySecond
      let pooled := (anyFile, anyFile)
      (proper ≠ pooled ↔ onlyFirst ≠ onlySecond) ∧
      (pooled.1 = true ∧ proper.1 = false ↔ onlyFirst = false ∧ onlySecond = true) ∧
      (pooled.2 = true ∧ proper.2 = false ↔ onlyFirst = true ∧ onlySecond = false) := by decide

--@ 1971 2087 | 申请人提交了所须材料，不能替代主管机关已经作出且已收到的事前书面决定。事后补到文书不满足事前要件，同一时点是否算事前也可独立检验。 | 以.689(A)或(B)的必要性文字为基础，不登记其后混入的.691。已知具体适用且无独立阻断。.923(B)另作同样事前要件但保留明知，未将.689中的收到要求推广至后者。date为外部核准的本件法律时点。假定以可比较的时间戳和严格在先理解，未断言同日必定同时。
theorem priorNotLater (proved written aware : Bool) (date event : Nat) :
    let prior := written = true ∧ date < event
    let first := proved = true ∧ prior
    let second := aware = true ∧ ¬prior
    (proved = true ∧ ¬first ↔ proved = true ∧ (written = false ∨ event ≤ date)) ∧
    (second ↔ aware = true ∧ (written = false ∨ event ≤ date)) ∧
    ((written = true ∧ date ≤ event) ∧ ¬prior ↔ written = true ∧ date = event) := by
  dsimp
  cases proved <;> cases written <;> cases aware <;> simp <;> omega

--@ 2008 2013 1742 | 同一案卷有承运人与收件人两条文书路径。对前者要求提供书面件并随附文件，后者在相应时点前可已送达或以其他方式可得。将两者统一为必须直接送达会漏掉后一项替代方式，反之可能漏掉前者随附条件。 | 固定.783(B)(C)与.788均独立适用，另核.242(E)收件人自己的程序义务。delivered为承运人已收到所需书面件，attached为已依法随附，direct和available为对收件人在法定时点前的两种合格形式。仅比较文书归属，未作运输、内容或操作判断。
theorem twoRecipients :
    ∀ delivered attached direct available : Bool,
      let carrier := delivered && attached
      let consignee := direct || available
      let accurate := carrier && consignee
      let bothDirect := carrier && direct
      let loose := delivered && consignee
      (accurate ≠ bothDirect ↔ delivered = true ∧ attached = true ∧
        direct = false ∧ available = true) ∧
      (loose ≠ accurate ↔ delivered = true ∧ attached = false ∧
        (direct = true ∨ available = true)) ∧
      (accurate = true → bothDirect = true ∨ available = true) := by intro delivered; cases delivered <;> decide

--@ 1742 2013 | 一方已提供本件需交付文书不代表另一方已建立并保存制度、予以执行及对特定文书作必要考虑。只检查前者会在哪些案件高估合并文书结果可以逐项定位。 | 固定双方分别适用.788与.242(E)，本件需要该文书。made表示在规定时间前已送达或已另可取，procedure为制度书面及保存，followed为制度执行，considered为必要考虑已核。只审两主体的文书链，不作技术判断。
theorem recipientProcedure :
    ∀ made procedure followed considered : Bool,
      let separate := procedure && followed && considered
      let together := made && separate
      (together ≠ made ↔ made = true ∧ (procedure = false ∨
        followed = false ∨ considered = false)) ∧
      ((∀ c, (made && procedure && followed && c) = together) ↔
        made = false ∨ procedure = false ∨ followed = false) := by intro made; cases made <;> decide

--@ 2010 2011 2014 | 首次确认、每次独立审查、首次判断结果存档是不同量词。两次记录中只把首次当全程，恰在首次及其他档案已过、第二次有缺口时改变结果。每次文书均已具备却未保留首次判断结果时，也不能以每次要求替代。 | 同一对象两次独立事项，首次分别适用.785和.786，第二次再适用.786。prior为.785所引各判断已经按时确认，first及second表示逐件另核两类要求，record为.789(C)所指结果已妥善保存。均以外部审定事实为输入，未给出技术程序或实际有效性判断。
theorem firstAndEach :
    ∀ prior first second record : Bool,
      let core := prior && first
      let full := core && second && record
      let once := core && record
      let noRecord := core && second
      (once ≠ full ↔ prior = true ∧ first = true ∧ record = true ∧ second = false) ∧
      (noRecord ≠ full ↔ prior = true ∧ first = true ∧ second = true ∧ record = false) ∧
      (once ≠ noRecord ↔ prior = true ∧ first = true ∧ second ≠ record) := by intro prior; cases prior <;> decide

--@ 2010 2014 | 一份适用逐次三年保留的档案与需留存首次确认结果的档案若合并保存，前者从本次事项起算，后者从使用寿命终了起算。寿命终点在后时，只按本次事项起算会低估整套文件的保留期限，少算的年数恰为两个起点之差。 | 两份独立档案分别经.789(A)(C)核定，排除(A)明列不适用者、争议程序和其他保管要求。firstFile为本件时点，lifetime为同一对象使用寿命终点。假设整数周年轴同月同日，只审两条最低期限。
theorem lifetimeRecords (firstFile lifetime : Nat) (later : firstFile ≤ lifetime) :
    let complete := fun d => firstFile+3 ≤ d ∧ lifetime+3 ≤ d
    let short := fun d => firstFile+3 ≤ d
    (∀ d, short d ∧ ¬complete d ↔ firstFile+3 ≤ d ∧ d < lifetime+3) ∧
    ((∀ d, short d ↔ complete d) ↔ lifetime = firstFile) ∧
    (lifetime + 3 - (firstFile + 3) = lifetime - firstFile) := by
  intro complete short
  dsimp [complete,short]
  refine ⟨by intros; omega, ?_, by omega⟩
  constructor
  · intro h
    have first := h (firstFile+3)
    omega
  · intros
    omega

--@ 1672 1675 | 两机构分担事项中，一方表示接受与已作对应书面承诺有别。将口头表示也作为解除原方特定责任分配的依据，恰在只有接受表示且本件责任适用时漏记原方。该错误能使人员档案缺陷归属改变，不能据此推论本件实体人员要求消失。 | 固定.073(A)所引.076(A)(1)内的一项已另核适用的人员事项，limited为该事项在.073(C)分配范围内，agreed和writing指接收方对同一范围明示同意且有对应书面形式，gap为独立核定的人员档案缺口。只审(C)默认责任分配文字，未断定其他条款免责或对方无责任。
theorem writingForDuty :
    ∀ limited agreed writing gapFile : Bool,
      let defaultDuty := limited && !(agreed && writing)
      let oralOnly := limited && !agreed
      let omitted := defaultDuty && gapFile
      let reported := oralOnly && gapFile
      (defaultDuty ≠ oralOnly ↔ limited = true ∧ agreed = true ∧ writing = false) ∧
      (omitted ≠ reported ↔ limited = true ∧ agreed = true ∧
        writing = false ∧ gapFile = true) ∧
      (oralOnly = true → defaultDuty = true) := by intro limited; cases limited <;> decide

--@ 1675 | 规定写的是另一人可以有同一职业资质。把可以改作必须，或者改作禁止，两个错误方向恰好分别错拒两种已经有合格第二人的情形。触发与职业资质是两道不同的判断。 | 只核.076(A)(1)(d)人员档案措辞，trigger为其全部前提已由有权人独立认定，person为另有一名满足必要资格者，sameJob为该人另有原职业资格。未推断具体时限、路线、豁免或就业资格。
theorem additionalPerson :
    ∀ trigger person sameJob : Bool,
      let expected := !trigger || person
      let mandatory := !trigger || (person && sameJob)
      let prohibited := !trigger || (person && !sameJob)
      (expected ≠ mandatory ↔ trigger = true ∧ person = true ∧ sameJob = false) ∧
      (expected ≠ prohibited ↔ trigger = true ∧ person = true ∧ sameJob = true) ∧
      (mandatory ≠ prohibited ↔ trigger = true ∧ person = true) := by decide

--@ 1790 1797 | 两类经过独立审定的职业身份和主管机关特别授权，是同一条所列三条替代身份路径。只认正式职业身份会漏掉合格受训者及获专门授权者。把参加过培训直接当成合格受训者也会产生相反错误。 | 仅核.312(A)所举人员身份和.320(A)(B)身份资料。qualified为正式资格，instruction为已收材料且受指导，other为该受训者其余独立前提，special为本件特别授权。假设无其他身份。排除(B)另载情形。仅问名册中身份是否符合文字，不提供实务操作判断。
theorem namedCapacity :
    ∀ qualified instruction other special : Bool,
      let trainee := instruction && other
      let named := qualified || trainee || special
      let assumed := qualified || instruction || special
      (named ≠ qualified ↔ qualified = false ∧
        ((instruction = true ∧ other = true) ∨ special = true)) ∧
      (assumed ≠ named ↔ qualified = false ∧ special = false ∧
        instruction = true ∧ other = false) ∧
      ((∀ remaining, (qualified || (instruction && remaining) || special) = named) ↔
        qualified = true ∨ special = true ∨ instruction = false) := by intro qualified; cases qualified <;> decide

--@ 1951 1692 1960 1961 | 同一日期界线分别修饰安装和开工。假设开工不晚于安装，统一按开工日归档会漏掉跨过该日的登记事项，反向统一按安装日会错加开工日期条件。在跨界样本中，若登记材料已有独立证据，漏掉前一项也不会改变登记缺件筛查。 | 仅按.641(A)(1)、.659、.661首句及.128(N)文书规则。valid为本件登记已有独立有效证据，start、installed取有效YYYYMMDD日期，外部认定两种事项确属于依法列明类别。未把设施开工与单项安装当同一事实，未推定更早者受全面豁免。
theorem twoMilestones (start installed : Nat) (valid : Bool) (order : start ≤ installed) :
    let early := 19930701 < start
    let late := 19930701 < installed
    let missing := late ∧ valid = false
    let byStart := early ∧ valid = false
    ((late ∧ ¬early) ↔ start ≤ 19930701 ∧ 19930701 < installed) ∧
    (early → late) ∧
    (missing ∧ ¬byStart ↔ start ≤ 19930701 ∧
      19930701 < installed ∧ valid = false) ∧
    ((missing ↔ byStart) ↔ valid = true ∨ installed ≤ 19930701 ∨ 19930701 < start) := by
  dsimp
  grind

--@ 1955 1960 1967 | (A)明示排除仅针对该款。其后两处都以该款要求为前提。若将排除扩为全款通用，会删掉独立适用的另一份(B)审查。若完全漏掉排除，又会在(A)本来不适用时凭空增加两类审查之一。 | 只审.649(A)所指类别内部、.659及.681明确援引的行政检查清单。excluded为(A)末句经认定适用，audit为.681清单适用，design为.659该项适用，other为另件.649(B)适用。两件属于同一主体但分开核对，不把(A)(B)当可互相替用的同一物。
theorem specificScope :
    ∀ excluded audit design other : Bool,
      let a := !excluded && (audit || design)
      let b := other
      let correct := (a,b)
      let broad := (a, !excluded && other)
      let strict := (audit || design, other)
      (correct ≠ broad ↔ excluded = true ∧ other = true) ∧
      (correct ≠ strict ↔ excluded = true ∧ (audit = true ∨ design = true)) ∧
      (b = true → (a || b) = (audit || design || other)) := by intro excluded; cases excluded <;> decide

--@ 1952 1967 | 总表列一类事项，专门项目又点名该类中特定对象。若两项覆盖恰好重合，漏掉专门项目不改变合并结果。若总表按不含该项的窄读，遗漏则会在适用且未经专门核实、其他均通过时显现。 | 只检验.643(I)明列类别的.681(A)(11)检查文书。specific为该类事项经确认适用，checked为已核项目，base为其余总表项目，broad为(A)(1)的总称是否也包含本件。未就技术范围或两项实质是否相同作裁断。
theorem specificEntry :
    ∀ specific checked base broad : Bool,
      let separate := !specific || checked
      let general := base && (!broad || separate)
      let combined := general && separate
      (combined = (base && separate)) ∧
      (general ≠ combined ↔ specific = true ∧ checked = false ∧
        base = true ∧ broad = false) ∧
      ((∀ pass, (base && (!broad || (!specific || pass))) =
        (base && (!specific || pass))) ↔
        broad = true ∨ specific = false ∨ base = false) := by intro specific; cases specific <;> decide

--@ 1958 1961 1967 | 同一限类文字在两张检查清单上各有转引。把先期新项目的日期限制移植到另一份独立检查，会遗漏早开工但本期清单仍适用的文书。反向把限类文字从清单删除，也会误增不适用项目。 | 仅审.655首句类别条件是否传递至.661与.681(A)(13)的文书。kind为法定类别已外部核定，newer为.661规定的开工时间条件，periodic为.681独立适用。两清单均仅取本项，未断言实际技术或其他责任。
theorem sameCategory :
    ∀ kind newer periodic : Bool,
      let initial := kind && newer
      let later := kind && periodic
      let records := (initial, later)
      let transfer := (initial, later && newer)
      let noCategory := (newer, periodic)
      (records ≠ transfer ↔ kind = true ∧ newer = false ∧ periodic = true) ∧
      (records ≠ noCategory ↔ kind = false ∧
        (newer = true ∨ periodic = true)) ∧
      ((initial || later) ≠ initial ↔ kind = true ∧ newer = false ∧ periodic = true) := by decide

--@ 2079 2089 | 两类不同法定标识都允许在机关和公司名之间选择，不能强迫两项使用同一选项。两份文书其余文字独立满足时，统一模板只会漏掉一处仅列机关、另一处仅列公司名的两种组合。 | 固定.911(A)(2)一件和.925生效后另一件，主管机关已独立认定两项适用，法定载体及其余全部文字包括后件末尾修饰已核。四变量只表示相应位置上的可接受写法。检查的是文字，不是是否已经履行独立报告义务。
theorem twoLabelsInFile :
    ∀ agencyA firmA agencyB firmB : Bool,
      let valid := (agencyA || firmA) && (agencyB || firmB)
      let shared := (agencyA && agencyB) || (firmA && firmB)
      (shared = true → valid = true) ∧
      (valid ≠ shared ↔ (agencyA = true ∧ firmA = false ∧
        agencyB = false ∧ firmB = true) ∨
        (agencyA = false ∧ firmA = true ∧ agencyB = true ∧ firmB = false)) := by intro agencyA; cases agencyA <;> decide

--@ 1619 1975 1976 1985 1724 | 某机构属于.711(B)的登记主体不保证它同时是.222(C)所写的持证人。即使另有主管批准资料，若省去持证身份，仍会误收只有登记身份的一类。一般适用.200也不能直接变更被引款的主体。 | 仅核.711(B)中.222(C)的主体文书路径，另一项排除暂固定不成立。registered为依规定有效登记，required为依法负有登记义务，licensed为另有相应许可，approval为声称具备批准文件且形式已核。身份与文书分列，不推定非持证人可有效获批、某类许可一定独立或实际许可条件已齐。
theorem twoCapacities :
    ∀ registered required licensed approval : Bool,
      let actor := registered && required
      let formalLetter := actor && approval
      let proper := formalLetter && licensed
      (formalLetter ≠ proper ↔ registered = true ∧ required = true ∧
        approval = true ∧ licensed = false) ∧
      ((∀ value, (actor && value) = (actor && value && licensed)) ↔
        registered = false ∨ required = false ∨ licensed = true) ∧
      (registered ≠ actor ↔ registered = true ∧ required = false) := by intro registered; cases registered <;> decide

--@ 1619 1723 1724 1985 | 原印.221(A)(3)写限值类别，.221(C)另写申请授权，两者不是同一个文字条件。把二者当作替代输入分别与.222(C)合并，恰在另一合法路径未成立且两输入不一致时改变候选文书结果。已有独立.222(C)资料会掩盖差异。 | 只模拟.711(B)已确认适用的登记主体。asPrinted为主管另行确定(A)(3)措辞能支持本项的假设，different为另假定已取得且可用于本项的(C)授权。未断言(C)适用、(A)(3)为审批程序或编号应改。licensed及approved为.222(C)独立主体及批准证据。仅作文义对照。
theorem twoCitations :
    ∀ asPrinted different licensed approved : Bool,
      let independent := licensed && approved
      let first := independent || asPrinted
      let alternative := independent || different
      (first ≠ alternative ↔ (licensed = false ∨ approved = false) ∧
        asPrinted ≠ different) ∧
      ((∀ a b, (independent || a) = (independent || b)) ↔
        licensed = true ∧ approved = true) := by intro asPrinted; cases asPrinted <;> decide

--@ 1975 1982 1747 1738 | 原印.708(C)所引.247涉及特定许可终止而非一般告示。若自动把该节的公开讨论摘要加为每份告示的必备材料，会在原有要求满足、无独立终止程序且缺少该摘要时错拒。若另有独立程序要求同一摘要，合并审核可能掩盖这一错引。 | 固定.701(B)及.238(B)也适用的登记主体，posted为已核本件告示和共同事项。proceeding为另有适用.247且需摘要的许可终止程序，summary为相应摘要已公开。保留原印.227及.247，不替换为别号，不据此免除告示或评断实际审批。
theorem twoDocuments :
    ∀ posted proceeding summary : Bool,
      let combined := posted && (!proceeding || summary)
      let imported := posted && summary
      (combined ≠ imported ↔ posted = true ∧ proceeding = false ∧ summary = false) ∧
      ((∀ report, (posted && (!proceeding || report)) = (posted && report)) ↔
        posted = false ∨ proceeding = true) ∧
      (imported = true → combined = true) := by decide

--@ 1954 1956 1967 | 一般条文的独立标识义务和具体检查清单的项目不同。(8)对.647检查有明确范围限定，(2)与(6)对.651分别指(B)、(C)。仅有清单检查通过不能推出.651(D)另项已经满足。将第8项的限定当成取消独立检查，也会漏件。 | 只作档案分类。base为其他清单项目已核，pair为.651(B)(C)两项分别已核，review为.647两类均按.681(A)(8)的明确限定已核，mark为.651(D)独立标识已核。预设各项法定类别适用，不由清单推出技术合格或检查办法。
theorem twoFileTypes :
    ∀ base pair review mark : Bool,
      let core := base && pair
      let audit := core && review
      let allFiles := audit && mark
      let waived := core && mark
      (audit ≠ allFiles ↔ base = true ∧ pair = true ∧ review = true ∧ mark = false) ∧
      (waived ≠ allFiles ↔ base = true ∧ pair = true ∧ review = false ∧ mark = true) ∧
      (audit ≠ waived ↔ base = true ∧ pair = true ∧ review ≠ mark) := by intro base; cases base <;> decide

--@ 1954 1967 | 分项审查对记录事项有限定，不能推成删除该分项，也不能反过来增设不在规定审查内的额外动作作为通过条件。两种误差分别出现在分项资料有缺和分项资料齐全时。 | 仅审.647(A)(B)两个客体类别与.681(A)(8)的检查范围。a、b表示该项两类文书已按该款范围分别核实，other为其他必要资料，extra为假想系统将限定之外的事项另作必需证据。未评价安全事项，不提供操作方法。
theorem partialException :
    ∀ a b other extra : Bool,
      let covered := other && a && b
      let more := covered && extra
      (other ≠ covered ↔ other = true ∧ (a = false ∨ b = false)) ∧
      (covered ≠ more ↔ other = true ∧ a = true ∧ b = true ∧ extra = false) ∧
      ¬(other ≠ covered ∧ covered ≠ more) := by intro a; cases a <;> decide

--@ 1629 1758 | 一般定义中的表达方式和法定表单要求不同。活动量栏目只用特别单位时，普通记录与特定清单的要求不同。若已具备国际单位，另列特别单位不因该处文字而出错。只满足一般定义不能推出任一记录必合格。 | 仅审.015首句以及.261(A)(B)。si与special指本栏目有相应有效单位标签并可包含合法倍数，other为只有一般定义中另列的表达方式，不是两种栏目标签之一。clear为记录清楚标明，manifest为(B)特定表。排除旧档案例外。不审数值、换算或任何实物。
theorem recordVocabulary :
    ∀ si special other clear manifest : Bool,
      let defined := si || special || other
      let ordinary := clear && (si || special)
      let valid := if manifest then clear && si else ordinary
      (ordinary ≠ valid ↔ manifest = true ∧ clear = true ∧
        special = true ∧ si = false) ∧
      (defined = true ∧ ordinary = false ↔
        (clear = false ∧ defined = true) ∨
        (si = false ∧ special = false ∧ other = true)) ∧
      (si = true → valid = clear) := by intro si special; cases si <;> cases special <;> decide

--@ 1628 1758 1764 | 两栏文字分别要求不同量的单位，并需清楚区分。把两种国际单位的标签互换，两栏标签集合依然相同。只验每栏使用国际单位会恰在错配、其余栏齐且不享旧文书例外时误报通过。 | 仅在一个含.267(A)记录的普通案卷中，选择另有两个分别适用.014(B)两种量的栏目。两种标签各有一个。swapped表示对调，clear为其余形式要件满足，legacy为依法符合.267(A)不必改旧制档案，后者本身已按旧制正确标注。仅审文书配对，不审数值，不以旧档案条款豁免本来的错配。
theorem unitPairing :
    ∀ swapped clear legacy : Bool,
      let firstSI := !swapped
      let secondSI := swapped
      let appears := (firstSI || secondSI) && (!firstSI || !secondSI)
      let modern := clear && firstSI && !secondSI
      let accepted := legacy || modern
      let loose := legacy || (clear && appears)
      (appears = true) ∧
      (loose ≠ accepted ↔ swapped = true ∧ clear = true ∧ legacy = false) ∧
      ((∀ mismatch, (legacy || (clear && !mismatch)) = accepted) ↔
        legacy = true ∨ clear = false) := by decide

--@ 1717 1727 1764 | 普通个人档案的生成与第5项合并栏是否必填不是同一问题。已确定只适用(A)或只适用(B)时仍有档案要求，把两类触发误写成必填栏的任一触发，会在普通项目齐全而该栏缺失时错拒。 | 仅限属于.226两类其中至少一类的持证人普通人员档案，排除特殊、事故、紧急事项及.212另列不合并项。a和b为该人两类义务已分别核实，file代表其余适用档案均齐，extra为相应合并栏。只核.267(A)(5)文字，不进行计算。
theorem twoTrackRecord :
    ∀ a b file extra : Bool,
      let required := a || b
      let field := a && b
      let proper := !required || (file && (!field || extra))
      let strict := !required || (file && extra)
      (required ≠ field ↔ a ≠ b) ∧
      (strict ≠ proper ↔ a ≠ b ∧ file = true ∧ extra = false) ∧
      ((∀ r, (!required || (file && (!field || r))) =
        (!required || (file && r))) ↔ a = b ∨ file = false) := by intro a; cases a <;> decide

--@ 1713 1835 35600 | 已知孕期需要、本人自愿书面声明及特定任务禁限分属不同问题。以声明代替已知需要，会在雇主明知、具有合法替代安排而强制休假、有效声明又缺失时漏掉本项筛查。书面撤回声明也不使同一实际孕期的任务禁限自动结束。 | 固定真实孕期、已知的相关需要、受§4(1E)(a)(iv)约束的雇主及.408(C)(6)角色。complete为曾自愿书面告知适格机构且含预计日期，withdrawn为已书面撤回。alternative含无过重负担的合法替代。只在.203定义所辖问题承认声明开关，不把声明作为劳动权利或任务禁限的前置。
theorem declaredOrKnown :
    ∀ complete withdrawn alternative forced : Bool,
      let declared := complete && !withdrawn
      let improper := alternative && forced
      let wrong := declared && improper
      let roleConstraint := true
      (improper ≠ wrong ↔ alternative = true ∧ forced = true ∧
        (complete = false ∨ withdrawn = true)) ∧
      (declared ≠ roleConstraint ↔ complete = false ∨ withdrawn = true) ∧
      (withdrawn = true → (improper ≠ wrong ↔ alternative = true ∧ forced = true)) := by intro complete; cases complete <;> decide

--@ 1713 1764 | 声明本人相关记录须合并保管，声明文书本身又可分开存放。误将声明文书与记录强制同处，会在声明另存、记录已合存时误拒。反向把声明可另存扩大到应合存的记录，则会在声明在案而记录分开时误放。 | 限.203声明已有效且有对应记录，.267(D)适用，无终止或转交问题。joined表示(D)首句要求的两种记录合存，kept表示声明文件含所需信息且在案，separate为该声明在另一档案。只比较存放关系，不含识别信息、病历或医学判断。
theorem fileSeparation :
    ∀ joined kept separate : Bool,
      let legal := joined && kept
      let allTogether := legal && !separate
      let anyStorage := kept
      (legal ≠ allTogether ↔ joined = true ∧ kept = true ∧ separate = true) ∧
      (legal ≠ anyStorage ↔ joined = false ∧ kept = true) ∧
      (allTogether = anyStorage ↔ kept = false ∨ (joined = true ∧ separate = false)) := by decide

--@ 1652 1679 1713 1781 | 两种定义各引不同附录，两表都指明法定列，另一列只供参考。若逐项允许用参考结论替代法定结论，可能同时出现一组档案过宽、另一组过窄。此时汇总通过数不变，逐件结论却正好互换。 | 只比较两份独立分类档案的审查输出。a和b分别为依.053转.080和.203转.298的法定列已独立作出的文书判断，r和s为假想审批器改用各自便查列后的判断。没有从文字推定真实数据必产生差异，也未计算任何表内数值。
theorem governingColumns :
    ∀ a b r s : Bool,
      let proper := (a,b)
      let alternative := (r,s)
      let sameCount := ((a && b) = (r && s) ∧ (a || b) = (r || s))
      (sameCount ∧ proper ≠ alternative ↔ a ≠ b ∧ a = s ∧ b = r) ∧
      (sameCount ∧ proper.1 = alternative.1 → proper.2 = alternative.2) ∧
      ((a || r, b || s) = proper ↔ (r = true → a = true) ∧ (s = true → b = true)) := by intro a; cases a <;> decide

--@ 1998 2023 | 法定栏与仅供信息栏均有独立审查结果时，拟制的宽松审核器只要一种通过就算通过，严苛审核器则要求两栏都通过。两者对照法定栏的误差方向相反。缺少法定结果时，即便信息栏明确，也不能据此视为已完成法定审核。 | 限.772所引的.798附录A表A-1有明文法定列的记录，不含其他派生方式。available为已查到法定依据，official、reference为按相应栏对同一文书作出的外部结论。结果拆成审核完成和有通过依据两项。缺文书不等同于反面结论。未以参考值计算实物类别。
theorem authorityRecord :
    ∀ available official reference : Bool,
      let approved := available && official
      let strict := approved && reference
      let broad := available && (official || reference)
      let automatic := approved || reference
      (strict ≠ approved ↔ available = true ∧ official = true ∧ reference = false) ∧
      (broad ≠ approved ↔ available = true ∧ official = false ∧ reference = true) ∧
      (automatic ≠ broad ↔ available = false ∧ reference = true) ∧
      (strict = broad ↔ available = false ∨ official = reference) := by decide
end MA.Licensing73.Licensing
#print axioms MA.Licensing73.Licensing.reviewD
#print axioms MA.Licensing73.Licensing.reviewAndGrant
#print axioms MA.Licensing73.Licensing.policySigners
#print axioms MA.Licensing73.Licensing.planThreshold
#print axioms MA.Licensing73.Licensing.roleOrLeave
#print axioms MA.Licensing73.Licensing.jobChoice
#print axioms MA.Licensing73.Licensing.offerVsCompulsion
#print axioms MA.Licensing73.Licensing.facilityScope
#print axioms MA.Licensing73.Licensing.limitedCarveout
#print axioms MA.Licensing73.Licensing.twoLabels
#print axioms MA.Licensing73.Licensing.independentList
#print axioms MA.Licensing73.Licensing.appendixD
#print axioms MA.Licensing73.Licensing.listPriority
#print axioms MA.Licensing73.Licensing.listDiscretion
#print axioms MA.Licensing73.Licensing.compelledInfo
#print axioms MA.Licensing73.Licensing.secretAlternatives
#print axioms MA.Licensing73.Licensing.segregableParts
#print axioms MA.Licensing73.Licensing.protectedUses
#print axioms MA.Licensing73.Licensing.noticeStillDue
#print axioms MA.Licensing73.Licensing.twoCalendars
#print axioms MA.Licensing73.Licensing.whichParagraph
#print axioms MA.Licensing73.Licensing.onePerson
#print axioms MA.Licensing73.Licensing.monthAndQuarter
#print axioms MA.Licensing73.Licensing.differentEnds
#print axioms MA.Licensing73.Licensing.overlappingRecords
#print axioms MA.Licensing73.Licensing.reviewFrequency
#print axioms MA.Licensing73.Licensing.weeklyNotAnnual
#print axioms MA.Licensing73.Licensing.separateActors
#print axioms MA.Licensing73.Licensing.adviceVsFiling
#print axioms MA.Licensing73.Licensing.threeRegistries
#print axioms MA.Licensing73.Licensing.issuingDuty
#print axioms MA.Licensing73.Licensing.distinctRoles
#print axioms MA.Licensing73.Licensing.scopeAndRecord
#print axioms MA.Licensing73.Licensing.differentNotice
#print axioms MA.Licensing73.Licensing.postingIsSeparate
#print axioms MA.Licensing73.Licensing.separateLetters
#print axioms MA.Licensing73.Licensing.priorNotLater
#print axioms MA.Licensing73.Licensing.twoRecipients
#print axioms MA.Licensing73.Licensing.recipientProcedure
#print axioms MA.Licensing73.Licensing.firstAndEach
#print axioms MA.Licensing73.Licensing.lifetimeRecords
#print axioms MA.Licensing73.Licensing.writingForDuty
#print axioms MA.Licensing73.Licensing.additionalPerson
#print axioms MA.Licensing73.Licensing.namedCapacity
#print axioms MA.Licensing73.Licensing.twoMilestones
#print axioms MA.Licensing73.Licensing.specificScope
#print axioms MA.Licensing73.Licensing.specificEntry
#print axioms MA.Licensing73.Licensing.sameCategory
#print axioms MA.Licensing73.Licensing.twoLabelsInFile
#print axioms MA.Licensing73.Licensing.twoCapacities
#print axioms MA.Licensing73.Licensing.twoCitations
#print axioms MA.Licensing73.Licensing.twoDocuments
#print axioms MA.Licensing73.Licensing.twoFileTypes
#print axioms MA.Licensing73.Licensing.partialException
#print axioms MA.Licensing73.Licensing.recordVocabulary
#print axioms MA.Licensing73.Licensing.unitPairing
#print axioms MA.Licensing73.Licensing.twoTrackRecord
#print axioms MA.Licensing73.Licensing.declaredOrKnown
#print axioms MA.Licensing73.Licensing.fileSeparation
#print axioms MA.Licensing73.Licensing.governingColumns
#print axioms MA.Licensing73.Licensing.authorityRecord
