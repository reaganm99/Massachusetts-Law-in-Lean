import Std

namespace MA.Elections53

-- First Wednesday is an input day within the relevant month. The month
-- itself differs by office. No business-day conversion is made.
abbrev januaryDelivery (day firstWed : Nat) (exam cert schedules : Bool) :=
  day=firstWed ∧ exam=true ∧ cert=true ∧ schedules=true
abbrev inspectRecord (interested original corrected usedForCertification : Bool) :=
  interested=true ∧ usedForCertification=false ∧ (original=true ∨ corrected=true)

--@ 26286 | 选票记录更正本与原件同受利害关系人查阅规则，元月首周三交议会还须附票数表 | 限认证后法定副本，交送等专门用途除外，未推断其他公开记录权
theorem accessToBoth (c : Bool) :
    inspectRecord true (!c) c false ∧ ¬inspectRecord false (!c) c false ∧
    ¬inspectRecord true false false false ∧ ¬inspectRecord true (!c) c true ∧
    januaryDelivery 6 6 true true true ∧ ¬januaryDelivery 6 6 true true false := by
  cases c <;> decide

abbrev contestHearing (votes total petition hearing : Nat) :=
  0<total ∧ total≤5*votes ∧ petition≤7 ∧ petition+3≤hearing ∧ hearing≤petition+7
abbrev joined (petitions persons : Nat) := 1<petitions ∨ 1<persons

--@ 26288 26292 | 选举人争议单一申请质疑两人即可能合并听审，申请第七日仍能第十四日听审 | 公告已列申请人，日从公告起计，担保、定式、公告、送达另足，合并属裁量
theorem joinAndHearing :
    joined 1 2 ∧ joined 2 1 ∧ ¬joined 1 1 ∧
    contestHearing 20 100 7 14 ∧ ¬contestHearing 19 100 7 14 ∧
    ¬contestHearing 20 100 8 14 := by decide

abbrev immunity (testified related perjuryHere : Bool) :=
  testified=true ∧ related=true ∧ perjuryHere=false
abbrev heard (petitioner contestant : Bool) := petitioner=true ∨ contestant=true

--@ 26292 | 非当事人不获作为一方陈述的资格，按本条作证所涉事项的文字豁免也不涵盖在此作伪证的追诉 | 仅总统选举人争议，不裁断联邦自证其罪保障
theorem testimonyException :
    ¬heard false false ∧ heard false true ∧ immunity true true false ∧
    ¬immunity true true true ∧ ¬immunity true false false := by decide

abbrev registerReview (suffolk : Bool) (elapsed nextFirstWed : Nat) :=
  if suffolk then elapsed≤10 else elapsed=nextFirstWed
abbrev commissionerReview (suffolk nantucket : Bool) (elapsed nextFirstWed deposit : Nat) :=
  suffolk=false ∧ nantucket=false ∧ elapsed=nextFirstWed ∧
    elapsed≤deposit ∧ deposit≤elapsed+3

--@ 26293 26294 | 假设选后第29天是次月首周三，一般地区登记官计票及县委员审核用该日，Suffolk登记官十日窗已过 | 仅机关仍在且有适用选举，县委员材料三日内交存，排除两例外县
theorem reviewCalendars :
    registerReview false 29 29 ∧ ¬registerReview true 29 29 ∧ registerReview true 10 29 ∧
    commissionerReview false false 29 29 32 ∧ ¬commissionerReview false false 29 29 33 ∧
    ¬commissionerReview true false 29 29 32 ∧ ¬commissionerReview false true 29 29 32 := by decide

-- Exact cents. For electors only complete five-mile blocks are tested.
def electorCost (days blocks : Nat) := 300*days+100*blocks
def examinerCost (days miles : Nat) := 300*days+10*miles

--@ 26294 26322 | 两种职位在同日数及各自可报销的相同整五英里数下，每五英里差五十美分 | 选举人仅住宅到会址，审查员为往返，非同一物理行程；不处理零头
theorem travelUnits (d b : Nat) :
    electorCost d b=examinerCost d (5*b)+50*b ∧
    (electorCost d b=examinerCost d (5*b) ↔ b=0) := by
  unfold electorCost examinerCost; omega

-- Chosen, present and entitled are different populations.
def entitlement (senators representatives : Nat) := senators+representatives
abbrev legislativeFill (total chosen : Nat) := 2*chosen ≤ total
abbrev electorFill (total chosen : Nat) (death absent : Bool) :=
  chosen<total ∨ death=true ∨ absent=true

--@ 26309 26325 | 总席数等于参众院名额之和，过半已选但未齐时，初审不足多数与会时不足全数的补足触发不同 | 同一静态人数供两阶段比较，不假定首阶段后没有实际补足
theorem incompleteMajority (s r chosen : Nat) :
    (¬legislativeFill (entitlement s r) chosen ∧
     electorFill (entitlement s r) chosen false false) ↔
    s+r < 2*chosen ∧ chosen < s+r := by
  simp [legislativeFill,electorFill,entitlement]

abbrev meeting (federalDay stateHouse : Bool) (minutes : Nat) :=
  federalDay=true ∧ stateHouse=true ∧ minutes=15*60

--@ 26309 26321 | 联邦指定日在州议会大厦下午三时召开，原已选满但有人缺席也有到会选举人补位路径 | 本州公民补齐，联邦日期外部给出，未代替州务卿主持及记录要求
theorem meetingAbsence :
    meeting true true 900 ∧ ¬meeting true true 899 ∧ ¬meeting false true 900 ∧
    electorFill 11 11 false true ∧ ¬electorFill 11 11 false false := by decide

abbrev afterResignation (effective election : Nat) :=
  145≤election ∧ election≤160 ∧ effective<election

--@ 26312 | 辞呈提交日起算，默认补选145至160天与生效后严格条件共存，当且仅当生效日在第160天之前 | 只取§140(a)适用的国会空缺，无偶数年特殊改期，日差为整天
theorem possibleDate (effective : Nat) :
    (∃ day, afterResignation effective day) ↔ effective<160 := by
  constructor
  · rintro ⟨day,_,h,k⟩; omega
  · intro h; exact ⟨160,by decide,by decide,h⟩

--@ 26312 | 误从生效日起算可将本来合格的第150日选举排除，并将提交后第170日误放 | 假定辞呈第20日生效，非特殊改期
theorem twoEpochs :
    afterResignation 20 150 ∧ ¬afterResignation 0 (150-20) ∧
    ¬afterResignation 20 170 ∧ afterResignation 0 (170-20) := by decide

-- Vacancy only, not failure to choose. Inputs use a fixed ordinary
-- non-leap year (Feb 1 = 32 and Apr 10 = 100).
abbrev issuePrecepts (senator seatOnBallot : Bool) (vacancy : Nat) :=
  vacancy≤32 ∨ (senator=true ∧ 100<vacancy ∧ seatOnBallot=false)
abbrev pairedElection (seatOnBallot : Bool) (vacancy primary : Nat) :=
  issuePrecepts true seatOnBallot vacancy ∧ 100<vacancy ∧ vacancy+70≤primary

--@ 26312 26326 | 偶数平年四月十日后，仅同一席本年不按§152改选时走参议员令状路径，初选前恰70日与69日不同 | 固定是空缺，分别处理两席，不把本州另一席的改选当成本席
theorem seventyDays :
    ¬issuePrecepts true false 100 ∧ issuePrecepts true false 101 ∧
    ¬issuePrecepts true true 101 ∧ ¬issuePrecepts false false 101 ∧
    pairedElection false 174 244 ∧ ¬pairedElection false 175 244 := by decide

--@ 26312 | 初选与州大选同时排期支线套默认145日至160日会漏掉哪些日程 | 已按特殊支线排定州大选，距空缺整数天，非辞呈未生效例
theorem specialVsDefault (d election primary : Nat) (h : pairedElection false d primary)
    (he : primary≤election) :
    70≤election-d ∧ (¬afterResignation 0 (election-d) ↔ election<d+145 ∨ d+160<election) := by
  unfold pairedElection at h
  unfold afterResignation; omega

abbrev stateHouseDate (tuesday orderedByHouse specifiedRecess speakerSets : Bool) :=
  tuesday=true ∧ (orderedByHouse=true ∨ (specifiedRecess=true ∧ speakerSets=true))

--@ 26313 26320 | 两会期间特定休会可由议长定州众议员补选日，星期二要求不因一般程序准用而消失 | 仅同一届第一、第二年度会议之间空缺，§147止于适用部分
theorem recessTuesday :
    stateHouseDate true false true true ∧ ¬stateHouseDate false false true true ∧
    ¬stateHouseDate true false false true ∧ stateHouseDate true true false false := by decide

abbrev nextBiennial (seasonable termExpires : Bool) :=
  seasonable=true ∧ termExpires=false
instance (s e : Bool) : Decidable (nextBiennial s e) := by unfold nextBiennial; infer_instance
abbrev daActing (governor council : Bool) := governor=true ∧ council=true
abbrev clerkActing (justices : Bool) := justices=true

--@ 26314 | 选举可及时安排但任期恰在随后元月首周三届满时，补选令例外与临时补位应分开 | 仅空缺，地区检察官由州长经议事会同意，法院书记另由法官酌任
theorem expiringOffice :
    nextBiennial true false ∧ ¬nextBiennial true true ∧
    daActing true true ∧ ¬daActing true false ∧ clerkActing true := by decide

abbrev earlyDeath (deathDay firstWed : Nat) := deathDay<firstWed

--@ 26318 26314 | 所列地区检察官当选人于元月首周三前死亡转空缺处理，恰当日不由此条触发 | 日在连续时间轴，未扩张前四条所指范围，不排除其他空缺依据
theorem strictTransition (d w : Nat) (s e : Bool) :
    ((earlyDeath d w ∧ nextBiennial s e) ↔ d+1≤w ∧ s=true ∧ e=false) ∧
    ¬(earlyDeath w w ∧ nextBiennial s e) := by
  simp [earlyDeath,nextBiennial,Nat.succ_le_iff]

abbrev replacement (votes : Nat) (sameA sameB : Bool) :=
  2≤votes ∧ votes≤3 ∧ sameA=false ∧ sameB=false

--@ 26317 | 三人中两人同意仍排除与任一留任委员同镇的候任人 | 仅两位余任委员与法院书记组成的任命机制，裁量至当选且合格
theorem geographicVeto (a b : Bool) :
    (replacement 2 a b ↔ a=false ∧ b=false) ∧ ¬replacement 1 a b := by
  cases a <;> cases b <;> decide

abbrev notice (vacant issued secretaryTold copySent : Bool) :=
  (vacant=true → secretaryTold=true) ∧ (issued=true → copySent=true)

--@ 26319 26317 | 任期届满例外阻止另发县委员补选令时仍须通告空缺，无已发令状不再要求附副本 | 县审查委员会仍存在，仅限其发出的文件
theorem noticeSurvives :
    ¬nextBiennial true true ∧ notice true false true false ∧
    ¬notice true false false false ∧ ¬notice true true true false := by decide

-- Sixty- and seventy-day boundaries refer to the relevant seat and date.
abbrev series (base period year : Nat) := base≤year ∧ (year-base)%period=0
abbrev senateEarly (year : Nat) := series 1922 6 year
abbrev senateLate (year : Nat) := series 1924 6 year

--@ 26326 26312 | 2026常规改选属1924序列，若另一席于4月11日空缺，按特别排期至11月3日为206日，超过常规上限 | 当年常规初选9月1日，第244天，仅另一席，不推断存在真实空缺
theorem differentSeat :
    ¬senateEarly 2026 ∧ senateLate 2026 ∧
    pairedElection false 101 244 ∧ ¬pairedElection true 101 244 ∧
    ¬afterResignation 0 (307-101) := by decide

--@ 26312 | 2026年另一席按当年规则同时安排的空缺日中，亦能满足普通日距的恰为年第147至162日 | 非闰年，初选与州大选取官方日期，空缺即时生效，两个支线假设性比较
theorem intersection2026 (day : Nat) :
    (pairedElection false day 244 ∧ afterResignation 0 (307-day)) ↔
    147≤day ∧ day≤162 := by
  simp [pairedElection,issuePrecepts,afterResignation]
  omega

-- Constitution Art. LXIV as substituted by Art. LXXXII, §§1,3.
abbrev executive (year : Nat) := series 1966 4 year
abbrev ordinary (year : Nat) := series 1966 2 year
abbrev districtAttorney (year : Nat) := series 1922 4 year
abbrev districtTerm (districtDetermined : Bool) (years : Nat) :=
  districtDetermined=true ∧ years≤4

--@ 26324 26327 26328 | 1966起六个州级行政职位的常规四年序列与地区检察官重合，属于州议员及联邦众议员隔年序列的真子集 | 州宪修正案LXXXII用作§150所引外部前提，限常规选举
theorem constitutionalCycle (y : Nat) (h : 1966≤y) :
    (executive y ↔ districtAttorney y) ∧ (executive y → ordinary y) ∧
    ordinary 2024 ∧ ¬executive 2024 := by
  unfold executive districtAttorney ordinary series
  omega

--@ 26337 26327 | 区域学委任期由区定至多四年，双年改选平台不强制每任两年 | 限由全区选举的席位，非每次双年选举都要改选同一席
theorem termAndPlatform :
    ordinary 2026 ∧ ordinary 2028 ∧ ordinary 2030 ∧
    districtTerm true 4 ∧ ¬districtTerm true 5 ∧ ¬districtTerm false 4 := by decide

abbrev clerkCycle (y : Nat) := series 1922 6 y
abbrev registryCycle (y : Nat) := series 1922 6 y
abbrev probateCycle (y : Nat) := series 1924 6 y
abbrev treasuryCycle (existsOffice : Bool) (y : Nat) := existsOffice=true ∧ series 1924 6 y
abbrev sheriffCycle (y : Nat) := series 1926 6 y

--@ 26329 26330 26331 26333 26335 | 1966年后每一双年周期由书记与地契、遗嘱认证与存续财务官、治安官三组六年相位中的恰一组占据 | 常规职位且县财务官存续，排除Suffolk与Nantucket等，Suffolk书记职位细分别论
theorem phasePartition (y : Nat) (h : 1966≤y) (e : ordinary y) :
    (clerkCycle y ↔ registryCycle y) ∧ (probateCycle y ↔ treasuryCycle true y) ∧
    (clerkCycle y ∨ probateCycle y ∨ sheriffCycle y) ∧
    ¬(clerkCycle y ∧ probateCycle y) ∧ ¬(clerkCycle y ∧ sheriffCycle y) ∧
    ¬(probateCycle y ∧ sheriffCycle y) := by
  unfold ordinary series at e
  unfold clerkCycle registryCycle probateCycle treasuryCycle sheriffCycle series
  have h2 : (y-1922)%6=0 ↔ y%6=2 := by omega
  have h4 : (y-1924)%6=0 ↔ y%6=4 := by omega
  have h0 : (y-1926)%6=0 ↔ y%6=0 := by omega
  simp [h2,h4,h0,show 1922≤y by omega,show 1924≤y by omega,show 1926≤y by omega]
  have p := Nat.mod_add_div y 6
  have r := Nat.mod_lt y (by decide : 0 < 6)
  omega

def commissioners (year : Nat) : Nat :=
  if 1940≤year ∧ (year-1940)%4=0 then 2 else if 1942≤year ∧ (year-1942)%4=0 then 1 else 0

--@ 26332 26317 | 适用通常轮换的县在2024至2026两个常规轮次合计三席，已触发补缺名额另加 | 不含另有章程、县政已撤销及两法定例外县，固定补缺令及时
theorem staggered (expires : Bool) :
    commissioners 2024 + commissioners 2026 = 3 ∧
    commissioners 2026 + (if nextBiennial true expires then 1 else 0) =
      (if expires then 1 else 2) := by
  cases expires <;> decide

-- One open seat, one continuing commissioner from town A, no ties.
-- First candidate is from A. The runner-up is from a different town, with
-- no other residence conflict. Keep the offices and elections distinct.
def declared (continuingSame : Bool) (top second : Nat) :=
  if continuingSame then second else top

--@ 26332 | 一席、无同票时，同镇留任委员使表面领先者不能当选，由无其他冲突的异镇次高者递补 | 假定候选人与留任者确属同镇，固定两人得票严格排序；不裁断同票再递补
theorem runnerUp (first second : Nat) (h : second<first) :
    declared true first second < declared false first second ∧
    declared true first second=second := by simp [declared,h]

abbrev declareA (sameTown : Bool) (a b : Nat) := sameTown=false ∨ b<a
abbrev declareB (sameTown : Bool) (a b : Nat) := sameTown=false ∨ a<b

--@ 26332 | 两名表面胜者同镇时不能同时宣布当选，且恰在同票时两人均不能依此款宣布 | 固定两席无留任同镇冲突，另镇候补另计
theorem pairRestriction (a b : Nat) :
    ¬(declareA true a b ∧ declareB true a b) ∧
    ((¬declareA true a b ∧ ¬declareB true a b) ↔ a=b) := by
  simp [declareA,declareB]; omega

-- 1999/2000 dates as YYYYMMDD; comparisons on actual calendar dates only.
def suffolkSupervision (date : Nat) : Bool := decide (19980901≤date)
def suffolkPayroll (date : Nat) : Bool := decide (19990701≤date)
abbrev courtText (suffolk vacancy : Bool) := suffolk=true ∧ vacancy=true
abbrev secretaryText (supervised vacancy : Bool) := supervised=true ∧ vacancy=true

--@ 24311 24312 | Suffolk登记官一般监管先于人员与登记事务转州，从1998年9月1日至1999年7月1日前二者不同 | 固定库日期标识点，雇佣按交接时在任者，非判断历史个案
theorem staggeredTransfer (d : Nat) :
    (suffolkSupervision d=true ∧ suffolkPayroll d=false) ↔
    19980901≤d ∧ d<19990701 := by simp [suffolkSupervision,suffolkPayroll]

--@ 26315 26316 24312 | Suffolk地契登记官空缺给出两条任命文字共同触发区间，缺职与单纯未选出有别 | 逐字触发，不先行决定优先效力，限空缺任期未临届满
theorem concurrentVerbs (vacancy : Bool) (date : Nat) :
    (courtText true vacancy ∧ secretaryText (suffolkSupervision date) vacancy) ↔
    vacancy=true ∧ 19980901≤date := by
  simp [courtText,secretaryText,suffolkSupervision]
  exact fun hv _ => hv

-- Two defaults can coexist as propositions, or can even choose the same
-- person. A contradiction takes the additional single-actor assumption.
abbrev appointmentDuties (suffolk supervised vacant court secretary : Bool) :=
  (courtText suffolk vacant → court=true) ∧
  (secretaryText supervised vacant → secretary=true)
abbrev exclusive (court secretary : Bool) := ¬(court=true ∧ secretary=true)

--@ 26315 26316 24312 | 2016年Suffolk空缺按两款文字均触发，若另限一个任命主体则联合不可满足 | 单一排他任命主体是附加假设，不能归给法条；不限定主体时存在联合布尔解
theorem conditionalCollision :
    courtText true true ∧ secretaryText (suffolkSupervision 20160106) true ∧
    appointmentDuties true (suffolkSupervision 20160106) true true true ∧
    ¬(∃ c s, appointmentDuties true (suffolkSupervision 20160106) true c s ∧ exclusive c s) := by
  refine ⟨by decide,by decide,by decide,?_⟩
  rintro ⟨c,s,h,k⟩
  exact k ⟨h.1 (by decide), h.2 (by decide)⟩

--@ 26315 26316 24312 | 要求至多一个机关任命时，任命义务无可行配置的充要条件为Suffolk、监管已起且确有空缺 | 固定仅两项文本路径，有任命权的其他县为外部因素，日期限有效日历
theorem appointmentBoundary (suffolk vacancy : Bool) (d : Nat) :
    (¬∃ c s, appointmentDuties suffolk (suffolkSupervision d) vacancy c s ∧ exclusive c s) ↔
    suffolk=true ∧ 19980901≤d ∧ vacancy=true := by
  constructor
  · intro h
    by_cases h1 : suffolk=true ∧ 19980901≤d ∧ vacancy=true
    · exact h1
    · apply False.elim
      apply h
      refine ⟨suffolk && vacancy,suffolkSupervision d && vacancy,?_,?_⟩
      · simp [appointmentDuties,courtText,secretaryText]
      · unfold exclusive
        simp only [Bool.and_eq_true,suffolkSupervision,decide_eq_true_eq]
        exact fun ⟨⟨a,_⟩,b,c⟩ => h1 ⟨a,b,c⟩
  · rintro ⟨a,b,c⟩ ⟨_,_,g,k⟩
    exact k ⟨g.1 ⟨a,c⟩,g.2 ⟨by simp [suffolkSupervision,b],c⟩⟩

def selector (preferSecretary : Bool) (court secretary : Bool) : Bool × Bool :=
  if court && secretary then (!preferSecretary,preferSecretary) else (court,secretary)

--@ 26315 26316 | 若分别优先地域特款或监管特款，两方案选任主体不同的充要条件是两个文本门槛同时成立 | 对照解释，未编码为法院裁断，不把任命主体和代行职责人等同
theorem prioritySensitivity (c s : Bool) :
    selector true c s ≠ selector false c s ↔ c=true ∧ s=true := by
  cases c <;> cases s <;> decide

abbrev assistantRemoval (suffolk cause : Bool) (continuousYears : Nat) :=
  suffolk=false ∨ continuousYears<20 ∨ cause=true
abbrev bond (prior : Bool) (renewMonths : Nat) := prior=true ∧ renewMonths≤12

--@ 24461 24450 26316 | 州务卿监管辖区的临时补位与助理均有担保要求；Suffolk助理在登记处任何岗位连续服务20年另触发有因免职保护 | §143A任命与第36章第4条助理非同职；以整周年、整月且在任计算
theorem separateTenure :
    bond true 12 ∧ ¬bond true 13 ∧ ¬bond false 12 ∧
    assistantRemoval true false 19 ∧ ¬assistantRemoval true false 20 ∧
    assistantRemoval true true 20 := by decide

abbrev performDuties (disabled vacancy assistantAvailable : Bool) :=
  (disabled=true ∨ vacancy=true) ∧ assistantAvailable=true
abbrev temporaryRoute (disabled nobodyAble : Bool) := disabled=true ∧ nobodyAble=true

--@ 24468 26315 | Suffolk空缺时助理履职与文字上的任命并非二选一，单纯空缺不触发因失能另行临时任命支线 | 固定第一助理可履职，失能且无人可办的酌任另计
theorem actsPendingAppointment :
    performDuties false true true ∧ courtText true true ∧
    ¬temporaryRoute false true ∧ temporaryRoute true true := by decide

-- County government abolition does not eliminate all elected functions.
def berkshireRegistryState (d : Nat) := decide (19990701≤d)
def berkshireGovernmentGone (d : Nat) := decide (20000701≤d)
def treasurerGone (d : Nat) := decide (20021231<d)

--@ 24311 24323 24327 | Berkshire登记事务已转州不等于委员任期已经届满，县政撤销后又有财务官过渡期 | 排除较早债务违约证明和到期日当天的具体时刻争议
theorem threeMilestones :
    berkshireRegistryState 20000101=true ∧ berkshireGovernmentGone 20000101=false ∧
    berkshireGovernmentGone 20010101=true ∧ treasurerGone 20010101=false ∧
    treasurerGone 20030101=true := by decide

abbrev sheriffKept (transferred remainsElective : Bool) (year : Nat) :=
  transferred=true ∧ remainsElective=true ∧ sheriffCycle year

--@ 24314 24323 26333 26335 | 县政已撤销且无财务官不消去治安官民选序列，2028仍是后者届次；2026财务官周期不能复活职位 | 已转任的治安官仍属民选，限未另立制县，非选举预测
theorem abolitionFilter :
    sheriffKept true true 2028 ∧ ¬sheriffKept true true 2026 ∧
    treasuryCycle true 2026 ∧ ¬treasuryCycle (!treasurerGone 20260101) 2026 := by decide

-- Chapter 56. A textual match is kept distinct from legal validity. No
-- judgment that any particular speaker, elector or registrant is liable.
abbrev falseResidence (official knowingly resident entered caused allowed reported : Bool) :=
  official=true ∧ knowingly=true ∧ resident=false ∧
    (entered=true ∨ caused=true ∨ allowed=true ∨ reported=true)
abbrev registrationDuty (covered duty refusal wilfulFailure unlawfulPerformance : Bool) :=
  covered=true ∧ duty=true ∧
    (refusal=true ∨ wilfulFailure=true ∨ unlawfulPerformance=true)

--@ 26549 26573 | 仅为口译员的人明知非住户而允许列名可过§1身份行为门槛，不自动属于§3义务人员 | 假设无其他身份，身份与已知居住事实固定，§3末项为故意违法履行
theorem differentActors :
    falseResidence true true false false false true false ∧
    ¬falseResidence true true true false false true false ∧
    ¬registrationDuty false true false false true ∧ registrationDuty true true false false true := by decide

abbrev swornFalse (knowing wilful falseDocument listingOrRegistration : Bool) :=
  (knowing=true ∨ wilful=true) ∧ falseDocument=true ∧ listingOrRegistration=true
abbrev prevent (knowing eligible obstructed attempted : Bool) :=
  knowing=true ∧ eligible=true ∧ (obstructed=true ∨ attempted=true)

--@ 26561 | 负责登记者明知企图阻止合法选民登记未遂亦匹配，不要求发生最终拒绝 | 限登记官及助手，其他欺诈、宣誓和不适格登记分支除外
theorem attemptSufficient (eligible : Bool) :
    (prevent true eligible false true ↔ eligible=true) ∧ ¬prevent false eligible true true := by
  cases eligible <;> decide

--@ 26609 | 列册或登记资格虚假宣誓明知与故意为择一，错误合取恰遗漏两种单因素组合 | 以二者可分别赋值作逻辑测试，不断言实务主观心态彼此独立
theorem affidavitXor (k w : Bool) :
    (swornFalse k w true true ∧ ¬(k=true ∧ w=true)) ↔ k≠w := by cases k <;> cases w <;> decide

abbrev residentRequest (age : Nat) (asked failed : Bool) :=
  17≤age ∧ asked=true ∧ failed=true
abbrev reportingFine (amount : Nat) := 10≤amount ∧ amount≤50

--@ 26584 | 住户第一分支从17岁启动，另列持证经营者报告罚金额10至50美元两端均含 | 固定授权人提问和法定资料，未排除住户兼有占有人身份，报告事由须独立判断
theorem separateReports :
    residentRequest 17 true true ∧ ¬residentRequest 16 true true ∧
    ¬residentRequest 18 false true ∧ reportingFine 10 ∧ reportingFine 50 ∧
    ¬reportingFine 9 ∧ ¬reportingFine 51 := by decide

abbrev posted (lawful wilful deface remove : Bool) :=
  lawful=true ∧ wilful=true ∧ (deface=true ∨ remove=true)

--@ 26550 | 依法张贴的登记通知或选民名册仅故意移走也触及，非须同时污损 | 限本条张贴对象，不将其他选举物料一概纳入
theorem removalOnly :
    posted true true false true ∧ posted true true true false ∧
    ¬posted true false true true ∧ ¬posted false true false true := by decide

abbrev generalAlteration (wilful changed : Bool) := wilful=true ∧ changed=true
abbrev districtAlteration (falsely wilful changedDistrict certified : Bool) :=
  (falsely=true ∨ wilful=true) ∧ changedDistrict=true ∧ certified=true

--@ 26551 26552 | 故意修改提名纸上的选区，普通变更款与专门选区款的差在选民签名是否已认证 | 固定提名纸且已发生选区更改，其他虚假制作、违法签名和知情提交支线另计
theorem districtAfterCertification (cert : Bool) :
    (generalAlteration true true ∧ ¬districtAlteration false true true cert) ↔ cert=false := by
  cases cert <;> decide

--@ 26552 | 认证后选区改动的虚假或故意两个词不能擅自改为必须同时具有 | 仅比较文本逻辑，不推断事实证明标准
theorem alternativeFault (f w : Bool) :
    (districtAlteration f w true true ∧ ¬(f=true ∧ w=true)) ↔ f≠w := by
  cases f <;> cases w <;> decide

abbrev editorialPayment (paid toInfluence outrightPurchase : Bool) :=
  paid=true ∧ toInfluence=true ∧ outrightPurchase=false
abbrev adLabel (separateLine : Bool) (typeSize bodySize : Nat) :=
  separateLine=true ∧ bodySize≤typeSize

--@ 26582 26583 | 付费诱使社论与付费广告标签要求不同，买断例外限§38，单独一行字号相等可过§39标签项 | 固定读物正文中的指定广告及正确标签词，签名及其他限制独立核验
theorem adIsNotEditorial :
    editorialPayment true true false ∧ ¬editorialPayment true true true ∧
    adLabel true 10 10 ∧ ¬adLabel false 12 10 ∧ ¬adLabel true 9 10 := by decide

abbrev responsibleSigner (age : Nat) (address witnessed : Bool) (keptMonths : Nat) :=
  18≤age ∧ address=true ∧ witnessed=true ∧ 12≤keptMonths

--@ 26583 | 单一个人具名的付费报刊广告中，年龄、地址、见证签字与保留一年不能互相抵销 | 仅法条文字分支，排除组织干部具名及独立宪法抗辩，不预测执法
theorem printSignature :
    responsibleSigner 18 true true 12 ∧ ¬responsibleSigner 17 true true 13 ∧
    ¬responsibleSigner 19 false true 12 ∧ ¬responsibleSigner 19 true false 12 ∧
    ¬responsibleSigner 19 true true 11 := by decide

abbrev partyNameText (members : Nat) (elected maCorporation : Bool) (formed : Nat)
    (partyInName writtenConsent : Bool) :=
  2≤members ∧ elected=false ∧
    ¬(maCorporation=true ∧ formed<19230101 ∧ partyInName=true) ∧ writtenConsent=false

--@ 26585 | 本州公司历史例外以1923年1月1日之前为界，书面同意和依法选举委员会另行排除 | 假设组织名称已用法定党名且宣传目的成立，仅文本触发，不认证可执行性
theorem partyExceptions :
    ¬partyNameText 2 false true 19221231 true false ∧
    partyNameText 2 false true 19230101 true false ∧
    ¬partyNameText 2 false true 19230101 true true ∧
    ¬partyNameText 2 true false 20260101 true false := by decide

abbrev endorserText (named candidatePurpose ballotQuestion expressConsent : Bool) :=
  named=true ∧ (candidatePurpose=true ∨ ballotQuestion=true) ∧ expressConsent=false

--@ 26587 | 仅涉提交选民的问题亦有具名背书同意要求，明示同意阻断该支线 | 限政治宣传材料中的背书人身份，未用虚假陈述替代未经同意
theorem consentGate :
    endorserText true false true false ∧ endorserText true true false false ∧
    ¬endorserText true false true true ∧ ¬endorserText false true true false := by decide

-- Commonwealth v. Lucas, 472 Mass. 387 (2015), invalidated §42 under
-- art. 16. These are *text-only* candidate and ballot-question branches.
abbrev candidateText (falseFact designed tends : Bool) :=
  falseFact=true ∧ (designed=true ∨ tends=true)
abbrev questionText (falseFact written designed : Bool) :=
  falseFact=true ∧ written=true ∧ designed=true
abbrev section42Text (candidate falseFact written designed tends knowledge : Bool) :=
  knowledge=true ∧
    (if candidate then candidateText falseFact designed tends
     else questionText falseFact written designed)
abbrev through57 (detected authorizedActor otherValid textMatches valid42 : Bool) :=
  detected=true ∧ authorizedActor=true ∧
    (otherValid=true ∨ (textMatches=true ∧ valid42=true))

--@ 26588 | 仅在§42已失效的文字中，口头言论及仅有倾向的候选人分支与问题书面目的支线不同 | Lucas 判全节无效；假设已传播明知虚假事实，非个案定性
theorem inactiveText (written purpose tendency : Bool) :
    (section42Text true true written purpose tendency true ∧
      ¬section42Text false true written purpose tendency true) ↔
      (purpose=true ∨ tendency=true) ∧ (written=false ∨ purpose=false) := by
  cases written <;> cases purpose <;> cases tendency <;> decide

--@ 26588 26606 | Lucas后仅匹配无效§42文字不能成为§57所引违反行为，即便假设现场发现且主体适格 | 已将违宪判决作外部效力输入，仅检索转引依据，不模拟具体强制措施
theorem invalidCannotSupplyPredicate (m : Bool) :
    ¬through57 true true false m false ∧ (through57 true true false m true ↔ m=true) := by
  cases m <;> decide

--@ 26588 26606 | 假想漏接判决的转引程序与排除§42的模型分歧，恰在主体适格、现场、命中文字且无其他有效依据 | 比较单一转引节点，其他法定与宪法前提不在模型内
theorem lostJudgment (detected officer other matched : Bool) :
    (through57 detected officer other matched true ∧
      ¬through57 detected officer other matched false) ↔
    detected=true ∧ officer=true ∧ other=false ∧ matched=true := by
  cases detected <;> cases officer <;> cases other <;> cases matched <;> decide

abbrev removalText (delivered wilful injuryIntent : Bool) :=
  delivered=true ∧ wilful=true ∧ injuryIntent=true

--@ 26589 | 住宅已投递政治印刷品的取走支线中故意和损害目的须并存 | 仅取走行为，非阻碍合法分发支线，未判断言论自由抗辩
theorem removalConjunction (w i : Bool) :
    (removalText true w i ↔ w=true ∧ i=true) ∧ ¬removalText false w i := by
  cases w <;> cases i <;> decide

abbrev veteranText (qualified usedWord countryShown : Bool) :=
  qualified=false ∧ usedWord=true ∧ countryShown=false

--@ 26590 | 候选人印刷材料自称老兵时，法定老兵身份和同时注明服役国分别排除这项文字触发 | 身份按第31章第1条外部给定，固定印刷品，未认证合宪性
theorem countryException (q country : Bool) :
    ¬veteranText q true country ↔ q=true ∨ country=true := by cases q <;> cases country <;> decide

abbrev multiPartySlate (parties : Nat) (everyLabel : Bool) :=
  1<parties ∧ everyLabel=false
abbrev unsignedSlate (voterSigned residence : Bool) :=
  ¬(voterSigned=true ∧ residence=true)

--@ 26591 26592 | 逐名列党派与责任选民署名住址是不同检查，多党名单任一可单独遗漏，单党仍有后项文字 | 固定非选举委员会散发州选名单，非匿名言论可罚结论
theorem independentDisclosures :
    multiPartySlate 2 false ∧ ¬unsignedSlate true true ∧
    ¬multiPartySlate 2 true ∧ unsignedSlate false true ∧
    ¬multiPartySlate 1 false ∧ unsignedSlate true false := by decide

abbrev naturalizationText (committee mustFile payment promise : Bool) :=
  (committee=true ∨ mustFile=true) ∧ (payment=true ∨ promise=true)

--@ 26593 | 法定须报表者许诺代付归化费用即使未付款也匹配，非报表义务的政治委员会亦有独立身份门槛 | 仅法条语义，限归化费用或相应协助服务
theorem paymentPromise :
    naturalizationText false true false true ∧ naturalizationText true false true false ∧
    ¬naturalizationText false false true true ∧ ¬naturalizationText true true false false := by decide

-- Campaign finance. Whole dollars and integral hours on undisputed
-- interior days. Aggregation periods, payers and subjects are fixed.
abbrev regularIE (yearAmount : Nat) (expressCandidate : Bool) :=
  250<yearAmount ∧ expressCandidate=true
abbrev rapidIE (windowAmount leadHours : Nat) (afterTenth : Bool) :=
  250<windowAmount ∧ afterTenth=true ∧ 24<leadHours
abbrev regularTimely (businessDays : Nat) := businessDays≤7
abbrev rapidTimely (elapsedHours : Nat) := elapsedHours≤24

--@ 26475 18065 | 同一日历年明确支持候选人，常规门槛须超过250，临选窗口另看严格超过24小时与第十天之后 | 金额为美元，使用恰在支出时，日历日与小时分别输入
theorem twoReports :
    ¬regularIE 250 true ∧ regularIE 251 true ∧ ¬rapidIE 251 24 true ∧
    rapidIE 251 25 true ∧ ¬rapidIE 251 25 false ∧
    regularTimely 7 ∧ ¬regularTimely 8 ∧ rapidTimely 24 ∧ ¬rapidTimely 25 := by decide

abbrev localPaper (municipal directorFiler : Bool) := municipal=true ∧ directorFiler=false
abbrev electronic (directorFiler : Bool) (amount : Nat) := directorFiler=true ∧ 250<amount

--@ 26475 18065 18034 | 支持普通市镇候选人的独立支出已过金额门槛，电子报主任与交地方书记纸件两路按候选人归档身份互斥 | 个人或团体，不涉独立支出PAC例外
theorem filingLocation (f : Bool) (amount : Nat) (h : 250<amount) :
    (localPaper true f ↔ ¬electronic f amount) ∧
    (localPaper true f ∨ electronic f amount) := by cases f <;> simp [localPaper,electronic,h]

abbrev subsequentSeven (aggregate : Nat) (already24 : Bool) :=
  250<aggregate ∧ already24=false

--@ 26475 18070 | 已完成初报的独立支出PAC，规章后续七工作日报告排除已在24小时报告披露的同笔支出 | 仅2.22(2)(a)2，不将例外推广至初报、年报或其他主体
theorem removeDuplicate (d : Nat) (h24 : Bool) :
    (regularIE d true ∧ ¬subsequentSeven d h24) ↔
    250<d ∧ h24=true := by cases h24 <;> simp [regularIE,subsequentSeven]

abbrev becomesTraditional (candidate ordinaryPac party : Bool) :=
  candidate=true ∨ ordinaryPac=true ∨ party=true

--@ 18069 18070 | 独立支出PAC与候选人、传统PAC或政党委员会协调支出，任一即触发转为传统PAC | 已判定构成协调，其他独立支出PAC不按传统PAC输入，不由单纯接触推断
theorem conversion :
    becomesTraditional true false false ∧ becomesTraditional false true false ∧
    becomesTraditional false false true ∧ ¬becomesTraditional false false false := by decide

abbrev sponsor (arranged endorsed encouraged : Bool) :=
  arranged=true ∨ endorsed=true ∨ encouraged=true
abbrev fundraising (eventTotal : Nat) (s : Bool) := 1000<eventTotal ∧ s=true
abbrev substituteReport (complete attested : Bool) (days : Nat) :=
  complete=true ∧ attested=true ∧ days≤30

--@ 26476 18061 | 本州适格主办人主要负责鼓励出席亦在内，活动额恰一千未过线，一千零一过线 | 限州内为外州非联邦州职候选人举办的法定活动，排除联邦优先权问题
theorem hostGate (amount : Nat) :
    sponsor false false true ∧ (fundraising amount true ↔ 1000<amount) ∧
    ¬fundraising 1000 true ∧ fundraising 1001 true := by simp [sponsor,fundraising]

--@ 26476 18061 | 外州报告副本替代须信息完整、主办者依法宣誓同一准确副本且30日内，联合报告不延长 | 活动及主办人门槛已过，固定外州报告确已提交
theorem substituteProof :
    substituteReport true true 30 ∧ ¬substituteReport true true 31 ∧
    ¬substituteReport true false 30 ∧ ¬substituteReport false true 30 := by decide

abbrev individualEntry (gift : Nat) := 50<gift
abbrev employerEntry (gift : Nat) := 200≤gift

--@ 26476 | 普通个人捐助须逐笔姓名但尚未达到职业雇主门槛的区间精确为51到199整美元 | 活动总额已过线，小额仍须合计
theorem giftBand (g : Nat) :
    (individualEntry g ∧ ¬employerEntry g) ↔ 51≤g ∧ g≤199 := by
  unfold individualEntry employerEntry; omega

abbrev internetResponsibility (paidCandidate : Bool) (market : Nat) :=
  paidCandidate=true ∧ 250<market
abbrev topContributors (medium : Bool) (maxDonation : Nat) :=
  medium=true ∧ 5000<maxDonation
abbrev printMedium (area : Nat) := 15<area
def topCount (qualified : Nat) := min 5 qualified

--@ 26481 18068 | 依2.20行政口径，候选人付费网络广告市场价250不触发此项，251触发，另列大额出资者须单一来源超过五千 | 明确符合独立支出，报告期12个月，不把规章例外写成法条原文
theorem onlineThresholds :
    ¬internetResponsibility true 250 ∧ internetResponsibility true 251 ∧
    ¬topContributors true 5000 ∧ topContributors true 5001 ∧
    ¬printMedium 15 ∧ printMedium 16 := by decide

--@ 26481 18068 | 两个不同附属组织分别给款不合并，错合并会且仅会在各自不过五千而合计过线时错触发 | 假设没有其他资金来源，付款主体独立，规章2.20(7)(e)
theorem affiliationError (a b : Nat) :
    (topContributors true (a+b) ∧ ¬topContributors true (max a b)) ↔
      a≤5000 ∧ b≤5000 ∧ 5000<a+b := by
  simp [topContributors]; omega

--@ 18068 26481 | 规章给出的两个地方工会2000与3500各自不过线，简单相加会反转 | 已符合媒介门槛，只核大额捐赠人栏，不免除付款人等其他披露
theorem twoLocals :
    ¬topContributors true (max 2000 3500) ∧ topContributors true (2000+3500) := by decide

abbrev topAtTie (allCount earlier : Nat) :=
  earlier<allCount ∧ allCount≤earlier+5

--@ 26481 18068 | 七人等额且均过门槛，先后严格有序时仅最后五人入选，人数较少则全列 | 限全体同额且超过五千，按给付次序而非印刷次序，不推广至多档并列
theorem lastFive (k : Nat) :
    (topAtTie 7 k ↔ 2≤k ∧ k<7) ∧ topCount 7=5 ∧ topCount 3=3 := by
  unfold topAtTie topCount; omega

abbrev webDirection (eligibleMedium directorFiler : Bool) :=
  eligibleMedium=true ∧ directorFiler=true

--@ 18068 26481 | 面向主任归档候选人的合格付费电视广告，无须列出大额捐赠人仍保留官网指引 | 用2.20(9)末句解释媒介适用范围；地方归档另走(10)，非一般网络免费帖
theorem websiteDespiteEmpty :
    webDirection true true ∧ ¬topContributors true 5000 ∧
    ¬webDirection true false := by decide

--@ 26583 18068 | 十五平方英寸读物栏付费广告可未越大额出资者媒介门槛，§39的广告字样要求仍可单独未过 | 只比这两项，限报刊，规章保留其他披露规则
theorem stackedDisclaimers :
    ¬printMedium 15 ∧ ¬adLabel false 12 10 ∧ adLabel true 12 10 := by decide

abbrev questionFloor (expenditure liability : Nat) :=
  250≤expenditure ∨ 250≤liability
abbrev dualFiling (notQuestionCommittee : Bool) (expenditure : Nat) :=
  notQuestionCommittee=true ∧ 250≤expenditure

--@ 26486 26475 18067 | 问题支出第二段金额测试与独立候选支出测试相差恰为250美元，合格跨级委员会另有双报要求 | 固定无负债及非捐给公投委员会，未据第二段排除第一段广义义务
theorem exactlyTwoFifty (amt : Nat) :
    ((questionFloor amt 0 ∧ ¬regularIE amt true) ↔ amt=250) ∧
    dualFiling true 250 ∧ ¬dualFiling false 250 := by
  simp [questionFloor,regularIE,dualFiling]; omega

abbrev reportPaymentAgain (initiallyDisclosed differentPayer : Bool) :=
  initiallyDisclosed=false ∨ differentPayer=true

--@ 18067 26486 | 影响公投的负债或承诺已披露，仍由原报告者偿付不再重复，换人付款另报 | 已达报告条件，固定非公投委员会贡献，材料延迟例外另审
theorem debtNotCountedTwice (other : Bool) :
    reportPaymentAgain true other ↔ other=true := by simp [reportPaymentAgain]

-- Days before the election: larger means earlier in calendar time.
abbrev inPeriod (due gap event : Nat) := due+gap≤event

--@ 26486 18067 | 州问题选前60日报告按规章前五日截止，与机械套默认前十日的差恰为选前65至69日 | 仅比较期末，已满足期初及其他披露条件，尊重特别截止
theorem cutoffDifference (eventLead : Nat) :
    (inPeriod 60 5 eventLead ∧ ¬inPeriod 60 10 eventLead) ↔
    65≤eventLead ∧ eventLead≤69 := by unfold inPeriod; omega

abbrev publicReport (paid promised influence : Bool) :=
  (paid=true ∨ promised=true) ∧ influence=true
abbrev restoration (adjudicated spent : Bool) := adjudicated=true ∧ spent=true

--@ 26487 | 政府单位仅承诺以公款影响表决便可能须报告，却不由此推出已违法支用或可据此返还 | 返还还取决违法支出已裁定且主管酌处，申报本身不授权
theorem noImpliedPermission :
    publicReport false true true ∧ ¬restoration false false ∧
    ¬restoration false true ∧ restoration true true := by decide

abbrev vendorRole (paid promised contracted : Nat) :=
  5000≤paid ∨ 5000≤promised ∨ 5000≤contracted
abbrev accountTrigger (sub : Nat) := 500≤sub
abbrev reportSub (paid liability : Nat) := 500<paid ∨ 500<liability

--@ 26478 18066 | 单个合格分包人恰500触发规章供应商核算门槛，尚未超过成文法对外列报门槛 | 一年累计，固定无另欠款、无豁免，法条(b)一般五日文义另列
theorem exactSubvendor (sub : Nat) :
    ((accountTrigger sub ∧ ¬reportSub sub 0) ↔ sub=500) ∧
    vendorRole 0 5000 0 ∧ vendorRole 0 0 5000 ∧ ¬vendorRole 4999 0 0 := by
  simp [accountTrigger,reportSub,vendorRole]; omega

abbrev employeeException (months : Nat) (employee : Bool) :=
  employee=true ∧ 3≤months

--@ 18066 26478 | 达到分包核算门槛时追溯之前支出，连续受雇三个月例外另核 | 整月为报告月份前连续受雇月数，金额均为同一分包人，不含日常供货
theorem historyMatters :
    ¬accountTrigger 300 ∧ ¬accountTrigger 200 ∧ accountTrigger (300+200) ∧
    ¬employeeException 2 true ∧ employeeException 3 true ∧ ¬employeeException 4 false := by decide

abbrev accountOnTime (demandMet : Bool) (days : Nat) (vouchers : Bool) :=
  demandMet=true ∧ days≤3 ∧ vouchers=true

--@ 26488 | 受托代表政治委员会的人三工作日内交凭证仍不能弥补未按要求交账 | 固定已有要求、已代收或承诺，不使用自然日
theorem demandIndependent :
    accountOnTime true 3 true ∧ ¬accountOnTime false 3 true ∧
    ¬accountOnTime true 4 true ∧ ¬accountOnTime true 3 false := by decide

-- Reports, oversight and rights of objectors.
inductive Destination where
  | director | localClerk | registrationTown | districtClerk
  deriving DecidableEq
def destination (municipal filesWithDirector schoolDistrict otherDistrict : Bool) :=
  if municipal && !filesWithDirector then Destination.localClerk
  else if schoolDistrict then Destination.registrationTown
  else if otherDistrict then Destination.districtClerk
  else Destination.director

--@ 26489 18024 18049 | 区域学委全区选举向登记地书记报送，Barnstable 代表大会按特殊区路径向大会书记报送 | 四类互斥，报告还须依法具结，第41章§§113至119的区类由规章准用
theorem localIsNotOneOffice :
    destination false false true false = .registrationTown ∧
    destination false false false true = .districtClerk ∧
    destination true true false false = .director ∧
    destination true false false false = .localClerk := by decide

def recallPAC (mayoral : Bool) := if mayoral then Destination.director else Destination.localClerk
abbrev transmitForms (knownMunicipalCandidate localCommittee : Bool) :=
  knownMunicipalCandidate=true ∨ localCommittee=true

--@ 18039 26492 | 以市长罢免为主的PAC电子报主任；其他向地方报送候选人的罢免PAC由地方书记提供表格 | 固定非市长候选人向书记报送，另有已知候选人路径
theorem recallLocation :
    recallPAC true = .director ∧ recallPAC false = .localClerk ∧
    transmitForms false true ∧ ¬transmitForms false false ∧ transmitForms true false := by decide

abbrev preReport (statePrimary unenrolled cityPreliminary onCityBallot : Bool) :=
  (statePrimary=true ∧ unenrolled=true) ∨ (cityPreliminary=true ∧ onCityBallot=true)

--@ 18044 | 州职位有初选时无党派候选人亦有初选前报告；市预选路径取决本人在预选票上 | 仅两类并列触发，不否定党籍候选人另有义务
theorem preliminaryBallot :
    preReport true true false false ∧ ¬preReport false true true false ∧
    preReport false true true true := by decide

def reviewDays (candidate supportNonElected : Bool) :=
  if candidate || supportNonElected then 30 else 60

--@ 26493 26495 | 主任和地方书记的审查期按候选人或支持他的非选举委员会分30与60日，错误统一60日会多放31至60日 | 从法定报告日起算，不与投诉期限混淆
theorem reviewDelay (d : Nat) :
    (d≤reviewDays false false ∧ ¬d≤reviewDays false true) ↔ 31≤d ∧ d≤60 := by
  simp [reviewDays]; omega

-- The director's §3 uses "or". §28 places the two "within ten days"
-- phrases side by side without that connective. Preserve both readings.
abbrev complaintForm (voters : Nat) (written detailed sworn : Bool) :=
  voters=5 ∧ written=true ∧ detailed=true ∧ sworn=true
abbrev withinTen (start complaint : Nat) := start<complaint ∧ complaint≤start+10
abbrev eitherClock (due actual complaint : Nat) :=
  withinTen due complaint ∨ withinTen actual complaint
abbrev bothClocks (due actual complaint : Nat) :=
  withinTen due complaint ∧ withinTen actual complaint
abbrev selectedClock (lateOnly : Bool) (due actual complaint : Nat) :=
  if lateOnly then withinTen due complaint else withinTen actual complaint

--@ 26493 26495 | 固定恰好五名登记选民书面详述事由且签署人之一宣誓，迟报七天后在第十一天投诉，析取通过而合取不通过 | 地方§28两语段之间未见连接词，比较读法；主任§3明确or；未裁断地方解释，未改报
theorem clerkExample :
    complaintForm 5 true true true ∧ eitherClock 0 7 11 ∧ ¬bothClocks 0 7 11 ∧
    selectedClock false 0 7 11 ∧ ¬selectedClock true 0 7 11 := by decide

--@ 26493 26495 | 已在两基准日之后投诉，读成析取与合取的差恰是较早基准十日后至较晚基准十日止 | 统一自然日，不取事件日，无周末顺延等外部调整
theorem exactClockGap (d f c : Nat) (hd : d<c) (hf : f<c) :
    (eitherClock d f c ∧ ¬bothClocks d f c) ↔
      min d f + 10 < c ∧ c ≤ max d f + 10 := by
  unfold eitherClock bothClocks withinTen; omega

--@ 26493 26495 | 迟报与早报给出相反单支见证，两例投诉均在两个基准日之后 | 不将两机关视为同案并行救济，早报第0日、到期第7日
theorem bothSingletons :
    (withinTen 7 11 ∧ ¬withinTen 0 11 ∧ eitherClock 7 0 11 ∧ ¬bothClocks 7 0 11) ∧
    (¬withinTen 0 11 ∧ withinTen 7 11 ∧ eitherClock 0 7 11 ∧ ¬bothClocks 0 7 11) := by decide

--@ 26493 26495 | 对两个基准日后所有投诉日，析取与合取给出相同结果当且仅当实报日等于应报日 | 以较晚基准的第十天给出必要性见证，说明何时合并期限完全无损
theorem indistinguishableClocks (d f : Nat) :
    (∀ c, d<c → f<c → (eitherClock d f c ↔ bothClocks d f c)) ↔ d=f := by
  constructor
  · intro h
    have g := h (max d f + 10) (by omega) (by omega)
    unfold eitherClock bothClocks withinTen at g
    omega
  · intro h c _ _
    subst f
    simp [eitherClock,bothClocks]

--@ 26493 26495 | 若实报偏离应报至少十日，则合取不接受任何投诉日；少于十日则存在共同窗口 | 不考虑提前申报可否受理的其他限制，分析两个时段本身
theorem commonWindow (d f : Nat) :
    (∃ c, bothClocks d f c) ↔ max d f < min d f+10 := by
  constructor
  · rintro ⟨c,⟨a,b⟩,g,k⟩; omega
  · intro h; exact ⟨max d f+1,⟨by omega,by omega⟩,by omega,by omega⟩

abbrev notifyDirector (elapsed : Nat) (filedInTen violationDisclosed : Bool) :=
  (10<elapsed ∧ filedInTen=false) ∨ violationDisclosed=true

--@ 26494 26493 | 漏报升级按收到通知后十日，另有已交文件披露违法的独立通报路径 | 固定地方书记路线，主任处罚仍须有因，移送为裁量
theorem followUp :
    ¬notifyDirector 10 false false ∧ notifyDirector 11 false false ∧
    notifyDirector 1 true true ∧ ¬notifyDirector 11 true false := by decide

abbrev filingPetition (voters : Nat) (votedCandidate : Bool) (electionElapsed : Nat)
    (missingPayment : Bool) (paymentElapsed : Nat) :=
  (votedCandidate=true ∨ 5≤voters) ∧
    (electionElapsed≤60 ∨ (missingPayment=true ∧ paymentElapsed≤30))

--@ 26496 | 常规60日后仍可能走未列入付款后30日申请，五名有投票资格者或获票候选人可用 | 固定原声明按期提交，限申请书路线，非总检察长或地方检察官另行申请
theorem paymentWindow :
    filingPetition 5 false 61 true 30 ∧ ¬filingPetition 5 false 61 true 31 ∧
    ¬filingPetition 4 false 61 true 30 ∧ filingPetition 0 true 60 false 0 := by decide

abbrev criminalProtection (compelled related perjury : Bool) :=
  compelled=true ∧ related=true ∧ perjury=false

--@ 26497 26496 26508 | §30强制作证与§35至40调查中，就同一相关事项的刑事豁免均不包括本次伪证 | 仅两种程序中刑事部分，§41另及处罚没收，不推导程序完全等同
theorem commonPerjuryException (p : Bool) :
    (criminalProtection true true p ↔ p=false) ∧
    ¬criminalProtection true false p := by cases p <;> decide

abbrev falseReturns (made permittedAuthorized : Bool) :=
  made=true ∨ permittedAuthorized=true
abbrev petitionLeave (voters : Nat) (ag successful excluded material provable : Bool) :=
  (ag=true ∨ 5≤voters) ∧ successful=true ∧ excluded=false ∧ material=true ∧ provable=true

--@ 26498 26499 | 允许授权代理作虚假申报可入腐败行为条目，但国会或州议会当选人不因而进入这项撤选申请 | 限§§18、24适用虚假申报，合理依据、宣誓及投票资格另给，未代替实体认定
theorem leaveLimit :
    falseReturns false true ∧ petitionLeave 5 false true false true true ∧
    ¬petitionLeave 5 false true true true true ∧ ¬petitionLeave 5 false true false false true ∧
    petitionLeave 0 true true false true true := by decide

abbrev petitionTimes (service returnDay answer : Nat) :=
  returnDay=14 ∧ service+7≤returnDay ∧ returnDay≤answer ∧ answer≤returnDay+7

--@ 26499 | 第十四日传票回期给出最晚第七日送达和最晚第二十一日答辩，两个七天不能合并挪用 | 诉状获准后在选后两个月内提起，第零日为提交日
theorem serviceBoundaries :
    petitionTimes 7 14 21 ∧ ¬petitionTimes 8 14 20 ∧ ¬petitionTimes 6 14 22 := by decide

-- Conditional interpretation of §33(e). Two proved violations; two
-- possible grounds, the others unavailable. Each fact has been accepted
-- by the same judicial majority. No merits or evidentiary inference.
abbrev byViolation (a b c d : Bool) :=
  (a=true ∨ b=true) ∧ (c=true ∨ d=true)
abbrev sameGround (a b c d : Bool) :=
  (a=true ∧ c=true) ∨ (b=true ∧ d=true)

--@ 26499 | 若按逐项可择抗辩解释，强行要求共同理由恰漏两种交叉构型 | 两项已证违法、两项备选理由，其他均不成立，采用同一多数认可，保留(e)款解释问题
theorem defenseQuantifiers (a b c d : Bool) :
    (byViolation a b c d ∧ ¬sameGround a b c d) ↔
    (a=true ∧ b=false ∧ c=false ∧ d=true) ∨
    (a=false ∧ b=true ∧ c=true ∧ d=false) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

abbrev publicationExemption (regular ordinaryBusiness : Bool) (sectionNo : Nat) :=
  regular=true ∧ ordinaryBusiness=true ∧ 2≤sectionNo ∧ sectionNo≤6

--@ 26500 | 定期出版者日常经营的特定条号豁免覆盖2至6，不由此豁免§18G | 仅判断明示的条号排除，不断言任何广告必受规制
theorem ordinaryBusiness :
    publicationExemption true true 6 ∧ ¬publicationExemption true false 6 ∧
    ¬publicationExemption true true 18 := by decide

abbrev mayInquire (signed sworn reasonable : Bool) := signed=true ∧ sworn=true ∧ reasonable=true
abbrev examination (attorney designation : Bool) := attorney=true ∨ designation=true
abbrev summon (court attorney : Bool) := court=true ∨ attorney=true
abbrev bindWitness (necessary namedByAttorney : Bool) := necessary=true ∨ namedByAttorney=true

--@ 26501 26502 | 一名个人具结申诉可启动法院酌情调查，既启动则可由检察官所指派的人到场询问 | 向地区法院且指称选举事项违法合理依据，不套§33五人门槛
theorem singleComplainant :
    mayInquire true true true ∧ ¬mayInquire true false true ∧
    examination false true ∧ ¬examination false false := by decide

--@ 26503 26505 | 调查时法院或检察官可传唤，转上级法院证人是否可被具结另取必要性或检察官指定 | 后者为法院裁量，未把传唤自动视为应转送
theorem separateWitnessStages :
    summon false true ∧ ¬bindWitness false false ∧ bindWitness true false ∧
    bindWitness false true := by decide

abbrev reportSuperior (found conveyed names : Bool) :=
  found=true → conveyed=true ∧ names=true
abbrev processRequired (chargedByReport inCustody : Bool) :=
  chargedByReport=true ∧ inCustody=false

--@ 26504 26507 | 认定违法后报告须含重要事实和姓名，已被报告指控者是否在押影响随后法定触发 | 只看明确前提，报告前依法酌发另论，不据此作个案决定
theorem independentStages :
    ¬reportSuperior true true false ∧ reportSuperior true true true ∧
    processRequired true false ∧ ¬processRequired true true ∧ ¬processRequired false false := by decide

abbrev certifiedCopy (petition byDirector byCourtClerk : Bool) (days : Nat) :=
  10≥days ∧ (if petition then byDirector=true else byCourtClerk=true)

--@ 26509 26499 | 选举诉讼终局判决与腐败行为定罪的认证副本分别由主任及法院书记十天内转送，另有§33(j)即转主任 | 限记录转送，不就选民除名效力、资格或实施作结论
theorem twoTransmitters :
    certifiedCopy true true false 10 ∧ certifiedCopy false false true 10 ∧
    ¬certifiedCopy true false true 10 ∧ ¬certifiedCopy false false true 11 := by decide

-- A later effective date is an independent lower bound.
abbrev amendmentStart (emergency : Bool) (filing publication specified : Nat) :=
  max (if emergency then filing else publication) specified

--@ 18052 18072 22345 | 两编均可随时修订，但共同适用行政程序生效规则，紧急与普通起日恰在发布晚于备案及指定日起点时不同 | 只取依法采纳、出版不早于备案的修订，不推断紧急存续期间或延期
theorem effectiveGap (f p s : Nat) (h : f≤p) :
    (amendmentStart true f p s < amendmentStart false f p s) ↔
      f<p ∧ s<p := by
  simp [amendmentStart]
  omega

abbrev procedureGap (uncovered rulesOK chapterOK lawOK : Bool) :=
  uncovered=true ∧ rulesOK=true ∧ chapterOK=true ∧ lawOK=true
abbrev canInitiate (officeAgent delegated : Bool) :=
  officeAgent=true ∧ delegated=true

--@ 18071 18074 18078 | 获授权的本办代理人可酌启调查，程序空白不解除对其他法律的一致性要求 | 非主任本人，固定已在调查权限范围，新程序仍须主任裁量
theorem delegationLimit :
    canInitiate true true ∧ ¬canInitiate true false ∧ ¬canInitiate false true ∧
    procedureGap true true true true ∧ ¬procedureGap true true true false := by decide

abbrev counselChoice (multiple dualBarred noticeRequired noticeFiled : Bool) :=
  ¬(multiple=true ∧ dualBarred=true) ∧ (noticeRequired=true → noticeFiled=true)
abbrev interviewAccess (requested allowed : Bool) :=
  requested=true → allowed=true

--@ 18073 18074 | 拒绝两名证人共用同一律师与应准许面谈有律师在场可同时满足 | 主任已作多重代理不合规决定，替代律师已按要求通知，未解读利益冲突细则
theorem secondLawyer :
    ¬counselChoice true true true true ∧ counselChoice false false true true ∧
    ¬counselChoice false false true false ∧ interviewAccess true true ∧
    ¬interviewAccess true false := by decide

abbrev requestedInTime (received : Nat) := 0<received ∧ received≤10
abbrev referralProcedure (notified hearingHeld : Bool) (requestDay : Nat) :=
  notified=true ∧ (requestedInTime requestDay → hearingHeld=true)

--@ 26495 18076 18077 | 请求按主任收件时点识别，第十日收到而听审尚未举行阻却移交 | 通知合法送达，收件从次日算，仅比较已届申请窗后的程序门槛，不断言迟延者不得获准
theorem receivedNotPosted (posted received : Nat) (h : requestedInTime posted) (k : posted≤received) :
    (referralProcedure true false received ∧ ¬referralProcedure true false posted ↔
        10<received) ∧ ¬referralProcedure false true received := by
  unfold requestedInTime at h
  simp [referralProcedure,requestedInTime]
  omega

abbrev referralCalendar (inside120 interest within3 : Bool) :=
  within3=true ∧ ¬(inside120=true ∧ interest=true)
abbrev textUnion (inside120 interest within3 : Bool) :=
  within3=true ∨ ¬(inside120=true ∧ interest=true)

--@ 26495 18077 18080 | 相关旧选举三年内、利害关联新选举前的禁移送期内，即使听审已毕也不得移交 | 固定有关旧选举及另一临近选举，不据此判断刚好120天的计算
theorem pendingElection :
    referralProcedure true true 10 ∧ ¬referralCalendar true true true ∧
    referralCalendar true false true ∧ ¬referralCalendar false false false := by decide

--@ 26495 18080 | 将两个不同选举的限制误接为任一即可，恰在仅一个障碍存在时不同 | 规章指明相关旧选举上限与有利害的下一选举禁期，析取为对照模型
theorem twoElectionLimits (inside interest within3 : Bool) :
    (textUnion inside interest within3 ∧ ¬referralCalendar inside interest within3) ↔
      ((inside=true ∧ interest=true) ↔ within3=true) := by
  cases inside <;> cases interest <;> cases within3 <;> decide

abbrev printBlocked (agFiledSuperior : Bool) (repair ballotDeadline : Nat) :=
  agFiledSuperior=true ∧ ballotDeadline<repair
abbrev writeBlocked (agFiledSuperior : Bool) (repair ballotDeadline election : Nat) :=
  printBlocked agFiledSuperior repair ballotDeadline ∧ election<repair

--@ 26495 18079 | 起诉后迟补报导致姓名不得印刷但本款手写或贴签禁令不再阻挡的精确区间 | 主任收表的候选人，检察长在高院起诉要求报送，补齐一切涉诉表，其他资格独立
theorem writeInInterval (initiated : Bool) (repair deadline election : Nat) :
    (printBlocked initiated repair deadline ∧ ¬writeBlocked initiated repair deadline election) ↔
      initiated=true ∧ deadline<repair ∧ repair≤election := by
  cases initiated <;> simp [writeBlocked,printBlocked] <;> omega

--@ 26495 18079 | 已移交但检察长尚未在高院提起强制报送之诉，不满足这条拒印的启动要件 | 用同一逾期补齐日对照正式起诉，非其他选票要求豁免
theorem filingIsNotReferral :
    ¬printBlocked false 18 12 ∧ printBlocked true 18 12 ∧
    ¬writeBlocked true 18 12 18 ∧ writeBlocked true 19 12 18 := by decide

abbrev transcriptClaim (inWriting : Bool) (workDays : Nat) := inWriting=true ∧ workDays≤7
abbrev swornAddition (days : Nat) := days≤5

--@ 18076 | 听审结束后与可阅通知后同过六天，宣誓补充已过五个日历日，笔录书面纠错未过七个工作日 | 固定两起点同日，周末法定假日排除后工作日不多于日历日，纠正由主持人决定
theorem twoHearingClocks (wd : Nat) (h : wd≤6) :
    ¬swornAddition 6 ∧ transcriptClaim true wd ∧ ¬transcriptClaim false wd := by
  simp [swornAddition,transcriptClaim]
  omega

abbrev participantMayRecord (informal notice writtenPermission : Bool) :=
  informal=true ∧ notice=true ∧ writtenPermission=true
abbrev officialRecord (stenographic mechanical : Bool) :=
  stenographic=true ∨ mechanical=true

--@ 18076 18081 | 远程非正式面谈经提前通知并获明确书面许可的参与者录音路径不能移至执法听审 | 仅这两类远程程序，听审由机关正式记录，另行录制禁止，不推及规则制定听证
theorem recordingRoles :
    participantMayRecord true true true ∧ ¬participantMayRecord true true false ∧
    ¬participantMayRecord false true true ∧ officialRecord false true ∧
    ¬officialRecord false false := by decide

-- A signature gate, not a votes-to-prevail gate. Assume exactly three
-- distinct signers and all other procedural requirements satisfied.
structure Route where
  allHearings : Bool
  fullRecord : Bool

abbrev eligibleSigner (q : Route) := q.allHearings=true ∨ q.fullRecord=true
abbrev perSigner (i j k : Route) :=
  eligibleSigner i ∧ eligibleSigner j ∧ eligibleSigner k
abbrev singleRoute (i j k : Route) :=
  (i.allHearings=true ∧ j.allHearings=true ∧ k.allHearings=true) ∨
  (i.fullRecord=true ∧ j.fullRecord=true ∧ k.fullRecord=true)

--@ 17512 | 固定三名不同委员签字，逐人二选一蕴含关系仅有一个方向，同路径要求会排除混合签署 | 本人参加全部听审，或读完或听完整案卷。统一路径是假设对照，非现行要求
theorem mixedPanel :
    (∀ i j k, singleRoute i j k → perSigner i j k) ∧
    perSigner ⟨true,false⟩ ⟨false,true⟩ ⟨true,true⟩ ∧
    ¬singleRoute ⟨true,false⟩ ⟨false,true⟩ ⟨true,true⟩ := by
  refine ⟨?_,by decide,by decide⟩
  intro i j k h
  rcases h with ⟨a,b,c⟩ | ⟨a,b,c⟩
  · exact ⟨.inl a,.inl b,.inl c⟩
  · exact ⟨.inr a,.inr b,.inr c⟩

--@ 17512 | 固定任一人的参与事实，两种审核器都容许补足另两人的充要条件恰是该人至少有一条路径 | 每次可由一人主持，出席及阅卷用独立布尔量，未声称每种组合在每一案件均可发生
theorem unaryProjection (i : Route) :
    ((∃ j k, perSigner i j k) ↔ eligibleSigner i) ∧
    ((∃ j k, singleRoute i j k) ↔ eligibleSigner i) := by
  constructor
  · exact ⟨fun ⟨_,_,h⟩ => h.1, fun h => ⟨i,i,h,h,h⟩⟩
  · constructor
    · rintro ⟨j,k,h⟩; exact (mixedPanel.1 i j k h).1
    · intro h
      rcases h with ha | hr
      · exact ⟨i,i,.inl ⟨ha,ha,ha⟩⟩
      · exact ⟨i,i,.inr ⟨hr,hr,hr⟩⟩

abbrev attendees (i j k : Route) :=
  (i.allHearings=true ∧ i.fullRecord=false) ∨
  (j.allHearings=true ∧ j.fullRecord=false) ∨
  (k.allHearings=true ∧ k.fullRecord=false)
abbrev readers (i j k : Route) :=
  (i.fullRecord=true ∧ i.allHearings=false) ∨
  (j.fullRecord=true ∧ j.allHearings=false) ∨
  (k.fullRecord=true ∧ k.allHearings=false)

--@ 17512 | 仅在三签署人均合格且同时有仅出席者及仅阅听者时误拒 | 一人两路皆通或两路皆不通的情形也参与证明，只比较签署资质
theorem exactMixed (i j k : Route) :
    (perSigner i j k ∧ ¬singleRoute i j k) ↔
    perSigner i j k ∧ attendees i j k ∧ readers i j k := by
  rcases i with ⟨a,b⟩
  rcases j with ⟨c,d⟩
  rcases k with ⟨e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

-- Disjoint class counts among five. The remainder satisfies neither path.
abbrev feasibleMixed (a r b : Nat) := a+r+b≤5 ∧ 3≤a+r+b
abbrev feasibleSingle (a r b : Nat) := a+r+b≤5 ∧ (3≤a+b ∨ 3≤r+b)

--@ 26524 17512 | 五人中任选三名合格者却找不到三名同路径者，按仅出席、仅阅听、两者皆有计数，恰四种构成 | 假设五人合法在任均愿签且无回避等其他障碍，余者两路皆未满足
theorem fourProfiles (a r b : Nat) :
    (feasibleMixed a r b ∧ ¬feasibleSingle a r b) ↔
    (a=1 ∧ r=2 ∧ b=0) ∨ (a=2 ∧ r=1 ∧ b=0) ∨
    (a=2 ∧ r=2 ∧ b=0) ∨ (a=1 ∧ r=1 ∧ b=1) := by
  unfold feasibleMixed feasibleSingle; omega

abbrev twoParties (first second : Nat) := first+second=5 ∧ first≤3 ∧ second≤3
abbrev hearingCount (n : Nat) := 1≤n ∧ n≤5
abbrev signedCount (qualified : Nat) := 3≤qualified ∧ qualified≤5

--@ 26524 17511 17512 | 仅两党填满五席必为三二分布，由一人主持听审不等于一人可独签，三人门槛本身不保证跨党 | 只判断党籍上限、听审人数下限及签署人门槛，其他签字人以完整阅听达标
theorem threeAndTwo (a b : Nat) (h : twoParties a b) :
    ((a=3 ∧ b=2) ∨ (a=2 ∧ b=3)) ∧ hearingCount 1 ∧ ¬signedCount 1 ∧
      signedCount (max a b) := by
  unfold twoParties at h
  unfold hearingCount signedCount
  omega

abbrev decline (written : Bool) (days : Nat) := written=true ∧ days≤3
abbrev replacementMember (byGovernor remainder : Bool) (days : Nat) :=
  byGovernor=true ∧ remainder=true ∧ days≤60

--@ 26528 26524 | 公职提名第三日仅口头拒绝仍触发视为空缺，随后六十日内由州长补剩余任期 | 仅未及时书拒的视为空缺，补位时钟独立从空缺日起，不累加为名义提名后固定63日
theorem twoVacancyClocks :
    decline true 3 ∧ ¬decline false 3 ∧ ¬decline true 4 ∧
    replacementMember true true 60 ∧ ¬replacementMember true false 60 ∧
    ¬replacementMember true true 61 := by decide

abbrev compensation (pay expenses total : Nat) := pay≤5000 ∧ total=pay+expenses

--@ 26529 26524 | 五人各自年酬封顶5000美元不排除加必要费用后总支出超过25000 | 假设整年五名相同获定年酬及已核必要费用，不涉及额外文职拨款
theorem expensesSeparate (e : Nat) :
    compensation 5000 e (5000+e) ∧
    (25000 < 5*(5000+e) ↔ 0<e) ∧ ¬compensation 5001 0 5001 := by
  unfold compensation; omega

abbrev copies (appeal written pertinent : Bool) := appeal=true ∧ written=true ∧ pertinent=true
abbrev accessible (excluded : Bool) := excluded=false
abbrev correctedTranscript (agreed conforms approved : Bool) (days : Nat) :=
  agreed=true ∧ conforms=true ∧ approved=true ∧ days≤10

--@ 26527 17513 17511 | 非上诉人可查公开材料，不满足上诉人书面索取条款，双方同意更正仍受证据一致性与批准限制 | 非排除材料且无特别延长期，十日从收到笔录算，不排除其他人依规自费索取
theorem accessIsNotCorrection :
    accessible false ∧ ¬copies false true true ∧ copies true true true ∧
    ¬correctedTranscript true false true 9 ∧ correctedTranscript true true true 10 ∧
    ¬correctedTranscript true true true 11 := by decide

-- General finite pool. a and r count people satisfying only one route,
-- b counts people satisfying both. Unsatisfied people fill the remaining
-- observed spots. Outside completions use three analogous counts.
abbrev extendMixed (n q k a r b : Nat) :=
  ∃ x y z : Nat, k+x+y+z≤n ∧ q≤a+x+r+y+b+z
abbrev extendSingle (n q k a r b : Nat) :=
  ∃ x y z : Nat, k+x+y+z≤n ∧ (q≤a+x+b+z ∨ q≤r+y+b+z)

--@ 26524 17512 | 从总人数n中择q签署，观察k人后可补为原规则合格的精确界限 | 麻州取n为5、q为3，任一未观察者可具任一路径，状态计数互斥且能按人标记
theorem mixedExtension (n q k a r b : Nat) (hk : k≤n) :
    extendMixed n q k a r b ↔ q+k≤n+a+r+b := by
  constructor
  · rintro ⟨x,y,z,h,g⟩; omega
  · intro h; exact ⟨n-k,0,0,by omega,by omega⟩

--@ 26524 17512 | 同样观察下统一路径的可补足人数由单路径较大者决定 | 对照模型，未观察者可全补同一条路径，未计回避等外部限制
theorem singleExtension (n q k a r b : Nat) (hk : k≤n) :
    extendSingle n q k a r b ↔ q+k≤n+max a r+b := by
  constructor
  · rintro ⟨x,y,z,h,g⟩; omega
  · intro h; exact ⟨0,0,n-k,by omega,by omega⟩

abbrev sameProjections (n q k : Nat) :=
  ∀ a r b : Nat, a+r+b≤k → (extendMixed n q k a r b ↔ extendSingle n q k a r b)

--@ 26524 17512 | 任意固定k人全部状态的投影一致，当且仅当未观察者至少能独自补到差一人 | 由法定五取三抽象至0≤q≤n，反例是仅出席一人和仅阅听q+k−n−1人，其余已观察者均不合格
theorem exactProjectionThreshold (n q k : Nat) (hi : q≤n) (hk : k≤n) :
    sameProjections n q k ↔ q+k≤n+1 := by
  constructor
  · intro h
    by_cases bad : q+k≤n+1
    · exact bad
    have h1 := h 1 (q+k-n-1) 0 (by omega)
    rw [mixedExtension n q k _ _ _ hk,singleExtension n q k _ _ _ hk] at h1
    omega
  · intro h a r b _
    rw [mixedExtension n q k _ _ _ hk,singleExtension n q k _ _ _ hk]
    omega

--@ 26524 17512 | 五人中选三名，任意至多三人投影相同，观察四人即出现一人仅出席、一人仅阅听、两人均无的分歧 | 区别于已指定三名签署人，剩余人选资格可变；四人见证允许补第五人
theorem firstVisibleAtFour (k : Nat) (hk : k≤5) :
    (sameProjections 5 3 k ↔ k≤3) ∧
    extendMixed 5 3 4 1 1 0 ∧ ¬extendSingle 5 3 4 1 1 0 := by
  rw [exactProjectionThreshold 5 3 k (by decide) hk,
    mixedExtension 5 3 4 1 1 0 (by decide),singleExtension 5 3 4 1 1 0 (by decide)]
  omega

-- A direct application to the ordinary June 2026 filing round, nominal
-- days within June. All endpoints here are ordinary weekdays.
abbrev byFive (deadline day minute : Nat) := day<deadline ∨ (day=deadline ∧ minute≤17*60)
abbrev objectionFiled (received minute : Nat) := byFive (2+3) received minute
abbrev noticePosted (posted minute : Nat) := byFive 10 posted minute
abbrev adjudication (hearing decision minute : Nat) :=
  15≤hearing ∧ hearing≤decision ∧ byFive (5+21) decision minute

--@ 26531 26534 26535 26525 17508 17512 25992 | 2026年6月2日州级党派常规提名纸届期，异议5日、委员会通知10日、听审最早15日、决定至26日17时 | 仅这轮，异议送达州务卿处，委员会按规定邮寄，文书另齐，无改期或特殊选举
theorem juneDocket :
    objectionFiled 5 1020 ∧ ¬objectionFiled 5 1021 ∧
    noticePosted 10 1020 ∧ ¬noticePosted 11 600 ∧
    adjudication 15 26 1020 ∧ ¬adjudication 14 26 1020 ∧
    ¬adjudication 15 26 1021 := by decide

abbrev mailObjection (posted received minute : Nat) :=
  posted≤received ∧ objectionFiled received minute
abbrev mailNotice (posted received minute : Nat) :=
  posted≤received ∧ noticePosted posted minute
abbrev copyService (filed posted : Nat) (registeredOrCertified returnReceipt : Bool) :=
  filed≤posted ∧ posted≤filed+1 ∧ registeredOrCertified=true ∧ returnReceipt=true

--@ 17507 17508 26531 26534 | 各在最后一日投邮，异议下周才收到即逾期，委员会通知次日到达仍符合寄发时限 | 2026年6月这一周期，充分付资地址无误，认证或挂号要求另足，异议人副本可隔日寄
theorem depositVersusReceipt :
    ¬mailObjection 5 8 600 ∧ mailNotice 10 11 600 ∧
    copyService 4 5 true true ∧ ¬copyService 4 5 true false ∧
    ¬copyService 3 5 true true := by decide

abbrev statutoryLimitExtension (goodCause timelyMotion statutory : Bool) :=
  goodCause=true ∧ timelyMotion=true ∧ statutory=false
abbrev withdrawalRefund (declined withdrewBeforeRuling : Bool) :=
  declined=true ∧ withdrewBeforeRuling=false

--@ 17508 26531 | 法定异议期不能经本规章一般展期程序改变，主动撤回并不产生拒绝管辖时的25美元退费 | 仅审查可走的程序，撤回与拒绝管辖为互斥事件，非设定复议或衡平救济上限
theorem noExtension :
    ¬statutoryLimitExtension true true true ∧ statutoryLimitExtension true true false ∧
    withdrawalRefund true false ∧ ¬withdrawalRefund false true ∧
    ¬withdrawalRefund false false := by decide

abbrev candidateReview (requestedBefore : Bool) (required certified hours : Nat) :=
  requestedBefore=false ∧ 10*certified≤11*required ∧ hours≤48
abbrev candidateAppeal (required certified hours : Nat) :=
  10*certified≤11*required ∧ hours≤72
abbrev commissionAppeal (registrarFailure localMatter : Bool) :=
  registrarFailure=false ∧ localMatter=false

--@ 26531 26532 26530 17508 | 要100签时有110仍可申请一次复查，复查后增至111则失去本条诉讼门槛，不能改走委员会 | 适用常规州选举，前后48及72小时分别从认证末日与州送件末刻算，书面、名单及先送州务卿等均满足
theorem certificationRoutes :
    candidateReview false 100 110 48 ∧ ¬candidateReview true 100 110 48 ∧
    candidateAppeal 100 110 72 ∧ ¬candidateAppeal 100 111 72 ∧
    ¬commissionAppeal true false ∧ ¬commissionAppeal false true := by decide

abbrev vacateName (sameOffice properObjection appeared allegationProven : Bool) :=
  sameOffice=true ∧ properObjection=true ∧ (appeared=false ∨ allegationProven=true)

--@ 26526 26530 26531 | 同一州职位获正式提名的异议人指称虚构或姓名不实，传唤后无人应召即有撤销支线，到场则须经听审认定 | 仅州职位且§5其余手续满足，不以§11提及§6误认其授予地方管辖
theorem absentNominee :
    vacateName true true false false ∧ ¬vacateName true true true false ∧
    vacateName true true true true ∧ ¬vacateName false true false true ∧
    ¬vacateName true false false true := by decide

abbrev localObjection (filing certification objection : Nat) :=
  objection≤max filing certification + 2
abbrev localDecision (petition andQualifies : Bool) (day : Nat) :=
  day≤4 ∨ (petition=true ∧ andQualifies=true ∧ day≤14)
abbrev petitionDelay (election : Nat) := 14+30≤election

--@ 26533 26530 | 地方异议以较晚基准加两工作日，地方问题第14天决定且立即取得资格，仅在距投票至少44天才满足预留30天的假设 | 无异章程、普通地区，取得资格另需时间则此式不足，不把地方异议转给州委员会
theorem fortyFourDays (e : Nat) (h : 14≤e) :
    localObjection 1 4 6 ∧ ¬localObjection 1 4 7 ∧ ¬commissionAppeal false true ∧
    (petitionDelay e ↔ 30≤e-14) ∧ localDecision true true 14 ∧
    ¬localDecision true false 14 ∧ ¬localDecision false true 14 := by
  unfold localObjection commissionAppeal petitionDelay localDecision
  simp
  omega

abbrev motionWithoutHearing (injury noAid publicInterest : Bool) :=
  injury=true ∨ noAid=true ∨ publicInterest=true
abbrev motionWindow (responsesComplete deadline day : Nat) :=
  responsesComplete≤day ∨ deadline<day

--@ 17509 | 书面动议无人全部回应但期限已过可处理，无听审裁量只须三项理由之一 | 指可常规裁决的窗口，并未禁止更早可修改裁定，不等于可略过本案听审
theorem motionConditions (a b d : Nat) :
    (motionWindow a b d ↔ min a (b+1)≤d) ∧
    motionWithoutHearing false true false ∧ ¬motionWithoutHearing false false false := by
  unfold motionWindow motionWithoutHearing
  simp
  omega

abbrev reconsider (mail deadline motion ruling : Nat) :=
  mail≤motion ∧ motion≤mail+10 ∧ motion≤ruling ∧ ruling≤deadline
abbrev courtWindow (specificRule : Bool) (received filed : Nat) :=
  received≤filed ∧ filed≤received+(if specificRule then 5 else 30)

--@ 17512 26525 26530 22323 | 6月州提名案22日寄决定，至26日17时须提交并处理复议，不能用满十天，司法复审另从收到算五日 | 假设24日收，29日内起诉，复审例未提复议，无顺延，除外一般30日规则，不处理迟发救济
theorem reviewWindows :
    reconsider 22 26 25 26 ∧ ¬reconsider 22 26 25 29 ∧
    ¬reconsider 22 26 30 30 ∧ courtWindow true 24 29 ∧
    ¬courtWindow true 24 30 ∧ courtWindow false 24 30 := by decide

--@ 17512 26525 | 复议在委员会决定法定末日之前收到，若当日即可处理，提交上限是寄出加十日与决定期限的较早者 | 同日允许处理，按日建模，末日17时细限另核，假设期间不另调整
theorem dualCeiling (m d t : Nat) (hm : m≤t) :
    (∃ act, reconsider m d t act) ↔ t≤min (m+10) d := by
  constructor
  · rintro ⟨act,_,h,g,j⟩; omega
  · intro h; exact ⟨t,hm,by omega,by omega,by omega⟩

abbrev evidenceTrigger (officials unread : Nat) := officials < 2*unread
abbrev signThreshold (attended readBoth overlap : Nat) :=
  3 + overlap ≤ attended + readBoth

--@ 22316 17512 26524 | 五名均作决定且签字合格者都已听读证据时，三人签署资质足以排除多数未听读证据的触发，反向不然 | 出席全部听审与听读全案卷可能交叠，听读证据不等于遍阅全部卷宗，仅比门槛，非替代建议决定程序
theorem evidenceAndRecord (a r b u : Nat) (h : a+r+u≤5+b) :
    (signThreshold a r b → ¬evidenceTrigger 5 u) ∧
    ¬evidenceTrigger 5 2 ∧ ¬signThreshold 1 1 0 := by
  unfold signThreshold evidenceTrigger
  omega

abbrev exParteBar (internal inRecord allPresent : Bool) :=
  internal=false ∧ inRecord=false ∧ allPresent=false
abbrev reliedOn (offered inRecord : Bool) := offered=true ∧ inRecord=true

--@ 17513 17511 | 全体到场可使非卷内提交不触发单方接触禁令，仍不得据此跳过证据入卷 | 限有关人员向参与决定者提出争议事实证据，排除内部行政事务，未主张其他接触均合法
theorem presentButNotFiled :
    ¬exParteBar false false true ∧ ¬reliedOn true false ∧
    exParteBar false false false ∧ ¬exParteBar true false false ∧
    reliedOn true true := by decide

-- 950 CMR 48 is the question-petition rule. No extrapolation to candidates.
abbrev filingSequence (municipal cert stateFiled stateDue : Nat) :=
  municipal+14≤stateDue ∧ municipal≤cert ∧ cert+2≤stateDue ∧
  cert≤stateFiled ∧ stateFiled≤stateDue

--@ 17436 26210 17441 | 问题请愿先交地方认证再交州，两道提前量从州截止日起算，不能误用实际早交日 | 通常倡议、单镇，每日均在时限前办毕，申请人自行取回送州，不适用公策问题
theorem earlierFiling :
    filingSequence 1 10 11 15 ∧ ¬filingSequence 1 10 11 11 ∧
    ¬filingSequence 1 14 15 15 ∧ ¬filingSequence 1 10 9 15 := by decide

abbrev paper (halfInchesWide halfInchesLong : Nat) (white duplex black : Bool) :=
  halfInchesWide≤17 ∧ halfInchesLong≤28 ∧ white=true ∧ duplex=true ∧ black=true
abbrev formMatches (width length : Nat) (textAndLayout unmarked : Bool) :=
  width=17 ∧ length=28 ∧ textAndLayout=true ∧ unmarked=true

--@ 17438 17437 26150 17442 | 8.5乘11英寸虽不超尺寸上限，若州原件为8.5乘14英寸仍不符精确复本 | 白纸黑字双面、同文字版式，假定原纸为最大值，单位半英寸
theorem formatMismatch :
    paper 17 22 true true true ∧ ¬formMatches 17 22 true true ∧
    formMatches 17 28 true true ∧ ¬paper 17 28 true false true ∧
    ¬paper 18 28 true true true := by decide

abbrev faceElements (localClock stateClock above continued : Bool) :=
  localClock=true ∧ stateClock=true ∧ above=true ∧ continued=true
abbrev reverseElements (warning certify area codes : Bool) :=
  warning=true ∧ certify=true ∧ (area=true → codes=true)

--@ 17439 17440 26150 | 正面两道日期时刻均需标出，背面登记说明区可以没有，有则须列代码，警示与认证框另必需 | 仅表单版式局部，摘要位置及背面续号固定，不推断漏印的最终救济
theorem conditionalCode :
    faceElements true true true true ∧ ¬faceElements true false true true ∧
    reverseElements true true false false ∧ ¬reverseElements true true true false ∧
    ¬reverseElements false true true true ∧ reverseElements true true true true := by decide

abbrev localCertified (oneTown : Bool) (registrars : Nat) :=
  oneTown=true ∧ 3≤registrars
abbrev statewideCountable (localOK sameFormat extra : Bool) :=
  localOK=true ∧ sameFormat=true ∧ extra=false

--@ 17441 17442 17437 26210 | 地方对同一镇签字照常认证，州复核仍可因画线而整页排除，少于三位登记官签字属于未认证 | 另假定选民本身适格，举例用在摘要下画线，不将县限额与前两类混同
theorem twoLevelSheet :
    localCertified true 3 ∧ ¬localCertified true 2 ∧ ¬localCertified false 3 ∧
    ¬statewideCountable true true true ∧ statewideCountable true true false ∧
    ¬statewideCountable true false false := by decide

-- Count affected signatures once, even if several defects are present.
abbrev remaining (certified removed required : Nat) := required≤certified-removed

--@ 26150 17442 | Walsh记录中58,932个已认证签名若去掉3,507则较57,100少1,675，去掉至多1,832才仍够数 | 1998年事实，仅验算精确复本规则的数字后果，不把后来编排的规章倒用或按重叠类别重复扣除
theorem walshBoundary (removed : Nat) :
    (remaining 58932 removed 57100 ↔ removed≤1832) ∧
    ¬remaining 58932 3507 57100 ∧ 57100-(58932-3507)=1675 := by
  unfold remaining; omega

abbrev countyCredit (need received : Nat) := min (need/4) received

--@ 17442 17437 | 只从四县取签名时，若四县数字均够则可达标恰在所需量被四整除 | 假设县以外无签名，四分之一以所需非实得计算，整数向下取整
theorem exactlyFour (n a b c d : Nat) (ha : n/4≤a) (hb : n/4≤b)
    (hc : n/4≤c) (hd : n/4≤d) :
    (n≤countyCredit n a+countyCredit n b+countyCredit n c+countyCredit n d) ↔ n%4=0 := by
  unfold countyCredit; omega

--@ 17442 17437 | 2025至2026首轮每县18,643，前四县均满仍差两个，第五县一与二个分属界线两侧 | 只取该轮官方数量，前四县即使超额也不补足第五县，不预测其后新轮
theorem fifthCounty (e : Nat) :
    (74574 ≤ 4*countyCredit 74574 25000+countyCredit 74574 e) ↔ 2≤e := by
  unfold countyCredit; omega

abbrev inspectionGate (secretary pastDue processed finalToTen : Bool) :=
  secretary=true ∧ pastDue=true ∧ processed=true ∧ finalToTen=true

--@ 17443 | 州提交期后完成计数仍不能跳过向首十人提供正式终数的公开查阅限制 | 仅排除本条障碍，地方持有版本不同，不创设无条件查阅权，处理期合理性外给
theorem finalCountNotice :
    ¬inspectionGate true true true false ∧ inspectionGate true true true true ∧
    ¬inspectionGate false true true true ∧ ¬inspectionGate true true false true := by decide

-- Equipment replacement loans. Conditional administration only. The
-- statute does not establish the existence of a current appropriation.
abbrev programGate (municipal covered appropriated : Bool) :=
  municipal=true ∧ covered=true ∧ appropriated=true
abbrev equipmentGate (replacementYear approved election : Nat) :=
  1995≤replacementYear ∧ approved+180≤election
abbrev startQuarter (loanQuarter : Nat) := if loanQuarter≤2 then 2 else 6

--@ 17514 17515 17516 21832 | 市镇两类打孔卡设备合适替换日与批准提前180天独立，1995年起包括当年，拨款另核 | 只取两类皆主张替换者，不断言现在有资金，批准距指定选举按日计算
theorem twoEquipmentDates :
    programGate true true true ∧ ¬programGate true true false ∧
    equipmentGate 1995 100 280 ∧ ¬equipmentGate 1994 100 280 ∧
    ¬equipmentGate 1995 101 280 := by decide

abbrev repayment (cherrySheet reasonableInterest : Bool) (years : Nat) :=
  cherrySheet=true ∧ reasonableInterest=true ∧ years≤10

--@ 17517 21832 | 当年第二、三季放款使开始扣款季相隔四季，满十年期限仍从贷款发放计 | 次年二季记为6，整年对周年，利率由主管确定，申请书须列明分期、逐年与总金额
theorem fixedLoanEnd :
    startQuarter 3 = startQuarter 2+4 ∧ repayment true true 10 ∧
    ¬repayment true true 11 ∧ ¬repayment false true 10 := by decide

abbrev completeLoan (annual aggregate authorized : Bool) :=
  annual=true ∧ aggregate=true ∧ authorized=true
abbrev approvalOrder (receiptA receiptB approvalA approvalB : Nat) :=
  receiptA<receiptB → approvalA≤approvalB
abbrev noticeLoan (eligible compliant funds : Bool) :=
  eligible=true ∧ compliant=true ∧ funds=true
abbrev priorToFunds (terms agreement opinion : Bool) :=
  terms=true ∧ agreement=true ∧ opinion=true

--@ 17518 17519 | 两宗完整合格申请都获准，按收到顺序不得倒置，汇总金额不替代逐年数字 | 两案审查均通过且有拨款，先后非同日，额数属裁量，补件请求另论
theorem orderOfApproval :
    completeLoan true true true ∧ ¬completeLoan false true true ∧
    approvalOrder 1 2 3 4 ∧ ¬approvalOrder 1 2 4 3 := by decide

--@ 17520 17521 | 可用拨款与资格等满足即须通知，实际拨付前的法律意见仍可缺而阻却 | 州务卿审核已定，法律顾问意见须符合授权和可执行等要求，非通知即付款
theorem notificationBeforeFunds :
    noticeLoan true true true ∧ ¬noticeLoan true true false ∧
    ¬priorToFunds true true false ∧ priorToFunds true true true := by decide

-- If the chair is among the observed members and attends all hearings,
-- at least one observed member has path A. Otherwise the unobserved chair
-- can satisfy both paths in a completion. These are sensitivity tests.
abbrev chairSeen (k : Nat) :=
  ∀ a r b : Nat, a+r+b≤k → 1≤a+b →
    (extendMixed 5 3 k a r b ↔ extendSingle 5 3 k a r b)

--@ 26524 17507 17511 17512 | 即使固定主席到齐并在观察名单内，五取三的首次可见差异仍在四人 | 主席实际主持且出席全部听审为情景约束，不要求其必然签字或必然已读全卷
theorem chairAmongObserved (k : Nat) (hk : k≤5) :
    chairSeen k ↔ k≤3 := by
  constructor
  · intro h
    by_cases small : k≤3
    · exact small
    have g := h 1 (k-3) 0 (by omega) (by omega)
    rw [mixedExtension 5 3 k _ _ _ hk,singleExtension 5 3 k _ _ _ hk] at g
    omega
  · intro h a r b bound _
    exact ((firstVisibleAtFour k hk).1.mpr h) a r b bound

abbrev unobservedChairMixed (k a r b : Nat) :=
  ∃ x y z : Nat, k+x+y+z≤5 ∧ 1≤x+z ∧ 3≤a+x+r+y+b+z
abbrev unobservedChairSingle (k a r b : Nat) :=
  ∃ x y z : Nat, k+x+y+z≤5 ∧ 1≤x+z ∧ (3≤a+x+b+z ∨ 3≤r+y+b+z)

--@ 26524 17507 17511 17512 | 未观察者含出席全程的主席时，两种规则各自的可补足域也不变 | 主席仍可同时阅听全卷，其他未观察席位均可走任一路
theorem chairAmongUnobserved (k a r b : Nat) (h : k<5) :
    (unobservedChairMixed k a r b ↔ extendMixed 5 3 k a r b) ∧
    (unobservedChairSingle k a r b ↔ extendSingle 5 3 k a r b) := by
  rw [mixedExtension 5 3 k _ _ _ (by omega),singleExtension 5 3 k _ _ _ (by omega)]
  constructor
  · constructor
    · rintro ⟨x,y,z,g,_,j⟩; omega
    · intro j; exact ⟨0,0,5-k,by omega,by omega,by omega⟩
  · constructor
    · rintro ⟨x,y,z,g,_,j⟩; omega
    · intro j; exact ⟨0,0,5-k,by omega,by omega,by omega⟩

--@ 17512 | 若三名指定委员中任一条路线蕴涵另一条，且蕴涵方向对三人一致，统一路线对该组无损 | 仅取参加全部听审足以读听全卷的方向，反向由交换两谓词得到
theorem commonImplication (i j k : Route)
    (a : i.allHearings=true → i.fullRecord=true)
    (b : j.allHearings=true → j.fullRecord=true)
    (c : k.allHearings=true → k.fullRecord=true) :
    perSigner i j k ↔ singleRoute i j k := by
  constructor
  · rintro ⟨u,v,w⟩
    exact .inr ⟨u.elim a id, v.elim b id, w.elim c id⟩
  · exact mixedPanel.1 i j k

end MA.Elections53
#print axioms MA.Elections53.accessToBoth
#print axioms MA.Elections53.joinAndHearing
#print axioms MA.Elections53.testimonyException
#print axioms MA.Elections53.reviewCalendars
#print axioms MA.Elections53.travelUnits
#print axioms MA.Elections53.incompleteMajority
#print axioms MA.Elections53.meetingAbsence
#print axioms MA.Elections53.possibleDate
#print axioms MA.Elections53.twoEpochs
#print axioms MA.Elections53.seventyDays
#print axioms MA.Elections53.specialVsDefault
#print axioms MA.Elections53.recessTuesday
#print axioms MA.Elections53.expiringOffice
#print axioms MA.Elections53.strictTransition
#print axioms MA.Elections53.geographicVeto
#print axioms MA.Elections53.noticeSurvives
#print axioms MA.Elections53.differentSeat
#print axioms MA.Elections53.intersection2026
#print axioms MA.Elections53.constitutionalCycle
#print axioms MA.Elections53.termAndPlatform
#print axioms MA.Elections53.phasePartition
#print axioms MA.Elections53.staggered
#print axioms MA.Elections53.runnerUp
#print axioms MA.Elections53.pairRestriction
#print axioms MA.Elections53.staggeredTransfer
#print axioms MA.Elections53.concurrentVerbs
#print axioms MA.Elections53.conditionalCollision
#print axioms MA.Elections53.appointmentBoundary
#print axioms MA.Elections53.prioritySensitivity
#print axioms MA.Elections53.separateTenure
#print axioms MA.Elections53.actsPendingAppointment
#print axioms MA.Elections53.threeMilestones
#print axioms MA.Elections53.abolitionFilter
#print axioms MA.Elections53.differentActors
#print axioms MA.Elections53.attemptSufficient
#print axioms MA.Elections53.affidavitXor
#print axioms MA.Elections53.separateReports
#print axioms MA.Elections53.removalOnly
#print axioms MA.Elections53.districtAfterCertification
#print axioms MA.Elections53.alternativeFault
#print axioms MA.Elections53.adIsNotEditorial
#print axioms MA.Elections53.printSignature
#print axioms MA.Elections53.partyExceptions
#print axioms MA.Elections53.consentGate
#print axioms MA.Elections53.inactiveText
#print axioms MA.Elections53.invalidCannotSupplyPredicate
#print axioms MA.Elections53.lostJudgment
#print axioms MA.Elections53.removalConjunction
#print axioms MA.Elections53.countryException
#print axioms MA.Elections53.independentDisclosures
#print axioms MA.Elections53.paymentPromise
#print axioms MA.Elections53.twoReports
#print axioms MA.Elections53.filingLocation
#print axioms MA.Elections53.removeDuplicate
#print axioms MA.Elections53.conversion
#print axioms MA.Elections53.hostGate
#print axioms MA.Elections53.substituteProof
#print axioms MA.Elections53.giftBand
#print axioms MA.Elections53.onlineThresholds
#print axioms MA.Elections53.affiliationError
#print axioms MA.Elections53.twoLocals
#print axioms MA.Elections53.lastFive
#print axioms MA.Elections53.websiteDespiteEmpty
#print axioms MA.Elections53.stackedDisclaimers
#print axioms MA.Elections53.exactlyTwoFifty
#print axioms MA.Elections53.debtNotCountedTwice
#print axioms MA.Elections53.cutoffDifference
#print axioms MA.Elections53.noImpliedPermission
#print axioms MA.Elections53.exactSubvendor
#print axioms MA.Elections53.historyMatters
#print axioms MA.Elections53.demandIndependent
#print axioms MA.Elections53.localIsNotOneOffice
#print axioms MA.Elections53.recallLocation
#print axioms MA.Elections53.preliminaryBallot
#print axioms MA.Elections53.reviewDelay
#print axioms MA.Elections53.clerkExample
#print axioms MA.Elections53.exactClockGap
#print axioms MA.Elections53.bothSingletons
#print axioms MA.Elections53.indistinguishableClocks
#print axioms MA.Elections53.commonWindow
#print axioms MA.Elections53.followUp
#print axioms MA.Elections53.paymentWindow
#print axioms MA.Elections53.commonPerjuryException
#print axioms MA.Elections53.leaveLimit
#print axioms MA.Elections53.serviceBoundaries
#print axioms MA.Elections53.defenseQuantifiers
#print axioms MA.Elections53.ordinaryBusiness
#print axioms MA.Elections53.singleComplainant
#print axioms MA.Elections53.separateWitnessStages
#print axioms MA.Elections53.independentStages
#print axioms MA.Elections53.twoTransmitters
#print axioms MA.Elections53.effectiveGap
#print axioms MA.Elections53.delegationLimit
#print axioms MA.Elections53.secondLawyer
#print axioms MA.Elections53.receivedNotPosted
#print axioms MA.Elections53.pendingElection
#print axioms MA.Elections53.twoElectionLimits
#print axioms MA.Elections53.writeInInterval
#print axioms MA.Elections53.filingIsNotReferral
#print axioms MA.Elections53.twoHearingClocks
#print axioms MA.Elections53.recordingRoles
#print axioms MA.Elections53.mixedPanel
#print axioms MA.Elections53.unaryProjection
#print axioms MA.Elections53.exactMixed
#print axioms MA.Elections53.fourProfiles
#print axioms MA.Elections53.threeAndTwo
#print axioms MA.Elections53.twoVacancyClocks
#print axioms MA.Elections53.expensesSeparate
#print axioms MA.Elections53.accessIsNotCorrection
#print axioms MA.Elections53.mixedExtension
#print axioms MA.Elections53.singleExtension
#print axioms MA.Elections53.exactProjectionThreshold
#print axioms MA.Elections53.firstVisibleAtFour
#print axioms MA.Elections53.juneDocket
#print axioms MA.Elections53.depositVersusReceipt
#print axioms MA.Elections53.noExtension
#print axioms MA.Elections53.certificationRoutes
#print axioms MA.Elections53.absentNominee
#print axioms MA.Elections53.fortyFourDays
#print axioms MA.Elections53.motionConditions
#print axioms MA.Elections53.reviewWindows
#print axioms MA.Elections53.dualCeiling
#print axioms MA.Elections53.evidenceAndRecord
#print axioms MA.Elections53.presentButNotFiled
#print axioms MA.Elections53.earlierFiling
#print axioms MA.Elections53.formatMismatch
#print axioms MA.Elections53.conditionalCode
#print axioms MA.Elections53.twoLevelSheet
#print axioms MA.Elections53.walshBoundary
#print axioms MA.Elections53.exactlyFour
#print axioms MA.Elections53.fifthCounty
#print axioms MA.Elections53.finalCountNotice
#print axioms MA.Elections53.twoEquipmentDates
#print axioms MA.Elections53.fixedLoanEnd
#print axioms MA.Elections53.orderOfApproval
#print axioms MA.Elections53.notificationBeforeFunds
#print axioms MA.Elections53.chairAmongObserved
#print axioms MA.Elections53.chairAmongUnobserved
#print axioms MA.Elections53.commonImplication
