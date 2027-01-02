import Std
namespace MA.Offices71.Offices
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15/Section11~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15/Section55
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15D/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21H/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23B/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23B/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23B/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23D/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23I/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter60/Section72
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40N/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXII/Chapter70/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section49T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section48
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter109/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section249E1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter113A/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter146/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section4C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150A/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175B/Section3A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-403
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section5A-501
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter191B/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter191B/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter201A/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter203A/Section1A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter203A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleIII/Chapter209D/Section1-102
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleIII/Chapter209D/Section3-308
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleIII/Chapter209D/Section9-901
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleII/Chapter233/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleII/Chapter233/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleII/Chapter233/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section101
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section102
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter273/Section8


/- Role and reach of imported definitions. The identity of an award recipient is
   distinct from the capacity in which that recipient won. Dollar amounts are
   whole nonnegative dollars in a hypothetical funded award. -/
def vocationalDistrict (incoming outgoing contrary : Bool) : Bool :=
  (incoming || outgoing) && !contrary

def award (incoming outgoing districtCapacity : Bool) (amount : Nat) : Prop :=
  if districtCapacity then vocationalDistrict incoming outgoing false = true ∧ 100000 ≤ amount
  else 50000 ≤ amount

--@ 19170 26819 19207 | 第15章引入和第70章明列两个方向任删一处，独立职业学校两种受奖身份的金额测试均不变 | 固定无明显相反语境，已有拨款、条件满足并已按指定身份获奖。非学区分支只比中学奖。删除是反事实
theorem independentReferences (capacity : Bool) (amount : Nat) :
    (award true true capacity amount ↔ award false true capacity amount) ∧
    (award true true capacity amount ↔ award true false capacity amount) := by
  cases capacity <;> simp [award,vocationalDistrict]

--@ 19170 26819 19207 | 同一所独立职业中学按学区身份获奖却按中学下限审核，误放区间长五万美元 | 按受奖身份独立比较，审查已设立的奖额。没有赋予同一主体同时领两奖的权利
theorem districtCapacity (amount : Nat) :
    (award true true false amount ∧ ¬ award true true true amount) ↔
      50000 ≤ amount ∧ amount < 100000 := by
  simp [award,vocationalDistrict]

--@ 19170 26819 19204 | 封闭到独立职业学校，两个引入方向均被漏掉才会因定义漏筛具单项高集中度的学区 | 假定无相反语境及其他学区认定路径，主管已认定，至少满足一项即可进入裁量范围，不保证补助
theorem essentialSkills (incoming outgoing low deficient risk : Bool) :
    ((low = true ∨ deficient = true ∨ risk = true) ∧
      ¬ (vocationalDistrict incoming outgoing false = true ∧
        (low = true ∨ deficient = true ∨ risk = true))) ↔
      incoming = false ∧ outgoing = false ∧
      ¬ (low = false ∧ deficient = false ∧ risk = false) := by
  unfold vocationalDistrict
  grind

--@ 19552 19627 19562 19631 | 合并同文任用条会隐去一个专员的用人缺口，任一合格者不能替代对两个岗位各自的审查 | 固定两位依法任命的专员、两位不同且均为本州律师的候选人。按每位实际任命、满六年、执业经历、全职逐项审核，不判一人兼任效力
theorem twoCounsels (ma mb pa pb fa fb : Bool) (ya yb : Nat) :
    let mental := ma = true ∧ ya ≥ 6 ∧ pa = true ∧ fa = true
    let development := mb = true ∧ yb ≥ 6 ∧ pb = true ∧ fb = true
    (mental ∨ development) ∧ ¬ (mental ∧ development) ↔
      ((ma = true ∧ pa = true ∧ fa = true ∧ 5 < ya) ≠
       (mb = true ∧ pb = true ∧ fb = true ∧ 5 < yb)) := by
  dsimp
  grind

--@ 19552 19627 19562 19631 | 固定两个全职执业人选与分别任命，合并审查十二年资历会漏掉恰有一方不足六年的配置 | 以已满年数比较，均为麻州律师。总年数测试是假想简化
theorem barYears (mental development : Nat) :
    12 ≤ mental + development ∧ ¬ (6 ≤ mental ∧ 6 ≤ development) ↔
      12 ≤ mental + development ∧ min mental development < 6 := by omega

--@ 19887 19897 19891 | 州内采煤适用事前许可但不排除地方区划，持证即放行会在地方区划不容许时漏审 | 假设开采地点在州内、区划独立有效，排除勘探和其他许可。本题只比较这两道门
theorem miningZone (inState licensed zoned : Bool) :
    ((inState = true → licensed = true) ∧
      ¬ (inState = true → licensed = true ∧ zoned = true)) ↔
    (inState,licensed,zoned) = (true,true,false) := by grind

--@ 19887 19897 19898 | 州内八年证不能因仍在证载期而跳过两年未开工听证后终止的审查 | 已发初证、无采矿、两周年已过并已完成规定听证，按完整年限且不取届满当天，排除续证
theorem unusedLicense (term elapsed : Nat) (length : term ≤ 8) :
    (2 < elapsed ∧ elapsed < term) ↔
    (term ≥ 4 ∧ elapsed ≥ 3 ∧ elapsed < term ∧ elapsed ≤ 7) := by omega

--@ 23155 | 法律问题的法院报告与受不利益一方寻求复核两路不互为前提，仅检验当事人地位会漏掉法院一路 | 固定土地法院相关程序要求已满足。只检验摘文所列主体资格，不断言现行上诉法院、适用程序或权利必得支持
theorem courtReport (law byCourt party aggrieved : Bool) :
    (law = true ∧ (byCourt = true ∨ (party = true ∧ aggrieved = true)) ∧
      ¬ (law = true ∧ party = true ∧ aggrieved = true)) ↔
    law = true ∧ byCourt = true ∧ (party = false ∨ aggrieved = false) := by grind

--@ 30756 | 适格起诉和指定测试下用大于等于代替严格超过，恰在表值触发错误推定 | 只比法定推定的充分条件，限第248或249E节，单位同尺度。百分比表在固定摘文缺失，表值是外部参数，不断案
theorem residueEquality (under248 under249E testOK : Bool) (ash limit : Nat) :
    ((under248 = true ∨ under249E = true) ∧ testOK = true ∧ limit ≤ ash ∧
       ¬ ((under248 = true ∨ under249E = true) ∧ testOK = true ∧ limit < ash)) ↔
    (under248 = true ∨ under249E = true) ∧ testOK = true ∧ limit = ash := by grind


/- The purpose of a chapter is an input where the operative provision expressly
   calls for it. A purpose is never on its own a private right to payment. -/
--@ 19299 19319 19325 19328 | 互惠目标和宽释不能把谈判可行当作外州院校已经取得互惠认定。只用可行性替换该认定的差异还取决于本州利益判断 | 固定外州同类非营利院校、机构认为有无州际互惠；节5A(e)为相似大学储蓄项目的调查和谈判，不假定必须签约
theorem reciprocal (benefit agreement feasible : Bool) :
    ((benefit = true ∧ agreement = true) ≠
     (benefit = true ∧ feasible = true)) ↔
    benefit = true ∧ agreement ≠ feasible := by grind

--@ 19299 19325 19328 | 查明可谈判并已启动谈判仍可能未符合外州院校定义。另有相互承诺时才进一步比较参与资格 | 仅比较第3节互惠条件和第5A节谈判阶段，固定本州利益已认定，未假定谈判是同意的唯一途径
theorem negotiateFirst (investigated feasible negotiated agreed joins : Bool) :
    (investigated = true ∧ (feasible = true → negotiated = true) ∧
      ¬ (agreed = true ∧ joins = true) ∧ negotiated = true ∧ joins = true) ↔
    investigated = true ∧ negotiated = true ∧ joins = true ∧ agreed = false := by grind

def hardship (day localLimit extension : Nat) (granted special hardship harm conflict : Bool) : Prop :=
  day > (if granted then extension else min localLimit 60) ∨
    (special = true ∧ hardship = true ∧ harm = false ∧ conflict = false)

--@ 24809 24800 24801 | 历史建筑困难证。仅漏查对历史保护和相容设计目的的重大背离，改变结果须仍在期限内且其余实体条件均过 | 在困难申请路径，损害公共福利和背离目的分别认定。无书面延长，按提交后整日计，未另缩短即传入60；程序逾期分支仍在
theorem purposesBind (day cap : Nat) (special trouble publicHarm derogation : Bool) :
    (hardship day cap 0 false special trouble publicHarm false ∧
      ¬ hardship day cap 0 false special trouble publicHarm derogation) ↔
    day ≤ cap ∧ day ≤ 60 ∧ special = true ∧ trouble = true ∧
    publicHarm = false ∧ derogation = true := by
  unfold hardship
  simp
  grind

--@ 24809 24800 24801 | 若确有重大背离而难以依实体认定发证，忽略申请人的书面延期仅在原期限届满后至延长期满时误判 | 假设有效延至不早于原期限，尚无实体决定。逾期产生发证义务，不主张申请人自动持证
theorem writtenExtension (day cap further : Nat) (later : min cap 60 ≤ further)
    (special trouble publicHarm : Bool) :
    (hardship day cap 0 false special trouble publicHarm true ≠
     hardship day cap further true special trouble publicHarm true) ↔
    min cap 60 < day ∧ day ≤ further := by
  unfold hardship
  simp
  grind

--@ 24809 24815 | 第8(c)由地方规则限制可视范围与委员会自行决定两条路径，委员会的听证和目的限制不能移到已有明文的前一路 | 固定范围外特征，处在其他公众可见位置，适用明文已生效，或无明文且委员会已拟作决定。只核所列程序门
theorem streetExclusion (ordinance hearing derogation : Bool) :
    ((ordinance = true ∨ (ordinance = false ∧ hearing = true ∧ derogation = false)) ∧
      ¬ (hearing = true ∧ derogation = false)) ↔
    ordinance = true ∧ (hearing = false ∨ derogation = true) := by grind

--@ 26810 26811 26820 | 每学生最低经费目标下，学区基础预算计算和受拨款限制的补助正额分开，学费扣项可使净额为零 | 固定独立职业学校。预算按前财年入学计算，aid为该章算出的毛额，扣款不超过毛额。先假设拨款充足且本题不混同其他收入
theorem schoolFunding (aid charter choice : Nat)
    (total : charter + choice ≤ aid) (positive : 0 < aid) :
    (aid - charter - choice = 0 ∧ aid > 0) ↔
    aid = charter + choice := by omega

--@ 26810 26811 | 将保障经费的立法意图读成不问拨款就给付，恰在无拨款且学费扣项未耗尽毛额时多算正支付 | 只检验以足额拨款或完全未拨为二值输入的本章补助，未断言不足拨款分配或其他预算责任
theorem appropriation (funded : Bool) (gross charter choice : Nat) :
    (if funded then gross - charter - choice else 0) < gross - charter - choice ↔
    funded = false ∧ charter + choice < gross := by cases funded <;> simp <;> omega

--@ 28534 28536 | 本州苹果开发新市场符合政策目标，营销协议获准仍只约束签署人；把生产者全体作为相对人会误增未签署的一方 | 只比较已经正当通知、提供听证机会且获批的协议，排除其他命令独立约束
theorem appleMarket (notice opportunity approved producer signed : Bool) :
    (notice = true ∧ opportunity = true ∧ approved = true ∧ producer = true ∧
      ¬ (notice = true ∧ opportunity = true ∧ approved = true ∧ signed = true)) ↔
    notice = true ∧ opportunity = true ∧ approved = true ∧ producer = true ∧ signed = false := by
  grind

--@ 31061 31054 | 乳业关系公共健康不能单独授权卫生规章。与一般行业规章程序均已具备时，卫生属性仍使两种读法分开 | 假设拟订规则针对州内出售或要约出售的奶，已依法调查听证且一般条件满足。只讨论本章第2节的权限
theorem healthPower (sale offer healthRule : Bool) :
    (sale = true ∨ offer = true) ∧
      ¬ ((sale = true ∨ offer = true) ∧ healthRule = false) ↔
    healthRule = true ∧ (sale = true ∨ offer = true) := by grind

--@ 31061 31041 31065 | 从州内售奶直接推出第4节本人须持证会多报餐饮店例外和已获豁免的商店。可获豁免与已获豁免有别 | 餐饮路径限定全为店内消费、不向生产者进货。商店限定全向持证商进货且仅在店售，不利影响已排除，order专指免除本条持证要求的命令
theorem dealerExemptions (restaurant buysProducer order : Bool)
    (consistent : order = true → restaurant = false) :
    ¬ ((restaurant = false ∨ buysProducer = true) ∧ order = false) ↔
    (restaurant = true ∧ buysProducer = false) ∨ (restaurant = false ∧ order = true) := by grind

--@ 32063 32064 | 章首的生殖性克隆禁止政策与第10节规章不得以目的或效果阻却受保护活动并行，程序先行仍不能弥补任一实质问题 | 只作抽象法规审查，不处理研究实施。相容性仅取不冲突该政策，拟议规则另已具备其他条件，公告日模型仅取第10(b)外限
theorem proceduralOnly (advance : Nat) (compatible intent effect : Bool) :
    (90 ≤ advance ∧ ¬ (90 ≤ advance ∧ compatible = true ∧
      ¬ (intent = true ∨ effect = true))) ↔
    90 ≤ advance ∧ (compatible = false ∨ intent = true ∨ effect = true) := by grind


/- In a nonprofit workplace a statement of policy and the statutory definition
   of a prohibited strike can have different extensions. Section 9 identifies
   the two express qualifications; no federal-coverage conclusion follows. -/
def strikeBar (wrongful facility home : Bool) : Prop :=
  wrongful = true ∨ facility = true ∨ home = true

--@ 35360 35364 35368 35370 35379 | 把非营利机构的防罢工政策当成第4C节无条件禁令，会额外限制两类特定机构外且未触发第4A节的罢工 | 固定适用州法且非修会成员的非专业雇员正于相应机构参加罢工。wrongful 是第4A节各项中任一已成立；不判联邦优先、其他禁令或具体争议
theorem policyOverreach (nonprofit wrongful facility home : Bool) :
    ((nonprofit = true ∨ strikeBar wrongful facility home) ∧
      ¬ strikeBar wrongful facility home) ↔
    nonprofit = true ∧ wrongful = false ∧ facility = false ∧ home = false := by
  unfold strikeBar
  grind

--@ 35360 35364 35368 35370 35379 | 已属于法定医疗机构时，额外套用防罢工政策并不改变本章资格测试，不问营利性 | 本次限定罢工行为满足第4C节其余前提。第2节医疗机构包含所列营利与非营利机构，固定医院，未判断全体非营利机构
theorem hospitalInvariant (nonprofit wrongful home : Bool) :
    (nonprofit = true ∨ strikeBar wrongful true home) ↔ strikeBar wrongful true home := by
  simp [strikeBar]

--@ 35360 35374 | 工会处分违反既定公共政策即使其他三项均不成立仍可触发命令；申诉十五日与实体判断分开 | 假设为非营利机构集体协商代表选择受第1节政策保护，冲突由委员会经听证认定，不自行推定。仅限符合条件并已收到第6A节通知的申诉人，无拒绝入会
theorem unionDiscipline (day : Nat) (bylaws unfair disproportionate policy : Bool) :
    (day ≤ 15 ∧ (bylaws = true ∨ unfair = true ∨ disproportionate = true ∨ policy = true) ∧
       ¬ (day ≤ 15 ∧ (bylaws = true ∨ unfair = true ∨ disproportionate = true))) ↔
    day ≤ 15 ∧ (bylaws,unfair,disproportionate,policy) = (false,false,false,true) := by grind

/- Insurance. The general definition has an express textual override. The
   four scope inputs below denote legal findings, not guesses from a name. -/
def rateDesignation (principal positive other reinsurance joint aircraft motor plan : Bool) : Prop :=
  principal = true ∧ (positive = true ∨ plan = true) ∧ other = true ∧
  (reinsurance = false ∨ joint = true) ∧ aircraft = false ∧
  (motor = false ∨ plan = true)

--@ 38927 38928 | 对受第113B节规制的车险责任保障一概排除，将漏掉第113H计划中另一费率法也适用且应向保险专员申报选择的保险人 | 本题固定作为保险业务本人而非代理，无法定别义，无再保和航空。other含两法对本主体和保障均适用。plan只指获批计划内的相应车险费率
theorem approvedPlan (positive other plan : Bool) :
    rateDesignation true positive other false false false true plan ↔
      (other,plan) = (true,true) := by unfold rateDesignation; grind

--@ 38927 38928 | 仅按另一费率法重叠即要求申报，漏查主体、航空排除与共同再保险边界时会多报 | 初步正面范围已入，排除车险；principal涵盖法列各种组织或自然人以本人身份经营，无相反语境，joint限第13节纳入程度。非本人时other只指产品同受规制假设
theorem rateExclusions (principal other reins joint aircraft : Bool) :
    (other = true ∧ ¬ rateDesignation principal true other reins joint aircraft false false) ↔
    other = true ∧ (principal = false ∨ aircraft = true ∨ (reins = true ∧ joint = false)) := by
  unfold rateDesignation
  grind

--@ 38937 38938 38940 | 仅凭保护本州居民的政策会漏掉获许在州经营的公司投保人。第3A节豁免及诉讼关联性单独控制 | 固定未经准入外州保险人在本州向适格公司交付合同，判定第2(a)节法定代理而非最终管辖。只比较该项，无其他业务路径，豁免输入由外部核定
theorem processForCompany (resident authorized connected exempt : Bool) :
    ((resident = true ∨ authorized = true) ∧ connected = true ∧ exempt = false ∧
      ¬ (resident = true ∧ connected = true ∧ exempt = false)) ↔
    (resident,authorized,connected,exempt) = (false,true,true,false) := by grind

--@ 38937 38938 | 替代送达目的不能省略原告挂号通知与及时备案任一门槛，备案延期不当然延长十日寄送期 | 第2(b)途径，固定无豁免、两份副本和费用合格、证据和宣誓书齐全、法院准延备案至later。数字从送交专员后起算
theorem serviceExtensions (mail file due later : Nat) (extensionOK : due ≤ later) :
    ((mail ≤ 10 ∧ file ≤ later) ≠ (mail ≤ 10 ∧ file ≤ due)) ↔
    mail ≤ 10 ∧ due < file ∧ file ≤ later := by grind

--@ 44166 44167 | 无合法授权的仿制品案，合理误信与法列主观目的仅具其一时，假设择一即可会误报 | 第101节仿制品定义与102(b)。固定不可用仿制品、行为成立、无其他罪名或定义替代，不判断刑罚或证明标准
theorem hoaxIntent (reasonable anxiety unrest fear discomfort : Bool) :
    let purpose := anxiety = true ∨ unrest = true ∨ fear = true ∨ discomfort = true
    ((reasonable = true ∨ purpose) ∧ ¬ (reasonable = true ∧ purpose)) ↔
    (reasonable = true ∧ anxiety = false ∧ unrest = false ∧ fear = false ∧ discomfort = false) ∨
    (reasonable = false ∧ purpose) := by
  dsimp
  grind

--@ 34718 34719 34720 | 设备配有安全阀不能代替第43节四项规则制定，也不能消除收到索取要求后第44节印给规则的义务 | 只比使用者、委员会与部门三个不同主体。本题假设已制定的规则可印给，未断言制定不全即规则失效或设备获准
theorem differentActors (equipped size design location piping requested sent : Bool) :
    (equipped = true ∧ ¬ (equipped = true ∧ size = true ∧ design = true ∧ location = true ∧
      piping = true ∧ (requested = true → sent = true))) ↔
    equipped = true ∧ (size = false ∨ design = false ∨ location = false ∨ piping = false ∨
      (requested = true ∧ sent = false)) := by grind

--@ 28744 28745 | 主张一般入州文书可替代特定育肥猪首次目的地转售许可，会漏掉分项身份识别或许可缺项 | 固定一般检查及合格判定和第14E节入州前提均满足，首处在持证商处，转售目的满足条文。只比行政文书，不涉及检验方法
theorem permitIndependent (inspection origin dealer identification permit : Bool) :
    (inspection = true ∧ origin = true ∧ dealer = true ∧
      ¬ (inspection = true ∧ origin = true ∧ dealer = true ∧ identification = true ∧ permit = true)) ↔
    (inspection,origin,dealer) = (true,true,true) ∧ (identification = false ∨ permit = false) := by grind

--@ 28744 28811 | 将第8节专门设施的设立裁量当作第14D节强制隔离的先决条件，会在未设设施的适格个案中漏判 | 仅比较授权和行政职责，触发事实外给。第8节有专门目的，不断言具体设施用途或任何技术处置
theorem separateAuthority (affected exposed established : Bool) :
    ((affected = true ∨ exposed = true) ∧
      ¬ (established = true ∧ (affected = true ∨ exposed = true))) ↔
    established = false ∧ (affected = true ∨ exposed = true) := by grind

--@ 29193 29194 29195 | 章首规定监管权限按本章决定。个体使用许可不可转让，亦不能替代由部门制定的独立储存处置限制 | 固定州内事项和已有生效限制、许可仍有效。只核本人持证与独立限制，未判地方规范效力或技术合规细则
theorem regulatorySubjects (useAction storage byHolder complies : Bool) :
    ((useAction = true → byHolder = true) ∧
      ¬ ((useAction = true → byHolder = true) ∧ (storage = true → complies = true))) ↔
    (useAction = false ∨ byHolder = true) ∧ storage = true ∧ complies = false := by grind


/- General purpose, delegated authority and case-specific findings are different
   tests. Variables called broad below are explicit interpretive hypotheses. -/

--@ 20007 20009 | 州法有资助关闭和扩容的政策，不能从该政策推出任何关闭项目均能走九成无息及拨款组合。只资助关闭而不具后续区域处置联系会被漏筛 | 第3(b)(1)节。固定公共主体，项目确系关闭，其他条件满足。比较能否进入本款裁量范围，不排除有息借款或其他专项资金
theorem regionalLink (cost award : Nat) (regional : Bool) :
    (0 < award ∧ 10 * award ≤ 9 * cost ∧
      ¬ (regional = true ∧ 10 * award ≤ 9 * cost)) ↔
    regional = false ∧ 0 < award ∧ 10 * award ≤ 9 * cost := by grind

--@ 20009 | 九成上限和八二拆分共同给出无偿部分最高为关闭成本的18%，满足该界即存在相应整数无息部分 | 同一受助人仅第3(b)(1)项，整数最小货币单位，不作取整假设。给定拨款部分验证组合金额，不保证拨付
theorem grantProjection (cost gift : Nat) :
    (∃ loan : Nat, 5 * gift = loan + gift ∧ 10 * (loan + gift) ≤ 9 * cost) ↔
    50 * gift ≤ 9 * cost := by
  constructor
  · rintro ⟨loan,h,h'⟩
    omega
  · intro h
    exact ⟨4 * gift, by omega⟩

--@ 20392 20391 20393 | 第26节针对住房短缺及整治衰败区的政策，不能把第27节的区域和项目类别改为同时必备。给定低收入入住数量约束后误排恰为二者仅有一个 | 固定拟贷款，按主管认定的开发区与低中收入项目。初住低收入家庭单元按至少25%检验，金额最小、拨款、替代资金等其他条件均已满足
theorem rentalRoutes (area eligible : Bool) (low units : Nat) :
    ((area = true ∨ eligible = true) ∧ units ≤ 4 * low ∧
      ¬ (area = true ∧ eligible = true ∧ units ≤ 4 * low)) ↔
    units ≤ 4 * low ∧ area ≠ eligible := by grind

--@ 20392 20393 | 第26节普遍性私人供给不足认定不能替代第27节每个开发项目的两项决定，记录完整性只存其一即不足 | 仅检验州租金补助必要性和其他来源不合适或不可用的决定是否作出，不把是否问题预判为肯定。其余合同前提固定
theorem projectInquiry (decidedNeed decidedAlternatives : Bool) :
    ((decidedNeed = true ∨ decidedAlternatives = true) ∧
      ¬ (decidedNeed = true ∧ decidedAlternatives = true)) ↔
    decidedNeed ≠ decidedAlternatives := by grind

--@ 20416 20432 20433 | 第23D章支持职业培训合作的宽释若扩至仅有就业信息而缺技术或资金保障的项目，会漏掉第4(l)的具体保障目标 | 固定教育机构与产业的拟议合作，比较明确列出的三项资源目标；只验本项授予计划的目的，不据此否定其他法源资助
theorem trainingGrant (information technical funding : Bool) :
    (information = true ∧ ¬ (information = true ∧ technical = true ∧ funding = true)) ↔
    information = true ∧ (technical = false ∨ funding = false) := by grind

--@ 24856 24864 24857 24861 | 社区发展可负担住房目标中的出租与自住出售，若用宽的购房门槛一律审核，会误放超过八成至一倍中位数的租户 | 固定家庭规模调整年收入和当地法定中位数，检验第5(2)(iii)住房分支，只有一个争议单元，其他条件已核，无独立居民受益路径。购买者已入住
theorem affordableTest (sale : Bool) (income median : Nat) :
    (income ≤ median ∧
      ¬ (if sale then income ≤ median else 5 * income ≤ 4 * median)) ↔
      sale = false ∧ 4 * median < 5 * income ∧ income ≤ median := by
  cases sale <;> simp <;> omega

--@ 24856 24857 24861 | 固定主要就业分支的其他条件，按较低最低工资计算一点五倍会误放中间段，住房替代分支满足时差异消失 | 第5(2)(i)的项目用途局部判断，假设只争议一工作机会，非季节性非兼职且福利足够，时薪同单位
theorem wageFloor (housing : Bool) (wage state federal : Nat) :
    ((housing = true ∨ 3 * min state federal ≤ 2 * wage) ∧
      ¬ (housing = true ∨ 3 * max state federal ≤ 2 * wage)) ↔
    housing = false ∧ 3 * min state federal ≤ 2 * wage ∧
      2 * wage < 3 * max state federal := by
  cases housing <;> simp <;> omega

--@ 24856 24860 24861 | 一般住房和区域振兴目的下的会议和材料不必有特定受助者，若把第5节特定组织的会议纪要要求遍施则会额外拦截一般援助 | 第4(g)与第5节只比较明确的特定组织认定，大会不以个别组织为受助者，固定经费、规则和其余合法性
theorem generalConference (particular findings generalPurpose : Bool) :
    (generalPurpose = true ∧ (particular = true → findings = true) ∧ findings = false) ↔
    generalPurpose = true ∧ particular = false ∧ findings = false := by grind

--@ 24866 24871 24867 24869 | 以产业扩张目标替代卓越中心的教育目的会使缺教育认定的项目进入，但只在设施重复性审查也通过时有差异 | 固定第12(e)列名中心，经济扩张属附加目的且须与教育活动相容。检验教育重大促进和重复项目例外，有重复风险时需为增强或补充，其余计划、记录、资金均已满足
theorem centerPurpose (education industry duplicate supplements : Bool) :
    ((education = true ∨ industry = true) ∧ (duplicate = false ∨ supplements = true) ∧
      ¬ (education = true ∧ (duplicate = false ∨ supplements = true))) ↔
      education = false ∧ industry = true ∧ (duplicate = false ∨ supplements = true) := by grind

--@ 24866 24871 24869 | 对经济发展附加路径先落实与教育相容，再要求第12节教育目的，即使经济目标扩大也不改变教育款审核 | compatible是与教育相容而非重大促进，两者严格区分。只证明已独立执行教育关时的合取结果，不推广其他投资
theorem educationFloor (education industry compatible otherGates : Bool) :
    ((education = true ∨ (industry = true ∧ compatible = true)) ∧
      education = true ∧ otherGates = true) ↔
    (education = true ∧ otherGates = true) := by grind

--@ 24926 24942 24947 24952 | 水务费公平分担目标涵盖免税和公共使用人。州与市镇原有的一般收费豁免在新表生效时失效，但宽释不把服务收费扩大为对其物业的特别摊派 | 固定采纳本章、本地政府拥有使用物业、原有收费豁免，新费表合法选择生效月份在第6至12月。只验新表的这两种结果
theorem publicProperty (month effective : Nat) (service assessed : Bool) :
    ((effective ≤ month → service = true) ∧
      ¬ ((effective ≤ month → service = true) ∧ assessed = false)) ↔
    assessed = true ∧ (month < effective ∨ service = true) := by grind

--@ 24926 24947 24952 | 不区分地方水委会选定的提前生效时间，一律按十二个月生效会漏掉恰第六月至第十一月可能起征的公共使用人 | 固定已有豁免的州使用人，按完整月计算，只看存在一种合法选定时间改变结论，区分采纳即成立与费表开始收费
theorem earlySchedule (month : Nat) :
    (∃ chosen : Nat, 6 ≤ chosen ∧ chosen ≤ 12 ∧ chosen ≤ month ∧ ¬ (12 ≤ month)) ↔
    6 ≤ month ∧ month ≤ 11 := by
  constructor
  · rintro ⟨chosen,h⟩
    omega
  · intro h
    exact ⟨6, by omega⟩

--@ 33320 33322 | 即使计划已过通常管制，住房机构另设的更严标准仍可能阻却。以消除衰败和防复发为由获准变更后差距缩小 | 假设单一数值上限，放宽仅到通常管制，机构确已依法准许才适用。宽严数值是假设，不是实际标准
theorem renewalStandards (usual stricter plan : Nat) (permitted : Bool) :
    (plan ≤ usual ∧ ¬ (plan ≤ usual ∧ (plan ≤ stricter ∨ permitted = true))) ↔
    permitted = false ∧ stricter < plan ∧ plan ≤ usual := by grind

--@ 33428 33427 33420 | 消除衰败区是公共目的且第121C章从宽解释，不能由一般市债限额排除推论免遵本节20年和合并5%上限 | 固定本章市镇协助项目、其他条款已满足。余额含本节其他债及121B第20节第1、2、4项，等值估价整数
theorem combinedDebt (term valuation prior project : Nat) :
    (term ≤ 20 ∧ 20 * project ≤ valuation ∧
      ¬ (term ≤ 20 ∧ 20 * (prior + project) ≤ valuation)) ↔
    term ≤ 20 ∧ 20 * project ≤ valuation ∧ valuation < 20 * prior + 20 * project := by omega

--@ 33420 | 一笔年限合格的借款存在正额空间的充要条件是合并余额还至少容纳一个单位 | 同一时点、相同货币最小单位，不计其他融资途径
theorem debtRoom (prior valuation : Nat) :
    (∃ amount : Nat, 0 < amount ∧ 20 * (prior + amount) ≤ valuation) ↔
    20 * prior + 20 ≤ valuation := by
  constructor
  · rintro ⟨amount,h⟩
    omega
  · intro h
    exact ⟨1, by omega⟩


/- In the preschool programs a general equal-opportunity purpose coexists
   with different recipients, thresholds and denominators. -/
def priority (income median : Nat) (documented : Bool) : Prop :=
  2 * income ≤ median ∨ (documented = true ∧ 20 * income ≤ 17 * median)

--@ 19335 19342 | 公平发展目标下同收入且有需要的两家庭，一有子女残障记录一无，第13A(d)(iii)优先范围不同恰在州收入中位数五成以上至八成五 | 固定均在一般需要路径，排除其他优先和其他资助路径，按同一法定收入量纲。比较赋予优先的规章要求，不判实际先后或拨款
theorem equalIncome (income median : Nat) :
    (priority income median true ∧ ¬ priority income median false) ↔
    median < 2 * income ∧ 20 * income ≤ 17 * median := by
  unfold priority
  simp
  omega

def monthlyBooks (funded registered : Bool) : Nat :=
  if funded && registered then 1 else 0

--@ 19335 19342 19353 | 同一适龄儿童的照护优先条件并不进入按月寄书分支。在两家庭收入相同、两童均登记时，错误加入照护优先门槛就会少寄一本 | 假设有拨款，2025年6月24日后两名三岁儿童。仅比较两题投影，免费寄书按已登记人数，绝不宣称实际把两项目互相挂钩
theorem independentBooks (income median : Nat) (lo : median < 2 * income)
    (hi : 20 * income ≤ 17 * median) :
    (if 2 * income ≤ median then 2 else if 20 * income ≤ 17 * median then 1 else 0) + 1 =
       monthlyBooks true true + monthlyBooks true true ∧
    priority income median true ∧ ¬ priority income median false := by
  refine ⟨?_, (equalIncome income median).mpr ⟨lo,hi⟩⟩
  simp [monthlyBooks, Nat.not_le_of_lt lo, hi]

--@ 19335 19353 | 若由章首所有儿童获得机会的政策直接推断无需登记，按月免费图书会在已拨款但未登记时多计 | 固定三岁儿童。比较仅移除登记条件的假设，拨款门槛始终保留。不从未登记反推不受其他教育计划保护
theorem opportunityAndRegistration (funded registered : Bool) :
    monthlyBooks funded true > monthlyBooks funded registered ↔
      funded = true ∧ registered = false := by
  cases funded <;> cases registered <;> decide

--@ 19335 19351 | 平等机会目标不限定两类机构各拿一半。在第20(c½)有效期间，若两组各得一半，50.5%专项底线仍有缺口 | 按2027财年，固定两组不重叠，只有一组符合25%生源或先启等法定分类，资金合计为正，单位一致
theorem annualSplit (perGroup : Nat) (nonzero : 0 < perGroup) :
    2 * perGroup = perGroup + perGroup ∧
    ¬ (101 * (perGroup + perGroup) ≤ 200 * perGroup) := by omega

--@ 19351 | 当年仅有两个符合单项25%条件的项目和其他项目，若假想审核器逐项边际核支出，所有单项都可能通过而合计仍不足 | 固定年度总额200单位，机构均符合一般资助条件，两项均全算入专项，余款归非专项；只核这项比例，不称现有审核器犯错
theorem marginalAllocations (one two : Nat) :
    ((∃ other : Nat, one + other ≤ 200 ∧ 200 * (one + other) ≥ 101 * 200) ∧
      (∃ other : Nat, other + two ≤ 200 ∧ 200 * (other + two) ≥ 101 * 200) ∧
      ¬ (200 * (one + two) ≥ 101 * 200)) ↔ one + two ≤ 100 := by
  constructor
  · intro h
    omega
  · intro h
    exact ⟨⟨200-one,by omega⟩,⟨200-two,by omega⟩,by omega⟩

--@ 19351 | 法定两种四分之一生源与两类先启独立入口。错误要求双重生源在仅有一项达到时漏计，先启入口可消此差异 | 固定正数入学人数。同一分母，两类人数可重合。仅计机构资格的这个分支，不从教育政策推出一般支付义务
theorem providerRoutes (enrolled assisted risk : Nat) (head early : Bool) :
    ((4 * assisted ≥ enrolled ∨ 4 * risk ≥ enrolled ∨ head = true ∨ early = true) ∧
      ¬ ((4 * assisted ≥ enrolled ∧ 4 * risk ≥ enrolled) ∨ head = true ∨ early = true)) ↔
    head = false ∧ early = false ∧
      min (4 * assisted) (4 * risk) < enrolled ∧ enrolled ≤ max (4 * assisted) (4 * risk) := by
  cases head <;> cases early <;> simp <;> omega

--@ 20520 20532 | 资金筹集的一般签约目标不能推及指定核心管理职能无差别外包。仅检非公主体会在指定职能与普通筹资安排重叠时漏审 | 固定假设只用一个承约人同时承接两类职能、无另行公共机关合同。是否核心由法定秘书确定，不把举例项目一律视为核心
theorem separateContracts (receives core publicAuthority : Bool) :
    (receives = true ∧ ¬ (receives = true ∧ (core = true → publicAuthority = true))) ↔
    (receives,core,publicAuthority) = (true,true,false) := by grind

--@ 24854 24844 24850 | MTDC职能从宽时，董事会将符合科技就业目标的边缘项目纳入合理目的判断，只有联邦资格已过才改变本体经营路径 | 条件比较。wide是宽释后新增且董事会作出肯定判断，未强制董事会采纳。排除由子公司经营的另一路
theorem directInvestment (qualifies ordinary wide : Bool) :
    ((qualifies = true ∧ (ordinary = true ∨ wide = true)) ∧
      ¬ (qualifies = true ∧ ordinary = true)) ↔
    qualifies = true ∧ ordinary = false ∧ wide = true := by grind

/- A rule identifying a set of legal systems to compare is not an automatic
   recognition rule. Membership and operative outcome are independent tests. -/
--@ 32758 32751 | 第113A章统一性原则兼及相似法州，若把比较范围收窄为仅采纳统一法的州，会排除相似但未采纳的州；章内责任保护另有适用法和善意尝试两路 | 固定无本章直接合规，比较相似法且当事人受第18(a)保护的条件组合。相似与适用独立，参照原则本身不授豁免
theorem giftComparator (enacted similar applicable complied goodFaith : Bool) :
    ((enacted = true ∨ similar = true) ∧ enacted = false ∧
      ((applicable = true ∧ complied = true) ∨ goodFaith = true)) ↔
    (similar = true ∧ enacted = false ∧ (goodFaith = true ∨
      (complied = true ∧ applicable = true))) := by grind

--@ 40687 40686 | 将第5A条贯彻统一性误作自动承认全部他州权限，会漏掉本州禁止或非居民条件不满足的权限 | 固定另一州已采纳同法且监护令已登记，针对令内列明的具体权力。不判断如何酌定司法救济
theorem guardianLimits (enacted granted prohibited resident meets : Bool) :
    (enacted = true ∧ granted = true ∧
      ¬ (granted = true ∧ prohibited = false ∧ (resident = true ∨ meets = true))) ↔
    enacted = true ∧ granted = true ∧ (prohibited = true ∨
      (resident = false ∧ meets = false)) := by grind

--@ 41510 41436 41458 | 把统一性条款的采纳州范围当成扶养令的跨境范围，会漏掉获司法部长互惠认定或程序实质相似的外域 | 固定美国法外且有权签发扶养令的主体，排除联邦指定和公约路径。只判第1–102节的外国资格，不直接决定执行
theorem supportTerritory (reciprocal similar : Bool) (state : Bool)
    (foreign : state = false) :
    ((reciprocal = true ∨ similar = true) ∧ ¬ (state = true ∧
      (reciprocal = true ∨ similar = true))) ↔
    ¬ (reciprocal = false ∧ similar = false) := by grind

--@ 40849 40845 | 未成年人转让的实体承认包括实质相似法。只收统一性目的所说采纳州会漏掉转让时有法定联系的相似法转让 | 固定按指定外州实质相似法作出且有效，既非统一转让法也非统一赠与法，州联系按转让时点，未判断效力争议
theorem custodialNexus (adopted transferor child custodian property : Bool) :
    ((transferor = true ∨ child = true ∨ custodian = true ∨ property = true) ∧
      ¬ (adopted = true ∧ (transferor = true ∨ child = true ∨ custodian = true ∨ property = true))) ↔
    adopted = false ∧ ¬ (transferor = false ∧ child = false ∧ custodian = false ∧ property = false) := by grind

--@ 42701 42699 42700 | 类似法州的统一解释指令不保证证人传唤互惠。未获互惠时，过境保护仍可能成立而本州第13B节证书门未开 | 分两种程序。固定具实质性外州证人与往返过境的证人，其他条件齐，第12、13节等保留路径另计，earlier为入境前事项
theorem witnessTransit (similar reciprocal earlier going returning : Bool) :
    (similar = true ∧ reciprocal = false ∧ earlier = true ∧
      (going = true ∨ returning = true)) ↔
    similar = true ∧ ¬ (reciprocal = true ∨ earlier = false ∨
      (going = false ∧ returning = false)) := by grind

--@ 28070 28065 28053 | 航空财务责任统一解释指令只及B到R。即使另一州有类似法律，O节排除也会切断C节的听证路径 | 固定麻州机关行为，已可能受影响。只测试州政府租用并专控的排除，排除政府自有营运及其他法定排除，不否定外部听证权
theorem aviationScope (likeLaw leased control request : Bool) :
    (likeLaw = true ∧ request = true ∧
      ¬ (request = true ∧ ¬ (leased = true ∧ control = true))) ↔
    (likeLaw,request,leased,control) = (true,true,true,true) := by grind

--@ 44823 44843 44822 44826 | 第8节的单一丧失监护抗辩同时涉及第1和15节。若把第10节统一解释范围误当适用范围，会漏掉15节案件中该抗辩的处理 | 只论未成年子女案，丧失监护因自愿或裁判。区分§8在统一解释范围内与被其指向的诉讼依据是否也在范围内。未判断罪责
theorem custodyReference (provision : Nat) (consent judicial : Bool) :
    ((provision = 1 ∨ provision = 15) ∧ (consent = true ∨ judicial = true) ∧
      ¬ (1 ≤ provision ∧ provision ≤ 8)) ↔
    provision = 15 ∧ (consent = true ∨ judicial = true) := by grind


/- A broad reading can widen the underlying class of projects. It need not
   displace independently stated conditions. The additional cases are
   hypotheses; the statutes do not supply judicial holdings on them. -/
--@ 19319 19299 19325 | 若按互惠目的从宽认定外州同类院校，只有原先未列、且满足州民受益与互惠两项时才增加适格者 | 本题比较对同类的两种理解，extra指宽释新吸收的同类候选；不豁免法定学位等条件，不判具体校
theorem likeInstitutions (ordinary extra benefit reciprocal : Bool) :
    ((ordinary = true ∨ extra = true) ∧ benefit = true ∧ reciprocal = true ∧
      ¬ (ordinary = true ∧ benefit = true ∧ reciprocal = true)) ↔
    ordinary = false ∧ extra = true ∧ benefit = true ∧ reciprocal = true := by grind

--@ 20432 20416 20433 | 第23D章就业训练扩充的宽释只放宽合作形式时，缺任一项支持的合作不可能因解释改变而进入第4(l)项 | 固定第4(l)目的且为教育机构。宽释新增覆盖某种产业合作形式是假设，本题保持信息、技术和资金三种明确支持不变
theorem resourcesStillBind (ordinary extra info tech money : Bool)
    (missing : info = false ∨ tech = false ∨ money = false) :
    ((ordinary = true ∨ extra = true) ∧ info = true ∧ tech = true ∧ money = true) ↔
      ordinary = true ∧ info = true ∧ tech = true ∧ money = true := by grind

--@ 24864 24856 24857 24861 | 假设宽认既有住房保存活动，但唯一争议出租单元超过八成中位数，居民受益另一路不通，则用途扩大仍不改变第5节该项 | 只比真实的第5节特定组织住房分支和阈值，宽认活动是解释假设。没有另一个合格单元
theorem preservationThreshold (narrow broad : Bool) (income median : Nat)
    (above : 4 * median < 5 * income) :
    ((narrow = true ∨ broad = true) ∧ 5 * income ≤ 4 * median) ↔
    (narrow = true ∧ 5 * income ≤ 4 * median) := by grind

--@ 24867 24866 24871 24869 | 从宽认可跨行业技术教育，若拟议重复且不能补强，单独放宽教育认定不改变卓越中心第12(e)评审 | 固定教育与产业联合项目有重复风险，明确不能补充既有教学能力，其他条件已过。不把经济扩张本身认定为教育
theorem duplicateCenter (education wide duplicate supplement : Bool)
    (dup : duplicate = true) (notBetter : supplement = false) :
    ((education = true ∨ wide = true) ∧ (duplicate = false ∨ supplement = true)) ↔
     education = true ∧ (duplicate = false ∨ supplement = true) := by grind

--@ 24942 24926 24952 | 从宽把争议用水人纳入分担目标，新表征费差异也只在生效后发生，不能把生效前月份补成应征 | 固定一般收费分支，无独立豁免，ordinary和extra分别为无争议使用人和假设宽释所加使用人。仅新表，不含原费表
theorem addedPayer (ordinary extra : Bool) (elapsed effective : Nat) :
    (((ordinary = true ∨ extra = true) ∧ effective ≤ elapsed) ≠
     (ordinary = true ∧ effective ≤ elapsed)) ↔
    ordinary = false ∧ extra = true ∧ effective ≤ elapsed := by grind

--@ 33427 33428 33420 | 从宽把一笔附带取得费用纳入公共目的，新增市债空间仍受期限和合并债额支配 | 只比较宽释新增的目的判断。费用是否可计入取假设，既有本章借款与第121B章列项均计入prior
theorem purposeAndCapacity (narrow added : Bool) (term valuation prior project : Nat) :
    (((narrow = true ∨ added = true) ∧ term ≤ 20 ∧ 20 * (prior + project) ≤ valuation) ≠
     (narrow = true ∧ term ≤ 20 ∧ 20 * (prior + project) ≤ valuation)) ↔
    narrow = false ∧ added = true ∧ term ≤ 20 ∧ 20 * prior + 20 * project ≤ valuation := by
  cases narrow <;> cases added <;> simp <;> omega

--@ 40732 40729 | 统一解释面向采纳州，遗嘱未指定适格遗产代理人及备选时，任命优先顺位按死亡时住所州法，不能另加该州已采纳条件 | 固定遗产代理任命且非受托人，首选空缺等于无合格人选或人选失能、不愿、死亡。只核外州法指向
theorem domicileLaw (none unavailable alternate enacted : Bool) :
    ((none = true ∨ unavailable = true) ∧ alternate = false ∧
      ¬ ((none = true ∨ unavailable = true) ∧ alternate = false ∧ enacted = true)) ↔
    enacted = false ∧ alternate = false ∧ (none = true ∨ unavailable = true) := by grind

--@ 40944 40941 | 共同信托基金按主要营业地州法管理，不以该州采纳统一规则为先决条件。信托文书禁止时，两种读法均不放行 | 假设为获本州受托资格的外州公司或全国银行协会，只投本身管理的共同基金，比较原句与另加采纳条件
theorem trustFund (enacted maintained barred : Bool) :
    ((maintained = true ∧ barred = false) ≠
     (enacted = true ∧ maintained = true ∧ barred = false)) ↔
    enacted = false ∧ maintained = true ∧ barred = false := by grind

--@ 30139 30124 | 外州有限合伙在州内经营受第48节本州禁业限制，即使设立州未采纳同一法律也不能借第60节统一解释对象逃过该项 | 固定外州有限合伙，禁止指对本州有限合伙禁止。本题只核法律指定的本地限制，不处理联邦法或资格豁免
theorem localRestriction (adopted operates prohibited : Bool) :
    (operates = true ∧ prohibited = true ∧
     ¬ (adopted = true ∧ operates = true ∧ prohibited = true)) ↔
    adopted = false ∧ operates = true ∧ prohibited = true := by grind


end MA.Offices71.Offices
#print axioms MA.Offices71.Offices.independentReferences
#print axioms MA.Offices71.Offices.districtCapacity
#print axioms MA.Offices71.Offices.essentialSkills
#print axioms MA.Offices71.Offices.twoCounsels
#print axioms MA.Offices71.Offices.barYears
#print axioms MA.Offices71.Offices.miningZone
#print axioms MA.Offices71.Offices.unusedLicense
#print axioms MA.Offices71.Offices.courtReport
#print axioms MA.Offices71.Offices.residueEquality
#print axioms MA.Offices71.Offices.reciprocal
#print axioms MA.Offices71.Offices.negotiateFirst
#print axioms MA.Offices71.Offices.purposesBind
#print axioms MA.Offices71.Offices.writtenExtension
#print axioms MA.Offices71.Offices.streetExclusion
#print axioms MA.Offices71.Offices.schoolFunding
#print axioms MA.Offices71.Offices.appropriation
#print axioms MA.Offices71.Offices.appleMarket
#print axioms MA.Offices71.Offices.healthPower
#print axioms MA.Offices71.Offices.dealerExemptions
#print axioms MA.Offices71.Offices.proceduralOnly
#print axioms MA.Offices71.Offices.policyOverreach
#print axioms MA.Offices71.Offices.hospitalInvariant
#print axioms MA.Offices71.Offices.unionDiscipline
#print axioms MA.Offices71.Offices.approvedPlan
#print axioms MA.Offices71.Offices.rateExclusions
#print axioms MA.Offices71.Offices.processForCompany
#print axioms MA.Offices71.Offices.serviceExtensions
#print axioms MA.Offices71.Offices.hoaxIntent
#print axioms MA.Offices71.Offices.differentActors
#print axioms MA.Offices71.Offices.permitIndependent
#print axioms MA.Offices71.Offices.separateAuthority
#print axioms MA.Offices71.Offices.regulatorySubjects
#print axioms MA.Offices71.Offices.regionalLink
#print axioms MA.Offices71.Offices.grantProjection
#print axioms MA.Offices71.Offices.rentalRoutes
#print axioms MA.Offices71.Offices.projectInquiry
#print axioms MA.Offices71.Offices.trainingGrant
#print axioms MA.Offices71.Offices.affordableTest
#print axioms MA.Offices71.Offices.wageFloor
#print axioms MA.Offices71.Offices.generalConference
#print axioms MA.Offices71.Offices.centerPurpose
#print axioms MA.Offices71.Offices.educationFloor
#print axioms MA.Offices71.Offices.publicProperty
#print axioms MA.Offices71.Offices.earlySchedule
#print axioms MA.Offices71.Offices.renewalStandards
#print axioms MA.Offices71.Offices.combinedDebt
#print axioms MA.Offices71.Offices.debtRoom
#print axioms MA.Offices71.Offices.equalIncome
#print axioms MA.Offices71.Offices.independentBooks
#print axioms MA.Offices71.Offices.opportunityAndRegistration
#print axioms MA.Offices71.Offices.annualSplit
#print axioms MA.Offices71.Offices.marginalAllocations
#print axioms MA.Offices71.Offices.providerRoutes
#print axioms MA.Offices71.Offices.separateContracts
#print axioms MA.Offices71.Offices.directInvestment
#print axioms MA.Offices71.Offices.giftComparator
#print axioms MA.Offices71.Offices.guardianLimits
#print axioms MA.Offices71.Offices.supportTerritory
#print axioms MA.Offices71.Offices.custodialNexus
#print axioms MA.Offices71.Offices.witnessTransit
#print axioms MA.Offices71.Offices.aviationScope
#print axioms MA.Offices71.Offices.custodyReference
#print axioms MA.Offices71.Offices.likeInstitutions
#print axioms MA.Offices71.Offices.resourcesStillBind
#print axioms MA.Offices71.Offices.preservationThreshold
#print axioms MA.Offices71.Offices.duplicateCenter
#print axioms MA.Offices71.Offices.addedPayer
#print axioms MA.Offices71.Offices.purposeAndCapacity
#print axioms MA.Offices71.Offices.domicileLaw
#print axioms MA.Offices71.Offices.trustFund
#print axioms MA.Offices71.Offices.localRestriction
