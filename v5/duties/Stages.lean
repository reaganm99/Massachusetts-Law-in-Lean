import Std
namespace MA.ReviewStages

def counsel (notice judge : Nat) := decide (notice ≤ 7 ∧ judge ≤ 3)
--@ 43917 41918 | 诉讼费用请求被拒与地区法院驳回两类，通知后七日提诉、法官再三日说明，在立即传递且总计十日时只能分成七加三 | 前一条假定书记立即通知法官，后一条按收到通知起算；各自受理途径另核
theorem splitTen (n j : Nat) (h : n+j=10) : counsel n j ↔ n=7 ∧ j=3 := by
 simp [counsel]; omega
def transfer (notice hearing : Nat) (filedForm : Bool) :=
 filedForm && decide (notice ≤ 10 ∧ hearing ≤ 15)
def stopWork (appeal heard : Nat) := decide (appeal ≤ 5 ∧ heard ≤ 5)
--@ 45287 29241 | 未获转移者用表通知和随后听证各限十与十五日；停工令救济各限五日，后一时程满足前一时间限制而逆不成立 | 假定转送无延迟，各阶段从法定事件起算，不合并成单一总期限
theorem hearings (a b : Nat) :
 (stopWork a b → transfer a b true) ∧ transfer 6 4 true ∧ ¬ stopWork 6 4 ∧
 ¬ transfer 10 15 false := by simp [stopWork,transfer]; omega
def habitat (certified : Bool) (sent heard : Nat) :=
 certified && decide (sent ≤ 21 ∧ sent ≤ heard ∧ heard ≤ 120)
--@ 29075 | 重要生境决定后第21日认证邮件上诉，听证绝对上限还剩99日而非120日 | 只取明确决定，另需合理时间；未决定情形和后续作出决定期限另核
theorem habitatDelay (lag : Nat) : habitat true 21 (21+lag) ↔ lag ≤ 99 := by
 simp [habitat]; omega
def placement (decision appeal : Nat) (emergency : Bool) : Option Bool :=
 if emergency then none else some (decide (decision ≤ 30 ∧ appeal ≤ 20))
--@ 33551 | 住所转移听证后三十日书面裁决，再二十日提诉，即便总长五十日也不能在环节间调剂 | 紧急例外不判，假定裁决作出即书面可用
theorem move : placement 30 20 false = some true ∧ placement 29 21 false = some false ∧
 placement 31 19 false = some false ∧ placement 30 20 true = none := by decide
def staff (hearing decision : Nat) := decide (hearing ≤ 15 ∧ decision ≤ 15)
def review (a b : Nat) (probation : Bool) := !probation && decide (a ≤ 10 ∧ b ≤ 10)
--@ 22273 22462 | 任命机关申诉后的听证和裁决各十五日，非试用雇员考核逐级复核各十日，差异由较慢的阶段决定 | 仅比较两道时限的数值；考核已选法定路径，另案听证从收到上诉至听证、再从结束到决定
theorem maximum (a b : Nat) :
 (staff a b ∧ ¬ review a b false) ↔ 10 < max a b ∧ max a b ≤ 15 := by
 simp [staff,review]; omega
def cable (elapsed : Nat) (written material : Bool) :=
 written && material && decide (60 < elapsed ∧ elapsed ≤ 60+30)
def carrier (elapsed department : Nat) (publicHearing : Bool) :=
 publicHearing && decide (30 < elapsed ∧ department ≤ 30)
--@ 37705 37087 | 均持续不作为时，有线许可等六十日期满后三十日书面提出，运输许可等三十日届满即可提出且部门另有三十日决定期 | 以届满后完整日计，部门已公开通知听证；后者未由裁决期限反推出提诉上限
theorem silence (d : Nat) :
 (carrier d 30 true ∧ ¬ cable d true true) ↔ (30 < d ∧ d ≤ 60) ∨ 90 < d := by
 simp [cable,carrier]; omega
def citationEnd (received : Nat) := received+7
--@ 31272 | 计量罚单从收到后七日提诉，从开出后二十一日付款；若送达延迟超过十四日则提诉上限较晚 | 原始时点相减，未决定提诉是否影响缴款
theorem service (issued received : Nat) (h : issued ≤ received) :
 (issued+21 < citationEnd received ↔ 14 < received-issued) ∧
 (issued+21 = citationEnd received ↔ 14 = received-issued) := by
 unfold citationEnd; omega
def command (setByColonel appeal : Nat) := decide (10 ≤ setByColonel ∧ appeal ≤ setByColonel)
def superior (day : Nat) := decide (day ≤ 15)
--@ 20196 | 警令内部上诉期限下限十日，固定设十日时与获批准命令后的高院十五日存在第11至15日差异；内部也可定更长 | 两条独立起算，未假定内部期限永远更短
theorem commandDeadline (days : Nat) :
 ((superior days ∧ ¬ command 10 days) ↔ 10 < days ∧ days ≤ 15) ∧
 command 18 16 ∧ ¬ superior 16 ∧ ¬ command 9 8 := by simp [command,superior]; omega
def insurance (eligible : Bool) (days : Nat) := eligible && decide (days ≤ 10)
def plumbing (written : Bool) (days : Nat) := written && decide (days ≤ 10)
def discrimination (single : Bool) (days : Nat) := single && decide (days ≤ 10)
def change (reasons copy writtenDecision : Bool) (delay : Nat) :=
 reasons && copy && writtenDecision && decide (delay ≤ 10)
--@ 38951 34498 35598 21685 | 基本财产保险、管道解释与单委员决定各限十日申请，设计变更却是收到上诉后十日出书面决定，误从同一初始日算会缩短处理期 | 前三者资格及书面要件满足，后者已交理由和副本；仅比较不同起点模型，未假设设计变更也有十日提诉期
theorem distinctRoles (a b : Nat) :
 (insurance true a ∧ plumbing true a ∧ discrimination true a ∧ change true true true b ∧
 ¬ change true true true (a+b)) ↔ a ≤ 10 ∧ 10-a < b ∧ b ≤ 10 := by
 simp [insurance,plumbing,discrimination,change]; omega
def waterways (day : Nat) (affected : Bool) := affected && decide (day ≤ 30)
def governor (day : Nat) (interested : Bool) := interested && decide (day ≤ 14)
def signs (appeal : Option Nat) (boardOrder : Option Nat) :=
 appeal.any (fun d => decide (d ≤ 15)) || boardOrder.any (fun d => decide (d ≤ 15))
--@ 28333 28442 30358 | 船位决定后三十日、命令副本备案后十四日、广告牌决定后十五日，仅第十五日仍符合后者和船位限制但超备案限制；广告机关可自行启动 | 假定三种发起者各自适格，广告机关选择行使裁量；比较不同职能，非救济竞合
theorem fifteenth (d : Nat) :
 (waterways d true ∧ ¬ governor d true ∧ signs (some d) none ∧ signs none (some d)) ↔ d=15 := by
 simp [waterways,governor,signs]; omega
def probateCourt (heard decided : Nat) := decide (heard ≤ decided ∧ decided ≤ 30)
def nursing (schedule : Nat) (notified : Bool) := notified && decide (schedule ≤ 30)
def workplace (held : Nat) := decide (held ≤ 10)
--@ 41846 32880 31964 | 遗嘱认证部门争议须三十日内听取并决定，护士执照程序明定三十日内排期并通知，劳动投诉十日内实际听审；仅早排期不能保证听审和决定均按时 | 分别从上诉、院长通知到达和适格投诉起算，护士条文只按排期动作建模，未裁决是否另须按期举行
theorem scheduled : nursing 8 true ∧ ¬ nursing 8 false ∧ ¬ probateCourt 29 31 ∧
 ¬ workplace 11 ∧ probateCourt 29 30 ∧ workplace 10 := by decide
def turnaround (day decision : Nat) (unionOrCommittee consulted progress misinformation violated : Bool) :=
 decide (day ≤ 30 ∧ decision ≤ 30) && unionOrCommittee && consulted &&
 (progress || misinformation || violated)
--@ 26773 | 学校整改计划及时申诉与及时处理，学委会或工会提出并已咨询时，没有促进学习进步这一项仍可由虚假依据或程序违反支持修改 | 仅判断修改权限的列明理由，不要求实际修改；裁决期限按上诉起算的读法
theorem school (f v : Bool) :
 turnaround 30 30 true true false f v ↔ f ∨ v := by simp [turnaround]
structure Report where
 total : Nat
 internalAllowed : Nat
 internalDenied : Nat
 externalUpheld : Nat
 externalOverturned : Nat
def aggregates (r : Report) := (r.total,r.internalAllowed+r.internalDenied,r.externalUpheld+r.externalOverturned)
--@ 20796 | 同一治疗类别住院日请求的内外上诉总数，即使连同总请求数也不能恢复法定各结果人数和占比 | 仅报告字段可辨识性，分母按总请求数，未判断比率格式和其他维度
theorem reporting : ∃ a b : Report, 0 < a.total ∧ aggregates a = aggregates b ∧
 a.internalAllowed ≠ b.internalAllowed ∧ a.externalOverturned * b.total ≠ b.externalOverturned * a.total := by
 exact ⟨⟨100,2,8,4,2⟩,⟨100,3,7,3,3⟩,by decide⟩

#print axioms MA.ReviewStages.splitTen
#print axioms MA.ReviewStages.hearings
#print axioms MA.ReviewStages.habitatDelay
#print axioms MA.ReviewStages.move
#print axioms MA.ReviewStages.maximum
#print axioms MA.ReviewStages.silence
#print axioms MA.ReviewStages.service
#print axioms MA.ReviewStages.commandDeadline
#print axioms MA.ReviewStages.distinctRoles
#print axioms MA.ReviewStages.fifteenth
#print axioms MA.ReviewStages.scheduled
#print axioms MA.ReviewStages.school
#print axioms MA.ReviewStages.reporting
end MA.ReviewStages
