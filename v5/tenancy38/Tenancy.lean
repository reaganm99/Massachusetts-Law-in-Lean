import Std
namespace MA.Tenancy38.Tenancy
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section15B
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section15C
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section15E
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section15F
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186/Section31

-- c. 186 §15B(1)(b)(iii)(C),(F). Hypothetical authorized fee program only.
-- Money in cents. Hold the reference monthly rent constant.
def optOut (rent accrued due paid : Nat) :=
  paid = due ∧ accrued + paid ≤ rent

--@ 40302 | 退出替代收费时，若须另付当日通常保证金且累计费用不冲抵，存在合规付款恰在累计费加通常保证金不超月租时 | 只检验第(1)(b)(iii)(F)对未来规章的约束，假设授权且其他条件齐备，不认定项目实际可用
theorem feasibleExit (rent fee due : Nat) :
    (∃ p, optOut rent fee due p) ↔ fee + due ≤ rent := by
  simp [optOut]

--@ 40302 | 当日应付保证金恰等于一月租金时，任何正额已缴替代费都会使全额另付与合并上限不可兼得 | 月租未变，费用按已缴全额计，不含返还、抵扣、政府另定保证金；非认定禁止退出
theorem fullDeposit (rent fee : Nat) :
    (¬∃ p, optOut rent fee rent p) ↔ 0 < fee := by
  rw [feasibleExit]
  omega

--@ 40302 | 将已付费中一部分抵作保证金时，同时保持全额保证金和合并上限所需的最小抵扣额是两者总和超月租的部分 | 备选计账假设，非认定法律要求抵扣；假设两项各自均不超过月租
theorem neededCredit (rent fee due : Nat) (hf : fee ≤ rent) (hd : due ≤ rent) :
    let minimum := fee + due - rent
    minimum ≤ min fee due ∧ fee+(due-minimum) ≤ rent ∧
    ∀ credit : Nat, credit ≤ min fee due →
      (fee+(due-credit) ≤ rent ↔ minimum ≤ credit) := by
  dsimp
  refine ⟨by omega, by omega, ?_⟩
  intro credit cap
  omega

--@ 40302 | 若续租时把费用上限重新起算，恰在两段均各未超月租而续租费用超过先前剩余空间时漏报 | 第(1)(b)(iii)(C)明及续期，假设月租未变、正项收费不冲回
theorem renewal (rent first extension : Nat) :
    (first ≤ rent ∧ extension ≤ rent ∧ rent < first+extension) ↔
    first ≤ rent ∧ rent-first < extension ∧ extension ≤ rent := by omega

-- Distinguish signing, first day, delivery and receipt. Neutral integer day zero.
def latestStatement (receipt start : Nat) := max receipt (start+10)

--@ 40302 | 第(2)(c)的书面状况说明截止与第(4)(iii)回指的签约前文字不是同一窗口；签约不晚于起租且不迟于收到押金时，按收到押金后交付不可能同时早于签约 | 按日严格早于，额外假设说明不早于押金收讫；回指可能仅为描述，不据此创设第二义务
theorem priorLanguage (sign receipt start delivered : Nat) (_hs : sign ≤ start)
    (hr : sign ≤ receipt) (hd : receipt ≤ delivered) :
    ¬(delivered ≤ latestStatement receipt start ∧ delivered < sign) ∧
      (∃ d, receipt ≤ d ∧ sign ≤ d ∧ d ≤ latestStatement receipt start ∧ start ≤ d) := by
  refine ⟨by omega, latestStatement receipt start, ?_⟩
  unfold latestStatement
  omega

--@ 40302 | 可以在收取押金后且签约前交付说明的必要充分条件是收取早于签约；不能从十天窗口直接推定满足回指 | 假设签约不晚于起租，按日先后，允许收押当天交付
theorem bothWindows (sign receipt start : Nat) (_hs : sign ≤ start) :
    (∃ d, receipt ≤ d ∧ d ≤ latestStatement receipt start ∧ d < sign) ↔
      receipt < sign := by
  unfold latestStatement
  constructor
  · rintro ⟨d,_,_,_⟩
    omega
  · intro h
    exact ⟨receipt,by omega⟩

--@ 40302 | 押金银行收据30日上限严格早于状况说明上限恰在押金比起租早超过20天收取时 | 分开第(2)(b)收款即给的普通收据与第(3)(a)银行收据，不能用后一期限替代前者
theorem bankFirst (receipt start : Nat) :
    receipt+30 < latestStatement receipt start ↔ receipt+20 < start := by
  unfold latestStatement
  omega

--@ 40302 | 三段流程中，押金在起租前收齐、当日起租搬入、文件即时送达时，出租人回应异议的最晚日为起租后40日并能达到 | 第(2)(c)按收到说明与入住较迟者加15日，另清单随交，收到后15日回；不处理迟交后果
theorem objectionChain (deposit start given returned response : Nat) (h : deposit ≤ start)
    (hg : given ≤ latestStatement deposit start)
    (hr : returned ≤ max given start + 15) (hs : response ≤ returned+15) :
    response ≤ start + 40 ∧ start+10 ≤ latestStatement deposit start ∧
    start+25 ≤ max (start+10) start + 15 ∧ start+40 ≤ start+25+15 := by
  unfold latestStatement at *
  omega

--@ 40302 | 书面定期租约下若实际交还早于约定届满，第(4)项30日清单合时却越过第(6)(b)占有终止30日线的区间可以非空 | 假设两日期确实分离且两处分别按字面锚定，未处理提前解约对租期的法律效力或清单内容
theorem separateDates (vacated ends : Nat) :
    (∃ d, ends ≤ d ∧ d ≤ ends+30 ∧ d > vacated+30) ↔ vacated < ends := by
  constructor
  · rintro ⟨d,_,_,_⟩
    omega
  · intro h
    exact ⟨ends+30,by omega⟩

-- Phillips v. Equity Residential Management, 478 Mass. 251 (2017).
-- https://law.justia.com/cases/massachusetts/supreme-court/volumes/478/478mass251.html
structure Breach where
  badAccount : Prop
  badList : Prop
  waiverAttempt : Prop
  failedTransfer : Prop
  independentNonreturn : Prop

def forfeiture (b : Breach) :=
  b.badAccount ∨ b.badList ∨ b.waiverAttempt ∨ b.failedTransfer ∨ b.independentNonreturn
def tripleTrigger (b : Breach) :=
  b.badAccount ∨ b.failedTransfer ∨ b.independentNonreturn

--@ 40302 | 第(6)丧失留存权而未中第(7)三倍触发的精确差集为仅有清单或冲突条款类违规，同时不存在独立的账户、转移或返还违规 | 遵照Phillips案不把清单形式瑕疵本身再标为第(6)(e)；不判断其他诉因
theorem forfeitureOnly (b : Breach) :
    (forfeiture b ∧ ¬tripleTrigger b) ↔
      (b.badList ∨ b.waiverAttempt) ∧ ¬b.badAccount ∧ ¬b.failedTransfer ∧
        ¬b.independentNonreturn := by
  unfold forfeiture tripleTrigger
  grind

--@ 40302 | 同为清单瑕疵，若另有独立逾期未返还应退余额，三倍触发改变，丧失留存权结论不变 | 其他违规均无，独立逾期作为事实输入，未按押金全额自动计算三倍
theorem separateBreach (overdue : Prop) :
    let b : Breach := ⟨False,True,False,False,overdue⟩
    forfeiture b ∧ (tripleTrigger b ↔ overdue) := by
  simp [forfeiture,tripleTrigger]

--@ 40302 | 仅列在原状况清单上的损坏，事后虽修好仍缺新损坏与旧损坏无关的证明时，不能通过第(4)(iii)旧损害排除测试 | 假定属于原状况说明或经房东签认的租客清单，其他维修合理性、可归责、非磨损、文书条件均满足
theorem renewed (listed repaired unrelated : Prop) :
    ((¬listed ∨ repaired) ∧ ¬(¬listed ∨ (repaired ∧ unrelated))) ↔
      listed ∧ repaired ∧ ¬unrelated := by grind

--@ 40302 | 仅按天数排除短租会误排恰在100天以内但无度假或娱乐目的的租住 | 只测第(9)例外，不判断其他法源是否另行排除
theorem purpose (days : Nat) (vacation recreation : Prop) :
    (days ≤ 100 ∧ ¬(days ≤ 100 ∧ (vacation ∨ recreation))) ↔
      days < 101 ∧ ¬vacation ∧ ¬recreation := by grind

--@ 40302 40303 | 递增税费条款仅有精确比例和分摊文字而遗漏减税退款承诺，会通过两项简筛却不满足押金抵扣所需的第15C条三项文字 | 第15B(4)(ii)与第15C条合读，假设欠款及其他适用条件均已独立核实，不涉及一般追偿权
theorem taxClause (owing proportional exactPct abatement : Prop) :
    (owing ∧ proportional ∧ exactPct ∧ ¬(owing ∧ proportional ∧ exactPct ∧ abatement)) ↔
      owing ∧ proportional ∧ exactPct ∧ ¬abatement := by grind

--@ 40303 | 真实份额四分之一却按三分之一收费，增税每12美元多收1美元，按一年5%计返还额每单位105美分 | 整年、假设比例超额已认定且足额收取，不计算超一年复利或其他责任
theorem excessTax (units : Nat) :
    let over := (12*units)/3 - (12*units)/4
    over = units ∧ 100*over + 5*over = 105*units := by
  dsimp
  omega
-- §22(f),(i),(j),(n),(p). Distinguish a cost recovery from a new landlord fee.
inductive Meter | sub | direct deriving DecidableEq
def reimbursable (m : Meter) (over incurred : Prop) :=
  match m with
  | .sub => ¬over
  | .direct => incurred

def addToNext (m : Meter) (over incurred unpaid : Prop) :=
  reimbursable m over incurred ∧ unpaid

--@ 40316 | 分表测试发现多计时，转入下一账单的资格与水司直表不同，差异恰在直表出租人实际垫付且费用未偿时 | (n)与(p)分别核费用归属；假设法定检测程序、直表专用及其余前置条件齐备，不断言直表多计时必有费用
theorem directException (cost unpaid : Prop) :
    (addToNext .direct True cost unpaid ∧ ¬addToNext .sub True cost unpaid) ↔
      cost ∧ unpaid := by simp [addToNext,reimbursable]

--@ 40316 | 若把第(j)项禁收附加检测费扩大至一切成本回收，则分表经申请测试不超计且费用未付时，(n)项允许加到下张账单的路径被完全封闭 | 只比较明文允许与假定禁止，承认代垫实费可区别于附加费，未认定矛盾或强制收费
theorem forbidAll (over unpaid : Prop) :
    (addToNext .sub over True unpaid ∧
      ¬(addToNext .sub over True unpaid ∧ False)) ↔
        ¬over ∧ unpaid := by simp [addToNext,reimbursable]

--@ 40302 40316 | 将获准转入下一账单的未付检测成本视作水费后，押金中可追加抵扣上限恰为成本与扣完普通水费后余额的较小者 | 第22(n)(p)明指第15B(4)(i)，假设已合法转入、未合法扣留、无其他抵扣或权利丧失，按分
theorem marginalCost (deposit water costs : Nat) :
    min deposit (water+costs) - min deposit water = min costs (deposit-water) := by omega

--@ 40316 | 期中终止且最后日交付最终账单，若误套月账单邮寄后15日会将已到期账单标为尚未到期，恰在交付起前15个日偏移 | 假设出租人尚未收到水司账单且最后日即寄达，按整日比较，不处理补寄或听证
theorem finalOverride (day queryDay : Nat) :
    (day ≤ queryDay ∧ ¬day+15 ≤ queryDay) ↔ day ≤ queryDay ∧ queryDay ≤ day+14 := by omega

--@ 40302 40316 | 租期中途终止时按上期费率计、实际后续费率较低，若仅由押金支付，实际多付额恰为费差与押金超正价部分的较小者 | 第22(i)与第15B合读，假定押金扣除视作已付、没有其他付款，无其他费用，分别输入两次账额，未认定返还程序
theorem partialRebate (deposit old revised : Nat) (h : revised < old) :
    min deposit old - revised = min (old-revised) (deposit-revised) := by omega

--@ 40316 | 普通水费账单逾期支付仍可满足听证前补正，截止日恰等于听证日则该逾期窗口为空 | (f)按月或超过一月结算，按不同日且假定全额支付，严格早于听证，不判断同日具体时刻
theorem lateCure (mailed hearing : Nat) (monthly : Bool) :
    (∃ pay, mailed + (if monthly then 15 else 30) < pay ∧ pay < hearing) ↔
      mailed + (if monthly then 17 else 32) ≤ hearing := by
  cases monthly <;> simp
  all_goals
    constructor
    · rintro ⟨d,_,_⟩
      omega
    · intro h
      exact ⟨hearing-1,by omega⟩

--@ 40316 | 私户分表合计不超总表仍不足：加计公共区后首次超过总表恰在公共表超过剩余量时 | (g)仅核总量前提，假定同期已核实，未评价计费资格
theorem commonArea (total privateUse common : Nat) :
    (privateUse ≤ total ∧ privateUse+common > total) ↔
      privateUse ≤ total ∧ common > total-privateUse := by omega

--@ 40316 | 经维修确认漏水且租客原先知道或应知时，若把全部漏水都计入法定减免下限，恰会多算通知前损失 | 第(o)项；假设漏水分两段、费用可分、通知到维修期间全部已核定，只讨论强制最低返还
theorem leak (before after : Nat) :
    (before+after)-after = before ∧ (before+after > after ↔ 0 < before) := by omega

--@ 40316 | 第(e)按用途核专用水与第(g)按总量核分表互不替代：总体恰相符却含公用水，或表为专用但总体超量，均可发生 | 数量输入为读数，不排除计量误差；只检验两个必要条件，不判应收金额
theorem independentScreens :
    let gate := fun (exclusive : Bool) (sum total : Nat) => exclusive = true ∧ sum ≤ total
    90+10 ≤ (100:Nat) ∧ ¬gate false 100 100 ∧
      ¬gate true 101 100 ∧ gate true 100 100 := by decide
-- Eligibility is classified externally. Compare scope and timing, not individual cases.
def ordinaryMember (resident authorized : Prop) := resident ∧ authorized
def lockMember (resident authorized : Prop) (age : Nat) (emancipated : Prop) :=
  ordinaryMember resident authorized ∧ (age ≥ 18 ∨ emancipated)

--@ 40317 40320 | 同住获准者在第23条一般家庭成员定义内却不在第26条换锁专用定义内，恰在未满18且未依法独立时 | 排除拟入住者，非承租人或共同承租人本身；分类差别不否定他人申请权
theorem minorScope (resident authorized emancipated : Prop) (age : Nat) :
    (ordinaryMember resident authorized ∧ ¬lockMember resident authorized age emancipated) ↔
      resident ∧ authorized ∧ age < 18 ∧ ¬emancipated := by
  unfold lockMember ordinaryMember
  grind

--@ 40317 40318 | 先搬离后告知不再返回，若把搬离日错作退出日，则30天与一完整租期较迟的参照终点提前天数恰等于通知延迟 | 时间差按日，终点仅为文本参照，未裁断免责是覆盖期间还是期满生效
theorem earlierExit (moved notice period : Nat) (h : moved ≤ notice) :
    notice + max 30 period - (moved + max 30 period) = notice-moved := by omega

--@ 40318 | 最近行为后三个月内书面通知、再于通知后三个月内搬离的两条时间条件允许合计六个月；误合成单一三个月会漏掉一段 | 固定同日历日按月，非持续恐惧路径，通知与实际迁离分别计，不代替其他条件
theorem sequential (start notice quit : Nat) (h : start ≤ notice ∧ notice ≤ quit) :
    ((notice ≤ start+3 ∧ quit ≤ notice+3) → quit ≤ start+6) ∧
    ((notice ≤ start+3 ∧ quit ≤ notice+3 ∧ start+3 < quit) ↔
      notice-start ≤ 3 ∧ quit-notice ≤ 3 ∧ 4 ≤ quit-start) := by omega

--@ 40302 40318 | 特别退出后若全员返还占有晚于租期终结，按两条件均成就起算的退押上限比只从终结起算恰晚两者正差 | 仅比较第24(c)与第15B(6)(e)日期，假定同一终结日，未决定哪条优先、是否因他人续住实际终结
theorem surrender (ends returned : Nat) :
    max ends returned + 30 - (ends+30) = returned-ends ∧
    ((∃ d, ends+30 < d ∧ d ≤ max ends returned + 30) ↔ ends < returned) := by
  constructor
  · omega
  constructor
  · rintro ⟨d,_,_⟩
    omega
  · intro h
    exact ⟨ends+31,by omega⟩

--@ 40318 40320 | 符合第24(e)的第三方书面核验可支持身份，但若没有指定保护令或指明迫近威胁的官方记录，单靠此件不能进入第26(c)的换锁拒钥路径 | 假设威胁者在户、申请人合格、核验各项齐备，排除(f)合理相信下免责等其他路径
theorem proofScope (order record third : Prop) :
    ((order ∨ record ∨ third) ∧ ¬(order ∨ record)) ↔
      third ∧ ¬order ∧ ¬record := by grind

--@ 40319 40320 | 仅按实际完成换锁识别受保护记录，会漏掉以申请换锁为由拒租或拒绝补贴且尚未完成换锁的情形 | 限合格申请且因果已证、未走终止租约路径；不判赔偿
theorem requestNotAction (asked finished refusedBecause : Prop) :
    (asked ∧ refusedBecause ∧ ¬(asked ∧ finished ∧ refusedBecause)) ↔
      asked ∧ refusedBecause ∧ ¬finished := by grind

--@ 40320 | 两个工作日内房东作善意努力却未完成，仍可同时满足(d)努力路径及(e)逾期自行换锁前提 | 假定请求有效、两日已过，无许可且无外部限制，不推断已违反(b)或赔偿
theorem effortNotCompletion (effort done permission : Prop) :
    ((effort ∨ permission) ∧ ¬done ∧ ¬permission) ↔
      effort ∧ ¬done ∧ ¬permission := by grind

--@ 40320 | 房东更换后交钥努力的外限仍是收请求起同一两工作日；误从更换日起另加两天的差集只落在第3或4日 | 假设两日内已换，按工作日偏移，仅核外限，不将及时等同善意或尽快
theorem samePeriod (change effort : Nat) (h : change ≤ 2) :
    (change ≤ effort ∧ effort ≤ change+2 ∧ effort > 2) ↔
      3 ≤ effort ∧ effort ≤ 4 ∧ effort-2 ≤ change := by omega

--@ 40320 40321 | 若法院命令依其他法律要求迁出且提出合格请求，不能因该命令不属209A或258E便忽略第27条配合义务 | 未附合格官方威胁记录，比较第26(c)拒钥路径与第27条配合，后者不自动推出拒钥权
theorem otherOrder (requested other named record : Prop) :
    (requested ∧ (named ∨ other) ∧ ¬(requested ∧ (named ∨ record))) ↔
      requested ∧ other ∧ ¬named ∧ ¬record := by grind

--@ 40310 40321 | 换锁申请遭报复引入第18条后，只有独立正当理由而无法证明原本同一时点同一方式行动，仍不足以推翻已成立推定 | 假定推定及其他证明条件均成立，不主张申请本身必然适用六个月推定
theorem rebuttal (independent timing manner : Prop) :
    (independent ∧ ¬(independent ∧ timing ∧ manner)) ↔
      independent ∧ (¬timing ∨ ¬manner) := by grind

--@ 40310 40321 40322 | 对因换锁申请遭报复，假设有例外规则允许放弃第27条保护，该例外本身也未改写第18条独立的放弃无效文字 | 假定两项本来都适用，未认定真实存在授权例外，未处理上位法对第18条的覆盖
theorem waiverScope (exception waiver reprisal : Prop) :
    let independentBar := reprisal ∧ waiver
    let generalBar := waiver ∧ ¬exception
    (independentBar ∧ ¬generalBar) ↔ reprisal ∧ waiver ∧ exception := by
  dsimp
  grind

--@ 40320 40323 | 把第29(b)已证善意努力的律师费屏障一概扩张至全部损害会多挡掉未另获法院善意认定的普通损害路径 | 假设第26(g)责任事实、非重复普通损害且无第29(a)免除；不主张两种善意认定一定能分离
theorem feeDefense (effort court blocked keyFailure shielded : Prop) :
    let underlying := (blocked ∨ keyFailure) ∧ ¬court ∧ ¬shielded
    let fees := underlying ∧ ¬effort
    (underlying ∧ ¬fees) ↔
      (blocked ∨ keyFailure) ∧ effort ∧ ¬court ∧ ¬shielded := by
  dsimp
  grind

--@ 40299 40320 | 干扰安宁与换锁责任分别按三月租金和实际及后果损害取高时，若实际损害不同，两算式相同恰在较高损害仍不超三月租金时 | 分开假设两路径独立成立，无善意免除，租金相同且未含诉费，未主张重复获偿
theorem floorEquality (rent a b : Nat) (h : a < b) :
    max (3*rent) a = max (3*rent) b ↔ b ≤ 3*rent := by omega
-- All clocks are integer day offsets, unadjusted for holidays and service rules.
def commercialCure (leaseRoute : Prop) (days paid answer : Nat) :=
  ¬leaseRoute ∧ 14 ≤ days ∧ paid ≤ answer
def atWill (prior warning : Prop) (paid answer : Nat) :=
  ¬prior ∧ ((warning ∧ paid ≤ 10) ∨ (¬warning ∧ paid ≤ answer))

--@ 40294 40295 | 同样达到十四日且答辩日足额给付，直接沿用书面租约一般补正条件，会把按非住宅合同约定路径终止也纳入第11A明定补正 | 第11A以合同路径与无约定的法定路径二分，假设书面通知、利息及诉费已齐；不决定第11条能否另行适用
theorem route (contract : Prop) (days paid answer : Nat) :
    ((14 ≤ days ∧ paid ≤ answer) ∧ ¬commercialCure contract days paid answer) ↔
      contract ∧ 14 ≤ days ∧ paid ≤ answer := by
  unfold commercialCure
  grind

--@ 40296 | 前十二个月未收同类通知者，通知遗漏补正告知造成时间放宽的差集恰在第十一日至答辩日；前次通知者不因此当然恢复资格 | 假设答辩日不早于第十日，按有资格者方延长的读法，已足额，未涉及政府延付
theorem missingWarning (prior : Prop) (paid answer : Nat) (_h : 10 ≤ answer) :
    (atWill prior False paid answer ∧ ¬atWill prior True paid answer) ↔
      ¬prior ∧ 11 ≤ paid ∧ paid ≤ answer := by
  unfold atWill
  grind

--@ 40294 40296 | 书面租约按答辩日补正与不定期租住按十日补正间，存在前者过关后者超期的日期当且仅当答辩日晚于第十日 | 两个不同租住场景对照，假定均已足付各自所需款项、无先前通知、完整告知，按收到通知为零
theorem differentCures (answer : Nat) :
    (∃ paid, paid ≤ answer ∧ ¬atWill False True paid answer) ↔ 10 < answer := by
  simp [atWill]
  constructor
  · rintro ⟨p,_,_⟩
    omega
  · intro h
    exact ⟨11,by omega⟩

--@ 40294 40296 | 两类租住遇符合条件的政府支付延误，若把至少七天延期固定成七天，会漏掉恰在第八日至法院实际延期期满的给付 | 延迟有因果且非工资、租金利息及诉费齐付，按延期开头作零点，不讨论原期限
theorem continuance (granted : Nat) (_h : 7 ≤ granted) :
    (∃ day, day ≤ granted ∧ day > 7) ↔ 8 ≤ granted := by
  constructor
  · rintro ⟨day,_,_⟩
    omega
  · intro h
    exact ⟨8,by omega⟩

--@ 40296 40301 40326 | 签过住宅放弃通知条款仍须审查不定期欠租通知及表格送达证明；期限届满加签字不足以满足两门槛 | 第15A将第12条通知放弃判无效，第31条另设立案屏障，未认定符合即应立案
theorem filing (signed notice proof : Prop) (days : Nat) :
    (signed ∧ 14 ≤ days ∧ ¬(notice ∧ 14 ≤ days ∧ proof)) ↔
      signed ∧ 14 ≤ days ∧ (¬notice ∨ ¬proof) := by grind

--@ 40296 40297 | 租金间隔不足三个月的一般通知和非第12条的无过错住宅占有保护，时间长度相同但起点不同；后者收件较晚时两上限差恰为迟收日数 | 比较不同案型，按第12条有效起算点与第13条实际收件点给值，排除旅馆与寄宿例外，不推两期累加
theorem equalLengths (s r interval : Nat) (h : s ≤ r) :
    r+max interval 30-(s+max interval 30) = r-s := by omega

--@ 40297 | 周付或日付寄宿房的七日特别起诉点与通常三十日长度相差23天，不应把提前起诉理解为可以直接驱离 | 第13条非第12条无过错情形，仅比较期间数值而非具体可立案时刻
theorem rooming (interval : Nat) (h : interval = 1 ∨ interval = 7) :
    max interval 30 - 7 = 23 := by omega

--@ 40297 40298 | 已是不定期租住者因止赎不自动终止，与未届满定期租住被视为不定期者合并观察，排除受补贴合同后才可按普通转换路径处理 | 住宅、第244章出售止赎，定期和不定期互斥，补贴按合同不受影响的特别路径，未认定其他终止权
theorem foreclosure (will fixed subsidy : Prop) (exclusive : ¬(will ∧ fixed)) :
    ((will ∨ fixed) ∧ ¬(will ∨ (fixed ∧ ¬subsidy))) ↔ fixed ∧ subsidy := by grind

--@ 40305 40311 | 公用区非租客控制可免第19条通知，但不会解除自住二至三户住宅例外；第15E的原有瑕疵抗辩排除仍可单独触发 | 假设伤害因果、公用区不归租客控制，按受伤时当地建筑规范，非租方致害，未据抗辩排除直接判赔
theorem preexisting (ownerOccupied inCommon violation tenantControl : Prop)
    (units : Nat) (notControlled : inCommon → ¬tenantControl) :
    let preexistingDefenseBar := inCommon ∧ violation
    let noticeFreeRoute := ¬(ownerOccupied ∧ (units=2 ∨ units=3)) ∧ ¬tenantControl
    (preexistingDefenseBar ∧ ¬noticeFreeRoute) ↔
      inCommon ∧ violation ∧ ownerOccupied ∧ 2 ≤ units ∧ units ≤ 3 := by
  dsimp
  grind

--@ 40299 40306 | 无有效裁令排除租客且另有干扰安宁时，若第15F取三倍损害备选并假设损害基数相同，其金额超过第14条取高式恰在损害超月租时 | 比较两种救济的名义金额，排除费用，不决定选项归属、实际可诉或累加
theorem remedyChoice (rent damage : Nat) :
    3*damage > max (3*rent) damage ↔ damage > rent := by omega

--@ 40314 | 律师费作为额外租金的约定即使没有直接追偿表述，也可成为承租人成功抗辩获互惠条款的唯一触发项 | 限住宅租约、房东基于租约起诉且租客成功抗辩、费用合理，未判获偿金额
theorem reciprocal (direct extra success : Prop) :
    ((direct ∨ extra) ∧ success ∧ ¬(direct ∧ success)) ↔
      extra ∧ success ∧ ¬direct := by grind

--@ 40315 | 书面请求披露多家火险时，只给保险总额不能唯一确定各家金额；两家均有正额且总数至少三单位时必有两种分法 | 一个总额分两家，单位固定，假设保险人和受领人均已指明；不判断罚款裁量
theorem carriers (total : Nat) :
    (∃ a b c d : Nat, 0 < a ∧ 0 < b ∧ 0 < c ∧ 0 < d ∧
      a+b=total ∧ c+d=total ∧ a≠c) ↔ 3 ≤ total := by
  constructor
  · rintro ⟨a,b,c,d,_,_,_,_,_,_,_⟩
    omega
  · intro h
    exact ⟨1,total-1,2,total-2,by omega⟩

--@ 40325 | 迁空后三日查验若只从实际知悉计，会错放恰在应知较早且应知后三日至实知后三日两截止间的检查 | 第30条遗留动物查验，按应知和实知较早者计，假设两者可确定，另有发现立即通报义务
theorem vacancy (actual constructive inspection : Nat) :
    (inspection ≤ actual+3 ∧ inspection > min actual constructive+3) ↔
      constructive < actual ∧ constructive+3 < inspection ∧ inspection ≤ actual+3 := by omega

end MA.Tenancy38.Tenancy
#print axioms MA.Tenancy38.Tenancy.feasibleExit
#print axioms MA.Tenancy38.Tenancy.fullDeposit
#print axioms MA.Tenancy38.Tenancy.neededCredit
#print axioms MA.Tenancy38.Tenancy.renewal
#print axioms MA.Tenancy38.Tenancy.priorLanguage
#print axioms MA.Tenancy38.Tenancy.bothWindows
#print axioms MA.Tenancy38.Tenancy.bankFirst
#print axioms MA.Tenancy38.Tenancy.objectionChain
#print axioms MA.Tenancy38.Tenancy.separateDates
#print axioms MA.Tenancy38.Tenancy.forfeitureOnly
#print axioms MA.Tenancy38.Tenancy.separateBreach
#print axioms MA.Tenancy38.Tenancy.renewed
#print axioms MA.Tenancy38.Tenancy.purpose
#print axioms MA.Tenancy38.Tenancy.taxClause
#print axioms MA.Tenancy38.Tenancy.excessTax
#print axioms MA.Tenancy38.Tenancy.directException
#print axioms MA.Tenancy38.Tenancy.forbidAll
#print axioms MA.Tenancy38.Tenancy.marginalCost
#print axioms MA.Tenancy38.Tenancy.finalOverride
#print axioms MA.Tenancy38.Tenancy.partialRebate
#print axioms MA.Tenancy38.Tenancy.lateCure
#print axioms MA.Tenancy38.Tenancy.commonArea
#print axioms MA.Tenancy38.Tenancy.leak
#print axioms MA.Tenancy38.Tenancy.independentScreens
#print axioms MA.Tenancy38.Tenancy.minorScope
#print axioms MA.Tenancy38.Tenancy.earlierExit
#print axioms MA.Tenancy38.Tenancy.sequential
#print axioms MA.Tenancy38.Tenancy.surrender
#print axioms MA.Tenancy38.Tenancy.proofScope
#print axioms MA.Tenancy38.Tenancy.requestNotAction
#print axioms MA.Tenancy38.Tenancy.effortNotCompletion
#print axioms MA.Tenancy38.Tenancy.samePeriod
#print axioms MA.Tenancy38.Tenancy.otherOrder
#print axioms MA.Tenancy38.Tenancy.rebuttal
#print axioms MA.Tenancy38.Tenancy.waiverScope
#print axioms MA.Tenancy38.Tenancy.feeDefense
#print axioms MA.Tenancy38.Tenancy.floorEquality
#print axioms MA.Tenancy38.Tenancy.route
#print axioms MA.Tenancy38.Tenancy.missingWarning
#print axioms MA.Tenancy38.Tenancy.differentCures
#print axioms MA.Tenancy38.Tenancy.continuance
#print axioms MA.Tenancy38.Tenancy.filing
#print axioms MA.Tenancy38.Tenancy.equalLengths
#print axioms MA.Tenancy38.Tenancy.rooming
#print axioms MA.Tenancy38.Tenancy.foreclosure
#print axioms MA.Tenancy38.Tenancy.preexisting
#print axioms MA.Tenancy38.Tenancy.remedyChoice
#print axioms MA.Tenancy38.Tenancy.reciprocal
#print axioms MA.Tenancy38.Tenancy.carriers
#print axioms MA.Tenancy38.Tenancy.vacancy
