import Std
namespace MA.District35
-- https://devensec.com/rules-regs/decregs705.html
-- https://devensec.com/rules-regs/decregs707.html
-- https://devensec.com/rules-regs/decregs801.html
-- https://devensec.com/rules-regs/decregs802.html
-- https://devensec.com/rules-regs/decregs803.html
-- https://devensec.com/rules-regs/decregs804.html
-- https://devensec.com/rules-regs/decregs805.html
-- https://devensec.com/rules-regs/decregs807.html
-- https://devensec.com/rules-regs/decregs808.html
-- https://devensec.com/rules-regs/decregs809.html
-- https://devensec.com/rules-regs/decregs810.html

def review (bylaw complete historic adjacent site vicinity : Bool) :=
 bylaw && complete && historic && adjacent && site && vicinity
--% m974-60 | 974 CMR 7.05(2)(a)–(e) | 合法完整且重视历史意义，仍不能以相邻材质相容代替体量对场地与邻近建筑两方面适宜 | 仅审准则合取，假设整个设计与相邻建筑相容，未认定真实项目或裁量
theorem massing (s v : Bool) :
 ¬review true true true true s v ↔ s=false ∨ v=false := by
 cases s <;> cases v <;> decide

def exempt (plan sameExterior prompt diligent ordinary unchanged : Bool) :=
 (plan && sameExterior && prompt && diligent) || (ordinary && unchanged)
--% m974-62 | 974 CMR 7.07(1)(f),(2) | 同样是恢复外观，灾后重建需满足规划、一年内开工和勤勉推进；普通原样维护不按该开工时限判断 | 两类工作定性另给，非紧急及绿化路径，unchanged 包含设计材料颜色外观均未变
theorem disaster (p t d : Bool) :
 exempt p true t d false true ≠ exempt p true t d true true ↔
 p=false ∨ t=false ∨ d=false := by
 cases p <;> cases t <;> cases d <;> decide

def director (days : Nat) (none outside ratified : Bool) :=
 (decide (days≤21) && (none || outside), (none || outside) && ratified)
--% m974-62 | 974 CMR 7.07(4) | 负责人在二十一日内作出不适用认定并不自动生效，仍需公开会议追认 | 单一认定，无外部特征或均不属审查，分别记录按期与追认，逾期后果不判
theorem ratification (d : Nat) (r : Bool) (h : d≤21) :
 director d false true r=(true,false) ↔ r=false := by simp [director,h]

def delegation (authority licensed contractOnly : Bool) :=
 (authority && licensed,contractOnly)
--% m974-65 | 974 CMR 8.01 | 签订专业服务合同不替代转授职权所需的授权与执照，单凭合同会误纳缺一者 | 两位为服务方转授资质和另行签约，未认定实际转授，机构设立独立
theorem service (a l : Bool) :
 delegation a l true=(false,true) ↔ a=false ∨ l=false := by
 cases a <;> cases l <;> decide

inductive Cite where
 | plain (n : Nat)
 | f26
deriving DecidableEq
def adopted111 (c : Cite) := match c with
 | .f26 => false
 | .plain n => decide (n≠15 ∧ n≠16 ∧ n≠154)
--% m974-66 | 974 CMR 8.02(1)(a)–(b) | 把带字母的26F截成数字会误排第26节，纯数字节号中只另排15、16和154 | 正文以第111章为背景，仅核接纳清单，不推定各州法条现行效力
theorem suffixCode (n : Nat) :
 adopted111 .f26 ≠ adopted111 (.plain 26) ∧
 (adopted111 (.plain n)=false ↔ n=15 ∨ n=16 ∨ n=154) := by
 simp [adopted111] <;> omega

def siteCheck (allStaff removal contacted trained : Bool) :=
 allStaff && (!removal || (contacted && trained))
--% m974-67 | 974 CMR 8.03 Soil Management | 全员遵守政策不足以代替土方移除前的联络和培训，两阶段条件恰在任一额外步骤缺失时分离 | 仅行政合规，无作业方法，政策满足为独立输入，另见4.07
theorem stages (c t : Bool) :
 siteCheck true true c t ≠ siteCheck true false c t ↔ c=false ∨ t=false := by
 cases c <;> cases t <;> decide

abbrev siting (landfill : Bool) (wasteEdge buildingEdge minimum : Nat) :=
 minimum≤if landfill then wasteEdge else buildingEdge
--% m974-68 | 974 CMR 8.04(2)(a)–(b) | 同一阈值下误用主结构边缘会把不达标填埋场判为达标，恰在废物区较近且下限落在两距离之间 | 网页标题误作8.03，以正文8.04为准，均为至敏感受体最近距离，最低值另给
theorem edge (w b m : Nat) :
 (siting false w b m ∧ ¬siting true w b m) ↔ w<m ∧ m≤b := by simp [siting, and_comm]

def plans (reviewed necessary updated facility dec : Bool) :=
 reviewed && (!necessary || updated) && facility && dec
--% m974-68 | 974 CMR 8.04(3)(c) | 处理或焚烧设施无必要更新时仍要年度复核并保留公开副本与交委员会副本 | 预案内容及培训另核，facility 包括现场可公开查阅
theorem annual (r x y : Bool) :
 plans r false false x y ↔ r=true ∧ x=true ∧ y=true := by
 cases r <;> cases x <;> cases y <;> decide

def event (length : Nat) (host own promo : Bool) :=
 (decide (length≤14), decide (length=1) && host && own && promo)
--% m974-69 | 974 CMR 8.05(1),(3) | 自有场地合格主办者的促销活动，二至十四日处于可考虑发许可但失去一日豁免的区间 | 连续正日数，超过十四日仅排除这一路径，未承诺准许
theorem promotion (d : Nat) (h : 0<d) :
 event d true true true=(true,false) ↔ 2≤d ∧ d≤14 := by simp [event];omega

abbrev underground (buried total : Nat) := total≤5*buried
def duties (buried total qty cap : Nat) (zone : Bool) :=
 (decide (underground buried total) && zone, decide (underground buried total) && decide (qty>cap))
--% m974-71 | 974 CMR 8.07 | 质量埋地恰两成触发二区禁令，数量等于另列阈值却尚未触发超量许可；增加一单位不会解除禁令 | 假设质量按系统合计，燃料与外部数量界限已核，二元组为禁令与额外许可文字触发，不推批准
theorem twoThresholds (m cap : Nat) (h : 0<m) :
 duties m (5*m) cap cap true=(true,false) ∧ duties m (5*m) (cap+1) cap true=(true,true) ∧
 duties (m-1) (5*m) (cap+1) cap true=(false,false) := by
 have hh : ¬underground (m-1) (5*m) := by unfold underground;omega
 simp [duties,hh,show underground m (5*m) from Nat.le_refl _]

inductive Change where
 | tank | sewer | seal
def floorDrain (route : Change) (tankOK records sewerOpen permits plan : Bool) := match route with
 | .tank => tankOK && records
 | .sewer => sewerOpen && permits
 | .seal => plan
--% m974-72 | 974 CMR 8.08(3)(a)–(c) | 既有地漏改接合规罐但漏报清运记录不满足罐路径，永久封堵又独立要求送审废物计划，不能借用市政排污许可 | 对象已在适用范围且其他处理均满足，records 限已清运当时，plan 表示完整送审非认定批准
theorem choices (plan : Bool) :
 ¬floorDrain .tank true false true true plan ∧ floorDrain .sewer true false true true plan ∧
 (floorDrain .seal true false true true plan ↔ plan=true) := by simp [floorDrain]

def notice (hours : Nat) (paper writing email : Bool) := decide (hours≤48) && paper && writing && email
abbrev report (days : Nat) := days≤14
--% m974-73 | 974 CMR 8.09 Public Notification (a)–(b) | 按时向州报表不能弥补路牌通知逾四十八小时，两套程序要件相互独立 | 假设其他通知齐备，小时从声明或接到州通知算，报表从生效日算，不推逾期永久失权
theorem separateClocks :
 ¬notice 49 true true true ∧ report 14 ∧ notice 48 true true true ∧ ¬report 15 := by decide

def penalties (days : Nat) := if days<2 then 0 else 100+300*(days-2)
--% m974-73 | 974 CMR 8.09 Penalties (a) | 自首次违法起每日一项，连续至少两违法日若一律按三百美元累计将多算五百 | 仅SWSE并已通知，每日均行使裁量，首日书面警告，未决同日多项
theorem warning (n : Nat) (h : n≥2) :
 300*n-penalties n=500 := by simp [penalties,show ¬n<2 by omega];omega

def needSensor (date : Nat) (service working : Bool) :=
 (decide (20111101<date) || service) && !working
--% m974-73 | 974 CMR 8.09 Controls (b) | 既有地下灌溉系统安装恰在指定日，后来维修与否只有在缺少正常传感器时才会改变补装要求 | 日期按年月日，原文November 1双逗号按2011年11月1日，限该项改造
theorem serviceDay (working : Bool) :
 needSensor 20111101 true working ≠ needSensor 20111101 false working ↔ working=false := by
 cases working <;> decide

def pool (tenths days : Nat) (significant nuisance : Bool) :=
 !significant && !nuisance && decide (tenths<10) && decide (days≥7)
--% m974-74 | 974 CMR 8.10(6)(l) | 恰一周后十分之九与一整ppm只有在无妨扰且非显著污染源时才出现豁免分离 | 仅该类非雨水例外，不裁其他排放及许可
theorem chlorine (s n : Bool) :
 pool 9 7 s n ≠ pool 10 7 s n ↔ s=false ∧ n=false := by
 cases s <;> cases n <;> decide

def emergency (actual threatened imminent necessary : Bool) :=
 (actual || threatened) && imminent && necessary
--% m974-74 | 974 CMR 8.10(7) | 只等实际排放会漏掉尚处威胁但危害迫近且暂停确有必要的免预先书面通知场合 | 已有权限，仅可暂停，不推必须暂停
theorem threat (t i n : Bool) :
 emergency false t i n ≠ emergency false false i n ↔ t=true ∧ i=true ∧ n=true := by
 cases t <;> cases i <;> cases n <;> decide

abbrev costNotice (complete sent : Nat) := complete≤sent ∧ sent≤complete+30
abbrev protest (received filed : Nat) := received≤filed ∧ filed≤received+30
--% m974-74 | 974 CMR 8.10(9)(c) | 完工后三十日发费用通知并当日收到，收件人到完工后第六十日仍可提出书面异议，误从完工起算会拒收 | 两个期间分别计算，假设同日收件，未计算后续留置及利息
theorem cumulative (d : Nat) :
 costNotice d (d+30) ∧ protest (d+30) (d+60) ∧ ¬protest d (d+60) := by
 unfold costNotice protest;omega

def maximum (whole : Nat) (partialDay : Bool) := 300*(whole+if partialDay then 1 else 0)
--% m974-74 | 974 CMR 8.10(9)(d),(g) | 同一持续违法多占一个不同日期的部分时段即多一项三百美元罚款上限，未排除其他救济 | 整日数外另有一个受影响日期，属于最高额，非判处额，不计同日多违法
theorem fraction (n : Nat) :
 maximum n true=maximum n false+300 := by simp [maximum,Nat.mul_add]

end MA.District35
#print axioms MA.District35.massing
#print axioms MA.District35.disaster
#print axioms MA.District35.ratification
#print axioms MA.District35.service
#print axioms MA.District35.suffixCode
#print axioms MA.District35.stages
#print axioms MA.District35.edge
#print axioms MA.District35.annual
#print axioms MA.District35.promotion
#print axioms MA.District35.twoThresholds
#print axioms MA.District35.choices
#print axioms MA.District35.separateClocks
#print axioms MA.District35.warning
#print axioms MA.District35.serviceDay
#print axioms MA.District35.chlorine
#print axioms MA.District35.threat
#print axioms MA.District35.cumulative
#print axioms MA.District35.fraction
