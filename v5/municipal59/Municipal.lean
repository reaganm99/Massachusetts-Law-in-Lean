import Std
namespace MA.Municipal59

--@ 25402 25383 | 采用普通方案排除波士顿，大城市代表制特别程序另取最近联邦十年普查十五万人且非E制，身份条件并不等同 | §§2、128，普通方案采纳条件除城市身份外固定，特别规则只问准入，非强制当次投票
theorem largeCityReach (population : Nat) (boston planE : Bool) :
    let ordinary := boston=false
    let special := 150000≤population ∧ planE=false
    (special ∧ ¬ordinary ↔ boston=true ∧ planE=false ∧ 150000≤population) ∧
      (ordinary ∧ ¬special ↔ boston=false ∧ (planE=true ∨ population<150000)) := by
  dsimp only
  grind

--@ 25351 25384 | 可选大城市方案在问卷所示九个等人口区之外，每完整超额十二万人加一名全市代表，首增在二十七万人 | §§1、129，按完整倍数不计不足，排除另定区数及依职加入者，分别适用于两个机构
theorem atLargeStep (population : Nat) :
    let extra := (population-150000)/120000
    let total := 9+extra
    (total=9 ↔ population<270000) ∧ (total=10 ↔ 270000≤population ∧ population<390000) := by
  dsimp only
  omega

--@ 25384 25489 25467 | 后续大城市分区提案百分之五门槛遇转引的一成，若再核§7人数则只排除已达到百分之五但不足百分之十的签名量 | §§129、9、7，合格大城市，1977后，无上诉无在先案，其他程序均通过。比较保留特别人数与连人数一并转引两种解释
theorem referralGap (registered signed : Nat) :
    let special := registered≤20*signed
    let transmit := special ∧ registered≤10*signed
    (special ∧ ¬transmit ↔ 10*signed<registered ∧ registered≤20*signed) ∧
      (transmit ↔ registered≤10*signed) := by
  dsimp only
  omega

--@ 25384 25467 25489 | 签名数从零至全体均可能时，两个门槛就全部签名数等价恰在登记选民不超过十人 | §§129、7、9，固定同一上次州选登记数，数学小域非实有城区，另须核登记按时等条件
theorem referralInert (registered : Nat) :
    (∀ signed : Nat, signed≤registered → (registered≤20*signed ↔ registered≤10*signed)) ↔ registered≤10 := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro ht
    have hle : (registered+19)/20≤registered := by omega
    specialize h _ hle
    omega
  · intro h signed hs
    omega

--@ 25384 25489 25467 | 十万选民七千五百签名，仅五个百分点规则通过，提前一百四十日提出即使无异议程序全用足仍余五十日 | §§129、9、7，假设一个问题，认证在六十日内，无上诉且转回日从八十日至九十日，仅计算转引时程与人数，不指实际签名记录
theorem clockWitness (forwardDay : Nat) (h : 80≤forwardDay ∧ forwardDay≤90) :
    (100000≤20*7500 ∧ ¬100000≤10*7500) ∧
      (140-forwardDay≥50 ∧ 140-forwardDay≥30) := by
  omega

--@ 25384 25352 25386 | 若将同时改两机构视为两个独立采纳问题，认可两题与把一次只准一方案硬译成只许一题，仅在两题并提时分离 | §§129、10、130，1977年后，排除先案，假定共同文书可包含两题，按答票分别判断多数，不宣称法律不可能适用
theorem dualBallot (council school : Bool) :
    let someQuestion := council=true ∨ school=true
    let singleOnly := someQuestion ∧ ¬(council=true ∧ school=true)
    someQuestion ∧ ¬singleOnly ↔ council=true ∧ school=true := by
  dsimp only
  grind

--@ 25386 25387 | 两案各自多数可产生两种组织，只在同获通过时要求选区一致；互换边界的各自可行方案不一定联合可行 | §§130、131，两案均投票，分别取有效赞成和反对票，假定各自满足紧凑连片等要求，既有不同边界选项可行
theorem pairedDistricts (cYes cNo sYes sNo : Nat) (sameLines : Bool) :
    let dual := cNo<cYes ∧ sNo<sYes
    let jointlyOK := dual → sameLines=true
    ¬jointlyOK ↔ cYes>cNo ∧ sYes>sNo ∧ sameLines=false := by
  dsimp only
  grind

--@ 25387 | 两套均有独立资格的边界方案逐机构投影无变化，跨机构合并被迫同界时恰排除两种混合配对 | §131，已同时采纳，两个布尔值代表两张均能单独实施的假定地图，不指真实城市地图
theorem matchingProjections  :
    (∀ c : Bool, ∃ s : Bool, c=s) ∧ (∀ s : Bool, ∃ c : Bool, c=s) ∧
      (∀ c s : Bool, c≠s ↔ (c=true ∧ s=false) ∨ (c=false ∧ s=true)) := by
  decide

--@ 25387 25388 | 通知须选后三十日内发，议会九十日起于收件，未完成才改由民选市长或经理制书记提出 | §§131、132，发件与收件分开，听证及实质条件满足，假定届限已经过且市制仅两类型
theorem districtFallback (sent received completed : Nat) (manager : Bool) :
    let timelyNotice := sent≤30
    let late := received+90<completed
    let clerk := manager=true ∧ late
    let mayor := manager=false ∧ late
    ((clerk ∨ mayor) ↔ late) ∧ ¬(clerk ∧ mayor) ∧
     (timelyNotice ∧ sent=received ∧ ¬late → completed≤120) := by
  dsimp only
  grind

--@ 25387 25390 | 市议员或校董提名签名不得超本区前次市长票百分之二，参选前连续一年及任内保持居住分别核 | §§131、134，区选席，按完整月，法定投票基数与条例要求外给，非全市席且无过渡例外
theorem districtCandidate (mayoral required months : Nat) (remains : Bool) :
    let validRule := 50*required≤mayoral
    let initial := months≥12
    let retain := initial ∧ remains=true
    (validRule ∧ initial ∧ ¬retain ↔ validRule ∧ months≥12 ∧ remains=false) ∧
     (mayoral=499 → (validRule ↔ required≤9)) := by
  dsimp only
  grind

--@ 25389 25392 | 大城市方案转用市选日历，隔年奇数年选举只能在采纳后一年或两年首次到达 | §§133、15(c)，适用奇数年普通选举，非E制，仅年份，排除特殊章程
theorem electionParity (adopt : Nat) :
    let first := if adopt%2=0 then adopt+1 else adopt+2
    first%2=1 ∧ adopt<first ∧ first≤adopt+2 ∧
      (∀ y : Nat, adopt<y → y%2=1 → first≤y) := by
  dsimp only
  split <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> first | omega | (intro y hy ho; omega)

--@ 25467 25489 25502 | A至E与F型提案均按原提交日起算认证、议会转交和争议申诉，末日申诉再用足三十和十日可错失三十日前转回 | §§7、9、9B，设提前140日提交，无先案，有效性裁决后同日收到、无司法救济。迟于110日转回只推本次市选门槛未过
theorem appealBudget (appeal hearing returnLag : Nat) (h : appeal≤80 ∧ hearing≤30 ∧ returnLag≤10) :
    let later := appeal+hearing+returnLag
    (later≤120) ∧
     (¬(later+30≤140) ↔ later>110) ∧
     (appeal=80 ∧ hearing=30 → (later+30≤140 ↔ returnLag=0)) := by
  dsimp only
  omega

--@ 25489 25502 | 司法申诉十日内与裁决后第十日若分别按窗口和定点读，仅在第一至第九日产生差异 | §§9、9B，对照裁决次日起算的字面读法，不裁断法院是否接受提前提交，机关类型不同
theorem missingWithin (elapsed : Nat) :
    let window := 1≤elapsed ∧ elapsed≤10
    let exactDay := elapsed=10
    (¬(window ↔ exactDay) ↔ 1≤elapsed ∧ elapsed≤9) ∧ (exactDay → window) := by
  dsimp only
  omega

--@ 25502 | F制先看奇数年市选前30日，再看偶数年州选前60日，两次均误才到下一奇年 | §9B，按末段作为前段州选转送的截止细化，未触发先案，向州转送依法即时，提前日数取非负
theorem planFBallot (cityLead stateLead : Nat) :
    let chosen := if cityLead≥30 then 0 else if stateLead≥60 then 1 else 2
    (chosen=1 ↔ cityLead<30 ∧ 60≤stateLead) ∧
      (chosen=2 ↔ cityLead≤29 ∧ stateLead≤59) := by
  dsimp only
  grind

--@ 25352 25374 | 不同方案待前案否决才按否决日视作提交，同方案遇反对多数另有四年禁期 | §§10、12，前案多数否决，后一不同方案已收件，比较否决后另提同案的时间，按整月
theorem pendingPetition (filed rejected subsequent : Nat) (h : filed<rejected ∧ rejected≤subsequent) :
    let deemed := rejected
    let sameBar := subsequent<rejected+48
    (deemed>filed ∧ sameBar ↔ filed<rejected ∧ subsequent-rejected<48) ∧
     (subsequent=rejected+48 → ¬sameBar) := by
  dsimp only
  omega

--@ 25363 25374 | 按正反两方答票过半分别触发采纳和同案禁提，平票两条件都不成立 | §§11、12，假设只有有效正反票，不推平票后允许立即重提或无别的救济
theorem tieLeavesOpen (yes no : Nat) :
    let adoption := yes+no<2*yes
    let rejection := yes+no<2*no
    (¬adoption ∧ ¬rejection ↔ yes=no) ∧ ¬(adoption ∧ rejection) := by
  dsimp only
  omega

--@ 25363 25385 25391 | 采纳后准备换届、就任后取代冲突法、三年半后可另提案、就任起至少四年存续，四者并不同步 | §§11至14，限已采纳多数，既任机关履行过渡义务，时间为采纳后满月，严格过42月的切片不判周年当天
theorem changeFreeze (now start : Nat) (h : 1≤start) :
    let commenced := start≤now
    let newPetition := 42<now
    let minimum := now<start+48
    let preparation := now<start
    (preparation ↔ ¬commenced) ∧
     (newPetition ∧ commenced ∧ minimum ↔ max start 43≤now ∧ now<start+48) ∧
     (now=43 → newPetition ∧ minimum) := by
  dsimp only
  omega

--@ 25413 25424 25443 25456 | 改制保留立法权，既存条例、行政组织、区界由各自变动事件控制，单改区界并不自动废条例或改部门 | §§3至6，假定原制度合法有效，变动为有效取代或修改，立法主体按新制，未推可以违背公务员法
theorem institutionSurvival (ordChanged reorg redistrict : Bool) :
    let unchanged := ordChanged=false ∧ reorg=false ∧ redistrict=false
    (¬unchanged ∧ ordChanged=false ∧ reorg=false ↔ ordChanged=false ∧ reorg=false ∧ redistrict=true) ∧
     (redistrict=true → ¬unchanged) := by
  dsimp only
  grind

--@ 25443 | 一般准许重组职权仍受公务员法和D或E方案内授权限制 | §5，地方已制定条例，无其他冲突，按本条明示排除项
theorem reorganization (planDE contemplated civilConflict : Bool) :
    let route := civilConflict=false ∧ (planDE=true → contemplated=true)
    (¬route ↔ civilConflict=true ∨ (planDE=true ∧ contemplated=false)) ∧
     (contemplated=true → (route ↔ civilConflict=false)) := by
  dsimp only
  grind

--@ 25438 25393 25394 | 第45条通用转引止于44G，F制党内初选须在市选前第六个周二，非F制禁止初选 | §§45、16、16A，假设章程路径已采纳且市选本身星期二，不计休假日调整，非无党派预选
theorem primaryRoute (before : Nat) (planF holdPrimary : Bool) :
    let ordinary := planF=false ∧ holdPrimary=false
    let party := planF=true ∧ holdPrimary=true ∧ before=6*7
    (ordinary ∨ party) ∧ holdPrimary=true ↔ planF=true ∧ holdPrimary=true ∧ before=42 := by
  dsimp only
  grind

--@ 25394 | F制无党派提名需满足州长票百分之三且至少五十，最低数从一千六百六十七票起超过五十 | §16A，指定区上一次两年州选，文件内容、候选书面同意、提出时限另核
theorem independentRoute (governor signatures : Nat) :
    let proper := 50≤signatures ∧ 3*governor≤100*signatures
    (proper ∧ signatures=50 ↔ signatures=50 ∧ governor≤1666) ∧
     (proper ∧ 1667≤governor → 51≤signatures) := by
  dsimp only
  omega


--@ 25395 25392 | 新市政年与直选市长和市议员首会宣誓均定一月首个周一十时，缺席后补不延市政年 | §§15、17，普通直选市非E制，按首周一当日小时，后次正式会议确在后
theorem oathCalendar (hour : Nat) (absent : Bool) :
    let begins := 10≤hour
    let oathNow := absent=false ∧ hour=10
    (begins ∧ ¬oathNow ↔ hour>10 ∨ hour=10 ∧ absent=true) ∧ (oathNow → begins) := by
  dsimp only
  grind

--@ 25396 25397 25478 | F制排除§17A年度变更限制，申请书与报酬条的市长及市议员双项上限在五万人同时切换 | §§8、17A、17B，F制，年度美元，市议会条例已定，未推其他法也免限制
theorem planFPay (population mayor council : Nat) :
    let low := mayor≤15000 ∧ council≤2000
    let actual := if population<50000 then low else mayor≤20000 ∧ council≤3000
    actual ∧ ¬low ↔ 50000≤population ∧ mayor≤20000 ∧ council≤3000 ∧
      (15000<mayor ∨ 2000<council) := by
  dsimp only
  grind

--@ 25396 | 非F制市长调薪须避开新议会选举至就职间且不得投票年内生效 | §17A，已满足条例，时间按同一年度标记，生效不早于投票，非市经理
theorem salaryDelay (vote effect : Nat) (transition : Bool) (h : vote≤effect) :
    let valid := transition=false ∧ effect≠vote
    (¬valid ↔ transition=true ∨ effect=vote) ∧
     (valid → vote<effect) := by
  dsimp only
  grind

--@ 25398 25399 | 四年制提案与恢复两年共用五个百分点和六十日前门槛，后者还须现四年任期源自前者 | §§17C、17D，普通适格两年制与已切换两种城市对比，按上次市选登记人数，下一常规选举另起效
theorem termReversal (electors signatures lead yes no : Nat) (underC : Bool) :
    let passed := electors≤20*signatures ∧ 60≤lead ∧ no<yes
    let restore := underC=true ∧ passed
    (restore ↔ underC=true ∧ electors≤20*signatures ∧ 59<lead ∧ no<yes) ∧
     (passed ∧ ¬restore ↔ passed ∧ underC=false) := by
  dsimp only
  grind

--@ 25400 | 全体过半赞成蕴含达到法定出席数，反向即使出席者多数赞成也可能不够 | §18(1)，普通程序，票数为全体、出席、赞成，未用其旧公开会议转引
theorem allMembers (members present yes : Nat) (h : yes≤present ∧ present≤members) :
    let quorum := members<2*present
    let passes := members<2*yes
    let mistaken := quorum ∧ present<2*yes
    (passes → mistaken) ∧
      (mistaken ∧ ¬passes ↔ members<2*present ∧ present<2*yes ∧ 2*yes≤members) := by
  dsimp only
  omega

--@ 25401 | 议会要求书面答问从收件算至少七日，改为经理制只改变受询人，不扩及无关问题 | §19，权限内事项，书面并要求到会，允许适格代表出席
theorem questions (days : Nat) (planDE toManager relevant : Bool) :
    let obligation := planDE=toManager ∧ days≥7 ∧ relevant=true
    (days=7 → (obligation ↔ planDE=toManager ∧ relevant=true)) ∧
      (days<7 ∨ relevant=false → ¬obligation) := by
  dsimp only
  grind

--@ 25403 25405 25406 | 无异议的一次会议与引入日最终通过不是同一时钟，普通条例可同时通过三条时间检验仅在跨日且公告够早时 | §§20、22、23，非紧急条例，仅计程序上有效异议，假设引入与终决同一会议，合法预先公告可行性外给，未判跨日作法有效
theorem oneSession (elapsed publicity : Nat) (objection : Bool) :
    let stages := objection=false
    let finalDay := 0<elapsed
    let published := publicity≥10
    (stages ∧ ¬(stages ∧ finalDay ∧ published) ↔
      objection=false ∧ (elapsed=0 ∨ publicity<10)) ∧
      (objection=false ∧ publicity≥10 → (stages ∧ finalDay ∧ published ↔ elapsed>0)) := by
  dsimp only
  grind

--@ 25400 25403 25405 | 紧急条例同日同会须两次表决分别过三分之二及全体过半且无人异议，九人议会总共十一赞成票仍不能判定 | §§18、20、22，九人满额，特别紧急事项合格，无特许，序言单独表决，票数分属序言和正文，异议为依法可受理的程序异议
theorem emergencyPair (preamble main : Nat) (objection : Bool) :
    let route := 3*preamble≥18 ∧ 2*main>9 ∧ objection=false
    (route → preamble+main≥11) ∧
      (preamble+main=11 → (route ↔ preamble=6 ∧ main=5 ∧ objection=false)) := by
  dsimp only
  grind

--@ 25404 25403 25406 | 以条例延长特许不能用紧急路径，逾八页完整印册可代报纸，仍须提前十日 | §§20、21、23，修订现行条例，普通特许，无特别法，固定完整提前公告与其他地方要求，非首次授予
theorem franchiseAmend (pages lead : Nat) (byOrdinance paper printed : Bool) :
    let publish := paper=true ∨ pages>8 ∧ printed=true
    let route := byOrdinance=true ∧ lead≥10 ∧ publish
    route ∧ paper=false ↔ byOrdinance=true ∧ lead≥10 ∧ paper=false ∧ printed=true ∧ pages≥9 := by
  dsimp only
  grind

--@ 25407 25424 | 改制后旧条例另经废止可不再适用，改制前合同的可执行性不因这次改制本身消灭 | §§4、24，旧合同和规范本合法有效，后续废止仅向未来且不另影响合同，无特别例外
theorem adoptionEffect (changed repealed : Bool) :
    let contract := true
    let ordinance := !repealed
    let blanket := !changed
    (contract≠blanket ↔ changed=true) ∧
      (contract≠ordinance ↔ repealed=true) := by
  dsimp only
  grind

--@ 25408 | 市长办公室列举岗位的任命排公务员法，撤免可不听证也可不出具理由，非列举岗不从该文推出豁免 | §25，仅查本款例外，并非完整免职合法性
theorem mayorStaff (listed attached heard reasons : Bool) :
    let vacancyExemption := listed=true ∧ attached=true
    let stillReview := ¬vacancyExemption ∧ (heard=false ∨ reasons=false)
    heard=false ∧ reasons=false ∧ ¬stillReview ↔ heard=false ∧ reasons=false ∧ listed=true ∧ attached=true := by
  dsimp only
  grind

--@ 25409 | 市长空缺在最后六个月前补选，末六个月议长继任，暂时不能任职仅可处理不能延迟的非永久任命事项 | §26，排除列举特别方案，空缺和临时代职互斥，按剩余整月界
theorem mayoralVacancy (left : Nat) (vacant urgent permanent : Bool) :
    let elect := vacant=true ∧ 6<left
    let succeed := vacant=true ∧ left≤6
    let acting := vacant=false ∧ urgent=true ∧ permanent=false
    ((elect ∨ succeed) ↔ vacant=true) ∧ ¬(elect ∧ succeed) ∧
      (acting → ¬elect ∧ ¬succeed ∧ permanent=false) := by
  dsimp only
  grind

--@ 25410 | 持股低于百分之五又无公司角色或参与才得微量排除，其他已构成利益时须立即书面披露并回避 | §27，唯一利益为适格公司已发行股份，股数合法，角色含经办或招揽，违反只指可由市选撤销，未判当然无效
theorem contractInterest (held issued : Nat) (role notify abstain : Bool) :
    let exempt := 20*held<issued ∧ role=false
    let breach := ¬exempt ∧ ¬(notify=true ∧ abstain=true)
    breach ↔ (issued≤20*held ∨ role=true) ∧ (notify=false ∨ abstain=false) := by
  dsimp only
  grind

--@ 25412 | 同一五千美元以上合同首次成立和后续变更的行政签批人按本节文字仅在D制发生切换 | §29，D与E互斥，市长和经理两位可能签批，其他书面要求全足，排除视为符合采购，对调仅比较本节文字
theorem planDSignature (amount : Nat) (planD planE mayor manager : Bool) (h : ¬(planD=true ∧ planE=true)) :
    let formation := 5000≤amount ∧ (if planD || planE then manager else mayor)=true
    let amendment := 5000≤amount ∧ (if planE then manager else mayor)=true
    ¬(formation ↔ amendment) ↔ amount≥5000 ∧ planD=true ∧ mayor≠manager := by
  dsimp only
  grind

--@ 25414 | 土地议价超过前三年平均估值百分之一百二十五须改走征收，恰等界不触发，拨款上限独立 | §30，市内普通用地，法定请求和批准齐，已由全体三分之二拨款，排除法院另定价
theorem landPrice (price sumThree appropriation : Nat) :
    let takingOnly := 12*price>5*sumThree
    let purchase := ¬takingOnly ∧ price≤appropriation
    (12*price=5*sumThree → (purchase ↔ price≤appropriation)) ∧
     (¬purchase ↔ price>appropriation ∨ 5*sumThree<12*price) := by
  dsimp only
  omega

--@ 25415 25416 | 普通六名民选加市长七人校董会，市长在场与缺席由主席和副主席分任，委员兼有市库付薪的校务职位受禁 | §§31、32，非大城市变体，副主席另选，无代理争议，比较主持者兼职
theorem schoolChair (mayor mayorOther viceOther treasury : Bool) :
    let conflict := treasury=true ∧ (if mayor then mayorOther else viceOther)=true
    let swapped := treasury=true ∧ (if mayor then viceOther else mayorOther)=true
    ¬(conflict ↔ swapped) ↔ treasury=true ∧ mayorOther≠viceOther := by
  dsimp only
  grind

--@ 25417 25418 | 常规拨款的普通维修不需改建的额外双批准，未足行政批准或校董同意时两类分离 | §§33、34，对比校舍普通维修和改建方案，固定学校经费合法，行政批准主体按方案确定，非购地
theorem schoolRepairs (regular school executive : Bool) :
    let repair := regular=true
    let alteration := regular=true ∧ school=true ∧ executive=true
    repair ∧ ¬alteration ↔ regular=true ∧ (school=false ∨ executive=false) := by
  dsimp only
  grind

--@ 25419 | 两名校董要求即触发特定事项唱名，不必等到七人多数 | §35，只核唱名要求，七人为固定例，不采用失效的公开会议转引
theorem rollCall (asked : Nat) :
    let statutory := asked≥2
    let majority := 2*asked>7
    statutory ∧ ¬majority ↔ asked=2 ∨ asked=3 := by
  dsimp only
  omega

--@ 25420 25355 | 普通校董缺额联席填至下届常规市选后元月首周一，E制转用专门递补规则 | §§36、102，限民选校董空缺，具体递补程序另核
theorem schoolReplacement (planE remains : Bool) :
    let convention := planE=false
    let balance := convention ∧ remains=true
    let special := planE=true
    (¬balance ↔ special ∨ remains=false) ∧ ¬(convention ∧ special) := by
  dsimp only
  grind


--@ 25421 25428 | 校董会决议可以成为民众倡议，校董直接请求议会提交还须源于本会且在管理范围内 | §§37、43，比较校董会决议与条例，倡议程序齐备，未论议会自行提交
theorem schoolInitiative (request origin jurisdiction ordinance : Bool) :
    let measure := ordinance=false
    let mandatory := measure ∧ request=true ∧ origin=true ∧ jurisdiction=true
    (measure ∧ request=true ∧ ¬mandatory ↔ ordinance=false ∧ request=true ∧ (origin=false ∨ jurisdiction=false)) ∧
      (ordinance=true → ¬mandatory) := by
  dsimp only
  grind

--@ 25422 25427 | 抗议签名可分批送，视为提交取指定人完成书面通知日，不能只看首批到件 | §§38、42，非收入借款，已签足百分之十二，三指定人有效通知，时钟从最终通过算
theorem protestDay (first notified : Nat) (h : first≤notified) :
    let firstOnly := first≤20
    let filed := notified≤20
    (¬(firstOnly ↔ filed) ↔ first≤20 ∧ notified≥21) ∧
      (filed → firstOnly) := by
  dsimp only
  omega

--@ 25422 | 签名认证后四十八小时内的登记选民书面异议须向主管机构提出并向登记机关交副本 | §38，已转送，两个提交均在期限内为解释假设，只中止无异议有效推定，不径判无效
theorem objectionWindow (main copyTime : Nat) (voter : Bool) :
    let effective := voter=true ∧ main≤48 ∧ copyTime≤48
    (voter=true ∧ main≤48 ∧ ¬effective ↔ voter=true ∧ main≤48 ∧ copyTime≥49) ∧
      (effective → max main copyTime≤48) := by
  dsimp only
  grind

--@ 25423 25425 | 签名数百分之八至不足十五走常规，至少十五走特别或九十日内替代，恰一成五只入后者 | §§39、40，正登记数，认证后未按期原样通过，特别选举有权依法选择免开
theorem initiativeThreshold (voters names : Nat) :
    let regular := 8*voters≤100*names ∧ 100*names<15*voters
    let special := 15*voters≤100*names
    ((regular ∨ special) ↔ 8*voters≤100*names) ∧ ¬(regular ∧ special) ∧
      (100*names=15*voters → special ∧ ¬regular) := by
  dsimp only
  omega

--@ 25423 25425 | 资格日起算取最终拒绝与认证后二十日较早者，遇提前拒绝固定按第二十日会错移特别选举窗口 | §§39、40，认证日起整日，有确定最终拒绝日期，未选择替代，假定所比较日均为星期二候选日
theorem qualifyingDate (refuse vote : Nat) :
    let start := min refuse 20
    let eligible := start+30≤vote ∧ vote≤start+45
    let delayed := 50≤vote ∧ vote≤65
    (eligible ∧ ¬delayed ↔ start+30≤vote ∧ vote≤start+45 ∧ vote<50) ∧
      (20≤refuse → (eligible ↔ delayed)) := by
  dsimp only
  omega

--@ 25425 25427 | 主动提案除投票多数外还看全体登记人三分之一，抗议复决保留原案只要求本案票多数 | §§40、42，比较投票通过门槛，三分之一读作至少，抗议已暂停且未全部撤回，未计冲突案§44
theorem differentMajorities (registered cast yes : Nat) :
    let retained := cast<2*yes
    let adopted := 3*yes≥registered ∧ retained
    (retained ∧ ¬adopted ↔ cast<2*yes ∧ 3*yes<registered) ∧
      (2*registered≤3*cast → (retained ↔ adopted)) := by
  dsimp only
  omega

--@ 25426 25427 | 复决可针对部分条款，摘要仅反映被抗议部分，原样使用全文不满足仅摘要要求 | §§41、42，假设有非同义未抗议部分，市法务官确认公允简明，选票问题格式齐备
theorem ballotSummary (partialProtest wholeSummary textIncluded : Bool) :
    let pass := partialProtest≠wholeSummary ∧ textIncluded=false
    (pass ∧ partialProtest=true ↔ partialProtest=true ∧ wholeSummary=false ∧ textIncluded=false) ∧
      (textIncluded=true → ¬pass) := by
  dsimp only
  grind

--@ 25429 | 同次两项均已通过且实质冲突，按较多赞成票筛选只留一项，平票时这条比较器不给出胜者 | §44，假设冲突已判定，平票不反推两项均无效，不处理多项相互交叠冲突
theorem initiativeConflict (left right : Nat) :
    let l := right<left
    let r := left<right
    (¬l ∧ ¬r ↔ left=right) ∧ ¬(l ∧ r) ∧ (left≠right → l ∨ r) := by
  dsimp only
  omega

--@ 25430 25437 25393 | 1922年分界的旧市须请愿和多数采纳，后采用非E非F制的非波士顿市直接适用，适用后排原初选条 | §§44A、44H、16，固定非波士顿、后者普通方案，旧市法定时限形式已满足，基数取上次两年州选登记数
theorem preliminaryScope (voters signatures yes cast : Nat) (historic : Bool) :
    let accepted := voters≤10*signatures ∧ cast<2*yes
    let displaced := historic=false ∨ historic=true ∧ accepted
    ¬displaced ↔ historic=true ∧ (10*signatures<voters ∨ 2*yes≤cast) := by
  dsimp only
  grind

--@ 25430 25442 | 普通预选路径开门五时四十五至十时、至少六小时、最迟二十时关闭，合格时长不超过十四小时十五分 | §§44A、49，按午夜后分钟，正式市选选票不得有党派标记，无特殊章程
theorem pollHours (start stop : Nat) (partisan : Bool) :
    let time := 345≤start ∧ start≤600 ∧ start+360≤stop ∧ stop≤1200
    let compliant := time ∧ partisan=false
    (compliant → 360≤stop-start ∧ stop-start≤855) ∧
      (time ∧ ¬compliant ↔ time ∧ partisan=true) := by
  dsimp only
  grind

--@ 25431 25432 25436 | 适格候选及时宣誓并有五十签名才可列预选票，若合格申报不超当选名额两倍则直接提名且不印预选票 | §§44B、44C、44G，按有资格申报数，假设其他形式均足，已具被选投票资格，不处理手写补入
theorem prelimEntry (signed offices filings : Nat) (sworn : Bool) :
    let entry := 50≤signed ∧ sworn=true
    let preliminary := entry ∧ 2*offices<filings
    let direct := entry ∧ filings≤2*offices
    ((preliminary ∨ direct) ↔ entry) ∧ ¬(preliminary ∧ direct) ∧
     (filings=2*offices → (direct ↔ entry)) := by
  dsimp only
  grind

--@ 25433 25434 | 初选资格公告避开星期日及法定假日，计票后市政厅张贴还须至少一家当地报纸 | §§44D、44E，固定首个候选公告日待核、已计完即作最终发布，两个不同发布时点
theorem resultsAccess (papers : Nat) (sunday holiday posted : Bool) :
    let early := sunday=false ∧ holiday=false
    let result := posted=true ∧ 1≤papers
    early ∧ posted=true ∧ ¬result ↔ sunday=false ∧ holiday=false ∧ posted=true ∧ papers=0 := by
  dsimp only
  grind

--@ 25435 25436 | 多席初选人多于二倍须初选，但录取线同票要全部进入正式票，超过二倍人数不必是违规 | §§44F、44G，固定初选举行，无撤回，有足够合格申报，严格较高人数小于截线且同票组覆盖截线
theorem cutoffTie (seats above tied : Nat) (h : above<2*seats ∧ 2*seats≤above+tied) :
    let printed := above+tied
    (printed>2*seats ↔ tied>2*seats-above) ∧
     (above=2*seats-1 ∧ tied=2 → printed=2*seats+1) := by
  dsimp only
  omega

--@ 25439 25451 25440 25452 25461 | A、B制采用前四十五节通则，若仅按主条号向后十或八节会越入下一制的标题 | §§46、47、56、57，仅检验忽略后缀的错误检索器与通用条的分离，非真实章节边界，不声称每条实际均适用
theorem planScopeAB (sectionNo : Nat) (adopted : Bool) :
    let common := adopted=true ∧ 1≤sectionNo ∧ sectionNo≤45
    let a := 46<sectionNo ∧ sectionNo≤46+10
    let b := 56<sectionNo ∧ sectionNo≤56+8
    (common → ¬a ∧ ¬b) ∧ (adopted=true ∧ sectionNo=45 → common) ∧
      (sectionNo=56 → a) ∧ (sectionNo=64 → b) := by
  dsimp only
  grind

--@ 25441 25453 25398 | A和B制普通直选行政首长均为两年，依法改四年后仅在随后选举起改变基准 | §§48、58、17C，两市都按原二年制，不计候任，另案采纳四年且已到下一次常规选举才改变
theorem mayorTermAB (planA accepted following : Bool) :
    let years := if accepted && following then 4 else if planA then 2 else 2
    (years=4 ↔ accepted=true ∧ following=true) ∧
      (years=2 ↔ accepted=false ∨ following=false) := by
  dsimp only
  grind

--@ 25444 | A制九席首选，按年选举前五任两年后四任一年，按两年选举才是全体两年 | §50，按名次一至九，无并列，不含另行改组
theorem firstCouncil (rank : Nat) (biennial : Bool) :
    let years := if biennial then 2 else if rank≤5 then 2 else 1
    (years=1 ↔ biennial=false ∧ 6≤rank) ∧ (rank≤5 → years=2) := by
  dsimp only
  grind

--@ 25445 25455 | A制议员缺额由余员补，B制全市席同由余员多数补，区席早于末六个月须选举 | §§50A、59A，各市独立，B制区席末六个月仅记本句不触发，不推无人可补
theorem councilSeats (remaining yes months : Nat) (ward : Bool) :
    let aInternal := 0<remaining
    let bInternal := ward=false ∧ remaining<2*yes
    let bElection := ward=true ∧ 6<months
    ¬(bInternal ∧ bElection) ∧
     (aInternal ∧ ¬bInternal ∧ ¬bElection ↔ 0<remaining ∧
      ((ward=true ∧ months≤6) ∨ (ward=false ∧ 2*yes≤remaining))) := by
  dsimp only
  grind

--@ 25447 25448 25457 | A制市长任普通首长须提交资格证而免议会确认，B制通常需确认但市法务官另免 | §§52、53、60，已排除校董、州长任命及民选估价员，固定任期到届，A制两种证明择适者，已随同市利益声明
theorem appointmentAB (expert fitted confirmed solicitor : Bool) :
    let a := expert=true ∨ fitted=true
    let b := solicitor=true ∨ confirmed=true
    a ∧ ¬b ↔ (expert=true ∨ fitted=true) ∧ solicitor=false ∧ confirmed=false := by
  dsimp only
  grind

--@ 25449 25458 | 普通首长任中撤职，A制须书面详录和送副本，B制须议会多数批准和给理由副本 | §§54、61，固定两制相同非例外岗位，不含法务官，不推书面答辩或听证当然停止决定
theorem removalAB (yes members : Nat) (filed delivered : Bool) :
    let a := filed=true ∧ delivered=true
    let b := members<2*yes ∧ delivered=true
    ¬(a ↔ b) ↔ delivered=true ∧ ((filed=true ∧ 2*yes≤members) ∨ (filed=false ∧ members<2*yes)) := by
  dsimp only
  grind

--@ 25450 25460 | B制转引A制市长十日不退生效与七日后两次审议门槛，三分之二一律以全员为分母 | §§55、63，排除预算和指定拨款，收到异议且已退时日数为退回后完整天，未退指十日已经届满，排除主动签署
theorem vetoAB (all yes days : Nat) (returned : Bool) :
    let route := returned=false ∨ (days≥7 ∧ 2*all≤3*yes)
    (¬route ↔ returned=true ∧ (days<7 ∨ 3*yes<2*all)) ∧
      (returned=true ∧ all=9 → (route ↔ days≥7 ∧ yes≥6)) := by
  dsimp only
  grind

--@ 25454 | B制区数从七增到八，区席加一，全市席同时由四增至七，其他相邻区数增加反令全市席减少 | §59，固定一至十四区，主文区席一人，不含改组、特别章程
theorem wardCliff (wards : Nat) (h : 1≤wards ∧ wards≤14) :
    let today := (if wards≤7 then 11 else 15)-wards
    let next := (if wards+1≤7 then 11 else 15)-(wards+1)
    (next>today ↔ wards=7) ∧ (wards=7 → today=4 ∧ next=7) ∧
     (wards≠7 → next+1=today) := by
  dsimp only
  split <;> split <;> omega


--@ 25461 25462 25470 | C制后十四条到第七十八节，前四十五节保留给校董或选民的立法权不归市议会 | §§64、65、72，计数限主条号，已依法采用，无其他特别授权
theorem planCReach (sectionNo : Nat) (school voter : Bool) :
    let special := 64<sectionNo ∧ sectionNo≤64+14
    let shared := 1≤sectionNo ∧ sectionNo≤45
    let council := school=false ∧ voter=false
    (special → sectionNo≤78 ∧ ¬shared) ∧
      (shared ∧ ¬council ↔ shared ∧ (school=true ∨ voter=true)) := by
  dsimp only
  grind

--@ 25463 25464 25465 | 五人委员制不把校产交部门委员，首届年度选举三人两年两人一年，此后通常两年 | §§66至68，行政财务卫生三席与工程公产两席成组，均已当选，无提前离职
theorem fiveCommissioners (firstAnnual publicWorksOrAssets school : Bool) :
    let term := if firstAnnual && publicWorksOrAssets then 1 else 2
    let controls := !school
    (term=1 ∧ controls=true ↔ firstAnnual=true ∧ publicWorksOrAssets=true ∧ school=false) ∧
     (firstAnnual=true → 3*2+2*1<5*2) := by
  dsimp only
  grind

--@ 25466 25472 | C制三人宣誓在场即可组建，议长不得是市长，市长出席仍主持且能投票而无否决权 | §§69、74，初选，市长在场已宣誓，其他委员最多四名且均宣誓，议长候选固定为在场者
theorem presidingCommissioner (others : Nat) (mayorNominee : Bool) :
    let organize := 3≤others+1
    let president := organize ∧ mayorNominee=false
    (organize ∧ ¬president ↔ others≥2 ∧ mayorNominee=true) ∧
     (president → 2≤others) := by
  dsimp only
  grind

--@ 25468 25483 25499 | 非市长两名普通委员提前六小时书面召集在C制达标，七席D或E须三人十二小时，E副主席可另单独召集 | §§70、84、98，C制不含议长，D/E按七席，副主席另作比较且非市长，排除全员在场同意例外
theorem threeMeetings (hours members : Nat) (vice : Bool) :
    let c := 6≤hours ∧ 2≤members
    let d := 12≤hours ∧ 3≤members
    let e := 12≤hours ∧ (3≤members ∨ vice=true)
    (d → c ∧ e) ∧ (e ∧ ¬d ↔ 12≤hours ∧ members<3 ∧ vice=true) ∧
     (hours=6 ∧ members=2 → c ∧ ¬d ∧ ¬e) := by
  dsimp only
  grind

--@ 25471 25473 | C制调整部门分工可经三赞成条例或有效倡议，五人全体过半同为三且条例须记名 | §§73、75，限未另作规定的行政职权，通过程序其他条件齐，不推未记录一定无效
theorem changeAssignment (yes : Nat) (rollCall initiative : Bool) :
    let ordinance := 5<2*yes ∧ rollCall=true
    let assigned := ordinance ∨ initiative=true
    (assigned ↔ (yes≥3 ∧ rollCall=true) ∨ initiative=true) ∧
      (assigned ∧ yes≤2 → initiative=true) := by
  dsimp only
  grind

--@ 25474 | C制主管部门首长任免均须确认，因故免职另要求理由写入命令，普通雇员任免主体不同 | §76，排除其他特则，保留公务员法，任职适格已核
theorem commissionRemoval (head confirmed cause stated : Bool) :
    let appointment := head=true ∧ confirmed=true
    let termination := appointment ∧ cause=true ∧ stated=true
    appointment ∧ ¬termination ↔ head=true ∧ confirmed=true ∧ (cause=false ∨ stated=false) := by
  dsimp only
  grind

--@ 25475 | C制季度完整报告与年度公布摘要不同，全年交四份若有一季漏报则必有一季重复 | §77，工作满全年，按各季度内交给议会的合格报告数分类，不把年度摘要计入
theorem quarterlyRecord (a b c d : Nat) :
    a+b+c+d=4 ∧ (a=0 ∨ b=0 ∨ c=0 ∨ d=0) →
     (2≤a ∨ 2≤b ∨ 2≤c ∨ 2≤d) := by
  omega

--@ 25477 25494 25480 25496 | D与E制均让通则退让于方案特别规定，学校、经理或其他法定保留职权不落入议会概括管辖 | §§79、93、81、95，通则本可赋权，另有特别职权为排除条件，其他保留并为一个输入
theorem managerPlans (school manager protectedOffice contrary : Bool) :
    let d := ¬(school=true ∨ manager=true ∨ protectedOffice=true) ∧ contrary=false
    let e := contrary=false ∧ school=false ∧ manager=false ∧ protectedOffice=false
    (d ↔ e) ∧ (contrary=true → ¬d ∧ ¬e) := by
  dsimp only
  grind

--@ 25481 25497 | D与E都按采纳时区数定七或九席，按当下重算仅在跨过七区分界时改变结果，E另按比例代表制 | §§82、96，各自采纳时七区分界，未另行改组，比较席数非选法
theorem adoptionSnapshot (initial now : Nat) :
    let d := if initial≤7 then 7 else 9
    let e := if initial>7 then 9 else 7
    let live := if now≤7 then 7 else 9
    d=e ∧ (e≠live ↔ (initial≤7 ∧ 7<now) ∨ (now≤7 ∧ 7<initial)) := by
  dsimp only
  grind

--@ 25482 25498 | D与E组织议会用当选全体过半，任内正副主席缺额补选在议席有空位时仍被阻止 | §§83、97，比较两制共同必要条件，当选且已宣誓，非D制首次十四日自动递补
theorem mayoralHold (elected qualified vote : Nat) (vacancy : Bool) :
    let organized := elected<2*qualified
    let fill := organized ∧ elected<2*vote ∧ vacancy=false
    (organized ∧ ¬fill ↔ organized ∧ (2*vote≤elected ∨ vacancy=true)) ∧
     (fill → qualified+vote>elected) := by
  dsimp only
  grind

--@ 25484 25500 | D与E常规事项要当选全体多数，休会只需在场多数，最终支出表决五十美元起另须记名 | §§85、99，固定已达法定出席数，支出表决与休会取相同票型比较，假设无人要求额外记名
theorem adjournment (elected present yes amount : Nat) :
    let ordinary := elected<2*yes
    let adjourn := present<2*yes
    let roll := 50≤amount
    (adjourn ∧ ¬ordinary ∧ roll ↔ present<2*yes ∧ 2*yes≤elected ∧ 49<amount) ∧
      (adjourn ∧ ¬ordinary → present<elected) := by
  dsimp only
  omega

--@ 25485 25353 | D和E市长平常无否决权，紧急接管警察仍须议会认定危急并同意，副主席仅在市长不在位或不能履职时代理 | §§86、100，固定副主席可履职，不问章节33另授职权，判定仅及市长本人
theorem emergencyMayor (danger consent available : Bool) :
    let command := danger=true ∧ consent=true ∧ available=true
    let vice := available=false
    (command → ¬vice) ∧ (danger=true ∧ ¬command ↔ danger=true ∧ (consent=false ∨ vice)) := by
  dsimp only
  grind

--@ 25487 25355 | D制民选补缺一般先余员多数，E制尚有正式候选人先走特别路径，此路径耗尽后三十日未补才转任命 | §§88、102，书记已通知、按三十日截止状态，固定有市长，E的c.54A历史转引适用性作为前提
theorem replacementDE (candidate withinThirty : Bool) :
    let d := withinThirty=false
    let e := candidate=false ∧ withinThirty=false
    (d ∧ ¬e ↔ withinThirty=false ∧ candidate=true) ∧ (e → d) := by
  dsimp only
  grind

--@ 25488 25356 | D制增加州级民选经历排除，E制所列仅本市或所在县，差别限过去两年内只有州级经历者 | §§89、103，均非任内议员，其他资格已足，经历含当选或任职，州级指非市县的州公职
theorem executiveHistory (municipal county stateOnly : Bool) :
    let d := ¬(municipal=true ∨ county=true ∨ stateOnly=true)
    let e := ¬(municipal=true ∨ county=true)
    (¬(d ↔ e) ↔ municipal=false ∧ county=false ∧ stateOnly=true) ∧ (d → e) := by
  dsimp only
  grind

--@ 25490 25357 25491 25358 | D与E经理在主管部门负责人获授权后可令其任免下属，经理亲自行使时另需下次会议报告 | §§90、104、91、105，固定经理负责、无其他特别法，既设下属职，公务员法另核，未推受托行为无需报告
theorem managerDelegation (head authorized reported : Bool) :
    let sourceOK := head=false ∨ authorized=true
    let directReport := head=false → reported=true
    (sourceOK ∧ ¬directReport ↔ head=false ∧ reported=false) ∧
      (¬sourceOK ↔ head=true ∧ authorized=false) := by
  dsimp only
  grind

--@ 25359 25491 | E制履职违反构成足够撤免理由，D制相同后果写在含额外任命条款的一节，条内范围不宜互抄 | §§106、91，限经理下属，违反已归属本人，额外条款违反仅假设，未推实际撤免
theorem dutiesRemoval (duty otherD : Bool) :
    let e := duty=true
    let d := duty=true ∨ otherD=true
    (¬(d ↔ e) ↔ duty=false ∧ otherD=true) ∧ (e → d) := by
  dsimp only
  grind

--@ 25492 25360 | D与E均容直接询问而不容借询问下令，指示任免另禁，终局定罪才触发失位 | §§92、107，经理辖下，固定议员直接接触下属，刑罚及永久禁任的适用性另审
theorem councilDirection (inquiry directs personnel finalConviction : Bool) :
    let violation := inquiry=false ∨ directs=true ∨ personnel=true
    let vacant := violation ∧ finalConviction=true
    (inquiry=true ∧ vacant ↔ inquiry=true ∧ (directs=true ∨ personnel=true) ∧ finalConviction=true) ∧
      (finalConviction=false → ¬vacant) := by
  dsimp only
  grind

--@ 25493 25361 | D条列给付、募集、收受，E条列募集、收受，对固定政党捐款用途只给不募不收才改变列举命中 | §§92A、108，部门雇员直接行为，排除委员会代收，不审宪法效力及其他竞选法，不推可合法捐款
theorem contributionText (give solicit receive : Bool) :
    let d := give=true ∨ solicit=true ∨ receive=true
    let e := solicit=true ∨ receive=true
    (¬(d ↔ e) ↔ give=true ∧ solicit=false ∧ receive=false) := by
  dsimp only
  grind

--@ 25361 | E制非民选委员会为雇员竞选筹款不直接归责，但知悉或应知出资人利害且涉及本人职务事项另有限制 | §108，限非民选委员会替城市雇员竞选本市职位，非本人直接募集，事项涵盖当前或过去参与及职掌
theorem candidateCommittee (knows shouldKnow hasStake involved responsible : Bool) :
    let barred := (knows=true ∨ shouldKnow=true) ∧ hasStake=true ∧ (involved=true ∨ responsible=true)
    barred ∧ knows=false ↔ knows=false ∧ shouldKnow=true ∧ hasStake=true ∧ (involved=true ∨ responsible=true) := by
  dsimp only
  grind


abbrev selected (prior : Nat) (filed counted : Bool) : Prop :=
  50 ≤ prior + (if counted then 1 else 0) ∧ prior + (if filed then 1 else 0) ≤ 100

def kept (signA signB firstA : Bool) := signA && (!signB || firstA)

--@ 25364 25365 | 单份临界签名只有在四十九份独立认证时影响最低人数，只有在一百份时碰到旧法上限 | §§110、111，同一候选，原签名均真实合格，原表低于上限或恰达上限，额外签名按已提交计，重复仅不认证
theorem oneMore (base : Nat) :
    (selected base true true ∧ ¬selected base false false ↔ base=49) ∧
    (selected base false false ∧ ¬selected base true true ↔ base=100) ∧
    (selected base true true ∧ ¬selected base true false ↔ base=49) := by
  simp [selected]
  omega

--@ 25364 25365 | 对两张近线表同一选民多签，交换登记机关处理先后顺序时，列名结果对恰在至少一人另有四十九签时变化 | §§110、111，按处理而非签署先后，一名共同签署人，已提交原始总数各加一，非跨机关
theorem processingOrder (a b : Nat) :
    (¬((selected a true true ↔ selected a true false) ∧
       (selected b true false ↔ selected b true true))) ↔ a=49 ∨ b=49 := by
  simp [selected]
  omega

--@ 25364 25365 | 给定两人各四十九独立签名与一位可能的共同签署人，合法计入后达标等价于共同签名归属且不可能两人同时达标 | §§110、111，同一市议会选举，分别假设签或不签，违规双签仍按先处理者保留，其他人不重签
theorem jointCritical (sa sb firstA : Bool) :
    let a := kept sa sb firstA
    let b := kept sb sa (!firstA)
    (selected 49 sa a ↔ a=true) ∧ (selected 49 sb b ↔ b=true) ∧
      ¬(selected 49 sa a ∧ selected 49 sb b) := by
  cases sa <;> cases sb <;> cases firstA <;> decide

--@ 25364 25365 | 固定先处理顺序，可实现结果恰为除两人同时达标外的所有组合；若忽略跨候选重复签，独立审查会实现全部四种 | §§110、111，假设允许送审双签材料而非允许合法双签，后者为故意遗漏一个检查的假想程序
theorem jointImage (firstA a b : Bool) :
    ((∃ sa sb : Bool, (selected 49 sa (kept sa sb firstA) ↔ a=true) ∧
      (selected 49 sb (kept sb sa (!firstA)) ↔ b=true)) ↔ ¬(a=true ∧ b=true)) ∧
    (∃ sa sb : Bool, (selected 49 sa sa ↔ a=true) ∧ (selected 49 sb sb ↔ b=true)) := by
  cases firstA <;> cases a <;> cases b <;> decide

--@ 25365 | 双签事实固定，投件与处理先后相同恰使先交件近似器与先处理法在归属上相同 | §111，两人均提交同名签，无同刻，交件次序只有在行政程序确实保序时才是可靠代理
theorem orderProxy (submittedFirst actedFirst : Bool) :
    (kept true true submittedFirst = kept true true actedFirst ∧
     kept true true (!submittedFirst) = kept true true (!actedFirst)) ↔ submittedFirst=actedFirst := by
  cases submittedFirst <;> cases actedFirst <;> decide

--@ 25364 25365 | 若新版按认证至少五十且不另设上限，原来一百以内所有单人结论不变，即使重复导致有效份数减少 | §§110、111，对照St.2025 c.27 §1章程 §§7-7、7-8 字面，另加规则与章程时点独立核，固定两制其他要件
theorem capInert (filed valid : Nat) (_h : valid≤filed) :
    (¬((50≤valid ∧ filed≤100) ↔ 50≤valid) ↔ 100<filed ∧ 50≤valid) ∧
      (filed≤100 → ((50≤valid ∧ filed≤100) ↔ 50≤valid)) ∧
      (filed=101 ∧ valid=filed → 50≤valid ∧ ¬filed≤100) := by omega


--@ 25479 25495 25988 | D和E均转引选举定义，有选举委员会且事项在职掌内时，该事项的市书记称谓改指委员会，选民登记人称谓也包括它 | c.43 §§80、94及c.50 §1，机构权限外仍按本义，不推市书记全面免职
theorem officeSubstitution (commission withinScope : Bool) :
    let shifted := commission=true ∧ withinScope=true
    let clerkRetained := commission=false ∨ withinScope=false
    (shifted ↔ ¬clerkRetained) ∧ ¬(shifted ∧ clerkRetained) := by
  dsimp only
  grind

--@ 25364 25365 | 剑桥新旧章程对五十至一百原始签名范围内均保留先处理者，所有有效顺序、重复签、未重复签的单人列名结果相同 | §§110、111与St.2025 c.27 §1 §§7-7、7-8，以下限与重签规则为切片，原始总数至多一百，提前完成两套手续且合格，处理机关相同
theorem commonDomain (base : Nat) (signer other first : Bool) (h : base+(if signer then 1 else 0)≤100) :
    let used := kept signer other first
    let current := 50≤base+(if signer && (first || !other) then 1 else 0)
    (selected base signer used ↔ current) := by
  dsimp only
  cases signer <;> cases other <;> cases first <;> simp [selected, kept] at * <;> omega

--@ 25362 25381 | E与F常规市选均为奇数年十一月首周一后周二，F另规定区议员至少一百和名单党籍筛查 | §§109、126，按十一月日号，固定区席党内提名且其他程序全备，非独立提名
theorem novemberElection (year monday signatures : Nat) (otherParty : Bool) :
    let election := year%2=1 ∧ 1≤monday ∧ monday≤7
    let fEligible := election ∧ 100≤signatures ∧ otherParty=false
    (fEligible → 2≤monday+1 ∧ monday+1≤8) ∧
     (election ∧ ¬fEligible ↔ election ∧ (signatures≤99 ∨ otherParty=true)) := by
  dsimp only
  grind

--@ 25366 | 比例代表制两个机关须用颜色不同的选票，票内同一名次不可重复，不同票使用相同第一选择数字不犯票内规则 | §112，比较两张票各两名用数字且都选，合规只问指引与票色，不判废票
theorem rankBallot (rankA rankB rankC rankD : Nat) (distinctColor : Bool) :
    let directions := rankA≠rankB ∧ rankC≠rankD
    (directions ∧ distinctColor=true ∧ rankA=rankC ↔
     rankA=rankC ∧ rankA≠rankB ∧ rankA≠rankD ∧ distinctColor=true) := by
  dsimp only
  grind

--@ 25368 25367 | 分投票站计数顺序与机关计数顺序是两个维度，即使站别顺序外给，市议会仍在校董前 | §§113、114，假设旧c.54A §8的站别排序已合法沿用，仅演示文本交叉，站序外给且两机关各两站，无直接现行适用结论
theorem centralCount (c1 c2 s1 s2 : Nat) :
    let bodies := max c1 c2<min s1 s2
    let station := c1<c2 ∧ s1<s2
    (bodies ∧ station ↔ c1<c2 ∧ c2<s1 ∧ s1<s2) ∧
     (bodies → c1<s2) := by
  dsimp only
  omega

--@ 25370 25382 | E制兜底句限常规选举，F制写全体，且都排除不适用或相冲突的一般选举法 | §§116、127，假定有待考察的非常规事项，仅比较兜底句，不由沉默推无规则
theorem electionSavings (regular applicable conflict : Bool) :
    let e := regular=true ∧ applicable=true ∧ conflict=false
    let f := applicable=true ∧ conflict=false
    ¬(e ↔ f) ↔ regular=false ∧ applicable=true ∧ conflict=false := by
  dsimp only
  grind

--@ 25371 25372 25373 25398 | F制十条专章内的两年直选市长任期经前四十五节通则中的四年条款可变，普通任期仍从翌年一月首周一开始 | §§117至119、17C，下一常规选举起已合法更改才切换，排除特殊章程与候任
theorem mayorF (electionYear : Nat) (effectiveFour : Bool) :
    let start := electionYear+1
    let years := if effectiveFour then 4 else 2
    (117<119 ∧ 119≤117+10 ∧ 17≤45) ∧
     (start+years=electionYear+5 ↔ effectiveFour=true) ∧
     (start+years=electionYear+3 ↔ effectiveFour=false) := by
  dsimp only
  grind

--@ 25375 25454 | 同区数下B和F制席位配置恰在七区或十至十二区等同，八区和九区B制更多 | §§120、59，五至十二区，全市席取差额，两者均每区一席，无改组
theorem wardTotals (wards : Nat) (h : 5≤wards ∧ wards≤12) :
    let b := if wards≤7 then 11 else 15
    let f := if wards=5 then 7 else if wards=6 then 9 else if wards≤8 then 11 else if wards=9 then 13 else 15
    ((b=f ∧ b-wards=f-wards) ↔ wards=7 ∨ 10≤wards) ∧
     (8≤wards ∧ wards≤9 → f<b) := by
  dsimp only
  grind

--@ 25376 25455 | B与F制市长第二年空缺由议会选内部继任者，会议后三十日仍未选才转议长代行，非从空缺日起算 | §§121、59A，固定死亡、辞职或免职，常规两年制，已召会议，届满前未补，天数取整日
theorem mayorBF (noticeLag elapsed : Nat) :
    let b := noticeLag+30≤elapsed
    let f := 30≤elapsed-noticeLag
    (b ↔ f) ∧ (30≤elapsed ∧ ¬f ↔ 30≤elapsed ∧ elapsed<noticeLag+30) := by
  dsimp only
  omega

--@ 25377 25378 25448 | F制一般任命免议会确认，但文本只列特适证明，A制另有公认专家证明备选 | §§122、123、53，普通合格部门首长任满，市长已签、仅为市利益，比较证书形式，非资格优劣
theorem certificateF (expert fitted confirmed : Bool) :
    let planA := expert=true ∨ fitted=true
    let planF := fitted=true
    (planA ∧ ¬planF ∧ confirmed=false ↔ expert=true ∧ fitted=false ∧ confirmed=false) ∧
     (planF → planA) := by
  dsimp only
  grind

--@ 25379 25449 | A与F制普通撤职理由副本可交付或邮寄，书面答复本身不改变决定，须市长另作确定 | §§124、54，合法书面详细理由已备案，非校董州任或民选估价员，答复后另行改变为外给事实
theorem replyAF (delivered mailed replied revises : Bool) :
    let copy := delivered=true ∨ mailed=true
    let changes := replied=true ∧ revises=true
    copy ∧ replied=true ∧ ¬changes ↔ (delivered=true ∨ mailed=true) ∧ replied=true ∧ revises=false := by
  dsimp only
  grind

--@ 25380 25375 | F制否决后重过七、九、十一、十三、十五席分别至少五、六、八、九、十票 | §§125、120，按法定组成满额，非预算，已满退回后等待期，未计弃权争议
theorem overrideF (members yes : Nat) (h : members=7 ∨ members=9 ∨ members=11 ∨ members=13 ∨ members=15) :
    let needed := if members=7 then 5 else if members=9 then 6 else if members=11 then 8 else if members=13 then 9 else 10
    2*members≤3*yes ↔ needed≤yes := by
  dsimp only
  grind


--@ 25525 25527 | 自治章程路径存在时，传统改制程序须另有1966年11月8日后法律明确许可才不被排除 | c.43B §§2、18，仅改制与选法变更，旧章程序其他要件已齐，后法授权另证，不推既行方案失效
theorem homeRuleGate (legacy later allowed : Bool) :
    let available := legacy=true ∧ later=true ∧ allowed=true
    (legacy=true ∧ ¬available ↔ legacy=true ∧ (later=false ∨ allowed=false)) ∧
     (available → allowed=true) := by
  dsimp only
  grind

--@ 25503 25507 25525 | 特别法代议镇会改标准制要五个百分点请愿和至少九十日前，纵通过也受自治排他条限制 | c.43A §§1、2，c.43B §18，按至少理解，后法明确许可单列，固定合宪特别法既有镇，非新设
theorem townReplacement (registered signed lead yes no : Nat) (authorized : Bool) :
    let historic := registered≤20*signed ∧ lead≥90 ∧ no<yes
    let route := historic ∧ authorized=true
    historic ∧ ¬route ↔ registered≤20*signed ∧ lead≥90 ∧ no<yes ∧ authorized=false := by
  dsimp only
  grind

--@ 25508 25509 | 镇划分选区各至少四百登记人，代表数另按人口近似且须三的倍数，两个等人口等席区若合计恰二百四十则每档四十 | §§3、4，设恰两区等额，满额选举无并列，登记人与居民总数不能混作分母，排除c.54 §9A冲突
theorem precinctThirds (regA regB group : Nat) :
    let precincts := regA≥400 ∧ regB≥400
    let seats := 3*group+3*group=240
    (precincts ∧ seats → regA+regB≥800 ∧ group=40) ∧
      (regA+regB=800 → (precincts ↔ regA=400 ∧ regB=400)) := by
  dsimp only
  omega

--@ 25509 25510 | 代议镇会法定人数分母还包括依法列席的全镇成员，非成员虽可发言不能补足表决人数 | §§4、5，按二百四十名选举成员加章程成员，出席只计表决成员，临时组会与休会另论
theorem townQuorum (atLarge present speakers : Nat) :
    let full := 240+atLarge<2*present
    let expanded := 240+atLarge<2*(present+speakers)
    (expanded ∧ ¬full ↔ 2*present≤240+atLarge ∧ 240+atLarge<2*present+2*speakers) ∧
      (present=121 → (full ↔ atLarge≤1)) := by
  dsimp only
  omega

--@ 25511 | 一般镇提名须十名同区选民及书面同意，现任可提前通知，通知截止距选举至少三十一日 | §6，固定未采纳c.54 §103A且提名终点为选前十日，假设替代通知生效，单问日距
theorem townNomination (names paperLead noticeLead : Nat) (accepted incumbent : Bool) :
    let paper := 10≤names ∧ 10≤paperLead ∧ accepted=true
    let notice := incumbent=true ∧ 10+21≤noticeLead
    notice ∧ ¬paper ↔ incumbent=true ∧ 31≤noticeLead ∧
      (names≤9 ∨ paperLead≤9 ∨ accepted=false) := by
  dsimp only
  grind

--@ 25512 25513 | 镇会主持到期须由选区登记人选一或三年，空缺补任或缺席临代可由镇会成员决定 | §§7、8，任期届满、空缺、临缺分开，其他特别法排除
theorem moderatorElection (years : Nat) (vacancy absent : Bool) :
    let memberRoute := vacancy=true ∨ absent=true
    let regular := vacancy=false ∧ absent=false ∧ (years=1 ∨ years=3)
    (regular ↔ ¬memberRoute ∧ (years=1 ∨ years=3)) ∧
      (years=2 → ¬regular) := by
  dsimp only
  grind

--@ 25504 | 二万美元特别拨款在七个计入日内三个百分点请愿可复决，推翻还须多数且至少全体五分之一投反对 | §10，排除星期日假日后计日，只此触发，答票为赞成原案和反对原案，投票手续齐
theorem townReversal (amount day registered signers against : Nat) (majorityNo : Bool) :
    let submitted := amount≥20000 ∧ day≤7 ∧ 3*registered≤100*signers
    let reversed := submitted ∧ majorityNo=true ∧ registered≤5*against
    submitted ∧ ¬reversed ↔ submitted ∧ (majorityNo=false ∨ 5*against<registered) := by
  dsimp only
  grind

--@ 25505 25506 | 代议镇会一般与开放镇会同效，涉及存续或实质变制时不得缺少全镇表决而最终约束 | §§11、12，会议本身合法，另核最终效力必要条件，未推全镇表决已足
theorem townCommitment (existence substantial townVote checklist : Bool) :
    let limited := existence=true ∨ substantial=true
    let passes := limited → townVote=true ∧ checklist=true
    ¬passes ↔ (existence=true ∨ substantial=true) ∧ (townVote=false ∨ checklist=false) := by
  dsimp only
  grind

--@ 25515 25523 | 同职异名登记机关同样适用送件规则，有办公地应送该处，未设才改送书记办公室 | c.43B §§1、16，已确定法定或同职机关，职能为登记，送件仅计两指定办公室
theorem homeRuleDelivery (named equivalent office toBoard toClerk : Bool) :
    let covered := named=true ∨ equivalent=true
    let delivered := covered ∧ (if office then toBoard else toClerk)=true
    delivered ∧ toClerk=true ∧ toBoard=false ↔ covered ∧ office=false ∧ toClerk=true ∧ toBoard=false := by
  dsimp only
  grind

--@ 25529 25522 | 自治章程采纳或全面修订须有十五个百分点有效签名，非同时提交的表单仍须逐页合文、无政治标识 | §§3、15，按前次州选登记人数，甲乙两页、均已有效认证，完成通知已发
theorem charterFiling (registered a b : Nat) (headingA headingB party : Bool) :
    let number := 15*registered≤100*(a+b)
    let form := headingA=true ∧ headingB=true ∧ party=false
    (number ∧ ¬(number ∧ form) ↔ 3*registered≤20*(a+b) ∧
     (headingA=false ∨ headingB=false ∨ party=true)) := by
  dsimp only
  grind

--@ 25529 25530 | 合格签名认证后命令在三十日内作出，六十日后首选举与未按时作令九十日后首选举在拖到第三十日时等同 | §§3、4，以收到足额认证为零点，核名十日另计，仅证明时间上有资格的选举日集合
theorem petitionSequence (issued election : Nat) :
    let timely := issued≤30
    let normal := issued+60≤election
    let fallback := 90≤election
    (timely → (fallback → normal)) ∧
     (issued=30 → (normal ↔ fallback)) ∧ (normal ∧ ¬fallback → issued<30) := by
  dsimp only
  omega

--@ 25531 25534 | 一万二与五万人改变章程委员提名签名和法定初始拨款，六千仅提升签名，十万再双升 | §§5、8(b)，限镇，签名按人口档，财政官二十日内应记入金额，未计额外拨款
theorem charterPopulation (pop : Nat) :
    let names := if pop<6000 then 10 else if pop<12000 then 25 else if pop<50000 then 50 else if pop<100000 then 100 else 200
    let funds := if pop<12000 then 2000 else if pop<50000 then 5000 else if pop<100000 then 7500 else 10000
    (names=25 ∧ funds=2000 ↔ 6000≤pop ∧ pop<12000) ∧
     (names≥50 ↔ funds≥5000) ∧ (names=200 ↔ funds=10000) := by
  dsimp only
  grind

--@ 25532 25533 | 自治章程委员会九人，原提案多数通过才宣布当选，缺额从剩余人数取多数，单缺时五票、双缺时四票 | §§6、7，固定九人当选后有一或两缺，受补人登记合格，合法召集无其他障碍
theorem commissionVacancy (vacancies yes : Nat) (majority : Bool) :
    let fill := majority=true ∧ 9-vacancies<2*yes
    (vacancies=1 → (fill ↔ majority=true ∧ 5≤yes)) ∧
     (vacancies=2 → (fill ↔ majority=true ∧ 4≤yes)) := by
  dsimp only
  grind

--@ 25535 | 首次听证须四十五日内召开，公告提前十日使最晚公告点为第三十五日，复会不重启 | §9(a)(d)，首次公告和听证均自选举日起非负整日，固定本地合法报纸，不核另一次初报听证
theorem commissionHearings (published hearing : Nat) :
    let pass := hearing≤45 ∧ published+10≤hearing
    (pass → published≤35) ∧
     (published=35 → (pass ↔ hearing=45)) := by
  dsimp only
  omega

--@ 25516 25520 | 一般章程修正市议会按出席投票者三分之二并获市长同意，改变列举主要机关组成任期等仍须章程委员会，条例不能替代 | §§10(a)、13，市有民选行政首长，已记名，限定职权事项，自治章程有效，不问特别立法
theorem reservedAmendment (cast yes : Nat) (concur reserved : Bool) :
    let votes := 2*cast≤3*yes ∧ concur=true
    let amend := votes ∧ reserved=false
    (votes ∧ ¬amend ↔ votes ∧ reserved=true) ∧
      (reserved=true → ¬amend) := by
  dsimp only
  grind

--@ 25517 | 两项均通过，互为替代时只生效高票方案，不互为替代时低票案只有相冲突部分让位 | §11，票数严格有别，低票方案含待考察可分条款，已到指定生效日，不处理平票或多案循环
theorem partialOverride (alternative conflicts : Bool) :
    let keepLosingText := !(alternative || conflicts)
    let discardEntire := !alternative && conflicts
    (keepLosingText=true ↔ alternative=false ∧ conflicts=false) ∧
      (alternative=false → (keepLosingText=false ↔ discardEntire=true)) := by
  dsimp only
  grind

--@ 25518 | 自治章程重印最多隔十年，售价上限仅纸印装订与实际寄费，超成本但未超含邮上限必须有寄费 | §12，固定选民索取，费用已由书记核定，未计无权附加费
theorem charterPrint (years base postage price : Nat) :
    let pass := years≤10 ∧ price≤base+postage
    (pass ∧ base<price → 0<postage) ∧ (pass ∧ postage=0 → price≤base) := by
  dsimp only
  omega

--@ 25521 | 十名选民程序审查须三十日内，程序错误还须实质影响，错过与不足人数任一可使本次请求不够 | §14(3)，假设别无及时合格请求，批准选举为起点，审查与实体无效分开，不问其他救济
theorem processReview (names elapsed : Nat) (material : Bool) :
    let review := names≥10 ∧ elapsed≤30
    let possible := review ∧ material=true
    (¬review ↔ names≤9 ∨ elapsed≥31) ∧
      (review ∧ ¬possible ↔ review ∧ material=false) := by
  dsimp only
  grind

--@ 25524 | 选举法第50至57章适当补充，54章55至58节明排，冲突时本章优先 | §17，假设一般市镇选举条本来适切，仅比编号与冲突门槛
theorem conflictPriority (ch sec : Nat) (conflict : Bool) :
    let other := 50≤ch ∧ ch≤57
    let excluded := ch=54 ∧ 55≤sec ∧ sec≤58
    let applied := other ∧ ¬excluded ∧ conflict=false
    (ch=54 → (applied ↔ (sec<55 ∨ 58<sec) ∧ conflict=false)) ∧
     (conflict=true → ¬applied) := by
  dsimp only
  grind

--@ 25526 | 1966年11月8日后合格个别特别法可由当地章程程序修改或废止，特别法排除不阻立法机关另行依法修法 | §19，仅合宪特定特别法，假设其他程序具备，比较当地与州路径
theorem specificCharter (later particular reserved legislature : Bool) :
    let charter := later=true ∧ particular=true ∧ reserved=false
    let state := later=true ∧ particular=true ∧ legislature=true
    state ∧ ¬charter ↔ later=true ∧ particular=true ∧ legislature=true ∧ reserved=true := by
  dsimp only
  grind

--@ 25528 | 自治章程所定多成员机关必须为奇数，民选任期至多五年；若要求完全等额交错，偶数种任期不可能均分 | §20(c)(d)，全员民选，初次按各年同数仅作严格化对照，原文尽可能交错，不等于强制均分
theorem oddBody (members term : Nat) :
    (members%2=1 ∧ 1≤term ∧ term≤5 ∧ members%term=0) →
      (term=1 ∨ term=3 ∨ term=5) := by
  rintro ⟨h, h1, h2, h3⟩
  by_cases h4 : term=2
  · subst term
    omega
  by_cases h5 : term=4
  · subst term
    omega
  omega


--@ 25543 25537 | 机构合并包括部门和分支，被转人员不得减薪减权，因重组裁减须靠自然流减或改派 | c.43C §§2、10，适格现职，既有待遇同口径，只问重组所致转任与裁减，不推旧职保留
theorem consolidationRights (prior after : Nat) (division impairment dismissed : Bool) :
    let transfer := division=true ∧ prior≤after ∧ impairment=false
    let passed := transfer ∧ dismissed=false
    division=true ∧ ¬passed ↔ division=true ∧ (after<prior ∨ impairment=true ∨ dismissed=true) := by
  dsimp only
  grind

--@ 25544 25541 | 一般采纳路径的城市人口上限与另列不受本章限制的多数路径分离，镇另须年会 | §§3、14，后条按任何市镇字面解，固定多数达标，比较适用范围不推已采纳
theorem optionalPath (population : Nat) (city annual : Bool) :
    let ordinary := city=false ∨ population<150000
    let direct := city=true ∨ annual=true
    (direct ∧ ¬ordinary ↔ city=true ∧ 150000≤population) ∧
     (ordinary ∧ ¬direct ↔ city=false ∧ annual=false) := by
  dsimp only
  grind

--@ 25545 25546 25547 25548 | 市议会直接提交与选民请愿共享选举时间门槛，签名十分之一和适用摘要是请愿的附加关 | §§4至7，适格市，直接路径假设有效命令等同请愿后命令，非逾期九十日后备路线
theorem optionalForm (voters signatures lead : Nat) (template summary : Bool) :
    let petition := voters≤10*signatures ∧ template=true ∧ summary=true
    let sameClock := 60≤lead
    sameClock ∧ ¬(sameClock ∧ petition) ↔ 60≤lead ∧
      (10*signatures<voters ∨ template=false ∨ summary=false) := by
  dsimp only
  grind

--@ 25538 25539 25540 | 三类合并部门主任任期均三至五年，财政主任不得兼会计与库款两组，发展部门不得纳入住房机关，检查部门兼管只限检查时 | §§11至13，比较同一期限三套合法机构配置，财政假定已兼会计，检查假定保留旧机关，第三项仅核行政控制边界
theorem directors (term : Nat) (cash housing unrelated : Bool) :
    let duration := 3≤term ∧ term≤5
    let finance := duration ∧ cash=false
    let development := duration ∧ housing=false
    let inspections := duration ∧ unrelated=false
    duration ∧ ¬(finance ∧ development ∧ inspections) ↔ duration ∧
      (cash=true ∨ housing=true ∨ unrelated=true) := by
  dsimp only
  grind

--@ 25542 | 合并部门可参加联合履约，若按指明的政府间协议路径仍受二十五年上界与地方授权 | §15转c.40 §4A，本批rights59已定位§4A，不在此重复关联，假设普通服务无其他协议依据
theorem sharedDepartment (term : Nat) (joined authorized : Bool) :
    let route := joined=true ∧ authorized=true ∧ term≤25
    (joined=true ∧ ¬route ↔ joined=true ∧ (authorized=false ∨ term≥26)) := by
  dsimp only
  grind

--@ 25551 13552 13555 | 优先发展地走自愿采纳，市议会须多数且各地块有业主书面授权，合规混用地块不单因混用出局 | c.43D §1、400 CMR 2.02、2.05(1)(2)，适格两地块商住混合，面积及其余法定条件固定，非必然获指定
theorem priorityOption (council votes : Nat) (ownerA ownerB : Bool) :
    let accepted := council<2*votes
    let candidate := accepted ∧ ownerA=true ∧ ownerB=true
    (accepted ∧ ¬candidate ↔ accepted ∧ (ownerA=false ∨ ownerB=false)) ∧
     (candidate → votes>0) := by
  dsimp only
  grind

--@ 25560 25561 13555 | 具备五万平方英尺资格且有交通便利等偏好因素，不抵敏感资源或显著洪险排除 | §§2、3及2.05，按申请资格而非已指定定义，固定其他条件，偏好本身不是强制资格
theorem sitePreference (area : Nat) (transit sensitive flood : Bool) :
    let threshold := area≥50000
    let preferred := transit=true
    let barred := sensitive=true ∨ flood=true
    let gate := threshold ∧ ¬barred
    (threshold ∧ preferred ∧ ¬gate ↔ 50000≤area ∧ transit=true ∧ barred) ∧
     (area=50000 ∧ ¬preferred ∧ ¬barred → gate) := by
  dsimp only
  grind

--@ 13554 13556 | 例外第二次援助要此前至少一个成功许可项目、不可预见需要及委员会与秘书批准，六人出席不等同批准 | 400 CMR 2.04、2.06，已获拨款预算，假定特别情形，其余申请材料合法，不认定仍在受理
theorem secondGrant (present prior : Nat) (needed board secretary : Bool) :
    let allow := 6≤present ∧ prior≥1 ∧ needed=true ∧ board=true ∧ secretary=true
    (allow → present≥6 ∧ prior>0) ∧
     (present=6 ∧ prior=1 → (allow ↔ needed=true ∧ board=true ∧ secretary=true)) := by
  dsimp only
  grind

--@ 25562 13557 | 采纳后需在一百二十日完成联络员和完整性程序，采纳时点依援助支票背书或未获援助填表区分 | §4和2.07，已完成当地采纳表决，假定监管采纳日由适用文件确定，起算次日，其他准备事项已完成
theorem phaseClock (endorsement form contact procedure : Nat) (assistance : Bool) :
    let accepted := if assistance then endorsement else form
    let done := contact≤accepted+120 ∧ procedure≤accepted+120
    (done ↔ max contact procedure≤accepted+120) ∧
     (endorsement=form → (done ↔ max contact procedure≤form+120)) := by
  dsimp only
  grind

--@ 13558 13559 25563 | 二十工作日未通知即视为完整，规章另为无通知给出一百八十日时钟，与实际通知分支应区分 | 2.08(1)、2.09(1)及§5(a)，无延期，工作日末换算成自然日外给，及时完整通知同日签发寄出，非通知不全
theorem noticeSilence (limit sent : Nat) (timely : Bool) :
    let trigger := if timely then sent else limit
    let expiry := trigger+180
    (timely=false → expiry=limit+180) ∧
     (expiry≠sent+180 ↔ timely=false ∧ sent≠limit) := by
  dsimp only
  grind

--@ 25563 25567 13559 | 遗漏许可发现日至少第一百五十日和首一百五十日内，单独据此延三十日的两个许可窗口仅第一百五十日相交 | §§5(c)、9 与 400 CMR 2.09(2)，已确认原未识别许可，发现日为完整通知后日号一至一百八十，正延期，无其他理由
theorem oppositeWindows (day extra : Nat) :
    let statute := 150≤day ∧ extra≤30
    let regulation := day≤150 ∧ extra≤30
    (statute ∧ regulation ↔ day=150 ∧ extra≤30) ∧
      (¬(statute ↔ regulation) ↔ day≠150 ∧ extra≤30) ∧
      (statute ∧ ¬regulation ↔ 151≤day ∧ extra≤30) := by
  dsimp only
  omega

--@ 25567 13559 25565 25566 | 假定主管一有该项权限即延三十日，仅迟于一百八十且不迟于二百一十日的决定会使两种逾期推定分离 | §§7至9及2.09(2)，比较另一既在审许可，无额外延期或暂停，同一完整通知；三项排除事实已合并为布尔量，是否延长是情境参数
theorem extensionEffect (found action : Nat) (exercise exceptionCase : Bool) :
    let a := if exercise=true ∧ 150≤found then 210 else 180
    let b := if exercise=true ∧ found≤150 then 210 else 180
    let ga := exceptionCase=false ∧ a<action
    let gb := exceptionCase=false ∧ b<action
    ¬(ga ↔ gb) ↔ exercise=true ∧ exceptionCase=false ∧ found≠150 ∧ 180<action ∧ action≤210 := by
  dsimp only
  grind

--@ 25563 25567 | 非听证新许可完成申请后三十日与已有许可最迟期限取较晚，若仍用一百八十日则一百五十日后收齐才延后 | §§5(c)、9，行动日单列，无一般延期、最迟原定180，收齐日可能晚于发现日，未把特别行动日等同总体延期
theorem unidentifiedAction (complete : Nat) :
    let action := max (complete+30) 180
    (action>180 ↔ complete>150) ∧
      (action=180 ↔ complete≤150) ∧ (complete≤180 → action≤210) := by
  dsimp only
  omega

--@ 25564 25560 | 技术组咨询暂停期限但不构成最终决定，分区上诉委员会成员不得进入审查组 | §§2、6，已设置咨询机制，合格问题，完整使用期间无其他重叠暂停，假定日数即暂停量
theorem advisoryToll (duration decision : Nat) (zoning : Bool) :
    let valid := duration≤30 ∧ zoning=false
    let saved := 180<decision ∧ decision≤180+duration
    (valid ∧ saved → 0<duration ∧ decision≤210) ∧ (zoning=true → ¬valid) := by
  dsimp only
  grind

--@ 13561 25566 | 不完整且经及时通知后逾九十日未补、误导申请、重大变动影响信息分别阻断推定许可 | 2.11(3)、§8，按规章九十日具体化及时回应，错误等均已有主管认定，排除复审推翻，期限另已届
theorem silenceBlockers (responseDay : Nat) (notice incomplete misleading changed : Bool) :
    let silence := notice=true ∧ incomplete=true ∧ 90<responseDay
    let blocked := silence ∨ misleading=true ∨ changed=true
    (blocked ∧ misleading=false ∧ changed=false ↔
     notice=true ∧ incomplete=true ∧ 91≤responseDay ∧ misleading=false ∧ changed=false) ∧
     (responseDay=90 → (blocked ↔ misleading=true ∨ changed=true)) := by
  dsimp only
  grind

--@ 13553 13561 25565 | 超期后十四日宣誓书须涵盖所有程序方及听证应通知人，未发言的三百英尺内邻地之邻仍可能应收件 | 2.03、2.11(1)及§7，单个待查者为税册所列邻地之邻，非其他当然类别，已证明逾期，其他附件和邮寄完备
theorem grantNotice (distance day : Nat) (participated sent : Bool) :
    let recipient := participated=true ∨ distance≤300
    let valid := day≤14 ∧ (recipient → sent=true)
    day≤14 ∧ participated=false ∧ ¬valid ↔ day≤14 ∧ participated=false ∧ distance≤300 ∧ sent=false := by
  dsimp only
  grind

--@ 25567 13562 | 受区域委员会审查时，收件与转介日若不同会改变暂停时长；委员会拒绝后法定逾期批准不适用 | §9、2.12，有权限且行使转介，仅算两时点到完成的间隔，按同一日历，拒绝并收到通知时终止
theorem regionalDenial (receipt referral completed : Nat) (denied : Bool) (h : receipt≤referral ∧ referral≤completed) :
    let stat := completed-receipt
    let rule := completed-referral
    let active := if denied then none else some stat
    (stat=rule ↔ receipt=referral) ∧
      (active=some (rule+(referral-receipt)) ↔ denied=false) ∧ (active=none ↔ denied=true) := by
  dsimp only
  cases denied <;> simp <;> omega

--@ 25552 13563 | 单项书面决定起二十日与末次决定或审查期较晚者加二十日的截止仅在单项已经最迟且不早于审查届满时重合 | §10(a)(b)、2.13(1)(2)，固定同一申请已决定，排除湿地另行救济，期满含延期，按规章自然日。仅比较截止不推互斥适用
theorem appealOverlap (written last expiry : Nat) (h : written≤last) :
    let special := max last expiry+20
    let general := written+20
    (special=general ↔ written=last ∧ expiry≤written) ∧
     (special>general ↔ written<last ∨ written<expiry) := by
  dsimp only
  omega

--@ 25553 13560 | 普通变更申请第一次答复与补件答复各二十工作日，后一次还要求认证邮件 | §11(c)和2.10，第一次合法要求补件，第二次尚非实质变更，输入各自工作日
theorem modificationReplies (first latter : Nat) (certified : Bool) :
    let times := first≤20 ∧ latter≤20
    let notice := times ∧ certified=true
    (times ∧ ¬notice ↔ max first latter≤20 ∧ certified=false) ∧
      (notice → first+latter≤40) := by
  dsimp only
  grind

--@ 25553 13564 | 产权继受的自动移转在法条依地方或州法例外、规章依许可明示条件，两者仅一方具备即产生文本差 | §11(a)、2.14(1)，未判许可条款本身是否依据地方或州法，两个判断各自独立提取
theorem permitTransfer (localRule stateRule express : Bool) :
    let statute := localRule=true ∨ stateRule=true
    let permit := express=true
    ¬(statute ↔ permit) ↔
     ((localRule=true ∨ stateRule=true) ∧ express=false) ∨ (localRule=false ∧ stateRule=false ∧ express=true) := by
  dsimp only
  grind

--@ 25554 13565 | 已采纳且含优先地块仍须适用时符合多户分区，仅读规章一般优先句会漏掉这一门槛 | §12、2.15，限定列举的财政援助而非每一技术服务，优先考虑不等于获奖
theorem priorityGrant (adopted site applicable compliant : Bool) :
    let old := adopted=true
    let current := old ∧ site=true ∧ (applicable=true → compliant=true)
    old ∧ site=true ∧ ¬current ↔ adopted=true ∧ site=true ∧ applicable=true ∧ compliant=false := by
  dsimp only
  grind

--@ 25556 13566 | 州层面120日与地方180日并行，同起点仅州因未补文件暂停时，超过六十日才改变最迟完成日 | §14与2.16，限定同日完成性认定且仅州计暂停，时点以首日统一，未推地方时钟不受其他延长
theorem parallelReview (toll : Nat) :
    let joint := max 180 (120+toll)
    (joint=180 ↔ toll≤60) ∧ (joint>180 ↔ 60<toll) := by
  dsimp only
  omega


--@ 25364 25365 | 各自只看自己提交的签名，联合达标向量失真当且仅当双签且后处理者原有四十九票 | §§110、111，无其他无效或交叠，任一方在无效前以提交数测试上限，非对实际操作的指控
theorem individualScreenError (priorA priorB : Nat) (sa sb firstA : Bool) :
    let realA := selected priorA sa (kept sa sb firstA)
    let realB := selected priorB sb (kept sb sa (!firstA))
    ¬((realA ↔ selected priorA sa sa) ∧ (realB ↔ selected priorB sb sb)) ↔
      sa=true ∧ sb=true ∧ ((firstA=true ∧ priorB=49) ∨ (firstA=false ∧ priorA=49)) := by
  dsimp only
  cases sa <;> cases sb <;> cases firstA <;> simp [selected, kept] <;> omega


--@ 25576 25592 | 普通三分之二债务表决在镇按出席且投票者计算，在一院制市按全员并核章程市长批准，弃权可分离结果 | c.44 §§1、2，普通非波士顿，有法定人数且已记名，无特别法或额外限制，市章程要求批准
theorem debtVote (members cast votes : Nat) (approved : Bool) (h : cast≤members) :
    let townPass := 2*cast≤3*votes
    let cityPass := 2*members≤3*votes ∧ approved=true
    (cityPass → townPass) ∧ (townPass ∧ ¬cityPass ↔
     2*cast≤3*votes ∧ ((cast<members ∧ 3*votes<2*members) ∨ approved=false)) := by
  dsimp only
  grind

--@ 25615 25577 | 扣偿债基金后若教育设施无建设补助且已依税限排除表决，学校债不计，恰在跨越普通百分之五界时改变无批文结果 | §§3、10，非波士顿，被减项不交叠，已有负债不超5%，等值估价，未获监督委员会批准
theorem schoolDebt (gross fund school valuation : Nat) (grant exclusion : Bool) :
    let base := gross-fund
    let counted := if grant=false ∧ exclusion=true then base else base+school
    20*counted≤valuation ∧ valuation<20*(base+school) ↔
      grant=false ∧ exclusion=true ∧ 20*base≤valuation ∧ valuation<20*(base+school) := by
  dsimp only
  grind

--@ 25692 25577 | 市镇普通资产借款在5%至10%超额段须另批，未满五年使用期或借得过长时批准无效 | §7(1)、§10，无替代寿命指引，余额为借后应计总额，未计例外，已足表决，按整年
theorem assetLimit (debt valuation term life : Nat) (board : Bool) :
    let ok := 5≤life ∧ term≤life ∧ term≤30
    let extended := ok ∧ (20*debt≤valuation ∨ board=true ∧ 10*debt≤valuation)
    extended ∧ ¬(ok ∧ 20*debt≤valuation) ↔
      ok ∧ board=true ∧ 10*debt≤valuation ∧ valuation<20*debt := by
  dsimp only
  grind

--@ 25692 25697 25701 | 专项区三分之二表决不能使欠缺支出权限合法，普通资产至少五年寿命与所列临时款另限期 | §9及§7(1)、§8(1)，适格区，令期分别限普通资产不另延及两年§6A补助票据，其余审批和金额合规
theorem districtBorrowing (cast votes life term : Nat) (power : Bool) :
    let route := 2*cast≤3*votes ∧ power=true
    let fixedAsset := route ∧ life≥5 ∧ term≤life ∧ term≤30
    let temporary := route ∧ term≤2
    (temporary ∧ ¬fixedAsset ↔ route ∧ term≤2 ∧ life<5) ∧
     (fixedAsset ∧ ¬temporary ↔ fixedAsset ∧ term≥3) := by
  dsimp only
  grind

--@ 25631 25576 | 镇当年预收票据面额上限取前财政年度三项合计与合理需要孰低，卖资产收入不是税收，不增加该上限 | §§4、1，非专项区，前两项合并，已核现金流与同意，日期另核。比较误把资产处置并入的算法
theorem revenueNote (taxExcise state cash sale notes : Nat) :
    let proper := min (taxExcise+state) cash
    let inflated := min (taxExcise+state+sale) cash
    (notes≤inflated ∧ proper<notes ↔
      taxExcise+state<notes ∧ notes≤taxExcise+state+sale ∧ notes≤cash) ∧
     (proper=inflated ↔ sale=0 ∨ cash≤taxExcise+state) := by
  dsimp only
  omega

--@ 25678 25697 | 道路费用临时票据经事先同意或资金证明且不超两年，专条过半与限额外一般三分之二比较仅在中段不同 | §6、§8(1)，镇已先负担合格费用，仅保留两个门槛测试，不裁判须否累积两种表决
theorem gradeCrossing (cast yes years : Nat) (agreed certified : Bool) :
    let ready := (agreed=true ∨ certified=true) ∧ years≤2
    let special := ready ∧ cast<2*yes
    let both := special ∧ 2*cast≤3*yes
    special ∧ ¬both ↔ ready ∧ cast<2*yes ∧ 3*yes<2*cast := by
  dsimp only
  grind

--@ 25691 25578 | 五年可借用途的拨款预支有独立再融资文字，仍须书面证明可得款至少等额，不能只套一般禁令 | §6A与§11，已拨款、同意及签批，票据初次两年内，不依§17。仅标出特则可用性，不推全部再融资有效
theorem grantRefund (life face entitlement : Nat) (written : Bool) :
    let ordinaryBar := face>0
    let exceptionPath := 5≤life ∧ written=true ∧ face≤entitlement
    (ordinaryBar ∧ exceptionPath ↔ written=true ∧ 5≤life ∧ 1≤face ∧ face≤entitlement) ∧
     (ordinaryBar ∧ 5≤life ∧ written=true ∧ ¬exceptionPath → entitlement<face) := by
  dsimp only
  grind

--@ 25699 25700 25590 | 存款机构倒闭替代款与征地获偿票据都可不占债限，八年与两年界不同，后者另免逐年偿付，均不能见票即付 | §§8B、8C、19，普通适用表决和资金用途已达标，第一项假定有逐年清偿，无其他特别法。金额和征地拨款已核
theorem outsideNotes (years : Nat) (demand agreed : Bool) :
    let deposit := demand=false ∧ years≤8
    let land := demand=false ∧ years≤2 ∧ agreed=true
    (land → deposit) ∧ (deposit ∧ ¬land ↔ demand=false ∧ years≤8 ∧ (agreed=false ∨ years>2)) := by
  dsimp only
  grind

--@ 25698 25422 | 采纳市合格债务令二十日内抗议签名取一万二或百分之十二孰低，较普通比例门槛仅十万登记以上可放宽 | §8A，已核§7、§8排除清单，按c.43 §38完成提交手续，同一登记人数。只比较签名门槛，时点为本会令本应生效后
theorem debtPetition (registered sign day : Nat) :
    let shorter := day≤20 ∧ (sign≥12000 ∨ 100*sign≥12*registered)
    let percent := day≤20 ∧ 100*sign≥12*registered
    (shorter ∧ ¬percent ↔ day≤20 ∧ sign≥12000 ∧ 100*sign<12*registered) ∧
      (shorter ∧ ¬percent → registered>100000) := by
  dsimp only
  omega

--@ 25581 25582 | 特别法授权而表决未列逐年偿还额或期限不独免债，专项区亦在专条内，发行仍须其他合规 | §§14、15，已依法负债，用途合法，单核有无因遗漏而免责，普通责任不因本条推定新产生
theorem specialLiability (district special omitted compliance : Bool) :
    let preserved := district=false ∨ special=true
    let issuePath := special=true ∧ compliance=true
    (omitted=true ∧ preserved ∧ ¬issuePath ↔ omitted=true ∧
      ((district=false ∧ special=false) ∨ (special=true ∧ compliance=false))) ∧
      (district=true ∧ preserved → special=true) := by
  dsimp only
  grind

--@ 25583 25584 25585 | 镇债券副署过半与至少一手签分立，注册替换债可由受托银行手签满足，印刷印章不替代签字 | §§16、16A、16B，其他法定签字皆有授权传真，假设要求印章，专测替换债银行手签，非替换时题设无其他获准手签
theorem bondSignature (board signed : Nat) (manual replacement bank printed impressed : Bool) :
    let countersigned := board<2*signed
    let ordinary := countersigned ∧ manual=true
    let enough := countersigned ∧ (manual=true ∨ replacement=true ∧ bank=true)
    (enough ∧ ¬ordinary ↔ board<2*signed ∧ manual=false ∧ replacement=true ∧ bank=true) ∧
     (manual=false ∧ bank=false → ¬enough) ∧
      ((enough ∧ (printed=true ∨ impressed=true)) ∧ ¬(enough ∧ impressed=true) ↔
        enough ∧ printed=true ∧ impressed=false) := by
  dsimp only
  grind

--@ 25583 25589 25587 | 两年内过桥票据经相应同意可低于一般面值百分之九十八，折价作预付利息 | §§16、17、18，面额固定10000，初始发行，按整月；无额外折价权限，普通路径只核一般底价，已定折价适当
theorem discountBridge (months price : Nat) (approval : Bool) :
    let interest := 10000-price
    let bridge := months≤24 ∧ approval=true
    (bridge ∧ price<9800 ↔ months≤24 ∧ approval=true ∧ 200<interest) ∧
      (bridge ∧ price=9800 → interest=200) := by
  dsimp only
  grind

--@ 25591 | 财政困难经认证后州付款限额为当下及本年度预计支付合计，截止取收证后三日与到期前一工作日孰晚 | §19A，已完成调查与证明，工作日回推日期外给，用同一日历日号，未处理跨年余额
theorem intercept (received before due present expected : Nat) :
    let byDate := max (received+3) before
    let amount := min due (present+expected)
    (byDate=before ∧ amount=due ↔ received+3≤before ∧ due≤present+expected) ∧
      (due>present+expected → due-amount=due-(present+expected)) := by
  dsimp only
  omega

--@ 25593 25594 | 串行债项同财政年发行偿付垫款与项目完成后余额处置另核，小额还债获行政长官批准不抵跨年问题 | §§20、20A，已合法从收入垫款，完成后仍有余额，取普通小额路径与有足够年限另案拨款路径
theorem serialAdvance (advanceYear issueYear balance term other : Nat) (chief : Bool) :
    let timely := advanceYear=issueYear
    let small := balance≤50000 ∧ chief=true
    let redirect := term≤other
    timely ∧ small ∧ ¬redirect ↔ advanceYear=issueYear ∧ balance≤50000 ∧ chief=true ∧ other<term := by
  dsimp only
  grind

--@ 25595 25596 | 已约定提前赎回，资金不足时只有合格置换路径独立通过，置换债不可延长原法定期限 | §§21、21A，已拨且可用资金，溢价及应计息合并。其他审批均具备，置换授权外给
theorem redemption (principal addOn money remaining term : Nat) (approved : Bool) :
    let cash := principal+addOn≤money
    let call := cash ∨ approved=true ∧ term≤remaining
    (call ∧ ¬cash ↔ money<principal+addOn ∧ approved=true ∧ term≤remaining) ∧
     (addOn>0 ∧ principal=money → (call ↔ approved=true ∧ term≤remaining)) := by
  dsimp only
  grind

--@ 25596 25403 25406 | 普通路径禁同日终决且须提前公示，市议会合格置换债令可一会终决且免公示与复决 | §21A对照c.43 §§20、23，限定通常受两关的非紧急条例形式及有效置换债议决，余表决已核
theorem refinancePassage (gap lead : Nat) (eligible : Bool) :
    let baseline := gap>0 ∧ lead≥10
    let special := eligible=true ∨ baseline
    special ∧ ¬baseline ↔ eligible=true ∧ (gap=0 ∨ lead≤9) := by
  dsimp only
  grind

--@ 25597 25641 | 普通新设偿债基金禁令对合格税收抵免债独立信托有例外，只可服务对应本息与溢价 | §§21B、47，已适法指定，不以特殊投资期限一般化，固定普通新债非存续基金
theorem specialFund (principal premium accrued spend : Nat) (related : Bool) :
    let sole := related=true ∧ spend≤principal+premium+accrued
    let principalOnly := related=true ∧ spend≤principal
    sole ∧ ¬principalOnly ↔ related=true ∧ principal<spend ∧ spend≤principal+premium+accrued := by
  dsimp only
  grind

--@ 25598 | 租购须推荐和三分之二，期限不超寿命，第一财政年拨款是特别约束力的另一前提 | §21C，适格财产，立法机关票数分母已核，仅问本条权限和拟制效力
theorem leasePurchase (votes seats term useful : Nat) (chief appropriated : Bool) :
    let empowered := chief=true ∧ 2*seats≤3*votes ∧ term≤useful
    let binding := empowered ∧ appropriated=true
    (2*seats≤3*votes ∧ ¬binding ↔ 2*seats≤3*votes ∧
      (chief=false ∨ term>useful ∨ appropriated=false)) ∧
     (empowered ∧ ¬binding → appropriated=false) := by
  dsimp only
  grind

--@ 25599 25600 25602 | 市长核利率不等于增信决议达标，市与镇另担保均有到期后最多两年偿还界 | §§22、22A、22C，同席数票数作对照，市议会和镇理事会分开，市长为同案均已核或均未核，其他发行要件齐
theorem securityBackstop (members yes maturity reimbursement : Nat) (mayor : Bool) :
    let common := 2*members≤3*yes ∧ reimbursement≤maturity+2
    let city := common ∧ mayor=true
    let town := common
    (town ∧ ¬city ↔ common ∧ mayor=false) ∧
      (mayor=true ∧ ¬city ↔ mayor=true ∧ (3*yes<2*members ∨ maturity+2<reimbursement)) := by
  dsimp only
  grind

--@ 25601 | 合格免税债官方说明与每则广告都需列社会保障潜在税务后果，只有说明提及仍可能遗漏 | §22B，免税条件已外给，只有一份说明，两则广告，核要求提及而非推纳税义务
theorem taxCaveat (excluded statement adA adB : Bool) :
    let consistent := excluded=true → statement=true ∧ adA=true ∧ adB=true
    statement=true ∧ ¬consistent ↔ excluded=true ∧ statement=true ∧ (adA=false ∨ adB=false) := by
  dsimp only
  grind


--@ 25603 25604 25605 | 无记名票据仍须先报买受人，最早认证日先于票载起息日五天，迟报会推迟该日 | §§23、24、24A，票载发行即起息，假定局长选择无记名简化路径，先后按不同整日，其他表格已核
theorem bearerClock (purchaser cert accrual : Nat) (demand : Bool) :
    let gate := purchaser<cert ∧ accrual≤cert+5 ∧ demand=false
    let first := max (purchaser+1) (accrual-5)
    (gate ↔ first≤cert ∧ demand=false) ∧
     (accrual≥5 ∧ first=accrual-5 → purchaser<accrual-5) := by
  dsimp only
  grind

--@ 25604 25608 25609 | 局长认证产生初步证据，另有合法发行路径时不能反推没该证据就没发行权限 | §§24、27、27A，固定本条路径所需其他文件合规，认证是假设事实，不主张证据终局或他法一定免认证
theorem alternativeProof (recorded signed certified otherRoute : Bool) :
    let standard := recorded=true ∧ signed=true ∧ certified=true
    let possible := standard ∨ otherRoute=true
    let evidence := certified=true
    (possible ∧ ¬evidence ↔ otherRoute=true ∧ certified=false) ∧
     (standard → evidence) ∧ (evidence ∧ ¬standard → recorded=false ∨ signed=false) := by
  dsimp only
  grind

--@ 25610 25611 25612 | 区域学区与规划区均有票据副署豁免，但前者还排除债券副署与租购，豁免不解除适用的48小时报送 | §§28、28A、28B，均视§28相适，规划区仅指委员会多数副署，比较列明豁免不判其他法授权
theorem districtNotice (hours : Nat) (school bond lease : Bool) :
    let reported := hours≤48
    let waived := school=true ∨ (bond=false ∧ lease=false)
    (reported ∧ ¬waived ↔ hours≤48 ∧ school=false ∧ (bond=true ∨ lease=true)) ∧
      (school=true ∧ hours≥49 → waived ∧ ¬reported) := by
  dsimp only
  grind

--@ 25616 | 部门固定占本年本地税额四分之一时，误用本年而非上年所得税返还作抵计，差额取决于返还基数 | §30，非波士顿，有该类法定部门及适法返还。倍数单位，无零分母或取整争议，系文本条件测试
theorem taxCreditShare (previous current fixed : Nat) :
    let proper := fixed+4*previous/4
    let mistaken := fixed+4*current/4
    (proper=mistaken ↔ previous=current) ∧
     (proper<mistaken ↔ previous<current) := by
  dsimp only
  omega

--@ 25617 25621 | 除雪可在没有重大灾害程序时超预算，要求行政首长批准且本年拨款不低于上年 | §31、§31D，仅适格市镇单项目超支，灾害指即时威胁且已经宣布紧急或适法表决，排除其他例外
theorem snowException (prior budget spent : Nat) (chief threat governor vote : Bool) :
    let normal := spent≤budget ∨ threat=true ∧ (governor=true ∨ vote=true)
    let snow := normal ∨ chief=true ∧ prior≤budget
    snow ∧ ¬normal ↔ budget<spent ∧ chief=true ∧ prior≤budget ∧
      (threat=false ∨ (governor=false ∧ vote=false)) := by
  dsimp only
  grind

--@ 25620 | 超过2000的公共工程合同，原合同核资金和授权，增项须另证可用拨款，愿不加价的除外 | §31C，以整元计，原合同证书齐备时才看变更。未推变更债务成立
theorem publicWorkOrder (price addCost : Nat) (funds power separate willing : Bool) :
    let covered := price>2000
    let base := covered ∧ funds=true ∧ power=true
    let changeOk := separate=true ∨ (willing=true ∧ addCost=0)
    (base ∧ ¬changeOk ↔ price≥2001 ∧ funds=true ∧ power=true ∧ separate=false ∧
      (willing=false ∨ addCost>0)) ∧
      (price=2000 → ¬covered) := by
  dsimp only
  grind

--@ 25620 25617 | 认证覆盖范围内排除拨款不足抗辩，单有不加价例外不推未认证部分亦受保护 | §31C对§31，仅计算普通拨款上限与证书覆盖集合之差。已按订单逐项验证，未认证部分可能有其他救济
theorem certificateShield (appropriated claimed covered : Nat) :
    let ordinary := claimed≤appropriated
    let noShortageDefense := ordinary ∨ claimed≤covered
    (noShortageDefense ∧ ¬ordinary ↔ appropriated<claimed ∧ claimed≤covered) ∧
     (covered≤appropriated → (noShortageDefense ↔ ordinary)) := by
  dsimp only
  omega

--@ 25618 25622 | 部门估计须送市长及审计官，市长未按期呈预算时不能用正常四十五日取代替代预算十五日 | §31A、§32，非波士顿。11月中间日估计双送，若市长第170日届满仍未送而议会六月底前另拟，动作日从各自起点计，非续拨
theorem twoBudgets (mayorDay action : Nat) (toMayor toAuditor : Bool) :
    let estimates := toMayor=true ∧ toAuditor=true
    let deadline := if mayorDay≤170 then 45 else 15
    let lapsed := deadline<action
    (estimates ∧ lapsed ∧ action≤45 ↔
      toMayor=true ∧ toAuditor=true ∧ mayorDay>170 ∧ 16≤action ∧ action≤45) ∧
     (estimates ∧ action=45 → (lapsed ↔ mayorDay>170)) := by
  dsimp only
  grind

--@ 25622 | 十名登记选民书面请求触发公示，至少七日后且终决前举行，只有八日以上间隔才有整日空档 | §32，市长常规年预算，市报合格，未改期，按相异整日，少于十名不排主动听证
theorem hearingOrder (voters notice last : Nat) :
    let space := ∃ day : Nat, notice+7≤day ∧ day<last
    (10≤voters ∧ ¬space ↔ 10≤voters ∧ last≤notice+7) ∧
      (space ↔ notice+8≤last) := by
  dsimp only
  have window : (∃ day : Nat, notice+7≤day ∧ day<last) ↔ notice+8≤last := by
    constructor
    · rintro ⟨k, hk⟩; omega
    · intro h; exact ⟨notice+7, by omega⟩
  rw [window]
  omega

--@ 25622 25623 | 无市长推荐，提高教育预算与补列新目的均可需三分之二，前者另核税限及校董推荐，后者须请求七天过后且非禁定薪 | §§32、33，非波士顿，两条独立路径。议会认为必要且列明款额，市长未应请求，工资例外已判明
theorem nonMayorRoutes (seats votes elapsed : Nat) (school belowTax forbidden : Bool) :
    let threshold := 2*seats≤3*votes
    let increase := threshold ∧ school=true ∧ belowTax=true
    let addition := threshold ∧ 7<elapsed ∧ forbidden=false
    (increase ∧ ¬addition ↔ increase ∧ (elapsed≤7 ∨ forbidden=true)) ∧
     (addition ∧ ¬increase ↔ addition ∧ (school=false ∨ belowTax=false)) := by
  dsimp only
  grind

--@ 25624 | 预算提交后新职及加薪须补拨，加薪条例每年均受三个月规则，新职单按此规则只在选举年受限 | §33A，比较不附带调薪的新职位和加薪条例，均在当财政年预算提交后，表决达标，完整月份
theorem electionYearJobs (months : Nat) (supplement election : Bool) :
    let job := supplement=true ∧ (election=true → months>3)
    let raise := supplement=true ∧ months>3
    (raise → job) ∧ (job ∧ ¬raise ↔ supplement=true ∧ election=false ∧ months≤3) := by
  dsimp only
  grind

--@ 25625 | 跨部门转拨在新财政年前十五天可用简单多数，普通路径另须三分之二与来源部门书面同意 | §33B(a)，非学校及电力部门，市长已推荐，新年向上年适用，日号从一开始，无其他法
theorem rolloverWindow (seat yes day : Nat) (written : Bool) :
    let flexible := 1≤day ∧ day≤15 ∧ seat<2*yes
    let regular := 2*seat≤3*yes ∧ written=true
    flexible ∧ ¬regular ↔ 1≤day ∧ day≤15 ∧ seat<2*yes ∧
      (3*yes<2*seat ∨ written=false) := by
  dsimp only
  grind


--@ 25627 25630 25634 | 自聘审计完成须送主管和局长，十日内向局长交认证副本与书记官聘时即报姓名地址分开 | §§35、39、42，采用自聘独立审计路径，其他聘用资格和报告项目齐，未判未即时报告的制裁
theorem auditorReturn (elapsed : Nat) (chief filed certified prompt : Bool) :
    let distribution := chief=true ∧ filed=true
    let complete := distribution ∧ elapsed≤10 ∧ certified=true ∧ prompt=true
    distribution ∧ ¬complete ↔ chief=true ∧ filed=true ∧
      (elapsed≥11 ∨ certified=false ∨ prompt=false) := by
  dsimp only
  grind

--@ 25627 25632 | 区域公共服务单位按区审计时，按两年或一年获准频率不免给每个成员发送，还须在犯罪可疑时通报两机关 | §§35、40，两个成员均有首长，非特别适用的联邦替代，固定其他报告和公开义务
theorem regionalCopies (years : Nat) (biennial copyA copyB suspected both : Bool) :
    let onCycle := years≤(if biennial then 2 else 1)
    let circulated := copyA=true ∧ copyB=true
    let ok := onCycle ∧ circulated ∧ (suspected=true → both=true)
    onCycle ∧ ¬ok ↔ onCycle ∧
      (copyA=false ∨ copyB=false ∨ (suspected=true ∧ both=false)) := by
  dsimp only
  grind

--@ 25629 25633 25636 | 会计标准不达标或年度资料请求六十日未应均可进入纠正程序，代聘还要经通知合理期届满仍未改 | §§38、41、43，限定市镇，学校分类标准另须教育主管核准，未计经费扣划，资料仍欠
theorem auditIntervention (elapsed : Nat) (defect school approved warned persistent : Bool) :
    let standards := defect=true ∧ (school=true → approved=true)
    let trigger := standards ∨ 60<elapsed
    let service := trigger ∧ warned=true ∧ persistent=true
    (service ∧ elapsed≤60 ↔ defect=true ∧ (school=false ∨ approved=true) ∧
      elapsed≤60 ∧ warned=true ∧ persistent=true) ∧
     (trigger ∧ ¬service ↔ trigger ∧ (warned=false ∨ persistent=false)) := by
  dsimp only
  grind

--@ 25635 | 试点内零宗审计也不当然免除向两院报告，四月一日边界含当日 | §42A，假设两年试点仍在所测年度，不推今天仍在运行，固定报告内容包括零项和费用，非闰年序号
theorem auditPilot (year day : Nat) (house senate : Bool) :
    let due := year=1 ∨ year=2
    let met := day≤91 ∧ house=true ∧ senate=true
    (due ∧ ¬met ↔ (year=1 ∨ year=2) ∧ (day≥92 ∨ house=false ∨ senate=false)) ∧
     (day=91 → (met ↔ house=true ∧ senate=true)) := by
  dsimp only
  grind

--@ 25637 25638 25640 | 复核被要求协助时拒绝或怠忽有罚则，收集统计、调证并不自动触发该罚则 | §§44、45、46A，被复核本人系适格市职员，统计与证人手续无其他拒绝后果纳入，罚金或监禁或并处只测上限
theorem reviewPower (fine months : Nat) (review statistics witness refused negligent : Bool) :
    let trigger := review=true ∧ (refused=true ∨ negligent=true)
    let possible := trigger ∧ fine≤500 ∧ months≤12
    (trigger ∧ ¬possible ↔ trigger ∧ (500<fine ∨ 12<months)) ∧
     ((statistics=true ∨ witness=true) ∧ review=false → ¬possible) := by
  dsimp only
  grind

--@ 25641 25578 | 旧偿债基金同一设立日，镇与区不同截止，区在1913年5月28日至1915年3月19日间独受不足时续缴，尚可以节余自愿追加 | §47、§11，非波士顿，合法设立，YYYYMMDD 日期输入有效，未计波动，固定无另作用途的节余
theorem sinkingCutoff (stamp accumulated debt : Nat) (surplus : Bool) :
    let town := stamp<19130528 ∧ accumulated<debt
    let district := stamp<19150320 ∧ accumulated<debt
    let extra := stamp<19150320 ∧ surplus=true
    (district ∧ ¬town ↔ 19130528≤stamp ∧ stamp<19150320 ∧ accumulated<debt) ∧
     (extra ∧ ¬district ↔ stamp<19150320 ∧ surplus=true ∧ debt≤accumulated) := by
  dsimp only
  grind

--@ 25642 25643 | 已标注属偿债基金而不得流通的其他市债须保持利率与本金利息日期，任一时点错开均不满足 | §§48、49，基金债已到期，其他债未到期，限市长认定必要并换发，其他条款相同。相同利率外给
theorem replacementParity (oldPrincipal newPrincipal oldInterest newInterest : Nat) (marked nonneg rateSame : Bool) :
    let trigger := marked=true ∧ nonneg=true
    let valid := trigger ∧ rateSame=true ∧ oldPrincipal=newPrincipal ∧ oldInterest=newInterest
    (trigger ∧ ¬valid ↔ trigger ∧
      (rateSame=false ∨ oldPrincipal≠newPrincipal ∨ oldInterest≠newInterest)) ∧
      (valid → oldPrincipal+oldInterest=newPrincipal+newInterest) := by
  dsimp only
  grind

--@ 25649 25605 | 起初无记名票据合规不免在偿债基金委员要求下等效换发记名票据，空白表式另待请求 | §§24A、52，已属适格市镇签发及持有，无记名许可已行使，假定已要求换票，仅检等效记名与应请求交表
theorem bearerExchange (reported named equivalent requested blank : Bool) :
    let issue := reported=true
    let exchange := named=true ∧ equivalent=true ∧ (requested=true → blank=true)
    issue ∧ ¬exchange ↔ reported=true ∧
      (named=false ∨ equivalent=false ∨ (requested=true ∧ blank=false)) := by
  dsimp only
  grind


--@ 25650 25653 | 州给公路款通常可用于定向用途或预借款，有益公共工程的州份额已借款垫付时须用来还债 | §§53、53B，假定同属公路和有益工程范围，限比较一般例外和专门用途，未判县款适用
theorem appliedProceeds (allotted advance purpose debt : Bool) :
    let choice := allotted=true ∧ (purpose=true ∨ debt=true)
    let strict := choice ∧ (advance=true → debt=true)
    choice ∧ ¬strict ↔ allotted=true ∧ advance=true ∧ purpose=true ∧ debt=false := by
  dsimp only
  grind

--@ 25651 25652 | D或E市一般款项赠与须经理和议会批准，教育款另核校董，实物改用另看是否附限制 | §§53A、53A½，款项照原目的，实物拟改用途且非教育，章程不另要市长批准，均有主管决定
theorem giftUse (council manager education school restricted : Bool) :
    let money := if education then school=true else manager=true ∧ council=true
    let item := council=true ∧ restricted=false
    (item ∧ ¬money ↔ item ∧ ((education=true ∧ school=false) ∨
     (education=false ∧ manager=false))) ∧
     (education=false ∧ money ∧ ¬item ↔ education=false ∧ money ∧ restricted=true) := by
  dsimp only
  grind

--@ 25654 | 特别勤务补偿自收款后十工作日内且费用不得超服务成本一成，按总账单抽成会错放 | §53C，私人请求方，有权收费，正额整数，无其他费用，付款时钟与收费分别核
theorem detailRemit (cost fee days : Nat) :
    let timely := days≤10
    let actual := 10*fee≤cost
    let inflated := 10*fee≤cost+fee
    timely ∧ inflated ∧ ¬actual ↔ days≤10 ∧ 9*fee≤cost ∧ cost<10*fee := by
  dsimp only
  omega

--@ 25655 25657 | 自筹公园循环金禁全职员工薪资且年终仅留一万未预留余额，不能套普通附福利成本的全职工资路径 | §§53D、53E½，不比较校车司机，两个已合法设立的独立渠道，其他批准齐。无一般基金可当然绕过特殊法推论
theorem recreationWages (balance wage authorized : Nat) (fringe : Bool) :
    let keptAmount := min balance 10000
    let ordinary := wage≤balance ∧ wage≤authorized ∧ fringe=true
    let special := wage=0
    (ordinary ∧ ¬special ↔ fringe=true ∧ 0<wage ∧ wage≤min balance authorized) ∧
     (balance-keptAmount>0 ↔ balance>10000) := by
  dsimp only
  grind

--@ 25656 25660 | 普通使用费抵支受前一年度或事前核准额限制，企业基金估计收入不足时差额入税 | §§53E、53F½，两个独立机制，同数预算和收入估计，无其他资金调整。替代额度有充分材料
theorem operatingOffset (cost income previous alternative : Nat) (approved : Bool) :
    let bound := if approved then alternative else previous
    let offset := min income bound
    let tax := cost-income
    (cost-offset>tax ↔ bound<cost ∧ bound<income) ∧
     (tax=0 ↔ cost≤income) := by
  dsimp only
  grind

--@ 25657 25661 | 普通循环金排有线接入收入，另行采纳有线专户仍须资金来自特许、支出相符且已拨款 | §§53E½、53F¾，专限有线接入服务，排除其他基金。普通项目另已符合普通要件
theorem cableFund (cable franchise accepted consistent appropriated : Bool) :
    let regular := cable=false
    let peg := cable=true ∧ franchise=true ∧ accepted=true ∧ consistent=true ∧ appropriated=true
    ¬(regular ∨ peg) ↔ cable=true ∧
      (franchise=false ∨ accepted=false ∨ consistent=false ∨ appropriated=false) := by
  dsimp only
  grind

--@ 25658 | 能源改造共同区域贷款协议看受益业主人数过半，不以全部业主为分母，仍须列权益与认证 | §53E¾，基金设立前听证已完成，批准人数仅受益人，未推认证对机关以外的效力
theorem condoMajority (owners benefited yes : Nat) (common shares certificate : Bool) (h : benefited≤owners) :
    let eligible := common=true ∧ shares=true ∧ certificate=true
    let proper := eligible ∧ benefited<2*yes
    let broad := eligible ∧ owners<2*yes
    (broad → proper) ∧
     (proper ∧ ¬broad ↔ eligible ∧ benefited<2*yes ∧ 2*yes≤owners) := by
  dsimp only
  grind

--@ 25659 25669 | 三年存款换银行服务协议仍受六成资本及盈余限额和近三年任职利益冲突限制 | §53F、§55，书面并已审批，本州总行，超额担保是否充分独立判断，非波士顿
theorem bankService (term deposit basis : Nat) (secured affiliated : Bool) :
    let agreement := term≤3
    let lawful := agreement ∧ (5*deposit≤3*basis ∨ secured=true) ∧ affiliated=false
    agreement ∧ ¬lawful ↔ term≤3 ∧
      (affiliated=true ∨ (3*basis<5*deposit ∧ secured=false)) := by
  dsimp only
  grind

--@ 25662 | 利益冲突或资格不足可申诉，资格学历或三年经验，误取同时满足恰好多开一个条件者的路径 | §53G，相关领域，额外申诉只论两种明示理由，时间取有效行政申诉持续时长，未判申诉成功
theorem consultantAppeal (experience deadline duration : Nat) (degree conflict : Bool) :
    let realGround := conflict=true ∨ ¬(degree=true ∨ 3≤experience)
    let wrongGround := conflict=true ∨ ¬(degree=true ∧ 3≤experience)
    let after := deadline+(if realGround then duration else 0)
    (wrongGround ∧ ¬realGround ↔ conflict=false ∧
      ((degree=true ∧ experience<3) ∨ (degree=false ∧ 3≤experience))) ∧
     (after>deadline ↔ realGround ∧ duration>0) := by
  dsimp only
  grind

--@ 25663 25667 | 其他法律下的分割担保不走普通保证金专户，许可义务款的独立账户须行政长官批准、指示和原定用途 | §53G½、§53K，后者只测试实际收到款项，前者固定有担保与本地规范。两种属性须各自认定，不推可重分类规避排除
theorem permitAccounts (external received authorized directed purpose : Bool) :
    let security := external=false
    let revenue := received=true ∧ authorized=true ∧ directed=true ∧ purpose=true
    (¬security ∧ revenue ↔ external=true ∧ received=true ∧ authorized=true ∧ directed=true ∧ purpose=true) ∧
     (security ∧ ¬revenue ↔ external=false ∧
       (received=false ∨ authorized=false ∨ directed=false ∨ purpose=false)) := by
  dsimp only
  grind

--@ 25664 25601 | 免税利息所需联邦返还无须另拨，未另安排时下一税率计入，同时免税发行文件仍须列潜在税务后果 | §53H和§22B，固定市债已返还，符合联邦税排除，非区域区预算，已报告评估官
theorem taxExclusion (amount provided : Nat) (other disclosure : Bool) :
    let required := if other then 0 else amount
    let pair := required≤provided ∧ disclosure=true
    (¬pair ↔ disclosure=false ∨ (other=false ∧ provided<amount)) ∧
     (provided=0 ∧ amount>0 → (pair ↔ other=true ∧ disclosure=true)) := by
  dsimp only
  grind

--@ 25665 | 市庆前五年可年度拨款但支用只取前一年、当年和后一年，只有前一年同时落入 | §53I，合格庆典，仍有适用庆典支出，余款尚未依法转出，授权合格，按完整年份
theorem anniversaryFund (year event : Nat) :
    let save := year<event ∧ event≤year+5
    let spend := year≤event+1 ∧ event≤year+1
    (save ∧ spend ↔ year+1=event) ∧
     (save ∧ ¬spend ↔ year+2≤event ∧ event≤year+5) := by
  dsimp only
  omega

--@ 25666 25660 | 改良费覆盖工程造价四成时，年度可拨金额不得超当年本息四成，清偿后余额才按关联企业基金分流 | §53J、§53F½，专项改善属于该企业或未立相关基金，余额含利息。只核限额和最终去向
theorem bettermentSplit (annual revenue allocated remainder : Nat) (enterprise : Bool) :
    let permitted := allocated≤revenue ∧ 5*allocated≤2*annual
    let general := if enterprise then 0 else remainder
    (permitted ↔ allocated≤min revenue (2*annual/5)) ∧
     (general>0 ↔ enterprise=false ∧ remainder>0) := by
  dsimp only
  cases enterprise <;> simp <;> omega

--@ 25668 25671 | 普通信托合计15%与单一机构1.5%双限同时生效，受赠另须遵从条款，最高收益不能单独越限 | §54(a)、§55B，不采(b)另行管理，候选已符合其他审慎、流动性及收益要求，单一值取最大
theorem trustPortfolio (fund allStock largest : Nat) (terms : Bool) :
    let allowed := 20*allStock≤3*fund ∧ 200*largest≤3*fund ∧ terms=true
    (terms=true ∧ ¬allowed ↔ terms=true ∧ (3*fund<20*allStock ∨ 3*fund<200*largest)) ∧
      (10*largest≤allStock ∧ 20*allStock≤3*fund ∧ terms=true → allowed) := by
  dsimp only
  grind

--@ 25669 25670 | 满足六成线不独生清算损失免责，须有保险、合法、适当注意及善意，超限充分担保仅替代比例检验 | §§55、55A，指定适格州特许银行，有州内营业场所，无关联，损失仅因清算。未满足不推赔偿责任
theorem depositImmunity (held basis : Nat) (security insurer care good : Bool) :
    let limit := 5*held≤3*basis
    let protectedLoss := (limit ∨ security=true) ∧ insurer=true ∧ care=true ∧ good=true
    (protectedLoss ∧ ¬limit ↔ 3*basis<5*held ∧ security=true ∧ insurer=true ∧ care=true ∧ good=true) ∧
     (limit ∧ ¬protectedLoss ↔ limit ∧ (insurer=false ∨ care=false ∨ good=false)) := by
  dsimp only
  grind

--@ 25672 | 住房信托五名委员下限与多成员行政机关至少一名代表是独立关，市还要议会确认及两年任期上限 | §55C(b)，接受多数已成，市任命机关正确，固定同届全部受任委员任期，非当然席位特例
theorem affordableTrust (size designees years : Nat) (confirmed : Bool) :
    let minimum := 5≤size ∧ 1≤designees
    let complete := minimum ∧ years≤2 ∧ confirmed=true
    (size=5 ∧ ¬complete ↔ size=5 ∧ (designees=0 ∨ years≥3 ∨ confirmed=false)) ∧
      (complete → size+designees≥6) := by
  dsimp only
  grind


--@ 25673 25674 | 市镇都按六月末结账，七月十五日前上年普通工资仍可归前期，合法延期教师工资除外 | §§56、56A，市章程冲突由专条覆盖，按含十五日读法，限上年发生且七月入账，不推一般支付权
theorem yearClose (day : Nat) (teacher deferred : Bool) :
    let town := day≤15 ∧ ¬(teacher=true ∧ deferred=true)
    let city := ¬(teacher=true ∧ deferred=true) ∧ day<16
    (town ↔ city) ∧ (day≤15 ∧ ¬town ↔ day≤15 ∧ teacher=true ∧ deferred=true) := by
  dsimp only
  grind

--@ 25675 25590 | 铁路援助债务应付利息与股票证券收入合筹，不需再表决的年度征收仍须覆盖短差 | §57、§19，既存适格债务每年本金另计，无其他收入或豁免，不主张抵减§19计征毛额
theorem railInterest (income interest tax : Nat) :
    let shortfall := interest-income
    (tax≥shortfall ↔ interest≤tax+income) ∧ (shortfall=0 ↔ interest≤income) := by
  dsimp only
  omega

--@ 25676 25681 | 官员烟酒账单不得由市镇支付，明知违法才走本章一般罚则，本身不能以低金额豁免 | §§58、62，仅葡萄酒、烈酒或雪茄。已知支付或授意支付，固定无另定处罚，刑罚仅测试上界
theorem forbiddenBill (fine months : Nat) (wine liquor cigars knowing : Bool) :
    let bar := wine=true ∨ liquor=true ∨ cigars=true
    let sanction := bar ∧ knowing=true ∧ fine≤1000 ∧ months≤12
    bar ∧ ¬sanction ↔ bar ∧ (knowing=false ∨ 1000<fine ∨ 12<months) := by
  dsimp only
  grind

--@ 25677 25681 | 一名纳税居民可申请强制遵章，五名纳税人可报告本章故意违反，债权人需至少一千 | §§59、62，固定同一群兼具居民和纳税人身份，排除市长与总检察长，报告资格取至少五。法院及检察途径分立
theorem taxpayerRoute (residents owed : Nat) :
    let petition := residents≥1 ∨ owed≥1000
    let report := residents≥5
    (petition ∧ ¬report ↔ (1≤residents ∧ residents≤4) ∨ (residents=0 ∧ 1000≤owed)) ∧
     (report → petition) := by
  dsimp only
  omega

--@ 25680 25649 | 持有无记名证券的偿债委员已请求且提供被要求的表式时，拒换触发最高五十罚则 | §§52、61，发行人为适格本地公司，仅核已具履行条件而怠于或拒绝换发，未交被要求表式时不推当然免责
theorem failureExchange (fine : Nat) (requested need supplied refused : Bool) :
    let ripe := requested=true ∧ (need=true → supplied=true)
    let path := ripe ∧ refused=true ∧ fine≤50
    requested=true ∧ refused=true ∧ ¬path ↔ requested=true ∧ refused=true ∧
      ((need=true ∧ supplied=false) ∨ fine≥51) := by
  dsimp only
  grind

--@ 25682 25683 | 非税收止赎不动产价款超过500方入普通限制，另收代税款不应当然计作地价，税期后半年另加一完整年度 | §§63、63A，按两收入独立口径；非公园，前半年与一月中旬至六月中旬内点，年税额设365倍日额，非闰年，后续日数外给
theorem landSale (sale daily remaining : Nat) (late : Bool) :
    let taxPart := remaining*daily+(if late then 365*daily else 0)
    let gross := sale+taxPart
    (gross>500 ∧ ¬sale>500 ↔ sale≤500 ∧ 500<sale+taxPart) ∧
     (late=true → taxPart=remaining*daily+365*daily) := by
  dsimp only
  grind

--@ 25684 | 前财政年普通欠账拨款镇年会五分之四，特别会十分之九，认证齐备后才可付款，公主体旧债另可多数 | §64，出席投票人数，因拨款不足可能不可执行，排除其他法律债息，普通货物订货、交付、收受证明均需
theorem oldBills (cast yes : Nat) (ordered delivered received : Bool) :
    let regular := 4*cast≤5*yes
    let special := 9*cast≤10*yes
    let docs := ordered=true ∧ delivered=true ∧ received=true
    (regular ∧ ¬special ↔ 8*cast≤10*yes ∧ 10*yes<9*cast) ∧
      (special ∧ ¬(regular ∧ docs) → ordered=false ∨ delivered=false ∨ received=false) ∧
      (0<cast ∧ regular → cast<2*yes) := by
  dsimp only
  grind

--@ 25685 25686 | 已采纳休假预发薪资仍受应得额限制，必要费用预付在D或E市另核经理同意 | §§65、66，市已遵财政官规则，费用属于c.40 §5(34)，两用途分开，无相互转换
theorem payAdvance (pay earned : Nat) (adopted de manager mayor : Bool) :
    let vacation := adopted=true ∧ pay≤earned
    let costs := if de then manager else mayor
    (vacation ∧ costs=false ↔ adopted=true ∧ pay≤earned ∧
      ((de=true ∧ manager=false) ∨ (de=false ∧ mayor=false))) ∧
     (pay>earned → ¬vacation) := by
  dsimp only
  grind

--@ 25687 25688 | 递延报酬投资沿用州方案或至少三财政官同等招标方案可免自行招标，不推免除工资代扣IRA供应商选择 | §§67、67A，对照独立渠道。假定已选择适用产品，州及共同组程序同等性外给。IRA限制实际实施且仅及代扣，未引用自动调整金额
theorem retirementChoices (groupSize : Nat) (state comparable payroll chosen : Bool) :
    let waiver := comparable=true ∧ (state=true ∨ groupSize≥3)
    let permitted := payroll=false ∨ chosen=true
    waiver ∧ ¬permitted ↔ comparable=true ∧ (state=true ∨ groupSize≥3) ∧
      payroll=true ∧ chosen=false := by
  dsimp only
  grind

--@ 25693 25694 | 回收收入合同排州医疗计划，只有局长谈判且指定供应商时才走特别采购豁免 | §§70、71，市镇机关投票和主管同意已满足，按指定收入源支付，豁免限本条，不断言其他采购路径
theorem recoveryContract (medical negotiated designated authorized : Bool) :
    let route := authorized=true ∧ medical=false
    let exempted := route ∧ negotiated=true ∧ designated=true
    (route ∧ ¬exempted ↔ authorized=true ∧ medical=false ∧ (negotiated=false ∨ designated=false)) ∧
     (medical=true → ¬exempted) := by
  dsimp only
  grind

--@ 25695 | 联邦XIX款中住宿特教一半归地方，其余非教育给付扣合同费。两类地方净额相同恰在费用等于一半时 | §72，条件均已满足，同一偶数金额，两类对照，非XXI款或普通非住宿教育款，手续费不超款额
theorem schoolReimburse (half fee : Nat) (h : fee≤2*half) :
    let special := half
    let ordinary := 2*half-fee
    (special=ordinary ↔ fee=half) ∧
     (ordinary>special ↔ fee<half) := by
  dsimp only
  omega

--@ 25696 | 公私合作开发协议寻求第29C章援助时，两种含运营维护的设计施工征案均可请求技术协助 | §73，仅测请求权限，两类服务共同具备设计、施工、运营、维护，融资可有可无，不推必获批
theorem projectHelp (partnership assistance design operations finance : Bool) :
    let financed := design=true ∧ finance=true ∧ operations=true
    let ordinary := design=true ∧ finance=false ∧ operations=true
    (partnership=true ∧ assistance=true ∧ (financed ∨ ordinary)) ↔
      partnership=true ∧ assistance=true ∧ design=true ∧ operations=true := by
  dsimp only
  grind


--@ 25934 | 消防区除名条款的应准和禁止两个文字前件同真，当且仅当另区更易利用且本区消防或水务至少一项仍能使之受益 | c.48 §79，受益包括任一项，固定及时申请、说明理由、合规会议、镇未同意、未引入规范优先，不据此主张实际准驳义务并存
theorem exclusionOverlap (fire water nearer : Bool) :
    let canUse := fire=true ∨ water=true
    let mandatory := ¬canUse ∨ nearer=true
    let barred := canUse
    (mandatory ∧ barred ↔ nearer=true ∧ (fire=true ∨ water=true)) ∧
     (mandatory ∨ barred) ∧
     (nearer=false → (mandatory ↔ ¬barred)) := by
  dsimp only
  grind

--@ 25934 | 若把后置禁止作为限制，删去另区更易利用这一分支不改变任何准许结果，反过来优先准许只在重叠域改变向量 | §79，比较两个明确优先函数。后置限制下删项属假设编辑，非真实修法，不假定法院已排序
theorem provisoInvariance (fire water nearer : Bool) :
    let here := fire=true ∨ water=true
    let former := ¬here ∨ nearer=true
    let vetoFirst := former ∧ ¬here
    let grantFirst := former
    (vetoFirst ↔ ¬here) ∧
     (¬(grantFirst ↔ vetoFirst) ↔ here ∧ nearer=true) ∧
     ((∀ accessible : Bool, ((¬here ∨ accessible=true) ∧ ¬here ↔ vetoFirst))) := by
  dsimp only
  grind

--@ 25934 | 两处均更便捷的申请，甲仍获本区消防、乙仍获供水，同一全局优先规则只能两者同准或同禁，独立选择额外给出两个混合组合 | §79，纯解释模型，优先取向作为全局开关或两个独立开关，两申请均在重叠区，不是实际裁判样本
theorem applicantPair (a b : Bool) :
    let permit := fun (f w rank : Bool) => (¬(f=true ∨ w=true) ∨ True) ∧
      (rank=true ∨ ¬(f=true ∨ w=true))
    ((∃ r : Bool, (permit true false r ↔ a=true) ∧ (permit false true r ↔ b=true)) ↔ a=b) ∧
     (∃ r s : Bool, (permit true false r ↔ a=true) ∧ (permit false true s ↔ b=true)) := by
  dsimp only
  cases a <;> cases b <;> decide

--@ 25934 25927 | 已准排除者免税起点系提出申请后的拨款，误取准许日会漏申请后至准许日的拨款，事后征收不更改起点 | §79和§73，区内应税财产原本按区课征，一次拨款导致的税，按事件严格先后，排除与申请同刻问题
theorem exclusionTax (filed granted appropriation collected : Nat) (h : filed≤granted ∧ appropriation≤collected) :
    let exemption := filed<appropriation
    let byDecision := granted<appropriation
    let byCollection := filed<collected
    (exemption ∧ ¬byDecision ↔ filed<appropriation ∧ appropriation≤granted) ∧
     (byCollection ∧ ¬exemption ↔ appropriation≤filed ∧ filed<collected) ∧
     (byDecision → exemption) := by
  dsimp only
  omega

--@ 25934 25919 | 排除请愿按期写理由，议程遗漏使表决有瑕疵，委员会的不利处理本身也给衡平复审入口 | §§66、79，主管委员会已依法确定请愿截止，假设请愿人有相应不利，未判上级法院实体结果
theorem reviewRoute (filed cutoff : Nat) (reason agenda committee voters : Bool) :
    let proper := filed≤cutoff ∧ reason=true
    let appeal := proper ∧ (committee=true ∨ voters=true)
    let validVote := agenda=true ∧ voters=true
    appeal ∧ ¬validVote ∧ voters=false ↔ proper ∧ committee=true ∧ voters=false := by
  dsimp only
  grind

--@ 25913 25914 25915 | 人口不逾两千的镇五百区民即可达人口线，否则至少千人，另须镇未同意筹款和七位区内自由地产人书请 | §§60至62，镇会已按边界请愿，镇拒绝或怠于筹款，核按条申请通知会议资格，不推组织完成或资格限制合宪
theorem newDistrict (town people owners : Nat) (refused : Bool) :
    let threshold := if town≤2000 then 500 else 1000
    let summon := threshold≤people ∧ owners≥7 ∧ refused=true
    (summon ∧ people<1000 ↔ town≤2000 ∧ 500≤people ∧ people<1000 ∧ owners≥7 ∧ refused=true) ∧
     (people=500 ∧ owners=7 → (summon ↔ town≤2000 ∧ refused=true)) := by
  dsimp only
  grind

--@ 25916 25926 25925 | 书记及库务空缺或不能履职均可临时补任，前者须宣誓，后者须委员会书面任命及同等担保 | §§63、71、72，比较各自正当任命主体和其他手续已齐的平行情形，新人尚未就职且障碍未消失
theorem temporaryOffices (vacant disabled sworn written bond : Bool) :
    let need := vacant=true ∨ disabled=true
    let clerk := need ∧ sworn=true
    let treasurer := need ∧ written=true ∧ bond=true
    (clerk ∧ ¬treasurer ↔ need ∧ sworn=true ∧ (written=false ∨ bond=false)) ∧
     (treasurer ∧ ¬clerk ↔ need ∧ sworn=false ∧ written=true ∧ bond=true) := by
  dsimp only
  grind

--@ 25917 | 一泵一普通车及150英尺水带，按类别上限分配最多140人，合计相同不保证单类合规 | §64，按四类各自配额解释，不计工程官，假设设备及个别双签凭证合规，四组互不重复
theorem apparatusMix (suction common hose ladder : Nat) :
    let staffing := suction≤75 ∧ common≤35 ∧ hose≤5 ∧ ladder≤25
    (staffing → suction+common+hose+ladder≤140) ∧
     (suction+common+hose+ladder=140 → (staffing ↔ suction=75 ∧ common=35 ∧ hose=5 ∧ ladder=25)) := by
  dsimp only
  omega

--@ 25918 25919 | 区工程官普通任期最多三年，无定期任用另需合规会议明确授权委员会择优，未列议程不生效 | §§65、66，无特别法，不采用§42，七天预告且其他召集条件均满足，固定表决通过
theorem engineerTenure (years lead : Nat) (agenda merit : Bool) :
    let elected := years≤3
    let indefinite := lead≥7 ∧ agenda=true ∧ merit=true
    ¬elected ∧ ¬indefinite ↔ years>3 ∧ (lead<7 ∨ agenda=false ∨ merit=false) := by
  dsimp only
  grind

--@ 25919 | 特别会议上插入议题须五十或一成，要求召集须一百或两成，召集门槛蕴含插题但可能未达到年会议题十人 | §66，均为辖内合格登记选民书面请求，按不低于比例，不假设签名不足时委员会不得自行处理
theorem petitionSeparation (roll signatures : Nat) :
    let annual := 10≤signatures
    let special := 50≤signatures ∨ roll≤10*signatures
    let call := 100≤signatures ∨ roll≤5*signatures
    (call → special) ∧
     (special ∧ ¬call ↔ (50≤signatures ∨ roll≤10*signatures) ∧ signatures<100 ∧ 5*signatures<roll) ∧
     (call ∧ ¬annual ↔ roll≤5*signatures ∧ signatures≤9) := by
  dsimp only
  omega

--@ 25919 25920 | 特别会议书请起三十日内召开且七日通知，最晚通知在第23日；若另有同日年度选举，名单编制另需提前十日 | §§66、67，两个不同事项仅比较日程，假设备名册、公告同日起办，名册另需两处张贴，排除特别法
theorem districtCalendar (start meeting sites : Nat) :
    let session := start+7≤meeting ∧ meeting≤30
    let list := start+10≤meeting ∧ sites≥2
    (session → start≤23) ∧ (session ∧ list → start≤20) ∧
     (session ∧ ¬list ↔ session ∧ (meeting<start+10 ∨ sites<2)) := by
  dsimp only
  omega

--@ 25921 | 消防区承接投票规则，已备官方票时只能算官方票，超选或不能辨明排除该职计票 | §68转c.54 §106。假设适用票箱手续、§83及其他有效要求均满足，非拒收整张选票
theorem districtOvervote (seats marked : Nat) (provided official certain : Bool) :
    let count := (provided=true → official=true) ∧ marked≤seats ∧ certain=true
    (marked≤seats ∧ ¬count ↔ marked≤seats ∧ ((provided=true ∧ official=false) ∨ certain=false)) ∧
     (marked>seats → ¬count) := by
  dsimp only
  grind

--@ 25922 25925 25927 | 适格会议决议的救护车税款按区内财产计征，书记官报送及委员会限用途支出分开 | §§69、71、73，成立区内其他课税要件具备，已举救护车目的，另核临时变更用途是否有新授权
theorem districtTax (meeting certified inside ambulance designated : Bool) :
    let collect := meeting=true ∧ certified=true ∧ inside=true
    let use := ambulance=true ∧ designated=true
    (collect ∧ ¬use ↔ collect ∧ (ambulance=false ∨ designated=false)) ∧
     (use ∧ ¬collect ↔ use ∧ (meeting=false ∨ certified=false ∨ inside=false)) := by
  dsimp only
  grind

--@ 25932 25936 | 旧有合法区持续受本章约束，公共用地租约同受委员会办理和十年上限 | §§77A、80，旧区尚未解散，公共用途有效，租期为完整月，无其他权限
theorem oldDistrictLease (months : Nat) (old committee : Bool) :
    let legalOld := old=true ∧ committee=true ∧ months≤120
    (old=true ∧ ¬legalOld ↔ old=true ∧ (committee=false ∨ months>120)) ∧
     (legalOld → months/12≤10) := by
  dsimp only
  cases old <;> cases committee <;> simp <;> omega

--@ 25937 25938 25939 | 协作保护队现役人员及无正式消防部门镇实作人员扩入，因公伤后六十日内死亡还需双重认证，另有指定赔付者排除 | §§81至83，死亡源自符合救助的火场履职，无即时死亡，其他凭证齐，另赔指c.32 §89对相应市镇成员可付，医师或法医任选
theorem deathCertificate (days : Nat) (protective volunteer clerk medical alternate : Bool) :
    let covered := protective=true ∨ volunteer=true
    let payment := covered ∧ days≤60 ∧ clerk=true ∧ medical=true ∧ alternate=false
    (covered ∧ ¬payment ↔ covered ∧ (days≥61 ∨ clerk=false ∨ medical=false ∨ alternate=true)) ∧
     (days=60 ∧ clerk=true ∧ medical=true ∧ covered → (payment ↔ alternate=false)) := by
  dsimp only
  grind

--@ 25937 25939 | 因公演练须有命令或地方法规要求，死亡给付2500元中成年受扶养子女视作未成年，阻断仅扶养近亲后位 | §§81、83，已具死亡时间认证及预算条件，无§89并付，未亡人按固定文本原称。仅测受领顺位不判现代平等权和个别分配
theorem reliefClasses (minor dependent : Nat) (ordered mandated widow kin : Bool) :
    let drill := ordered=true ∨ mandated=true
    let children := minor+dependent
    let lastKin := drill ∧ widow=false ∧ children=0 ∧ kin=true
    (lastKin ↔ drill ∧ widow=false ∧ minor=0 ∧ dependent=0 ∧ kin=true) ∧
     (dependent>0 → ¬lastKin) := by
  dsimp only
  grind

--@ 25942 25943 | 值勤永久成员不得被要求履行警务，劳资争议中禁警务或非常规工作，另不得强令携枪 | §§88、89，对照均为被要求执行且将在争议中实际执行的任务，固定市镇值勤，未推自愿携枪规则
theorem taskRefusal (permanent police dispute regular firearm : Bool) :
    let assignment := permanent=true ∧ police=true
    let conduct := dispute=true ∧ (police=true ∨ regular=false)
    let blocked := assignment ∨ conduct ∨ firearm=true
    blocked ∧ ¬assignment ↔ (permanent=false ∨ police=false) ∧
      (firearm=true ∨ (dispute=true ∧ (police=true ∨ regular=false))) := by
  dsimp only
  grind

--@ 25930 25945 | 消防区兼职消防员兼具成员待遇和利益冲突法特别雇员身份，兼职等专业顾问不因后一身份当然取得前者 | §§76、90，只看两条明列入口，专业服务指兼职、间歇或顾问，不排其他身份认定
theorem specialEmployee (member part professional : Bool) :
    let special := member=true ∧ part=true ∨ professional=true
    (special ∧ member=false ↔ member=false ∧ professional=true) ∧
     (member=true ∧ ¬special ↔ member=true ∧ part=false ∧ professional=false) := by
  dsimp only
  grind


--@ 25835 25847 | 三四月指定火警官收通知七日内须答复，认可上任后火警即时到场和佩章均要核，迟交获豁免不免在岗义务 | c.48 §§1、2，任职有效已另核，实际到场日内是否即时外给，十元仅为未答复且未获豁免
theorem wardObligations (day : Nat) (excused immediate badge : Bool) :
    let forfeited := if day>7 ∧ excused=false then 10 else 0
    let service := immediate=true ∧ badge=true
    (forfeited=0 ∧ ¬service ↔ (day≤7 ∨ excused=true) ∧
      (immediate=false ∨ badge=false)) ∧ (forfeited=10 → 7<day) := by
  dsimp only
  grind

--@ 25862 25868 | 不足三名火警官时才递补，市镇已采纳指挥官专属规则时不因另有三名而重开普通分支 | §§3、4，即时火险且认为拆除必要，初级民官缺席与人数不足分开，跳过选举主管须其缺席，指挥官与其他人身份不重合
theorem demolitionPriority (wards civil military : Nat) (leaders accepted : Bool) :
    let backup := leaders=true ∨ civil≥2 ∨ (civil=0 ∧ military≥2)
    let regular := accepted=false ∧ (wards≥3 ∨ backup)
    (accepted=true → ¬regular) ∧
     (accepted=false ∧ wards<3 ∧ leaders=false ∧ military≥2 → (¬regular ↔ civil=1)) := by
  dsimp only
  grind

--@ 25881 25929 | 拆除阻火或火未到已停任一可触发补偿，起火建筑排除，区内工程官依法行使权力时责任对应消防区 | §§5、75，依法拆除已成，比较区内工程官与镇火警官，合理补偿金额及c.79程序另核
theorem demolitionRecovery (stopped short origin district : Bool) :
    let remedy := (stopped=true ∨ short=true) ∧ origin=false
    let districtPays := remedy ∧ district=true
    let townPays := remedy ∧ district=false
    ((townPays ∨ districtPays) ↔ remedy) ∧ ¬(townPays ∧ districtPays) ∧
     (remedy ∧ ¬(stopped=true ∧ short=true) ↔ origin=false ∧ stopped≠short) := by
  dsimp only
  grind

--@ 25912 25923 25878 | 工程官灭火时有火警官权限，合法调度拒从罚额最多十元，不能把单纯财物看守请求一并套罚 | §§6、7、47，前者限定针对灭火的调度命令，另一类无并行灭火命令，禁止扩大刑罚类推
theorem extinguishingOrder (fine : Nat) (engineer extinguish guard refused : Bool) :
    let direction := engineer=true ∧ extinguish=true
    let sanction := direction ∧ refused=true ∧ fine≤10
    (guard=true ∧ extinguish=false → ¬sanction) ∧
     (engineer=true ∧ refused=true ∧ ¬sanction ↔ engineer=true ∧ refused=true ∧
      (extinguish=false ∨ fine≥11)) := by
  dsimp only
  grind

--@ 25863 25864 25865 | 1913年法采纳与未采纳另选§36A两路互斥，三年连续服务为共同门槛，§36A另排过五十岁，专法或波士顿均阻断 | §§36、36A、37，已属公务员制，体检与推荐均齐，各自认证资格和顺序外给，非整日生日边界，仅测明文，不推他法无年龄限制
theorem callPromotion (years : Nat) (accepted oldAlternative pastBirthday special boston : Bool) :
    let common := years≥3 ∧ special=false ∧ boston=false
    let first := common ∧ accepted=true
    let second := common ∧ accepted=false ∧ oldAlternative=true ∧ pastBirthday=false
    ¬(first ∧ second) ∧
     (common ∧ ¬(first ∨ second) ↔ common ∧ accepted=false ∧
      (oldAlternative=false ∨ pastBirthday=true)) := by
  dsimp only
  grind

--@ 25867 25869 25870 | 采纳且未废止时，五月一日前含当日造册与其后十日核查分别计，拒办按人最高五元，虚证至少五十元 | §§39至41，非闰年，观察名单程序与两独立违法场景，不从延期直接认定故意拒办或虚假
theorem annualCertification (filed delay people : Nat) (accepted repealed : Bool) :
    let active := accepted=true ∧ repealed=false
    let schedule := active ∧ filed≤121 ∧ delay≤10
    let refusalMax := 5*people
    (schedule → filed+delay≤131) ∧ (refusalMax<50 ↔ people≤9) ∧
     (active ∧ filed+delay>131 → ¬schedule) := by
  dsimp only
  grind

--@ 25871 25872 25874 | 非公务制镇按§42解职需理由和听证，按§42A理事可任意解除，永久或待召队员受公务制时不得套用 | §§42、42A、44，比较两类镇制中适格成员，分别由有权者行动，排他适用。其余保障和特别法另查
theorem fireChiefRemoval (city civil cause hearing : Bool) :
    let applicable := city=false ∧ civil=false
    let strong := applicable ∧ cause=true ∧ hearing=true
    let weak := applicable
    (weak ∧ ¬strong ↔ applicable ∧ (cause=false ∨ hearing=false)) ∧
     (city=true ∨ civil=true → ¬weak ∧ ¬strong) := by
  dsimp only
  grind

--@ 25871 25873 25874 | 适格镇任一首长制皆由首长兼任林防并需理事批准副职报酬，三年首长任期则仅检§42五千人口上限 | §§42至44，镇已经合法采纳其中一种，非城市。只测本条三年明文许可及副职薪酬批准
theorem wardenSalary (population : Nat) (first approval : Bool) :
    let three := first=true ∧ population≤5000
    let deputy := approval=true
    (deputy ∧ ¬three ↔ approval=true ∧ (first=false ∨ population>5000)) ∧
     (three ∧ ¬deputy → first=true ∧ approval=false) := by
  dsimp only
  grind

--@ 25875 | 营利私营灭火单位在市镇或两个列名机关受控地运营的合同需认证，机场连续运转保留不概括免证 | §44A，排除涉及联邦航空法的特殊情形，只测本节明列合同
theorem privateUnit (municipal controlled profit certified : Bool) :
    let blocked := (municipal=true ∨ controlled=true) ∧ profit=true ∧ certified=false
    (blocked ∧ municipal=false ↔ municipal=false ∧ controlled=true ∧ profit=true ∧ certified=false) ∧
     (certified=true → ¬blocked) := by
  dsimp only
  grind

--@ 25876 25877 25888 | 工程官年任最多十二名，改任期起点时过渡六至十八个月且仍需及时通知开会选首长与书记 | §§45、46、55，原四月任命未改，另有合格改期表决，过渡适用于该成员，正常任期一年，留任至继任不计
theorem engineerTransition (size months : Nat) (notice chief clerk : Bool) :
    let normal := size≤12 ∧ months=12
    let shifted := size≤12 ∧ 6≤months ∧ months≤18
    let organized := notice=true ∧ chief=true ∧ clerk=true
    (organized ∧ shifted ∧ ¬normal ↔ organized ∧ size≤12 ∧ 6≤months ∧ months≤18 ∧ months≠12) ∧
     (normal → shifted) := by
  dsimp only
  grind

--@ 25879 25887 | 队内规章每次十元与火场一般规章每次两百元并非同一权限，后者另须镇批准公布，回收主体也不同 | §§48、54，队内已获工程官批准，另一为合法火场行为规则，不把两款叠加
theorem ruleFine (fine : Nat) (approved published : Bool) :
    let company := fine≤10
    let conduct := approved=true ∧ published=true ∧ fine≤200
    (conduct ∧ ¬company ↔ approved=true ∧ published=true ∧ 11≤fine ∧ fine≤200) ∧
      (company ∧ ¬conduct ↔ company ∧ (approved=false ∨ published=false)) := by
  dsimp only
  grind

--@ 25886 25928 25931 | 区工程官对露天携火等规章即便每次不超两百，带处罚的规则还须总检察长批准并至少刊登三次 | §§53、74、77，适法报刊，区内规则经合法制定，限本条违规一次，另有地方程序外给
theorem districtRule (fine publications : Nat) (ag : Bool) :
    let adopted := publications≥3 ∧ ag=true
    let applied := fine≤200 ∧ adopted
    (fine≤200 ∧ ¬applied ↔ fine≤200 ∧ (publications≤2 ∨ ag=false)) ∧
      (publications=3 ∧ ag=true → (applied ↔ fine≤200)) := by
  dsimp only
  grind

--@ 25931 25933 | 适格区处罚规章生效后，民事追收由首席工程官以本人名义进行，其在诉中离任不废诉，刑事路线收益不同 | §§77、78，限已确认可依§78追收的条款，旧四条转引范围和适用程序外核，继任者具资格，未主张罚款既得
theorem districtRecovery (published : Nat) (ag civil changed : Bool) :
    let inForce := published≥3 ∧ ag=true
    let successor := inForce ∧ civil=true ∧ changed=true
    let stateUse := inForce ∧ civil=false
    ¬(successor ∧ stateUse) ∧
     (inForce ∧ ¬stateUse ∧ ¬successor ↔ inForce ∧ civil=true ∧ changed=false) := by
  dsimp only
  grind

--@ 25884 25885 | 纯林地灭火车排除呼吸器条款，普通车至少三台且各三十分钟、警报与标准，设备改善年度超一千需更高授权 | §§51A、52，镇工程官拟添置，数量只算合警报和标准者，分钟为选中三套最小值。不推经费限制免除装备义务
theorem equipmentBudget (sets air spend : Nat) (woods larger : Bool) :
    let operational := woods=true ∨ (3≤sets ∧ 30≤air)
    let fiscal := spend≤1000 ∨ larger=true
    (operational ∧ ¬fiscal ↔ operational ∧ 1000<spend ∧ larger=false) ∧
     (fiscal ∧ ¬operational ↔ fiscal ∧ woods=false ∧ (sets<3 ∨ air<30)) := by
  dsimp only
  grind

--@ 25880 25907 | 工程官所任人员在州内或邻州受权消防支援享原豁免，设备受损默认由派出市镇负责，可有相反书面约定 | §§49、59A，派出本地合法消防队，受援为另一市镇，限执行授权公务，不涉及伤害责任，应然权限另核
theorem aidImmunity (appointed authorized nearby contrary : Bool) :
    let service := authorized=true ∧ nearby=true
    let privilege := appointed=true ∧ service
    let defaultCost := service ∧ contrary=false
    (privilege ∧ ¬defaultCost ↔ privilege ∧ contrary=true) ∧
      (defaultCost ∧ ¬privilege ↔ service ∧ contrary=false ∧ appointed=false) := by
  dsimp only
  grind


--@ 25889 25890 25906 | 二班制排除一般工时制定和五休一条，常态日十夜十四小时，换班超时仍须一班自由，特大火灾可同时召回 | §§56、57、59，永久制服队员，传统条款须另有对应采纳，二班制已生效且无后续短工时，不推消防勤务普遍标准
theorem twoPlatoons (day night : Nat) (third fire both : Bool) :
    let shift := (day≤10 ∧ night≤14 ∨ third=true) ∧ both=false ∨ fire=true
    let override := fire=false ∧ (day>10 ∨ night>14)
    (override ∧ shift ↔ override ∧ third=true ∧ both=false) ∧
     (shift ∧ both=true → fire=true) := by
  dsimp only
  grind

--@ 25889 25890 25906 | 适用旧城市五休一时公共紧急只能延后不能扣年假，§59有效则两项一般入口排除 | §§56、57、59，按一组五日，固定前述城市受§57历史采纳，轮班豁免须核城市身份，此处只测试明文排除开关
theorem weeklyPower (annual after : Nat) (platoons emergency restored : Bool) :
    let ordinaryPower := platoons=false
    let compliance := emergency=false ∨ restored=true
    let oldLeave := platoons=false ∧ compliance ∧ annual≤after
    (ordinaryPower ∧ ¬oldLeave ↔ ordinaryPower ∧
      ((emergency=true ∧ restored=false) ∨ after<annual)) ∧
     (platoons=true → ¬ordinaryPower ∧ ¬oldLeave) := by
  dsimp only
  grind

--@ 25891 25894 25895 | 采纳§57D排除§57A，零点日历窗口与早八点起二十四小时在凌晨边界反转，首长另取当日加薪 | §§57A、D、E，非周日七月四日，非轮班补休，只有一次连续值勤完整落在所给整小时片段。普通成员与首长分开，不叠加，次日无其他节日
theorem holidayReplacement (start finish : Nat) (accepted : Bool) :
    let old := 8≤start ∧ finish≤32
    let calendar := finish≤24
    let current := if accepted then calendar else old
    let chiefPay := finish≤24
    (accepted=true → (current ↔ chiefPay)) ∧
     (current ∧ ¬old ↔ accepted=true ∧ start<8 ∧ finish≤24) ∧
     (old ∧ ¬current ↔ accepted=true ∧ 8≤start ∧ 24<finish ∧ finish≤32) := by
  dsimp only
  grind

--@ 25891 25894 | 节日落轮休日，旧条补休仅给超过周六节日数部分，新条逐日补偿。两算法相同仅因二数之一为零 | §§57A、D，对照两个适法采纳状态，同一无重复节日表，排除其他值勤或受伤，仅比较按日数量，不假定金额相同
theorem offDayCount (rest saturday : Nat) :
    let before := rest-saturday
    let current := rest
    (before=current ↔ rest=0 ∨ saturday=0) ∧
     (current-before=min rest saturday) := by
  dsimp only
  omega

--@ 25892 25893 | 专业消防员工会代表四日，另两组织只出席一项两日两项四日，前者另含消防区 | §§57B、C，正式代表州内开会，均属酌准路径，不推跨组织合计额度或强制批假
theorem officialDelegate (days : Nat) (district both : Bool) :
    let professional := days≤4
    let association := district=false ∧ days≤(if both then 4 else 2)
    professional ∧ ¬association ↔ days≤4 ∧
      (district=true ∨ (both=false ∧ days≥3)) := by
  dsimp only
  grind

--@ 25897 | 已采纳市镇全职消防首长最低年薪分三档，满十二人与三十人跳档，按最高普通全职薪资的1.8倍支付仅在三十起不足 | §57G，非波士顿，不计其他薪酬法。最高薪为五个正单位，首长给九单位，人数按条文身份已核
theorem chiefScale (staff baseUnit : Nat) :
    let multiplier := if staff<12 then 15 else if staff<30 then 18 else 20
    let meets := multiplier*5≤90
    (meets ↔ staff<30) ∧
     (0<baseUnit → (10*(9*baseUnit)<20*(5*baseUnit) ∧ 10*(9*baseUnit)=18*(5*baseUnit))) := by
  dsimp only
  split <;> try split <;> omega
  all_goals omega

--@ 25898 25899 | 当选工会职员在排班时间履行职责均有休假，另采纳条文才在本对照明确列出不得扣薪福利和补时 | §§57H、57I，已具当选身份，非排班时间排除。未采纳不推其他法无保护
theorem officerLeave (hours : Nat) (accepted payLoss benefitLoss makeup : Bool) :
    let leave := hours>0
    let violation := leave ∧ accepted=true ∧ (payLoss=true ∨ benefitLoss=true ∨ makeup=true)
    (leave ∧ accepted=true ∧ ¬violation ↔
     hours>0 ∧ accepted=true ∧ payLoss=false ∧ benefitLoss=false ∧ makeup=false) ∧
     (accepted=false → ¬violation) := by
  dsimp only
  grind

--@ 25900 | 历史任职保护以两类旧法或特定日公务员制适用作为入口，正当理由仍须具体书面理由及合理答复时间 | §58，固定有行为能力的镇首长，其他程序和备案另核，排除另有优先保障和无能力分支
theorem chiefProcess (acts civil cause copy answer : Bool) :
    let protectedOffice := acts=true ∨ civil=true
    let removal := cause=true ∧ copy=true ∧ answer=true
    protectedOffice ∧ cause=true ∧ ¬removal ↔
     (acts=true ∨ civil=true) ∧ cause=true ∧ (copy=false ∨ answer=false) := by
  dsimp only
  grind

--@ 25901 25902 25904 | 采纳D排除A和B，B排除A，若地方上限已不逾42则从48切换无论每周平均工时为何均不改结果 | §§58A、B、D，永久制服成员，排除特大火灾召回，地方上限假定在前后持续有效且更严，比较整小时年平均值，未考虑其他协议
theorem weeklyCeilings (hours cap : Nat) (hasB hasD : Bool) :
    let active := if hasD then 42 else if hasB then 48 else 70
    let ordinary := hours≤min cap active
    let old := hours≤min cap 48
    let newer := hours≤min cap 42
    (old ∧ ¬newer ↔ 42<hours ∧ hours≤48 ∧ hours≤cap) ∧
     (hasD=true → (ordinary ↔ newer)) ∧
     (hasB=false ∧ hasD=false → (ordinary ↔ hours≤70 ∧ hours≤cap)) ∧
     ((∀ h : Nat, h≤min cap 48 ↔ h≤min cap 42) ↔ cap≤42) := by
  dsimp only
  have hcap : (∀ h : Nat, h≤min cap 48 ↔ h≤min cap 42) ↔ cap≤42 := by
    constructor
    · intro he; specialize he 43; omega
    · intro h k; omega
  rw [hcap]
  cases hasD <;> cases hasB <;> simp <;> omega

--@ 25902 25904 | 市镇消防工时公投请愿同须六十日，五个百分点途径可在一成途径失败时启动 | §58B、D，适格认证并送正确机关，固定登记基数，无议会直接采纳，未把有效请愿等同已生效
theorem shorterPetition (roll signatures lead : Nat) :
    let first := lead≥60 ∧ roll≤10*signatures
    let second := lead≥60 ∧ roll≤20*signatures
    (first → second) ∧ (second ∧ ¬first ↔
      60≤lead ∧ 10*signatures<roll ∧ roll≤20*signatures) := by
  dsimp only
  omega

--@ 25904 | 公投文本中按全场选民或本题投票者过半的读法，仅在赞成票逾本题半数却不逾全场半数时分离 | §58D中末两段，公投已合法列入，票数为赞成、反对、参与他项而本题留白。比较可能文义，同按九十日后，无直接采纳
theorem questionDenominator (yes no blanks day : Nat) :
    let byElection := yes+no+blanks<2*yes ∧ day≥90
    let byQuestion := yes+no<2*yes ∧ day≥90
    (byElection → byQuestion) ∧
     (byQuestion ∧ ¬byElection ↔ no<yes ∧ yes≤no+blanks ∧ day≥90) ∧
      (yes=49 ∧ no=48 ∧ blanks=3 ∧ day=90 → byQuestion ∧ ¬byElection) := by
  dsimp only
  omega

--@ 25903 | 超时补休须等时，不能给时方测额外工资路径，时薪至少1.5倍，首长不适用 | §58C，其他机关已获准，固定真的额外勤务时间，非混合补偿，不推强制支付
theorem overtimeChief (extra rest basic rate : Nat) (chief unavailable : Bool) :
    let breakPath := chief=false ∧ unavailable=false ∧ rest=extra
    let payPath := chief=false ∧ unavailable=true ∧ 3*basic≤2*rate
    ¬(breakPath ∧ payPath) ∧
     (chief=false ∧ ¬breakPath ∧ ¬payPath ↔ chief=false ∧
     ((unavailable=true ∧ 2*rate<3*basic) ∨ (unavailable=false ∧ rest≠extra))) := by
  dsimp only
  grind

--@ 25905 | 已采纳的消防辖外居住许可仍要求州内且距边界十英里内，错量至中心只在中心超界时漏判 | §58E，正式消防部门申请人或成员，距边界按含十，中心不近于最近边界，不推其他居住法优先
theorem residence (edge center : Nat) (inState : Bool) (h : edge≤center) :
    let rule := inState=true ∧ edge≤10
    let proxy := inState=true ∧ center≤10
    (proxy → rule) ∧ (rule ∧ ¬proxy ↔ inState=true ∧ edge≤10 ∧ 10<center) := by
  dsimp only
  grind

--@ 25908 25909 | 非波士顿采纳市后备名额随常备人数阶梯变化，首个第六、第十一和第二十一席各需18、35、90人 | §§59B、C，市长与议会同意，按完整三人、五人或十人一组，未计另有特别法
theorem reserveCap (staff : Nat) (boston mayor council : Bool) :
    let ready := boston=false ∧ mayor=true ∧ council=true
    let cap := 5+min (staff-15) 15 /3+min (staff-30) 50 /5+(staff-80)/10
    ready → (6≤cap ↔ 18≤staff) ∧ (11≤cap ↔ 35≤staff) ∧ (21≤cap ↔ 90≤staff) := by
  dsimp only
  intro _; omega

--@ 25910 25911 | 已采纳市新任后备队须公务员制且至迟采纳日入名单，后来派勤并不补正逾期列名 | §59D、E，任命严格在采纳后，符合明列机关与设队前提。只测法定必要条件，未断言一般法当然适用
theorem reserveList (listed adoption appointed : Nat) (civil assigned : Bool) (h : adoption<appointed) :
    let timely := civil=true ∧ listed≤adoption
    let eligible := timely ∧ assigned=true
    (assigned=true ∧ ¬eligible ↔ assigned=true ∧ (civil=false ∨ adoption<listed)) ∧
     (eligible → listed<appointed) := by
  dsimp only
  grind

end MA.Municipal59
#print axioms MA.Municipal59.largeCityReach
#print axioms MA.Municipal59.atLargeStep
#print axioms MA.Municipal59.referralGap
#print axioms MA.Municipal59.referralInert
#print axioms MA.Municipal59.clockWitness
#print axioms MA.Municipal59.dualBallot
#print axioms MA.Municipal59.pairedDistricts
#print axioms MA.Municipal59.matchingProjections
#print axioms MA.Municipal59.districtFallback
#print axioms MA.Municipal59.districtCandidate
#print axioms MA.Municipal59.electionParity
#print axioms MA.Municipal59.appealBudget
#print axioms MA.Municipal59.missingWithin
#print axioms MA.Municipal59.planFBallot
#print axioms MA.Municipal59.pendingPetition
#print axioms MA.Municipal59.tieLeavesOpen
#print axioms MA.Municipal59.changeFreeze
#print axioms MA.Municipal59.institutionSurvival
#print axioms MA.Municipal59.reorganization
#print axioms MA.Municipal59.primaryRoute
#print axioms MA.Municipal59.independentRoute
#print axioms MA.Municipal59.oathCalendar
#print axioms MA.Municipal59.planFPay
#print axioms MA.Municipal59.salaryDelay
#print axioms MA.Municipal59.termReversal
#print axioms MA.Municipal59.allMembers
#print axioms MA.Municipal59.questions
#print axioms MA.Municipal59.oneSession
#print axioms MA.Municipal59.emergencyPair
#print axioms MA.Municipal59.franchiseAmend
#print axioms MA.Municipal59.adoptionEffect
#print axioms MA.Municipal59.mayorStaff
#print axioms MA.Municipal59.mayoralVacancy
#print axioms MA.Municipal59.contractInterest
#print axioms MA.Municipal59.planDSignature
#print axioms MA.Municipal59.landPrice
#print axioms MA.Municipal59.schoolChair
#print axioms MA.Municipal59.schoolRepairs
#print axioms MA.Municipal59.rollCall
#print axioms MA.Municipal59.schoolReplacement
#print axioms MA.Municipal59.schoolInitiative
#print axioms MA.Municipal59.protestDay
#print axioms MA.Municipal59.objectionWindow
#print axioms MA.Municipal59.initiativeThreshold
#print axioms MA.Municipal59.qualifyingDate
#print axioms MA.Municipal59.differentMajorities
#print axioms MA.Municipal59.ballotSummary
#print axioms MA.Municipal59.initiativeConflict
#print axioms MA.Municipal59.preliminaryScope
#print axioms MA.Municipal59.pollHours
#print axioms MA.Municipal59.prelimEntry
#print axioms MA.Municipal59.resultsAccess
#print axioms MA.Municipal59.cutoffTie
#print axioms MA.Municipal59.planScopeAB
#print axioms MA.Municipal59.mayorTermAB
#print axioms MA.Municipal59.firstCouncil
#print axioms MA.Municipal59.councilSeats
#print axioms MA.Municipal59.appointmentAB
#print axioms MA.Municipal59.removalAB
#print axioms MA.Municipal59.vetoAB
#print axioms MA.Municipal59.wardCliff
#print axioms MA.Municipal59.planCReach
#print axioms MA.Municipal59.fiveCommissioners
#print axioms MA.Municipal59.presidingCommissioner
#print axioms MA.Municipal59.threeMeetings
#print axioms MA.Municipal59.changeAssignment
#print axioms MA.Municipal59.commissionRemoval
#print axioms MA.Municipal59.quarterlyRecord
#print axioms MA.Municipal59.managerPlans
#print axioms MA.Municipal59.adoptionSnapshot
#print axioms MA.Municipal59.mayoralHold
#print axioms MA.Municipal59.adjournment
#print axioms MA.Municipal59.emergencyMayor
#print axioms MA.Municipal59.replacementDE
#print axioms MA.Municipal59.executiveHistory
#print axioms MA.Municipal59.managerDelegation
#print axioms MA.Municipal59.dutiesRemoval
#print axioms MA.Municipal59.councilDirection
#print axioms MA.Municipal59.contributionText
#print axioms MA.Municipal59.candidateCommittee
#print axioms MA.Municipal59.oneMore
#print axioms MA.Municipal59.processingOrder
#print axioms MA.Municipal59.jointCritical
#print axioms MA.Municipal59.jointImage
#print axioms MA.Municipal59.orderProxy
#print axioms MA.Municipal59.capInert
#print axioms MA.Municipal59.officeSubstitution
#print axioms MA.Municipal59.commonDomain
#print axioms MA.Municipal59.novemberElection
#print axioms MA.Municipal59.rankBallot
#print axioms MA.Municipal59.centralCount
#print axioms MA.Municipal59.electionSavings
#print axioms MA.Municipal59.mayorF
#print axioms MA.Municipal59.wardTotals
#print axioms MA.Municipal59.mayorBF
#print axioms MA.Municipal59.certificateF
#print axioms MA.Municipal59.replyAF
#print axioms MA.Municipal59.overrideF
#print axioms MA.Municipal59.homeRuleGate
#print axioms MA.Municipal59.townReplacement
#print axioms MA.Municipal59.precinctThirds
#print axioms MA.Municipal59.townQuorum
#print axioms MA.Municipal59.townNomination
#print axioms MA.Municipal59.moderatorElection
#print axioms MA.Municipal59.townReversal
#print axioms MA.Municipal59.townCommitment
#print axioms MA.Municipal59.homeRuleDelivery
#print axioms MA.Municipal59.charterFiling
#print axioms MA.Municipal59.petitionSequence
#print axioms MA.Municipal59.charterPopulation
#print axioms MA.Municipal59.commissionVacancy
#print axioms MA.Municipal59.commissionHearings
#print axioms MA.Municipal59.reservedAmendment
#print axioms MA.Municipal59.partialOverride
#print axioms MA.Municipal59.charterPrint
#print axioms MA.Municipal59.processReview
#print axioms MA.Municipal59.conflictPriority
#print axioms MA.Municipal59.specificCharter
#print axioms MA.Municipal59.oddBody
#print axioms MA.Municipal59.consolidationRights
#print axioms MA.Municipal59.optionalPath
#print axioms MA.Municipal59.optionalForm
#print axioms MA.Municipal59.directors
#print axioms MA.Municipal59.sharedDepartment
#print axioms MA.Municipal59.priorityOption
#print axioms MA.Municipal59.sitePreference
#print axioms MA.Municipal59.secondGrant
#print axioms MA.Municipal59.phaseClock
#print axioms MA.Municipal59.noticeSilence
#print axioms MA.Municipal59.oppositeWindows
#print axioms MA.Municipal59.extensionEffect
#print axioms MA.Municipal59.unidentifiedAction
#print axioms MA.Municipal59.advisoryToll
#print axioms MA.Municipal59.silenceBlockers
#print axioms MA.Municipal59.grantNotice
#print axioms MA.Municipal59.regionalDenial
#print axioms MA.Municipal59.appealOverlap
#print axioms MA.Municipal59.modificationReplies
#print axioms MA.Municipal59.permitTransfer
#print axioms MA.Municipal59.priorityGrant
#print axioms MA.Municipal59.parallelReview
#print axioms MA.Municipal59.individualScreenError
#print axioms MA.Municipal59.debtVote
#print axioms MA.Municipal59.schoolDebt
#print axioms MA.Municipal59.assetLimit
#print axioms MA.Municipal59.districtBorrowing
#print axioms MA.Municipal59.revenueNote
#print axioms MA.Municipal59.gradeCrossing
#print axioms MA.Municipal59.grantRefund
#print axioms MA.Municipal59.outsideNotes
#print axioms MA.Municipal59.debtPetition
#print axioms MA.Municipal59.specialLiability
#print axioms MA.Municipal59.bondSignature
#print axioms MA.Municipal59.discountBridge
#print axioms MA.Municipal59.intercept
#print axioms MA.Municipal59.serialAdvance
#print axioms MA.Municipal59.redemption
#print axioms MA.Municipal59.refinancePassage
#print axioms MA.Municipal59.specialFund
#print axioms MA.Municipal59.leasePurchase
#print axioms MA.Municipal59.securityBackstop
#print axioms MA.Municipal59.taxCaveat
#print axioms MA.Municipal59.bearerClock
#print axioms MA.Municipal59.alternativeProof
#print axioms MA.Municipal59.districtNotice
#print axioms MA.Municipal59.taxCreditShare
#print axioms MA.Municipal59.snowException
#print axioms MA.Municipal59.publicWorkOrder
#print axioms MA.Municipal59.certificateShield
#print axioms MA.Municipal59.twoBudgets
#print axioms MA.Municipal59.hearingOrder
#print axioms MA.Municipal59.nonMayorRoutes
#print axioms MA.Municipal59.electionYearJobs
#print axioms MA.Municipal59.rolloverWindow
#print axioms MA.Municipal59.auditorReturn
#print axioms MA.Municipal59.regionalCopies
#print axioms MA.Municipal59.auditIntervention
#print axioms MA.Municipal59.auditPilot
#print axioms MA.Municipal59.reviewPower
#print axioms MA.Municipal59.sinkingCutoff
#print axioms MA.Municipal59.replacementParity
#print axioms MA.Municipal59.bearerExchange
#print axioms MA.Municipal59.appliedProceeds
#print axioms MA.Municipal59.giftUse
#print axioms MA.Municipal59.detailRemit
#print axioms MA.Municipal59.recreationWages
#print axioms MA.Municipal59.operatingOffset
#print axioms MA.Municipal59.cableFund
#print axioms MA.Municipal59.condoMajority
#print axioms MA.Municipal59.bankService
#print axioms MA.Municipal59.consultantAppeal
#print axioms MA.Municipal59.permitAccounts
#print axioms MA.Municipal59.taxExclusion
#print axioms MA.Municipal59.anniversaryFund
#print axioms MA.Municipal59.bettermentSplit
#print axioms MA.Municipal59.trustPortfolio
#print axioms MA.Municipal59.depositImmunity
#print axioms MA.Municipal59.affordableTrust
#print axioms MA.Municipal59.yearClose
#print axioms MA.Municipal59.railInterest
#print axioms MA.Municipal59.forbiddenBill
#print axioms MA.Municipal59.taxpayerRoute
#print axioms MA.Municipal59.failureExchange
#print axioms MA.Municipal59.landSale
#print axioms MA.Municipal59.oldBills
#print axioms MA.Municipal59.payAdvance
#print axioms MA.Municipal59.retirementChoices
#print axioms MA.Municipal59.recoveryContract
#print axioms MA.Municipal59.schoolReimburse
#print axioms MA.Municipal59.projectHelp
#print axioms MA.Municipal59.exclusionOverlap
#print axioms MA.Municipal59.provisoInvariance
#print axioms MA.Municipal59.applicantPair
#print axioms MA.Municipal59.exclusionTax
#print axioms MA.Municipal59.reviewRoute
#print axioms MA.Municipal59.newDistrict
#print axioms MA.Municipal59.temporaryOffices
#print axioms MA.Municipal59.apparatusMix
#print axioms MA.Municipal59.engineerTenure
#print axioms MA.Municipal59.petitionSeparation
#print axioms MA.Municipal59.districtCalendar
#print axioms MA.Municipal59.districtOvervote
#print axioms MA.Municipal59.districtTax
#print axioms MA.Municipal59.oldDistrictLease
#print axioms MA.Municipal59.deathCertificate
#print axioms MA.Municipal59.reliefClasses
#print axioms MA.Municipal59.taskRefusal
#print axioms MA.Municipal59.specialEmployee
#print axioms MA.Municipal59.wardObligations
#print axioms MA.Municipal59.demolitionPriority
#print axioms MA.Municipal59.demolitionRecovery
#print axioms MA.Municipal59.extinguishingOrder
#print axioms MA.Municipal59.callPromotion
#print axioms MA.Municipal59.annualCertification
#print axioms MA.Municipal59.fireChiefRemoval
#print axioms MA.Municipal59.wardenSalary
#print axioms MA.Municipal59.privateUnit
#print axioms MA.Municipal59.engineerTransition
#print axioms MA.Municipal59.ruleFine
#print axioms MA.Municipal59.districtRule
#print axioms MA.Municipal59.districtRecovery
#print axioms MA.Municipal59.equipmentBudget
#print axioms MA.Municipal59.aidImmunity
#print axioms MA.Municipal59.twoPlatoons
#print axioms MA.Municipal59.weeklyPower
#print axioms MA.Municipal59.holidayReplacement
#print axioms MA.Municipal59.offDayCount
#print axioms MA.Municipal59.officialDelegate
#print axioms MA.Municipal59.chiefScale
#print axioms MA.Municipal59.officerLeave
#print axioms MA.Municipal59.chiefProcess
#print axioms MA.Municipal59.weeklyCeilings
#print axioms MA.Municipal59.shorterPetition
#print axioms MA.Municipal59.questionDenominator
#print axioms MA.Municipal59.overtimeChief
#print axioms MA.Municipal59.residence
#print axioms MA.Municipal59.reserveCap
#print axioms MA.Municipal59.reserveList
