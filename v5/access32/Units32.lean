import Std
namespace MA.Units32
-- https://www.mass.gov/doc/521-cmr-3700-public-telephones-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3800-automated-teller-machines-atm-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3900-controls-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4000-alarms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4100-signage-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4200-group-1-bathrooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4300-group-1-kitchens-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4400-group-2-bathrooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4500-group-2-kitchens-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4600-group-1-bedrooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-4700-group-2-bedrooms-2006-pdf/download

def phoneBank (accessible1 accessible2 hearing1 hearing2 volume1 volume2 : Bool) :=
 (accessible1 || accessible2) && hearing1 && hearing2 && volume1 && volume2
--% m521-51-89 | 521 CMR 37.1,37.5 | 同一地点两台公共电话中一台已满足无障碍条件，另一台缺音量控制仍违反全体适用项 | 只查本处数量和助听音控配置，具体增益另审
theorem bothHandsets (second : Bool) :
 phoneBank true false true true true second ↔ second=true := by simp [phoneBank]

def atmPair (routeA visionA routeB visionB : Bool) := (routeA && visionA) || (routeB && visionB)
--% m521-51-90 | 521 CMR 38.1,38.4 | 同地两台柜员机分别满足无障碍路线与视障独立使用并不足够，两者须落在同一合格设备 | 排除驾车柜员机，其他配置视作合格
theorem sameATM : ¬atmPair true false false true ∧ atmPair true true false false := by decide

def switches (oneHand grip pinch twist : Bool) (force : Nat) :=
 oneHand && !(grip || pinch || twist) && decide (force≤5)
--% m521-51-91 | 521 CMR 39.5 | 单手且恰五磅可操作仍不足，需同时排除紧握、捏夹和转腕 | 列举禁用动作是否必要为外部事实，不判高度
theorem operation (g p t : Bool) :
 switches true g p t 5 ↔ g=false ∧ p=false ∧ t=false := by
 cases g <;> cases p <;> cases t <;> decide

abbrev sound (ambient peak actual : Nat) :=
 max (ambient+15) (peak+5)≤actual ∧ actual≤120
--% m521-51-92 | 521 CMR 40.2 | 同时服从较高下限与120上限有解，恰当等效背景声不超105且持续60秒最大值不超115 | 按整数dBA，标准声警报场景，不处理医疗修改或相邻空间替代，非实地设计建议
theorem acoustic (a p : Nat) : (∃ d, sound a p d) ↔ a≤105 ∧ p≤115 := by
 constructor
 · rintro ⟨d,h⟩;unfold sound at h;omega
 · intro h;exact ⟨120,by unfold sound;omega⟩

def signs (accessible allAccessible : Bool) := (accessible && !allAccessible,!accessible)
--% m521-51-93 | 521 CMR 41.1.3(c) | 有可达和不可达两种入口时，可达入口须设国际标志，另一个入口仍需到最近可达入口的方向提示 | 限入口标识，未据此允许不可达入口
theorem separateSigns : signs true false=(true,false) ∧ signs false false=(false,true) ∧
 signs true true=(false,false) := by decide

def pairedBath (secondEntry ensuite common : Bool) := ensuite && (secondEntry || common)
--% m521-51-94 | 521 CMR 42.1.1 | 一套内一间卧室附属卫浴与一间普通卫浴，新增走廊入口只能放宽普通间，不能以普通间合规替代附属间 | 限题设两间，按原文保留双入口情形，区别两间均附属
theorem extraEntry (ensuite common : Bool) :
 (pairedBath true ensuite common ≠ pairedBath false ensuite common) ↔ ensuite=true ∧ common=false := by
 cases ensuite <;> cases common <;> decide

abbrev galley (shell appliances : Nat) := shell≥appliances+40
abbrev uShape (shell appliances : Nat) := shell≥appliances+48
--% m521-51-95 | 521 CMR 43.2.2–3 | 两侧橱柜及器具总占深固定，首次入住时直廊式达到间距而U形未达恰有八英寸整数窗口 | 按柜面量，五金突出不计，英寸
theorem layout (width occupied : Nat) :
 galley width occupied ∧ ¬uShape width occupied ↔ occupied+40≤width ∧ width≤occupied+47 := by
 unfold galley uShape;omega

def turn (now adaptable inward blocks : Bool) :=
 (now || adaptable) && !(inward && blocks)
--% m521-51-96 | 521 CMR 44.2–3 | 2组浴室有能力形成回转净空不自动准许内开门，门仍不得妨碍回转 | 仅本条开门和回转安排，blocks按所审布局给定，其他门要求另核
theorem inwardDoor (blocks : Bool) :
 turn false true true blocks ↔ blocks=false := by simp [turn]

def continuousSpace (distance height : Nat) (canAdapt : Bool) :=
 decide (distance>15 ∨ height≥29) || canAdapt
--% m521-51-97 | 521 CMR 45.3 | 水槽炉面间距由十六减至十五英寸，恰在现有连续膝下净高不足且也无法适配时新增不合格 | 仅2组厨房本款连续净空，英寸，其他固定安装要求独立
theorem closeSink (h : Nat) (can : Bool) :
 (continuousSpace 16 h can ≠ continuousSpace 15 h can) ↔ h<29 ∧ can=false := by
 cases can <;> simp [continuousSpace]

def groupOne (rooms : Nat) (primary extra extraDoor : Bool) :=
 primary && (decide (rooms≤1) || (extra && extraDoor))
--% m521-51-98 | 521 CMR 46.1–2 | 第一组一居变两居，次卧即使可有合格回转空间，若该房门不合格仍不能通过两项联合检查 | 主卧及其门假设合格，次卧按一张单人床，限一至两居
theorem secondDoor : groupOne 1 true false false ∧ ¬groupOne 2 true true false ∧
 groupOne 2 true true true := by decide

def bedroom (groupB now capable door : Bool) := door && (now || (!groupB && capable))
--% m521-51-99 | 521 CMR 47.1–2 | 主卧2A与2B在当前回转空间及房门两项校验上的分歧，恰是房门合格、现未提供但可改成时 | 单卧室，回转空间含床侧与避开门摆动，非全套验收
theorem adaptLater (n c d : Bool) :
 (bedroom false n c d ≠ bedroom true n c d) ↔ d=true ∧ n=false ∧ c=true := by
 cases n <;> cases c <;> cases d <;> decide

end MA.Units32
#print axioms MA.Units32.bothHandsets
#print axioms MA.Units32.sameATM
#print axioms MA.Units32.operation
#print axioms MA.Units32.acoustic
#print axioms MA.Units32.separateSigns
#print axioms MA.Units32.extraEntry
#print axioms MA.Units32.layout
#print axioms MA.Units32.inwardDoor
#print axioms MA.Units32.closeSink
#print axioms MA.Units32.secondDoor
#print axioms MA.Units32.adaptLater
