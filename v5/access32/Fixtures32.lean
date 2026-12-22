import Std
namespace MA.Fixtures32
-- https://www.mass.gov/doc/521-cmr-2500-entrances-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2600-doors-and-doorways-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2700-stairs-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2800-elevators-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-2900-floor-surfaces-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3000-public-toilet-rooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3100-bathing-rooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3200-kitchens-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3300-dressing-fitting-and-changing-rooms-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3400-storage-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3500-tables-and-seating-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-3600-drinking-fountains-2006-pdf/download

def entrance (serviceOnly loadingOnly employeeOnly sole : Bool) :=
 !(serviceOnly || loadingOnly || employeeOnly) || (serviceOnly && sole)
--% m521-51-77 | 521 CMR 25.1–25.1.1 | 唯一入口为服务入口时仍须无障碍，不能把排除服务入口的一般定义直接用于唯一入口 | 仅服务与公众两种情况，未对员工或装卸混用定性
theorem onlyDoor : entrance true false false true ∧ ¬entrance true false false false := by decide

def egress (useCovered required outsideGrade : Bool) (occupancy : Nat) :=
 useCovered && required && outsideGrade && decide (occupancy>150)
--% m521-51-78 | 521 CMR 26.1.2 | 人数从150跨至151是否增加出口内外无障碍及照明标识要求，取决于适用类别及直通地面的法定出口属性 | 限本项，不推其他门可无障碍豁免
theorem largeHall (covered required directly : Bool) :
 (egress covered required directly 151 ≠ egress covered required directly 150) ↔
 covered=true ∧ required=true ∧ directly=true := by simp [egress]

abbrev nosing (sloped : Bool) (angle projectionHalf : Nat) :=
 (sloped=true ∨ 60≤angle) ∧ projectionHalf≤3
--% m521-51-79 | 521 CMR 27.3 | 踏步竖板倾斜可替代底面六十度角要求，不能突破一又二分之一英寸突出上限 | 突出以半英寸计，非开放竖板，圆角和平滑度另查
theorem riser : nosing true 55 3 ∧ ¬nosing false 55 3 ∧ ¬nosing true 60 4 := by simp [nosing]

def twoLevels (ramp unrelated stair bothAccessible : Bool) :=
 ramp || (unrelated && !stair && bothAccessible)
--% m521-51-80 | 521 CMR 28.1(a)–(b) | 两层用途无关且各自可达，有内部楼梯时不能仅靠分层例外免电梯，合规室内坡道另有独立路径 | 仅两层，排除平台升降机等其他例外
theorem internalStairs : twoLevels false true false true ∧ ¬twoLevels false true true true ∧
 twoLevels true true true true := by decide

abbrev classified (eighths : Nat) := eighths≤2 ∨ (2<eighths ∧ eighths<4) ∨ 4<eighths
--% m521-51-81 | 521 CMR 29.2.1–3 | 逐字读取竖直、倒角及升降路径三个高度区间，恰半英寸未被任何区间明列 | 变量为八分之一英寸个数，只判子项分类；29.2一般同平面原则仍在，不推许可或妄补端点
theorem halfGap (n : Nat) : ¬classified n ↔ n=4 := by unfold classified;omega

def adult (wc sink unisex : Bool) := (wc && sink) || unisex
--% m521-51-82 | 521 CMR 30.1(a),30.1.1 | 两处成人公厕各只满足一个设备时不能合并，独立无障碍通用厕只解决其所在地点的问题 | 两个独立地点，位置与设备合格外给
theorem separateSites : adult true false true ∧ ¬adult false true false ∧ adult true true false := by decide

def bathing (accessibleShower accessibleTub unisex swingIntrudes : Bool) :=
 ((accessibleShower && accessibleTub) || unisex) && !swingIntrudes
--% m521-51-83 | 521 CMR 31.1,31.4 | 淋浴和浴缸均提供时，另设通用浴室可解决设备种类不足，却不解除无障碍浴室门摆动限制 | 公众浴室，非多户住宅，摆动侵占指无障碍浴室设备所需空间
theorem bathDoor : bathing true false true false ∧ ¬bathing true false true true ∧
 ¬bathing true false false false := by decide

abbrev counter (left middle right : Nat) := max left middle≥15 ∧ max middle right≥15
--% m521-51-84 | 521 CMR 32.2 | 水槽与炉具之间的净台面可同时充当两者一侧时，若不满十五英寸则两端外侧都须够长 | 公共非商用厨房，三个相邻台段，允许共享中段为显式解释假设
theorem sharedCounter (a b c : Nat) :
 counter a b c ↔ b≥15 ∨ min a c≥15 := by unfold counter;omega

-- 2.4.5 rounding: https://www.mass.gov/doc/521-cmr-200-purpose-and-scope-2006-pdf/download
abbrev fitting (count left right : Nat) := left≥1 ∧ right≥1 ∧ left+right≥(count+10)/20
--% m521-51-85 | 521 CMR 33.2 | 同簇设分性别更衣室时，每边各一个无障碍位置按2.4.5舍入最多满足四十九间的总量下限 | 百分之五按通则舍入，按一簇两类处理
theorem twoRooms (n : Nat) : fitting n 1 1 ↔ n≤49 := by unfold fitting;omega

def sideShelf (height distance : Nat) (figureOK : Bool) :=
 decide (height≤54) && (decide (distance≤10) || figureOK)
--% m521-51-86 | 521 CMR 34.3 | 即使衣杆高度不超过54英寸，侧向距离超过10英寸时仍不能跳过图示深度高度核对 | 英寸，图示合规另给，不据图推数值
theorem distant (d h : Nat) (ok : h≤54) :
 sideShelf h d false ↔ d≤10 := by simp [sideShelf,ok]

abbrev fixedTables (total selected fixedSeats : Nat) :=
 selected≥1 ∧ selected≥(total+10)/20 ∧ fixedSeats=0
--% m521-51-87 | 521 CMR 35.1 | 固定桌达到5%仍可能因配有固定座位失格，增设同样不合规桌也不解除禁止 | 仅检查拟作为合格桌者，固定座位数为这些桌所配
theorem seats (k : Nat) : ¬fixedTables 20 (1+k) (1+k) ∧ fixedTables 20 1 0 := by
 unfold fixedTables;omega

abbrev drinking (height width depth : Nat) := height≥27 ∧ width≥30 ∧ depth≥17 ∧ depth≤19
--% m521-51-88 | 521 CMR 36.2.1(a) | 悬臂饮水器膝下净深有上限，原17英寸基础上增深三英寸反而不满足区间 | 仅正面接近的墙柱悬臂型，按标称英寸不计施工公差
theorem kneeDepth (extra : Nat) : drinking 27 30 (17+extra) ↔ extra≤2 := by
 unfold drinking;omega

end MA.Fixtures32
#print axioms MA.Fixtures32.onlyDoor
#print axioms MA.Fixtures32.largeHall
#print axioms MA.Fixtures32.riser
#print axioms MA.Fixtures32.internalStairs
#print axioms MA.Fixtures32.halfGap
#print axioms MA.Fixtures32.separateSites
#print axioms MA.Fixtures32.bathDoor
#print axioms MA.Fixtures32.sharedCounter
#print axioms MA.Fixtures32.twoRooms
#print axioms MA.Fixtures32.distant
#print axioms MA.Fixtures32.seats
#print axioms MA.Fixtures32.kneeDepth
