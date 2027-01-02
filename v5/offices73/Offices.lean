import Std
namespace MA.Offices73.Offices
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section35JJ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40A/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section24D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article1/Section1-101
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-102
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-104
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter106/Article3/Section3-106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section265
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94/Section295O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111B/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter121C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section111A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section97
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151B/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151B/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter164/Section94G
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter185/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section1-101
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-306
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-403
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-501
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-502
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-504
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-706
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter249/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter249/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIV/Chapter255/Section12J
-- https://www.mass.gov/regulations/202-CMR-600-consumer-and-merchant-protection-act-committee
-- https://www.mass.gov/regulations/301-CMR-500-land-and-parc-programs

/- Only the common words of G.L. c.127 §111A and St.1933 c.169, within
   the historically identified class. There is no claim about a present
   institution or the antecedent of “He”. Each transfer is hypothetical. -/
def via111 (empowered committed likeDept otherDoc : Prop) : Prop :=
  empowered ∧ committed ∧ likeDept ∧ otherDoc

/-- The special executive approval gate in St.1955 c.770 §58 alone.
    The two historical statutory routes are read as an enumeration. -/
def pass55 (statePrison threeSites executive via83 viaA : Prop) : Prop :=
  statePrison → (via83 ∨ viaA) ∨ threeSites ∨ executive

--@ 33634 | 旧九十七节若按列举读两种移送例外，漏掉第一一一Ａ路径恰影响判往州监狱、非三处、无额外批准且无八十三Ｂ路径的适格移送 | 仅一九五五年法令第58节特别审批门。另假定行为人有权、原收容身份与判刑可并存时才有该例，不推现实并存或今日权限
theorem except55 (prison named approved b agent held likeSite other : Prop) :
    let a := via111 agent held likeSite other
    (pass55 prison named approved b a ∧ ¬pass55 prison named approved b False) ↔
      prison ∧ ¬named ∧ ¬approved ∧ ¬b ∧ agent ∧ held ∧ likeSite ∧ other := by
  unfold via111 pass55
  grind

--@ 33634 | 旧审批若错把目的地同属矫正部门当作同类收容部门，会额外放行的条件同时受另一移送路径、三处列举和特别批准限制 | 原部门依法按旧第一一七节设立并收容，目的地是另一机构，单测旧审批例外。未断言不相似部门可实际接收
theorem unlike55 (prison named approved b agent held likeSite other : Prop) :
    (pass55 prison named approved b (via111 agent held True other) ∧
      ¬pass55 prison named approved b (via111 agent held likeSite other)) ↔
      prison ∧ ¬named ∧ ¬approved ∧ ¬b ∧ agent ∧ held ∧ ¬likeSite ∧ other := by
  unfold via111 pass55
  grind

--@ 33634 33853 | 将两种文本的资格门合并成必须同时具备，恰会漏掉已判刑但欠特殊路径要件、或特殊路径前提具备却无判刑事实这两组 | 只作异时文本条件对比。固定在不同州属矫正机构间，现九十七节第一路径由专员行使，特殊条仅作有权人给定的历史路径。非合并授权
theorem gateSplit (sentenced agent held likeSite : Prop) :
    let historical := via111 agent held likeSite True
    ((sentenced ∨ historical) ∧ ¬(sentenced ∧ historical)) ↔
      (sentenced ∧ (¬agent ∨ ¬held ∨ ¬likeSite)) ∨
      (¬sentenced ∧ agent ∧ held ∧ likeSite) := by
  unfold via111
  grind


/- Day numbers are ordinal dates with the same origin. The effective day
   is a free parameter. Transaction formation differs from later filing.
   No conclusion about some other liability follows from a false result. -/
def bar12J (formed effective : Nat) (listed buyerOrTenant omission : Prop) : Prop :=
  effective < formed ∧ listed ∧ buyerOrTenant ∧ omission

--@ 43569 | 偷换缔约日为起诉日会将生效日当天或之前的交易拖入泡沫保温材料未告知诉因排除，误差须跨过生效日且其余三门均成立 | 限法定或普通法上针对列举人员、向买受人或承租人纯未披露该保温事实的主张。二〇〇二年第498章第4节用严格晚于。不判断旧法或主动欺诈
theorem dateSwap (formed effective sued : Nat) (listed target omitted : Prop) :
    (bar12J sued effective listed target omitted ∧
      ¬bar12J formed effective listed target omitted) ↔
    formed ≤ effective ∧ effective < sued ∧ listed ∧ target ∧ omitted := by
  unfold bar12J
  grind

/- A dual-output index of enacted texts. The historical refusal predicate
   is from St.1985 c.728 §10, then G.L. c.112 §87AAA½. A separate statute
   (St.1985 c.728 §9) dealt, inter alia, with disclosure by landlords.
   Replaying §3 as the *only* deletion is the hypothetical index defect.
   Parts per hundred million are exact, not rounded readings. -/
def refusal85 (licensed refuses : Prop) (level : Nat) : Prop :=
  licensed ∧ refuses ∧ level ≤ 10

--@ 43569 | 若错误只执行新法第3节的删除，列举经纪人的纯未告知主张已排除却仍误报旧拒售禁令，恰在新法适用、确有遗漏、持证拒售且室内浓度不高于0.10ppm | 两个独立事件同一经纪人与同日两交易。第二个事件针对有该保温材料的住宅业主。仅比较一九八五年第728章第10节原始文字与二〇〇二年第498章第1至4节修改指令，非断定过渡期间有法律责任
theorem wrongIndex (formed effective level : Nat) (omitted licensed refuses : Prop) :
    let old := refusal85 licensed refuses level
    (bar12J formed effective True True omitted ∧ old ∧
      ¬(old ∧ ¬(effective < formed))) ↔
      effective < formed ∧ omitted ∧ licensed ∧ refuses ∧ level ≤ 10 := by
  unfold bar12J refusal85
  grind

def directHousing (adverse statusCause programCause filed : Prop)
    (sued anniversary : Nat) : Prop :=
  adverse ∧ (statusCause ∨ programCause) ∧ ¬filed ∧ sued ≤ anniversary

--@ 43569 35600 35606 | 同一租约内，错误将纯未告知诉因排除扩成整份租约免责，会漏掉哪一组可走一年直诉通道的、独立于保温材料的住房补助歧视指控 | 既有合格补助的承租人和出租人，指控另有差别待遇且至少一种列举因果。法院与管辖适格，单次行为，未另行顺延。只测第9节未向委员会投诉的直接起诉分支
theorem twoCounts (formed effective sued anniversary : Nat)
    (omitted adverse status program filed : Prop) :
    let civil := directHousing adverse status program filed sued anniversary
    let bar := bar12J formed effective True True omitted
    (civil ∧ ¬(civil ∧ ¬bar)) ↔
      effective < formed ∧ omitted ∧ adverse ∧ (status ∨ program) ∧
      ¬filed ∧ sued ≤ anniversary := by
  unfold directHousing bar12J
  grind

--@ 43569 35600 35606 | 在同一纯未告知诉因确被排除的交易中，住房补助歧视的两个因果选项若误写成合取，漏判恰为适时且未走委员会投诉的单一原因两格 | 单独的歧视指控，适格承租人、出租人、地点、管辖和直接诉讼时限如前。项目要求为强制条件，事实与时点外给。并非指判例或机关实有编码错误
theorem twoBugs (formed effective sued anniversary : Nat)
    (omitted adverse status program filed : Prop) :
    let bar := bar12J formed effective True True omitted
    let both := adverse ∧ status ∧ program ∧ ¬filed ∧ sued ≤ anniversary
    (bar ∧ directHousing adverse status program filed sued anniversary ∧ ¬both) ↔
    effective < formed ∧ omitted ∧ adverse ∧ ¬filed ∧ sued ≤ anniversary ∧
      ((status ∧ ¬program) ∨ (program ∧ ¬status)) := by
  unfold directHousing bar12J
  grind


/- St.2008 c.223 §§11–13,17. The four amounts are disjoint credits.
   "onDay" is a subset of the closing balance, not a fifth credit. -/
def credit911 (wireless wireline late other : Nat) : Nat :=
  wireless + wireline + late + other

--@ 18771 | 如果误丢旧有线基金余额、又把七月三十一日已入无线余额的款重复当作之后汇入，差错恰在两笔相等时不会反映在新基金总额 | 限二〇〇八年第223章第17节划转及第13节新基金入账，七月三十一日截点。另计独立新入账。总额相同不代表逐笔归属正确
theorem book911 (wireless wireline late other onDay : Nat) (paid : onDay ≤ wireless) :
    ((credit911 wireless wireline late other =
       credit911 wireless 0 (late + onDay) other) ∧ onDay > 0) ↔
     0 < wireline ∧ wireline ≤ wireless ∧ wireline = onDay := by
  unfold credit911
  omega

--@ 18771 | 忽略旧余额与界日后汇缴的旧附加费，会把新基金中哪一段用途合规的支出误作余额不足 | 假设全部入账、无其他支出或保留。只测第35JJ节指定用途与资金足额两门，无需再次拨款不等于无限制使用
theorem fund911 (wireless wireline late other need : Nat) (purpose : Prop) :
    ((purpose ∧ need ≤ credit911 wireless wireline late other) ∧
      ¬(purpose ∧ need ≤ other)) ↔
      purpose ∧ other < need ∧ need ≤ other + wireless + wireline + late := by
  unfold credit911
  grind

/- §94G(a) and (g), which is separate from the repealed §94G½.
   The discretionary act of exemption is distinct from all predicates
   under which it can be granted. -/
def exemptG (heard found covers : Prop) : Prop := heard ∧ found ∧ covers
def fileG (approved exemption : Prop) : Prop := approved ∧ ¬exemption
def missG (approved exemption : Prop) (dept ag due : Nat) : Prop :=
  fileG approved exemption ∧ (dept ≠ due ∨ ag ≠ dept)

--@ 37542 | 错将废止的第94G½节截为第94G节，漏报范围包含已获燃料费批准且未获本项豁免时只向一处按指定时点报送的情形 | 单一电力公司、一年只指定一次提交、两处各报一次，时间精度可核同时性，仅检第94G节(a)及(g)，不裁较早法的油改煤成本
theorem halfG (fuel heard finding grant : Prop) (dept ag due : Nat) :
    (missG fuel (exemptG heard finding grant) dept ag due ∧
      (dept = due ∨ ag = due)) ↔
     fuel ∧ (¬heard ∨ ¬finding ∨ ¬grant) ∧
       ((dept = due ∧ ag ≠ due) ∨ (dept ≠ due ∧ ag = due)) := by
  unfold missG fileG exemptG
  grind

--@ 37542 | 把完成通知听证和替代方式合公共利益认定当成自动豁免，仅在批准燃料费、程序及认定齐备而主管未免本项时才漏掉报送义务 | 单测本项获免，其他条文获免不代替。通知与听证合并为一项布尔事实，认定须由主管作出
theorem mayExempt (fuel heard finding grant : Prop) :
    (fileG fuel (exemptG heard finding grant) ∧ ¬fileG fuel (heard ∧ finding)) ↔
    fuel ∧ heard ∧ finding ∧ ¬grant := by
  unfold fileG exemptG
  grind


/- Chapter 121C names the whole UCC in §12. The express definition in
   §3-104(a) sends the question of conditionality to §3-106(b)(ii).
   A second, independent inquiry is the scope of Article 3 itself.
   A paid-from-revenues-only recital is fixed throughout. -/
def ordinaryNote (orderBearer dated extraCondition : Prop) : Prop :=
  orderBearer ∧ dated ∧ ¬extraCondition
def lookThrough (chapterWide orderBearer dated extraCondition art8 : Prop) : Prop :=
  chapterWide ∧ ordinaryNote orderBearer dated extraCondition ∧ ¬art8

--@ 29396 33421 29609 29611 29607 | 第121C章第12节按法名转入第三编，收入限源不独立破坏无条件性。法名截短为第一编或误将限源当付款条件，均会丢掉某些符合普通票面测试且未落入第八编排除的文书 | 仅检按该引用找到的普通第3–104节定义与第三编适用门。固定定额非支票、无显著排除语及其他负担。额外条件是明示付款条件。第12节独立赋予票据属性另存，未据此否定任何债券属性
theorem uccLookup (order dated condition art8 : Prop) :
    let source := lookThrough True order dated condition art8
    let articleOnly := lookThrough False order dated condition art8
    let wronglyConditional := lookThrough True order dated (condition ∨ True) art8
    (source ∧ ¬articleOnly ∧ ¬wronglyConditional) ↔
      order ∧ dated ∧ ¬condition ∧ ¬art8 := by
  unfold lookThrough ordinaryNote
  grind

--@ 33421 29609 29611 29607 | 同一个收入限源票据可能符合一般票面定义而第三编仍不直接适用，给定其余门已过，分离取决于第八编证券身份 | 已发行的本章收益债，普通票面与法定赋予的票据属性分列。第八编是否管辖由外部认定。无其他优先规则，不推翻第十二节
theorem uccScope (order dated condition art8 : Prop) :
    (ordinaryNote order dated condition ∧
      ¬lookThrough True order dated condition art8) ↔
    art8 ∧ order ∧ dated ∧ ¬condition := by
  unfold lookThrough ordinaryNote
  grind


/- 202 CMR 6.05(1)(h) and 6.08(1)(h) use a common name but print
   different section numbers. A number-only reference to §265 cannot
   locate the motor-fuel act. These are tests of lookups and of course
   recognition. The subject-matter list is expressly nonexclusive. -/
def adFlag (requiredC includesTax : Prop) : Prop := ¬requiredC ∧ ¬includesTax
def recordFlag (oral written presented : Prop) : Prop :=
  (oral ∨ written) ∧ ¬presented

--@ 30825 30813 30820 8105 | 按法名定位燃料销售法中的广告含税与记录出示两项检查，检查无违规也可能须事先取得专项认证 | 仅检受命检查的非过渡人员，零售商在保管期内、记录应备、要求来自有权机关，广告税外要件满足。把第295(a)至(k)理解为字母条号；不推全部A至O均属此专项
theorem inspectFuel (adTask logTask cert mandatory taxes oral written shown : Prop) :
    ((adTask ∨ logTask) ∧ ¬cert ∧
     ¬((adTask ∧ adFlag mandatory taxes) ∨
        (logTask ∧ recordFlag oral written shown))) ↔
     ¬cert ∧ (adTask ∨ logTask) ∧ (adTask → mandatory ∨ taxes) ∧
     (logTask → shown ∨ (¬oral ∧ ¬written)) := by
  unfold adFlag recordFlag
  grind

/- Single proposed course, for an already certified official with
    less than ten years' experience. All unrelated course gates fixed.
    A hypothetical screener uses one numeric interval as a closed list. -/
/-- Only the ordinary, single-letter sections A (=1) through O (=15)
    are tested. The acted-upon classes below are D and J, both within
    the shorter A–K interval given a consistent section number. -/
def namedFuel (base suffixNo : Nat) :=
  base = 295 ∧ 1 ≤ suffixNo ∧ suffixNo ≤ 15
def topic (base suffixNo : Nat) :=
  namedFuel base suffixNo ∧ suffixNo ≤ 11
def reaches (earned hours : Nat) (counts : Prop) :=
  30 ≤ earned ∨ (counts ∧ 30 ≤ earned + hours)

--@ 30825 30813 8107 8108 | 以含税广告课为例，错把非穷尽的题材表当唯一数号入口又只认第265号，漏判恰在临界学时带。若实际按实质相关且由主管开设给学时，单修编号不改变达标 | 持证未满十年，两年30小时为界。主管开设的实授课，固定实质相关性及其余条件已具，独立认可指即使号错仍依非封闭标准计时。第295D节按第295O节定位
theorem courseGap (earned hours : Nat) (independent : Prop) :
    let repaired := topic 295 4
    let numeric := topic 265 4
    (reaches earned hours (repaired ∨ independent) ∧
      ¬reaches earned hours (numeric ∨ independent)) ↔
      ¬independent ∧ earned < 30 ∧ 30 ≤ earned + hours := by
  simp [reaches, topic, namedFuel]
  grind

--@ 30768 30825 8108 | 若以继续教育所印第265号忽略字母而按整条调取，会引入石灰桶的重量与箍数门；即使重量适合，两条读法的题材仍不能相同 | 只校验数字误转落点。州内制造石灰装桶上船，其他材质、质量、固定要求已具。燃料销售法自第295A节起，未认定石灰培训绝对不计学时
theorem badTarget (weight hoops : Nat) :
    let numericLime := (weight = 180 ∨ weight = 280) ∧ hoops = 10
    (numericLime ∧ ¬∃ n, namedFuel 265 n) ↔
    (weight = 180 ∧ hoops = 10) ∨ (weight = 280 ∧ hoops = 10) := by
  simp [namedFuel]
  omega


/- Only the lists' common connections are tested. No independent
   jurisdiction based on some other land-use ordinance is assumed. -/
def fieldLink (act40A land other : Prop) := act40A ∨ land ∨ other
def certGate (link otherReview : Prop) (days : Nat) :=
  link ∧ ¬otherReview ∧ days ≤ 60
def appealGate (suit notice : Nat) := suit ≤ 20 ∧ notice ≤ 20

--@ 24739 40139 43387 43389 | 从土地法院两条入口删去州分区法名会在何处同时丢失第四、五节的专题连接；对第四节，已有其他复审或过六十日时误差不再传递到程序门 | 仅检两列举的共同范围。另排纯土地使用规章等独立连接；第五节只看法院连接。第四节假设属可审的非普通法程序，其他法定或有效救济是否存在另给
theorem zoningLink (act land other review : Prop) (days : Nat) :
    let correct := fieldLink act land other
    let incomplete := fieldLink False land other
    ((correct ∧ ¬incomplete) ↔ act ∧ ¬land ∧ ¬other) ∧
    ((certGate correct review days ∧ ¬certGate incomplete review days) ↔
      act ∧ ¬land ∧ ¬other ∧ ¬review ∧ days ≤ 60) := by
  unfold certGate fieldLink
  grind

--@ 24739 24747 43387 | 已有适足第十七节上诉时，不能把第四节的法院连接和六十日直接当作补救。错放包括二十日内起诉而书记官收件迟到，也包括起诉本身迟到 | 普通特别许可决定。受损且符合起诉条件，书记官备案日与被诉程序日同日，复制起诉状随通知，排除特定公示邮寄张贴瑕疵及顺延。仅测两项期限，不判断补正或裁量
theorem dayWindow (suit notice : Nat) :
    let correct := fieldLink True False False
    (((appealGate suit notice ∨ certGate correct False suit) ∧
      ¬(appealGate suit notice ∨ certGate correct True suit)) ↔
      (20 < suit ∧ suit ≤ 60) ∨ (suit ≤ 20 ∧ 20 < notice)) := by
  unfold appealGate certGate fieldLink
  simp
  omega


/- 301 CMR 5.06(4) uses the statutory name Community Preservation Act.
   Unused appropriations are not reimbursements. Matching and payment
   are deliberately separate. -/
def matchGate (cost grant other cpa : Nat) (recognized recommended voted : Prop) :=
  10 * grant ≤ 9 * cost ∧
  (cost ≤ grant + other ∨
    (recognized ∧ recommended ∧ voted ∧ cost ≤ grant + other + cpa))

--@ 25715 25727 25729 10811 | 将社区保护法资金从地方配资类别误删，恰在具推荐及拨支授权、补助不越九成、其他款不足而基金补得齐时造成资金缺口 | 合格购地项目，城镇已接受该法。金额按同一最小单位，其他资金与合规基金不重叠。只检地方配资与九成外限，不把可作配资当已批准报销
theorem cpaMatch (cost grant other cpa : Nat) (recommended voted : Prop) :
    (matchGate cost grant other cpa True recommended voted ∧
      ¬matchGate cost grant other cpa False recommended voted) ↔
      recommended ∧ voted ∧ 10 * grant ≤ 9 * cost ∧
      grant + other < cost ∧ cost ≤ grant + other + cpa := by
  unfold matchGate
  grind

/- Two acquisitions in one fiscal year, 50 cost units each, one LAND
   and one PARC. Variable reimbursements have exogenous individual caps.
   Grants are positive by assumption. Both purchases count as open
   space, neither as historic resources or housing. No double counting
   or overlapping categories, carryovers, debt, admin or other monies.
   Temporary liquidity for payments before reimbursement is fixed. -/
def oneGrant (ceiling g : Nat) := 1 ≤ g ∧ g ≤ ceiling ∧ 10*g ≤ 9*50
def separate (a b p q : Nat) := oneGrant a p ∧ oneGrant b q
def combined (a b p q : Nat) :=
  separate a b p q ∧ 10 ≤ (50-p)+(50-q) ∧ (50-p)+(50-q)+10+10 ≤ 100

--@ 25724 25728 10808 10811 | 两宗各五十单位的购地补助，逐项报销都在上限内而合并后无法保留住房与历史资源两笔十分之一，恰为报销之和小于二十 | 同市同财年，土地保护和公园计划各一案，均计开放空间且不跨类。基金当年收入一百，无结转与其他支出，地方差额全由基金付。先行垫款与其他政府审批条件外给
theorem jointLoss (a b p q : Nat) :
    (separate a b p q ∧ ¬combined a b p q) ↔
      separate a b p q ∧ p + q < 20 := by
  unfold combined separate oneGrant
  omega

--@ 25724 25728 10808 10811 | 任一项目的单独投影保留原上下限，但其补助与另一项最高可取补助之和须至少为二十 | 正整数可选，上限均在一至四十五内，无其他限制。两宗可由不同计划报销，资金用途与总账如前。未声称主管实际提供连续金额表
theorem projectCPA (a b p : Nat) (lo : 1 ≤ b) (hi : b ≤ 45) :
    (∃ q, combined a b p q) ↔ oneGrant a p ∧ 20 ≤ p + b := by
  constructor
  · rintro ⟨q, h⟩
    unfold combined separate oneGrant at h
    unfold oneGrant
    omega
  · intro h
    unfold oneGrant at h
    refine ⟨b, ?_⟩
    unfold combined separate oneGrant
    omega

--@ 25724 25728 10808 10811 | 两项投影均完全看不出合并预算变化的充要条件是两项独立上限各至少十九，即使如此一加一仍是错放的一对 | 上限不高于四十五且为正整数，单独投影比较所有金额。仅预算模型，非现实改革观察或获批概率
theorem bothCPA (a b : Nat) (ha : 1 ≤ a ∧ a ≤ 45) (hb : 1 ≤ b ∧ b ≤ 45) :
    (((∀ p, oneGrant a p ↔ ∃ q, combined a b p q) ∧
      (∀ q, oneGrant b q ↔ ∃ p, combined a b p q)) ↔ 19 ≤ a ∧ 19 ≤ b) ∧
    separate a b 1 1 ∧ ¬combined a b 1 1 := by
  unfold combined separate oneGrant
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rintro ⟨f, g⟩
    obtain ⟨q, hq⟩ := (f 1).mp (by omega)
    obtain ⟨p, hp⟩ := (g 1).mp (by omega)
    omega
  · intro h
    constructor
    · intro p
      constructor
      · intro hp
        exact ⟨b, by omega⟩
      · rintro ⟨q, hq⟩
        omega
    · intro q
      constructor
      · intro hq
        exact ⟨a, by omega⟩
      · rintro ⟨p, hp⟩
        omega
  · omega


/- The annual reports under c.90 §24D must be considered, not followed
   automatically. Two independent checks inside the law named in that
   budget clause are isolated for a proposed line item. -/
def rehabBudget (counts resources insufficient separateFund conditions : Prop) :=
  counts ∧ resources ∧ insufficient ∧ separateFund ∧ conditions

--@ 31882 27926 31888 31890 | 两类报告都已纳入预算考虑，仍会因现有资源并非不足、受赠款未进专户或用途不符而挡住该筹设路径 | 限公共卫生部门编制戒酒分部预算、拟自行设营单一设施并动用第5节第3项已接受的限定用途款。两报告分别为人数和资源报告。筹设及接受款项均有裁量，非必建
theorem rehabLine (counts resources shortage segregated allowed : Prop) :
    ((counts ∧ resources) ∧ ¬rehabBudget counts resources shortage segregated allowed) ↔
     counts ∧ resources ∧ (¬shortage ∨ ¬segregated ∨ ¬allowed) := by
  unfold rehabBudget
  grind

--@ 31882 27926 31890 | 把用途条件误换成有专门拨款会同时误挡合用途无拨款和误放有拨款不合用途两类，请求预算与法定支出路径须分开 | 单一政府补助已专存州库，只检第5节第3项特定款，不推其他来源均无须拨款或拨款能改用途
theorem grantTerms (counts resources shortage segregated allowed appropriation : Prop) :
    let proper := rehabBudget counts resources shortage segregated allowed
    let budgetOnly := rehabBudget counts resources shortage segregated appropriation
    ((proper ∧ ¬budgetOnly) ∨ (budgetOnly ∧ ¬proper)) ↔
      counts ∧ resources ∧ shortage ∧ segregated ∧
        ((allowed ∧ ¬appropriation) ∨ (appropriation ∧ ¬allowed)) := by
  unfold rehabBudget
  grind


/- MUPC Part 3 and Part 4 notices expressly name the Code. A reference
   can be by an unambiguous chapter citation rather than a transcription
   of the title. The following is a content check in a restricted model,
   not a judgment on substantial compliance or the effect of a defect. -/
def explained (identified properProcedure noSuper noFile petition : Prop) :=
  identified ∧ properProcedure ∧ noSuper ∧ noFile ∧ petition

--@ 40361 40485 40493 | 一份只用第190B章号准确指明法典的通知，如核对器只认法名会在哪些情形漏认。非正式程序还要说明请求正式程序与限制或终止代理权限的权利 | 假定准确章号与法名均足以表明同一法律，非预测法院接受具体表格。两份各用正确程序称谓、基本申请权告知另核，非正式额外项合为一门。未判瑕疵效果
theorem nameNotice (chapter title noSuper noFile petition extra informal : Prop) :
    let full := explained (chapter ∨ title) True noSuper noFile petition
    let literal := explained title True noSuper noFile petition
    ((full ∧ (informal → extra)) ∧ ¬(literal ∧ (informal → extra))) ↔
      chapter ∧ ¬title ∧ noSuper ∧ noFile ∧ petition ∧ (¬informal ∨ extra) := by
  unfold explained
  grind

--@ 40485 40493 40533 | 两种通知都说不强制向法院提交清单，并不免掉另行邮寄路径。两名利害人地址均可合理取得，既未向法院交副本又只寄给一人时必不合该项 | 非监督程序、无特殊命令，清单已编成。地址可得的利害人恰有两位，不涉及向法院另交原件的选择。判定仅限清单副本去向
theorem inventory (toCourt first second : Prop) :
    ((toCourt ∨ first ∨ second) ∧ ¬(toCourt ∨ (first ∧ second))) ↔
      ¬toCourt ∧ ((first ∧ ¬second) ∨ (second ∧ ¬first)) := by
  grind

def mustSupervise (changed unnecessary : Prop) := ¬(changed ∧ unnecessary)

--@ 40493 40505 40506 40508 | 申请监督时沿用正式通知中的无监督表述，不能据此认定以后无须分配前令。遗嘱明示监督时，情势变化和无须监督两项认定只缺一项仍未排除监督指令 | 先前未裁遗嘱效力及资格，通知后依该项作出应有裁定。监督持续、无其他限制。只检本项需要的事先分配令，未推其他路径可自由分配
theorem laterOrder (changed unnecessary priorOrder : Prop) :
    let required := mustSupervise changed unnecessary
    (required ∧ ¬(required → priorOrder)) ↔
      ¬priorOrder ∧ (¬changed ∨ ¬unnecessary) := by
  unfold mustSupervise
  grind


/- Historical route independent of any overlap with a prison sentence.
   In the placement test the origin is either a named institution under
   former §117 or another site approved for that purpose. A petition is
   distinct from actual commitment. Merely being an approved site is not
   a finding that a department was in fact established. -/
def oldPlacement (named approved formed committed : Prop) :=
  (named ∨ approved) ∧ formed ∧ committed

--@ 33634 | 旧法下仅有申请尚未收容，与已收容但目的部门不相似是两道不同障碍。把申请当收容只在原地资格、实际设部、同类异机构等均具时多过一道移送初筛 | 限一九四一年修正的旧第一一七节指定原址或获准其他原址、旧第一一三节申请与旧移送条共同文字。行为人另假定合格，不依赖州监狱判刑，也不推今日有效
theorem petitionOnly (listed site formed applied committed actor likeSite other : Prop) :
    let route := fun status =>
      via111 actor (oldPlacement listed site formed status) likeSite other
    (route (committed ∨ applied) ∧ ¬route committed) ↔
    applied ∧ ¬committed ∧ (listed ∨ site) ∧ formed ∧ actor ∧ likeSite ∧ other := by
  unfold via111 oldPlacement
  grind


end MA.Offices73.Offices
#print axioms MA.Offices73.Offices.except55
#print axioms MA.Offices73.Offices.unlike55
#print axioms MA.Offices73.Offices.gateSplit
#print axioms MA.Offices73.Offices.dateSwap
#print axioms MA.Offices73.Offices.wrongIndex
#print axioms MA.Offices73.Offices.twoCounts
#print axioms MA.Offices73.Offices.twoBugs
#print axioms MA.Offices73.Offices.book911
#print axioms MA.Offices73.Offices.fund911
#print axioms MA.Offices73.Offices.halfG
#print axioms MA.Offices73.Offices.mayExempt
#print axioms MA.Offices73.Offices.uccLookup
#print axioms MA.Offices73.Offices.uccScope
#print axioms MA.Offices73.Offices.inspectFuel
#print axioms MA.Offices73.Offices.courseGap
#print axioms MA.Offices73.Offices.badTarget
#print axioms MA.Offices73.Offices.zoningLink
#print axioms MA.Offices73.Offices.dayWindow
#print axioms MA.Offices73.Offices.cpaMatch
#print axioms MA.Offices73.Offices.jointLoss
#print axioms MA.Offices73.Offices.projectCPA
#print axioms MA.Offices73.Offices.bothCPA
#print axioms MA.Offices73.Offices.rehabLine
#print axioms MA.Offices73.Offices.grantTerms
#print axioms MA.Offices73.Offices.nameNotice
#print axioms MA.Offices73.Offices.inventory
#print axioms MA.Offices73.Offices.laterOrder
#print axioms MA.Offices73.Offices.petitionOnly
