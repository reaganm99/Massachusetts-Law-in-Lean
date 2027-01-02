import Std
namespace MA.Programs73.Programs
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25A/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section8
-- https://www.mass.gov/regulations/225-CMR-1300-doer-co2-budget-trading-program-auction-regulation
-- https://www.mass.gov/regulations/225-CMR-2500-participation-in-the-green-communities-program-for-municipalities-served-by-municipal-light-plants
-- https://www.mass.gov/regulations/225-CMR-2600-massachusetts-offers-rebates-for-electric-vehicles-mor-ev-program
-- https://www.mass.gov/regulations/310-CMR-1500-state-environmental-code-title-5-standard-requirements-for-the-siting-construction-inspection-upgrade-and-expansion-of-on-site-sewage-treatment-and-disposal-systems-and-for-the-transport-and-disposal-of-septage
-- https://www.mass.gov/regulations/310-CMR-1900-solid-waste-management
-- https://www.mass.gov/regulations/313-CMR-1100-watershed-protection
-- https://www.mass.gov/regulations/700-CMR-500-regulation-of-certain-roadways-and-bridges

/- 310 CMR 19.006 has its own exception when the content clearly
   indicates otherwise. Section 19.202 adds a handling-facility direction
   about what the context clearly implies or indicates. Their factual
   relation is deliberately an input. A clear departure removes a default.
   It does not by itself supply the replacement classification. -/
def classify (content context plain alternate : Prop) : Prop :=
  ((content ∨ context) ∧ alternate) ∨ (¬content ∧ ¬context ∧ plain)
def operate (exempt site manageable dep board : Prop) (size cap : Nat) : Prop :=
  ¬exempt ∧ site ∧ manageable ∧ dep ∧ board ∧ size ≤ cap
def disagreement (p q : Prop) := (p ∧ ¬q) ∨ (q ∧ ¬p)

--@ 11153 11220 11221 11225 | 保留总定义自身的文义例外时，处理场语境条款改变大件接收路径，恰须语境另指而一般文义未另指、两义分类相异且独立关卡全过 | 单测第207项第11款的接收路径。限定处理场，选址豁免、适用许可证、可管理与方案及环境控制相容、主管限制和卫生委员会已订禁令及上限分列。替代含义外给
theorem contextGate (content context plain alt exempt site plan dep board : Prop)
    (size cap : Nat) :
    let ok := operate exempt site plan dep board size cap
    disagreement (ok ∧ classify content context plain alt)
      (ok ∧ classify content False plain alt) ↔
      context ∧ ¬content ∧ disagreement plain alt ∧ ¬exempt ∧ site ∧
      plan ∧ dep ∧ board ∧ size ≤ cap := by
  unfold operate classify disagreement
  grind

--@ 11153 11221 11225 | 即便保留两套分类和其他条件，若语境清楚另指必已满足总定义文义例外，去掉专门语境门对所有物件和地方上限的接收判断均无影响 | 仅给条件性冗余证明，未主张两种措辞存在实际适用分歧，也不因一条路径不通推定所有路径均被禁止
theorem contextSame (content context plain alt eligible : Prop) (size cap : Nat)
    (nested : context → content) :
    (eligible ∧ size ≤ cap ∧ classify content context plain alt) ↔
    (eligible ∧ size ≤ cap ∧ classify content False plain alt) := by
  unfold classify
  grind

--@ 11153 11220 11225 | 把示例误当穷尽名单只会漏掉未列举而异常大的物件中、满足运营条件且不超过地方上限的一段；不因尺寸适合即取得许可 | 限无语义偏离、已设有效上限。举例中亦固定体积异常大的观察对象，单测第11款，未把主管可订限制理解成已经订立
theorem openList (large listed exempt site plan dep board : Prop) (size cap : Nat) :
    let passed := operate exempt site plan dep board size cap
    ((large ∧ passed) ∧ ¬(large ∧ listed ∧ passed)) ↔
     large ∧ ¬listed ∧ ¬exempt ∧ site ∧ plan ∧ dep ∧ board ∧ size ≤ cap := by
  unfold operate
  grind

--@ 11153 11225 | 若误用地方上限定义大件而忽略实际体积分类，对超限物件返回非大件与拒绝沿本项接收是不同判断。对任意两种上限，接收差异只落在两者之间一侧含端点的区间 | 只比较两地相同设备、适配与主管条件均具的实际大件。大小单位统一、比较同一尺度，不从规章虚构任何统一尺寸
theorem capGap (size lo hi : Nat) (other : Prop) (ord : lo ≤ hi) :
    disagreement (other ∧ size ≤ lo) (other ∧ size ≤ hi) ↔
      other ∧ lo < size ∧ size ≤ hi := by
  unfold disagreement
  grind


/- Massachusetts Register 1381 of 28 December 2018, 225 CMR pp.109–110.
   Historical text only. The 2026 comparison ends at 13.13.
   Report years are calendar labels, not submission deadlines. -/
def vre (year purchases used latest : Nat) (annualRate amount work : Prop) :=
  2010 ≤ year ∧ purchases + 1 = year ∧ used = latest ∧ annualRate ∧ amount ∧ work
def ecr (year source reported actual : Nat) :=
  2021 ≤ year ∧ source + 1 = year ∧ reported = actual

--@ 9151 9152 | 两份历史年报同时通过时，两组前一年数据必同年，却不要求与排放报告所用的最新版本号相同 | 按二〇一八年公报文本检二〇二一至二〇二五年度。自愿购买总量、全时段平均排放率、对应配额与完整计算分别核。版本标识外给，未给法定报送日
theorem years (yr recYear auction version latest reported actual : Nat)
    (rate amount work : Prop) (period : 2021 ≤ yr ∧ yr ≤ 2025) :
    (vre yr recYear version latest rate amount work ∧ ecr yr auction reported actual) ↔
      recYear = auction ∧ auction + 1 = yr ∧ version = latest ∧
      rate ∧ amount ∧ work ∧ reported = actual := by
  unfold vre ecr
  grind

--@ 9151 | 误把最新可用排放报告限成购买年度版本，恰在另有最新版本且其余自愿购买年报四项齐备时误拒。仅有总数却少计算过程不能通过 | 假定排放报告按年份唯一标识。前一年限定指证书购买，不从该短语推排放报告也同年；版本及合格计算由外部核定
theorem latestOnly (yr recYear version latest : Nat) (rate amount work : Prop) :
    let full := vre yr recYear version latest rate amount work
    ((full ∧ ¬vre yr recYear version recYear rate amount work) ↔
      2010 ≤ yr ∧ recYear + 1 = yr ∧ version = latest ∧ recYear ≠ latest ∧
      rate ∧ amount ∧ work) ∧
    ¬vre yr recYear version latest rate amount False := by
  unfold vre
  grind


--@ 9152 | 按逐年且回看上一年读，首年二〇二一年核二〇二〇年零数，不能因份数为零省去该报告。到次年才核首年实际扣留数 | 配额按份计。另据公报同版第13.06(7)项自二〇二一起扣留，假设此前本机制下无扣留。未断言已有机关采用该解读
theorem firstEcr (first second held : Nat) :
    ((ecr 2021 2020 first 0 ∧ ecr 2022 2021 second held) ↔
      first = 0 ∧ second = held) ∧
    (ecr 2021 2020 held 0 ↔ held = 0) ∧
    ¬ecr 2021 2021 held held := by
  unfold ecr
  omega

/-- Historical ceiling for the next auction. Prices are in cents.
    Withholding exactly the ceiling is never presumed. -/
def room21 (price prior : Nat) : Nat :=
  if price < 600 then 1194436 - prior else 0

--@ 9152 | 首年同一年度已有扣留后，下一次若触发则剩余可扣量须扣先前数，只有严格低于六美元且全年总量未超表限时，新增正量才能过次年报数上界筛查 | 二〇一八年版第13.06(7)及表2、4仅作二〇二一年外部条件，价格用美分。假定此前总和有效、后续无进一步扣留，只检报数与上界，不推实际数量必取上限
theorem reportCeil (price prior add reported : Nat)
    (previous : prior ≤ 1194436) (pos : 0 < add) :
    (add ≤ room21 price prior ∧ ecr 2022 2021 reported (prior + add)) ↔
      price < 600 ∧ reported = prior + add ∧ reported ≤ 1194436 := by
  unfold room21 ecr
  split <;> omega


/- 700 CMR 5.201(3) expressly points to 350 CMR 11.09. The first page
   of 313 CMR 11 identifies 350 CMR 11 as the location of a former
   version. Historical identity alone proves neither continuity of an
   individual provision nor a contrary instruction on the same parcel.
   In the next tests, continuity and inconsistency are independent. -/
def publicGate (n : Nat) (written : Prop) := n ≤ 25 ∨ written
def jointGate (n : Nat) (secretary commissioner : Prop) :=
  publicGate n secretary ∧ publicGate n commissioner
def resolveGate (n : Nat) (s c linked continuing inconsistent : Prop) :=
  publicGate n c ∧ ((linked ∧ continuing ∧ inconsistent) ∨ publicGate n s)

--@ 12639 12645 15234 | 同一集会若两组规则均适用，历史号衔接、对应规则延续及实质抵触三者成立时，按冲突优先代替累积审查只会放宽超过二十五人且具专员书面许可、缺厅长许可的一格 | 假设同时覆盖地块及全部独立前提，专员与厅长各含本条合格代理人。旧号由第11.01节定位，能否承接与有无冲突均为外部条件。不判断具体地域、宪法效力或真实存在抵触
theorem assembly (n : Nat) (s c survives conflict : Prop) :
    (resolveGate n s c True survives conflict ∧
      ¬resolveGate n s c False survives conflict) ↔
      25 < n ∧ c ∧ ¬s ∧ survives ∧ conflict := by
  unfold resolveGate publicGate
  grind

--@ 12639 12645 15234 | 当两种许可可以并行检查，误把任一书面许可当成两项齐备，只在二十六人起且批准状态不同才错放 | 仅比较两项书面许可门。授权代理可重合，若一份文书同时满足两组则二者均真。未假定主管必然相同或不同
theorem solePermit (n : Nat) (s c : Prop) :
    (publicGate n (s ∨ c) ∧ ¬jointGate n s c) ↔
      25 < n ∧ disagreement s c := by
  unfold jointGate publicGate disagreement
  grind

--@ 12639 12645 15234 | 即使确认章节沿革，把沿革直接当成无条件替代，超过二十五人仅获专员批准时，仍可能因未证延续或未有抵触而误放 | 两法规独立适用，旧编号检索命中，专题连接及地点条件外给，比较第5.201(3)项优先读法与径直忽略一般许可。未宣称发生此种误码
theorem noAuto (n : Nat) (s c survives conflict : Prop) :
    (publicGate n c ∧ ¬resolveGate n s c True survives conflict) ↔
      25 < n ∧ c ∧ ¬s ∧ (¬survives ∨ ¬conflict) := by
  unfold resolveGate publicGate
  grind


/- An alternative cross-reference into the same former chapter.
   This is a check of the omitted safeguards if the interpreter has
   independently verified that the cited standards carry over.
   The cross-reference never itself authorizes an exemption. -/
def localTrib (covered consult clear credible individual cumulative : Prop) :=
  ¬covered ∧ consult ∧ clear ∧ credible ∧ individual ∧ cumulative

--@ 12639 12642 11100 | 对不落入三流域除外的地方支流豁免，若旧号引用确实承接后版风险标准，漏查累积风险仅在已咨询且其他条件齐备、单项风险通过时才改变初筛 | 地方无部门批准这一路。以地理事实和适用均已核实为前提，旧号衔接另须核标准延续。独立可信证据、其他程序及距离要求分开，不预断机关裁量
theorem tributary (protectedBasin consult clear credible individual cumulative : Prop) :
    (localTrib protectedBasin consult clear credible individual True ∧
      ¬localTrib protectedBasin consult clear credible individual cumulative) ↔
    ¬protectedBasin ∧ consult ∧ clear ∧ credible ∧ individual ∧ ¬cumulative := by
  unfold localTrib
  grind

def setbacks (supply tributary surface : Nat) (absorption : Prop) :=
  200 < supply ∧ 100 < tributary ∧
  ((absorption ∧ 50 < surface) ∨ (¬absorption ∧ 25 < surface))

--@ 11100 12642 | 即使已经具备完整的风险反证，把吸收系统错按化粪池距离筛查会多过哪一段；若累积风险未通过，两种读法都不应通过 | 单测地方支流豁免，假设引用标准已核实。统一英尺，within按含界读，最近一般地表水另计。化粪池与土壤吸收系统分别检验，非施工建议
theorem surfaceGap (supply tributary surface : Nat)
    (covered consult credible individual cumulative : Prop) :
    let pass := fun kind =>
      localTrib covered consult (setbacks supply tributary surface kind)
        credible individual cumulative
    (pass False ∧ ¬pass True) ↔
      ¬covered ∧ consult ∧ credible ∧ individual ∧ cumulative ∧
      200 < supply ∧ 100 < tributary ∧ 25 < surface ∧ surface ≤ 50 := by
  unfold localTrib setbacks
  grind


/- G.L. c.30A §8 gives an agency a route to an advisory ruling on
   applicability. Proving administration is independently sufficient.
   "enforce" below means an enforcement basis is separately established,
   not a finding against the Department's enforcement powers. -/
def agency (state rules hearings excluded : Prop) :=
  state ∧ (rules ∨ hearings) ∧ ¬excluded
def advice (competent interested request administer enforce : Prop) :=
  competent ∧ interested ∧ request ∧ (administer ∨ enforce)

--@ 20718 20747 22313 22353 9240 9241 9242 | 市镇即使没有任何接入市营电厂配送的房产，也可作为利害人向能源部门询问本规是否适用，不能把适用门槛当咨询权限的先决条件 | 限第25章的能源部门与市镇，部门有法定制规权限且未除外。利害关系与提出适用请求分别给定。只证明机关可作咨询裁定，不推必答、获计划资格或已执法
theorem greenAsk (properties : Nat) (interested request enforce : Prop) :
    let doer := agency True True False False
    let authorized := advice doer interested request True enforce
    ((authorized ∧ ¬(authorized ∧ 1 ≤ properties)) ↔
      interested ∧ request ∧ properties = 0) ∧
    ((authorized ∧ ¬advice doer interested request False enforce) ↔
      interested ∧ request ∧ ¬enforce) := by
  unfold advice agency
  grind

--@ 20718 20747 22313 22353 9245 9246 9252 | 项目交给私人管理者承办申请及申诉管理不移去能源部门依法规管理权限提供咨询裁定的依据；同一外包本身不能给私人第八节机关资格 | 外包者非州机构或官员，即使已获授权管理该项目。申请针对第26章适用。无额外执法依据指证据路径未使用，不判断主管事实上欠缺执法权
theorem evAsk (interested request enforce manages : Prop) :
    let doer := agency True True False False
    let firm := agency False False False False
    let official := advice doer interested request True enforce
    let privateAct := advice firm interested request manages False
    ((official ∧ ¬privateAct) ↔ interested ∧ request) ∧
    ((official ∧ ¬advice doer interested request False enforce) ↔
      interested ∧ request ∧ ¬enforce) := by
  unfold advice agency
  grind

--@ 22353 9245 9246 9252 9253 | 九十日申诉须按指定联络方式联系项目管理人；只在期内向有咨询权限的部门提出适用请求，会在哪些条件下被误作及时申诉 | 持有普通退费拒绝决定的申请人，非错过初次申请期，末日为普通工作日。假设联系与提交同时，不考虑转交，咨询内容本身不作为申诉。仅审时点和接收人
theorem wrongDesk (question contact : Nat) (interested request : Prop) :
    let asks := advice True interested request True False
    ((contact ≤ 90 ∨ (asks ∧ question ≤ 90)) ∧ ¬contact ≤ 90) ↔
    interested ∧ request ∧ question ≤ 90 ∧ 90 < contact := by
  unfold advice
  grind


inductive Basin where
  | quabbin | ware | wachusett | sudbury

/-- The last sentence of 700 CMR 5.201(3) names a designee of the
    Commissioner, not automatically a designee of the Secretary.
    Each bit denotes a written approval by the specified office. -/
def isQ : Basin → Prop
  | .quabbin | .ware => True
  | .wachusett | .sudbury => False
def signed (place : Basin) (personal q w : Prop) :=
  personal ∨ (isQ place ∧ q) ∨ (¬isQ place ∧ w)

--@ 12639 12645 15234 | 对二十五人以上界线的两侧，若把任一水库主管签发都当成专员许可，仅在超过二十五人、无专员亲签且仅获另一组主管批准时错放 | 此处按第5.201(3)末句特指。Quabbin与Ware对应Quabbin主管，Wachusett与Sudbury对应Wachusett主管。限流域内而非仅毗邻，职务沿革与条文承接均给定，不代厅长签章
theorem wrongOffice (place : Basin) (n : Nat) (personal q w : Prop) :
    (publicGate n (personal ∨ q ∨ w) ∧
      ¬publicGate n (signed place personal q w)) ↔
    25 < n ∧ ¬personal ∧
      ((isQ place ∧ w ∧ ¬q) ∨ (¬isQ place ∧ q ∧ ¬w)) := by
  unfold publicGate signed
  grind

--@ 12639 12645 15234 | 单独持有同一份水库主管书面许可，地点由Ware改为Sudbury时，人数超过二十五人且两主管签发状态不同时才改变专员许可门结果 | 单测流域内的专员许可，另核厅长权限、地点覆盖与其他禁令。沿革同前，专员本人未另签
theorem moveBasin (n : Nat) (q w : Prop) :
    disagreement (publicGate n (signed .ware False q w))
      (publicGate n (signed .sudbury False q w)) ↔
      25 < n ∧ disagreement q w := by
  simp [disagreement, publicGate, signed, isQ]
  grind


end MA.Programs73.Programs
#print axioms MA.Programs73.Programs.contextGate
#print axioms MA.Programs73.Programs.contextSame
#print axioms MA.Programs73.Programs.openList
#print axioms MA.Programs73.Programs.capGap
#print axioms MA.Programs73.Programs.years
#print axioms MA.Programs73.Programs.latestOnly
#print axioms MA.Programs73.Programs.firstEcr
#print axioms MA.Programs73.Programs.reportCeil
#print axioms MA.Programs73.Programs.assembly
#print axioms MA.Programs73.Programs.solePermit
#print axioms MA.Programs73.Programs.noAuto
#print axioms MA.Programs73.Programs.tributary
#print axioms MA.Programs73.Programs.surfaceGap
#print axioms MA.Programs73.Programs.greenAsk
#print axioms MA.Programs73.Programs.evAsk
#print axioms MA.Programs73.Programs.wrongDesk
#print axioms MA.Programs73.Programs.wrongOffice
#print axioms MA.Programs73.Programs.moveBasin
