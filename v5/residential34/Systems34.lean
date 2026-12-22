import Std
namespace MA.Systems34
-- https://www.mass.gov/doc/10th-edition-residential-chapter-12-mechanical-administration/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-13-general-mechanical-system-requirements/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-14-heating-and-cooling-equipment-and-appliances-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-16-duct-systems-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-17-combustion-air-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-18-chimneys-and-vents-amendments/download
-- https://www.mass.gov/doc/10th-edition-residential-appendices-appendix-aa-sizing-and-capacities-of-gas-piping/download

def mechanical (permanent environment explicit : Bool) := (permanent && environment) || explicit
--% m780-51-109-129 | 780 CMR 51.00 M1201.1 | 仅按固定环境控制系统筛选会漏掉明文列举而不同时满足固定和环境用途的设备 | 只判章节范围，专业代码执法与保留条件另查
theorem express (a b c : Bool) :
 (mechanical a b c ∧ ¬(a && b)) ↔ c=true ∧ (a=false ∨ b=false) := by
 cases a <;> cases b <;> cases c <;> decide

def label (boiler factory agency content stamped : Bool) :=
 factory && agency && content && (!boiler || stamped)
--% m780-51-110-129 | 780 CMR 51.00 M1303.2 | 合规厂标与法定盖印不是同一件事，单纯暖风炉与锅炉在有厂标无盖印时结果分离 | 固体燃料，两者标签均永久清晰且含类型与适用项，炉不带另列压力部件
theorem stamp (stampOK : Bool) :
 label false true true true stampOK ≠ label true true true true stampOK ↔ stampOK=false := by
 cases stampOK <;> decide

def oldAppliance (old other town fire building : Bool) :=
 old && other && (building || (town && fire))
--% m780-51-111-129 | 780 CMR 51.00 M1401.6 | 旧固体燃料器具早于列名要求仍需检查，只有消防检查的事实不能代替城镇启用该检查人的条件 | 仅此沿用许可，其他安装条件给定，排除另有规定的壁炉炉具
theorem appointed (town : Bool) :
 oldAppliance true true town true false ↔ town=true := by simp [oldAppliance]

def insulation (discrepancy chapter11 duct : Bool) :=
 chapter11 && (discrepancy || duct)
--% m780-51-113-129 | 780 CMR 51.00 M1601.4.6 | 相对机械地同时强制两项，优先适用能耗章仅在确有冲突、能耗满足而局部要求未满足时改变结果 | 同一风管保温安装事项，未冲突部分均须满足，冲突本身不是由不合格推得
theorem priority (d e l : Bool) :
 insulation d e l≠(e && l) ↔ d=true ∧ e=true ∧ l=false := by
 cases d <;> cases e <;> cases l <;> decide

def airMethods (fireplace stove direct : Bool) := !(fireplace || stove || direct)
--% m780-51-114-129 | 780 CMR 51.00 M1701.1 | 仅按直排排除本章方法会误纳非直排壁炉及壁炉炉具 | 只判本章方法排除，未排除燃气等其他法规
theorem methods (p s d : Bool) :
 airMethods p s d ≠ (!d) ↔ d=false ∧ (p=true ∨ s=true) := by
 cases p <;> cases s <;> cases d <;> decide

def commonFlue (gas fire together : Bool) := (gas || fire) && together
--% m780-51-115-129 | 780 CMR 51.00 M1801.12 Exception | 即使248或527允许共用，仅有分别运行条件而无同时运行容量仍不能满足本例外 | 两项外部许可及容量为独立已核事实，不推定实际安装合法
theorem simultaneous (g f : Bool) :
 commonFlue g f true ≠ commonFlue g f false ↔ g=true ∨ f=true := by
 cases g <;> cases f <;> decide

def protection (first second addition : Bool) :=
 if (first && second) || (addition && (first || second)) then (true,true) else (first,second)
--% m780-51-125-129 | 780 CMR 51.00 AJ101.2,AJ102.3.1,AJ112.4.1.1 | 两户既有房仅一户新增卧室，若属于引发AJ102.3的增建则另一户也受全楼要求；仅室内改造不能据此扩展 | 将AJ112特别条款叠加解释，假定施工分类已定、无其他触发，输出为两户防护范围
theorem roomVsAddition (a b : Bool) :
 protection a b true≠protection a b false ↔ a≠b := by cases a <;> cases b <;> decide

abbrev fullRebuild (opened total : Nat) := 2*opened>total
--% m780-51-125-129 | 780 CMR 51.00 AJ102.3.2 | 重建开放至框架的范围恰一半不触发本款，改用至少一半会误纳且整数等分母必须为偶数 | 同一法定分母的等量计量，未指定实务面积算法，排除增卧室等独立触发
theorem threshold (t : Nat) :
 (∃ n, n≤t ∧ 2*n≥t ∧ ¬fullRebuild n t) ↔ t%2=0 := by
 constructor
 · rintro ⟨n,_,h,k⟩;unfold fullRebuild at k;omega
 · intro h;exact ⟨t/2,by unfold fullRebuild;omega⟩

def solarScope (roof shade : Nat) (newSystem failsPlan : Bool) :=
 decide (roof≥600) && !newSystem && decide (shade≤70) && !failsPlan
--% m780-51-125-129 | 780 CMR 51.00 AT101.1,AT103.1 | 满六百平方英尺朝向条件时，年阴影率七十与七十一的适用差别要求既无永久可再生系统也不落入图纸例外 | 新建非增建，取合规朝向面积，百分数整数，仅判断范围，不自动修补AU编号
theorem daylight (r : Nat) (s f : Bool) :
 solarScope r 70 s f ≠ solarScope r 71 s f ↔ r≥600 ∧ s=false ∧ f=false := by
 cases s <;> cases f <;> simp [solarScope]

def radon (newWork highCounty approvedActive : Bool) :=
 (newWork && highCounty,newWork && highCounty && approvedActive,false)
--% m780-51-125-129 | 780 CMR 51.00 AF101.1 | 高潜势列名县新建改用获准主动措施不改变适用范围，也不产生把氡测试当入住证条件的权力 | 三位是适用、主动替代许可、该附录测试门槛，仅所列三类测试，不表示必发证
theorem occupancy :
 radon true true true=(true,true,false) ∧ radon true true false=(true,false,false) := by decide

end MA.Systems34
#print axioms MA.Systems34.express
#print axioms MA.Systems34.stamp
#print axioms MA.Systems34.appointed
#print axioms MA.Systems34.priority
#print axioms MA.Systems34.methods
#print axioms MA.Systems34.simultaneous
#print axioms MA.Systems34.roomVsAddition
#print axioms MA.Systems34.threshold
#print axioms MA.Systems34.daylight
#print axioms MA.Systems34.occupancy
