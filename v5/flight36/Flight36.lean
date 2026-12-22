import Std
namespace MA.Flight36
-- https://www.mass.gov/regulations/830-CMR-63382-apportionment-of-income-of-airlines

-- Round a nonnegative fraction to scale places per unit, nearest with ties up.
def rounded (scale numerator denominator : Nat) :=
  (2*scale*numerator + denominator) / (2*denominator)
def reported (scale flight : Nat) :=
  rounded scale (10000000 + flight) (25000000 + 20000000)
--% m830-159 | 830 CMR 63.38.2(3)(b)4 例2 | 四位小数终值0.4908可来自连续4500种整美元分摊额，含下端不含上端 | 按最接近且恰半向上，非税务舍入指令；非飞行人员本州额及工资总额不变
theorem interval (flight : Nat) :
    reported 10000 flight = 4908 ↔ 12083750 ≤ flight ∧ flight < 12088250 := by
  unfold reported rounded
  omega
--% m830-159 | 830 CMR 63.38.2(3)(b)4 例2 | 若先把飞行权重报为整数基点，则且仅6042、6043或6044均与最终显示值相容 | 固定例示工资，未要求中间值等于飞机架次还原值，仅测反推多解
theorem possibleWeights (bp : Nat) :
    reported 10000 (20000000*bp/10000) = 4908 ↔
      bp = 6042 ∨ bp = 6043 ∨ bp = 6044 := by
  rw [interval]
  omega
--% m830-159 | 830 CMR 63.38.2(3)(b)4 例2 | 两笔工资均复现四位终值，五位小数分别为0.49076、0.49084 | 保留例示工资额，最后按最近且恰半向上，非两种实际税额
theorem precision :
    reported 10000 12084000 = 4908 ∧ reported 10000 12088000 = 4908 ∧
    reported 100000 12084000 = 49076 ∧ reported 100000 12088000 = 49084 := by decide
-- Do not truncate either aircraft component or the flight payroll.
def airNum := 90*1000*1200 + 150*800*2000
def airDen := 240*2000*1200
def payNum := 10000000*airDen + 20000000*airNum
def payDen := (25000000+20000000)*airDen
--% m830-159 | 830 CMR 63.38.2(3)(a)5、(b)3–4 | 按两机型原始价值和架次全程保留有理数，工资因子53/108，最后才舍入得0.4907，与先舍入权重得到的终值相差一基点 | 原始架次沿用例1，终值按最接近且恰半向上，未断定机关要求中间舍入
theorem exactPath :
    108*payNum = 53*payDen ∧ 0 < payDen ∧ rounded 10000 payNum payDen = 4907 ∧
    reported 10000 (20000000 * rounded 10000 airNum airDen / 10000) =
      rounded 10000 payNum payDen + 1 := by decide


end MA.Flight36
#print axioms MA.Flight36.interval
#print axioms MA.Flight36.possibleWeights
#print axioms MA.Flight36.precision
#print axioms MA.Flight36.exactPath
