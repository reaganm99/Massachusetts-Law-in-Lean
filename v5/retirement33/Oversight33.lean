import Std
namespace MA.Oversight33
-- https://www.mass.gov/regulations/840-CMR-1600-investment-advice-and-management
-- https://www.mass.gov/regulations/840-CMR-1700-standards-of-conduct-for-fiduciaries-and-qualified-investment-managers
-- https://www.mass.gov/regulations/840-CMR-1800-formation-of-investment-policy-and-statement-of-investment-objectives
-- https://www.mass.gov/regulations/840-CMR-1900-exemptions-from-investment-restrictions
-- https://www.mass.gov/regulations/840-CMR-2100-prohibited-investments
-- https://www.mass.gov/regulations/840-CMR-2300-recognition-of-gains-and-losses
-- https://www.mass.gov/regulations/840-CMR-2500-field-examinations-of-contributory-retirement-systems
-- https://www.mass.gov/regulations/840-CMR-2600-consultants
-- https://www.mass.gov/regulations/840-CMR-2700-standard-rules-for-orders-to-protect-the-system

def quarterly (a b c d : Nat) := a > 0 ∧ b > 0 ∧ c > 0 ∧ d > 0
--% m840-68 | 840 CMR 16.07 | 一年恰四次组合复审足以覆盖每季度，当且仅当每季度各一次 | 四个季度定期口径，非滚动三个月，未把获豁免后的年度经理会面替代复审
theorem fourReviews (a b c d : Nat) (h : a+b+c+d = 4) :
    quarterly a b c d ↔ a = 1 ∧ b = 1 ∧ c = 1 ∧ d = 1 := by
  unfold quarterly
  omega
def higherBond (fund bond : Nat) := 500000 < bond ∧ 10*bond ≤ fund
--% m840-69 | 840 CMR 17.01 | 按整美元指定高于五十万的担保，首次存在可行金额的基金规模是五百万零十美元 | 仅委员会提高担保额的权限上限，不对通常最低额的or作结论，不用作理财建议
theorem bondExists (fund : Nat) : (∃ b, higherBond fund b) ↔ 5000010 ≤ fund := by
  constructor
  · rintro ⟨b,h⟩
    unfold higherBond at h
    omega
  · intro h
    exact ⟨500001, by unfold higherBond; omega⟩
--% m840-69 | 840 CMR 17.01 | 基金五百万零一美元，若允许以分指定就有高额担保可行值，整美元没有 | 同一百分之十上限，比较离散单位，未断言主管机关取整方法
theorem bondUnits :
    (¬∃ b, higherBond 5000001 b) ∧ 50000000 < 50000001 ∧
      10*50000001 ≤ 100*5000001 := by
  rw [bondExists]
  decide
--% m840-70 | 840 CMR 18.02 | 百分之一按相对幅度与按百分点理解，估值假设7%时回报目标落在7.08%至8%会分流 | 基点整数，should的建议上界，未作硬性禁令或实际预测
theorem rateLanguage (target : Nat) :
    (target ≤ 700+100 ∧ ¬100*target ≤ 101*700) ↔
      708 ≤ target ∧ target ≤ 800 := by omega
--% m840-70 | 840 CMR 18.03 | 若只在十二月三十一日报告年度内唯一变更，变更最早须在十二月二十一日才仍能赶上十日通知 | 按日，生效日不计，假定年报同时书面说明该变更，年度无变更仍有通知义务
theorem yearEnd (effective : Nat) (h : effective ≤ 31) :
    31 - effective ≤ 10 ↔ 21 ≤ effective := by omega
def realCap (assets total real : Nat) :=
  if 50000000 < assets then 10*real ≤ total else 20*real ≤ total
def altCap (assets total alt : Nat) :=
  if 25000000 < assets then 20*alt ≤ total else 100*alt ≤ 3*total
--% m840-71 | 840 CMR 19.01 | 两类资产投同额时，在总资产超两千五百万至五千万的区间，两个比例上限均为百分之五 | 固定投资时市值，只证明区间内两支相等，不替代分散及管理人要求
theorem middleBand (assets total stake : Nat) (h : 25000000 < assets ∧ assets ≤ 50000000) :
    (realCap assets total stake ↔ 20*stake ≤ total) ∧
    (altCap assets total stake ↔ 20*stake ≤ total) := by
  simp [realCap,altCap,h.left,Nat.not_lt.mpr h.right]
--% m840-71 | 840 CMR 19.01 | 五千万美元整时五百万房地产超限，增加一美元后同额可过比例，但另类投资仍过不了 | 假定资产等于投资时组合市值，其他条件另核
theorem divergingLimits :
    ¬realCap 50000000 50000000 5000000 ∧ realCap 50000001 50000001 5000000 ∧
    ¬altCap 50000001 50000001 5000000 := by
  unfold realCap altCap
  decide
def pool (size own others largest : Nat) :=
  10*own ≤ size ∧ 2*(own+others) ≤ size ∧ 5*largest ≤ size
--% m840-71 | 840 CMR 19.01 房地产集合投资 | 单一资产占比已合格时，本会可投入额还受其他本州系统占用的总量上限约束，剩余额负时连零也不合总量 | 固定投后池规模，其他本州参与额非重复，金额整数，未核投资资格
theorem pooledRoom (size own others peak : Nat) (h : 5*peak ≤ size) :
    pool size own others peak ↔
      2*others ≤ size ∧ own ≤ min (size/10) (size/2 - others) := by
  unfold pool
  omega
--% m840-73 | 840 CMR 21.01 | 用含国际股票的权益总额代替境内基数，会在国内覆盖额不足但国际市值填平缺口时误放行 | 限列明的备兑看涨期权金额，假定合格注册顾问且交易所合规
theorem domesticOnly (dom intl amount : Nat) :
    (4*amount ≤ dom+intl ∧ ¬4*amount ≤ dom) ↔
      dom < 4*amount ∧ 4*amount-dom ≤ intl := by omega
--% m840-73 | 840 CMR 21.01 | 两种25%上限分属非美元国际持仓与非国际股票，合并基数足够仍可超远期额度 | 算例单位相同，假定各自合格的资产与顾问，无投机，未把额度互换当许可
theorem separateBooks : 4*(11+9) ≤ 40+40 ∧ ¬4*11 ≤ 40 ∧ 4*9 ≤ 40 := by decide
--% m840-75 | 840 CMR 23.02 | 出售前市价等于售价时，可同时有已实现盈利和估值未实现损失的条件为账面值低于售价且售价低于前估值 | 1993标记，比较出售前后两个阶段，资产按市价估值，非重复入账
theorem differentBases (book sale previous : Int) :
    (0 < sale-book ∧ sale-previous < 0) ↔ book < sale ∧ sale < previous := by omega
--% m840-75 | 840 CMR 23.02 | 若出售前以相同市价估值，把已实现与未实现变动直接相加，恰在售价等于原估值时才与单次实现额相等 | 有符号最小货币单位，只查重叠风险，非账务指令
theorem overlapAmount (book sale previous : Int) :
    (sale-book)+(sale-previous) = sale-book ↔ sale = previous := by omega

def onSchedule (fromDay notice hearing : Nat) := fromDay ≤ notice ∧
  notice+30 ≤ hearing ∧ hearing ≤ fromDay+60
--% m840-79 | 840 CMR 27.01–27.02 | 要在临时命令后的六十日内开调查听证，发出通知的可行区间是命令日起至第三十日 | 假设通知不早于命令且当日送达，六十日是所测选项，未断言必须开庭或到期自动失效
theorem latestNotice (start sent : Nat) :
    (∃ hearing, onSchedule start sent hearing) ↔ start ≤ sent ∧ sent ≤ start+30 := by
  constructor
  · rintro ⟨h,p⟩
    unfold onSchedule at p
    omega
  · intro p
    exact ⟨sent+30,by unfold onSchedule; omega⟩
--% m840-79 | 840 CMR 27.02 | 第三十日寄出若次日收到，改以收件日核三十日通知就挤掉最后可行日期 | 两种通知时点对照，限临时命令后的六十日选项
theorem serviceLag (start : Nat) :
    onSchedule start (start+30) (start+60) ∧ ¬∃ h, onSchedule start (start+31) h := by
  rw [latestNotice]
  unfold onSchedule
  omega
def accountingRoute (timely covers reviewed accepted : Prop) :=
  timely ∧ covers ∧ reviewed ∧ accepted
--% m840-77 | 840 CMR 25.01 | 按时交认证副本且期间覆盖仍不保证外聘会计检查可直接替代，缺少底稿审查或接受任一项仍无法走该路径 | 只测及时合规且直接接受这一组合，排除PERAC补查后合并，未把迟交等同当然无效
theorem acceptanceGap (checked accepted : Prop) :
    (¬accountingRoute True True checked accepted) ↔ ¬checked ∨ ¬accepted := by
  unfold accountingRoute
  grind
--% m840-78 | 840 CMR 26.04 | 若满分不是十的倍数仍须向上取整才能过七成资格门槛，达到门槛仍可能因最佳利益被拒 | 仅整数评分与另有拒批裁量两阶段，25.03回指未解，分母外给
theorem qualifiedButDenied (earned total : Nat) (withheld : Prop) :
    (10*earned ≥ 7*total ∧ withheld) ↔ (7*total+9)/10 ≤ earned ∧ withheld := by
  by_cases h : withheld <;> simp [h] <;> omega
--% m840-78 | 840 CMR 26.04 | 满分23时16分不到门槛，17分达到数值门槛 | 未测试其他审批条件和拒批裁量
theorem scoreExample : 10*16 < 7*23 ∧ 10*17 ≥ 7*23 := by decide

end MA.Oversight33
#print axioms MA.Oversight33.fourReviews
#print axioms MA.Oversight33.bondExists
#print axioms MA.Oversight33.bondUnits
#print axioms MA.Oversight33.rateLanguage
#print axioms MA.Oversight33.yearEnd
#print axioms MA.Oversight33.middleBand
#print axioms MA.Oversight33.divergingLimits
#print axioms MA.Oversight33.pooledRoom
#print axioms MA.Oversight33.domesticOnly
#print axioms MA.Oversight33.separateBooks
#print axioms MA.Oversight33.differentBases
#print axioms MA.Oversight33.overlapAmount
#print axioms MA.Oversight33.latestNotice
#print axioms MA.Oversight33.serviceLag
#print axioms MA.Oversight33.acceptanceGap
#print axioms MA.Oversight33.qualifiedButDenied
#print axioms MA.Oversight33.scoreExample
