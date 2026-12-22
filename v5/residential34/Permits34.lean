import Std
namespace MA.Permits34
-- https://www.mass.gov/doc/10th-edition-chapter-110r1-concrete-testing-laboratories-licensing/download
-- https://www.mass.gov/doc/10th-edition-chapter-110r2-concrete-field-testing-technician-licensing/download
-- https://www.mass.gov/doc/10th-edition-chapter-110r3-manufactured-buildings/download
-- https://www.mass.gov/doc/10th-edition-chapter-110r4-registration-of-native-lumber-producers/download
-- https://www.mass.gov/doc/10th-edition-chapter-110r5-licensing-of-construction-supervisors/download
-- https://www.mass.gov/doc/10th-edition-chapter-110r7-certification-of-inspectors-of-buildings-building-commissioners-and-local-inspectors/download
-- https://www.mass.gov/doc/10th-edition-chapter-115-appendices/download
-- https://www.mass.gov/doc/10th-edition-residential-chapter-1-scope-and-application/download

abbrev vacancy (notice filled : Nat) := notice≤7 ∧ filled≤30
--% m780-51-91-130 | 780 CMR 110.R1.5.3 | 空缺报告与补人并非连续两个期限，及时报告后若再给三十日会产生恰为报告延迟天数的误判窗口 | 限规定人员岗位，自空缺同日起算，天数非日期换算，不讨论任职资格
theorem replacement (n f : Nat) (h : n≤7) :
 (f≤n+30 ∧ ¬vacancy n f) ↔ 30<f ∧ f≤30+n := by unfold vacancy;omega

def field (controlled test inspect grade1 : Bool) :=
 !(controlled && (test || inspect)) || grade1
--% m780-51-92-130 | 780 CMR 110.R2.2–3,5 | 在施工控制范围内只做现场检查仍须持证，把书面实操完成误作已获证会漏掉未发证者 | 工程范围已定，仅比较ACI一级证书要求，考试两部分完成不推定获证
theorem inspection (issued written practical : Bool) :
 (written && practical)=true ∧ ¬field true false true issued ↔
 written=true ∧ practical=true ∧ issued=false := by
 cases issued <;> cases written <;> cases practical <;> decide

def relocation (prior localOK change : Bool) := prior && localOK && !change
def inspectChange (occupancy verified : Bool) := (occupancy,occupancy && !verified)
--% m780-51-93-130 | 780 CMR 110.R3.1.3 | 有原麻州标牌且当地批准荷载，变更占用分类仍失去移设例外；原图可核实只免相应拆解，不免第三方检查 | 单一占用变更，第二位为本视角下不能援用免拆的范围，非认定实际必须拆解
theorem oldPlans (v : Bool) :
 ¬relocation true true true ∧ (inspectChange true v).1=true ∧
 ((inspectChange true v).2=false ↔ v=true) := by cases v <;> decide

abbrev dualNotice (office official start : Nat) :=
 office+48≤start ∧ official+48≤start
--% m780-51-93-130 | 780 CMR 110.R3.8.1.1 | 安装前两份通知按较晚的一份计算，提前通知一方不能抵消另一方不足48小时 | 时刻按整小时，已由合格CSL代理，单指安放连接开始前的通知
theorem latest (a b t : Nat) :
 dualNotice a b t ↔ max a b+48≤t := by unfold dualNotice;omega

def identifying (stamp precut remade cert ownMill : Bool) :=
 (stamp && ownMill) || ((precut || remade) && cert)
--% m780-51-94-130 | 780 CMR 110.R4.2.2–4 | 对无印章木材，同信息证书只对预切或再加工件替代印章；他厂专用章不能代替本厂章 | 证书含全项，其他登记及木种条件满足，不评违法用章责任
theorem certificate (p r : Bool) :
 (identifying false p r true true ↔ p=true ∨ r=true) ∧
 ¬identifying true false false false false := by cases p <;> cases r <;> decide

def cease (sanction entered stay : Bool) := sanction && !(entered && stay)
--% m780-51-94-130 | 780 CMR 110.R4.3.1–2 | 正式暂停后立即停产，已提上诉与未上诉结论分离仅在有专门听证的中止令时 | 限暂停或撤销已经生效的生产者，中止令有效期间，不延伸至拒绝续期
theorem noStay (stay : Bool) :
 cease true true stay≠cease true false false ↔ stay=true := by cases stay <;> decide

abbrev ownerRule (built : Nat) (hired supervises erection : Bool) :=
 built≤1 ∧ (hired=false ∨ supervises=true) ∧ erection=false
--% m780-51-95-130 | 780 CMR 110.R5.1.2,110.R5.1.3.1 | 雇人施工时即使本人监督，普通工程和预制楼现场搭建两路径也仅在两年内不超一栋时分离 | 假定所有、居住意图及用途成立，需许可，限房主本人豁免
theorem contractor (n : Nat) (s : Bool) :
 (ownerRule n true s false ∧ ¬ownerRule n true s true) ↔ n≤1 ∧ s=true := by simp [ownerRule]

abbrev scored (localJob : Bool) (application passed : Nat) :=
 application≤6 ∧ passed≤if localJob then 12 else 18
--% m780-51-96-130 | 780 CMR 110.R7.1.7.4(2)–(4),(7) | 附条件任职两类通过期限分歧恰在前六月申请并于第十三至十八月通过 | 任职月序数，未获延长，建筑检查官已先获地方检查员认证，按截至期限检查
theorem schedules (a p : Nat) :
 (scored false a p ∧ ¬scored true a p) ↔ a≤6 ∧ 13≤p ∧ p≤18 := by simp [scored];omega

def eligible (already : Nat) (petition cause attempted : Bool) :=
 petition && cause && attempted && decide (already<3)
--% m780-51-96-130 | 780 CMR 110.R7.1.7.4.1 | 书面请求及理由俱全仍不能给未尝试者延长，已有两次与三次延长后差别取决于曾否按期尝试 | 同一等级，只检可获准的必要条件，权限仍由BOCC裁量
theorem fourth (tried : Bool) :
 eligible 2 true true tried≠eligible 3 true true tried ↔ tried=true := by cases tried <;> decide

def agriculture (arena : Bool) (load : Nat) := (decide (load>100) && !arena,arena && decide (load>100))
--% m780-51-97-130 | 780 CMR 115 Appendix C C101.2 | 超百人通常依预定用途分类，骑术场触及百人上限，不能只把场地改分类 | 否则属于U类农业建筑，输出分别为重分类触发、超出专门上限
theorem arenaLimit (n : Nat) :
 agriculture true n≠agriculture false n ↔ n>100 := by
 by_cases h : n>100 <;> simp [agriculture,h]

def coastalFile (doc notarized effective dep dala : Bool) :=
 doc && notarized && effective && !dep && !dala
--% m780-51-97-130 | 780 CMR 115 Appendix G G101.2 | 已交合格文件和公证声明且命令有效，单查环保部门上诉仍会漏掉仅行政法上诉部门在审情形 | 沿海沙丘许可必要条件，两个在审状态属于该命令，未推出必发许可
theorem parallelAppeal (dep dala : Bool) :
 (coastalFile true true true dep false ∧ ¬coastalFile true true true dep dala) ↔
 dep=false ∧ dala=true := by cases dep <;> cases dala <;> decide

abbrev regime (day : Nat) (ninth tenth : Bool) :=
 (day≤20250630 ∧ ninth=true ∧ tenth=false) ∨ (tenth=true ∧ ninth=false)
--% m780-51-98-129 | 780 CMR 51.00 R102 Concurrency Period | 2025年6月30日整套旧版选择最后可用，次日只能选新版，两日均不得拼选 | 自2024年10月11日起，有效年月日整数，布尔表示选用依据而非同时满足两个版本
theorem cutoff :
 regime 20250630 true false ∧ ¬regime 20250701 true false ∧ regime 20250701 false true ∧
 ¬regime 20250630 true true ∧ ¬regime 20250701 true true := by decide

def ifc (referenced retro overlap conflict : Bool) := referenced && !(retro || overlap || conflict)
--% m780-51-98-129 | 780 CMR 51.00 R101.4.5 | 已明确引用且不追溯时，仅排除冲突会误纳与527 CMR 1.00重叠但不矛盾的消防条款 | 重叠与冲突对具体州消防规定逐项外部认定，不改变分工
theorem overlapAlone (o c : Bool) :
 (ifc true false false c ∧ ¬ifc true false o c) ↔ o=true ∧ c=false := by
 cases o <;> cases c <;> decide

abbrev deck (area high : Nat) (attached exit : Bool) :=
 area≤200 ∧ high≤30 ∧ attached=false ∧ exit=false
--% m780-51-98-129 | 780 CMR 51.00 R105.2(10) | 木平台面积与最高点恰在两条上限也可能因服务必需出口而丧失独立平台许可豁免 | 英尺平方及英寸，取全场最高离地值，仅看本项，不排其他许可
theorem egress (a h : Nat) :
 (deck a h false false ∧ ¬deck a h false true) ↔ a≤200 ∧ h≤30 := by simp [deck]

abbrev foundation (fixed perimeter : Nat) := perimeter≤2*fixed
abbrev improve (cost market : Nat) (excluded : Bool) := 2*cost≥market ∧ excluded=false
--% m780-51-98-129 | 780 CMR 51.00 R105.3.1.1,R105.3.1.1.1 | 修复基础周长达半时，即使工程价值不足半价亦独立触发整体现存部分R322要求 | 洪水危险区非桩基，周长英尺，普通工程非另有重大灾损，金额同单位
theorem distinctHalves (n v : Nat) (h : v>0) :
 foundation n (2*n) ∧ ¬improve (v-1) (2*v) false ∧ improve v (2*v) false := by
 simp [foundation,improve] <;> omega

abbrev extension (application : Bool) (days : Nat) (before : Bool) :=
 days>0 ∧ (if application then days≤90 else days≤180 ∧ before=true)
--% m780-51-98-129 | 780 CMR 51.00 R105.3.2,R105.5 | 同一正当理由书面申请，单次延长期只有91至180日落在已发许可可选但待批申请不可选范围 | 均事先请求，单次期限上限，不推自动获准或累计上限
theorem longer (d : Nat) :
 (extension false d true ∧ ¬extension true d true) ↔ 91≤d ∧ d≤180 := by
 simp [extension];omega

end MA.Permits34
#print axioms MA.Permits34.replacement
#print axioms MA.Permits34.inspection
#print axioms MA.Permits34.oldPlans
#print axioms MA.Permits34.latest
#print axioms MA.Permits34.certificate
#print axioms MA.Permits34.noStay
#print axioms MA.Permits34.contractor
#print axioms MA.Permits34.schedules
#print axioms MA.Permits34.fourth
#print axioms MA.Permits34.arenaLimit
#print axioms MA.Permits34.parallelAppeal
#print axioms MA.Permits34.cutoff
#print axioms MA.Permits34.overlapAlone
#print axioms MA.Permits34.egress
#print axioms MA.Permits34.distinctHalves
#print axioms MA.Permits34.longer
