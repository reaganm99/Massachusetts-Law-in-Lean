import Std
namespace MA.Towing34
-- https://www.mass.gov/doc/220-cmr-27200-rates-for-the-towing-of-motor-vehicles-effective-december-13-2023/download

-- 2023 text, in-scope tows only. No claim about agency rounding or actual charges.
-- Sum s of three Monday prices in thousandths of a dollar per gallon.
-- Average divided by 3.196 is s / 9588. Carry costs in cents.
def triggered (s : Int) := s > 3*3196
def fuel (s : Int) := 892*s
def revenue (s : Int) := 13200*(3*3196) + (fuel s - 892*(3*3196))
-- Rational fuel/revenue minus .068, represented as signed numerator and denominator.
def factor (s : Int) : Int × Int := (1000*fuel s - 68*revenue s, 1000*revenue s)
--% m220-104 | 220 CMR 272.05(1)–(4) | 前三个周一油价各非负时，未舍入附加费因子的分母严格为正 | 2023年文本，每加仑千分之一美元，先合计再除三，燃料成本用美分
theorem positiveBase (a b c : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    (factor (a+b+c)).2 > 0 := by
  simp only [factor,revenue,fuel]
  omega
--% m220-104 | 220 CMR 272.05(1)–(4) | 触发授权而算式为负的全部三次价格总和恰为9589至9652千分之一美元 | 2023年规则，使用未舍入平均值及系数，无隐含保底，未断言实际采用负数
theorem negativeBand (s : Int) :
    (triggered s ∧ (factor s).1 < 0) ↔ 9589 ≤ s ∧ s ≤ 9652 := by
  simp only [triggered,factor,revenue,fuel]
  omega
--% m220-104 | 220 CMR 272.05(4) | 授权区内分子只在三次价格合计达到9653千分之一美元起转正，整数网格上没有恰零点 | 不按月令作舍入，不处理自愿适用选择
theorem noExactZero (s : Int) :
    ((factor s).1 > 0 ↔ s ≥ 9653) ∧ (factor s).1 ≠ 0 := by
  simp only [factor,revenue,fuel]
  omega
--% m220-104 | 220 CMR 272.05(1)–(4),(8) | 三次报价均为3.200美元会同时触发授权与负系数；三次均为3.218则为正 | 假设报价，非观测，适用明文自愿，不推导强制折扣
theorem flatPrices :
    (triggered (3*3200) ∧ (factor (3*3200)).1 < 0) ∧
    triggered (3*3218) ∧ 0 < (factor (3*3218)).1 := by
  unfold triggered factor revenue fuel
  decide
--% m220-104 | 220 CMR 272.05(4) | 若仅将固定扣数改成嵌入燃料成本占基本费用的精确比例，则符号转正恰与授权门槛一致 | 反事实对照，用892除13200替代0.068，不主张文本可自行改动
theorem exactShareComparison (s : Int) :
    (13200*fuel s - 892*revenue s > 0 ↔ triggered s) ∧
      (13200*fuel s - 892*revenue s = 0 ↔ s = 9588) := by
  unfold triggered revenue fuel
  omega
def excessMiles (tenths : Nat) := (tenths+5)/10 - 5
--% m220-104 | 220 CMR 272.03(4),(7)–(8) 与 272.04(3)–(5) | 同样里程时两档最高里程附加额之差每超一整英里增加220美分，首次分流在五点五英里 | 按已核往返十分之一英里，单车，假定分别取满，两种车辆各适用相应费率，排除其他服务
theorem classDifference (tenths : Nat) :
    660*excessMiles tenths - 440*excessMiles tenths = 220*excessMiles tenths ∧
    (440*excessMiles tenths < 660*excessMiles tenths ↔ 55 ≤ tenths) := by
  unfold excessMiles
  omega
--% m220-104 | 220 CMR 272.03(7)–(8) | 非车库出车若选择单程翻倍，单程2.8英里先翻倍再取整与先取整再翻倍都计一英里附加，但2.6英里时后者多算一英里 | 只试验两种运算顺序，未认定可选择先舍入
theorem orderMatters :
    excessMiles (2*28) = 1 ∧ 2*((28+5)/10)-5 = 1 ∧
    excessMiles (2*26) = 0 ∧ 2*((26+5)/10)-5 = 1 := by
  unfold excessMiles
  decide

end MA.Towing34
#print axioms MA.Towing34.positiveBase
#print axioms MA.Towing34.negativeBand
#print axioms MA.Towing34.noExactZero
#print axioms MA.Towing34.flatPrices
#print axioms MA.Towing34.exactShareComparison
#print axioms MA.Towing34.classDifference
#print axioms MA.Towing34.orderMatters
