import Std
namespace MA.Scope32
-- https://www.mass.gov/doc/521-cmr-100-authority-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-200-purpose-and-scope-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-300-jurisdiction-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-400-appeal-and-variance-appeal-and-variance-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-500-definitions-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-600-space-allowance-and-reach-ranges-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-700-retail-establishments-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-800-transient-lodging-facilities-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-900-multiple-dwellings-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1000-public-use-and-common-use-spaces-in-multiple-dwellings-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1100-commercial-buildings-2006-pdf/download
-- https://www.mass.gov/doc/521-cmr-1200-educational-facilities-2006-pdf/download

def continuity (valid inForce lawful superseded revised rescinded canceled : Bool) :=
 valid && inForce && !(lawful && (superseded || revised || rescinded || canceled))
--% m521-51-53 | 521 CMR 1.2 | 原有适法命令在过渡时须当时仍有效，后来依法替代即可终止延续而无须再证明撤销 | 制度继受的历史起点，限先前委员会命令，未断言个别旧令仍生效
theorem carry : continuity true true true false false false false ∧
 ¬continuity true true true true false false false ∧ ¬continuity true false false false false false false := by decide

def fineCeiling (furtherHearing failedCure : Bool) (unjustifiedDays : Nat) :=
 if furtherHearing && failedCure then 1000*unjustifiedDays else 0
--% m521-51-54 | 521 CMR 2.3.2 | 两项违反各有不同无正当理由日数，按较长期间对两项一并顶格计罚会高估差额 | 已过指定补救日且再听证，分别计无正当理由日，美元上限非必罚
theorem excessDays (a b : Nat) (h : a≤b) :
 2*fineCeiling true true b-(fineCeiling true true a+fineCeiling true true b)=1000*(b-a) := by
 simp [fineCeiling];omega

abbrev transitUpgrade (cost value : Nat) (entranceOrToilet : Bool) :=
 10*cost<3*value ∧ cost≥100000 ∧ (cost>500000 ∨ entranceOrToilet=true)
--% m521-51-55 | 521 CMR 3.3.1(b) | 地下交通既有设施日常维护在五十万美元整时，是否涉及入口或厕所仍会改变附加通行要求，超一美元则不再靠该例外 | 限定工程低于建筑足额公平现金价值30%，厕所已设，金额美元，仅首项例外
theorem maintenance (v : Nat) (h : 5000010<3*v) :
 ¬transitUpgrade 500000 v false ∧ transitUpgrade 500000 v true ∧ transitUpgrade 500001 v false := by
 simp [transitUpgrade];omega

abbrev hearingRequest (decision request : Nat) (aggrieved : Bool) :=
 aggrieved=true ∧ decision≤request ∧ request≤decision+30
--% m521-51-56 | 521 CMR 4.1.1(a) | 未举行听证即作决定后，若错误从较晚收件日起算，按收件第三十日请求将错过决定日起算上限 | 受损害人依据本款请求裁决听证，非司法上诉；收件不是另设法定起点
theorem decisionDay (d received : Nat) (h : d≤received) :
 hearingRequest d (received+30) true ↔ d=received := by simp [hearingRequest];omega

def impracticable (technical excessive unreasonable benefit : Bool) :=
 technical || (excessive && unreasonable && !benefit)
--% m521-51-57 | 521 CMR 5.1 IMPRACTICABILITY | 即使合规有实质利益，技术不可行仍可独立成立；费用过重且不合理本身不足 | 只判定义，未推定必获变通许可
theorem useful (t e u : Bool) : impracticable t e u true ↔ t=true := by simp [impracticable]

abbrev passage (width len : Nat) := width≥36 ∨ (width≥32 ∧ len≤24)
--% m521-51-58 | 521 CMR 6.1–6.2 | 狭窄段从24英寸延长到25英寸恰使32至不足36英寸净宽失去单轮椅通行例外，这些宽度也不足双车会让 | 单位英寸，单一连续缩窄段
theorem pinch (w : Nat) :
 (passage w 24 ∧ ¬passage w 25 ∧ w<60) ↔ 32≤w ∧ w<36 := by unfold passage;omega

abbrev register (length height : Nat) (near : Bool) := length≥36 ∧ height≤36 ∧ near=true
--% m521-51-59 | 521 CMR 7.2.1 | 一段足长过高、另一段够低过短，不能拼成同一段达标收银柜台 | 同类仅两段可选，按英寸指定值，两段均近收银机，动线与分散要求另查
theorem splitCounter : 40≥36 ∧ 30≤36 ∧ ¬register 40 40 true ∧ ¬register 30 30 true := by
 simp [register]

abbrev inn (owner : Bool) (beds rooms : Nat) := owner=true ∧ (beds≤5 ∨ rooms≤5)
--% m521-51-60 | 521 CMR 8.1 | 床数超过五张时仍可凭出租房数和业主实际居住满足小旅馆例外，非业主居住则不行 | 仅第8章，排除医疗住宿，床数与房间数分开
theorem bedCount (b r : Nat) (h : b>5) : (inn true b r ↔ r≤5) ∧ ¬inn false b r := by
 simp [inn];omega

abbrev reusedInteriors (value first second third : Nat) := 10*(first+second+third)>3*value
--% m521-51-61 | 521 CMR 9.2.1–9.2.2 | 原已占用后改住宅的室内工程三年累计恰30%尚不满足这里的严格超过，增加一单位可触发而每年单独均不过线 | 按9.2.2文字，1996年9月1日以后，公共空间及与3.3.2关系另审
theorem interior (u : Nat) (h : u>0) :
 ¬reusedInteriors (10*u) u u u ∧ reusedInteriors (10*u) u u (u+1) ∧ 10*(u+1)≤3*(10*u) := by
 unfold reusedInteriors;omega

def commonAreas (existing : Bool) (units : Nat) := decide (units≥if existing then 12 else 3)
--% m521-51-62 | 521 CMR 10.1 | 同一建筑套数下新建与既有多户公共空间门槛分歧恰在三至十一套 | 仅比较该款适用，非断言其他路径豁免
theorem shared (n : Nat) : (commonAreas false n ∧ ¬commonAreas true n) ↔ 3≤n ∧ n≤11 := by
 simp [commonAreas];omega

def homeOffice (exclusive mixed : Bool) := exclusive || mixed
--% m521-51-63 | 521 CMR 11.2 | 把私人住宅内兼用空间排除会漏掉仅商住兼用而非商业专用的部分 | 是否从事本条商业活动另给，不推纯住宅适用
theorem mixedUse (x m : Bool) : (homeOffice x m ≠ x) ↔ x=false ∧ m=true := by
 cases x <;> cases m <;> decide

abbrev library (count accessible : Nat) := accessible≥1 ∧ accessible≥(count+10)/20
--% m521-51-64 | 521 CMR 12.2.2 | 两类图书馆设施合并可达5%却遗漏一整类最低一席 | 两类各十件且可用数量已含路线要求，整件下限
theorem pooled : library 20 1 ∧ library 10 1 ∧ ¬library 10 0 := by unfold library;decide

def roundedFive (n : Nat) := (n+10)/20
--% m521-51-54 | 521 CMR 2.4.5 | 百分之五合格数量存在整整九个连续余数使无条件向上取整高于法定舍入，余数十恰转为进位 | 余数按总量除20，未叠加各条至少一项的独立下限
theorem nearestNotCeiling (n : Nat) :
 ((n+19)/20 > roundedFive n ↔ 1≤n%20 ∧ n%20≤9) ∧
 roundedFive (20*n+10)=n+1 := by unfold roundedFive;omega

abbrev entire (value phase1 phase2 : Nat) := 10*(phase1+phase2)≥3*value
--% m521-51-55 | 521 CMR 3.3.2,3.5 | 既有建筑两张许可各自未达三成，合并恰达可触发整栋条件，含3.3.1所豁免工程 | 单用途同一主体同一36月窗口，非承租人及其他特别规则，未裁第9章室内适用
theorem phases (u : Nat) (positive : u>0) :
 ¬entire (10*u) u 0 ∧ ¬entire (10*u) 0 (2*u) ∧ entire (10*u) u (2*u) := by
 unfold entire;omega

end MA.Scope32
#print axioms MA.Scope32.carry
#print axioms MA.Scope32.excessDays
#print axioms MA.Scope32.maintenance
#print axioms MA.Scope32.decisionDay
#print axioms MA.Scope32.useful
#print axioms MA.Scope32.pinch
#print axioms MA.Scope32.splitCounter
#print axioms MA.Scope32.bedCount
#print axioms MA.Scope32.interior
#print axioms MA.Scope32.shared
#print axioms MA.Scope32.mixedUse
#print axioms MA.Scope32.pooled
#print axioms MA.Scope32.nearestNotCeiling
#print axioms MA.Scope32.phases
