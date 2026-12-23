import Std
namespace MA.Jobless41

/- Integer dollars except for the state average (cents). Wage tests and
   credit caps are distinct from final eligibility and cash payment. -/
def avg (quarters high runnerUp : Nat) :=
  if quarters ≤ 2 then (high+12)/13 else (high+runnerUp+25)/26
def rate (w stateCents : Nat) := min (w/2) (23*stateCents/4000)
def monetary (wages weekly indexed : Nat) := 30*weekly ≤ wages ∧ indexed ≤ wages
def credit (wages weekly weeks : Nat) := min (9*wages/25) (weeks*weekly)

--@ 35458 | 只有一或二季度报薪时，最高季工资在13倍界点下一美元至界点同取整，越界一美元则增加一美元 | §1(w)工资为整美元，最高季非空，另一季不超过最高季
theorem raiseFraction (k other : Nat) (h : 0 < k) (lo : other ≤ 13*k-1) :
    avg 2 (13*k-1) other = k ∧ avg 2 (13*k) other = k ∧
    avg 2 (13*k+1) other = k+1 ∧ other < 13*k := by
  simp [avg]; omega

--@ 35458 35504 | 新增第三季工资而不改变前两高季时，周均工资与通常全失业周额均不增加 | 两种周均均超过66美元，用同一年度州均值，无特殊报薪合并
theorem thirdQuarter (high second state : Nat) (hs : second ≤ high)
    (hm : 66 < avg 3 high second) :
    66 < avg 2 high second ∧ rate (avg 3 high second) state ≤ rate (avg 2 high second) state := by
  simp [rate,avg] at *; omega

--@ 35458 35504 35496 35512 | 在13000及6500两季后再加一美元第三季工资，周额500降至375，普通年度额度7020却不变 | 假设州均周薪1000美元，年度最低工资门槛不高于19500，两案均无扶养或额外给付
theorem oneDollarQuarter (minimum : Nat) (h : minimum ≤ 19500) :
    rate (avg 2 13000 6500) 100000 = 500 ∧ rate (avg 3 13000 6500) 100000 = 375 ∧
    monetary 19500 500 minimum ∧ monetary 19501 375 minimum ∧
    credit 19500 500 30 = 7020 ∧ credit 19501 375 30 = 7020 :=
  ⟨by decide,by decide,⟨by decide,h⟩,⟨by decide,by omega⟩,by decide,by decide⟩

--@ 35504 | 州工资以分记时，要达到整数目标周额，个人及全州周薪须同时满足两个下界 | 周均超过66，州平均已取至分，按57.5%封顶后向下取整，不涉及缺失低额表
theorem targetRate (w s target : Nat) (h : w > 66) :
    target ≤ rate w s ↔ max 67 (2*target) ≤ w ∧ 4000*target ≤ 23*s := by
  unfold rate; omega

--@ 35496 35516 | 同期工资能同时计入两项资格测试时，最低额取新周额三十倍、旧周额三倍和年度门槛的最大值 | 上一权益年已领款，全部计入工资源自其起算后合格服务且无重复用薪，未检非金额资格
theorem newBenefitYear (w new old floor : Nat) :
    (monetary w new floor ∧ 3*old ≤ w) ↔ max floor (max (30*new) (3*old)) ≤ w := by
  unfold monetary; omega

--@ 35496 35512 | 恰有三十倍周额的工资可通过资格，但连二十六倍年度上限也远未触及 | 周额为正整数、工资达到当年调整门槛，普通给付不含扶养
theorem qualifiesNotMaximum (r floor : Nat) (h : 0 < r) (k : floor ≤ 30*r) :
    monetary (30*r) r floor ∧ credit (30*r) r 26 = 54*r/5 ∧ credit (30*r) r 26 < 26*r := by
  unfold monetary credit; omega

--@ 35512 | 从30倍切换至26倍口径会减少整数年度额度，当且仅当基期工资的36%至少达到26倍周额再加一美元 | 比较§30(a)两档，假定适用档已判，不处理联邦延长或中途恢复
theorem switchVisible (w r : Nat) :
    credit w r 26 < credit w r 30 ↔ 0 < r ∧ 25*(26*r+1) ≤ 9*w := by unfold credit; omega

--@ 35512 | 两种周数口径的年度差额最多四倍周额，工资项不低于30倍时取满 | 普通给付、固定费率，排除额外待遇
theorem fullDifference (w r : Nat) :
    credit w r 30 - credit w r 26 ≤ 4*r ∧
    (credit w r 30 - credit w r 26 = 4*r ↔ 750*r ≤ 9*w) := by unfold credit; omega

def shortTier (maxArea peakClaims : Nat) := maxArea ≤ 510 ∧ peakClaims ≤ 100000
--@ 35512 | 最高都会区平均值恰5.1%且单周最高初请10万不排除短档，多一件或一个基点即跨门槛 | 十区及相关月份最大值，基点，无联邦授权特殊期间，假定申领月也符合
theorem reductionEdges (a c : Nat) :
    (shortTier a c ∧ ¬shortTier (a+1) c ∧ ¬shortTier a (c+1)) ↔
    a=510 ∧ c=100000 := by unfold shortTier; omega

/-- Remaining amount in thirds before the final round-down. -/
def residual3 (r wages : Nat) := 3*r - (3*wages-r)
def part (r wages : Nat) := residual3 r wages / 3

--@ 35458 35504 | 个人均薪超过66的通常周额，三分之一免计上限加周额必严格小于均薪 | 以§29(a)全失业原额为基准，无退休扣减，免计部分精确保留
theorem disregardSafe (w s : Nat) (h : w > 66) : 4*rate w s < 3*w := by
  unfold rate; omega

--@ 35458 35504 | 部分失业的严格收入测试通过但向下取整给付为零，恰在工资三倍比周额四倍少一或二美元时 | 正周额、工时不足全职、整美元收入、足额三分之一免计，已含应视为收入项
theorem statusWithoutDollar (r e : Nat) (h : r > 0) :
    (3*e-r < 3*r ∧ part r e = 0) ↔ (3*e+1=4*r ∨ 3*e+2=4*r) := by
  unfold part residual3; omega

--@ 35458 35504 | 周额301、工资401时通过部分失业金额测试但周给付取整为零，工资少一美元则给一美元 | 平均周薪602，州均1000，不含附加、养老金和额外推定扣减
theorem roundingWitness :
    rate 602 100000 = 301 ∧ 3*401-301 < 3*301 ∧
    part 301 401 = 0 ∧ part 301 400 = 1 := by decide

--@ 35504 | 退休金月额换算周额的首个整数阈值按43比10而非简单四周 | §29(d)(4)，毛月额整美元，适格养老金，未算联邦优先条款或最终抵扣比例
theorem pensionBoundary (monthly target : Nat) :
    target ≤ 10*monthly/43 ↔ (43*target+9)/10 ≤ monthly := by omega


/- Alternate-period tests changed with the benefit-year cohort. The
   historical comparison below is deliberately *not* a simultaneous test. -/
def oldTest (primary alt : Nat) := primary ≤ 9*alt/10
def newTest (primary alt : Nat) := primary + primary/10 ≤ alt

--@ 13725 13726 13727 35458 | 两代替代基期数值规则不等价，旧90%测试蕴含新增加10%测试 | 旧为1994年10月2日至1995年4月1日起算，新自1995年4月2日，向下取整，工资已足，两案证据已核
theorem historicalImplication (p a : Nat) (h : oldTest p a) : newTest p a := by
  unfold oldTest at h; unfold newTest; omega

--@ 13725 13726 13727 | 两代标准差集等于替代额达到主额加下取整一成且九倍替代额小于十倍主额 | 各用其时段，不把差异当作同期冲突；仅百分比测试
theorem alternativeBand (p a : Nat) :
    (newTest p a ∧ ¬oldTest p a) ↔ p + p/10 ≤ a ∧ 9*a < 10*p := by
  unfold oldTest newTest; omega

--@ 13724 13726 13727 35512 | 普通额度9000与9900满足新基期百分比测试，未作选择时仍按主基期支付 | 1995年4月2日以后，工资25000与27500，同一费率500，已足额且证据通过，无重定
theorem defaultPeriod :
    let p := credit 25000 500 30
    let a := credit 27500 500 30
    let choose := fun elected => if elected = true then a else p
    newTest p a ∧ choose false = 9000 ∧ choose true = 9900 := by
  dsimp [newTest,credit]; decide

def baseExtra (weeks : Nat) := if 7 < weeks then min weeks 52 else 0
--@ 35458 | 工伤暂时全残给付周数跨越七周时延长量直接增八周，其后最高52周 | 排除特定损失款及重复基期工资，周数已按原基期筛选
theorem compensationCliff (w : Nat) :
    baseExtra (w+1) - baseExtra w = if w=7 then 8 else if 8 ≤ w ∧ w < 52 then 1 else 0 := by
  unfold baseExtra; repeat' first | omega | split

def yearLength (avoidOverlap : Bool) (excluded : Nat) :=
  (if avoidOverlap then 53 else 52) + min 52 excluded
--@ 35458 13724 | 特定遣散付款失格延长叠加防重复季度延长时，权益年超过104周须同时用足两项 | 假设两项可累加，重叠确能消除、申请时无未届满年度并符合金额条件，不增加可领取周数
theorem longestYear (b : Bool) (n : Nat) :
    104 < yearLength b n ↔ b = true ∧ 52 ≤ n := by
  cases b <;> simp [yearLength] <;> omega

def qualifyingHistory (pt prior available : Nat) (relatedCause : Prop) :=
  20 ≤ pt ∧ relatedCause ∧ prior ≤ available
--@ 13712 13713 35496 | 最近26个就业周中兼职历史路径最多容许6个非兼职周，且可工作时数不得低于历史水平 | 同一或相关正当事由已认可，未推定积极求职或其他资格
theorem historyLimit (other prior avail : Nat) :
    qualifyingHistory (26-other) prior avail True ↔ other ≤ 6 ∧ prior ≤ avail := by
  simp [qualifyingHistory]; omega

--@ 13712 13713 | 历史兼职可用时数要求与超时岗位拒绝保护可同时成立，即便个人可提供更多时数 | 仅4.45(1)(a)及(4)(a)，以历史工作时数为界，无其他取消事由
theorem longerOffer (prior extra : Nat) (h : extra > 0) :
    ∃ offered, qualifyingHistory 20 prior (prior+extra) True ∧ prior < offered ∧ offered ≤ prior+extra :=
  ⟨prior+1,⟨by decide,trivial,by omega⟩,by omega,by omega⟩

def recentPresumed (hours pay otherHours otherPay : Nat) :=
  hours > otherHours ∨ pay > otherPay
--@ 13717 13718 | 两项同期工作一项工时多另一项报酬高时，逐一应用或式条件可双双触发推定 | 同为最近工作且不属工资工时基本相同，工时优先另判，推定不等于最终主业认定
theorem crossedPresumptions (h1 h2 w1 w2 : Nat) :
    (recentPresumed h1 w1 h2 w2 ∧ recentPresumed h2 w2 h1 w1) ↔
    (h1 > h2 ∧ w1 < w2) ∨ (h1 < h2 ∧ w1 > w2) := by
  unfold recentPresumed; omega

--@ 35498 13719 | 八周总收入达到八倍周额仍可有一周不足额，无法满足兼职推定扣减逐周退出条件 | 一般§25(e)金额路径对比§4.76(2)，排除随迁逐周特则与固定期限，八周均有工作
theorem unevenReturn (r : Nat) (h : 2 ≤ r) :
    (r-1)+(r+1)+6*r ≥ 8*r ∧ ¬(r-1 ≥ r ∧ r+1 ≥ r) ∧ 0 < r-1 := by omega

--@ 13716 13719 13720 35504 | 新兼职期间若只抵真实收入与合并旧推定收入两种读法在周额300、旧180、新120时相差180 | 条件比较，旧平均收入已确定；4.76(3)暂停与4.77仍生效前提分开，不推定二者同时适用
theorem suspendedOrCombined :
    part 300 120 = 280 ∧ part 300 (180+120) = 100 ∧
    part 300 120 - part 300 (180+120) = 180 := by decide

--@ 13720 35504 | 推定扣减仍有效的合并法与只扣新工资法在正给付区相同，须旧额为零或合计仍在免计额内 | 周额三的倍数，整美元，依§4.77前提，不决定§4.76(3)解释
theorem combiningNeutral (unit old fresh : Nat) (h : fresh < 4*unit) :
    part (3*unit) (old+fresh) = part (3*unit) fresh ↔ old = 0 ∨ old+fresh ≤ unit := by
  unfold part residual3; omega

def seasonalLength (weeks additional normal : Nat) :=
  weeks ≤ 19 ∧ additional < normal
--@ 13644 35497 | 十九完整周外可加的工作日上限随惯常周变化，多一日可越过短季长度边界 | 完整周另加余日，雇主申请所列惯常周为正，跨界是否丧失资格仍待重定
theorem seasonalMargin (w extra normal : Nat) (h : normal > 0) :
    (seasonalLength w extra normal ∧ ¬seasonalLength w (extra+1) normal) ↔
    w ≤ 19 ∧ extra = normal-1 := by unfold seasonalLength; omega

def seasonalGate (quarter worked : Nat) (notice paid : Prop) :=
  quarter < worked ∧ notice ∧ paid
--@ 13646 13649 35497 | 核定当季工作不能跨过下一季生效门槛，下一季生效后有薪服务仍不能补正缺少及时通知 | 1993年起，劳动发生在季中，notice含所有适用公告及个人书面通知，原有权利保留
theorem certificationLag (q : Nat) :
    ¬seasonalGate q q True True ∧ ¬seasonalGate q (q+1) False True ∧
    seasonalGate q (q+1) True True := by simp [seasonalGate]

--@ 13647 35497 35496 | 季外申请仅计非季节工资可使原本足额的混合工资不达标，其精确差集由金额下界决定 | 季节认定有效且适用于有关工作，不含同雇主无缝转换，固定周额与年度下界
theorem outsideSeason (regular seasonal weekly floor : Nat) :
    (monetary (regular+seasonal) weekly floor ∧ ¬monetary regular weekly floor) ↔
    regular < max floor (30*weekly) ∧ max floor (30*weekly) ≤ regular+seasonal := by
  unfold monetary; omega


def lateTraining (reversed notice applyWeek : Nat) := 31 < reversed ∧ applyWeek ≤ notice+21
--@ 35512 13769 | 常规给付第32周或更晚才改判且同周通知时，21周特别申请窗可跨越第52周 | 最早合适课程即开始，常规52周权益年；不自动认定延期给付
theorem beyondYear (week : Nat) (h : 31 < week) :
    ∃ filed, 52 < filed ∧ week ≤ filed ∧ lateTraining week week filed := by
  exact ⟨week+21,by omega,by omega,h,Nat.le_refl _⟩

--@ 35496 13769 | 入训前因病已使用的例外周压缩本年入训后剩余病假周数 | 失业并申请登记后、无适合工作邀约，限疾病且既用周均为病假给付，不含残障调整
theorem illnessBudget (prior during : Nat) (h : prior ≤ 3) :
    prior+during ≤ 3 ↔ during ≤ 3-prior := by omega

def placement (state achieved : Nat) := if state > 700 then achieved ≥ 60 else achieved ≥ 70
--@ 13770 | 失业率从7%增至7.01%时仅60至不足70的就业安置率新过线 | 州率为基点，安置率为整数百分比，限不高于8%的普通12个月数据路径，排除替代证据和酌准
theorem placementTransition (p : Nat) :
    (placement 701 p ∧ ¬placement 700 p) ↔ 60 ≤ p ∧ p < 70 := by
  simp [placement]

--@ 13770 | 急需新项目豁免考核截止取连续12月数据可用与首届毕业18月的较早者 | 已获主任特别批准，两个日期均以月序输入，不含WIOA另行批准
theorem firstData (available graduation today : Nat) :
    min available (graduation+18) ≤ today ↔ available ≤ today ∨ graduation+18 ≤ today := by omega

def semester (weeks : Nat) (before after : Prop) := before ∧ after ∧ weeks ≤ 3
--@ 13772 13773 35496 | 有前后出勤时三周与四周学期间隔的批准入口不同，获准间歇可享求职豁免 | 仅§9.07(2)同类学期间隔，非学期内预排假，不推定实际批准
theorem semesterEdge (n : Nat) (before after : Prop) :
    (semester n before after ∧ ¬semester (n+1) before after) ↔ before ∧ after ∧ n=3 := by
  unfold semester; grind

def serviceOffer (written similar : Prop) (prior pay offer start days : Nat) :=
  written ∧ similar ∧ prior ≤ pay ∧ offer ≤ 2 ∧ start ≤ 4 ∧ 20 ≤ days
--@ 13730 13733 35502 | 非代课学校员工即使获相同职位薪酬、第二完整周内书面邀约且第四周内开工，19工作日短聘仍不过机会门槛 | 非教学研究主管岗位，尚未受雇，同一承诺单位，无集体协议改变标准
theorem shortSchoolOffer (salary : Nat) :
    ¬ serviceOffer True True salary salary 2 4 19 ∧ serviceOffer True True salary salary 2 4 20 := by
  simp [serviceOffer]

def retroGate (deniedOnly timelyWeekly noOffer eligible : Prop) (elapsed : Nat) :=
  deniedOnly ∧ timelyWeekly ∧ noOffer ∧ eligible ∧ elapsed ≤ 6
def earlyRelease (week : Nat) (schoolWriting : Prop) := 4 ≤ week ∨ schoolWriting
--@ 13734 13735 35502 | 追溯申请尚及时但缺学校书面通知不能提前支付的完整周区间 | 开学即完整周起点，elapsed为已过周，支付周次从一数，假定其余资格成立且仅因再聘保证拒绝
theorem schoolClocks (elapsed : Nat) :
    (retroGate True True True True elapsed ∧ ¬earlyRelease (elapsed+1) False) ↔ elapsed < 3 := by
  simp [retroGate,earlyRelease]; omega

--@ 13732 13734 35502 | 学期之间依告知停止连续报到，后由办事处收取期间签名可仍满足及时周申请 | 首请至新学期之间的周，已签、六周内另申请、无再聘机会且无其他拒付理由
theorem laterSignatures (week : Nat) (h : week ≤ 6) (signed : Prop) (hs : signed)
    (ordinary noOffer eligible : Prop) :
    retroGate True (ordinary ∨ signed) noOffer eligible week ↔ noOffer ∧ eligible := by
  simp [retroGate,hs,h]

def request (d : Nat) (causeGranted : Prop) := d ≤ 10 ∨ (d ≤ 30 ∧ causeGranted)
def language (d : Nat) (listedMissing caused : Prop) := listedMissing ∧ (d ≤ 60 ∨ caused)
--@ 35525 13685 35560 | 法列首选语言如中文未获该语决定，31至60日无需另证因果即可经语言分支而通常延期分支不通 | 决定邮寄，排除§4.15其他例外；普通正当事由准延与特别视为及时分开
theorem preferredLanguage (d : Nat) :
    (¬request d True ∧ language d True False) ↔ 31 ≤ d ∧ d ≤ 60 := by
  simp [request,language]; omega

--@ 13685 35560 | 未给法列首选语言的决定在第60日以后须另核该缺失与迟延因果 | 只验证规章语言分支，法定双语遗漏因果另可形成正当理由
theorem afterSixty (d : Nat) (h : 60 < d) (caused : Prop) :
    language d True caused ↔ caused := by simp [language,Nat.not_le.mpr h]

def exceptionWindow (discouraged latePrompt neverPrompt employerThreat : Prop) :=
  discouraged ∨ latePrompt ∨ neverPrompt ∨ employerThreat
--@ 13686 13687 13685 | 仅邮路迟延可说明十日期限的正当事由，但未超30日收到且无其余例外时不去除30日限制 | 主管机关酌延，普通语言情形，区分超过30日才收到且立即申请
theorem postDelay (d : Nat) (h : 30 < d) :
    ¬request d True ∧ ¬exceptionWindow False False False False ∧
    exceptionWindow False True False False := by
  simp [request,exceptionWindow]; omega

--@ 13683 35525 | 请求听证后若须达到45日决定通知目标，未放弃十日预告时最迟须在第35日发听证通知 | 假设听证后才发决定、无缩短，45日为合理努力目标
theorem prepareNotice (requested mailed hearing sent : Nat)
    (a : mailed+10 ≤ hearing) (b : hearing ≤ sent) (c : sent ≤ requested+45) :
    mailed ≤ requested+35 := by omega

--@ 35528 35529 | 委员会未行动导致第21日视为拒绝时，诉讼与送达窗口最迟至原申请后51及58日 | 未撤回、适格法院，按连续日，无顺延，送达方式另核
theorem deemedDenial (filed suit service : Nat)
    (h : suit ≤ filed+21+30) (hs : service ≤ suit+7) :
    suit ≤ filed+51 ∧ service ≤ filed+58 := by omega

--@ 35528 35529 | 明示拒绝从拒绝通知邮寄日起算、视为拒绝从第21日起算，二者届满先后随邮寄日而变 | 各自30日，未撤申请，区分决定作出和邮寄
theorem denialOrder (filed mailed : Nat) :
    mailed+30 < filed+21+30 ↔ mailed < filed+21 := by omega

def newInfo (unknown unavailable error wage misrep : Prop) :=
  (unknown ∨ unavailable) ∧ (error ∨ wage ∨ misrep)
--@ 13634 13635 13637 35577 | 原部门已知但对当事人原不可取得的工资信息仍可触发书面通知和访谈，一方放弃不消灭另一方机会 | 2023年非金额重定程序，信息在决定后提供且相关，法定重定期限独立检验
theorem oneWaiver (waiveA waiveB : Prop) (a : waiveA) (b : ¬waiveB) :
    newInfo False True False True False ∧ ¬(waiveA ∧ waiveB) ∧ waiveA := by
  simp [newInfo,a,b]

--@ 13640 13641 13761 35525 | 改判拒付与豁免请求被拒都回到§39时限，同时通过普通听证期限取决于较早一次通知 | 两件同日提出听证，各自邮寄起算，未准延期或例外
theorem twoDenials (a b day : Nat) :
    (request (day-a) False ∧ request (day-b) False) ↔ day ≤ min a b+10 := by
  simp [request]; omega


def mayReopen (elapsed anniversary : Nat) (review diligent material legalError irregular : Prop) :=
  ¬review ∧ 30 ≤ elapsed ∧ elapsed ≤ anniversary ∧ ((diligent ∧ material) ∨ legalError ∨ irregular)
--@ 13701 13702 35577 | 当事人仅以新证据请求重新考虑，不可早于30日且须原尽职仍不能发现及具有实质性 | 未申请复审，原决定及邮寄同日，周年日外算，非依职权，不推定获准
theorem evidenceWindow (day anniversary : Nat) (d m : Prop) :
    mayReopen day anniversary False d m False False ↔
    30 ≤ day ∧ day ≤ anniversary ∧ d ∧ m := by simp [mayReopen]

def pendingDecision (oldAward newAward issued today : Nat) :=
  if today < issued then oldAward else newAward
--@ 13703 35577 | 重新考虑重开听证后至新决定发出仍按旧结果给付，新旧金额不等时切换点唯一 | 仅支付指令时间，不把暂照旧付视为旧决定仍具终局效力
theorem interimPayment (old new issued day : Nat) (h : old ≠ new) :
    pendingDecision old new issued day = old ↔ day < issued := by
  unfold pendingDecision; split <;> grind

def reviewPeriod (months : Nat) (falseFact backPay : Prop) :=
  backPay ∨ months ≤ 12 ∨ (falseFact ∧ months ≤ 48)
--@ 35577 35572 | 同周补发工资可移除重定期限，即使已超过虚假事实四年窗口，雇主通知仍有独立12日钟 | 比较同日整月序，补发裁决确因失业金扣减，起算为雇主得知减额，不代表自动改判
theorem backPayTiming (months learned : Nat) (h : 48 < months) :
    reviewPeriod months False True ∧ ¬reviewPeriod months True False ∧
    ¬ learned+13 ≤ learned+12 := by simp [reviewPeriod]; omega

--@ 35572 | 雇主向基金偿还受补发工资减额及认定多付额双限，抵记后账面余额等于超出减额的部分 | 限同一次补发裁决所致款，账面余额不等于个人债务
theorem fundCredit (reduction over : Nat) :
    over-min reduction over = over-reduction := by omega

def waiver (fault equity defeat : Prop) := ¬fault ∧ (equity ∨ defeat)
def denialFindings (fault eqFinding purposeFinding : Prop) :=
  (fault ∧ ¬eqFinding ∧ ¬purposeFinding) ∨ (¬fault ∧ eqFinding ∧ purposeFinding)
--@ 13757 13760 35569 | 以申请人有过错为由拒绝时，即使存在困难也不能通过豁免，且拒绝通知不另作两项衡量认定 | 救济有无过错已判，部门也有过错不当然改变结论；仅§69(c)本金
theorem faultDenial (equity hardship e p : Prop) :
    ¬waiver True equity hardship ∧ (denialFindings True e p ↔ ¬e ∧ ¬p) := by
  simp [waiver,denialFindings]

--@ 13757 13762 | 终局拒绝后同笔再申请须初拒无过错且两种困难均不成立，并因事后变化妨害给付目的 | 排除过错拒绝及仅以公平变化为由的重提，是否满足事实标准另核
theorem repeatWaiver (fault equity defeat changed : Prop) :
    (¬waiver fault equity defeat ∧ ¬fault ∧ changed) ↔
    ¬fault ∧ ¬equity ∧ ¬defeat ∧ changed := by unfold waiver; grind

def offsetGate (days : Nat) (allOtherFinal waiverPending applicationReview : Prop) :=
  days ≥ 15 ∧ allOtherFinal ∧ ¬waiverPending ∧ ¬applicationReview
--@ 35573 35569 13759 13765 | 过付通知满15天只过时间门槛，豁免未决或对抵扣适用正确性的复核未决仍拦住普通抵扣 | 其他行政司法途径均已终结，无自愿立即追收，适用复核至作出决定
theorem pendingBlocks (d : Nat) (h : d ≥ 15) (waive challenge : Prop) :
    ¬offsetGate d True waive challenge ↔ waive ∨ challenge := by
  unfold offsetGate; grind

--@ 13695 35569 35573 | 故意失实导致的计息案件中，仅申请豁免并不停止计息，但会阻止抵扣终局条件成立 | 原决定救济已尽，逾期且次日起，未获豁免；区分计息与抵扣的终局参数
theorem distinctFinality (daysAfterNotice : Nat) (final today : Nat) (h : final < today) :
    final+1 ≤ today ∧ ¬offsetGate daysAfterNotice True True False := by
  simp [offsetGate]; omega

--@ 13696 13756 | 按全周金抵扣时不得用超过本金的余量抵利息，普通不足额还款则本后息 | 单笔终局过付，未调低抵扣，周金额亦作等额现金还款对照，金额不足本息
theorem principalOnly (weekly principal interest : Nat) (h : principal < weekly)
    (k : weekly < principal+interest) :
    min weekly principal < weekly ∧ 0 < weekly-principal ∧ weekly-principal < interest := by omega

def cancellation (dead noEstate noClaim lost : Prop) (years : Nat) :=
  (dead ∧ noEstate) ∨ (5 < years ∧ noClaim ∧ lost)
--@ 13697 35569 | 债务人未死亡时仅长期未申领不足以进入注销分支，须同时失联，实际注销后该笔余息也消灭 | 已过通知后五年，以周年日比较，裁量已行使时才归零，单余利息另行判断
theorem cancellationGate (n interest : Nat) (lost : Prop) (h : n > 5) (hi : interest > 0)
    (cancelled : Bool) (authorized : cancelled = true → cancellation False False True lost n) :
    (cancellation False False True lost n ↔ lost) ∧
    (¬lost → (if cancelled then 0 else interest) > 0) := by
  simp [cancellation,h] at *
  cases cancelled <;> simp_all



end MA.Jobless41
#print axioms MA.Jobless41.raiseFraction
#print axioms MA.Jobless41.thirdQuarter
#print axioms MA.Jobless41.oneDollarQuarter
#print axioms MA.Jobless41.targetRate
#print axioms MA.Jobless41.newBenefitYear
#print axioms MA.Jobless41.qualifiesNotMaximum
#print axioms MA.Jobless41.switchVisible
#print axioms MA.Jobless41.fullDifference
#print axioms MA.Jobless41.reductionEdges
#print axioms MA.Jobless41.disregardSafe
#print axioms MA.Jobless41.statusWithoutDollar
#print axioms MA.Jobless41.roundingWitness
#print axioms MA.Jobless41.pensionBoundary
#print axioms MA.Jobless41.historicalImplication
#print axioms MA.Jobless41.alternativeBand
#print axioms MA.Jobless41.defaultPeriod
#print axioms MA.Jobless41.compensationCliff
#print axioms MA.Jobless41.longestYear
#print axioms MA.Jobless41.historyLimit
#print axioms MA.Jobless41.longerOffer
#print axioms MA.Jobless41.crossedPresumptions
#print axioms MA.Jobless41.unevenReturn
#print axioms MA.Jobless41.suspendedOrCombined
#print axioms MA.Jobless41.combiningNeutral
#print axioms MA.Jobless41.seasonalMargin
#print axioms MA.Jobless41.certificationLag
#print axioms MA.Jobless41.outsideSeason
#print axioms MA.Jobless41.beyondYear
#print axioms MA.Jobless41.illnessBudget
#print axioms MA.Jobless41.placementTransition
#print axioms MA.Jobless41.firstData
#print axioms MA.Jobless41.semesterEdge
#print axioms MA.Jobless41.shortSchoolOffer
#print axioms MA.Jobless41.schoolClocks
#print axioms MA.Jobless41.laterSignatures
#print axioms MA.Jobless41.preferredLanguage
#print axioms MA.Jobless41.afterSixty
#print axioms MA.Jobless41.postDelay
#print axioms MA.Jobless41.prepareNotice
#print axioms MA.Jobless41.deemedDenial
#print axioms MA.Jobless41.denialOrder
#print axioms MA.Jobless41.oneWaiver
#print axioms MA.Jobless41.twoDenials
#print axioms MA.Jobless41.evidenceWindow
#print axioms MA.Jobless41.interimPayment
#print axioms MA.Jobless41.backPayTiming
#print axioms MA.Jobless41.fundCredit
#print axioms MA.Jobless41.faultDenial
#print axioms MA.Jobless41.repeatWaiver
#print axioms MA.Jobless41.pendingBlocks
#print axioms MA.Jobless41.distinctFinality
#print axioms MA.Jobless41.principalOnly
#print axioms MA.Jobless41.cancellationGate
