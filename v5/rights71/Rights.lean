import Std

namespace MA.Rights71

/- For the January 2026 distribution in the December 2025 edition, keep
   shares as exact fractions. The denominator is the sum of the 2023
   public resident-days. The second block represents all other homes. -/
def pool (days : Nat) : Nat := 4000000 * days

--@ 72 | 旧卷204.11按2023年公费居民日分配，任一机构与其余机构合计恰为四百万美元，且该机构所得不超总额 | 2026年1月分配，报告完备，总日数为正。保留共同分母，不先作整数除法，不推实际舍入
theorem facilityPool (home others : Nat) (positive : 0 < home+others) :
    let total := home+others
    0 < total ∧ pool home + pool others = 4000000 * total ∧
      pool home ≤ 4000000 * total ∧ (pool home = 4000000 * total ↔ others = 0) := by
  dsimp only [pool]
  omega

--@ 72 | 各机构公费居民日同比例正整数放大，按比例分配金额不变，包括零份额 | 仅检验旧卷居民日共同缩放，交叉乘积比较确切分数，排分母为零
theorem scaleInvariant (home others factor : Nat) (h : 0 < home + others) (f : 0 < factor) :
    0 < factor*home + factor*others ∧
    pool home * (factor*home + factor*others) = pool (factor*home) * (home + others) := by
  rw [← Nat.mul_add]
  exact ⟨Nat.mul_pos f h, by unfold pool; ac_rfl⟩

--@ 72 | 仅把本机构非公费居民日同时误入分子和分母，导致本机构份额高估恰在误入日数正且他机构公费日数正 | 固定旧卷2023报告公费总数为正，交叉乘积比金额，未假设实际系统误计
theorem privateDaysBias (home rest privateDays : Nat) (h : 0 < home+rest) :
    0 < home+rest+privateDays ∧
    (pool home * (home + rest + privateDays) < pool (home + privateDays) * (home + rest) ↔
       0 < privateDays ∧ 0 < rest) := by
  refine ⟨by omega, ?_⟩
  have gap : pool (home+privateDays)*(home+rest) =
             pool home*(home+rest+privateDays) + 4000000*(privateDays*rest) := by
    unfold pool
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    ac_rfl
  rw [gap, Nat.lt_add_right_iff_pos, Nat.mul_pos_iff_of_pos_left (by decide : 0 < 4000000)]
  constructor
  · intro hp
    cases privateDays <;> cases rest <;> simp_all
  · exact fun p => Nat.mul_pos p.1 p.2


--@ 120 123 125 130 | 残障雇用抵免中，其他独立条款失效不阻断开工前已申请且据此获证者的晚收例外，误限预先发证会漏人 | 限规章生效后新聘、2023年起税年，已晚收且另两项九十日例外均不适用，按预发证必有先申请，其他资格给定
theorem lateCopy (taxYear : Nat) (earlierFiled earlyIssued certified anotherInvalid : Bool)
    (chronology : earlyIssued = true → earlierFiled = true) :
    let saved := taxYear ≥ 2023 ∧ certified = true ∧ (earlyIssued = true ∨ earlierFiled = true)
    let beforeOnly := taxYear ≥ 2023 ∧ certified = true ∧ earlyIssued = true
    let collapse := saved ∧ anotherInvalid = false
    (saved ↔ taxYear ≥ 2023 ∧ certified = true ∧ earlierFiled = true) ∧
    (saved ∧ ¬beforeOnly ∧ ¬collapse ↔
      taxYear ≥ 2023 ∧ earlierFiled = true ∧ certified = true ∧ earlyIssued = false ∧ anotherInvalid = true) := by
  dsimp only
  grind

--@ 126 130 | 一名申请人的独立情形被判无效不消除他人的签字声明补位，但补位需要无固定住址且无法提交清单其他材料 | 限28.07(1)(m)合式声明。一项被判无效的适用已确定，另一人未被覆盖，只论明示保护及核住址途径
theorem noFixedHome (who affected : Nat) (fixed otherPaper signed : Bool) :
    let keep := who ≠ affected
    let route := keep ∧ (otherPaper = true ∨ (signed = true ∧ fixed = false ∧ otherPaper = false))
    let over := keep ∧ (otherPaper = true ∨ signed = true)
    over ∧ ¬route ↔ who ≠ affected ∧ fixed = true ∧ signed = true ∧ otherPaper = false := by
  dsimp only
  grind

--@ 5423 5424 5425 | 退伍军人复核的三十日与三十日串联和单一三十日建议书期限，差异恰是两段各合格但合计超限 | 明示假设17.07的CRM按本章理解，另条裁为无效。17.05的三十日起点作申请完成日假说，完成复核等同投票，建议书作成即提交，未主张裁判
theorem boardWindow (toVote toLetter : Nat) (otherInvalid sameChapter : Bool) :
    let kept := otherInvalid = false ∨ sameChapter = true
    let two := kept ∧ toVote ≤ 30 ∧ toLetter ≤ 30
    let one := two ∧ toVote + toLetter ≤ 30
    (two ∧ ¬one ↔ kept ∧ 0 < toVote ∧ toVote ≤ 30 ∧ 30 - toVote < toLetter ∧ toLetter ≤ 30) ∧
    (two → toVote + toLetter ≤ 60) := by
  dsimp only
  grind

--@ 5423 5424 | 第30日表决、第31日提交、第41日部长决定，若适用串联时钟可过，缩为一个三十日则不能过 | 30、1、10是历日经过数，提交即收到，独立判定时钟，未确定17.05起算
theorem letterBoundary :
    30 ≤ (30:Nat) ∧ 31 - 30 ≤ (30:Nat) ∧ 41 - 31 ≤ (10:Nat) ∧ ¬(31 ≤ (30:Nat)) := by
  decide


/- "Kept" concerns only the effect of the specified holding on an
   otherwise available rate rule. A direct holding against the selected
   provision itself is outside the savings clause. -/
abbrev kept (holding touchesSelected : Bool) : Prop :=
  holding = false ∨ touchesSelected = false

--@ 406 408 410 | 家庭过渡安置满额项目每房日，另条失效保留核价及扣抵。把不得少付约束在政府净汇款上，有解当且仅当抵扣为零 | 2026年7月起，其他有效条件及可比价格给定，28767美分表价，已受领的同项他款不超核价。只是同一净额解释的相容性检验
theorem shelterCash (date charge other tender : Nat) (holding direct : Bool) :
    let rate := min charge 28767
    let active := date ≥ 20260701 ∧ kept holding direct
    let offset := tender + other = rate
    let rigid := rate ≤ tender ∧ tender ≤ rate
    (active ∧ offset ∧ rigid ↔ date ≥ 20260701 ∧ (holding = false ∨ direct = false) ∧ other = 0 ∧ tender = rate) ∧
    ((active ∧ other ≤ rate) → rate - other + other = rate) := by
  dsimp only [kept]
  grind

--@ 406 408 410 | 把不得少付解释成对合计结算额的约束后，仅限净额且无其他法定调价时，正抵扣产生唯一的较小政府净支付 | 指定2026年七月后安置费率条款均为其他无效条款以外的剩余规定。假定比较价不低于表价，他款是部分出资
theorem shelterRepair (day other : Nat) (h : day ≥ 20260701) (bound : other ≤ 28767) :
    let preserved := kept true false ∧ day ≥ 20260701
    let remittance := 28767 - other
    preserved ∧ remittance + other = 28767 ∧
    (∀ payment : Nat, payment + other = 28767 → payment = remittance) ∧
    (remittance < 28767 ↔ 0 < other) := by
  dsimp only [kept]
  grind

--@ 408 413 415 | 若青年中期稳定服务的另条失效，413.03仍有明写扣抵例外。以同一正他款抽象比较，412.03无例外严格净额读法排除413可容纳的差额 | 只在各自适用的独立项目中比较同一逻辑，费率不必相同。独立扣抵在两项均发生，排另项调整，不推现实支付办法
theorem expressOffset (shelter youth third : Nat) (h : third ≤ shelter) (k : third ≤ youth)
    (unrelated direct : Bool) :
    let rigid := (shelter - third = shelter)
    let express := kept unrelated direct ∧ (youth - third + third = youth) ∧
      (third > 0 ∨ youth - third = youth)
    express ∧ ¬rigid ↔ (unrelated = false ∨ direct = false) ∧ 0 < third := by
  dsimp only [kept]
  grind

--@ 408 413 | 按两种读法分别观察，同为安置满额表价且已收50美元的例子，净支付237.67美元可满足合计价读法，不能满足刚性净额读法 | 并以413明写例外作规则替换实验，假定可比价高于表价，且他款未取代可比价。无实务违法结论
theorem roomExample :
    let scheduled := min (30000:Nat) 28767
    let payer := scheduled - 5000
    (payer = 23767 ∧ payer + 5000 = scheduled ∧ payer ≠ scheduled) ∧
    (payer + 5000 = scheduled ∧ (5000 > 0 ∨ payer = scheduled)) := by
  decide

--@ 426 428 430 | 会所大陆项目日均29人升30人，其他条失效不取消分段。核准价按较低额取值时，两档价格不变当且仅当可比价至多78.98美元 | 2026年1月起，同一可比价，排岛县。另条被裁无效，给定未直接及该两档，人数为日均整数
theorem clubhouseThreshold (price date : Nat) (onIsland direct : Bool) :
    let active := kept true direct ∧ onIsland = false ∧ date ≥ 20260101
    let first := min price 8216
    let second := min price 7898
    (active ∧ first ≠ second ↔ direct = false ∧ onIsland = false ∧ date ≥ 20260101 ∧ price > 7898) ∧
      second ≤ first ∧ first ≤ second + 318 := by
  dsimp only [kept]
  grind

--@ 428 430 | 会所跨70人边界调低表价，相同抵扣可能令一侧超额，日均71人一侧不容纳而70人一侧可容纳的区间为58.89至78.98美元左开右闭 | 限两档满表价，无岛县，合计支付读法，另条无效不波及表内两项，不设负支付和退款
theorem attendanceOffset (paid : Nat) (holding direct : Bool) :
    let active := kept holding direct
    (active ∧ (∃ n : Nat, n + paid = 7898) ∧ ¬(∃ n : Nat, n + paid = 5889)) ↔
      (holding = false ∨ direct = false) ∧ 5889 < paid ∧ paid ≤ 7898 := by
  have reachable (amount : Nat) : (∃ n : Nat, n + paid = amount) ↔ paid ≤ amount := by
    constructor
    · rintro ⟨n,h⟩; omega
    · exact fun h => ⟨amount - paid, Nat.sub_add_cancel h⟩
  dsimp only
  rw [reachable, reachable]
  grind

--@ 396 398 400 | 综合就业评估与培训的初付款相等且尾款不同，恰须评估总价为培训的两倍且非零，并且两项未随独立裁决一并停用 | 2026年7月起公购，排持续及过渡支持和公告改率，完成组件，放大百分之百比较确切比例。直击两项时零仅指本模型无该项
theorem employmentComponents (day intake training : Nat) (holding direct : Bool) :
    let active := kept holding direct ∧ day ≥ 20260701
    let evaluation := if active then 20*intake else 0
    let skills := if active then 40*training else 0
    let tailA := if active then 100*intake-evaluation else 0
    let tailB := if active then 100*training-skills else 0
    evaluation = skills ∧ tailA ≠ tailB ↔
      (holding = false ∨ direct = false) ∧ day ≥ 20260701 ∧ intake = 2*training ∧ 0 < training := by
  dsimp only [kept]
  split <;> grind

--@ 401 403 405 | 家庭寄养同胞安置总额需合并运行费和补贴，错用其中一项产生低估恰在可比价高于补贴 | 2026年7月起，给定合格服务与独立裁决范围，固定每名同胞日，单位美分，排特别调整及他款
theorem siblingPlacement (day price : Nat) (holding direct : Bool) :
    let active := day ≥ 20260701 ∧ kept holding direct
    let total := 1151 + 3774
    let correct := if active then min total price else 0
    let short := if active then min 3774 price else 0
    total = 4925 ∧ (short < correct ↔ day ≥ 20260701 ∧ (holding = false ∨ direct = false) ∧ price > 3774) ∧ correct - short ≤ 1151 := by
  dsimp only [kept]
  grind


--@ 416 418 420 456 458 460 506 508 510 | 家庭稳定与牵头机构海岛倍率相同，残障项目另用1.185。另条失效时仍保留三项，若逐一裁及本项，误套1.07的差额恰由残障项决定 | 取楠塔基特岛，2026年1月起共同服务日，均给定合格公购与比较基数，无其他调价。三章各有一项裁决，按千倍整数精度
theorem islandFactors (ymd family disability lead : Nat) (f d l : Bool) :
    let fam := ymd ≥ 20260101 ∧ kept true f
    let dis := ymd ≥ 20260101 ∧ kept true d
    let agency := ymd ≥ 20250701 ∧ kept true l
    let exactBill := (if fam then 1070*family else 0) + (if dis then 1185*disability else 0) +
                     (if agency then 1070*lead else 0)
    let uniformBill := 1070*((if fam then family else 0)+(if dis then disability else 0)+(if agency then lead else 0))
    (exactBill - uniformBill = if dis then 115*disability else 0) ∧
      (exactBill > uniformBill ↔ ymd ≥ 20260101 ∧ d = false ∧ 0 < disability) ∧
      (exactBill > 0 ↔ (ymd ≥ 20260101 ∧ f = false ∧ 0 < family) ∨
         (ymd ≥ 20260101 ∧ d = false ∧ 0 < disability) ∨ (ymd ≥ 20250701 ∧ l = false ∧ 0 < lead)) := by
  dsimp only [kept]
  split <;> split <;> split <;> grind

--@ 421 423 425 461 463 465 | 日间支持A档比D档高，居家基本支持正相反。两章各有独立裁决，四个对应档同时保留时才有反序 | 固定公购、授权、每档十五分钟表价，排比较价截断和调价。未声称两章档名具有同一功能含义
theorem intensityReversal (ymd : Nat) (dayHit homeHit : Bool) :
    let dayA := if ymd ≥ 20250701 ∧ kept true dayHit then 1649 else 0
    let dayD := if ymd ≥ 20250701 ∧ kept true dayHit then 576 else 0
    let homeA := if ymd ≥ 20260701 ∧ kept true homeHit then 1254 else 0
    let homeD := if ymd ≥ 20260701 ∧ kept true homeHit then 2303 else 0
    (dayD < dayA ∧ homeA < homeD) ↔ ymd ≥ 20260701 ∧ dayHit = false ∧ homeHit = false := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 431 433 435 | 老年服务中若合计外部款不高于核准价，误因另条失效去掉抵扣规定会高估政府负担，差额恰为外部款 | 仅取固定库和新版共同文句，限老龄事务机关客户及指定供应商、另有独立有效的基本费额。抵扣本身被裁无效则不走此途径
theorem elderNet (rate paid : Nat) (asap designated direct : Bool) (bound : paid ≤ rate) :
    let provider := asap = true ∨ designated = true
    let keptOffset := if provider ∧ kept true direct then rate-paid else rate
    (keptOffset < rate ↔ (asap = true ∨ designated = true) ∧ direct = false ∧ 0 < paid) ∧
      rate-keptOffset = if provider ∧ direct = false then paid else 0 := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 436 438 440 | 青年短期支持的一小时与两半小时表值相差一美分，不能由同一精确线性时价表示 | 2013财政年度起相应采购，2024年10月起，固定Direct Care III，另条无效，排折扣和调价。只比较费表，不许任择切分
theorem halfHourGap (day procurement slots : Nat) (direct : Bool) :
    let retained := day ≥ 20241001 ∧ procurement ≥ 2013 ∧ kept true direct
    let hours := if retained then slots*3849 else 0
    let half := if retained then 2*slots*1925 else 0
    half > hours ↔ direct = false ∧ day ≥ 20241001 ∧ procurement ≥ 2013 ∧ slots > 0 := by
  dsimp only [kept]
  split <;> grind


--@ 441 443 445 | 支持就业两种十五分钟表价恰为各自小时价四分之一。将小时价视为一个计费单位会在正受保护服务量下高估三倍差额 | 2025年7月起，按每名客户单位，排其他价限与调额，只比较表值，分别保留初始及持续服务
theorem supportedUnits (day ordinary ongoing : Nat) (hit1 hit2 : Bool) :
    let one := if day ≥ 20250701 ∧ kept true hit1 then ordinary else 0
    let two := if day ≥ 20250701 ∧ kept true hit2 then ongoing else 0
    let billed := one*2006 + two*1503
    let falseBill := one*8024 + two*6012
    falseBill = 4*billed ∧
      (billed < falseBill ↔ day ≥ 20250701 ∧ ((hit1 = false ∧ ordinary > 0) ∨ (hit2 = false ∧ ongoing > 0))) := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 446 448 450 | 长住单人场所中间档3.5升4的日费增幅与3升3.5完全相同，独立条款失效时差额仍为114.94美元 | 2026年7月起，按全职等值人数，比较价无截断，破折号未作零价。若直接击中计价则零仅指排除本路径
theorem residentialSlope (day : Nat) (direct : Bool) :
    let valid := day ≥ 20260701 ∧ kept true direct
    let fromThree := if valid then 95738 - 84244 else 0
    let fromHalf := if valid then 107232 - 95738 else 0
    fromThree = fromHalf ∧ (fromThree = 11494 ↔ day ≥ 20260701 ∧ direct = false) := by
  dsimp only [kept]
  split <;> grind

--@ 451 453 455 | 避难所九床到十床按床全入住的日额可上升，单人日额同时下降。需求未过九人则总额也下降 | 2025年7月起，按登记日计，每床至多一人，一日同需求满额表价，裁决不直接击中费表。需求模型仅为比较
theorem havenOccupancy (day n : Nat) (hit : Bool) :
    let valid := day ≥ 20250701 ∧ kept true hit
    let nine := if valid then min n 9 * 24879 else 0
    let ten := if valid then min n 10 * 22487 else 0
    (nine < ten ↔ day ≥ 20250701 ∧ hit = false ∧ n ≥ 10) ∧
      (ten < nine ↔ day ≥ 20250701 ∧ hit = false ∧ 0 < n ∧ n ≤ 9) := by
  dsimp only [kept]
  split <;> grind

--@ 466 468 470 | 团体代表收款人三个强度档，先升中档和再升高档的增量不等，取同一较低比较价后差异符号反转点为126.69美元 | 2026年7月起同人月、各自合格反事实，给定核价，另条无效不连带，各档共同去留
theorem payeeIncrements (day price : Nat) (hit : Bool) :
    let applies := day ≥ 20260701 ∧ kept true hit
    let entered := if applies then price else 0
    let first := min entered 9899 - min entered 7129
    let nextStep := min entered 22662 - min entered 9899
    (first < nextStep ↔ day ≥ 20260701 ∧ hit = false ∧ price > 12669) ∧
      (nextStep < first ↔ day ≥ 20260701 ∧ hit = false ∧ price > 7129 ∧ price < 12669) := by
  dsimp only [kept]
  split <;> grind

--@ 471 473 475 | 年轻家长支持项目入组与结果完成两款分别受保护。若比较价相同，导致结果完成价更高的组合可精确刻画 | 2026年7月起按美元，固定完成条件，排特别调整。零代表不在剩余范围，不断定能否合报
theorem youngParentSteps (day cap : Nat) (entryHit exitHit : Bool) :
    let initial := if day ≥ 20260701 ∧ kept true entryHit then min cap 4871 else 0
    let outcome := if day ≥ 20260701 ∧ kept true exitHit then min cap 5005 else 0
    initial < outcome ↔ day ≥ 20260701 ∧ exitHit = false ∧ (4871 < cap ∨ (entryHit = true ∧ 0 < cap)) := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 476 478 480 | 成年社区精神健康项目即使有综合团队价目，住在强化集体生活场所者仍被另款排除；误随他款删除排除时改变哪些结果 | 2026年7月起，表价指定两档之一，无调整，给定仅无效裁决的范围，不推实际个案合规与否
theorem protectedExclusion (day : Nat) (intensive exclusionHit priceHit : Bool) :
    let price := day ≥ 20260701 ∧ kept true priceHit
    let excluded := intensive = true ∧ kept true exclusionHit
    let proper := price ∧ ¬excluded
    (price ∧ ¬proper) ↔ day ≥ 20260701 ∧ priceHit = false ∧ exclusionHit = false ∧ intensive = true := by
  dsimp only [kept]
  grind

--@ 481 483 485 486 488 490 | 青年替代羁押A、B、C三档总额超过听障独立生活第一区月额，删掉A档仍高，直击B或C任一即不足 | 2025年7月起，固定各一份公购月单位，直击听障项目不比较；合计仅用于预算对照，排价限、额外调整
theorem fundingBundle (day : Nat) (a b c region : Bool) :
    let choices := (if kept true a then 13981 else 0)+(if kept true b then 24117 else 0)+(if kept true c then 30759 else 0)
    let contrast := day ≥ 20250701 ∧ kept true region ∧ choices > 54660
    contrast ↔ day ≥ 20250701 ∧ region = false ∧ b = false ∧ c = false := by
  dsimp only [kept]
  split <;> split <;> split <;> grind


--@ 491 493 495 | 家暴服务同样两个单位，分别签两份仅一单位合同和签一份两单位合同，差额为每单位基价的24%。另条失效不消去该差异 | 2025年7月起同一6(a)服务，两种独立反事实，合法采购与表价、无其他调价给定，不推允许拆单，按百倍精度
theorem contractSize (ymd basePrice : Nat) (direct : Bool) :
    let covered := ymd ≥ 20250701 ∧ kept true direct
    let splitTotal := if covered then 2*118*basePrice else 0
    let combined := if covered then 2*106*basePrice else 0
    (splitTotal > combined ↔ ymd ≥ 20250701 ∧ direct = false ∧ basePrice > 0) ∧
    (splitTotal > combined → splitTotal-combined = 24*basePrice) := by
  dsimp only [kept]
  split <;> grind

--@ 493 495 | 家暴社区服务每月四分之一直接照护全职单位。两份单单位与一份双单位的名义总差额精确为590.88美元 | 两个单位相同且1.18、1.06倍均适用，分别仅裁及其中一档的对照不以零额替代实际付款
theorem communityOutlay (oneHit twoHit : Bool) :
    let single := if kept true oneHit then 2462*118*2 else 0
    let pair := if kept true twoHit then 2462*106*2 else 0
    single = pair + 59088 ↔ oneHit = false ∧ twoHit = false := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 496 498 500 501 503 505 | 流动喘息日费夹在两份常规PACT50与两份法医PACT的名义登记日额之间。任一比较所需价目受直接裁判影响则夹逼不成立 | 2025年7月起各独立适格项目，按满表价比较。失效项从比较中剔除，不推两个项目可替代
theorem mobileBracket (day : Nat) (standardHit forensicHit mobileHit : Bool) :
    let standard := if kept true standardHit then 2*7241 else 0
    let forensic := if kept true forensicHit then 2*9826 else 0
    let mobile := if kept true mobileHit then 16961 else 0
    (day ≥ 20250701 ∧ standard > 0 ∧ standard < mobile ∧ mobile < forensic) ↔
      day ≥ 20250701 ∧ standardHit = false ∧ forensicHit = false ∧ mobileHit = false := by
  dsimp only [kept]
  split <;> split <;> split <;> grind

--@ 527 529 531 | 儿童福利强化家庭与家庭成员残障两项和，超过治疗与一般家庭两项和26.40美元，独立条款失效后关系仍在 | 2025年1月起公购，四项日费对应不同个案，不含折扣和抵扣。假设裁决可及一对独立项目，不推可合并申领
theorem childWelfare (day : Nat) (first second : Bool) :
    let lhs := if day ≥ 20250101 ∧ kept true first then 13535+16668 else 0
    let rhs := if day ≥ 20250101 ∧ kept true second then 18428+9135 else 0
    lhs = rhs + 2640 ↔ day ≥ 20250101 ∧ first = false ∧ second = false := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 406 408 410 413 415 | 在家庭安置和青年稳定两例分别发生局部裁判时，整章误关与逐项保留在净付资格上的差异精确出现于未被直接裁及且可相容的案件 | 两份相互独立的同额抽象账单，他款不超过核价。前者严格净额，后者有明示抵扣例外，比较支付路径存在性
theorem retainedPayment (date rate paid : Nat) (invalid firstHit secondHit : Bool) (bound : paid ≤ rate) :
    let shelter := date ≥ 20260701 ∧ kept invalid firstHit ∧ rate-paid = rate
    let narrow := date ≥ 20260701 ∧ invalid = false ∧ rate-paid = rate
    let youth := kept invalid secondHit ∧ rate-paid+paid = rate
    let broadHalt := invalid = false ∧ rate-paid+paid = rate
    (shelter ∧ ¬narrow ↔ invalid = true ∧ firstHit = false ∧ date ≥ 20260701 ∧ paid = 0) ∧
    (youth ∧ ¬broadHalt ↔ invalid = true ∧ secondHit = false) := by
  dsimp only [kept]
  grind


--@ 73 86 88 | 护理机构特定成本调节增量用途期待与全款用途要求分开，直接承包排除也不能随其他条款无效而消失 | 仅比较存档各版共有表述，限公费或工伤护理居民，考察规章中期待的对象范围，不推违反期待的法律责任
theorem capacityExpectation (contract linked held hit : Bool) (total increase : Nat) (h : increase ≤ total) :
    let all := if contract = false ∧ kept held hit then total else 0
    let targeted := if contract = false ∧ kept held hit ∧ linked = true then increase else 0
    targeted ≤ all ∧
    (targeted < all ↔ contract = false ∧ (held = false ∨ hit = false) ∧
      (increase < total ∨ (linked = false ∧ 0 < total))) := by
  dsimp only [kept]
  split <;> split <;> grind

--@ 151 160 276 281 | 2026年3月起团队评估一般章排除社区健康中心并指304。纵使304独立失效，330的明示排除不能自动填补 | 限公购、社区中心与普通非排除机构二选一，无其他特别口径，明示去留实时看各章独立裁决，空缺仅指两条费率路径
theorem teamRouting (date : Nat) (center hit304 hit330 : Bool) (service : date ≥ 20260301) :
    let localRate := center = true ∧ kept true hit304 ∧ date ≥ 20230101
    let general := center = false ∧ kept true hit330 ∧ date ≥ 20260301
    ¬(localRate ∧ general) ∧
      (¬(localRate ∨ general) ↔ (center = true ∧ hit304 = true) ∨ (center = false ∧ hit330 = true)) := by
  dsimp only [kept]
  grind

--@ 161 165 166 170 171 175 | 心理急诊、门诊精神健康与精神日间治疗分属三条时线。共同服务日和失效范围确定三项同时进入的最早边界 | 三类独立适格项目，日间治疗不混进306，假设每卷各有另一局部失效。仅费率入口，不是授权
theorem behavioralStart (day : Nat) (hit305 hit306 hit307 : Bool) :
    let crisis := kept true hit305 ∧ day ≥ 20250815
    let outpatient := kept true hit306 ∧ day ≥ 20250901
    let psychDay := kept true hit307 ∧ day ≥ 20260313
    (crisis ∧ outpatient ∧ psychDay ↔ day ≥ 20260313 ∧ hit305 = false ∧ hit306 = false ∧ hit307 = false) ∧
    (crisis ∧ ¬outpatient ∧ hit306 = false ↔ hit305 = false ∧ hit306 = false ∧ day ≥ 20250815 ∧ day < 20250901) := by
  dsimp only [kept]
  grind (splits := 16)

--@ 176 180 188 192 | 个人照护计划和成人日间健康项目均延及工伤；前者另分过渡生活计划。将两者同套工伤排除时发生遗漏的条件 | 仅工伤费率入口，PCA已满足309.03服务日，另条无效时比较本款是否保留，排其他付款安排
theorem attendantAndDay (day : Nat) (transitional pcaHit adultHit : Bool) :
    let pca := kept true pcaHit ∧ transitional = false
    let adult := kept true adultHit ∧ day ≥ 20250701
    (¬(pca ∨ adult) ↔ (transitional = true ∨ pcaHit = true) ∧ (adultHit = true ∨ day < 20250701)) ∧
    (adult ∧ ¬pca ∧ pcaHit = false → transitional = true) := by
  dsimp only [kept]
  grind

--@ 193 197 198 202 | 同日启用的计划生育和流产绝育费率，机构与门诊场所各有要求。改为共用任一场所会错误放行的组合精确可分 | 固定同日两项适格公助服务，排个别日期，分别审保留范围。场所资格允许交叠，不断言机构不能兼具
theorem reproductiveSettings (ymd : Nat) (agency clinic firstHit secondHit : Bool) :
    let family := kept true firstHit ∧ ymd ≥ 20250501
    let other := kept true secondHit ∧ ymd ≥ 20250501
    let pair := (family ∧ agency = true) ∧ (other ∧ clinic = true)
    let joint := family ∧ other ∧ (agency = true ∨ clinic = true)
    joint ∧ ¬pair ↔ ymd ≥ 20250501 ∧ firstHit = false ∧ secondHit = false ∧ agency ≠ clinic := by
  dsimp only [kept]
  grind

--@ 204 208 290 294 | 视力材料覆盖工伤，定制假肢矫形费率不含工伤。以后者排除覆盖前者或反向一律放开产生两类独立偏差 | 两项各已满足提供者和项目要求，取一般起始日，公助或工伤二选一，直接裁及本条件则不按该路径评价
theorem materialScope (day : Nat) (workers eyeHit deviceHit : Bool) :
    let eye := kept true eyeHit ∧ day ≥ 20250214
    let device := kept true deviceHit ∧ day ≥ 20260701
    let overDenied := eye ∧ ¬(eye ∧ workers = false)
    let overGranted := device ∧ ¬(device ∧ workers = false)
    (overDenied ∧ overGranted ↔ workers = true ∧ eyeHit = false ∧ deviceHit = false ∧ day ≥ 20260701) ∧
    (overDenied ∧ ¬overGranted ↔ workers = true ∧ eyeHit = false ∧ day ≥ 20250214 ∧
        (deviceHit = true ∨ day < 20260701)) := by
  dsimp only [kept]
  grind

--@ 209 214 215 219 220 224 6019 6026 | 手术一般医疗放射三卷均转引工伤非医院收费章；目标章失去适用时，三卷排除不因此退出，误回退产生的路径数由剩余各项决定 | 工伤、非医院且假定目标表有对应服务，三项均在各自期间。只核定位路径，40章按存档版，不认定其今日取代关系
theorem workersFallback (surgery medicine imaging target : Bool) :
    let transfer := kept true target
    let fallback := if transfer then 0 else
      (if kept true surgery then 1 else 0) + (if kept true medicine then 1 else 0) + (if kept true imaging then 1 else 0)
    (fallback = 3 ↔ target = true ∧ surgery = false ∧ medicine = false ∧ imaging = false) ∧
      (fallback = 0 ↔ target = false ∨ (surgery = true ∧ medicine = true ∧ imaging = true)) := by
  dsimp only [kept]
  split <;> grind


--@ 225 229 364 368 | 分娩支持的一般地点中立与独立分娩中心的设施部分不能合并套用低风险及中心限制。误加门槛的排除范围可精确界定 | 公费个案、各自适格，通常服务日、给定无其他限制。按两卷直接打击情况对照，不推某个案可同时支付
theorem birthSites (day : Nat) (center lowRisk doulaHit facilityHit : Bool) :
    let doula := kept true doulaHit ∧ day ≥ 20231208
    let facility := kept true facilityHit ∧ day ≥ 20260213 ∧ center = true ∧ lowRisk = true
    let wrong := doula ∧ facility
    doula ∧ ¬wrong ↔ day ≥ 20231208 ∧ doulaHit = false ∧
      (day < 20260213 ∨ facilityHit = true ∨ center = false ∨ lowRisk = false) := by
  dsimp only [kept]
  grind

--@ 237 239 241 | 无家可归医疗喘息住宅表的计划和非计划离开日单价相同；在总日数固定时，另条失效不破坏分类不变性，直击其中一档才可能改变 | 2025年1月3日起，假定日数合格且不重复，以分计。零表示未被本模型保留的表项，不推离开即获准
theorem respiteMix (day planned unplanned : Nat) (plannedHit otherHit : Bool) :
    let p := if day ≥ 20250103 ∧ kept true plannedHit then 25544 else 0
    let u := if day ≥ 20250103 ∧ kept true otherHit then 25544 else 0
    let mixed := p*planned + u*unplanned
    mixed ≠ p*(planned+unplanned) ↔ day ≥ 20250103 ∧ plannedHit ≠ otherHit ∧ 0 < unplanned := by
  dsimp only [kept]
  split <;> split <;> simp_all <;> grind

--@ 261 262 268 | 救护车定义容纳飞机和船舶并不使工伤扩展覆盖所有运输；仅据定义扩张正好在非地面边界发生差异 | 一项受规章约束的公助或工伤服务，仅核327.01明确延伸，排特别规定与其他支付路径
theorem transportMode (day : Nat) (workers ground hit : Bool) :
    let listed := day ≥ 20250926 ∧ kept true hit
    let limited := listed ∧ (workers = false ∨ ground = true)
    listed ∧ ¬limited ↔ hit = false ∧ day ≥ 20250926 ∧ workers = true ∧ ground = false := by
  dsimp only [kept]
  grind

--@ 269 275 304 309 354 358 | 儿童门诊行为服务的心理测试须转329筛查，测试及康复两条普通路径均排工伤，错忽略后者的影响取决于两章各自保留 | 限2025年9月起，心理测试与康复两项目预先分类。352是转介条而非重复给付，未判工伤章是否另付
theorem testingAndRestore (workers hit352 hit329 hit339 : Bool) :
    let redirected := kept true hit352 ∧ kept true hit329
    let restorative := kept true hit339
    let rough := redirected ∨ restorative
    let filtered := (redirected ∧ workers = false) ∨ (restorative ∧ workers = false)
    rough ∧ ¬filtered ↔ workers = true ∧ ((hit352 = false ∧ hit329 = false) ∨ hit339 = false) := by
  dsimp only [kept]
  grind

--@ 286 289 | 非处方药费率在可用最高成本加调剂费、实际进价加费与惯常价之间取低。可分裁判只及最高成本项时，严格抬高结果的边界为两个同时严格不等式 | 假设最高成本原来存在且其比较支可独立分割，其他款适用、无额外裁决。仅核费率不核资格
theorem drugComparator (ceiling cost fee usual : Nat) (hit : Bool) :
    let rest := min (cost+fee) usual
    let normal := min (ceiling+fee) rest
    let changed := if kept true hit then normal else rest
    normal < changed ↔ hit = true ∧ ceiling < cost ∧ ceiling+fee < usual := by
  dsimp only [kept]
  split <;> grind

--@ 315 317 321 | 临时护理机构普通时薪与节日上限之差恰好是超过区价但不超过其一点五倍。直击节日项和另条失效不可混同 | 给定合格机构、2021年10月起、地点最高时薪和节日约定，不含其他特殊班次及补偿。问两条上限同时可比较时的差异
theorem holidayOnly (day fee cap : Nat) (registered hit : Bool) :
    let ordinary := fee ≤ cap
    let holiday := day ≥ 20211001 ∧ registered = true ∧ kept true hit ∧ 2*fee ≤ 3*cap
    holiday ∧ ¬ordinary ↔ day ≥ 20211001 ∧ registered = true ∧ hit = false ∧
      cap < fee ∧ 2*(fee-cap) ≤ cap := by
  dsimp only [kept]
  grind

--@ 337 341 376 | 早期干预的特殊服务不适用一般章。直接从一般章改套应用行为分析的较低费率，只有给定交叉指向成立才有意义 | 固定349.01明列的358专门服务和适用日，目标章独立有效。比较假设表价与通常价，直接失效只表示转介路径不计
theorem specialtyRoute (special hit : Bool) (ordinary fee : Nat) :
    let linked := kept true hit ∧ special = true
    let cut := if linked then fee - min ordinary fee else 0
    (0 < cut ↔ hit = false ∧ special = true ∧ ordinary < fee) ∧ cut ≤ fee := by
  dsimp only [kept]
  split <;> grind


--@ 342 345 348 384 390 | 上门普通护理表第31日价格下调，但持续专业护理应转361，后者被直接裁及不让前者取代 | 2026年10月9日后，公助合格服务，普通RN固定账价，比较第30与31日表值，独立裁决只审两条路径
theorem nursingDay (charge : Nat) (continuous homeHit skilledHit : Bool) :
    let ordinary := continuous = false ∧ kept true homeHit
    let specialty := continuous = true ∧ kept true skilledHit
    let early := if ordinary then min charge 10788 else 0
    let later := if ordinary then min charge 8743 else 0
    (later < early ↔ continuous = false ∧ homeHit = false ∧ 8743 < charge) ∧
      (continuous = true → (¬ordinary ∧ (¬specialty ↔ skilledHit = true))) := by
  dsimp only [kept]
  split <;> grind

--@ 359 361 363 | 353章临床医生方案和初级保健ACO不能将参保条件按日期或医生任一匹配，误用月内参保会令十美元加项错开 | 取整条其他规定无效，只用剩余条款保护，不把临床医生当然当作社区服务机构。相同合格就诊，参保记录标识同一医生
theorem enrolledOnService (hitPCC hitACO memberPCC memberACO : Bool)
    (someDate serviceDate : Nat) (aco : Bool) :
    let program := if aco then kept true hitACO ∧ memberACO = true else kept true hitPCC ∧ memberPCC = true
    let paid := if program ∧ someDate = serviceDate then 10 else 0
    let monthly := if program then 10 else 0
    monthly-paid = 10 ↔ someDate ≠ serviceDate ∧
      ((aco = true ∧ hitACO = false ∧ memberACO = true) ∨
       (aco = false ∧ hitPCC = false ∧ memberPCC = true)) := by
  cases aco <;> simp [kept] <;> split <;> split <;> grind

--@ 391 395 511 515 516 521 | 工伤三类明示费率入口分别起算。社区支持、成瘾医疗服务及应急章的指定服务全部有路，少不了政府支付条件及三章各自保留 | 工伤适格提供者，默认日期，446只看03(5)明文部分，另条失效与直击本款分开，未将其余服务一律排除
theorem workersThree (day : Nat) (programHit treatmentHit emergencyHit government : Bool) :
    let community := kept true programHit ∧ day ≥ 20250401
    let addiction := kept true treatmentHit ∧ day ≥ 20250328
    let emergency := kept true emergencyHit ∧ day ≥ 20260911 ∧ government = true
    community ∧ addiction ∧ emergency ↔ day ≥ 20260911 ∧ government = true ∧
      programHit = false ∧ treatmentHit = false ∧ emergencyHit = false := by
  dsimp only [kept]
  grind (splits := 20)

--@ 566 567 571 573 | 卫生安全网付款规定的局部失效不及另一章的反歧视义务。即使保留614章付款路径，纸面政策中立也不能单独排除执行歧视 | 仅限社区卫生中心对财务资料核验中的残障歧视，主管认定事实输入。申报合格、无后续扣留，非对补助或诉权的自动认定
theorem policyAndPractice (day gross share : Nat) (policyBias implementationBias hit : Bool) :
    let pathway := day ≥ 20251001 ∧ kept true hit ∧ gross > share
    let writtenOnly := pathway ∧ policyBias = false
    let complies := pathway ∧ policyBias = false ∧ implementationBias = false
    writtenOnly ∧ ¬complies ↔ day ≥ 20251001 ∧ hit = false ∧ share < gross ∧
       policyBias = false ∧ implementationBias = true := by
  dsimp only [kept]
  grind

--@ 5982 5993 | 慢性病康复医院收费中，直接合同、管理式医疗和住院条件同时具备才落入指定排除。不能因另条无效扩为任一合同 | 按历史卷，限所指医保住院与非住院情形，排其他医院分类，直接合同对象为医疗援助部门
theorem managedException (contract managed inpatient hit : Bool) :
    let focused := kept true hit ∧ ¬(contract = true ∧ managed = true ∧ inpatient = true)
    let broad := kept true hit ∧ contract = false
    focused ∧ ¬broad ↔ hit = false ∧ contract = true ∧ (managed = false ∨ inpatient = false) := by
  dsimp only [kept]
  grind

--@ 6013 6018 6019 6026 | 工伤医疗费即使三方改价也不能仅因此向病人追收。医院与非医院章各有剩余条款，任一保护受直接打击不自动改变另一类 | 取两份2009年旧卷共同限制，受伤雇员、已定可赔、本人承担与否。模型只测明文禁止，未判协议本身是否有效
theorem priceNotLiability (hospital agreed hitHosp hitNon : Bool) :
    let protectedPath := if hospital then kept true hitHosp else kept true hitNon
    let withoutAgreement := protectedPath ∧ agreed = false
    protectedPath ∧ ¬withoutAgreement ↔ agreed = true ∧
      ((hospital = true ∧ hitHosp = false) ∨ (hospital = false ∧ hitNon = false)) := by
  cases hospital <;> simp [kept] <;> grind


--@ 589 590 591 | 儿童照护规章同时适用于持许可证和取得批准的项目，残障定义含当前受限、既往记录、被视为受限。两项误缩的漏查集合恰可分解为互不重叠两类 | 固定存档版、无特别释义，儿童家庭服务，所指差别待遇因法定事由发生作为给定事实。只比审查范围
theorem childcareBlindSpot (licensed approved actual record regarded : Bool) :
    let status := actual = true ∨ record = true ∨ regarded = true
    let broad := (licensed = true ∨ approved = true) ∧ status
    let narrow := licensed = true ∧ actual = true
    let programOmitted := licensed = false ∧ approved = true ∧ status
    let statusOmitted := licensed = true ∧ actual = false ∧ (record = true ∨ regarded = true)
    (broad ∧ ¬narrow ↔ programOmitted ∨ statusOmitted) ∧ ¬(programOmitted ∧ statusOmitted) := by
  dsimp only
  grind

--@ 589 590 591 | 只保留残障记录和被视为残障两支，已排除实际受限时，误把或写成并会恰漏掉两个单独成立的事实组合 | 持许可证或批准项目，差别待遇因相关身份发生作为同一前提，仅以假想错误编码作对照，不主张出现真实误码
theorem independentGrounds (licensed approved record regarded : Bool) :
    let covered := licensed = true ∨ approved = true
    let review := covered ∧ (record = true ∨ regarded = true)
    let conjunctive := covered ∧ record = true ∧ regarded = true
    (review ∧ ¬conjunctive ↔ covered ∧ record ≠ regarded) ∧ (conjunctive → review) := by
  dsimp only
  grind

--@ 589 590 591 | 项目书面目的中的无歧视声明和实际服务禁令独立，单查声明不能排除实际歧视，未要求该声明时不能仅因缺少声明而拒绝 | 审已获批准项目在1.03(1)两项要求下的符合性，其他公示或救济条款不作结论
theorem posterAndPractice (required statement discriminates : Bool) :
    let paper := required = false ∨ statement = true
    let complies := paper ∧ discriminates = false
    (paper ∧ ¬complies ↔ discriminates = true ∧ (required = false ∨ statement = true)) ∧
      (complies ∧ statement = false ↔ required = false ∧ statement = false ∧ discriminates = false) := by
  dsimp only
  grind

--@ 4829 4852 | SNAP标准公用事业津贴按获批方法上调，扣除额仍可不变。前后相同恰在原已封顶或调后仍未过收入一半 | 固定适用同一类标准、一户非免上限且有正上限、收入与其他开支不变，按两倍精确值计算，不指实际金额或舍入
theorem utilityUpdate (shelter income old updated cap : Nat) (raise : old < updated) (positive : 0 < cap) :
    let former := min (2*cap) (2*(shelter+old) - income)
    let revised := min (2*cap) (2*(shelter+updated) - income)
    former ≤ revised ∧
      (former = revised ↔ income + 2*cap ≤ 2*(shelter+old) ∨ 2*(shelter+updated) ≤ income) := by
  dsimp only
  omega

--@ 4986 5001 5002 | 州内普遍可得不豁免类别、财务与所需证明。增设地区筛查只会改变已过三项且居地被排除的人 | 只核TAFDC或EAEDC申请人，州内且其余资格给定。地区条件是反事实，不假定实际限制或已获款
theorem regionalFilter (category means documents area : Bool) :
    let eligible := category = true ∧ means = true ∧ documents = true
    let localOnly := eligible ∧ area = true
    (eligible ∧ ¬localOnly ↔ area = false ∧ category = true ∧ means = true ∧ documents = true) ∧
      (documents = false → (eligible ↔ localOnly)) := by
  dsimp only
  grind

--@ 5001 5003 | 同来源工资月变化低于一百美元免报，正好一百仍看月内是否已报。将免报上界写成含等只在特定十日后出现迟报差异 | 当月单次增加可影响资格或金额，按美分，经过完整历日，未跨月，另一次同源报告标志已给。只看迟报，不核制裁
theorem earnedChange (cents elapsed : Nat) (already : Bool) :
    let late := already = false ∧ ¬(cents < 10000) ∧ 10 < elapsed
    let wrong := already = false ∧ ¬(cents ≤ 10000) ∧ 10 < elapsed
    ¬(late ↔ wrong) ↔ already = false ∧ cents = 10000 ∧ elapsed ≥ 11 := by
  dsimp only
  grind

--@ 5537 | 修订和换页以变动实际施行为触发。仅有待定变动不能以此要求换页，清单另依需要更新 | 110章付印时的过渡安排，待定与实施互斥；清单更新和换页为不同作业，不推目前行政时限
theorem replacementPages (pending inForce listNeedsUpdate : Bool)
    (exclusive : inForce = true → pending = false) :
    let revise := inForce = true
    let changeList := listNeedsUpdate = true
    let premature := pending = true ∨ revise
    (premature ∧ ¬revise ↔ pending = true) ∧
      ((premature ∨ changeList) ∧ ¬(revise ∨ changeList) ↔ pending = true ∧ listNeedsUpdate = false) := by
  dsimp only
  grind

--@ 6271 6272 19642 | 残障人士保护委员会登记资料不因一般查阅而公开。对非本人披露，审查在职或拟任且确有必要与另有法律依据属于独立出口 | 限19C第15(e)款，排(c)，仅审法定必要条件。内部授权、具体规章、隐私与程序仍需另审，不推出当然披露
theorem registryChannels (current future necessary otherwiseLaw ordinaryRequest : Bool) :
    let employment := (current = true ∨ future = true) ∧ necessary = true
    let possible := employment ∨ otherwiseLaw = true
    let loose := possible ∨ ordinaryRequest = true
    (loose ∧ ¬possible ↔ ordinaryRequest = true ∧ otherwiseLaw = false ∧
       (necessary = false ∨ (current = false ∧ future = false))) ∧
    (possible ∧ ¬employment ↔ otherwiseLaw = true ∧ ¬employment) := by
  dsimp only
  grind

--@ 7071 7254 6688 7460 | 足病和医师两卷都转药房章，跨州药品即使满足一般四类地理条件，也需成员暂在州外。误忽略这一条件会同时影响两类处方 | 美国另一州由合格药房发药，两名处方主体均适格，急需、返州风险、惯例或机关基于医嘱判断已各自认定，其他条件给定
theorem pharmacyTravel (emergency danger practice determination temporary : Bool) :
    let generic := emergency = true ∨ danger = true ∨ practice = true ∨ determination = true
    let podiatry := temporary = true ∧ generic
    let physician := generic ∧ temporary = true
    (podiatry ↔ physician) ∧
      (generic ∧ ¬podiatry ∧ ¬physician ↔ temporary = false ∧
         (emergency = true ∨ danger = true ∨ practice = true ∨ determination = true)) := by
  dsimp only
  grind


--@ 5303 5304 5344 5345 | 职业康复结案中，就业后服务虽计入一般服务定义，却不阻断就业成果路径。错误要求一切服务消失仅在仍需此类服务而无其他服务时漏判 | 默认释义适用，7.02末句按3.01一般例外理解。给定计划有贡献、本人及辅导员同意且稳定、无其他结案分支，仅核90日及余需
theorem postEmployment (days : Nat) (post other differingMeaning : Bool) :
    let defaultApplies := differingMeaning = false
    let timing := days ≥ 90
    let service := post = true ∨ other = true
    let literal := defaultApplies ∧ timing ∧ other = false
    let strict := defaultApplies ∧ timing ∧ ¬service
    literal ∧ ¬strict ↔ differingMeaning = false ∧ days ≥ 90 ∧ post = true ∧ other = false := by
  dsimp only
  grind

--@ 5303 5347 5348 5349 5350 | 对已选延伸就业者，停止新转介与旧参加者可继续并存，整合就业说明义务也不受新转介日限制。把拒收新转介外推会误挡旧参加者 | 判断日2008年2月起，已在册且据8.05作出知情选择，默认术语适用，另有定义则不作本项判断。未据本例认定已达成康复成果
theorem employmentContinuity (enrolled observation : Nat) (different chosen : Bool)
    (cutoff : observation ≥ 20080201) :
    let established := different = false ∧ enrolled < 20080201
    let explain := different = false ∧ chosen = true
    let acceptsNew := observation < 20080201
    let collapse := established ∧ acceptsNew
    (established ∧ explain ∧ ¬collapse ↔ enrolled < 20080201 ∧ different = false ∧ chosen = true) ∧
      (established → enrolled < observation) := by
  dsimp only
  grind

--@ 5303 5304 5344 5345 5347 5350 | 两章再写定义转引何时冗余。若明文例外和语境例外均被保留，复述通则不改变结果。忽略例外能同时误触90日路径与介绍就业选择的路径 | 比较引入3章默认义的覆盖条件，采用同一术语和语境例外假设，仅作合成对照，不要求同人同时处在两程序
theorem repeatedGloss (days : Nat) (special context nonPost informed : Bool) :
    let fallback := special = false ∧ context = false
    let repeated := fallback ∧ context = false
    let employment := days ≥ 90 ∧ nonPost = false
    let info := informed = true
    ((employment ∧ fallback) ↔ (employment ∧ repeated)) ∧
      ((info ∧ fallback) ↔ (info ∧ repeated)) ∧
      (employment ∧ info ∧ ¬(employment ∧ repeated) ∧ ¬(info ∧ repeated) ↔
        days ≥ 90 ∧ nonPost = false ∧ informed = true ∧ (special = true ∨ context = true)) := by
  dsimp only
  grind

--@ 408 410 413 415 | 给定同一批准总额，增设413式例外何时完全不改变净额解集。在比较双方均保留时恰为抵扣为零 | 裁决假设各一项，比较仅扣抵例外有别的两个规范片段，均有明确有效总价，金额以非负整数表示，不推现实办案做法
theorem unchangedOnAllTenders (charge paid : Nat) (hit412 hit413 : Bool) (bound : paid ≤ charge) :
    let strict (p : Nat) := kept true hit412 ∧ p + paid = charge ∧ p = charge
    let withException (p : Nat) := kept true hit413 ∧ p + paid = charge ∧ (p = charge ∨ 0 < paid)
    (∀ p, strict p ↔ withException p) ↔
      (paid = 0 ∧ hit412 = hit413) ∨ (0 < paid ∧ hit413 = true) := by
  dsimp only [kept]
  constructor
  · intro h
    specialize h (charge - paid)
    grind
  · intro h p
    grind


--@ 5144 5146 5147 6709 6710 | 同一现金救助申请人还申请SNAP并另有医疗交通需求，前者由过渡援助部门经办，后者由MassHealth提供。错把交通批准当成受理SNAP前置条件造成遗漏的精确情形 | 申请意愿已询问，仅核适当处理申请的义务与交通覆盖和授权必要条件，公共交通例外，其他特殊交通规则给定。不推可实际付款或应批食品补助
theorem splitBenefits (wantsSNAP transportCovered visitCovered publicMode authorized : Bool) :
    let dta := wantsSNAP = true
    let health := transportCovered = true ∧ visitCovered = true ∧ (publicMode = true ∨ authorized = true)
    let merged := dta ∧ health
    dta ∧ ¬merged ↔ wantsSNAP = true ∧
      (transportCovered = false ∨ visitCovered = false ∨ (publicMode = false ∧ authorized = false)) := by
  dsimp only
  grind

--@ 5144 6709 6710 | 医疗交通的公共交通例外只豁免本项授权，不能消除交通服务和目的医疗服务的双重覆盖要求 | 限MassHealth医疗交通的必要门槛，排其他限制；误加授权对两种覆盖缺一的个案不改变本项结果
theorem publicTripAuthorization (trip visit transit authorized : Bool) :
    let text := trip = true ∧ visit = true ∧ (transit = true ∨ authorized = true)
    let tooStrict := trip = true ∧ visit = true ∧ authorized = true
    (text ↔ tooStrict) ↔ trip = false ∨ visit = false ∨ transit = false ∨ authorized = true := by
  dsimp only
  grind

--@ 72 | 同一旧版总额即使分配守恒，误用全体居民日也可能重新分配，只有两种居民日按机构同比时份额不变 | 2023报告、他户合计为第二块，公费合计正，非公费允许零，交叉乘积精确比较
theorem fullPopulation (a b extraA extraB : Nat) (positive : 0 < a+b) :
    0 < a+b+extraA+extraB ∧
    (pool a * (a+b+extraA+extraB) = pool (a+extraA) * (a+b) ↔ a*extraB = b*extraA) := by
  refine ⟨by omega, ?_⟩
  have l : pool a * (a+b+extraA+extraB) = pool a * (a+b+extraA) + 4000000 * (a*extraB) := by
    unfold pool
    rw [Nat.mul_add (4000000*a), Nat.mul_assoc 4000000 a extraB]
  have r : pool (a+extraA) * (a+b) = pool a * (a+b+extraA) + 4000000 * (b*extraA) := by
    unfold pool
    simp only [Nat.mul_add, Nat.add_mul, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    ac_rfl
  rw [l,r]
  omega


--@ 5237 5239 5242 5243 | 康复项目申请人或在服合资格者的书面申请，调解请求本身不撤销听证期限。把第60日当天达成协议也作事前例外，会漏掉边界案 | 原卷正文标题101按同页目录1.01定位，日数为中央实收后经过日。无非正式和解，无其他延期，协议为实达，问是否仍受本项原期限约束
theorem mediationSixtieth (applicant served agreed extended : Bool) (elapsed : Nat) :
    let scope := applicant = true ∨ served = true
    let due := scope ∧ extended = false ∧ ¬(agreed = true ∧ elapsed < 60)
    let missing := scope ∧ extended = false ∧ ¬(agreed = true ∧ elapsed ≤ 60)
    due ∧ ¬missing ↔ (applicant = true ∨ served = true) ∧ extended = false ∧ agreed = true ∧ elapsed = 60 := by
  dsimp only
  grind

--@ 5237 5239 5242 5243 | 同一申诉既请求听证又选择调解，实际收件日晚于寄出日时，错误从寄出日起算将提前触发逾期 | 限书面署名的适格申请人或在服合资格者，无实际和解、无延期，已过的完整日数，调解不自行停钟
theorem receiptNotDispatch (applicant served selected : Bool) (postalDelay afterReceipt : Nat) :
    let scope := applicant = true ∨ served = true
    let late := scope ∧ afterReceipt > 60
    let mistaken := scope ∧ selected = true ∧ afterReceipt+postalDelay > 60
    mistaken ∧ ¬late ↔ (applicant = true ∨ served = true) ∧ selected = true ∧
       afterReceipt ≤ 60 ∧ postalDelay > 60-afterReceipt := by
  dsimp only
  grind


--@ 5144 5146 5147 6709 6710 | 将两种请求按机关和类型分开。若系统只保留卫生机关名下过交通条件的事项，过渡援助部门应处理的食品申请全被漏掉；若把同一条件加于该申请，仅漏具体子集 | 查询机关限过渡援助部门与MassHealth。固定已询问申请意愿，交通给付只查双覆盖及普通授权必要条件。假想系统，未推导机关间转介义务
theorem requestRouting (isDTA snapRequest transportRequest trip visit transit permission : Bool) :
    let snapDuty := isDTA = true ∧ snapRequest = true
    let checked := trip = true ∧ visit = true ∧ (transit = true ∨ permission = true)
    let transportPath := isDTA = false ∧ transportRequest = true ∧ checked
    let proper := snapDuty ∨ transportPath
    let joined := (snapDuty ∧ transportRequest = true ∧ checked) ∨ transportPath
    (proper ∧ ¬transportPath ↔ isDTA = true ∧ snapRequest = true) ∧
    (proper ∧ ¬joined ↔ isDTA = true ∧ snapRequest = true ∧
       (transportRequest = false ∨ trip = false ∨ visit = false ∨ (transit = false ∧ permission = false))) ∧
    (isDTA = false → (proper ↔ joined)) := by
  dsimp only
  grind (splits := 20)

--@ 5144 5146 5147 6709 6710 | 在同一记录同时比较两机关的审查结果。合并两种请求且引入交通条件的做法完全无害恰在没有食品申请或交通请求已过所选门槛 | 每个布尔坐标表示相应机关和请求种类，不是批准结论。固定其他条件，未假定两机关实际共用入口
theorem bothDesks (snap transport trip visit transit permission : Bool) :
    let med := transport = true ∧ trip = true ∧ visit = true ∧ (transit = true ∨ permission = true)
    let correct (deskIsDTA : Bool) := (deskIsDTA = true ∧ snap = true) ∨ (deskIsDTA = false ∧ med)
    let coupled (deskIsDTA : Bool) := correct deskIsDTA ∧ med
    (∀ desk, correct desk ↔ coupled desk) ↔
      snap = false ∨ (transport = true ∧ trip = true ∧ visit = true ∧ (transit = true ∨ permission = true)) := by
  dsimp only
  constructor
  · intro h
    specialize h true
    grind
  · intro h desk
    grind

end MA.Rights71

#print axioms MA.Rights71.facilityPool
#print axioms MA.Rights71.scaleInvariant
#print axioms MA.Rights71.privateDaysBias
#print axioms MA.Rights71.lateCopy
#print axioms MA.Rights71.noFixedHome
#print axioms MA.Rights71.boardWindow
#print axioms MA.Rights71.letterBoundary
#print axioms MA.Rights71.shelterCash
#print axioms MA.Rights71.shelterRepair
#print axioms MA.Rights71.expressOffset
#print axioms MA.Rights71.roomExample
#print axioms MA.Rights71.clubhouseThreshold
#print axioms MA.Rights71.attendanceOffset
#print axioms MA.Rights71.employmentComponents
#print axioms MA.Rights71.siblingPlacement
#print axioms MA.Rights71.islandFactors
#print axioms MA.Rights71.intensityReversal
#print axioms MA.Rights71.elderNet
#print axioms MA.Rights71.halfHourGap
#print axioms MA.Rights71.supportedUnits
#print axioms MA.Rights71.residentialSlope
#print axioms MA.Rights71.havenOccupancy
#print axioms MA.Rights71.payeeIncrements
#print axioms MA.Rights71.youngParentSteps
#print axioms MA.Rights71.protectedExclusion
#print axioms MA.Rights71.fundingBundle
#print axioms MA.Rights71.contractSize
#print axioms MA.Rights71.communityOutlay
#print axioms MA.Rights71.mobileBracket
#print axioms MA.Rights71.childWelfare
#print axioms MA.Rights71.retainedPayment
#print axioms MA.Rights71.capacityExpectation
#print axioms MA.Rights71.teamRouting
#print axioms MA.Rights71.behavioralStart
#print axioms MA.Rights71.attendantAndDay
#print axioms MA.Rights71.reproductiveSettings
#print axioms MA.Rights71.materialScope
#print axioms MA.Rights71.workersFallback
#print axioms MA.Rights71.birthSites
#print axioms MA.Rights71.respiteMix
#print axioms MA.Rights71.transportMode
#print axioms MA.Rights71.testingAndRestore
#print axioms MA.Rights71.drugComparator
#print axioms MA.Rights71.holidayOnly
#print axioms MA.Rights71.specialtyRoute
#print axioms MA.Rights71.nursingDay
#print axioms MA.Rights71.enrolledOnService
#print axioms MA.Rights71.workersThree
#print axioms MA.Rights71.policyAndPractice
#print axioms MA.Rights71.managedException
#print axioms MA.Rights71.priceNotLiability
#print axioms MA.Rights71.childcareBlindSpot
#print axioms MA.Rights71.independentGrounds
#print axioms MA.Rights71.posterAndPractice
#print axioms MA.Rights71.utilityUpdate
#print axioms MA.Rights71.regionalFilter
#print axioms MA.Rights71.earnedChange
#print axioms MA.Rights71.replacementPages
#print axioms MA.Rights71.registryChannels
#print axioms MA.Rights71.pharmacyTravel
#print axioms MA.Rights71.postEmployment
#print axioms MA.Rights71.employmentContinuity
#print axioms MA.Rights71.repeatedGloss
#print axioms MA.Rights71.unchangedOnAllTenders
#print axioms MA.Rights71.splitBenefits
#print axioms MA.Rights71.publicTripAuthorization
#print axioms MA.Rights71.fullPopulation
#print axioms MA.Rights71.mediationSixtieth
#print axioms MA.Rights71.receiptNotDispatch
#print axioms MA.Rights71.requestRouting
#print axioms MA.Rights71.bothDesks
