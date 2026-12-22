import Std
namespace MA.Apportion33

def harbor (customers one total : Nat) (canLocate : Bool) :=
  ¬canLocate ∧ customers > 250 ∧ 20*one ≤ total
-- https://www.mass.gov/regulations/830-CMR-63381-apportionment-of-income
--% m830-157 | 830 CMR 63.38.1(9)(d)4.c.ii(B)2.d | 在恰5%服务销售占比下，新增一位客户且维持相同比例使账单地址安全港首次开启，当且仅当原有250位且不能合理定位 | 2015版，电子传输给企业，实质相似服务，无法确定或合理估计实际接收州才视作不能定位；按年，可选
theorem customer (n one : Nat) (known : Bool) (_positive : one>0) :
    (harbor (n+1) one (20*one) known ∧ ¬harbor n one (20*one) known) ↔
    ¬known ∧ n=250 := by
  cases known <;> simp [harbor] <;> omega

-- Values in millions for fleet weighting. Nearest-bp intervals via doubled integer bounds.
def wingWeightNumerator := 90*1000*1200 + 150*800*2000
def wingWeightDenominator := 240*2000*1200
def nearestBp (b : Nat) :=
  (2*b-1)*wingWeightDenominator ≤ 20000*wingWeightNumerator ∧
  20000*wingWeightNumerator < (2*b+1)*wingWeightDenominator
-- https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines
--% m830-159 | 830 CMR 63.38.2(3)(a)5,(b)3–4 | 机型价值加权起飞率精确为29/48，按最近基点只有6042可行，排除例2叙述中的6044 | 2015版原例，半入舍入供检验，规则不由此推定有强制舍入要求
theorem wingit (b : Nat) :
    48*wingWeightNumerator = 29*wingWeightDenominator ∧
    (nearestBp b ↔ b = 6042) := by
  unfold nearestBp wingWeightNumerator wingWeightDenominator
  omega

def flightPayroll (bp : Nat) := 20000000*bp/10000
-- https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines
--% m830-159 | 830 CMR 63.38.2(3)(b)4 | 算例对同一飞行人员州内薪资列出两个相差4000美元的金额，无法由同一基点输入同时满足 | 仅检验以展示的四位小数乘总薪资，不以舍入值代替精确权重
theorem payrollMismatch :
    flightPayroll 6044 = 12088000 ∧ flightPayroll 6042 = 12084000 ∧
    flightPayroll 6044 - flightPayroll 6042 = 4000 ∧
    ¬ ∃ b, flightPayroll b = 12088000 ∧ flightPayroll b = 12084000 := by
  refine ⟨by decide,by decide,by decide,?_⟩
  rintro ⟨b, h, k⟩; omega

-- Independent of nearest-bp convention: the exact weighted amount in dollars lies strictly below both.
-- https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines
--% m830-159 | 830 CMR 63.38.2(3)(a)5,(b)3–4 | 若中间不舍入，例2两笔飞行薪资都偏高，精确值介于12083333和12083334美元之间 | 2015版示例数字，机型权重按原始架次与价值，未规定最终申报舍入方式
theorem exactBeforeRounding :
    let num := 20000000*wingWeightNumerator
    let den := wingWeightDenominator
    12083333*den < num ∧ num < 12083334*den ∧ num < 12084000*den ∧ num < 12088000*den := by
  decide

def mobile (ma elsewhere : Nat) :=
  5 * max ma elsewhere < 4*(ma+elsewhere)
-- https://www.mass.gov/regulations/830-CMR-63383-apportionment-of-income-of-motor-carriers
--% m830-161 | 830 CMR 63.38.3(2),(3)(a)3 | 直接运输车辆只在两州行驶时，两州各自里程都须严格超过总量两成才进流动财产里程池；八成集中在外州同样排除 | 2015版，普通公路承运，正总里程，不判非流动财产所在地
theorem twoStates (x y : Nat) (_h : x+y>0) :
    mobile x y ↔ x+y < 5*x ∧ x+y < 5*y := by unfold mobile; omega

inductive Rule | courier | airline | motor deriving DecidableEq
def route (overlap separable isAir : Bool) :=
  if overlap && !separable then Rule.courier else if isAir then Rule.airline else Rule.motor
-- https://www.mass.gov/regulations/830-CMR-63384-apportionment-of-income-of-courier-and-package-delivery-services
--% m830-163 | 830 CMR 63.38.4(5) | 承运收入在空运或公路分类下均转用快递规则，恰在与快递重叠且无法按功能拆分时 | 2015版，仅比较非纯快递业务的重叠部分，页脚误号存疑
theorem mixed (overlap separable air : Bool) :
    route overlap separable air = .courier ↔ overlap ∧ ¬separable := by
  cases overlap <;> cases separable <;> cases air <;> decide

def jobs (year base current : Nat) :=
  2003 ≤ year ∨ 4*current ≥ 5*base
-- https://www.mass.gov/regulations/830-CMR-63387-apportionment-of-income-of-mutual-fund-service-corporations
--% m830-165 | 830 CMR 63.38.7(5)(a)5–6 | 2002年转至2003年起始纳税年度，人数固定却从未达标变为视作达标，恰在基数的125%尚未达到时 | 1996年初已在麻州经营的基金服务公司，非重组，假定合格年末及基期人数已核，限两年一般规则
theorem transition (base curr : Nat) :
    (¬jobs 2002 base curr ∧ jobs 2003 base curr) ↔ 4*curr < 5*base := by
  unfold jobs; omega

def salesNumeratorTimesFour (mineralSales otherLocal : Nat) := mineralSales + 4*otherLocal
-- https://www.mass.gov/regulations/830-CMR-63388-apportionment-of-income-of-pipeline-companies
--% m830-167 | 830 CMR 63.38.8(3)(a)–(b) | 州内交通单位占四分之一时，误按所有销售统一乘该比例会低估销售分子，恰在其他本州销售超过其他外州销售三分之一时 | 2016修订版，跨州管道公司，非矿品运输销售按一般规则已分配，分子同乘四，不推导现行总权重
theorem pipeline (transport localSales outside : Nat) :
    salesNumeratorTimesFour transport localSales > transport+localSales+outside ↔
    3*localSales > outside := by unfold salesNumeratorTimesFour; omega

end MA.Apportion33
#print axioms MA.Apportion33.customer
#print axioms MA.Apportion33.wingit
#print axioms MA.Apportion33.payrollMismatch
#print axioms MA.Apportion33.exactBeforeRounding
#print axioms MA.Apportion33.twoStates
#print axioms MA.Apportion33.mixed
#print axioms MA.Apportion33.transition
#print axioms MA.Apportion33.pipeline
