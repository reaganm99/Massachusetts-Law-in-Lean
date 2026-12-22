import Std
namespace MA.Radio35
-- https://devensec.com/rules-regs/decregs1002.html
-- https://devensec.com/rules-regs/decregs1003.html
-- https://devensec.com/rules-regs/decregs1004.html
-- https://devensec.com/rules-regs/decregs1005.html
-- https://devensec.com/rules-regs/decregs1006.html
-- https://devensec.com/rules-regs/decregs1007.html
-- https://devensec.com/rules-regs/decregs1008.html
-- https://devensec.com/rules-regs/decregs1009.html
-- https://devensec.com/rules-regs/decregs1010.html
-- https://devensec.com/rules-regs/decregs1011.html
-- https://devensec.com/rules-regs/decregs1012.html
-- https://devensec.com/rules-regs/decregs1013.html

def applies (preempted : Bool) := !preempted
--% m974-78 | 974 CMR 10.02 | 把共享设施另一用户的豁免移植给本用户会错判，恰在仅另一方有优先法豁免时 | 单项设施，是否因联邦或州法排除当地监管另核，不自动推定业余无线电一律免除
theorem independent (own other : Bool) :
 applies own ≠ applies (own || other) ↔ own=false ∧ other=true := by
 cases own <;> cases other <;> decide

def colocated (carriers mounts : Nat) (ground existing : Bool) :=
 decide (carriers>1) && ((ground && decide (mounts=1)) || (existing && decide (mounts>1)))
--% m974-79 | 974 CMR 10.03 CO-LOCATION | 单个地面支架与既有楼上多个支架是不同路径，两家运营商共用一个楼上支架不能仅凭主体数量满足该定义 | 地面与楼上分开，existing 指楼上或既有结构并且非地面支架，未判许可
theorem mounts (n : Nat) (h : n>1) :
 colocated n 1 true false ∧ ¬colocated n 1 false true ∧ colocated n 2 false true ∧
 ¬colocated 1 2 false true := by simp [colocated,h]

abbrev grade (first outer top boundary : Nat) :=
 top-(if boundary>5 then first else min first outer)
--% m974-79 | 974 CMR 10.03 GRADE, HEIGHT | 地界超过五英尺时误纳带外低点会虚增设施测高，误差等于两处最低点落差 | 只检地界超过五英尺时，first 为五英尺带内最低标高，outer 为带外至地界最低标高，均非负
theorem outsideGrade (i o t b : Nat) (h : b>5) (j : o<i) (k : i≤t) :
 t-min i o=grade i o t b+(i-o) := by simp [grade,h];omega

def publicHearing (distance : Nat) (newBuild levelOne boundaryWork : Bool) :=
 (newBuild && !levelOne) || (boundaryWork && decide (distance≤500))
--% m974-80 | 974 CMR 10.04(3)(a)–(b) | 新建伪装设施一般属一级，但地块进入边界五百英尺带时二级听证例外优先；纯既有塔共址扩展排除该触发 | 英尺计地块至边界，非共址新建；共址分支只指既有结构且无独立新建安装扩大，非免建筑许可
theorem boundary (d : Nat) :
 (publicHearing d true true true ∧ ¬publicHearing d false true false) ↔ d≤500 := by
 simp [publicHearing]

def renewal (request checked required posted : Bool) :=
 request && checked && (!required || posted)
--% m974-80 | 974 CMR 10.04(2) | 即使提前追加担保也未免除书面申请与担保审查；已申请且审查后仅在被要求时未追加才不满足 | 五年续期仅必要程序，基本担保充分，决定仍可裁量
theorem surety (required posted : Bool) :
 ¬renewal true true required posted ↔ required=true ∧ posted=false := by
 cases required <;> cases posted <;> decide

def radius4 (h : Nat) := if h≥100 then 2 else 1
def extra (h : Nat) := if h≥100 then 2 else if h>60 then 1 else 0
--% m974-81 | 974 CMR 10.05(3)–(4) | 仅要求一副额外天线且搜索半径仍为四分之一英里的区间恰为61至99英尺；一百处两项同时升档 | 整英尺，半径按四分之一英里，额外数不含申请人，零只表示本款无新增数量
theorem tiers (h : Nat) :
 ((extra h=1 ∧ radius4 h=1) ↔ 61≤h ∧ h≤99) ∧ (extra 100,radius4 100)=(2,2) := by
 by_cases a : h≥100 <;> by_cases b : h>60 <;> simp [extra,radius4,a,b] <;> omega

def visual (view historic integrated concealed : Bool) :=
 !(view || historic) || integrated || concealed
--% m974-82 | 974 CMR 10.06(1) | 仅检查历史区并仅允许伪装会同时漏掉视域区和误排融入建筑的设施 | 按任一区域即适用，排除其他独立外观要求
theorem distinctDistricts :
 ¬visual true false false false ∧ visual false true true false ∧ visual true true false true := by decide

abbrev parcel (area height clear : Nat) := area≥2500 ∧ height+10≤clear
--% m974-82 | 974 CMR 10.06(2)(a),(3)(b),(d) | 正常退距时扩大场地不能弥补与输电线距离不足，高度恰增加一英尺即失格的距离可精确给出 | 仅面积及退距两项，无已准减让，排除在线塔共址，整英尺、平方英尺
theorem transmission (a h d : Nat) :
 (parcel a h d ∧ ¬parcel a (h+1) d) ↔ a≥2500 ∧ d=h+10 := by unfold parcel;omega

abbrev normalLimit (area h : Nat) (exceptionFound : Bool) :=
 area≤500 ∧ (h≤100 ∨ exceptionFound=true)
--% m974-83 | 974 CMR 10.07(1)–(3) | 特殊情况认定只放开通常高度门槛，改变这两项筛选结果恰在基座不超五百且塔高超过一百 | 决定由委员会或负责人作出，未推无限增高，基座按正文字义平方英尺
theorem exceptional (a h : Nat) :
 (normalLimit a h true ∧ ¬normalLimit a h false) ↔ a≤500 ∧ 100<h := by
 simp [normalLimit] <;> omega

abbrev temporary (construction : Bool) (days height : Nat) (permit : Bool) :=
 permit=true ∧ height≤50 ∧ days≤if construction then 30 else 5
--% m974-84 | 974 CMR 10.08(3)(a)–(b) | 相同临时许可下施工过渡与特别活动用设施适用结果不同恰在高度不超五十且第六至三十日的期间 | 两种专用目的互斥，整数日与英尺，限非持牌运营商用户路径
theorem interim (d h : Nat) (p : Bool) :
 (temporary true d h p ∧ ¬temporary false d h p) ↔ p=true ∧ h≤50 ∧ 6≤d ∧ d≤30 := by
 cases p <;> simp [temporary] <;> omega

def attachedLight (repair ordered shield cutoff : Bool) (reading : Nat) :=
 (repair || ordered) && shield && cutoff && decide (reading=0)
--% m974-85 | 974 CMR 10.09 Lighting | 修理安装期或联邦机关要求仅改变附灯禁令路径，并不直接满足相邻遮蔽、地界截光和测值要求 | 仅同时受场地照明条件规制者，读数为十分之一英尺烛光，假设无优先法冲突
theorem boundaryLight (r f : Bool) (v : Nat) :
 (attachedLight r f true true v ∧ ¬attachedLight r f false true v) ↔
 (r=true ∨ f=true) ∧ v=0 := by simp [attachedLight]

def containment (volume capacity : Nat) (sealedFloor indoors covered : Bool) :=
 sealedFloor && (indoors || covered) && decide (10*capacity≥11*volume)
--% m974-86 | 974 CMR 10.10(5) | 室外有盖且地面密封时，恰为原体积的容量对任何正体积均不足，最小整数容量是十一倍体积除十上取整 | 同一体积单位，已满足围闭等其余条件，不判材料分类
theorem integerVolume (v c : Nat) (h : 0<v) :
 (containment v c true false true ↔ c≥(11*v+9)/10) ∧
 ¬containment v v true true false := by simp [containment];omega

def findings (two general co conceal visualOK : Bool) :=
 general && (!two || ((co || conceal) && visualOK))
--% m974-87 | 974 CMR 10.11 | 一般合规成立时二级审查额外缺口恰在两类善意努力均无或选址视觉减损不足 | 努力不等于成功，模型核肯定性事实组合，不断言法定必批或必拒
theorem goodFaith (c m v : Bool) :
 findings false true c m v ≠ findings true true c m v ↔
 (c=false ∧ m=false) ∨ v=false := by
 cases c <;> cases m <;> cases v <;> decide

def guarantees (construction loss removal annual director : Bool) :=
 construction && (loss || (annual && director)) && removal
--% m974-88 | 974 CMR 10.12 | 年度合额保险已交且主管同意时仅灾损担保可豁免，施工与拆除担保仍不可互替 | removal 含不可取消及恢复土地额度要求，未处理其他附加担保
theorem coveredLoss (c r : Bool) :
 (guarantees c false r true true ∧ ¬guarantees c false r true false) ↔
 c=true ∧ r=true := by simp [guarantees]

abbrev piece (moved removed : Nat) := moved≤removed ∧ removed≤moved+6
abbrev site (ceased removed : Nat) := ceased≤removed ∧ removed≤ceased+12
--% m974-89 | 974 CMR 10.13(1)–(2) | 多天线设施顶端天线移位与停运同月，统一拆除在第七至十二个月仅满足整体期限，未满足原支撑段期限 | 无延长，月周年计，支撑段也在统一拆除时才移除，不拟制两触发总是同时
theorem earlierDeadline (s t : Nat) :
 (site s t ∧ ¬piece s t) ↔ s+7≤t ∧ t≤s+12 := by unfold site piece;omega

--% m974-89 | 974 CMR 10.13(1)–(2) | 顶端天线移位与场址停运相隔半年时两截止日才重合，若停运更早超过半年则整体期限更早 | 多天线，月序号，不计延长，比较各自截止时刻而非拆除实际顺序
theorem offset (s m : Nat) :
 (s+12=m+6 ↔ m=s+6) ∧ (s+12<m+6 ↔ m>s+6) := by omega

end MA.Radio35
#print axioms MA.Radio35.independent
#print axioms MA.Radio35.mounts
#print axioms MA.Radio35.outsideGrade
#print axioms MA.Radio35.boundary
#print axioms MA.Radio35.surety
#print axioms MA.Radio35.tiers
#print axioms MA.Radio35.distinctDistricts
#print axioms MA.Radio35.transmission
#print axioms MA.Radio35.exceptional
#print axioms MA.Radio35.interim
#print axioms MA.Radio35.boundaryLight
#print axioms MA.Radio35.integerVolume
#print axioms MA.Radio35.goodFaith
#print axioms MA.Radio35.coveredLoss
#print axioms MA.Radio35.earlierDeadline
#print axioms MA.Radio35.offset
