import Std
namespace MA.Justice63

--@ 41792 41428 | 亲子确认或扶养单独可并辖，加监护或探望请求只得向家事法院起诉 | 纯州内209C新诉，未成年，排除自愿登记等其他类型，仅查请求组合
theorem jointFiling (parentage support custody visit : Bool) :
    let concurrent := parentage = true ∨ support = true
    let exclusive := custody = true ∨ visit = true
    let district := concurrent ∧ ¬exclusive
    (concurrent ∧ ¬district ↔ (parentage = true ∨ support = true) ∧ (custody = true ∨ visit = true)) ∧ (district → custody = false ∧ visit = false) := by
  dsimp only
  grind

--@ 41753 41775 41826 41828 | 外州死亡两县均有待管遗产时先案排他，错县则改走终局前移送分支 | 固定非居民及第二县适格，两县分庭，先案规则不适用于错县，移送尚须法院裁量
theorem firstCounty (firstDay secondDay : Nat) (assetsFirst beforeFinal : Bool) :
    let first := assetsFirst = true ∧ firstDay<secondDay
    let transfer := assetsFirst = false ∧ beforeFinal = true
    firstDay<secondDay → (¬(first ∧ transfer) ∧ ((first ∨ transfer) ↔ assetsFirst = true ∨ beforeFinal = true)) := by
  dsimp only
  grind

--@ 41764 41775 41804 41818 | 专属离婚、特定拨款管理与一般衡平并辖有别，劳动争议禁制专归高院 | 限四类按主诉互斥，只有本有管辖才得一般法院文书推定
theorem jurisdictionClass (divorce appropriation equity laborInjunction : Bool) :
    let special := divorce = true ∨ appropriation = true
    let probate := special ∨ (equity = true ∧ laborInjunction = false)
    let shared := equity = true ∧ laborInjunction = false
    ¬(special ∧ equity = true) → ((probate ∧ ¬shared ↔ special) ∧ (equity = true → laborInjunction = true → ¬probate)) := by
  dsimp only
  grind

--@ 41754 41829 41807 | 取出遗嘱原件的二十日数字与按上诉届满动态理解恰在第21至30日不同 | 普通私人案件，假设无顺延或实际上诉，完整日，从次日起算；资格、外国证明必要性、听审均具
theorem willWindow (afterEntry : Nat) :
    let old := 20<afterEntry
    let current := 30<afterEntry
    let timelyAppeal := afterEntry≤30
    (old ∧ ¬current ↔ 21≤afterEntry ∧ afterEntry≤30) ∧ (old ∧ timelyAppeal ↔ old ∧ ¬current) ∧ (current → old) := by
  dsimp only
  omega

--@ 41807 41830 41829 | 第25日仍在通常上诉期，反对出庭裁令前撤回不妨特定执行人行为保护，取原件另查 | 特定授权后行为，无顺延，裁令前反对已撤销或未提；原件条文只测数字
theorem executorPending (elapsed : Nat) (appeared withdrew heard : Bool) :
    let covered := elapsed>0 ∧ elapsed<30 ∧ (appeared = false ∨ withdrew = true)
    let literal := elapsed>20 ∧ heard = true
    elapsed=25 → ((covered ∧ ¬literal ↔ (appeared = false ∨ withdrew = true) ∧ heard = false) ∧ (appeared = true → (covered ↔ withdrew = true))) := by
  dsimp only
  grind

--@ 41757 41758 41767 | 中间令通常上诉无自动停止，法官提报后保权必需程序例外；未上诉的错误影响可另复核 | 仅一般中间事项，报告已附停令，复核限终局上诉，具体程序系所停范围
theorem interimReport (reportStay necessary appealed error : Bool) :
    let stopped := reportStay = true ∧ necessary = false
    let review := appealed = false ∧ error = true
    (stopped ∧ ¬review ↔ reportStay = true ∧ necessary = false ∧ (appealed = true ∨ error = false)) ∧ (necessary = true → ¬stopped) := by
  dsimp only
  grind

--@ 41761 41785 | 资不抵债遗产法院自审排指定转引，委员受命另须充分理由才循撤令入口 | 固定互斥状态，非断言所有委员规则仍普遍适用
theorem claimExaminer (insolvent selfReview cause : Bool) :
    let own := insolvent = true ∧ selfReview = true
    let revoke := insolvent = true ∧ selfReview = false ∧ cause = true
    ¬(own ∧ revoke) ∧ (own ∨ revoke ↔ insolvent = true ∧ (selfReview = true ∨ cause = true)) := by
  dsimp only
  grind

--@ 41762 41788 | 速记员庭外宣誓须归档凭证，州付指定抄本另需法官证明 | 事实审判已任命，法院未强令当庭，抄本已奉令提供
theorem stenographer (attendance transcript : Nat) (outside filed certified : Bool) :
    let oath := outside = false ∨ filed = true
    let publicPay := if certified = true then attendance+transcript else 0
    (oath ∧ publicPay>0 ↔ (outside = false ∨ filed = true) ∧ certified = true ∧ (attendance>0 ∨ transcript>0)) ∧ (outside = true → filed = false → ¬oath) := by
  dsimp only
  grind

--@ 41763 41765 41773 | 他人同一受托人更早账目可并入，较迟案仍可能普通合并，部分改判可只调末账 | 限合法到达最高院、两案均在审，改判正增量，未发回
theorem accountAppeals (first other balance delta : Nat) (generalGranted : Bool) :
    let joined := other≤first ∨ generalGranted = true
    (joined ∧ other>first ↔ generalGranted = true ∧ first<other) ∧ (balance+delta>balance ↔ delta>0) := by
  dsimp only
  grind

--@ 41767 41768 41769 | 已上诉普通终局执行、衡平命令及离婚暂判时钟必须分开，附带事项上诉不暂停解除婚姻时钟 | 合法待审，无独立停止令；家庭诉限仅争金钱或另争解消，规则62(g)
theorem nisiException (equity divorce contestsDissolution : Bool) :
    let ordinary := equity = false ∧ divorce = false
    let clockStop := divorce = true ∧ contestsDissolution = true
    let mechanical := divorce = true
    (mechanical ∧ ¬clockStop ↔ divorce = true ∧ contestsDissolution = false) ∧ (clockStop → ¬ordinary) ∧ (equity = true → ¬ordinary) := by
  dsimp only
  grind

--@ 41770 41771 41772 41793 | 撤换后上诉不阻继任，特别停止另论，终局撤销后继任权止并返还 | 已任继任者，未履交付且继任已申请，未另指定受领者，停止限全部暂停
theorem replacementPower (suspended reversed refuses : Bool) :
    let active := suspended = false ∧ reversed = false
    let enforce := active ∧ refuses = true
    let returnBack := reversed = true
    ¬(enforce ∧ returnBack) ∧ (refuses = true → suspended = false → (enforce ↔ ¬returnBack)) := by
  dsimp only
  grind

--@ 41776 41779 41796 | 空白处法官过半规则与通知送达已有律师的一般效力分开 | 出庭有授权，只漏签名下打印姓名，不否定出庭；未免通知
theorem noticeRules (judges votes : Nat) (covered counsel servedLawyer servedParty : Bool) :
    let canMake := covered = false ∧ judges<2*votes
    let served := servedParty = true ∨ (counsel = true ∧ servedLawyer = true)
    (canMake ∧ ¬served ↔ covered = false ∧ judges<2*votes ∧ servedParty = false ∧ (counsel = false ∨ servedLawyer = false)) ∧ (judges=2*votes → ¬canMake) := by
  dsimp only
  grind

--@ 41780 41801 | 一方已书面同意时，另一方自愿出庭与仅弃通知对庭外办理和免通知的效果不同 | 限两人，弃通知不伴同意，出庭不当然归为明示弃权
theorem noticeAssent (written appears waive : Bool) :
    let outside := written = true ∨ appears = true
    let dispense := written = true ∨ waive = true
    ((outside ∧ ¬dispense) ↔ written = false ∧ appears = true ∧ waive = false) ∧ ((dispense ∧ ¬outside) ↔ written = false ∧ appears = false ∧ waive = true) := by
  dsimp only
  grind

--@ 41781 41800 41803 | 例行无预告通知令可随时发出，挂号信授权和法院增订一报各自判断 | 同一程序分别需个人送达及公告，已有首选本地报，未要求其他送达
theorem noticeService (routine priorNeed directed mailed extra : Bool) :
    let anytime := routine = true ∧ priorNeed = false
    let personal := directed = true ∧ mailed = true
    let count := if extra = true then 2 else 1
    (anytime ∧ ¬personal ∧ count=2 ↔ routine = true ∧ priorNeed = false ∧ (directed = false ∨ mailed = false) ∧ extra = true) := by
  dsimp only
  grind

--@ 41782 41784 41815 | 一般惩处权不消除监禁先审原令管辖及欺诈、涤除后停刑的限制，社区服务另有周限 | 已认定民事扶养藐视，限必要条件，不充分推监禁
theorem confinement (hours : Nat) (jurisdiction clean purged : Bool) :
    let prisonGate := jurisdiction = true ∧ clean = true ∧ purged = false
    (hours≤40 ∧ ¬prisonGate ↔ hours<41 ∧ (jurisdiction = false ∨ clean = false ∨ purged = true)) ∧ (purged = true → ¬prisonGate) := by
  dsimp only
  grind

--@ 41783 | 扶养欠额满六个月量与拘提未成并存才走特别令，三十日通知和一年未清证据另表 | 等额月负担，机构请求附宣誓等齐全，后两时钟从发令及系统录入分别算，证据非定罪
theorem warrantArrears (monthly arrears notifyDay years : Nat) (failed outstanding : Bool) :
    let issue := arrears≥6*monthly ∧ failed = true
    let evidence := issue ∧ outstanding = true ∧ years≥1
    (issue ∧ notifyDay≤30 ∧ ¬evidence ↔ arrears≥6*monthly ∧ failed = true ∧ notifyDay<31 ∧ (outstanding = false ∨ years=0)) ∧ (evidence → arrears≥6*monthly) := by
  dsimp only
  grind

--@ 41786 41787 41805 | 争议或保留裁判须通知已留址自到者，登记受托免责文书另按契据同额收费 | 固定无律师，另有利害人提出原件，每案编号，费用外给
theorem docketNotice (priorCases fee : Nat) (contested reservedJudgment address request : Bool) :
    let notify := (contested = true ∨ reservedJudgment = true) ∧ address = true
    let charge := if request = true then fee else 0
    (notify ∧ charge>0 ↔ (contested = true ∨ reservedJudgment = true) ∧ address = true ∧ request = true ∧ fee>0) ∧ priorCases+1>priorCases := by
  dsimp only
  grind

--@ 41789 41790 41791 41799 | 争议账目受命重判可酌拨律师费但受发回指示限制，超收返还与已定服务费动议分开 | 固定公平金额已认定，无另案，服务费执行限已定未付且有动议，律师直接申请另合程序
theorem accountFees (paid fair : Nat) (contrary motion : Bool) :
    let refund := paid-fair
    let enforce := motion = true ∧ fair>paid
    let allocation := contrary = false
    (refund>0 → ¬enforce) ∧ (enforce ∧ ¬allocation ↔ motion = true ∧ paid<fair ∧ contrary = true) ∧ (paid≥fair → refund+fair=paid) := by
  dsimp only
  grind

--@ 41794 41795 | 临时投资与交付未成年人父母的不同申请身份及千元严格界限 | 在结算中，现金已在管理人手中，申请人分案，合格投资及其余条件外给
theorem minorCash (amount : Nat) (interested executorPetition : Bool) :
    let invest := interested = true
    let parent := executorPetition = true ∧ amount<1000
    (invest ∧ ¬parent ↔ interested = true ∧ (executorPetition = false ∨ amount≥1000)) ∧ (amount=999 → (parent ↔ executorPetition = true)) := by
  dsimp only
  grind

--@ 41797 41798 | 正式申请后材料询问与涉嫌隐匿遗产的宣誓审查可并存，后者最终记录须签字 | 已有利害人投诉及法院传唤，审查确已进行，身份属执行人并不排除
theorem estateInquiry (petition query : Nat) (party material suspected signed : Bool) :
    let interrogatory := petition<query ∧ party = true ∧ material = true
    let missing := suspected = true ∧ signed = false
    (interrogatory ∧ missing ↔ query>petition ∧ party = true ∧ material = true ∧ suspected = true ∧ signed = false) ∧ (petition=query → ¬interrogatory) := by
  dsimp only
  grind

--@ 41808 41809 41810 | 电子档也受保管要求，防火空间不足须证明需求与公众便利酌整旧簿互不替代 | 已由主管人员判断，非自动决定支出
theorem safeFiles (physical electronic insufficient convenience : Bool) :
    let keep := physical = true ∨ electronic = true
    let certify := keep ∧ insufficient = true
    let rearrange := keep ∧ convenience = true
    (physical = false → (certify ∧ ¬rearrange ↔ electronic = true ∧ insufficient = true ∧ convenience = false)) ∧ (certify → keep) := by
  dsimp only
  grind

--@ 41812 41813 | 家庭调查排特设调查并须判前书报，未成年子女执行另委监护人送达 | 固定家庭事项待审，另案已违反判决且获任命，书报已成
theorem guardianRoles (report finalDay : Nat) (specialInvestigation enforcementAppointment : Bool) :
    let inquiry := specialInvestigation = false ∧ report<finalDay
    let service := enforcementAppointment = true
    (service ∧ ¬inquiry ↔ enforcementAppointment = true ∧ (specialInvestigation = true ∨ finalDay≤report)) ∧ (report=finalDay → ¬inquiry) := by
  dsimp only
  grind

--@ 41814 | 后续撤销或终止同属限制传输，非公开且不得多于必要范围 | 仅法定失能力任命、授权用途，信息量同质且最小必要量给定，另无披露依据
theorem limitedOrder (fields needed : Nat) (appointment ending rescinded disclosesPublicly : Bool) :
    let covered := appointment = true ∨ ending = true ∨ rescinded = true
    let bad := covered ∧ (fields>needed ∨ disclosesPublicly = true)
    (appointment = false → (bad ↔ (ending = true ∨ rescinded = true) ∧ (needed<fields ∨ disclosesPublicly = true))) ∧ (covered → fields=needed → (bad ↔ disclosesPublicly = true)) := by
  dsimp only
  grind

--@ 41816 41817 41819 41821 | 非假日周六公共便利才开；已排定单名法官缺席书记延期，有缺额另可延期；节假日改期 | 假设星期六常规节点，排除具体听审安排，缺席及职位空缺互斥
theorem sessionCalendar (holiday needed absent vacancy : Bool) :
    let opened := holiday = false ∧ needed = true
    let mandatory := opened ∧ absent = true
    let discretion := opened ∧ vacancy = true
    (mandatory ∧ ¬discretion ↔ holiday = false ∧ needed = true ∧ absent = true ∧ vacancy = false) ∧ (holiday = true → ¬mandatory ∧ ¬discretion) := by
  dsimp only
  grind

--@ 41818 41823 | 受托不动产和平进占排除该止赎禁令路径，不等于普通金钱诉无法扣押财产的禁令路径亦关闭 | 受托人适格、资产独立，法院已判断妨碍管理，只核两种入口
theorem injunctionPaths (openPeaceable attachable : Bool) :
    let foreclosure := openPeaceable = false
    let attachment := attachable = false
    ((foreclosure ∨ attachment) ∧ ¬(foreclosure ∧ attachment) ↔ (openPeaceable = true ∧ attachable = false) ∨ (openPeaceable = false ∧ attachable = true)) := by
  dsimp only
  grind

--@ 41825 | 判后变更终局需双亲通知、实质变化及必要性，无预告紧急暂令五日并非替代 | 固定合格申请及儿童利益，紧急且有具体伤害事实和书面后续通知
theorem custodyTemporary (duration : Nat) (both changed best urgent : Bool) :
    let merits := both = true ∧ changed = true ∧ best = true
    let emergency := both = false ∧ urgent = true ∧ duration≤5
    ¬(merits ∧ emergency) ∧ (urgent = true → both = false → (¬emergency ↔ duration>5)) := by
  dsimp only
  grind


--@ 41831 41889 41890 | Hampshire普通任命一席，§3B特设巡回职不新创，§3C十九巡回席另列 | 仅对法定新增计数，未假定在任总人数或兼职
theorem circuitCounting (oldCount : Nat) :
    let added := 19
    let mistaken := oldCount+1+19
    mistaken=(oldCount+added)+1 ∧ mistaken>oldCount+added := by
  dsimp only
  omega

--@ 41832 41905 | 空缺时代理法官可在州内跨县批准，须免听审或已听审 | 仅适格代理法官，担保向代理及继任者
theorem vacancyBond (vacant acting withinState noHearing heard : Bool) :
    let approval := vacant = true ∧ acting = true ∧ withinState = true ∧ (noHearing = true ∨ heard = true)
    (noHearing = false → (approval ↔ vacant = true ∧ acting = true ∧ withinState = true ∧ heard = true)) ∧ (vacant = true → acting = false → ¬approval) := by
  dsimp only
  grind

--@ 41833 41834 | 连续逾六个月非病灾缺卷与合格保额分开；追偿超补卷费才有余额 | 已按令且有核准保证人，实收额独立给定，限整月
theorem registerBond (months amount recovery expense : Nat) (ill casualty : Bool) :
    let valid := 1000≤amount ∧ amount≤10000
    let forfeited := months>6 ∧ ill = false ∧ casualty = false
    (valid ∧ forfeited ∧ recovery-expense>0 ↔ 999<amount ∧ amount<10001 ∧ months≥7 ∧ ill = false ∧ casualty = false ∧ expense<recovery) ∧ (months=6 → ¬forfeited) := by
  dsimp only
  grind

--@ 41835 41858 41895 | 登记官缺席与离任在助理无法履职时均须任临时官，但等额报酬承担方不同 | 固定登记官不能履职，非缺席即死亡免职辞职，临时官已宣誓
theorem temporaryPayer (pay : Nat) (absent assistantAvailable : Bool) :
    let acting := assistantAvailable = false
    let principal := if acting ∧ absent = true then pay else 0
    let statePay := if acting ∧ absent = false then pay else 0
    (acting → principal+statePay=pay) ∧ (assistantAvailable = true → principal+statePay=0) ∧ ¬(principal>0 ∧ statePay>0) := by
  dsimp only
  grind

--@ 41836 41889 41894 | 外县指定执勤须记天数日期事由，报销另凭首席证明 | 限§8及Hampshire巡回各自适用之指派，必要实支
theorem visitingJudge (days dates occasions : Nat) (recorded reported chief : Bool) :
    let cert := days=dates ∧ days=occasions ∧ recorded = true ∧ reported = true
    let payment := chief = true
    (cert ∧ ¬payment ↔ days=dates ∧ dates=occasions ∧ recorded = true ∧ reported = true ∧ chief = false) ∧ (dates≠occasions → ¬cert) := by
  dsimp only
  grind

--@ 41837 41838 41850 | 原件保管及继任交付、难辨签名下补名与对外同时实名是三事 | 固定已存文件，书记可补正，特定夫妻被识别，不以惯用语替代
theorem copyNaming (illegible external husband wife successor : Bool) :
    let deficient := external = true ∧ ¬(husband = true ∧ wife = true)
    let annotate := illegible = true
    let deliver := successor = true
    (deliver ∧ annotate ∧ deficient ↔ illegible = true ∧ external = true ∧ successor = true ∧ (husband = false ∨ wife = false)) ∧ (husband = true → wife = true → ¬deficient) := by
  dsimp only
  grind

--@ 41839 41840 | 同县异区地产仅触发本两条中的异区索引路径；跨县另送两种登记官 | 遗产清单已揭示单处已登记地，跨县必异区，计文书传送非去重机构
theorem inventoryRoutes (differentDistrict differentCounty : Bool) :
    let transmissions := (if differentDistrict = true then 1 else 0)+(if differentCounty = true then 2 else 0)
    (differentCounty = true → differentDistrict = true) → ((transmissions=1 ↔ differentDistrict = true ∧ differentCounty = false) ∧ (transmissions=3 ↔ differentCounty = true) ∧ transmissions≠2) := by
  dsimp only
  grind

--@ 41841 41842 41845 | 三个月未交须通知税务机关，书面请求匹配住所另供评估，公益文书即时独立通知 | 固定公益基金设立文件已登记，未申报超过三个月，首项天数自届满，非清单寄送免除
theorem registryRecipients (days : Nat) (written matchTown : Bool) :
    let late := days>30
    let recipients := 2 + (if written = true ∧ matchTown = true then 1 else 0)
    (late ∧ recipients=3 ↔ days≥31 ∧ written = true ∧ matchTown = true) ∧ (recipients=2 ↔ written = false ∨ matchTown = false) := by
  dsimp only
  grind

--@ 41843 41851 41852 | 助理登记缺职即时报告，获准补任三年不免再报姓名住址日期 | 限Middlesex各一常设第一及普通助理，两者有任用审批，报告限普通助理
theorem vacancyNotification (firstTerm assistantTerm : Nat) (vacancy name residence dateKnown : Bool) :
    let terms := firstTerm=3 ∧ assistantTerm=3
    let reports := vacancy = true ∧ name = true ∧ residence = true ∧ dateKnown = true
    (terms ∧ ¬reports ↔ firstTerm=3 ∧ assistantTerm=3 ∧ (vacancy = false ∨ name = false ∨ residence = false ∨ dateKnown = false)) ∧ (terms → firstTerm+assistantTerm=6) := by
  dsimp only
  grind

--@ 41844 41847 41858 41859 | 登记副本费与两类助理转交的净规费在四季首个指定周一缴州库，薪金不计 | 同一期无重复、所有转交项均为规费，既已收讫
theorem feesQuarter (copies assistant manager salary : Nat) :
    let due := copies+assistant+manager
    let mistaken := copies+salary+assistant+manager
    (due=mistaken ↔ salary=0) ∧ (due=copies ↔ assistant=0 ∧ manager=0) := by
  dsimp only
  omega

--@ 41848 41849 41857 | 登记官复印签名等效排执行令，特定助理电子签名须附称谓；法官仍可补令通知 | 分案比较登记官签名及助理签名，补通知前提法官认为不足
theorem signatureModes (execution facsimile electronic designation insufficient : Bool) :
    let eq := facsimile = true ∧ execution = false
    let assistant := electronic = true ∧ designation = true
    (assistant ∧ ¬eq ∧ insufficient = true ↔ electronic = true ∧ designation = true ∧ insufficient = true ∧ (facsimile = false ∨ execution = true)) ∧ (execution = true → ¬eq) := by
  dsimp only
  grind

--@ 41853 41854 41855 41883 | Middlesex行政副助四与案件管理一同档，管理助理八另档，误赋行政司法权限不能作为替代 | 满配且足额拨款，登记官薪金基数，统一千分单位，非实付调查
theorem middlesexPay (registerPay : Nat) :
    let upper := (4+1)*835*registerPay
    let lower := 8*770*registerPay
    upper+lower=10335*registerPay ∧ (registerPay>0 → lower>upper) := by
  dsimp only
  omega

--@ 41860 41861 41862 41863 | 四县书记均排专属监誓，Dukes和Nantucket对交办事务另列批准 | 限各县已任命，前两县仅比较条文字面未明列额外条件，不推别法豁免
theorem countyOaths (reserved island approval assigned : Bool) :
    let oath := reserved = false
    let work := assigned = true ∧ (island = false ∨ approval = true)
    (assigned = true ∧ oath ∧ ¬work ↔ assigned = true ∧ reserved = false ∧ island = true ∧ approval = false) ∧ (island = true → work → approval = true) := by
  dsimp only
  grind

--@ 41864 41865 41866 41868 41870 41872 | 六县定额岗位按法定人数满配合十九，任一缺额即少于十一万四千美元 | 假设同一给付周期，每岗六千且分岗不重叠，缺额不超十九
theorem fixedDeputies (vacancies : Nat) :
    let posts := 3+1+6+3+5+1
    vacancies≤posts → ((posts-vacancies)*6000+6000*vacancies=114000 ∧ ((posts-vacancies)*6000<114000 ↔ vacancies>0)) := by
  dsimp only
  omega

--@ 41867 41869 41871 41873 41882 | 四县十一比例岗合计为首席年薪的134.5905%，折合单岗超过定额六千的切点统一 | 足额拨款，每岗按各县登记官基薪15%，忽略取整，百万分单位
theorem percentDeputies (chiefSalary : Nat) :
    let register := 8157*chiefSalary
    let each := 15*register
    let total := (6+3+1+1)*each
    total=1345905*chiefSalary ∧ (each>6000000000 ↔ 122355*chiefSalary>6000000000) := by
  dsimp only
  omega

--@ 41875 41888 41878 41881 | 四县各三与两县各二的庭务员满配十六，州另付登记职薪及依拨款协助 | 假设一场每人同额，登记工资及其他协助不重叠，均按一期间
theorem attendingStaff (attendee staff assistance : Nat) :
    let officers := (4*3+2*2)*attendee
    let total := officers+staff+assistance
    (total=staff+assistance ↔ attendee=0) ∧ total=16*attendee+staff+assistance := by
  dsimp only
  omega

--@ 41896 41897 41899 41900 | 额外宣誓和归档不放行费用利益，登记官本县案件与法官全州案件范围区分 | 分别固定普通登记官和任职法官、待决业务、有利益，不把未列案件当许可
theorem oathScope (oath filed localMatter anyProbate : Bool) :
    let ready := oath = true ∧ filed = true
    let registerBar := localMatter = true
    let judgeBar := anyProbate = true
    (localMatter = true → anyProbate = true) → ((ready ∧ judgeBar ∧ ¬registerBar ↔ oath = true ∧ filed = true ∧ localMatter = false ∧ anyProbate = true) ∧ (registerBar → judgeBar)) := by
  dsimp only
  grind

--@ 41900 41901 | 本县法官自家未成年监护可邻县办理，与遗嘱在本县提出时必须邻县任命有别 | 适格未成年、本县居民、法官已在遗嘱列名，限§7例外
theorem fiduciaryJudge (ownCounty adjacent ownChild : Bool) :
    let improper := ownCounty = true ∧ adjacent = false
    let guardianship := ownChild = true ∧ adjacent = true
    (improper → ¬guardianship) ∧ (ownChild = true → ownCounty = true → (¬improper ↔ guardianship)) := by
  dsimp only
  grind

--@ 41902 41903 41904 | 两位主管办公保障与年报双送首席要求分开，副行政主管不能替代第二受件人 | 固定上级监督，合法月日编码且无顺延，报告及办公条件独立
theorem annualAdministration (date : Nat) (chief trialChief chiefOffice deputyOffice : Bool) :
    let report := date≤1001 ∧ chief = true ∧ trialChief = true
    let offices := chiefOffice = true ∧ deputyOffice = true
    (offices ∧ ¬report ↔ chiefOffice = true ∧ deputyOffice = true ∧ (date>1001 ∨ chief = false ∨ trialChief = false)) ∧ (date=1001 → (report ↔ chief = true ∧ trialChief = true)) := by
  dsimp only
  grind


--@ 42965 42913 42914 42915 42916 | 担保罚额判决可依后续违约分次执行，第二次不超过余限，另诉契约不在此计 | 已选担保路径、有后续动议，两次应付各已核，不假定其他诉额
theorem bondExhausted (penalty firstDue laterDue : Nat) :
    let first := min penalty firstDue
    let second := min (penalty-first) laterDue
    first+second=min penalty (firstDue+laterDue) ∧ (second>0 ↔ firstDue<penalty ∧ laterDue>0) := by
  dsimp only
  omega

--@ 42917 42919 | 先判州外须认证誊本，州内异院须认证证明，均另查救济穷尽和书记收受命令 | 仅另诉得胜后执行的明文必要条件，假定无其他特别程序
theorem judgmentDocuments (out transcript certificate exhausted received : Bool) :
    let form := (out = true ∧ transcript = true) ∨ (out = false ∧ certificate = true)
    let gate := form ∧ exhausted = true ∧ received = true
    (out = true → (gate ↔ transcript = true ∧ exhausted = true ∧ received = true)) ∧ (out = false → (gate ↔ certificate = true ∧ exhausted = true ∧ received = true)) ∧ (gate → form) := by
  dsimp only
  grind

--@ 42918 42921 42926 | 本地诉错审地仍须指向正确县，地区法院损害额超二十另须土地文字 | 仅法定形式及所向县效力，不推实际选土地执行
theorem venueLevy (amount : Nat) (directed properSheriff landLanguage : Bool) :
    let destination := directed = true ∧ properSheriff = true
    let form := amount≤20 ∨ landLanguage = true
    (destination ∧ ¬form ↔ directed = true ∧ properSheriff = true ∧ amount≥21 ∧ landLanguage = false) ∧ (amount=20 → form) := by
  dsimp only
  grind

--@ 42920 42922 | 初次一年与续次自前返期五年，过期未偿另可动议，清偿后十日返还 | 完整月末无争议，普通债权未触总时效，两个起点分别归零
theorem executionExpiry (months days : Nat) (successive unsatisfied : Bool) :
    let limit := if successive = true then 60 else 12
    let move := unsatisfied = true ∧ months>limit
    let lateReturn := unsatisfied = false ∧ days>10
    ¬(move ∧ lateReturn) ∧ (12<months ∧ months≤60 → (move ↔ unsatisfied = true ∧ successive = false)) := by
  dsimp only
  grind

--@ 42924 42925 42936 | 非执行标的误售获赔与公司成员个人财产取回两类恢复余款，普通公司财产执行不自动适用 | 固定原已部分受偿且已动议，仅计依法确定剩余
theorem newExecution (total effective : Nat) (ineligible damages member recovered : Bool) :
    let route := (ineligible = true ∧ damages = true) ∨ (member = true ∧ recovered = true)
    let left := total-effective
    (route ∧ left>0 ↔ effective<total ∧ ((ineligible = true ∧ damages = true) ∨ (member = true ∧ recovered = true))) ∧ (ineligible = false → member = false → ¬route) := by
  dsimp only
  grind

--@ 42927 42935 | 住宅简易程序判后核准暂停只从签发期限扣除，不延执行期 | 地区法院依规则入判，整月无顺延，暂停全在签发前且法院命令或协议已备案
theorem possessionClocks (toIssue stayed toService : Nat) :
    let issued := toIssue≤3+stayed
    let served := toService≤3
    stayed≤toIssue → ((issued ∧ served ↔ toIssue-stayed≤3 ∧ toService≤3) ∧ (issued ∧ ¬served ∧ toService≤3+stayed ↔ toIssue≤3+stayed ∧ 4≤toService ∧ toService≤3+stayed)) := by
  dsimp only
  omega

--@ 42928 | 外国金钱终判的约束力与待上诉时许可暂缓并存 | 已在原地可执行、其余承认条件满足，排税罚和婚姻家庭扶养，证明达到法院满意
theorem foreignPending (personal subject pending entitled intends : Bool) :
    let conclusive := personal = true ∧ subject = true
    let stay := pending = true ∨ (entitled = true ∧ intends = true)
    (conclusive ∧ stay ∧ pending = false ↔ personal = true ∧ subject = true ∧ pending = false ∧ entitled = true ∧ intends = true) ∧ (pending = true → stay) := by
  dsimp only
  grind

--@ 42929 42930 42931 | 严格早于四月的财产执行与释押担保分流，直接财产不足还需拒免或无理拖延 | 两案均有动议及其他要件，§26复审另在独立程序中，不判断联邦优先
theorem specialJudgment (months debt secured : Nat) (released refused delay : Bool) :
    let assetRoute := months>4 ∧ released = false
    let bondRoute := months>4 ∧ released = true
    let further := assetRoute ∧ secured<debt ∧ (refused = true ∨ delay = true)
    (further → ¬bondRoute) ∧ (assetRoute ∨ bondRoute ↔ months≥5) ∧ (months=4 → ¬further) := by
  dsimp only
  grind

--@ 42932 | 同身份相互执行须保留律师留置部分，只有较小令原可吃入留置额时抵销额减少 | 已请求并交同一执行员，排既往转让和多当事人例外，仅第一笔有留置
theorem setoffLien (first second lien : Nat) :
    lien≤first → ((min (first-lien) second < min first second ↔ lien>0 ∧ second+lien>first) ∧ min (first-lien) second+lien≤first) := by
  omega

--@ 42933 42934 42954 | 原租期百年且剩五十年才按不动产；可行选择指令不改变分类 | 权利可执行，剩余不超原期，其他路径另有
theorem routeByTerm (original remaining : Nat) (direct feasible : Bool) :
    let land := original≥100 ∧ remaining≥50
    let obligated := direct = true ∧ feasible = true
    let personal := obligated ∧ ¬land
    (personal ↔ direct = true ∧ feasible = true ∧ (original<100 ∨ remaining<50)) ∧ (original=100 → remaining=50 → ¬personal) := by
  dsimp only
  grind

--@ 42937 42938 42939 | 金银流通币按款给付，流通票据未被接受则变卖致结果可能偏离票面 | 合格货币公司，普通可执行财产无特别豁免，假定金银币已付，非负变售价
theorem moneyLevy (coin face sale : Nat) (accepts : Bool) :
    let credit := coin+(if accepts = true then face else sale)
    (credit=coin+face ↔ accepts = true ∨ sale=face) ∧ (credit<coin+face ↔ accepts = false ∧ sale<face) := by
  dsimp only
  grind

--@ 42941 | 个人计划五年存入额超收入百分之七部分不在该豁免，家事或定罪返还令另看必要额 | 仅州法、无滚存、税法及联邦冲突排除，百分单位，特殊令必要额独立
theorem retirementLimit (deposits income need : Nat) (family conviction restitution : Bool) :
    let excess := 100*deposits-7*income
    let special := family = true ∨ (conviction = true ∧ restitution = true)
    (excess=0 ∧ special ∧ need>0 ↔ 100*deposits≤7*income ∧ (family = true ∨ (conviction = true ∧ restitution = true)) ∧ need>0) ∧ (excess>0 ↔ 100*deposits>7*income) := by
  dsimp only
  grind

--@ 42942 42948 | 权属或可执行性疑问且书面催保未及时补足可拒扣，解禁后令售不自动满足该条件 | 已过合理期间，恢复销售限法院已令，是否补通知另酌
theorem indemnityGate (ownership liability demand secured dissolved : Bool) :
    let refuse := (ownership = true ∨ liability = true) ∧ demand = true ∧ secured = false
    (dissolved = true ∧ ¬refuse ↔ dissolved = true ∧ ((ownership = false ∧ liability = false) ∨ demand = false ∨ secured = true)) ∧ (refuse → demand = true) := by
  dsimp only
  grind

--@ 42949 42951 | 最高人拒履约须十日内再卖，实得赔款计入扣费清偿后的余款 | 无其他扣押，已通知，债务人已请求
theorem resaleRemainder (delay resale damages fees debt : Nat) :
    let leftover := resale+damages-(fees+debt)
    (delay≤10 ∧ leftover>0 ↔ delay≤10 ∧ fees+debt<resale+damages) ∧ (fees+debt≤resale → leftover=resale-(fees+debt)+damages) := by
  dsimp only
  omega

--@ 42950 42961 | 变卖欺诈五倍实际损害与迟付五倍法定利息仅在基数相等时数值相同 | 分别具备构成，利息从催款至付款预先核定，不叠赔
theorem fivefold (actual interest : Nat) :
    (5*actual=5*interest ↔ actual=interest) ∧ (5*actual>5*interest ↔ interest<actual) := by
  omega

--@ 42952 42953 | 后扣押须通知，先付余额且尚未接通知则免对后者责任；及时知悉时余额先补第二顺位 | 限非排他占有、两执行员、先后已定，余额扣费，无第三项
theorem priorityNotice (net senior junior paidAt noticeAt : Nat) :
    let second := min (net-senior) junior
    let safe := paidAt<noticeAt
    (second>0 ∧ safe ↔ senior<net ∧ junior>0 ∧ paidAt<noticeAt) ∧ second≤junior := by
  dsimp only
  omega

--@ 42955 42956 | 先扣部分售出或解除后余物受后扣三十日，不因返期已过当然失效 | 暂停已因在先扣押，测试完整三十日内，排除同时完全售毕
theorem secondLevy (elapsed : Nat) (partialSale dissolved remainder expired : Bool) :
    let boundNow := (partialSale = true ∨ dissolved = true) ∧ remainder = true ∧ elapsed≤30
    (boundNow ∧ expired = true ↔ expired = true ∧ remainder = true ∧ (partialSale = true ∨ dissolved = true) ∧ elapsed<31) ∧ (remainder = false → ¬boundNow) := by
  dsimp only
  grind

--@ 42957 42959 42960 | 已开始执行被免职仍可完成，执行员死亡须另员，扣后当事人死亡不阻继续 | 已实际扣押，另员合格，死者未出具履职证书须另员补证
theorem completionOfficer (officerDead removed partyDead firstCertified : Bool) :
    let finish := officerDead = false ∧ removed = true
    let replace := officerDead = true
    let certify := replace ∧ firstCertified = false
    ¬(finish ∧ replace) ∧ (partyDead = true → (certify ↔ officerDead = true ∧ firstCertified = false)) := by
  dsimp only
  grind

--@ 42962 42963 | 一名缺席一名抗辩败诉即使非共同负责，债额及先期费与抗辩后费分令 | 仅单次回收的分项计算，费用已裁定
theorem defaultCosts (debt earlier later : Nat) :
    let common := debt+earlier
    let separate := later
    common+separate=debt+(earlier+later) ∧ (common+separate>common ↔ later>0) := by
  dsimp only
  omega

--@ 42947 42964 | 按法院命令回填早日期时，等日息假设下判前末段和判后区间相对变化总长不变 | 同一基数仅作比较，不解决复利、独立利率或实际入账日争议
theorem entryInterest (award earlier actual paid : Nat) :
    award≤earlier ∧ earlier≤actual ∧ actual≤paid → (earlier-award+(paid-earlier)=actual-award+(paid-actual) ∧ (paid-earlier>paid-actual ↔ earlier<actual)) := by
  omega


--@ 42966 42975 40345 | 普通住宅豁免双重严格超额，申报上调仅当两估值较小者落在五十万以上至一百万才关闭剩余执行触发 | 固定独有、无按揭、可执行债类，自动额不变；复用同对估值判断，第二值是假定可得
theorem appraisalThreshold (officer appraiser : Nat) (declared : Bool) :
    let old := if declared = true then 500000 else 125000
    let newCap := if declared = true then 1000000 else 125000
    let before := officer>old ∧ appraiser>old
    let after := officer>newCap ∧ appraiser>newCap
    (after → before) ∧ ((before ∧ ¬after) ↔ declared = true ∧ min officer appraiser>500000 ∧ min officer appraiser≤1000000) := by
  dsimp only
  cases declared <;> simp <;> omega

--@ 42975 40345 | 申报额上调可只改变须否任估价人而不改变是否有余地触发 | 双估值潜在固定，旧制会任而新制不任，假定旧估价不超过五十万，不推交易结果
theorem processOnlyChange (officer appraisal : Nat) :
    let appointmentDiff := officer>500000 ∧ officer≤1000000
    let oldLevy := officer>500000 ∧ appraisal>500000
    let newLevy := officer>1000000 ∧ appraisal>1000000
    (appointmentDiff ∧ (oldLevy ↔ newLevy) ↔ 500000<officer ∧ officer≤1000000 ∧ appraisal≤500000) := by
  dsimp only
  omega

--@ 42967 43018 43019 | 次第两地可沿用三人，债务人怠于选任由执行员代选，一人已宣誓参与但拒签仍可由二人签署 | 同组或完全不同组，均查看核价，排代理问题，第二地均签
theorem appraisalTeam (reuse neglect officerAppoints refused : Bool) :
    let people := if reuse = true then 3 else 6
    let signatures := if refused = true then 2 else 3
    let correct := neglect = false ∨ officerAppoints = true
    (people=3 ∧ signatures=2 ∧ correct ↔ reuse = true ∧ refused = true ∧ (neglect = false ∨ officerAppoints = true)) ∧ (neglect = true → correct → officerAppoints = true) := by
  dsimp only
  grind

--@ 42968 42981 | 土地充分描述可由报告本身或估价证书经纳入，宣誓记载也有凭证替代 | 两替代独立，其余返报项目完整
theorem writtenReturn (directDescription appraiserText adopts oathStated oathCertificate : Bool) :
    let ok := (directDescription = true ∨ (appraiserText = true ∧ adopts = true)) ∧ (oathStated = true ∨ oathCertificate = true)
    (directDescription = false → oathStated = false → (ok ↔ appraiserText = true ∧ adopts = true ∧ oathCertificate = true)) ∧ (directDescription = true → oathStated = true → ok) := by
  dsimp only
  grind

--@ 42969 42970 | 债务人共有份额或独有但不可分地超值时，均只划足额未分割份额 | 估价线性且可精确等值，债权正数，原先共有取债务人份额价值
theorem undividedLevy (value due : Nat) (coowned indivisible : Bool) :
    let take := (coowned = true ∨ indivisible = true) ∧ due<value
    let left := value-due
    (take ↔ (coowned = true ∨ indivisible = true) ∧ left>0) ∧ (take → left+due=value) := by
  dsimp only
  grind

--@ 42971 42972 42996 | 选择租益执行时先计息后冲租益，仍欠且终身权存续可赎、提前终止可另诉 | 已有估价及计息结算，不超收，未到原分配期末
theorem lifeRent (debt interest rents : Nat) (expired : Bool) :
    let balance := debt+interest-rents
    let redeem := expired = false ∧ balance>0
    let newSuit := expired = true ∧ balance>0
    ((redeem ∨ newSuit) ↔ rents<debt+interest) ∧ ¬(redeem ∧ newSuit) := by
  dsimp only
  grind

--@ 42973 42974 | 整体复归权扣通知前已付，部分复归权取估价人所定，额同仅在分额加先付等于整租 | 分案同一租期，部分案无先付
theorem reversionRent (accrued paid portion : Nat) :
    paid≤accrued → ((accrued-paid=portion ↔ portion+paid=accrued) ∧ (accrued-paid<portion ↔ accrued<paid+portion)) := by
  omega

--@ 42976 42978 42977 | 余留权益仅转赋，第三人实际占有时短暂交付仍不得逐出，限嗣权转换不当然实交 | 限有权执行，两分支分开，限嗣例只观察权利种类
theorem possessionForm (futureInterest otherSeised tail : Bool) :
    let assignOnly := futureInterest = true
    let momentary := futureInterest = false ∧ otherSeised = true
    let noOuster := assignOnly ∨ momentary
    (noOuster ↔ futureInterest = true ∨ otherSeised = true) ∧ (tail = true → otherSeised = true → noOuster) ∧ ¬(assignOnly ∧ momentary) := by
  dsimp only
  grind

--@ 42979 42980 42982 | 迟录仍对其后交易生效，不溯及在先无通知有偿善意买方；区院记录初证不排该规则 | 已合法返报，登记和购买分属不同整月，固定地区法院
theorem lateRegistry (recordMonth purchaseMonth : Nat) (noNotice goodFaith : Bool) :
    let adverse := recordMonth>3 ∧ purchaseMonth<recordMonth ∧ noNotice = true ∧ goodFaith = true
    let later := recordMonth<purchaseMonth
    ¬(adverse ∧ later) ∧ (noNotice = true → goodFaith = true → purchaseMonth<recordMonth → (adverse ↔ recordMonth≥4)) := by
  dsimp only
  grind

--@ 42983 43012 43013 | 未录本身不准放弃，返录前致命错误另可放弃，返后重发扣后判已含部分 | 假定原地不得保有、债务人已传唤无充分反因，法院酌定，不加利息费用
theorem repeatLevy (unpaid covered : Nat) (returned fatal : Bool) :
    let waive := returned = false ∧ fatal = true
    let renew := returned = true ∧ fatal = true ∧ covered<unpaid
    ¬(waive ∧ renew) ∧ (renew → unpaid-covered+covered=unpaid) ∧ (fatal = false → ¬waive) := by
  dsimp only
  grind

--@ 42984 42985 43005 | 州为债权人必走出售支路，最高竞价先扣执行费用后清偿再回余款 | 无其他顺位，均假定已公开开标，私人另需选择，金额足够
theorem auctionBalance (bid debt charges : Nat) (stateCreditor electSale : Bool) :
    let sale := stateCreditor = true ∨ electSale = true
    let residual := bid-(debt+charges)
    (sale ∧ residual>0 ↔ (stateCreditor = true ∨ electSale = true) ∧ debt+charges<bid) ∧ (bid≥debt+charges → residual+debt+charges=bid) := by
  dsimp only
  grind

--@ 42988 43004 43006 | 两县同一执行任一县员可办，辖区外居住且未在辖区找到才有附加邮寄门槛 | 仅查附加送达，不免其他个人或住址送达
theorem multiCountyNotice (countyA countyB resides found posted : Bool) :
    let officer := countyA = true ∨ countyB = true
    let mail := resides = false ∧ found = false
    let necessaryPass := officer ∧ (mail → posted = true)
    (officer ∧ ¬necessaryPass ↔ (countyA = true ∨ countyB = true) ∧ resides = false ∧ found = false ∧ posted = false) ∧ (found = true → officer → necessaryPass) := by
  dsimp only
  grind

--@ 42989 42948 42985 | 法院禁令延期后可命再行，契据对其他人的三月记录期从实售起算 | 已解禁、获准、返报正确；初定与实售、登记均为整月
theorem adjournSale (scheduled actual recorded : Nat) :
    scheduled≤actual ∧ actual≤recorded → ((recorded≤actual+3 ∧ ¬recorded≤scheduled+3 ↔ scheduled+3<recorded ∧ recorded≤actual+3) ∧ (recorded≤scheduled+3 → recorded≤actual+3)) := by
  omega

--@ 42990 42991 43003 | 因先扣暂停后扣，三日内登记追至扣时，逾期转登记时；在先解除后仍保余地三十日 | 已有有效记录，普通§43与特例比较，分计登记滞后及先扣解除后日差
theorem suspendedPriority (lag elapsed seizureDay : Nat) :
    let effective := if lag≤3 then seizureDay else seizureDay+lag
    (effective=seizureDay ↔ lag≤3) ∧ (effective>seizureDay ∧ elapsed≤30 ↔ lag≥4 ∧ elapsed<31) := by
  dsimp only
  grind

--@ 42992 43008 43021 | 估价漏扣按揭的另诉限未扣部分，赎款另加准予计入的实际支付再扣租益 | 仅划抵，已付总额等于已扣及遗漏之和，基础含税息修缮，未重复加入
theorem setoffLienBalance (base paid allowed rent : Nat) :
    let omitted := paid-allowed
    let redemption := base+omitted-rent
    allowed≤paid ∧ rent≤base → ((redemption=base-rent ↔ paid=allowed) ∧ redemption+allowed+rent=base+paid) := by
  dsimp only
  omega

--@ 42993 42997 43001 | 三名治安法官中二签可定赎额，如数提付七日未释放时判前入款与费用可能性分开 | 已三人听审，未预交释放文书，未失期，无不实账目，整日过七日
theorem tenderAfterCertificate (signers elapsed amount deposit : Nat) :
    let sufficient := signers≥2 ∧ signers≤3
    let costsGate := sufficient ∧ elapsed>7
    let merits := costsGate ∧ deposit=amount
    (costsGate ∧ ¬merits ↔ 2≤signers ∧ signers≤3 ∧ elapsed≥8 ∧ deposit≠amount) ∧ (merits → signers>1) := by
  dsimp only
  omega

--@ 42994 42992 | 抵押与执行取得的权利须分别赎回，只赎一项在另一期限届满仍有独立阻却 | 固定已代偿，划抵后一年及原抵押期均届满，无另行延期
theorem doubleRedemption (mortgage executionRight : Bool) :
    let mortgageBar := mortgage = false
    let executionBar := executionRight = false
    ((mortgageBar ∨ executionBar) ∧ (mortgage = true ∨ executionRight = true) ↔ (mortgage = true ∧ executionRight = false) ∨ (executionRight = true ∧ mortgage = false)) ∧ (¬mortgageBar ∧ ¬executionBar ↔ mortgage = true ∧ executionRight = true) := by
  dsimp only
  grind

--@ 42995 43009 43002 | 税售赎权和二次执行赎权均借按揭赎权程序，遗产代表赎回只卸负担不为本人得地 | 仅两类执行已售赎权，继承权益另定，不计算原税救济
theorem proxyRedemption (taxSale secondExecution representative paid : Bool) :
    let route := taxSale = true ∨ secondExecution = true
    let dischargeOnly := route ∧ representative = true ∧ paid = true
    let personal := route ∧ representative = false ∧ paid = true
    ((dischargeOnly ∨ personal) ↔ route ∧ paid = true) ∧ ¬(dischargeOnly ∧ personal) := by
  dsimp only
  grind

--@ 42998 43000 | 前无提付仍可在年内起赎诉，但须诉状承诺并遵令入金 | 限普通路径、适格法院，无已定数额争议，完整月无争议
theorem noTender (months : Nat) (tender offer deposited : Bool) :
    let file := months≤12 ∧ offer = true
    let recover := file ∧ deposited = true
    (recover ∧ tender = false ↔ months≤12 ∧ tender = false ∧ offer = true ∧ deposited = true) ∧ (file ∧ ¬recover ↔ months≤12 ∧ offer = true ∧ deposited = false) := by
  dsimp only
  grind

--@ 42999 43011 43010 | Nantucket判决地与附地仅一属岛县时四十扩为七十，之后六年未完须续记 | 已诉中附着，日差由簿记时刻确定，六年已过，未完成
theorem islandDeposit (day : Nat) (landIsland awardIsland broughtForward : Bool) :
    let island := (landIsland = true ∧ awardIsland = false) ∨ (landIsland = false ∧ awardIsland = true)
    let deposit := day≤40 ∨ (island ∧ day≤70)
    let survives := deposit ∧ broughtForward = true
    (survives ∧ day>40 ↔ island ∧ 40<day ∧ day≤70 ∧ broughtForward = true) ∧ (deposit → day≤70) := by
  dsimp only
  grind

--@ 43007 42992 | 虚假名义权人占有时须记录后一年内诉，胜诉后三个月特别赎权还须付诉费 | 划抵或拍卖分别取返报或契据的相关登记，已胜诉且普通赎额备齐
theorem fraudTitleLimits (actionMonths redeemMonths : Nat) (costs : Bool) :
    let preserved := actionMonths≤12
    let special := preserved ∧ redeemMonths≤3 ∧ costs = true
    (preserved ∧ ¬special ↔ actionMonths≤12 ∧ (redeemMonths>3 ∨ costs = false)) ∧ (special → actionMonths+redeemMonths≤15) := by
  dsimp only
  grind

--@ 43013 43014 | 部分不能持有按两次估价差额重发，全不能持有按未纳后判额，差额相同有精确条件 | 已具申请听审、正当原因，不计利息费用，比较反事实基数相同
theorem partialRecourse (original retained subsequent : Nat) :
    retained≤original ∧ subsequent≤original → ((original-retained=original-subsequent ↔ retained=subsequent) ∧ (original-retained<original-subsequent ↔ subsequent<retained)) := by
  omega

--@ 43015 43016 | 遗产未出售地可计扣押费用，管理人未出庭另计诉费；赎后其他死者债务不得再取 | 固定合法债务判决，无获准且记录的先售，后债独立
theorem estateLandCharge (debt fees costs : Nat) (appeared redeemed : Bool) :
    let amount := debt+fees+(if appeared = true then 0 else costs)
    let blocked := redeemed = true
    (amount>debt+fees ∧ blocked ↔ appeared = false ∧ costs>0 ∧ redeemed = true) ∧ debt+fees≤amount := by
  dsimp only
  grind

--@ 43020 42968 | 充分描述须辨识土地，不明示较小权益则采用完全产权估价基准 | 已取同地，非量化真实产权，仅描述和估价选择
theorem estateDescription (full lesser : Nat) (identifies stated : Bool) :
    let appraisal := if stated = true then lesser else full
    (identifies = true ∧ appraisal≠full ↔ identifies = true ∧ stated = true ∧ lesser≠full) ∧ (stated = false → appraisal=full) := by
  dsimp only
  grind


--@ 43022 43033 43044 43055 43061 | 本人二十年内占有主张须有起诉时进入权，州为被告仍可诉，抗辩更优权可败诉 | 固定申明适格自由保有类型及侵夺，已证明该产权，无其他限制；期限只测诉状文字
theorem freeholdClaim (years : Nat) (entry better stateDefendant : Bool) :
    let pleading := years≤20
    let wins := pleading ∧ entry = true ∧ better = false
    (stateDefendant = true → pleading → (wins ↔ entry = true ∧ better = false)) ∧ (pleading ∧ ¬wins ↔ years≤20 ∧ (entry = false ∨ better = true)) := by
  dsimp only
  grind

--@ 43062 43063 43023 43065 | 现占者主张自由保有与低等权益却逐出或扣留的两路径，否认权利答辩不替代举证 | 已在占有，低等权益案原告选择，答辩仅形式许可且程序无其他修订
theorem disseisor (freehold ousted withheld election disclaimer : Bool) :
    let litigate := freehold = true ∨ (freehold = false ∧ (ousted = true ∨ withheld = true) ∧ election = true)
    (freehold = false → (litigate ∧ disclaimer = true ↔ (ousted = true ∨ withheld = true) ∧ election = true ∧ disclaimer = true)) ∧ (election = false → (litigate ↔ freehold = true)) := by
  dsimp only
  grind

--@ 43064 43059 | 按份人单诉份额不含另一份，另诉收益保留不及复占被告 | 两人份额价值相加，另诉对象另审，不推必有请求权
theorem shareClaim (own other : Nat) (join sameDefendant : Bool) :
    let claim := if join = true then own+other else own
    let separate := sameDefendant = false
    (claim>own ∧ separate ↔ join = true ∧ other>0 ∧ sameDefendant = false) ∧ (claim=own ↔ join = false ∨ other=0) := by
  dsimp only
  grind

--@ 43025 43026 43027 43060 | 净租值扣已付法定税费、必要常费及自改良使用价值，毁损另计，按揭双方取地诉排除本章该计算 | 限一年、产权已生且胜诉，不重复扣除，数据非负且足额
theorem clearRent (gross taxes ordinary useValue damage : Nat) (mortgageCase : Bool) :
    let clear := gross-(taxes+ordinary+useValue)
    let recovery := clear+damage
    taxes+ordinary+useValue≤gross → ((mortgageCase = false ∧ recovery>gross ↔ mortgageCase = false ∧ damage>taxes+ordinary+useValue) ∧ recovery+taxes+ordinary+useValue=gross+damage) := by
  dsimp only
  grind

--@ 43029 43030 43031 43034 | 败诉占有人六年持有或有理由信权有效即可走反请求，金额上限取实际开支及审时增值较低者 | 固定合格建筑改良，连续占有计算含前手，非抵押之诉，非自动获满额
theorem improvementCeiling (years spent gain sought : Nat) (reason : Bool) :
    let allowed := (years≥6 ∨ reason = true) ∧ sought≤min spent gain
    (years<6 → (allowed ↔ reason = true ∧ sought≤spent ∧ sought≤gain)) ∧ (sought>gain → ¬allowed) := by
  dsimp only
  grind

--@ 43028 43041 43042 | 六年前租益只抵改良差额，再扣其他损害后原告须预付的余额等价于一次饱和扣减 | 金钱裁判均已定，无§29提前令，终局至付款的租益不计
theorem olderRentSetoff (improvements recent historic damage : Nat) :
    let oldAllowed := min historic (improvements-recent)
    let pay := improvements-(recent+oldAllowed+damage)
    pay=improvements-(recent+historic+damage) ∧ (oldAllowed>0 ↔ recent<improvements ∧ historic>0) ∧ (recent≤improvements → recent+oldAllowed≤improvements) := by
  dsimp only
  omega

--@ 43035 43036 43037 43038 43039 | 陪审估值延期后须在产权认定记录前动议，及时则三十日内移交，失期视放弃后可合意委估 | 已依法延期且原告产权胜，区别动议期限与恢复命令后文书期限，后者不直接推弃权
theorem valueTrial (motionDay recordingDay sent : Nat) (consent : Bool) :
    let resume := motionDay<recordingDay
    let waiver := ¬resume
    let assessors := waiver ∧ consent = true
    let timely := resume ∧ sent≤30
    (resume ∧ ¬timely ↔ motionDay<recordingDay ∧ sent>30) ∧ (assessors ↔ recordingDay≤motionDay ∧ consent = true) ∧ ¬(assessors ∧ timely) := by
  dsimp only
  grind

--@ 43040 43043 43045 | 获占有判决而改良反请求未决，提前执行须按令担保或缴款，缴款余额返还 | 固定金钱替代获准，法定反请求终局额不超存款，排重复清偿
theorem earlyWrit (ordered cash award : Nat) (security : Bool) :
    let early := security = true ∨ cash≥ordered
    let residue := cash-award
    (early ∧ security = false ↔ security = false ∧ ordered≤cash) ∧ (award≤cash → residue+award=cash) ∧ (residue>0 ↔ award<cash) := by
  dsimp only
  grind

--@ 43046 43047 43048 43049 | 原告选按未改良价值放弃，三等份按一年两年三年验，任一期失约另限三月取令 | 选择适时入录，每期已足额含余本利息，年月单位，取首违约日起算
theorem relinquishment (unit first second third sinceDefault : Nat) :
    let pass := first≤12 ∧ second≤24 ∧ third≤36
    let window := ¬pass ∧ sinceDefault≤3
    (window ↔ (first>12 ∨ second>24 ∨ third>36) ∧ sinceDefault≤3) ∧ (3*unit-unit-unit=unit) := by
  dsimp only
  omega

--@ 43050 43051 43052 | 双方之一死亡仍用原名发令，权利人可代付；放弃后更强产权逐出请求返款须先通知 | 分别观察死亡后占有令与另案被逐出返款，不混用既判，法定利息已算
theorem successionWrit (price interest : Nat) (deadA deadB informed : Bool) :
    let substitute := deadA = true ∨ deadB = true
    let namesChange := false
    let refund := if informed = true then price+interest else 0
    (substitute → namesChange=false) ∧ (refund>price ↔ informed = true ∧ interest>0) := by
  dsimp only
  grind

--@ 43053 43054 43056 43057 | 终身权终止时按当时改良价值获偿，不合意可诉，后权人不得取租益超额且不套三年 | 先人已清偿改良判款，租益限终止后，其他时效外给
theorem lifeRemainder (thenValue rent years : Nat) (agreed generalTimely : Bool) :
    let excess := rent-thenValue
    let suit := agreed = false ∧ generalTimely = true
    let wrong := suit ∧ years≤3
    (suit ∧ ¬wrong ↔ agreed = false ∧ generalTimely = true ∧ years>3) ∧ (excess>0 ↔ rent>thenValue) := by
  dsimp only
  grind

--@ 43058 42979 | 占有执行令三月内且必须先于返还，普通土地扣划三月从完成起 | 仅比登记时间，假设同日服务及完成，两程序分别适用，整月无边界争议
theorem recordingContrast (recordMonth returned serviceFee recordFee : Nat) :
    let possession := recordMonth≤3 ∧ recordMonth<returned
    let land := recordMonth≤3
    (land ∧ ¬possession ↔ recordMonth≤3 ∧ returned≤recordMonth) ∧ (serviceFee+recordFee>serviceFee ↔ recordFee>0) := by
  dsimp only
  omega


--@ 43967 | 清单A总值恰一万美元时两档文字同时触发，一年普通初报的两个指定基础费用不可能相等 | 金额以分输入，固定年整、非修正及非独立核准申请，不判断优先顺序
theorem feeOverlap (cents charge : Nat) :
    let low := 100000<cents ∧ cents≤1000000
    let high := 1000000≤cents ∧ cents≤10000000
    ((low ∧ high) ↔ cents=1000000) ∧ (low → high → ¬(charge=75 ∧ charge=100)) := by
  dsimp only
  omega

--@ 43967 | 两种优先审核器在十万美元内仅于一万美元相差二十五，改成双开则只在该点空缺 | 计整美元输入，整一年，含一千以内免费，优先策略均为反事实
theorem feePriority (gross : Nat) :
    let lowFirst := if gross≤1000 then 0 else if gross≤10000 then 75 else 100
    let highFirst := if gross≥10000 then 100 else if gross>1000 then 75 else 0
    let openBoth := gross≤1000 ∨ (1000<gross ∧ gross<10000) ∨ (10000<gross ∧ gross≤100000)
    gross≤100000 → ((lowFirst≠highFirst ↔ gross=10000) ∧ (¬openBoth ↔ gross=10000) ∧ (gross=10000 → lowFirst+25=highFirst)) := by
  dsimp only
  grind

--@ 43967 | 一万美元以上各相邻金额段恰中一档，最高两档跨千万增一千 | 固定一年，普通计费，不含豁免和附加费
theorem largeSchedule (gross : Nat) :
    let count := (if 10000<gross ∧ gross≤100000 then 1 else 0)+(if 100000<gross ∧ gross≤500000 then 1 else 0)+(if 500000<gross ∧ gross≤1000000 then 1 else 0)+(if 1000000<gross ∧ gross≤2000000 then 1 else 0)+(if 2000000<gross ∧ gross≤5000000 then 1 else 0)+(if 5000000<gross ∧ gross≤7500000 then 1 else 0)+(if 7500000<gross ∧ gross≤10000000 then 1 else 0)+(if 10000000<gross then 1 else 0)
    gross>10000 → count=1 ∧ 2500+1000=3500 := by
  dsimp only
  grind (splits := 24)

--@ 43930 43970 43971 | 特别费率优于同类回填，一人一次证言分别按治安法官及专员计，差额随页数线性增长 | 美分，前者有通知，后者含监誓及认证封发，独立列项
theorem depositionCosts (pages : Nat) :
    let justice := 50+12*pages+20
    let commissioner := 50*pages+100+100
    commissioner=justice+130+38*pages ∧ justice<commissioner := by
  dsimp only
  omega

--@ 43931 43940 44007 | 民事自备车单程逾二英里且实际需、按证计最多三十，邮返限定另有必要超程例外 | 美分，已逐项注明，纯实际必要送达里程，排返送文书段，已要求邮寄
theorem necessaryMileage (oneWay miles : Nat) (certified : Bool) :
    let allowed := if oneWay>2 ∧ certified = true then 15*min miles 30 else 0
    (allowed>300 ↔ oneWay>2 ∧ certified = true ∧ miles>20) ∧ allowed≤450 := by
  dsimp only
  cases certified <;> simp <;> split <;> omega

--@ 43932 43936 43937 | 土地法院每地张贴一元、超过一页的另件按页五十分，两项相等在页数双倍 | 排§8特价，法定另交一副本，分计美分
theorem parcelPosting (parcels pages : Nat) :
    pages>1 → ((100*parcels=50*pages ↔ 2*parcels=pages) ∧ (100*parcels+50*pages>150*parcels ↔ pages>parcels)) := by
  omega

--@ 43933 43934 | 县会议日费五元及每周一次往返与州国会选举文书每份五角分开 | 同一周，县已指令，州费不加县旅费，按美分
theorem officerPay (days miles precepts : Nat) :
    let county := 500*days+5*miles
    let state := 50*precepts
    (county>state ↔ 100*days+miles>10*precepts) ∧ (county=state ↔ miles+100*days=10*precepts) := by
  dsimp only
  omega

--@ 43935 43941 44005 | 补充程序入案、普通传票、收押及留副本合计 | 固定一被告一份非特殊送达，收押和副本各一次，其余证人及服务费外给
theorem supplementaryCosts (witnesses other : Nat) :
    let amount := 30+20+1+1+witnesses+other
    amount=52+witnesses+other ∧ (amount>52 ↔ witnesses>0 ∨ other>0) := by
  dsimp only
  omega

--@ 43938 43939 43942 | 迁出执行要求及交付两元，必要费用另计，拒依请求书面分项时按已付三倍 | 没有法院另增，找人实支已列且与搬迁无重叠，假定全付
theorem feeAccount (move searchCost : Nat) (refuses requested : Bool) :
    let paid := 1+1+move+searchCost
    let loss := if refuses = true ∧ requested = true then 3*paid else 0
    (loss>0 ↔ refuses = true ∧ requested = true) ∧ loss≤6+3*move+3*searchCost := by
  dsimp only
  grind

--@ 43945 43946 44004 | 另一具保审核五元起每次延期二元预付，夜间保释至多八十仅法院负担不能让被捕者预付 | 分案比较限明列费用，非同一笔，排律师等其他服务
theorem bailAccounting (adjournments nightFee : Nat) :
    let magistrate := 5+2*adjournments
    nightFee≤80 → ((magistrate>80 ↔ adjournments≥38) ∧ (nightFee=80 → magistrate≠nightFee)) := by
  dsimp only
  omega

--@ 43941 43980 43966 43998 | 普通民事三档受理额各差六十，进一步审查申请与高院受理差三十，异常长卷另加 | 假定已由法院命高院胜方另付，单算成文基础金额，实际附费豁免另核
theorem entryCourt (extra : Nat) :
    (240=180+60) ∧ (300=240+60) ∧ ((240+extra>270) ↔ extra>30) ∧ ((240+extra=300) ↔ extra=60) := by
  omega


--@ 43943 43977 43978 | Chelsea短程每英里三十分与一般二十分，同送多人不逐人乘，须有宣誓明细 | 自有车辆必需，往返均载人，总程不足十英里，无特殊实费，分计
theorem criminalMileage (miles passengers : Nat) (sworn : Bool) :
    let shortTrip := miles<10 ∧ sworn = true
    let over := passengers*(30*miles)>30*miles
    shortTrip → ((30*miles>20*miles ↔ miles>0) ∧ (passengers=2 → (over ↔ miles>0))) := by
  dsimp only
  intro _
  constructor
  · omega
  · intro h
    rw [h]
    omega

--@ 43944 43949 43951 43957 | 少年程序异地执行员证人必要增加费以上限封顶，押送费另计；同一被告多票出席只按一票 | 在适用转引条段内，另行比较一日普通证人费与出席费，排特别薪俸例，分计
theorem juvenileWitness (miles increased transport : Nat) :
    let witness := 600+10*miles
    let reimbursement := min witness increased+transport
    (reimbursement=increased+transport ↔ increased≤witness) ∧ 100<witness := by
  dsimp only
  omega

--@ 43947 43951 | 旧档文字一等谋杀陪审员受限每日多六元，但州费羁束日不计里程 | 仅算旧列式，不推现代实际陪审待遇，六元恰等普通一日证人基本费，分计
theorem legacyJuror (miles : Nat) :
    let free := 1600+8*miles
    let restrained := 2200
    (restrained>free ↔ miles<75) ∧ restrained=1600+600 := by
  dsimp only
  omega

--@ 43953 43954 43956 | 非开庭特别法官每件二元、不能具保证人被留置每日最低一元五角、译员奉令未用一元 | 一次件数、分案相同日数，美分，排其他特别给付规则
theorem courtAllowances (items days : Nat) :
    let officer := 200*items
    let detained := 150*days
    let interpreter := 100*days
    (officer≥detained+interpreter ↔ 4*items≥5*days) ∧ (detained>interpreter ↔ days>0) := by
  dsimp only
  omega

--@ 43955 43971 43981 43984 | 依法提供的印刷件不得超过实付，预收估价与最终上限分开；私人服务有特规不启兜底 | 固定书记付款，统一表适用及特别费率均作为另案既有规则
theorem printLimit (estimate actualPaid : Nat) (privatePerson uniform otherRule : Bool) :
    let fallback := privatePerson = true ∧ uniform = false ∧ otherRule = false
    let excess := estimate-actualPaid
    (excess>0 ∧ fallback ↔ actualPaid<estimate ∧ privatePerson = true ∧ uniform = false ∧ otherRule = false) ∧ (uniform = true → ¬fallback) := by
  dsimp only
  grind

--@ 43958 43975 | 本地未另定且无特别规定的未列文书按页一元，超过二人追加每人二十五分，价目另须公示 | 正页数，按美分，公示未履不在此推无收费权
theorem indexParties (pages parties : Nat) (posted : Bool) :
    let amount := 100*pages+25*(parties-2)
    (amount>100*pages ∧ posted = false ↔ parties≥3 ∧ posted = false) ∧ (parties≤2 → amount=100*pages) := by
  dsimp only
  grind

--@ 43960 | 外镇主婚一百五十元遇市政雇员在开放市楼主持限百元，另项婚前咨询须提前两日书面披露 | 限合法主婚，排旅行和禁止加价服务，仅问基础上限和另项时序
theorem marriageLimit (base noticeHours : Nat) (employee building openHours : Bool) :
    let special := employee = true ∧ building = true ∧ openHours = true
    let cap := if special then 100 else 150
    (base≤150 ∧ base>cap ↔ special ∧ base>100 ∧ base≤150) ∧ (noticeHours≥48 ↔ noticeHours>47) := by
  dsimp only
  grind

--@ 43961 43962 43972 43973 43976 | 国务秘书检索实费可减、公共卫生证书年费可免、退伍身份索赔合格副本强制免，运输文件年费不套通用费 | 四种独立请求，正数费率外给，无联邦冲突，退伍用途及身份齐备
theorem copyExceptions (research health carrier : Nat) (waiveSearch waiveHealth veteran : Bool) :
    let a1 := if waiveSearch = true then 0 else research
    let a2 := if waiveHealth = true ∨ veteran = true then 0 else health
    let total := a1+a2+carrier
    research>0 ∧ health>0 → ((total=carrier ↔ waiveSearch = true ∧ (waiveHealth = true ∨ veteran = true)) ∧ (veteran = true → a2=0)) := by
  dsimp only
  grind

--@ 43963 43964 | 多重引用普通文书按项另收五十，原始图七十与后续图三十加每地五之相等点 | 分案，普通原件基础五十，不含其他附费及地类特殊费
theorem registryDocuments (references lots : Nat) :
    let document := 50+50*references
    let plan := 30+5*lots
    references≥2 → (document>70 ∧ (plan=70 ↔ lots=8) ∧ (plan=document ↔ lots=4+10*references)) := by
  dsimp only
  omega

--@ 43965 43968 | 子女扶养代收地区及家事两部门均转联邦规则，同一外给金额下结果只随服务组合变化 | 分案分别属273及208，联邦金额和方式已核作参数，正额，不按普通立案费
theorem collectionOrders (rate : Nat) (district probate : Bool) :
    let one := if district = true then rate else 0
    let two := if probate = true then rate else 0
    rate>0 → ((one=two ↔ district=probate) ∧ (one+two=2*rate ↔ district = true ∧ probate = true)) := by
  dsimp only
  grind

--@ 43969 | 五百元上下抗议费两档含记录与必要通知，两次通知达到上限 | 此处仅抗议程序非单纯注记，金额整美元，费按美分
theorem notaryProtest (face notices : Nat) :
    let base := if face≥500 then 100 else 50
    let cap := if face≥500 then 200 else 150
    (min (base+50+25*notices) cap=cap ↔ notices≥2) ∧ cap=base+100 := by
  dsimp only
  grind


--@ 43948 43985 43986 | 死因调查送达按刑案州付，但带薪类别另受限制，必要实费不当然失去 | 仅适用非特别报酬，实费已核且可付，排证人特别费
theorem inquestService (fee costs : Nat) (salaried : Bool) :
    let amount := costs+(if salaried = true then 0 else fee)
    (amount=costs ↔ salaried = true ∨ fee=0) ∧ (amount<fee+costs ↔ salaried = true ∧ fee>0) := by
  dsimp only
  grind

--@ 43979 43978 | 共同定罪同地收押发令与服务均只一笔，同时押送只给一次里程和服务加实费 | 固定两人同车同员及同类合法文书，不把同次服务重复加总
theorem oneMittimus (issuance travel service actual : Nat) :
    let allowed := issuance+travel+service+actual
    let mistaken := 2*issuance+2*travel+2*service+actual
    (mistaken>allowed ↔ issuance>0 ∨ travel>0 ∨ service>0) ∧ mistaken-allowed=issuance+travel+service := by
  dsimp only
  omega

--@ 43988 43989 43990 43991 | 合格休息日出庭警员三元证人费可替代为至少三小时，市有车排普通里程；制服州警另按州率 | 分案，均一日州方刑案异地作证，无州车，州警里程率外给，补休与补薪不叠
theorem policeAttendance (miles hours stateRate : Nat) (municipalVehicle lieu : Bool) :
    let ordinary := if municipalVehicle = true then 0 else 8*miles
    let fee := if lieu = true then 0 else 300
    let timeCredit := if lieu = true then max 3 hours else 0
    (timeCredit≥3 ↔ fee=0) ∧ (municipalVehicle = true → ordinary=0) ∧ (stateRate=8 → municipalVehicle = false → ordinary=stateRate*miles) := by
  dsimp only
  cases municipalVehicle <;> cases lieu <;> simp <;> grind

--@ 43993 43994 43995 43996 | 铁路警察与一般州薪官员分别排证人费，本组费用规则只对州官设每日一元五角限额，违法另查百元上限 | 固定为州方出庭、异地、宣誓及必要性已具，费用同值，分计；罚额美元
theorem witnessExpenses (days expense fine : Nat) :
    let stateCap := min expense (150*days)
    let rail := expense
    (stateCap<rail ∧ fine≤100 ↔ expense>150*days ∧ fine≤100) ∧ (stateCap≤rail) := by
  dsimp only
  omega

--@ 43997 43999 44003 | 同院两刑案不能各给全额，普通至少一份；诱使犯罪作证及无端控诉分别给拒付裁量 | 固定非诱使的普通人分摊，不与拒付例外同人，另两案各自满足主观标准
theorem refuseFees (unitFee paid : Nat) (induced unfounded : Bool) :
    let ordinary := unitFee≤paid ∧ paid<2*unitFee
    let eitherRefusal := induced = true ∨ unfounded = true
    unitFee>0 → ((paid=unitFee → ordinary) ∧ (paid=2*unitFee → ¬ordinary) ∧ (eitherRefusal ∧ induced = false ↔ induced = false ∧ unfounded = true)) := by
  dsimp only
  grind

--@ 44000 44001 44002 | 代收证明者购入请求权禁令与诈报二年内每项三十美元、怠于传卷妨事经准扣费各自判断 | 不混同责任人，诈报已计入公诉支出，仅公诉罚没，完整月
theorem certificateAbuse (elapsed offences : Nat) (purchase fraud delay approved : Bool) :
    let publicAmount := if fraud = true ∧ elapsed≤24 then 30*offences else 0
    let withhold := delay = true ∧ approved = true
    (purchase = true ∧ publicAmount>0 ∧ ¬withhold ↔ purchase = true ∧ fraud = true ∧ elapsed≤24 ∧ offences>0 ∧ (delay = false ∨ approved = false)) := by
  dsimp only
  grind

--@ 44005 44006 | 普通送达与必须亲递各计，联合年报须共享且人人具签并于四月十五日内 | 恰两员，仅普通原传票与另一亲递案，排附加，日期合法，按月日
theorem civilAccount (ordinary personal date : Nat) (shared oneSigned otherSigned : Bool) :
    let amount := 20*ordinary+30*personal
    let joint := shared = true ∧ oneSigned = true ∧ otherSigned = true ∧ date≤415
    (amount>20*(ordinary+personal) ∧ joint ↔ personal>0 ∧ shared = true ∧ oneSigned = true ∧ otherSigned = true ∧ date<416) ∧ (joint → otherSigned = true) := by
  dsimp only
  grind


--@ 41773 41763 | 分段维持及撤销售涉早期账目，汇为连续账时可只把撤销额计入最后余额 | 固定两个少列收入异议，撤销即全额调整，法院选择汇计且不发回
theorem partialAdjustment (earlier later last : Nat) (reverseFirst reverseSecond : Bool) :
    let increase := (if reverseFirst = true then earlier else 0)+(if reverseSecond = true then later else 0)
    let corrected := last+increase
    (corrected=last+earlier+later ↔ (reverseFirst = true ∨ earlier=0) ∧ (reverseSecond = true ∨ later=0)) ∧ (corrected=last ↔ (reverseFirst = false ∨ earlier=0) ∧ (reverseSecond = false ∨ later=0)) := by
  dsimp only
  grind

--@ 41787 41805 | 受托清偿书原件被请求入册，送存者当场付费；案卷已有记录还需索引引用 | 固定原件已适格受理并记录、依同类费率，案名编号及简记齐全
theorem docketRelease (deedRate tendered : Nat) (dateEntered placeReference : Bool) :
    let feeOk := deedRate=tendered
    let docketOk := dateEntered = true ∧ placeReference = true
    (feeOk ∧ ¬docketOk ↔ tendered=deedRate ∧ (dateEntered = false ∨ placeReference = false)) ∧ (docketOk ∧ tendered<deedRate → ¬feeOk) := by
  dsimp only
  grind

--@ 41817 41821 | 一位法官在场可行全权，已排期法官缺席与职位缺额分别触发书记应与得延期 | 固定无其他替代法官，任职及缺额二择，普通开庭日
theorem judgeAvailability (filled attending : Bool) :
    let full := filled = true ∧ attending = true
    let mandatory := filled = true ∧ attending = false
    let optional := filled = false
    ((if full then 1 else 0)+(if mandatory then 1 else 0)+(if optional then 1 else 0)=1) ∧ (mandatory → ¬full) := by
  dsimp only
  grind

--@ 41902 41903 41816 | 两主管均受最高院监督，不能由首席的一般行政权取消非节假日便利所需的周六开放 | 只审§8末句及第215章§58，非最高院另行命令，副行政主管权限不推等同
theorem judicialOversight (holiday convenience chiefCancellation : Bool) :
    let statute := holiday = false ∧ convenience = true
    let altered := statute ∧ chiefCancellation = false
    (statute ∧ ¬altered ↔ holiday = false ∧ convenience = true ∧ chiefCancellation = true) ∧ (altered → statute) := by
  dsimp only
  grind

--@ 42931 42930 | 复审担保具结前后破产不独立决定准入，原扣押仍须在回溯窗外 | 仅采严格超过四月区间，排恰满四月，按破产启动而非公告路径，纯州条款
theorem reviewBond (leadMonths bankruptcyDay bondDay : Nat) (qualifying : Bool) :
    let eligible := leadMonths>4 ∧ qualifying = true
    let before := bankruptcyDay<bondDay ∧ eligible
    let later := bankruptcyDay>bondDay ∧ eligible
    bankruptcyDay≠bondDay → ((before ∨ later ↔ eligible) ∧ ¬(before ∧ later)) := by
  dsimp only
  grind

--@ 42935 42927 | 简易诉讼具备判决条件后如按规则择稍后入判，错用成熟时间会缩短三个月窗口 | 假定地区法院已依法确定入判时间、无暂停，完整月，非特定现行规则推论
theorem ripeVsEntry (ripeMonth entryMonth issueMonth : Nat) :
    ripeMonth≤entryMonth ∧ entryMonth≤issueMonth → ((issueMonth≤entryMonth+3 ∧ issueMonth>ripeMonth+3 ↔ ripeMonth+4≤issueMonth ∧ issueMonth≤entryMonth+3) ∧ (issueMonth≤ripeMonth+3 → issueMonth≤entryMonth+3)) := by
  omega

--@ 42977 43020 | 限嗣地产依法由执行取得者转完全产权，估价时未特别指明较小权也按完全基准 | 限原权属完全或限嗣两种，较小记载仅作估价对照，合法持有另核
theorem tailConversion (feeTail entitled lesser : Bool) :
    let holdsFee := (feeTail = true ∧ entitled = true) ∨ (feeTail = false ∧ entitled = true)
    let fullBasis := lesser = false
    (holdsFee ↔ entitled = true) ∧ (feeTail = true → holdsFee → (¬fullBasis ↔ lesser = true)) := by
  dsimp only
  grind


--@ 43967 | 即使把一百七十元上限也用于后档，恰一万美元时对任何正计费年数都不能与七十五元重合 | 每一不足年按一计费单位；仅敏感性比较，不宣称上限跨档生效
theorem capSensitivity (units : Nat) :
    units≥1 → (100*units>75 ∧ min 170 (100*units)>75 ∧ (min 170 (100*units)=100*units ↔ units=1)) := by
  omega

--@ 42975 40345 | 新旧门槛皆过时普通申报剩余价值减少五十万，自动保护不变 | 固定无负担、整屋独有且可精确划抵，执行官及估价人均认超百万，仅总值扣法定额
theorem sameLevyDifferentResidual (appraised : Nat) (declared : Bool) :
    let old := if declared = true then 500000 else 125000
    let current := if declared = true then 1000000 else 125000
    appraised>1000000 → ((appraised-old=appraised-current ↔ declared = false) ∧ (declared = true → appraised-old=appraised-current+500000)) := by
  dsimp only
  cases declared <;> simp <;> omega

--@ 41792 41428 | 普通扶养诉加入会面请求仅改变是否可用另两法院，不改变家事法院保留的主题管辖 | 限三类法院法定主题选择，不问地域、个人管辖、少年法院或其他分支
theorem filingChoice (support visit : Bool) :
    let probate := support = true ∨ visit = true
    let alternative := support = true ∧ visit = false
    let count := (if probate then 1 else 0)+(if alternative then 2 else 0)
    support = true → (probate ∧ (count=1 ↔ visit = true) ∧ (count=3 ↔ visit = false)) := by
  dsimp only
  grind

end MA.Justice63
#print axioms MA.Justice63.jointFiling
#print axioms MA.Justice63.firstCounty
#print axioms MA.Justice63.jurisdictionClass
#print axioms MA.Justice63.willWindow
#print axioms MA.Justice63.executorPending
#print axioms MA.Justice63.interimReport
#print axioms MA.Justice63.claimExaminer
#print axioms MA.Justice63.stenographer
#print axioms MA.Justice63.accountAppeals
#print axioms MA.Justice63.nisiException
#print axioms MA.Justice63.replacementPower
#print axioms MA.Justice63.noticeRules
#print axioms MA.Justice63.noticeAssent
#print axioms MA.Justice63.noticeService
#print axioms MA.Justice63.confinement
#print axioms MA.Justice63.warrantArrears
#print axioms MA.Justice63.docketNotice
#print axioms MA.Justice63.accountFees
#print axioms MA.Justice63.minorCash
#print axioms MA.Justice63.estateInquiry
#print axioms MA.Justice63.safeFiles
#print axioms MA.Justice63.guardianRoles
#print axioms MA.Justice63.limitedOrder
#print axioms MA.Justice63.sessionCalendar
#print axioms MA.Justice63.injunctionPaths
#print axioms MA.Justice63.custodyTemporary
#print axioms MA.Justice63.circuitCounting
#print axioms MA.Justice63.vacancyBond
#print axioms MA.Justice63.registerBond
#print axioms MA.Justice63.temporaryPayer
#print axioms MA.Justice63.visitingJudge
#print axioms MA.Justice63.copyNaming
#print axioms MA.Justice63.inventoryRoutes
#print axioms MA.Justice63.registryRecipients
#print axioms MA.Justice63.vacancyNotification
#print axioms MA.Justice63.feesQuarter
#print axioms MA.Justice63.signatureModes
#print axioms MA.Justice63.middlesexPay
#print axioms MA.Justice63.countyOaths
#print axioms MA.Justice63.fixedDeputies
#print axioms MA.Justice63.percentDeputies
#print axioms MA.Justice63.attendingStaff
#print axioms MA.Justice63.oathScope
#print axioms MA.Justice63.fiduciaryJudge
#print axioms MA.Justice63.annualAdministration
#print axioms MA.Justice63.bondExhausted
#print axioms MA.Justice63.judgmentDocuments
#print axioms MA.Justice63.venueLevy
#print axioms MA.Justice63.executionExpiry
#print axioms MA.Justice63.newExecution
#print axioms MA.Justice63.possessionClocks
#print axioms MA.Justice63.foreignPending
#print axioms MA.Justice63.specialJudgment
#print axioms MA.Justice63.setoffLien
#print axioms MA.Justice63.routeByTerm
#print axioms MA.Justice63.moneyLevy
#print axioms MA.Justice63.retirementLimit
#print axioms MA.Justice63.indemnityGate
#print axioms MA.Justice63.resaleRemainder
#print axioms MA.Justice63.fivefold
#print axioms MA.Justice63.priorityNotice
#print axioms MA.Justice63.secondLevy
#print axioms MA.Justice63.completionOfficer
#print axioms MA.Justice63.defaultCosts
#print axioms MA.Justice63.entryInterest
#print axioms MA.Justice63.appraisalThreshold
#print axioms MA.Justice63.processOnlyChange
#print axioms MA.Justice63.appraisalTeam
#print axioms MA.Justice63.writtenReturn
#print axioms MA.Justice63.undividedLevy
#print axioms MA.Justice63.lifeRent
#print axioms MA.Justice63.reversionRent
#print axioms MA.Justice63.possessionForm
#print axioms MA.Justice63.lateRegistry
#print axioms MA.Justice63.repeatLevy
#print axioms MA.Justice63.auctionBalance
#print axioms MA.Justice63.multiCountyNotice
#print axioms MA.Justice63.adjournSale
#print axioms MA.Justice63.suspendedPriority
#print axioms MA.Justice63.setoffLienBalance
#print axioms MA.Justice63.tenderAfterCertificate
#print axioms MA.Justice63.doubleRedemption
#print axioms MA.Justice63.proxyRedemption
#print axioms MA.Justice63.noTender
#print axioms MA.Justice63.islandDeposit
#print axioms MA.Justice63.fraudTitleLimits
#print axioms MA.Justice63.partialRecourse
#print axioms MA.Justice63.estateLandCharge
#print axioms MA.Justice63.estateDescription
#print axioms MA.Justice63.freeholdClaim
#print axioms MA.Justice63.disseisor
#print axioms MA.Justice63.shareClaim
#print axioms MA.Justice63.clearRent
#print axioms MA.Justice63.improvementCeiling
#print axioms MA.Justice63.olderRentSetoff
#print axioms MA.Justice63.valueTrial
#print axioms MA.Justice63.earlyWrit
#print axioms MA.Justice63.relinquishment
#print axioms MA.Justice63.successionWrit
#print axioms MA.Justice63.lifeRemainder
#print axioms MA.Justice63.recordingContrast
#print axioms MA.Justice63.feeOverlap
#print axioms MA.Justice63.feePriority
#print axioms MA.Justice63.largeSchedule
#print axioms MA.Justice63.depositionCosts
#print axioms MA.Justice63.necessaryMileage
#print axioms MA.Justice63.parcelPosting
#print axioms MA.Justice63.officerPay
#print axioms MA.Justice63.supplementaryCosts
#print axioms MA.Justice63.feeAccount
#print axioms MA.Justice63.bailAccounting
#print axioms MA.Justice63.entryCourt
#print axioms MA.Justice63.criminalMileage
#print axioms MA.Justice63.juvenileWitness
#print axioms MA.Justice63.legacyJuror
#print axioms MA.Justice63.courtAllowances
#print axioms MA.Justice63.printLimit
#print axioms MA.Justice63.indexParties
#print axioms MA.Justice63.marriageLimit
#print axioms MA.Justice63.copyExceptions
#print axioms MA.Justice63.registryDocuments
#print axioms MA.Justice63.collectionOrders
#print axioms MA.Justice63.notaryProtest
#print axioms MA.Justice63.inquestService
#print axioms MA.Justice63.oneMittimus
#print axioms MA.Justice63.policeAttendance
#print axioms MA.Justice63.witnessExpenses
#print axioms MA.Justice63.refuseFees
#print axioms MA.Justice63.certificateAbuse
#print axioms MA.Justice63.civilAccount
#print axioms MA.Justice63.partialAdjustment
#print axioms MA.Justice63.docketRelease
#print axioms MA.Justice63.judgeAvailability
#print axioms MA.Justice63.judicialOversight
#print axioms MA.Justice63.reviewBond
#print axioms MA.Justice63.ripeVsEntry
#print axioms MA.Justice63.tailConversion
#print axioms MA.Justice63.capSensitivity
#print axioms MA.Justice63.sameLevyDifferentResidual
#print axioms MA.Justice63.filingChoice
