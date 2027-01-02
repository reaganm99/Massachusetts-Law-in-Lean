import Std
namespace MA.Licensing71.Licensing
-- https://www.mass.gov/regulations/105-CMR-12000-the-control-of-radiation

--@ 1796 1817 | 同一报警系统测试记录，.319(C)的五年和.367的制作后三年共同适用。按测试日与制作日分别起算，后者对全部归档截止判断冗余，恰在制作不晚于测试后两年时。同日起算时三年届满不足以单独通过 | 只审这两句的最低留存期，排除.337(C)(2)等另须授权处置的特别档案。测试与制作时点沿共同周年轴排序，假定.319从测试起，.367从制作起。档案无中途断档，纳入档案迟做的算术反事实不表示允许补做。结束日在所有其他依据另核前不能当作销毁许可
theorem parallelRetention (tested made : Nat) (order : tested ≤ made) :
    let both := fun close : Nat => tested + 5 ≤ close ∧ made + 3 ≤ close
    (∀ close, both close ↔ max (tested + 5) (made + 3) ≤ close) ∧
    ((∀ close, both close ↔ tested + 5 ≤ close) ↔ made ≤ tested + 2) ∧
    ((∀ close, both close ↔ made + 3 ≤ close) ↔ tested + 2 ≤ made) ∧
    (made = tested → ¬ both (made + 3) ∧ both (made + 5)) ∧
    (made + 3 ≤ max (tested + 5) (made + 3) ∧ max (tested + 5) (made + 3) ≤ made + 5) := by
  dsimp
  refine ⟨by intro close; omega,?_,?_,by omega,by omega⟩
  · constructor
    · intro h
      have b := h (tested+5)
      omega
    · intro h close
      omega
  · constructor
    · intro h
      have b := h (made+3)
      omega
    · intro h close
      omega

--@ 1796 1817 | 若五年期从记录制作日起算，三年门在所有事实下被吸收。与测试日起算的口径差集为已满足两项原门、尚未到制作后五年。差集存在恰在二日不同时 | 同一份档案，排除.337(C)(2)专门规定，仅比较.319未明写起算点的两种假设。.367始终按制作日起算。自然数为同一月日的周年数，先后相同年份则视为同日
theorem oppositeClocks (tested made : Nat) (order : tested ≤ made) :
    let left := fun d : Nat => tested + 5 ≤ d ∧ made + 3 ≤ d
    let right := fun d : Nat => made + 5 ≤ d ∧ made + 3 ≤ d
    (∀ d, right d ↔ made + 5 ≤ d) ∧ (∀ d, right d → left d) ∧
    ((∃ d, left d ∧ ¬ right d) ↔ tested < made) := by
  dsimp
  refine ⟨by intro d; omega,by intro d; omega,?_⟩
  constructor
  · rintro ⟨d,h⟩
    omega
  · intro h
    exact ⟨max (tested+5) (made+3),by omega⟩

--@ 1806 1821 | 同一(E)档案，按完成和制作分别起算五年且制作不早于完成时，制作日控制。若该资料因个人资料缺失而用于补定，则授权日期超过制作加五时另改结果 | 适用.333(J)与.371。设曾用于个人估计，主管有明确解除日，另一个普通档案作对照。共同周年日序号，未授权时另作不得结束处理。不假定授权替代五年
theorem completionOrCreation (finished recorded released : Nat) (chron : finished ≤ recorded) :
    let base := fun d => finished+5 ≤ d ∧ recorded+5 ≤ d
    let held := fun d => base d ∧ released ≤ d
    (∀ d, base d ↔ recorded+5 ≤ d) ∧
    (∀ d, (base d ∧ ¬held d) ↔ recorded+5 ≤ d ∧ d < released) ∧
    ((∀ d, held d ↔ base d) ↔ released ≤ recorded+5) := by
  dsimp
  refine ⟨by intro d; omega,by intro d; omega,?_⟩
  exact ⟨by intro h; have atFive := h (recorded+5); omega,by intro h d; omega⟩

--@ 1793 1794 1815 | 三个自然月的间隔上限与五年保管不能彼此代替。每季盘存和使用日志分别起算，合档后统一下限为较后记录加六十个月。单看盘存日期会遗漏较后日志 | 仅取.364(A)(B)到.365标题前。当前日志为清晰完整替代表式，盘存原件要全期清晰，地点及其他要件齐。inventory与log为末次对应记录的月序号，按同日对齐。只算归档起止和文书合规
theorem inventoryAndLog (prior inventory log close : Nat) (seq : prior ≤ inventory) :
    let schedule := inventory ≤ prior+3
    let records := inventory+60 ≤ close ∧ log+60 ≤ close
    ((schedule ∧ records) ↔ inventory-prior ≤ 3 ∧ max inventory log + 60 ≤ close) ∧
    ((schedule ∧ inventory+60 ≤ close ∧ ¬records) ↔
      inventory-prior ≤ 3 ∧ inventory+60 ≤ close ∧ close < log+60) := by
  dsimp
  omega

--@ 1794 1815 1822 | 盘存纸质复制件要经授权确认，使用日志也可不用指定表式。仅因没有官方表格而拒绝会漏掉经确认的完整盘存加清晰完整替代日志 | 同一档案审核。共同的地点、留存年限、其他签名等均已符合。盘存非电子非缩微复制件，问题只限姓名日期及授权确认。使用日志指定表或替代资料均须齐全清晰
theorem inventoryFormat :
    ∀ dateName certified standard complete readable : Bool,
      let inventory := dateName && certified
      let current := (standard && complete && readable) || (!standard && complete && readable)
      let combined := inventory && current
      let onlyForm := inventory && standard && complete && readable
      (combined && !onlyForm) = (dateName && certified && !standard && complete && readable) := by decide

--@ 1791 1792 1795 1816 | 两类从测试或校准日计的五年档案与从记录日计的三年问题档案并存。忽略后者对全体可能截止时间没有影响恰在问题记录日不晚于较晚测试日后两年 | 仅持证人，固定两份受规范的测试和校准记录，另一份为日查或季检发现问题、已依.366记录修理状况及姓名，非所有维修均套三年。周年坐标，未含检查频次技术条件
theorem twoTestDates (first second issue : Nat) :
    let tests := fun stop => first+5 ≤ stop ∧ second+5 ≤ stop
    let allFiles := fun stop => tests stop ∧ issue+3 ≤ stop
    ((∀ stop, tests stop ↔ allFiles stop) ↔ issue ≤ max first second + 2) ∧
    (∀ stop, allFiles stop ↔ max (max first second + 5) (issue+3) ≤ stop) := by
  dsimp
  refine ⟨?_,by intro stop; omega⟩
  constructor
  · intro h
    have e := h (max first second+5)
    omega
  · intro h stop
    omega

--@ 1800 1820 | 个人读数档案满五年不保证两种人员档案都届满。误将处理机构报告的终证日直接当作读数文件期限，在许可终止早于五年时会错放 | 同一单位的两组独立报告。读数记录系同时受.323与.370(A)覆盖，对照.370(C)报告已取得，主管终止日已知。沿共同周年轴，其他留存依据另核
theorem licenceOrFive (filed licence stop : Nat) :
    let valid := filed+5 ≤ stop ∧ licence ≤ stop
    ((licence ≤ stop ∧ ¬valid) ↔ licence ≤ stop ∧ stop < filed+5) ∧
    ((filed+5 ≤ stop ∧ ¬valid) ↔ filed+5 ≤ stop ∧ stop < licence) ∧
    ((∀ t : Nat, filed+5 ≤ t ↔ licence ≤ t) ↔ licence = filed+5) := by
  dsimp
  refine ⟨by omega,by omega,?_⟩
  constructor
  · intro h
    have a := h (filed+5)
    have b := h licence
    omega
  · intro h t
    omega

--@ 1659 1663 | 个人资料留存取该人不再需要相应权限之日，现行计划取不再需要日，被替代部分取替代日。合档若只盯终期，漏掉个人资料门的充要条件取决于两个独立终止事件的先后 | 限定证据已依法取得并且.060明列三年留存的证明文件。假设替代日不迟于现行文件终期，所有开始时间用共同周年轴。终期是现行文件不再被要求之日，非颁发或替换日；无额外封存令
theorem archiveStarts (person plan replacement close : Nat) (ordered : replacement ≤ plan) :
    let allFiles := fun d => person+3 ≤ d ∧ plan+3 ≤ d ∧ replacement+3 ≤ d
    (allFiles close ↔ max person plan + 3 ≤ close) ∧
    ((plan+3 ≤ close ∧ ¬allFiles close) ↔ plan+3 ≤ close ∧ close < person+3) ∧
    ((∀ d, allFiles d ↔ plan+3 ≤ d) ↔ person ≤ plan) := by
  dsimp
  refine ⟨by omega,by omega,?_⟩
  constructor
  · intro h
    have last := h (plan+3)
    omega
  · intro h d
    omega

--@ 1671 1673 1674 | 核实文件、协调文件及各修订、通知及修订和取消件须分别留存。以各件形成日计三年，若均一并保存到最后取消件满三年，刚好还需核实和协调文件的最晚日期不在取消之后 | 仅考察依法已产生的独立档案。固定各有一次修订且通知修订不迟于取消件，不重写原文件。共同周年轴，不假定实际事件顺序。原句无明示起算日，采用各件形成日仅作条件检验
theorem revisionsAndCopies (verification plan amend notice update cancellation : Nat)
    (b : plan ≤ amend) (c : notice ≤ update) (e : update ≤ cancellation) :
    let accepted := fun d : Nat => verification+3 ≤ d ∧ plan+3 ≤ d ∧ amend+3 ≤ d ∧
      notice+3 ≤ d ∧ update+3 ≤ d ∧ cancellation+3 ≤ d
    (accepted (cancellation+3) ↔ max verification amend ≤ cancellation) ∧
    (∀ d, accepted d ↔ max (max verification amend) cancellation + 3 ≤ d) := by
  dsimp
  exact ⟨by omega,by intro d; omega⟩

--@ 1664 1667 | 两类三年文件即使年限相同，也必须按事项而非任一现存记录核验。两类事项均有时只留一类会漏检，只有一类发生时不能强加另一类要求 | 已按各条确定协调努力或维护测试记录义务，只判单次三年检查时点，code为协调事项，access为对应材料可核，activity与log为另一事项与档案。并无一项档案物理上绝不能一件两用的假设
theorem coordinationIsNotMaintenance :
    ∀ code activity access log : Bool,
      let pass := (!code || access) && (!activity || log)
      let same := access || log
      (code && activity && same && !pass) = (code && activity && (access != log)) ∧
      (code && !activity && pass && !log) = (code && access && !activity && !log) := by decide

--@ 1670 1676 | 同样有电话，书面追报对象却不同。.071(A)适用者与.077(A)或(B)适用者均须在三十日内追报，只有.077(C)(D)可疑活动通知未进入该门。并存一项其他触发时不可一并排除 | 仅对各报告独立判断，合并看有无至少一份必须提交。两个章节触发均为主管已分类的独立案件，指定渠道和内容另核。电话不能替代书面
theorem suspicionException :
    ∀ first other suspicious : Bool,
      let one := first
      let two := (other || suspicious) && other
      let anyWritten := one || two
      let broad := !suspicious && (first || other)
      (anyWritten && !broad) = (suspicious && (first || other)) ∧
      ((first || other || suspicious) && !anyWritten) = (!first && !other && suspicious) := by decide

--@ 1676 | 原书面报告以通话后三十日起算，后续实质资料以获悉后三十日起算。后续统一沿用初报截止，误拒的时间恰在两个截止之间且已知该资料 | 限.077(A)或(B)已触发、已按期书面报告。起算日不计，获悉在书面报告之后，不涉其他程序或顺延。later为后报日
theorem laterInformation (call first learned later : Nat)
    (steps : call ≤ first ∧ first ≤ call+30 ∧ first < learned ∧ learned ≤ later) :
    ((later ≤ learned+30 ∧ ¬ later ≤ call+30) ↔
       max learned (call+31) ≤ later ∧ later ≤ learned+30) ∧
    (∃ d, learned ≤ d ∧ call+30 < d ∧ d ≤ learned+30) := by
  exact ⟨by omega,⟨learned+30,by omega⟩⟩

--@ 1777 | 两笔业务可合报，不自动延长首笔截止。若都要发生后才交，两笔业务在同一或相邻营业日时才有共同申报日。发现漏报后另有五个营业日不能倒推原申报及时 | 营业日整数序号，交易均在收盘前发生。每笔按原事件下一营业日结束截止，允许当日。发现漏报时首笔已逾期，改正日只核.290(G)。不使用固定版后附表格
theorem jointTransactions (early late found : Nat) (seq : early ≤ late ∧ early+1 < found) :
    let combined := fun d => early ≤ d ∧ d ≤ early+1 ∧ late ≤ d ∧ d ≤ late+1
    ((∃ d, combined d) ↔ late ≤ early+1) ∧
    (∀ corrected, found ≤ corrected → corrected ≤ found+5 → ¬combined corrected) := by
  dsimp
  exact ⟨⟨by rintro ⟨d,h⟩; omega,by intro h; exact ⟨late,by omega⟩⟩,by intro c; omega⟩

--@ 1830 | 同一末诊日起算，报告二十年门会吸收影像五年门。若按五年统一结束，在第五至第二十周年之间就不能满足两类合档要求。以就诊前建档日替代末诊日会提前 | 固定同一人两种档案均已形成，更新后的最终访问日明确。整年对齐，从本款看最低年限，报告作为病历一部分，其他法律留存义务另计
theorem lastVisit (created lastVisit stop : Nat) (chron : created ≤ lastVisit) :
    let together := fun endYear => lastVisit+5 ≤ endYear ∧ lastVisit+20 ≤ endYear
    (together stop ↔ lastVisit+20 ≤ stop) ∧
    ((lastVisit+5 ≤ stop ∧ ¬together stop) ↔ lastVisit+5 ≤ stop ∧ stop < lastVisit+20) ∧
    ((∀ d, together d ↔ created+20 ≤ d) ↔ created = lastVisit) := by
  dsimp
  refine ⟨by omega,by omega,?_⟩
  exact ⟨by intro h; have y := h (created+20); omega,by intro h d; omega⟩

--@ 1832 1833 1834 | 当年及此前四年、滚动五年和二十四个月不应混用。三档同月形成，滚动五年吸收两项较短门。若强行用第五个历年结束作为共同界限，最多会少留十一个月 | 三份义务分别触发，当年按自然年读。以年初为零，month为当年第0至11月起，周年和月份均按同日。历年门在第五个完整年界处结束，滚动五年从形成时算。只对比最短时间
theorem calendarYears (month close : Nat) (valid : month < 12) :
    let yearGate := 60 ≤ close
    let two := month+24 ≤ close
    let five := month+60 ≤ close
    ((yearGate ∧ two ∧ five) ↔ five) ∧
    ((yearGate ∧ ¬five) ↔ 60 ≤ close ∧ close < 60+month) ∧
    (month+60-60 ≤ 11) ∧
    ((∀ d : Nat, 60 ≤ d ↔ month+60 ≤ d) ↔ month=0) := by
  dsimp
  refine ⟨by omega,by omega,by omega,?_⟩
  exact ⟨by intro h; have t := h 60; omega,by intro h d; omega⟩

--@ 1836 | 尚无新的指定测量时，只有纸质或只有数码影像均不能满足两种形式并列的门；新测量已发生时本项不再单独限制旧件 | 旧件限.409所述两种影像。paper为摄影副本，digital为已认可存储方式，newer为新的指定事件已经发生，仅审本款保管期和两种形式，不批准处理档案
theorem twoFormats :
    ∀ newer paper digital : Bool,
      let strict := newer || (paper && digital)
      let one := newer || paper || digital
      (one && !strict) = (!newer && (paper != digital)) ∧
      (newer && !strict) = false := by decide

--@ 1847 1848 1849 | 两种登记有效期档案与固定三年档案合并，统一截至登记终止日会误放的条件是终止早于三年门。较晚终止日已达到固定期时，另加固定期不再影响共同截止 | 同一登记人两类适用记录分别依.436和.437，每类记录均已按要求制作。另有.438独立记录，非同一校准。第一、二登记期可能不同。第三项以形成日加三年。只比较时间，审计形式充足已固定
theorem registrationOrThree (first second filed close : Nat) :
    let reg := max first second
    let meet := first ≤ close ∧ second ≤ close ∧ filed+3 ≤ close
    (meet ↔ max reg (filed+3) ≤ close) ∧
    ((reg ≤ close ∧ ¬meet) ↔ reg ≤ close ∧ close < filed+3) ∧
    ((∀ d, (first ≤ d ∧ second ≤ d ∧ filed+3 ≤ d) ↔ reg ≤ d) ↔ filed+3 ≤ reg) := by
  dsimp
  refine ⟨by omega,by omega,?_⟩
  exact ⟨by intro h;have e := h (max first second);omega,by intro h d;omega⟩

--@ 1846 | 同一份机关报告要求写开单医生姓名又不得包含足以识别当事人的资料。若在特定环境下医生姓名本身即可识别当事人，且无可用化名，字面交集为空 | 机关书面报告适用，假设当事人不是开单医生，除医生名外其余合格信息不间接识别。leak是给定环境中医生名已足识别，不设改写必填姓名的许可。只验该反事实，不主张发生实际泄漏或法律矛盾
theorem reportIdentity :
    ∀ leak : Bool,
      let accepted := fun (physician patient : Bool) =>
        physician && !patient && !(physician && leak)
      ((∃ a b, accepted a b = true) ↔ leak = false) ∧
      (accepted true true = false) := by decide

--@ 1879 1880 1933 | 两类文书虽同为三年且各需仪器识别字段与办理人，不能只按整袋至少出现一份身份字段和一份办理人名通过。各份均满足必然通过整袋门，反向漏检可因跨件借用 | 依法产生.532及.533下各一份，严格依.590(F)(G)。idA和idB各指本件型号与编号齐，who为本件办理人，dated含两件日期、结果及留存全期。假设文书相互独立
theorem deviceOrDate :
    ∀ idA idB whoA whoB dated : Bool,
      let each := dated && idA && whoA && idB && whoB
      let bag := dated && (idA || idB) && (whoA || whoB)
      (each && !bag) = false ∧
      (bag && !each) = (bag && ((idA != idB) || (whoA != whoB))) := by decide

--@ 1881 1933 | 对当事人姓名或已分配编号，允许有编号者用姓名与强制有号必用号两种语法，仅在有号、列名、未列号时产生差异。没有编号时不得用空栏代替姓名 | 只审.534转.590(H)的当事人字段，三年保存及其他字段齐。present为确实填写可用的相应编号。比较两种解释，不在本例选择更高位依据
theorem identifierReading :
    ∀ assigned named present : Bool,
      let alternative := named || (assigned && present)
      let conditional := if assigned then present else named
      (alternative && !conditional) = (assigned && named && !present) ∧
      (conditional && !alternative) = false ∧
      (alternative && !assigned) = (named && !assigned) := by decide

--@ 1883 1933 | 测试件和清册件均要求已分配的编号。若清册有号而另一件漏填，总档只有一个编号就过会漏掉缺项。无号时强制两件填号反而新增要求 | 只核.536(D)(E)对应.590(I)(1)(2)。同一对象两份文书，其他字段及三年期限齐。未分配时空白，没有重新分配，不使用假号
theorem pairedSerials :
    ∀ assigned tested listed : Bool,
      let proper := !assigned || (tested && listed)
      let pooled := !assigned || tested || listed
      (pooled && !proper) = (assigned && (tested != listed)) ∧
      (proper && !(tested && listed)) = (!assigned && (!tested || !listed)) := by decide

--@ 1886 1887 1933 | 特定放行说明和签核依据的三年随放行日走，流动服务函则随最后一次服务重算。若把函件的首次日作起点，只有最后一次服务晚于放行与首次服务二者时才会改变合档判断 | 依法已触发.590(K)两种资料及(L)(1)函，三项在场，不解释括号内技术条件或放行资格。以各周年为坐标，假设函件覆盖首次至最后服务
theorem releaseAndService (released first last : Nat) (ordered : first ≤ last) :
    let joint := fun d => d ≥ released+3 ∧ d ≥ last+3
    let original := fun d => d ≥ released+3 ∧ d ≥ first+3
    ((∃ d, original d ∧ ¬joint d) ↔ max released first < last) ∧
    (∀ d, joint d → original d) := by
  dsimp
  constructor
  · exact ⟨by rintro ⟨d,h⟩;omega,
        by intro h;exact ⟨max released first + 3,by omega⟩⟩
  · intro d
    omega

--@ 1885 1889 1894 1933 | 三个不同类别的档案虽然都是三年，但对应要件不能折叠成日期与人名两项。漏工具字段会影响第一个及第二个，漏时刻会独立影响第三个 | 只核.590(J)、(M)、(N)的字段，(N)依法触发且另有测量时刻。前两件均有要求的仪器识别，instrument为其合取。dates及names覆盖三份。其余专属内容齐，不比较技术值
theorem surveyContents :
    ∀ dates names instrument time : Bool,
      let reduced := dates && names
      let firstTwo := reduced && instrument
      let third := reduced && time
      let allOK := firstTwo && third
      (reduced && !allOK) = (dates && names && (!instrument || !time)) ∧
      (firstTwo != third) = (dates && names && (instrument != time)) := by decide

--@ 1897 1906 1918 1933 | 三个培训记录各自留三年，.573另有程序副本随持有期走。全部培训都过三年时，仍不能据此忽略程序副本。共同截止取三次培训最晚日加三与结束持有二者中较晚者 | 仅限三项均已属于.590(P)的记录，各有完整主题、日期、双方姓名，程序副本另触发.590(O)。培训日与制作日一致，周年同轴。结束持有已由外部核实，不推实物处置许可
theorem threeTrainingFiles (a b c held stop : Nat) :
    let last := max (max a b) c
    let files := a+3 ≤ stop ∧ b+3 ≤ stop ∧ c+3 ≤ stop
    ((files ∧ held ≤ stop) ↔ max (last+3) held ≤ stop) ∧
    ((files ∧ ¬held ≤ stop) ↔ last+3 ≤ stop ∧ stop < held) ∧
    ((∀ d, last+3 ≤ d → held ≤ d) ↔ held ≤ last+3) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro h
    exact h (max (max a b) c+3) (by omega)
  · intro h d
    omega

--@ 1904 1916 1933 | 两份专项文书的姓名栏须分别存在。误把手写签名当本项必要条件，会在各件姓名齐全但未全签时排除文书 | 两类均依.590(Q)且记录不同。姓名为真实办理人名，三年保管及仪器、日期、结果等余项齐。只判本款的姓名字段，其他签章法源另计
theorem twoSurveySignatures :
    ∀ nameA nameB signA signB : Bool,
      let underQ := nameA && nameB
      let extra := underQ && signA && signB
      (underQ && !extra) = (nameA && nameB && (!signA || !signB)) ∧
      (extra && !underQ) = false := by decide

--@ 1905 1908 1909 1934 | 独立账目档案三年、最后使用后三年、另一种档案随寿命，统一保留到最后使用后三年恰在账目不晚且寿命终点不越界时满足三项 | 同机构各有一份独立适用文书。按.592(A)取制作日，(B)取最后使用，(C)取寿命终点。沿共同周年。原.564A(C)写105 CMR 592(C)，不改号，另依.592(C)正向指.564A。记录寿命约束从后者独立取得
theorem lifetimeAndLastUse (inventory lastUse lifetime : Nat) :
    let good := fun d => inventory+3 ≤ d ∧ lastUse+3 ≤ d ∧ lifetime ≤ d
    (good (lastUse+3) ↔ inventory ≤ lastUse ∧ lifetime ≤ lastUse+3) ∧
    (∀ d, good d ↔ max (max inventory lastUse + 3) lifetime ≤ d) ∧
    ((∀ d, good d ↔ lifetime ≤ d) ↔ max inventory lastUse + 3 ≤ lifetime) := by
  dsimp
  refine ⟨by omega,by intro d;omega,?_⟩
  exact ⟨by intro h; have g := h lifetime; omega,by intro h d;omega⟩

--@ 1917 1920 1928 1929 1934 | 设备维修档案从维修日算三年，另一路比较记录随许可，调查和全检各随相应设备使用期。若统一只取许可终期，许可后任一门仍延伸都会漏计 | .592(D)(E)(K)(L)并读。设备可不同，两种使用终点独立，维修档在服务当日形成。共同周年轴。若实际规则使某种次序不能出现，则仅在合法输入子域使用
theorem serviceAndLicence (served licence surveyUnit inspectionUnit : Nat) :
    let check := fun d => served+3 ≤ d ∧ licence ≤ d ∧ surveyUnit ≤ d ∧ inspectionUnit ≤ d
    ((∀ d, check d ↔ licence ≤ d) ↔
      served+3 ≤ licence ∧ max surveyUnit inspectionUnit ≤ licence) ∧
    (∀ d, check d ↔ max (max (served+3) licence) (max surveyUnit inspectionUnit) ≤ d) := by
  dsimp
  constructor
  · exact ⟨by intro h;have atEnd := h licence;omega,by intro h d;omega⟩
  · intro d
    omega

--@ 1921 1922 1923 1934 | 三份校准报告分别要求亲自办理的获授权人员签字。总复核人另签不能替代任一缺签。误把复核签字设为替代会在存在至少一项缺签时出错，设为额外必要条件又会错拒全签材料 | 依法产生各一份.592(F)报告，均在三年期内。first等仅指该项执行的已获授权者签名，supervisor为没有亲自办理的复核者。其他法源和其他签字另核
theorem performerNotReviewer :
    ∀ first second third supervisor : Bool,
      let valid := first && second && third
      let substitute := supervisor || valid
      let separate := supervisor && valid
      (substitute && !valid) = (supervisor && (!first || !second || !third)) ∧
      (valid && !separate) = (!supervisor && first && second && third) := by decide

--@ 1924 1925 1926 1927 1934 | 三类固定检查在执行者字段要求姓名，而移动检查要求本人签名。四类均有复核签字门。一概采姓名会错放移动件，一概再要本人签名会错拒前三类未签但已具名的记录 | 依法触发.592(G)至(J)各一件，三年期限内其他字段齐。本例四件都列姓名，fixed为前三件执行者全签，mobile为第四件已签，review为四件均有适格复核人签字。只核这些字段，不等同于其他章的电子签章判断
theorem nameVersusSignature :
    ∀ fixed mobile review : Bool,
      let correct := mobile && review
      let namesOnly := review
      let allSigned := fixed && mobile && review
      (namesOnly && !correct) = (!mobile && review) ∧
      (correct && !allSigned) = (mobile && review && !fixed) ∧
      ((namesOnly == correct) && (correct == allSigned)) = (!review || (fixed && mobile)) := by decide

--@ 1875 | 专业委员会认证途径中，即使总小时足够，实践不足2000小时仍会卡住。用全部学时抵扣的误放区间正是实践不足2000且未封顶合计至少4000 | 只核.526(A)(3)证据，实践与可替代学时分账，未触发.528，其他认证环节另核，非对所有申请人设置统一总门槛。
theorem pharmacistCredit (practice academic : Nat) :
    let counted := practice + min academic 2000
    (4000 ≤ counted ↔ 2000 ≤ practice ∧ 4000 ≤ practice + academic) ∧
    (4000 ≤ practice + academic ∧ counted < 4000 ↔
      practice < 2000 ∧ 4000 ≤ academic + practice) := by
  dsimp
  omega

--@ 1875 | 委员会要求的毕业或通过国外毕业生考试两者择一，执业资格单独把关。另一条结构教育与签署证明路径齐备时，误把两种入门凭据改为兼备对并集不起作用 | 固定普通药师身份及该项执照有效，.526(A)按委员会核验的必要条件建模，其他认证要求与签发已给定。B的证明假设含实质评估，未触发.528。
theorem independentPharmacyRoutes :
    ∀ graduate exam structured signed : Bool,
      let alt := structured && signed
      let broad := (graduate || exam) || alt
      let strict := (graduate && exam) || alt
      (broad = true ∧ strict = false ↔
        graduate ≠ exam ∧ (structured = false ∨ signed = false)) ∧
      (strict = true → broad = true) := by decide

--@ 1873 1874 1876 | 2019年1月14日当日列名也入过渡组。对旧名单上的两类人员，新增用途仍分别需要专项培训。供应商课程可独立满足物理师这一门，不能自动替安全官提供监督 | 固定.528(A)(1)所列两名符合列名条件的在册人，分别申请一项用途，prev以该日期之前已获授权为限，排除其他豁免。专项培训限合格的受监督课程或.525(C)合格供应商课程，安全官无其他完成方式。
theorem listedAndPreviouslyAuthorized :
    ∀ prevOfficer prevPhys officerCourse vendor physCourse : Bool,
      let officer := prevOfficer || officerCourse
      let physicist := prevPhys || vendor || physCourse
      ((officer && physicist) = false ↔
        (prevOfficer = false ∧ officerCourse = false) ∨
        (prevPhys = false ∧ vendor = false ∧ physCourse = false)) ∧
      ((officer && physicist) = true ∧ (officer && (prevPhys || physCourse)) = false ↔
        officer = true ∧ prevPhys = false ∧ physCourse = false ∧ vendor = true) := by decide

--@ 1876 1877 1899 | 未享受旧用豁免的医师在.556(B)学时和签署均合格后，只有既不在七年内也无相关继续教育与经验组合才卡在.529。旧用豁免者作为指导人只覆盖获准用途 | 固定医疗用途、列名文件满足.528(B)(1)的日期等条件。对判别同一用途的申请人，旧用限全部所用均在授权内。第二结论只论.528(C)许可，其他途径另核。
theorem staleQualification :
    ∀ oldUse recent education experience sameUse : Bool,
      let regular := recent || (education && experience)
      let passes := oldUse || regular
      let preceptUnderC := oldUse && sameUse
      (passes = false ↔ oldUse = false ∧ recent = false ∧
        (education = false ∨ experience = false)) ∧
      (passes = true ∧ preceptUnderC = false ↔
        (oldUse = true ∧ sameUse = false) ∨ (oldUse = false ∧ regular = true)) := by decide

--@ 1892 1895 1899 | 把总时数与其内课堂实验时数当作同一数会漏掉三档差异。若三组审查账本的总时数均足够且课堂实验小时数相同，则前两档数字通过而末档失败恰为80至199，只有首档通过恰为8至79 | 仅比较.546(C)(1)、.551(C)(1)、.556(B)(1)各自账本中的数字条件。按最低学时读取，内容、训练、经历和证明分别满足，排除其他途径和豁免。账本间没有法律上的课时互认。
theorem minimumClassHours (first second third classes : Nat)
    (h₁ : 60 ≤ first) (h₂ : 700 ≤ second) (h₃ : 700 ≤ third) :
    let one := first ≥ 60 ∧ classes ≥ 8
    let two := second ≥ 700 ∧ classes ≥ 80
    let three := third ≥ 700 ∧ classes ≥ 200
    ((one ∧ two ∧ ¬three) ↔ 80 ≤ classes ∧ classes < 200) ∧
    ((one ∧ ¬two ∧ ¬three) ↔ 8 ≤ classes ∧ classes < 80) := by
  dsimp
  omega

--@ 1892 1895 1899 | 已有.556资格可单独进入.546(B)的认可路径，但拿它申请.551(B)还要第7目。把这两道门互换，恰在有.556而缺第7目或仅有.551资格时造成误放 | 固定医师，仅比较两条麻州B项独立转接依据，不推断申请顺序、行政结果或跨州同等认定。已有资格来自.556(B)，无其他认证或豁免。
theorem transferNotTransitive :
    ∀ hoursAndExperience attested original551 itemSeven : Bool,
      let q556 := hoursAndExperience && attested
      let q546ByB := original551 || q556
      let q551ByB := q556 && itemSeven
      (q551ByB = true → q546ByB = true) ∧
      (q546ByB = true ∧ q551ByB = false ↔
        (q556 = true ∧ itemSeven = false) ∨
        (original551 = true ∧ (hoursAndExperience = false ∨ attested = false))) := by decide

--@ 1900 1901 1902 | 原有.556的a与b路径对.557(B)均可，.558(B)仅接受b。若还同时要求.558A(A)(1)，三项并取恰需b与c，a可冗余，缺b时首项与末项亦可能同过 | 麻州直接沿用.556资格的三个分支，固定医师，分别考察三个用途的转接审查。排除已持.558、对等资格、其他申报及.528例外，不涉及具体操作。
theorem threeDistinctCarryovers :
    ∀ authA authB authC : Bool,
      let first := authA || authB
      let second := authB
      let third := authC
      ((first && second && third) = true ↔ authB = true ∧ authC = true) ∧
      ((first && third) = true ∧ second = false ↔
        authA = true ∧ authB = false ∧ authC = true) := by decide

--@ 1902 1912 | 已有.566授权能走.567(A)，转入.558A(A)(2)还须B项。已有.587或所列专科证书也能与B项配合，却不能单凭这些走.567(A)。两种方向的差集均非空 | 仅并列.558A(A)(2)(3)和.567(A)的麻州路径，申请者是医师，证书限定.558A(A)(3)规定的认可，排除其他分支。
theorem sharedCredentialsDifferentGates :
    ∀ auth566 auth587 specialty extraB : Bool,
      let wide := (auth566 || auth587 || specialty) && extraB
      (auth566 = true ∧ wide = false ↔ auth566 = true ∧ extraB = false) ∧
      (wide = true ∧ auth566 = false ↔
        auth566 = false ∧ extraB = true ∧ (auth587 = true ∨ specialty = true)) := by decide

--@ 1911 1931 | 两项申请各需三年监督临床经历和500小时合格工作经历，允许同期取得。将同期小时剔除造成的误拒，恰在总量足且同期以外不足500小时且其他时间条件齐备 | 两款(B)(1)(b)、(B)(2)分别审查，年和小时不换算。普通医师资料固定，按各自课程与导师分别合格，.587另满足(C)。最低时数读取，允许同期但不自动认定证据兼用。
theorem concurrentEvidence (years outside inside : Nat) :
    let evidence := 3 ≤ years ∧ 500 ≤ outside + inside
    let excludeConcurrent := 3 ≤ years ∧ 500 ≤ outside
    (excludeConcurrent → evidence) ∧
    (evidence ∧ ¬excludeConcurrent ↔ 3 ≤ years ∧ outside < 500 ∧ 500 - outside ≤ inside) := by
  dsimp
  omega

--@ 1914 | 若只开放C与D并行满足的路径，误将八小时课堂实验门和用途培训门改为任过其一的误放对象中，可能是牙医或足科医师。又把职业限定成医师时仅这两类中的双满足者会被误拒 | 比较.569挂牌职业限制与C、D单独这一路径，排除A、B和.528，固定课程内容质量，不决定D对B是否另行适用。职业标记可兼具，以医师优先。
theorem professionAndDevice :
    ∀ physician dentist podiatrist classOk deviceOk : Bool,
      let profession := physician || dentist || podiatrist
      let ok := profession && classOk && deviceOk
      let loose := profession && (classOk || deviceOk)
      let narrow := physician && classOk && deviceOk
      (loose = true ∧ ok = false ↔ profession = true ∧ classOk ≠ deviceOk) ∧
      (ok = true ∧ narrow = false ↔
        physician = false ∧ (dentist = true ∨ podiatrist = true) ∧
        classOk = true ∧ deviceOk = true) := by decide

--@ 1980 1984 | 设计时需征询合格且主管机关接受的专家。程序制定者可以是安全官。把后者的备选身份推广到设计咨询会误放，反过来缩窄则误拒 | 固定设计咨询与调查程序均应审查，其他事项齐备，按.706(A)和.710(G)仅比较岗位资格。两位人选均以各自身份判定，不推定资格互斥或要求同一人。
theorem designAndDocuments :
    ∀ expertDesign officerDesign expertProcess officerProcess : Bool,
      let accepted := expertDesign && (expertProcess || officerProcess)
      let broad := (expertDesign || officerDesign) && (expertProcess || officerProcess)
      let narrow := expertDesign && expertProcess
      (broad = true ∧ accepted = false ↔
        expertDesign = false ∧ officerDesign = true ∧
        (expertProcess = true ∨ officerProcess = true)) ∧
      (accepted = true ∧ narrow = false ↔
        expertDesign = true ∧ expertProcess = false ∧ officerProcess = true) := by decide

--@ 1979 1984 | 人员就任前收到资料并受教不足以证明理解和能力。资料、理解与能力齐备也不补足场内调查档案。恰有两组错误会被单查收件遗漏 | 固定.705(A)(1)及其余要素，.705(A)(2)交付含教导，.705(A)(3)以外部合格评定为准。.710(H)限定应已形成的一份档案，其余档案齐备。只判共同审计。
theorem admissionIsNotArchiving :
    ∀ receivedAndInstructed understanding competent fileOnSite : Bool,
      let canAct := receivedAndInstructed && understanding && competent
      let audit := canAct && fileOnSite
      (receivedAndInstructed = true ∧ audit = false ↔
        (receivedAndInstructed = true ∧ (understanding = false ∨ competent = false)) ∨
        (canAct = true ∧ fileOnSite = false)) := by decide

--@ 2052 | 初审不合格即须由经营者通知各所在社区卫生委员会。若仅看产生者是否还应按日受罚来追踪通知，会漏掉已经补正且全部合规却仍漏报的案件 | 固定初审未合格的两社区设施，按.842(E)(F)分别追溯通知是否履行和处罚继续条件。通知义务不由补正撤销，按后续完整日观察，不计算金额或第一天。
theorem noticeAndDailyPenalty :
    ∀ remedied allCompliant notifiedA notifiedB : Bool,
      let daily := !(remedied && allCompliant)
      let unreported := !(notifiedA && notifiedB)
      (unreported = true ∧ (daily && unreported) = false ↔
        remedied = true ∧ allCompliant = true ∧ (notifiedA = false ∨ notifiedB = false)) ∧
      ((daily && !unreported) = true ↔
        (remedied = false ∨ allCompliant = false) ∧ notifiedA = true ∧ notifiedB = true) := by decide

--@ 2078 | 合同须在开始前已经书面订立，保管三年自完工起。将起算换成订约日漏检的一段恰在订约三年后且完工三年未满，事后补签则不能追溯满足事前条件 | 固定.904适格对方当事人之一、内容与其余要件齐备。按完整周年取样，订约开始完工有共同月日，开始日同年同日签约不先于开始。保留以最低期限为限。
theorem agreementSurvivesCompletion (signed start finish checkDate : Nat)
    (h : start ≤ finish) (h' : finish ≤ checkDate) :
    let pre := signed < start
    let live := checkDate < finish + 3
    let early := checkDate < signed + 3
    (pre → (early → live)) ∧
    ((pre ∧ live ∧ ¬early) ↔
      signed < start ∧ signed + 3 ≤ checkDate ∧ checkDate < finish + 3) ∧
    (start < signed → ¬pre) := by
  dsimp
  omega

--@ 2080 2081 2099 | 基地最新的校验和检查两份记录齐全也不等于两类旧记录都能缺。旧件各缺一时，单查最新件漏掉的情形恰为较年轻旧件尚未满三年；只缺一类时须分别计时 | 固定基地的两类均有新旧各一件，最新件均在基地且两类仍适用，无豁免。年份为各旧件完整周年，.914(C)假设从校验算，.915(A)明定检查后。只论备查，不判断销毁许可。
theorem latestIsNotAll (calAge leakAge : Nat) :
    let calDue := calAge < 3
    let leakDue := leakAge < 3
    ((calDue ∨ leakDue) ↔ min calAge leakAge < 3) ∧
    ((calDue ∧ ¬leakDue) ↔ calAge ≤ 2 ∧ 3 ≤ leakAge) ∧
    ((leakDue ∧ ¬calDue) ↔ leakAge ≤ 2 ∧ 3 ≤ calAge) := by
  dsimp
  omega

--@ 2085 2099 | 检查中发现缺陷且已实施纠正。设备和缺陷两项记录虽满足A项列明的字段，B项另要求日期、工作内容和纠正措施。基地保有该记录不补正字段缺失 | 限.920(A)(B)两个触发均成立，处于保留期，合并记录假设允许且无别项缺失。.952(H)固定在同一基地有备查要求。仅审查资料与保管。
theorem defectsAtTwoStages :
    ∀ base basic date work action : Bool,
      let sparse := base && basic
      let full := sparse && date && work && action
      (sparse = true ∧ full = false ↔
        base = true ∧ basic = true ∧ (date = false ∨ work = false ∨ action = false)) ∧
      (full = true → sparse = true) := by decide

--@ 2095 2096 2100 | 临时地点的书面程序须涵盖该处生成的人员记录管理。持有程序而缺相应内容，或只因地点撤销即停止保管人员监测档案，均可能漏项 | 临时点账册项目已由该处人员生成。对.953(A)和.932(H)在作业期查程序和内容，另依.933(C)在撤点后查人员监测记录是否仍须保存，主管机关许可仅解除本项。
theorem temporaryFiles :
    ∀ onSite instructions authorizedDisposition retained : Bool,
      let doc := onSite && instructions
      let file := authorizedDisposition || retained
      (onSite = true ∧ (doc && file) = false ↔
        (onSite = true ∧ instructions = false) ∨
        (doc = true ∧ authorizedDisposition = false ∧ retained = false)) ∧
      (doc = true ∧ retained = false → ((doc && file) = true ↔ authorizedDisposition = true)) := by decide

--@ 2101 | 同一事件先触发电话后确认函，再触发弃置后书面报告。即使两份文件同日递交，也只有较早期限内才可能双及时。若仅按后一个期限核查会遗漏前一件迟交 | 固定.954(B)(2)已有理由相信的条件，电话即时，.954(C)(3)另已触发，按电话日起算和弃置日起算各30日可含末日。同日分别递交，除去同日起算边界，仅论时限。
theorem parallelLetters (call abandoned filed : Nat) (h : call < abandoned) (h' : abandoned < filed) :
    let letterOnTime := filed ≤ call + 30
    let reportOnTime := filed ≤ abandoned + 30
    (letterOnTime ∧ reportOnTime ↔ filed ≤ call + 30) ∧
    (reportOnTime ∧ ¬letterOnTime ↔ call + 31 ≤ filed ∧ filed ≤ abandoned + 30) ∧
    (call + 30 ≤ abandoned → ¬letterOnTime) := by
  dsimp
  omega

--@ 1652 1655 1656 1659 | 法定审查人属于法定方案须涵盖的人员，不能以该职权自行批准其他人担任审查人；特定人员免调查也不等于脱离整个方案。错将调查例外当成主体例外，恰会漏掉有法定义务或属审查人的获豁免者 | 固定.053定义角色判断，.056(C)(1)(2)必涵盖与法定调查要素分别核对。.060(A)所列身份与证明均由外部判定，不涉及可选纳入或任何实际授权决定。最后一项检查由在任审查人任命他人的禁止。
theorem investigationVersusRole :
    ∀ reviewer duties exempt appoints : Bool,
      let required := duties || reviewer
      let investigate := required && !exempt
      let badAppointment := reviewer && appoints
      (required = true ∧ investigate = false ↔
        exempt = true ∧ (duties = true ∨ reviewer = true)) ∧
      (badAppointment = true ∧ investigate = false ↔
        reviewer = true ∧ appoints = true ∧ exempt = true) := by decide

--@ 1656 | 当事人启动异议至少有十日。若将对已提出异议者的最终不利决定放到该窗口闭合后，还必须等到联邦确认或更正。把十日当成唯一门槛会在答复当日或之前误放 | 仅.057的犯罪记录异议，假定十个完整日全部开放，额外假设窗口闭合后才终局。日序离散且答复当日与决定同日时按未证明先后保守处理。不推断自动失权或答复的实体效果。
theorem challengeAndReply (opened reply verdict : Nat) :
    let pastWindow := opened + 10 ≤ verdict
    let afterReply := reply < verdict
    ((pastWindow ∧ afterReply) ↔ max (opened + 10) (reply + 1) ≤ verdict) ∧
    ((pastWindow ∧ ¬afterReply) ↔ opened + 10 ≤ verdict ∧ verdict ≤ reply) := by
  dsimp
  omega

--@ 1654 | 当事人申请与机关自行启动是两条入口。排除机关自行启动只在无人申请而机关启动且三项必要判断齐备时影响裁量入口。已有申请不能填补任何一项否定判断 | 限.055(A)对三项肯定判断分别核验，保护事项合并为一个已审结条件。结论是可能进入豁免裁量，未处理B项或推导应当批准。
theorem petitionNotExemption :
    ∀ applied ownInitiative legal protectedInterest publicInterest : Bool,
      let eligible := legal && protectedInterest && publicInterest
      let canConsider := (applied || ownInitiative) && eligible
      (canConsider = true ∧ (applied && eligible) = false ↔
        applied = false ∧ ownInitiative = true ∧ legal = true ∧
        protectedInterest = true ∧ publicInterest = true) ∧
      (applied = true ∧ canConsider = false ↔ applied = true ∧
        (legal = false ∨ protectedInterest = false ∨ publicInterest = false)) := by decide

--@ 1655 1662 | 许可变更新纳入两套制度，两个实施时点均必须严格早于取得日。只核较早一个，会漏掉另一个恰好同日或更晚完成的情形 | 固定变更申请后首次双重纳入且无例外，.056(A)(2)与.063(A)(2)分别触发。以日期严格先后为观察粒度，同日按无在先证明计，其他义务独立。
theorem independentProgramPrerequisites (first second acquired : Nat) :
    ((first < acquired ∧ second < acquired) ↔ max first second < acquired) ∧
    ((min first second < acquired ∧ ¬(first < acquired ∧ second < acquired)) ↔
      (first < acquired ∧ acquired ≤ second) ∨ (second < acquired ∧ acquired ≤ first)) := by
  omega

--@ 1686 1687 | 两款下如均无法如期提供资料，附书面理由的延长申请仍须在各自期限内提出。第一请求未另定时限，第二另定期限，统一使用30日仅在第二期限较短且实际介于两界时误放 | 限.121(B)(4)与.122(D)(3)(k)，第一走.013认可方式，第二向指定主任书面请求。两函同日起算、同日分别送达，按日历日含末日，不推定获准。
theorem responseClock (specified lodged : Nat) :
    let separately := lodged ≤ 30 ∧ lodged ≤ specified
    (separately ↔ lodged ≤ min 30 specified) ∧
    ((lodged ≤ 30 ∧ ¬separately) ↔ specified < lodged ∧ lodged ≤ 30) ∧
    ((∀ day : Nat, (day ≤ 30 ∧ day ≤ specified) ↔ day ≤ 30) ↔ 30 ≤ specified) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro h
    exact ((h 30).mpr (Nat.le_refl 30)).2
  · intro h day
    omega

--@ 1701 | 核验办法D(5)并非必须先穷尽前四法。欲复核既有信息时同样能适用。只看是否无现成途径会错过主动复核，反之仅有机构回复而未记录仍不完整 | 固定.C核验义务已发生，仅判断机关确认D(5)独立路径。D(3)的紧急口头证明有十日书面确认条件，作为前四法有无现成依据之一按事后资料评价，不推定转移合法。
theorem independentConfirmation :
    ∀ other oralWithTimelyWriting checkAgain obtained recorded : Bool,
      let available := other || oralWithTimelyWriting
      let limited := !available && obtained && recorded
      let route := (!available || checkAgain) && obtained && recorded
      (route = true ∧ limited = false ↔
        available = true ∧ checkAgain = true ∧ obtained = true ∧ recorded = true) ∧
      (recorded = false → route = false) := by decide

--@ 1703 | 给予完整60日评议期和附送窗口内收到的意见是独立门槛。收到意见很早也不能缩短评议期，晚到的另一意见不自动落入这道随案附送门 | 固定.146(A)(2)的计划提交，已确定应征询组织，仅一份待核的意见，其他意见均妥善处理。送件时间为完整经过日数，窗口末日计入，晚到意见另依其他依据处理。
theorem commentPeriod (elapsed response : Nat) (included : Bool) :
    let waited := 60 ≤ elapsed
    let forwarded := response ≤ 60 → included = true
    (waited ∧ ¬(waited ∧ forwarded) ↔
      response ≤ 60 ∧ included = false ∧ 60 ≤ elapsed) ∧
    (included = true → ((waited ∧ forwarded) ↔ 60 ≤ elapsed)) ∧
    (60 < response → ((waited ∧ forwarded) ↔ 60 ≤ elapsed)) := by
  cases included <;> simp <;> omega

--@ 1682 1689 | 预缴信托在终止与退役时须足额，账面加入仍在持证人控制下的资产会误放。差额恰为尚未隔离的最低缺口，账面总额足够不消灭该缺口 | 只看.102定义与.125(C)预缴一法，固定事前、主管机关接受、合法现金或流动资产，金额及成本设为同一币种并在相关期间保持不变。无其他保证方式，不裁定豁免。
theorem isolatedTrust (segregated controlled costs : Nat) :
    (segregated + controlled ≥ costs ∧ segregated < costs ↔
      0 < costs - segregated ∧ costs - segregated ≤ controlled) ∧
    (∀ addition : Nat, costs ≤ segregated + addition ↔ costs - segregated ≤ addition) := by
  constructor
  · omega
  · intro addition
    omega

--@ 1689 1709 | 未发债非营利医院采用自保时，其余财务比率与承诺均合规，营运收入的门槛是全部当前估计合计的一百倍。分项逐一检查会把两项之间的共同缺口漏掉 | 仅.125(C)自保与.198附录G第II(B)(2)(d)。把该医院全部责任恰分两笔，同一计量单位，不采用证书替代额。保证及其他条件另已具备，不判许可。
theorem nonprofitHospital (one two revenue : Nat) :
    let eachOk := 100 * one ≤ revenue ∧ 100 * two ≤ revenue
    let totalOk := 100 * (one + two) ≤ revenue
    (totalOk → eachOk) ∧
    ((eachOk ∧ ¬totalOk) ↔
      100 * max one two ≤ revenue ∧ revenue < 100 * (one + two)) ∧
    ((∀ gross : Nat, (100 * one ≤ gross ∧ 100 * two ≤ gross) → 100 * (one + two) ≤ gross)
      ↔ (one = 0 ∨ two = 0)) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro h
    have m := h (100 * max one two) (by omega)
    omega
  · intro h gross both
    omega

--@ 1709 | 未发债医院前三道比例同时通过时，误用严格不等式恰会拒绝至少有一项等于界值的账本。收入低于支出时不得用自然数截断掩盖亏损 | 附录G第II(B)(2)(a)至(c)。所有分母均正，收入、支出、长期债务、固定资产净额、流动资产及折旧基金合计、流动负债假设非负整数同币值，不对显示值四舍五入。用交叉乘法避免负差截断。(d)与书面承诺另核。
theorem auditRatios (rev spent debt fixed liquid current : Nat)
    (hr : 0 < rev) (hf : 0 < fixed) (hc : 0 < current) :
    let ok := 100 * rev ≥ 100 * spent + 4 * rev ∧
      100 * debt ≤ 67 * fixed ∧ 100 * liquid ≥ 255 * current
    let strict := 24 * rev > 25 * spent ∧
      100 * debt < 67 * fixed ∧ 20 * liquid > 51 * current
    (ok → spent < rev ∧ debt < fixed ∧ current < liquid) ∧
    (ok ∧ ¬strict ↔ ok ∧
       (24 * rev = 25 * spent ∨ 100 * debt = 67 * fixed ∨ 20 * liquid = 51 * current)) := by
  dsimp
  omega

--@ 1709 | 若年度失格与自行取消两项同时适用，替代保证既须在财年末后120日内亦须在机关收函后90日内。财年末后第30日或后才收函时，90日时限不再缩短共同窗口。满足时限不代表未落实前即可取消 | 只算附录G第II(C)(3)与III(A)(B)期限交集，假定适用均已独立确认且书面通知有效，替代方式可接受，收函和落实日以财年末后的日序计，末日计入。不修订II(C)疑似错引，不判合同取消生效。
theorem guaranteeClocks (received replacement cancellation : Nat) :
    let both := replacement ≤ 120 ∧ replacement ≤ received + 90
    ((∀ date : Nat, date ≤ 120 → date ≤ received + 90) ↔ 30 ≤ received) ∧
    (both ↔ replacement ≤ min 120 (received + 90)) ∧
    (both ∧ ¬(both ∧ replacement ≤ cancellation) ↔
      cancellation < replacement ∧ replacement ≤ min 120 (received + 90)) := by
  dsimp
  refine ⟨?_, by omega, by omega⟩
  constructor
  · intro h
    have edge := h 120 (Nat.le_refl 120)
    omega
  · intro h date upper
    omega

--@ 1689 1709 | 达成财务测试不等于自保文书合格。公司高管或该机构高管可出具书面承诺，误限公司高管会在已达测试、由仅具机构职务者签具时排除一类合格文书 | 固定非营利主体，附录G第III(D)承诺的内容、收受方和其余保证要件均满足。仅核验身份、书面形式和测试合取，未据此批准经营活动。
theorem officerCommitment :
    ∀ passes writing corporation institution : Bool,
      let route := passes && writing && (corporation || institution)
      (route = true ∧ (passes && writing && corporation) = false ↔
        passes = true ∧ writing = true ∧ institution = true ∧ corporation = false) ∧
      (passes = true ∧ route = false ↔
        passes = true ∧ (writing = false ∨ (institution = false ∧ corporation = false))) := by decide

--@ 1720 1772 1773 | 书面个人通知与机关报告同有30日上限，另有报告副本不得晚于主管机关。三份都在30日内仍可能误放，恰在副本晚于报机关且两者都及时 | 固定.216(F)(G)和.284、.285均独立适用，持证人报告涉及一名已识别的职业人员，按各次发出日比较，同日起算、末日计入。三份文书分别核，未预设可以相互替代。
theorem individualCopy (individual filed copied : Nat) :
    let allThirty := individual ≤ 30 ∧ filed ≤ 30 ∧ copied ≤ 30
    let actual := individual ≤ 30 ∧ filed ≤ 30 ∧ copied ≤ filed
    (actual → allThirty) ∧
    ((allThirty ∧ ¬actual) ↔
      individual ≤ 30 ∧ filed < copied ∧ copied ≤ 30) ∧
    (filed ≤ 30 → ((∀ day : Nat, day ≤ 30 → day ≤ filed) ↔ filed = 30)) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  intro valid
  constructor
  · intro h
    have last := h 30 (Nat.le_refl 30)
    omega
  · intro last day validDay
    omega

--@ 1720 1763 1772 | 有主管授权与完整本地工作档案不等于已向机关交代授权依据。若只查报告中的日期，漏掉的恰是日期齐备但缺授权人姓名或签字授权件信息的情形 | 固定.216适用，档案已按.266齐全，其余.284事项齐备，把.284对.266所需信息的引入理解为需向机关交代相应信息，不判原件必须附送。
theorem informationNotJustDate :
    ∀ localComplete dated identified explained : Bool,
      let abbreviated := localComplete && dated
      let full := abbreviated && identified && explained
      (abbreviated = true ∧ full = false ↔
        localComplete = true ∧ dated = true ∧
          (identified = false ∨ explained = false)) := by decide

--@ 1719 1770 1771 | 七个月延后评估记录及报告的许可不能覆盖另行触发的即时通知和30日书面报告。只排除即时通知的误放恰为尚有独立书面报告义务者 | 以.214(D)原可延后情形为一道独立前提。只考察同一事项，.282仅保留A，排除其余触发；.283(A)(1)自动承接.282，other表示另有独立.283依据。未把延后许可扩展到其他报告。
theorem delayedAssessmentNotReports :
    ∀ qualifies immediate other : Bool,
      let written := immediate || other
      let delay := qualifies && !immediate && !written
      let partialCheck := qualifies && !immediate
      (delay = true ↔ qualifies = true ∧ written = false) ∧
      (partialCheck = true ∧ delay = false ↔
        qualifies = true ∧ immediate = false ∧ other = true) := by decide

--@ 1725 1776 | 检测结果须备查，触发报告时另有即时通知与五日内书面报告。只检查后者会漏掉未备查、未即时通知和未写清纠正措施三类，可同时漏掉多类 | 仅审查.223(D)(G)与.288，固定已经触发，书面件其他字段和格式齐全。按各项是否合规这一外部事实判断，不解释技术标准。
theorem threeDestinations :
    ∀ available immediate withinFive corrective : Bool,
      let complete := available && immediate && withinFive && corrective
      (withinFive = true ∧ complete = false ↔
        withinFive = true ∧
          (available = false ∨ immediate = false ∨ corrective = false)) ∧
      (immediate = false → complete = false) := by decide

--@ 1726 1760 1689 | 三年一般留存条款受专款覆盖。退役记录的终止时点较晚时，机械套三年会提前放行；若终止更早，两项要求一律取较长也会多延一段 | 固定.225(B)明确指定的资料，已列入.125(C)(8)且无.263(B)情形。按Notwithstanding为替代读法，只比较这两项期间。由建档起算，终止按周年计，其他保管理由独立。
theorem recordOverride (age terminated : Nat) :
    let ordinary := age < 3
    let special := age < terminated
    ((special ∧ ¬ordinary) ↔ 3 ≤ age ∧ age < terminated) ∧
    ((age < max 3 terminated ∧ ¬special) ↔ terminated ≤ age ∧ age < 3) ∧
    ((∀ n : Nat, n < 3 ↔ n < terminated) ↔ terminated = 3) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  constructor
  · intro h
    have left := h 2
    have right := h 3
    omega
  · intro h n
    omega

--@ 1733 1742 | 同一持证人同时适用两套书面程序，已有一份通用文件并不证明记录管理与使用时限两项已纳入，也不证明另一类程序已执行。两组各自通过时才能共同通过 | 固定.233书面程序清单与.242(E)均适用，假设单一文件可承载两组程序，.242(E)程序本身已制定、更新并保存，其他清单要求均满足。只论档案与执行证据。
theorem separateProcedures :
    ∀ recordPolicies useLimits followed consideration : Bool,
      let first := recordPolicies && useLimits
      let second := followed && consideration
      (first = true ∧ (first && second) = false ↔
        recordPolicies = true ∧ useLimits = true ∧ (followed = false ∨ consideration = false)) ∧
      (second = true ∧ (first && second) = false ↔
        followed = true ∧ consideration = true ∧ (recordPolicies = false ∨ useLimits = false)) := by decide

--@ 1741 1754 1766 | 容器用途结束解除一项用途维系的书面记录门槛，却不终止已经成立的处置档案义务。即使适用.255(A)的拟制，按共同用途时钟结案仍会漏掉许可未终止的部分 | 单一持证人两套不同档案。先前符合.241(E)且书面记录可利用，.255(A)处置已合法成立，.269仅一项相关许可，排除历史埋置情形和其他保管原因。只比较保留期限。
theorem purposeAndLicense :
    ∀ stillUsed licenseActive purposeRecord disposalRecord : Bool,
      let short := !stillUsed || (purposeRecord && disposalRecord)
      let actual := (!stillUsed || purposeRecord) && (!licenseActive || disposalRecord)
      (short = true ∧ actual = false ↔
        stillUsed = false ∧ licenseActive = true ∧ disposalRecord = false) ∧
      (actual = true ∧ short = false ↔
        stillUsed = true ∧ purposeRecord = true ∧ licenseActive = false ∧ disposalRecord = false) := by decide

--@ 1743 | 先退出控制后实际搬离时，只检查搬离前30日会漏掉控制提前移交的情形，两个事由分别核验的共同最迟通知界由较早一日决定 | 同一主体符合非豁免及可能受影响场所条件，两个事件都采取至少30日事前书面通知读法。假设同一份合格通知涵盖二者，不判送达争议。
theorem priorNotice (notified vacated relinquished : Nat) :
    let byVacating := notified + 30 ≤ vacated
    let byControl := notified + 30 ≤ relinquished
    ((byVacating ∧ byControl) ↔ notified + 30 ≤ min vacated relinquished) ∧
    (byVacating ∧ ¬byControl ↔ relinquished < notified + 30 ∧ notified + 30 ≤ vacated) ∧
    (byVacating ∧ ¬byControl → relinquished < vacated) := by
  dsimp
  omega

--@ 1755 | 发给收件方的清单必须带产生者证明。另项报告对象按E项从联邦地区主管换为州机关，给错一方和重复要求两方的误差方向相反 | 固定.256(B)(1)(C)(E)均独立适用，前置联邦义务由外部核定。只判断相应资料已按时发送给哪一方，额外副本无其他限制。
theorem recipientsAreDifferent :
    ∀ consignee certified state federal : Bool,
      let manifest := consignee && certified
      let stateFiled := manifest && state
      let unrevised := manifest && federal
      let double := manifest && federal && state
      (unrevised = true ∧ stateFiled = false ↔ manifest = true ∧ federal = true ∧ state = false) ∧
      (stateFiled = true ∧ double = false ↔ manifest = true ∧ state = true ∧ federal = false) := by decide

--@ 1829 1837 | 处方与获批筛查计划是两条入口。只核处方签字者有某地执照会在仅有州外执照且无获批计划时误放。强求两条齐全则会拒绝任一单独成立者 | 限.410(G)的要件，并依.402限定麻州持牌。处方签字者均为相应职业，执照以麻州认可事实判定。无其他互认、特别许可或例外。并不认定在一般规范下仅此即够。
theorem prescriptionOrProgram :
    ∀ prescribed localLicense approved : Bool,
      let qualified := prescribed && localLicense
      let correct := qualified || approved
      ((prescribed || approved) = true ∧ correct = false ↔
        prescribed = true ∧ localLicense = false ∧ approved = false) ∧
      (correct = true ∧ (qualified && approved) = false ↔ qualified ≠ approved) := by decide

--@ 1837 1839 | 申请所需的阅片人姓名地址与解读筛查结果者姓名地址，若为同一人且允许一份资料两用则新增信息门槛冗余；两人不同则可能改变结论，执行人员资格与监督人资格仍各自必需 | 仅.410(H)明确转引.421附录B的计划。两职均存在且各一人，同人时视为一份可复用信息，异人分别审查，不据其他条款改号。固定其余申报字段完备。
theorem interpretationAddresses :
    ∀ operator supervisor reader samePerson second : Bool,
      let base := operator && supervisor && reader
      let extended := base && (samePerson || second)
      (base = true ∧ extended = false ↔
        operator = true ∧ supervisor = true ∧ reader = true ∧
        samePerson = false ∧ second = false) ∧
      ((∀ o s r b : Bool, (o && s && r) = ((o && s && r) && (samePerson || b))) ↔
        samePerson = true) := by decide

--@ 1829 1844 1845 | 两套定义共用同一职业称谓。麻州相应登记齐备时，只有列名专业学位而无任何列名认证者，可能满足.402学位途径但无法通过.432转引.433(D)的资格门；共同认证可消除这一差异 | 固定两类登记均齐备，除列明学位与加拿大机构认证外的其他选项全部排除，两个制度分别核验，不主张一般互认或排除规定。
theorem sameProfessionalTitle :
    ∀ degree canadian : Bool,
      let general := degree || canadian
      let specific := canadian
      (general = true ∧ specific = false ↔ degree = true ∧ canadian = false) ∧
      ((∀ hasDegree : Bool, (hasDegree || canadian) = canadian) ↔ canadian = true) := by decide

--@ 1847 1848 1849 | 两类机器校验档案都需负责物理师签名。另项仪表校验与两类定期检查要求实际执行者签名。把负责人签名扩展至所有栏目，会在有一份执行人未签时误放 | 角色分离场景。两套机器与一项仪表的五份记录均在保留期，按各份档案收齐相应签名，其他要件和另外的复核均具备。仅比较档案。
theorem threeSignatureRoles :
    ∀ leads instrument firstChecker secondChecker : Bool,
      let ready := leads && instrument && firstChecker && secondChecker
      (leads = true ∧ ready = false ↔ leads = true ∧
        (instrument = false ∨ firstChecker = false ∨ secondChecker = false)) ∧
      (ready = true → (firstChecker && secondChecker) = true) := by decide

--@ 1801 1819 | 档案须同时区分现行与被替换文本。旧版仍在五年期内，不能据其记载的记录管理和事故通知说明补足内容有缺的现行版；新文本齐全也不当然可缺旧本 | 两份程序文本，登记未终止，其他内容合格。仅.325(A)(10)(13)内容和.369独立档案要求。.325(B)末尾交叉引用对象不合，不作为.369适用依据。
theorem twoVersions :
    ∀ current recordPolicies notifyPolicies stillWithinFive prior : Bool,
      let live := current && recordPolicies && notifyPolicies
      let complete := live && (!stillWithinFive || prior)
      (live = true ∧ complete = false ↔
        live = true ∧ stillWithinFive = true ∧ prior = false) ∧
      (current = true ∧ prior = true ∧ complete = false ↔
        current = true ∧ prior = true ∧ (recordPolicies = false ∨ notifyPolicies = false)) := by decide

--@ 1850 1851 | 新装和既有房间的特定升级是两项并列触发。即使房间已获相应核准，若属于新装也不能因此免交基本信息。对已经提交的申请，漏负责人登记号或主管电话都会影响齐备性 | 仅.439(B)及其明确援引的.440附录A第I.A项，限定新装优先独立触发这一文义。审批决定与事前送件分开，固定其他所需信息与房间号已经提交。
theorem firstFiling :
    ∀ newInstall higher roomApproved preparerId supervisorPhone : Bool,
      let correct := newInstall || (higher && !roomApproved)
      let narrow := (newInstall || higher) && !roomApproved
      let content := preparerId && supervisorPhone
      (correct = true ∧ narrow = false ↔ newInstall = true ∧ roomApproved = true) ∧
      (correct = true ∧ (correct && content) = false ↔
        correct = true ∧ (preparerId = false ∨ supervisorPhone = false)) := by decide

--@ 1859 1932 | 未专门列举事项采用.589时，已递交签署的申请正本及副本也只解决其中一关。新增说明缺漏和未取得许可证内书面批准分属两个不同阶段 | 固定.589适用的首次申请，其他信息与程序齐备，.507(C)为变更续期另案，.507(D)说明单核。批准作为独立外部事实，不主张形式完备即取得批准。
theorem addedApplicationAndApproval :
    ∀ signed original copy supplemental writtenApproval : Bool,
      let initial := signed && original && copy
      let submitted := initial && supplemental
      let checks := submitted && writtenApproval
      (initial = true ∧ checks = false ↔
        (initial = true ∧ supplemental = false) ∨ (submitted = true ∧ writtenApproval = false)) ∧
      (submitted = true ∧ checks = false → (initial = true ∧ supplemental = true)) := by decide

--@ 1878 | 厂商推荐与机关核准是书面程序依据的两条路径。将二者改为兼具只在书面成文且按章实施、两种依据恰具一项时改变审核。两种来源都在也不能豁免按章执行 | 固定.531的一项适用设备，推荐或批准分别涵盖所需内容与频率，执行事实外部给定。仅比较文书依据与执行。
theorem procedureAndCompliance :
    ∀ written manufactured approved observed : Bool,
      let accepted := written && (manufactured || approved) && observed
      let rigid := written && manufactured && approved && observed
      (accepted = true ∧ rigid = false ↔
        written = true ∧ observed = true ∧ manufactured ≠ approved) ∧
      (observed = false → accepted = false) := by decide

--@ 1888 | 以每月固定日生成一件档案为例，三年保留期使相隔一月的相邻两份记录在同一次查档时可能只有较新一份仍在期内。恰在第一件满36个月的月度观察点发生 | 固定.542(E)的记录均已建立，取同月日周年口径，起算从形成日计，忽略其他保留规则。第二件形成后才开始比较。
theorem monthlyFiles (months : Nat) (afterSecond : 1 ≤ months) :
    let old := months < 36
    let recent := months - 1 < 36
    (old → recent) ∧
    (recent ∧ ¬old ↔ months = 36) ∧
    (¬old ∧ ¬recent ↔ 37 ≤ months) := by
  dsimp
  omega

--@ 1963 | 程序修订中的内部审查批准不能代替事前受教和受测。规定的其他条件均成立时，若放宽为批准后只需二者之一，有且只有恰缺一项的档案被多放行 | 仅.673(C)无机关批准路径的必要条件。固定原申请一致与其余实体条件满足，内部审查和批准分列，一名适用人员，按启用前的合格记录判断，不推导实际可以启用。
theorem approvalAndInstruction :
    ∀ reviewed approved instructed tested : Bool,
      let admin := reviewed && approved
      let full := admin && instructed && tested
      let loose := admin && (instructed || tested)
      (loose = true ∧ full = false ↔
        reviewed = true ∧ approved = true ∧ instructed ≠ tested) ∧
      (admin = true ∧ loose = false ↔ admin = true ∧ instructed = false ∧ tested = false) := by decide

--@ 1966 | 审批对象分别为方法和执行人员。两种批准各自由列明机关之一提供时，同一机关包办不是这两项文字本身的必要条件。强求一致时的差异仅发生在跨机关且没有共同出具方 | 固定.679(A)两个批准对象都应审查，限两个列明机关，排除其他机关认可及其他例外。只核批准证据主体的逻辑组合，不评价跨域许可有效性。
theorem independentApprovals :
    ∀ methodA methodB personA personB : Bool,
      let accepted := (methodA || methodB) && (personA || personB)
      let same := (methodA && personA) || (methodB && personB)
      (same = true → accepted = true) ∧
      (accepted = true ∧ same = false ↔
        (methodA = true ∧ methodB = false ∧ personA = false ∧ personB = true) ∨
        (methodA = false ∧ methodB = true ∧ personA = true ∧ personB = false)) := by decide

--@ 2003 2005 | 两类许可共需已核准的质量保证制度。第一类的证书与援引资料齐全，不能代替第二类另需的复验文件。误把第一类清单套到第二类，恰在共有材料齐全而欠复验文件时改变判断 | 限.777(B)(C)(1)证书方式与.780(C)(D)(1)通常分支，排除.780例外。两个独立案的制度、证书、引用资料齐备标志假定相等，不推定同一证书可互换。
theorem distinctCertificateFiles :
    ∀ program certificate referenced validation : Bool,
      let domestic := program && certificate && referenced
      let other := domestic && validation
      (domestic = true ∧ other = false ↔
        program = true ∧ certificate = true ∧ referenced = true ∧ validation = false) ∧
      ((∀ valid : Bool, domestic = (domestic && valid)) ↔ domestic = false) := by decide

--@ 2003 2005 2017 2018 | 两项许可的质量保证工作可委托，责任不随之转移。把受托人存在视为文书和执行的当然替代时，恰在已批准、已委托但缺书面程序或未按章执行时误判 | 仅.777(B)及.780(C)明确援引.791至.797的常规范围，固定主管机关认可制度的判断与持续执行分开，排除其他例外。不推导机关撤证或追责后果。
theorem delegationAndResponsibility :
    ∀ approved delegated written followed : Bool,
      let real := approved && written && followed
      let proxy := approved && (delegated || (written && followed))
      (real = true → proxy = true) ∧
      (proxy = true ∧ real = false ↔
        approved = true ∧ delegated = true ∧ (written = false ∨ followed = false)) := by decide

--@ 2015 | 先有延期联系，继而撤销已经预告的事项。即使先前收件各方都已获撤销通知，仍可能漏送主管机关、漏标原预告或漏存档案中的一份 | 仅.790(E)(F)两项触发均已独立成立，撤销性质已明示，均在三年内，收件集合含法定被指定人，其他文书已另备。
theorem cancellationFiles :
    ∀ priorRecipients director identified contactFile cancellationCopy : Bool,
      let recalled := priorRecipients && director && identified
      let records := contactFile && cancellationCopy
      (priorRecipients = true ∧ (recalled && records) = false ↔
        (priorRecipients = true ∧ (director = false ∨ identified = false)) ∨
        (recalled = true ∧ (contactFile = false ∨ cancellationCopy = false))) := by decide

--@ 1650 1651 | 被州规调整的主体不能仅凭落入规范范围推出另有持有许可。固定只审进出口分支时，误把管辖当成许可的差异只出现在场所项成立或进出口境内段成立而独立许可缺失时 | 限定.052(A)与(B)(2)独立适用问题，场所触发、受规制进出口及独立许可由外部给定，排除B(1)的独立适用。未讨论境外法律和执法措施。
theorem regulationIsNotPermission :
    ∀ site importExport domestic permit : Bool,
      let covered := site || (importExport && domestic)
      let presumed := permit || covered
      (presumed = true ∧ permit = false ↔
        permit = false ∧ (site = true ∨ (importExport = true ∧ domestic = true))) ∧
      (domestic = false ∧ site = false → presumed = permit) := by decide

--@ 1734 1735 | 提交需求说明与证明仅能进入机关裁量，不能由申请齐备直接推出获准或免除依法另加的限制。误把资料齐备当充分，有两类误差，尚未授权与已经授权但另项限制未满足 | 固定.235申请的适用范围、.234另加限制的合法目的均由外部确认。是否已事前获批、限制内容与履行分别外部给定，只审文件，不评价具体技术主张。
theorem authorityAndApplication :
    ∀ need demonstration authorized restriction satisfied : Bool,
      let application := need && demonstration
      let checks := application && authorized && (!restriction || satisfied)
      (application = true ∧ checks = false ↔
        (application = true ∧ authorized = false) ∨
        (application = true ∧ authorized = true ∧ restriction = true ∧ satisfied = false)) ∧
      (authorized = false → checks = false) := by decide

--@ 1749 | 1999年7月1日之后的申请另有描述要求。把该日期也加给持证人的持续性尽力义务，会在早期或当日申请且现在已经持证、尽力义务未满足时漏检 | 同一申请人已经持证，单测.249(A)的退役说明和(B)的持续尽力条件，实体评价均外部给定。立法日期取严格之后，排除其他适用条文。
theorem applicationDateAndLicensee :
    ∀ later described efforts : Bool,
      let paperwork := !later || described
      let proper := paperwork && efforts
      let datedBoth := !later || (described && efforts)
      (datedBoth = true ∧ proper = false ↔ later = false ∧ efforts = false) ∧
      (efforts = true ∧ proper = false ↔ later = true ∧ described = false ∧ efforts = true) := by decide

--@ 1751 1766 | 提出申请与获准后记录留存处在不同阶段。只核邻近设施说明不能证明处置发生、也不证明档案保管合格。把申请日当作已发生事件，会对未处置事项误加留存义务 | 仅.252适格申请人后来成为持证人，其他申请要件齐全，若处置发生则假设另经批准并依.252完成，.269(A)(B)的唯一许可仍有效。只比较文书义务。
theorem proposalAndLedger :
    ∀ nature location occurred retained : Bool,
      let submitted := nature && location
      let correct := submitted && (!occurred || retained)
      let premature := submitted && retained
      (correct = true ∧ premature = false ↔
        nature = true ∧ location = true ∧ occurred = false ∧ retained = false) ∧
      (submitted = true ∧ correct = false ↔
        submitted = true ∧ occurred = true ∧ retained = false) := by decide

--@ 1828 1838 | 合格个人亲自参与或监督并不取代依法另须提交的图纸及基础假设。只核图纸时的遗漏，恰在假设未备齐。受监督而未亲自参与亦不能解除这些独立要求 | 限.401责任主体且.420审批事项也已经独立触发。图纸所列项目与所依据假设的提交分别检查，明确不靠.030错引认定.420。排除能否以电子文件代替的问题。
theorem plansAndAssumptions :
    ∀ direct supervised plans assumptions : Bool,
      let actor := direct || supervised
      let ready := actor && plans && assumptions
      ((actor && plans) = true ∧ ready = false ↔
        actor = true ∧ plans = true ∧ assumptions = false) ∧
      (supervised = true ∧ ready = false ↔
        supervised = true ∧ (plans = false ∨ assumptions = false)) := by decide

--@ 1957 1960 1961 | 1993年7月1日为共同界日，.653(A)看初次发证，.659和.661看开工。若开工不晚于初发，项目恰在开工不晚于界日而初发晚于界日时仅落在前一时间门，续发日期不能替代初发 | 固定三项各自实体对象条件，假设开工不晚于初发。按同一日序日历，界日作为参数，after取严格大于。只比这三项的日期门，不判断此前项目的其他要求。
theorem twoHistoricalDates (cut started initial renewal : Nat)
    (seq : started ≤ initial) (later : initial ≤ renewal) :
    let licenseGate := cut < initial
    let constructionGate := cut < started
    (constructionGate → licenseGate) ∧
    (licenseGate ∧ ¬constructionGate ↔ started ≤ cut ∧ cut < initial) ∧
    (cut < renewal ∧ ¬licenseGate ↔ initial ≤ cut ∧ cut < renewal) ∧
    (licenseGate → cut < renewal) := by
  dsimp
  omega

--@ 1997 1999 2000 | 某一许可门通过不能替代并行规范。联邦运输机关规则不直接适用时，州规仍可要求遵循相应标准并向州主管提交相关通知。若审核器一律略去这一分支，缺相应通知者仍会被误放 | 固定.773所问交付或运输范围、未适用.775例外、.774(B)已触发且有一份所指通知，其他事项另核。许可任一适用方式均由外部给定，不裁判联邦优先效力。
theorem approvalAndAdditionalRequirements :
    ∀ general specific standards notice : Bool,
      let authorized := general || specific
      let complete := authorized && standards && notice
      (authorized = true ∧ complete = false ↔
        (general = true ∨ specific = true) ∧ (standards = false ∨ notice = false)) ∧
      ((authorized && standards) = true ∧ complete = false ↔
        authorized = true ∧ standards = true ∧ notice = false) := by decide
end MA.Licensing71.Licensing
#print axioms MA.Licensing71.Licensing.parallelRetention
#print axioms MA.Licensing71.Licensing.oppositeClocks
#print axioms MA.Licensing71.Licensing.completionOrCreation
#print axioms MA.Licensing71.Licensing.inventoryAndLog
#print axioms MA.Licensing71.Licensing.inventoryFormat
#print axioms MA.Licensing71.Licensing.twoTestDates
#print axioms MA.Licensing71.Licensing.licenceOrFive
#print axioms MA.Licensing71.Licensing.archiveStarts
#print axioms MA.Licensing71.Licensing.revisionsAndCopies
#print axioms MA.Licensing71.Licensing.coordinationIsNotMaintenance
#print axioms MA.Licensing71.Licensing.suspicionException
#print axioms MA.Licensing71.Licensing.laterInformation
#print axioms MA.Licensing71.Licensing.jointTransactions
#print axioms MA.Licensing71.Licensing.lastVisit
#print axioms MA.Licensing71.Licensing.calendarYears
#print axioms MA.Licensing71.Licensing.twoFormats
#print axioms MA.Licensing71.Licensing.registrationOrThree
#print axioms MA.Licensing71.Licensing.reportIdentity
#print axioms MA.Licensing71.Licensing.deviceOrDate
#print axioms MA.Licensing71.Licensing.identifierReading
#print axioms MA.Licensing71.Licensing.pairedSerials
#print axioms MA.Licensing71.Licensing.releaseAndService
#print axioms MA.Licensing71.Licensing.surveyContents
#print axioms MA.Licensing71.Licensing.threeTrainingFiles
#print axioms MA.Licensing71.Licensing.twoSurveySignatures
#print axioms MA.Licensing71.Licensing.lifetimeAndLastUse
#print axioms MA.Licensing71.Licensing.serviceAndLicence
#print axioms MA.Licensing71.Licensing.performerNotReviewer
#print axioms MA.Licensing71.Licensing.nameVersusSignature
#print axioms MA.Licensing71.Licensing.pharmacistCredit
#print axioms MA.Licensing71.Licensing.independentPharmacyRoutes
#print axioms MA.Licensing71.Licensing.listedAndPreviouslyAuthorized
#print axioms MA.Licensing71.Licensing.staleQualification
#print axioms MA.Licensing71.Licensing.minimumClassHours
#print axioms MA.Licensing71.Licensing.transferNotTransitive
#print axioms MA.Licensing71.Licensing.threeDistinctCarryovers
#print axioms MA.Licensing71.Licensing.sharedCredentialsDifferentGates
#print axioms MA.Licensing71.Licensing.concurrentEvidence
#print axioms MA.Licensing71.Licensing.professionAndDevice
#print axioms MA.Licensing71.Licensing.designAndDocuments
#print axioms MA.Licensing71.Licensing.admissionIsNotArchiving
#print axioms MA.Licensing71.Licensing.noticeAndDailyPenalty
#print axioms MA.Licensing71.Licensing.agreementSurvivesCompletion
#print axioms MA.Licensing71.Licensing.latestIsNotAll
#print axioms MA.Licensing71.Licensing.defectsAtTwoStages
#print axioms MA.Licensing71.Licensing.temporaryFiles
#print axioms MA.Licensing71.Licensing.parallelLetters
#print axioms MA.Licensing71.Licensing.investigationVersusRole
#print axioms MA.Licensing71.Licensing.challengeAndReply
#print axioms MA.Licensing71.Licensing.petitionNotExemption
#print axioms MA.Licensing71.Licensing.independentProgramPrerequisites
#print axioms MA.Licensing71.Licensing.responseClock
#print axioms MA.Licensing71.Licensing.independentConfirmation
#print axioms MA.Licensing71.Licensing.commentPeriod
#print axioms MA.Licensing71.Licensing.isolatedTrust
#print axioms MA.Licensing71.Licensing.nonprofitHospital
#print axioms MA.Licensing71.Licensing.auditRatios
#print axioms MA.Licensing71.Licensing.guaranteeClocks
#print axioms MA.Licensing71.Licensing.officerCommitment
#print axioms MA.Licensing71.Licensing.individualCopy
#print axioms MA.Licensing71.Licensing.informationNotJustDate
#print axioms MA.Licensing71.Licensing.delayedAssessmentNotReports
#print axioms MA.Licensing71.Licensing.threeDestinations
#print axioms MA.Licensing71.Licensing.recordOverride
#print axioms MA.Licensing71.Licensing.separateProcedures
#print axioms MA.Licensing71.Licensing.purposeAndLicense
#print axioms MA.Licensing71.Licensing.priorNotice
#print axioms MA.Licensing71.Licensing.recipientsAreDifferent
#print axioms MA.Licensing71.Licensing.prescriptionOrProgram
#print axioms MA.Licensing71.Licensing.interpretationAddresses
#print axioms MA.Licensing71.Licensing.sameProfessionalTitle
#print axioms MA.Licensing71.Licensing.threeSignatureRoles
#print axioms MA.Licensing71.Licensing.twoVersions
#print axioms MA.Licensing71.Licensing.firstFiling
#print axioms MA.Licensing71.Licensing.addedApplicationAndApproval
#print axioms MA.Licensing71.Licensing.procedureAndCompliance
#print axioms MA.Licensing71.Licensing.monthlyFiles
#print axioms MA.Licensing71.Licensing.approvalAndInstruction
#print axioms MA.Licensing71.Licensing.independentApprovals
#print axioms MA.Licensing71.Licensing.distinctCertificateFiles
#print axioms MA.Licensing71.Licensing.delegationAndResponsibility
#print axioms MA.Licensing71.Licensing.cancellationFiles
#print axioms MA.Licensing71.Licensing.regulationIsNotPermission
#print axioms MA.Licensing71.Licensing.authorityAndApplication
#print axioms MA.Licensing71.Licensing.applicationDateAndLicensee
#print axioms MA.Licensing71.Licensing.proposalAndLedger
#print axioms MA.Licensing71.Licensing.plansAndAssumptions
#print axioms MA.Licensing71.Licensing.twoHistoricalDates
#print axioms MA.Licensing71.Licensing.approvalAndAdditionalRequirements
