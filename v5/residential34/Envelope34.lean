import Std
namespace MA.Envelope34
-- https://www.mass.gov/doc/10th-edition-residential-chapter-2-definitions/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-3-building-planning/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-4-foundations-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-5-floors-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-6-wall-construction-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-7-wall-coverings-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-8-roof-ceiling-construction-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-9-roof-assemblies-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-10-masonry-fireplaces-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-11-energy-efficiency-amendments/download

def coastal (inside marine : Bool) (mm : Nat) := inside && marine && decide (mm≥457)
--% m780-51-99-130 | 780 CMR 51.00 R202 COASTAL A ZONE | 达到波高数值不能替代非河流主洪源条件，单看范围与波高会多纳河流主导地块 | 只用文本公制值，inside 包含特别洪区、向陆位置和划定内界，marine 为列明潮汐等来源
theorem waveAlone (inside : Bool) (mm : Nat) :
 coastal inside true mm≠coastal inside false mm ↔ inside=true ∧ mm≥457 := by
 cases inside <;> simp [coastal]

abbrev windBar (speed : Nat) (special within : Bool) :=
 speed≥140 ∧ ¬(special=true ∧ within=true)
--% m780-51-100-130 | 780 CMR 51.00 R301.2.1.1 | 140英里每小时界限以上，三类例外结构仍须在各自引用限制内，单凭结构类型不能排除一般禁用 | special 限混凝土、结构保温板、冷弯薄壁钢轻型骨架，限判断该排除规则
theorem limitations (s : Nat) :
 (windBar s true false ∧ ¬windBar s true true) ↔ s≥140 := by simp [windBar]

abbrev alternative (units area garage : Nat) := units=3 ∧ area+garage<12000
--% m780-51-100-130 | 780 CMR 51.00 R313.1 | 三单元联排把车库从汇总面积中漏掉会误开13D选项，当且仅当其余部分不足12000而合计已达 | 新建，平方英尺，计入地下室与完工可居阁楼，防火墙不拆分，不判断其他系统
theorem garageCount (a g : Nat) :
 (alternative 3 a 0 ∧ ¬alternative 3 a g) ↔ a<12000 ∧ 12000≤a+g := by
 simp [alternative]

abbrev standalone (ordinary finished basement : Nat) (oldChangeNoSystem : Bool) :=
 ordinary+finished+basement>14400 ∧ oldChangeNoSystem=false
--% m780-51-100-130 | 780 CMR 51.00 313.2.1 | 一二户型普通面积恰14400时，新增计入的完工可居阁楼面积和把车库误计入结果不同，既有无系统改扩建例外另计 | 假设没有其他触发，车库不计，面积平方英尺，首参数已排除阁楼地下室车库
theorem detached (g : Nat) (h : g>0) :
 ¬standalone 14400 0 0 false ∧ standalone 14400 g 0 false ∧
 ¬standalone 14400 g 0 true := by simp [standalone,h]

def co (outsideTen bedroomFuel inside everyStory : Bool) :=
 outsideTen && (!bedroomFuel || inside) && everyStory
--% m780-51-100-130 | 780 CMR 51.00 R315.3 | 逐层和卧区外距离要求已满足，卧室或相连浴室有燃烧器具时仍需卧室内警报 | 单一卧区和卧室，逐层已含地窖与地下室，爬行空间及不可居阁楼排除
theorem bedroom (fuel : Bool) :
 co true fuel false true≠co true fuel true true ↔ fuel=true := by cases fuel <;> decide

def gradeLot (fall : Nat) (approved away temporary finalDamage : Bool) :=
 decide (fall≥6) && approved && away && !temporary && !finalDamage
--% m780-51-101-130 | 780 CMR 51.00 R401.3 | 竣工坡降和排水地点满足仍不能消除施工期邻地受损情形的违反 | 前十英尺落差英寸，approved 表示无危险的规定收集点，temporary 指施工临时整地致损
theorem ongoing (n : Nat) :
 (gradeLot n true true false false ∧ ¬gradeLot n true true true false) ↔ n≥6 := by
 simp [gradeLot]

abbrev joints (depth thick x y : Nat) (atChanges : Bool) :=
 4*depth≥thick ∧ depth≥4 ∧ x≤30 ∧ y≤30 ∧ atChanges=true
--% m780-51-102-130 | 780 CMR 51.00 R506.1.1 | 未走配筋省略路径时，恰一英寸深且间隔均三十英尺的控制缝，厚度超过四英寸即不满足深度 | 深厚均以四分之一英寸计，假设宽长变化处均已设置，不推设计可行性
theorem depthFloor (t : Nat) :
 (joints 4 t 30 30 true ↔ t≤16) ∧ ¬joints 4 t 30 31 true := by
 simp [joints] <;> omega

def wallExempt (area : Nat) (cold one isolated : Bool) :=
 cold && one && isolated && decide (area<600)
--% m780-51-103-130 | 780 CMR 51.00 R602.10 | 把不足六百平方英尺当成不超过，误判恰在同时具备无空调、单层及热隔离的六百平方英尺房间 | cold 代表非调温空间，数值为整平方英尺，仅该新增例外
theorem exactRoom (a : Nat) (cold one iso : Bool) :
 ((cold && one && iso && decide (a≤600)) ∧ ¬wallExempt a cold one iso) ↔
 cold=true ∧ one=true ∧ iso=true ∧ a=600 := by
 cases cold <;> cases one <;> cases iso <;> simp [wallExempt] <;> omega

def dispense (lib adjusted mandated : Bool) := !lib && adjusted && !mandated
--% m780-51-103-130 | 780 CMR 51.00 R602.10.4.3 Exception 3 | 适当调整支撑长度仍不能覆盖LIB方法排除或R302.6的独立要求 | 限内侧石膏板省略例外，实际表值及防火独立事实另核
theorem finish (l m : Bool) :
 ¬dispense l true m ↔ l=true ∨ m=true := by cases l <;> cases m <;> decide

def ceiling (ordinary manufactured fastener tableOK : Bool) :=
 !(ordinary || manufactured) || (fastener && tableOK)
--% m780-51-104-130 | 780 CMR 51.00 R702.3.5.2 | 对受管预制建筑，若只核普通房屋将漏掉纯粘接及虽机械连接但不符表两种情形 | 石膏板顶棚，ordinary 与 manufactured 指受管非预制或预制，未评价混合工法
theorem factory (f t : Bool) :
 (ceiling false false f t ∧ ¬ceiling false true f t) ↔ f=false ∨ t=false := by
 cases f <;> cases t <;> decide

abbrev spanOK (run tableLimit : Nat) := run≤tableLimit
--% m780-51-105-130 | 780 CMR 51.00 R802.4.1 | 以斜长代替水平投影会错误排除的恰是允许跨度落在投影至斜长的左闭右开区间 | 表内材种等级荷载，给定同单位跨度上限，非计算结构承载力
theorem projected (run slope lim : Nat) (h : run≤slope) :
 (spanOK run lim≠spanOK slope lim) ↔ run≤lim ∧ lim<slope := by
 unfold spanOK
 by_cases a : run≤lim <;> by_cases b : slope≤lim <;> simp [a,b] <;> omega

def covering (conflict instructions codeOK energy : Bool) :=
 instructions && (conflict || codeOK) && energy
--% m780-51-106-130 | 780 CMR 51.00 R901.1,R905.1 | 厂家说明与该节冲突时服从说明也不能免除翻修屋面的第十一章节能义务 | 限单一冲突事项，无相反评价报告，未冲突条款已满足，energy 指独立适用要求
theorem reroof (conflict energy : Bool) :
 covering conflict true false energy ↔ conflict=true ∧ energy=true := by simp [covering]

def chimney (sound durable tight evacuation : Bool) :=
 sound && durable && tight && evacuation
--% m780-51-107-130 | 780 CMR 51.00 R1001.1及图注 | 图中H、J、S不适用不能排除烟密与安全排气两个独立要求，任一不满足即不足 | 仅在其余适用图示、结构耐久及第三四章均满足时检文字条件
theorem legend (tight exhaust : Bool) :
 ¬chimney true true tight exhaust ↔ tight=false ∨ exhaust=false := by
 cases tight <;> cases exhaust <;> decide

def ev (units ordinance ready : Nat) (allAcross : Bool) :=
 allAcross || decide (min units ordinance≤ready)
--% m780-51-108-130 | 780 CMR 51.00 R404.4 Table exceptions 1–2 | 联排每户一位的数量与地方上限合并，未达此数时仅有部分非预留位隔公共路权并不足 | 地方有明确车位数，allAcross 针对全部非预留位，仅计数量与视为满足，不处理电气替代
theorem parking (u o n : Nat) :
 ev u o n true ≠ ev u o n false ↔ n<u ∧ n<o := by
 simp [ev] <;> omega

abbrev hers (design built threshold : Nat) := design≤threshold ∧ built≤threshold
--% m780-51-108-130 | 780 CMR 51.00 R406.5及表 | 新建双项能源路径按表58对比无项52，两个评分中较高者为53到58时且仅此时由不通过转为通过 | 整数HERS，发电抵扣前，同一假设评分；分组及围护等另核，不解决R406.3保留交叉引用
theorem rating (d b : Nat) :
 (hers d b 58 ∧ ¬hers d b 52) ↔ 53≤max d b ∧ max d b≤58 := by
 unfold hers;omega

abbrev zone (area1 area2 : Nat) := area1≥80 ∧ area2≥80 ∧ area1+area2≥150
--% m780-51-108-130 | 780 CMR 51.00 Appendix RB103.3 | 小型联排恰分成两块区域时，即使总面积已到150也至少还差10才可能同时满足分块下限 | 非增建，三层以内每户不超2000，两块均净宽够，净平方英尺，适用前提与例外另核
theorem splitZone (n : Nat) :
 (∃ x y, x+y=n ∧ zone x y) ↔ n≥160 := by
 constructor
 · rintro ⟨x,y,he,h⟩;unfold zone at h;omega
 · intro h;exact ⟨80,n-80,by unfold zone;omega⟩

end MA.Envelope34
#print axioms MA.Envelope34.waveAlone
#print axioms MA.Envelope34.limitations
#print axioms MA.Envelope34.garageCount
#print axioms MA.Envelope34.detached
#print axioms MA.Envelope34.bedroom
#print axioms MA.Envelope34.ongoing
#print axioms MA.Envelope34.depthFloor
#print axioms MA.Envelope34.exactRoom
#print axioms MA.Envelope34.finish
#print axioms MA.Envelope34.factory
#print axioms MA.Envelope34.projected
#print axioms MA.Envelope34.reroof
#print axioms MA.Envelope34.legend
#print axioms MA.Envelope34.parking
#print axioms MA.Envelope34.rating
#print axioms MA.Envelope34.splitZone
