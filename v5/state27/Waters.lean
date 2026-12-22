import Std
namespace MA.WaterwayLimits
abbrev certificate (age : Nat) (passed : Bool) := 12≤age ∧ passed
abbrev direct (supervisor : Nat) (aboard directs holds : Bool) :=
 18≤supervisor ∧ aboard ∧ directs ∧ holds
abbrev ageRule (age : Nat) (supervision exempt : Prop) := exempt ∨ 12≤age ∨ supervision
--@ 28223 28224 | 11岁通过考试仍不能获证，满18岁持证人在船直接监督可满足年龄限制，17岁则不行 | 2026年4月1日版第9D、9E，限已须遵守的机动船情形，不推论个人水上摩托，教育义务另核
theorem distinction : ¬certificate 11 true ∧ ageRule 11 (direct 18 true true true) False ∧
 ¬ageRule 11 (direct 17 true true true) False ∧ ¬ageRule 11 (direct 18 true false true) False := by decide
abbrev vesselHold (onTraining supervised militaryQualified : Bool) :=
 onTraining || supervised || militaryQualified
--@ 28224 | 教学项目的持证例外自身不足以移除未满十二岁直接监督条件，另有(c)明列豁免则年龄分支变化 | 2026年4月1日版，监督及军人选项已包含法定文件，不认定本例有(c)豁免
theorem training : vesselHold true false false ∧ ¬ageRule 11 False False ∧
 ageRule 11 False True := by decide
abbrev exposed (adult operator : Nat) (custody knows violation : Bool) :=
 18≤adult ∧ operator<18 ∧ custody ∧ knows ∧ violation
--@ 28224 | 在知情允许且有控制的非船主分支，操作者差一天满18与达到18的责任触发不同，单靠非所有人身份不消除路径 | 2026年4月1日版，周岁输入，违法事实与因果关系外给，只取成年控制人一支
theorem control : exposed 18 17 true true true ∧ ¬exposed 18 18 true true true ∧
 ¬exposed 18 17 true false true := by decide
def start (birth : Nat) := if birth≤19890101 then 20280401 else 20260401
--@ 28224 | 1989年1月1日及次日出生者的9E合规时点在两个生效日期间分离 | 结合2024年第350章第14至15节，以YYYYMMDD有效日期比较，分别按2026及2028年4月1日起。合规期不等同执法期
theorem phase (date : Nat) : (date≥start 19890102 ∧ ¬date≥start 19890101) ↔
 20260401≤date ∧ date<20280401 := by simp [start]
--@ 28224 28225 | 后出生组法定合规起点已到与机关尚未执行持证罚款可并存，恰相差五个日历月 | 机关FAQ按2026年9月1日建模，2024年第350章第15节但书字面指9B，不自行改为9E；仅测两时点，不推断个案处罚
theorem practice : start 19890102≤20260831 ∧ 20260831<20260901 ∧
 start 19890101>20260901 := by decide
abbrev repeatFixed (prior dollars : Nat) := if prior=0 then dollars≥50 else dollars=100
abbrev repeatMin (prior dollars : Nat) := if prior=0 then dollars≥50 else dollars≥100
--@ 28225 | 再犯100美元按定额或最低额两读法的分离区间为至少一项既往事件且高于100美元 | 2026年4月1日版，已适用且可执行的9E违反，首次按不少于50，未补入其他上限
theorem difference (n fine : Nat) :
 (repeatMin n fine ∧ ¬repeatFixed n fine) ↔ 0<n ∧ 100<fine := by
 by_cases h : n=0 <;> simp [repeatFixed,repeatMin,h] <;> omega
abbrev abandonment (willful grounded reason : Bool) := willful && !(grounded && reason)
--@ 28381 | 特定事故的搁浅例外须同时具有地域内搁浅和所列原因，单有一项不足 | 地域限港内或本州岸上，原因包括紧急、航行失误、救命或防沉等，仅考察本节
theorem grounded : ¬abandonment true true true ∧ abandonment true false true ∧
 abandonment true true false := by decide
abbrev title (fraud succeeded attempted : Bool) := fraud && (succeeded || attempted)
--@ 28382 | 骗取船舶所有权未得手仍可落入未遂分支，非欺诈取得则不满足 | 欺诈与尝试由外部事实确定
theorem attempt : title true false true ∧ ¬title false true false ∧ ¬title true false false := by decide
abbrev normal (months : Nat) (cash proved published : Bool) :=
 months≥6 ∧ ¬cash ∧ ¬proved ∧ published
abbrev early (months : Nat) (perishes falls reasonable : Bool) (value expense : Nat) :=
 months<6 ∧ (perishes ∨ falls ∨ value<expense) ∧ reasonable
--@ 28488 28489 28490 | 第五月价值略低于保管成本时提前拍卖路径可用，等值本身不足；满期一般路径另排除现金 | 按完整月份，非现金先行处理须合理预告，普通路径已在波士顿报刊登时地及描述，二者均须委员会指定安排
theorem auction (v : Nat) :
 early 5 false false true v (v+1) ∧ ¬early 5 false false true v v ∧
 ¬normal 5 false false true ∧ normal 6 false false true ∧ ¬normal 6 true false true := by
 simp [early,normal]
--@ 28607 | 第十五日任命仍在窗内，镇的任命机关和任期决定机关并不相同 | 40节拨款已表决，非城市，任命人为镇行政委员会，任期由镇民大会决定
theorem board :
 let valid := fun (day : Nat) (selectmen meeting : Bool) => day≤15 ∧ selectmen ∧ meeting
 valid 15 true true ∧ ¬valid 16 true true ∧ ¬valid 15 true false := by decide
abbrev transmitted (municipal clerk secretary : Bool) (elapsed : Nat) :=
 elapsed≤90 ∧ (if municipal then clerk else secretary)
--@ 28698 | 地区投票与市镇投票有不同核证副本发送人，90日内由另一机关单独发送不满足本路径 | 依2027年12月15日前快照，选后天数，未推定有关赛事另有经营许可
theorem sendVote : transmitted true true false 90 ∧ ¬transmitted true false true 90 ∧
 transmitted false false true 90 ∧ ¬transmitted false false true 91 := by decide
abbrev tag (vet agent : Bool) := vet || agent
--@ 28800 28801 | 非持牌兽医但属主管代理人不落入第42条禁止，两类身份均无时首次罚金区间与再犯不同 | 仅法定识别标记和单科罚金分支，罚金按美元，不推定处罚事实
theorem authorization :
 let limit := fun (prior : Bool) => if prior then 500 else 100
 tag false true ∧ ¬tag false false ∧ 101>limit false ∧ 101≤limit true := by decide
abbrev scallops (x y : Nat) (authorized : Bool) := authorized ∨ x+y≤10
--@ 28914 | 同日分两次取贝，各次均不超十蒲式耳但合计超限的临界值 | 同一人含壳，整数蒲式耳，无第70及73节授权，仅本条总量
theorem cumulative (a b : Nat) (ha : a≤10) :
 (b≤10 ∧ ¬scallops a b false) ↔ 10-a<b ∧ b≤10 := by simp [scallops]; omega
abbrev bar (serving : Bool) (date expiry : Nat) := serving ∨ date<expiry
--@ 28960 | 仅辞去委员会职位不会立即消除一年内在同部门任其他职位的限制 | 取离任后区间右端开，expiry为已依法确定的届满时点，未解周年当天的时刻
theorem cooling (d : Nat) : bar false d (d+1) ∧ ¬bar false (d+1) (d+1) ∧ bar true d d := by simp [bar]
abbrev grant (appropriated certified : Bool) := appropriated && certified
--@ 29107 | 仅有专项拨款不能替代主管对在其指挥下完工的证明，两者均有也只是进入补助裁量 | 限县向市镇付款，不把协助组织的独立授权加上相同条件
theorem grantGate : grant true true ∧ ¬grant true false ∧ ¬grant false true := by decide
abbrev archive (site : Bool) (years : Nat) (requested available : Bool) :=
 site ∧ years≥5 ∧ (requested → available)
--@ 29217 | 学校等的施药书面或电子记录只在异地长期留存不满足在场要求，五年留存也不能免除适格请求时公开 | 限本节列举地点、记录完整且请求符合第66章第10节，在保留期内测试
theorem site : archive true 5 true true ∧ ¬archive false 8 false false ∧ ¬archive true 5 true false := by decide
end MA.WaterwayLimits
#print axioms MA.WaterwayLimits.distinction
#print axioms MA.WaterwayLimits.training
#print axioms MA.WaterwayLimits.control
#print axioms MA.WaterwayLimits.phase
#print axioms MA.WaterwayLimits.practice
#print axioms MA.WaterwayLimits.difference
#print axioms MA.WaterwayLimits.grounded
#print axioms MA.WaterwayLimits.attempt
#print axioms MA.WaterwayLimits.auction
#print axioms MA.WaterwayLimits.board
#print axioms MA.WaterwayLimits.sendVote
#print axioms MA.WaterwayLimits.authorization
#print axioms MA.WaterwayLimits.cumulative
#print axioms MA.WaterwayLimits.cooling
#print axioms MA.WaterwayLimits.grantGate
#print axioms MA.WaterwayLimits.site
