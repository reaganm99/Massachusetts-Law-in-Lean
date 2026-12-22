import Std
namespace MA.AccessStages
abbrev suppress (requested judicial : Bool) := !requested && !judicial
--@ 25781 | 第2A节出生记录证明副本在无申请人请求但用于司法程序时也脱离本款禁止，普通申请并非自动请求母亲信息 | 只判断本款不得包含母亲信息的规则，解除禁止不推导必须披露
theorem record : suppress false false ∧ ¬suppress true false ∧ ¬suppress false true := by decide
def destination (sec : Nat) : Option Bool :=
 if sec=18 then some true else if sec=24 ∨ sec=27 then none else some false
--@ 25794 25796 | 第18节罚款按第27节特别规则归州，不能仅按一般规则归应申报地；另无例外则回到一般规则 | true为州，false为应申报镇，24和27自身其他处置留空，比较仅限已追回款项
theorem routing : destination 18=some true ∧ destination 25=some false ∧ destination 24=none := by decide
abbrev election (retire regular endTerm : Nat) := retire≤regular ∧ retire<endTerm
--@ 25995 | 任期届满前超龄退休日恰为普选日仍满足，但退休恰等于任期末则不满足本节空缺前提 | 州市镇民选职位，确因超龄导致空缺，限补选时点
theorem equality (d : Nat) : election d d (d+1) ∧ ¬election d d d ∧
 ¬election (d+1) d (d+2) := by simp [election]
def controlling (special conflict otherwiseProvided : Bool) (chapter : Nat) :=
 special && (otherwiseProvided || (conflict && decide (51≤chapter ∧ chapter≤57)))
--@ 25994 | 地方特别法优先的冲突区间到第57章含首尾，不能仅凭涉及选举把相同冲突路径扩至第58章 | 后半句另有特别规定的保留分开处理，仅比较本条优先路径
theorem vote : controlling true true false 57 ∧ ¬controlling true true false 58 ∧
 ¬controlling true false false 51 := by decide
abbrev obstruction (willful blocksVote lawfulCommand disobeys : Bool) :=
 (willful && blocksVote,willful && lawfulCommand && disobeys)
--@ 26574 26595 | 故意阻碍投票与故意不服合法命令可以分离，实际阻碍并不以先有合法命令为本句条件 | 初选、党团会议或选举场景，命令来自适格人员，未判断并罚
theorem separate : obstruction true true false true=(true,false) ∧
 obstruction true false true true=(false,true) ∧ obstruction false true true true=(false,false) := by decide
abbrev removal (left closed : Nat) := left<closed
--@ 26603 | 若只知选票在关门时已不在围栏内，仍须区别关门前移出与恰于关门瞬间移出 | 时间先后可辨，限移出票务围栏行为，不推断其他责任
theorem polls (n : Nat) : removal n (n+1) ∧ ¬removal (n+1) (n+1) := by simp [removal]
abbrev inspect (stateAgent fedAgent preservation : Bool) :=
 (stateAgent || fedAgent) && preservation
abbrev releaseBarrier (siteSpecific written administratorOtherwise : Bool) :=
 siteSpecific && !written && !administratorOtherwise
--@ 26635 | 有保护目的的联邦代理可查阅，但未交书面保密声明又无管理员另定时，仍有地点特定信息发布限制 | 特定数据库非公共记录，查阅和对外发布分开，未以解除条件推定可公开
theorem inspection : inspect false true true ∧ releaseBarrier true false false ∧
 ¬releaseBarrier true true false ∧ ¬releaseBarrier true false true ∧ ¬inspect true false false := by decide
--@ 26637 | 议会记录排除本章适用与退伍军人事务机关特定材料非公共记录不能互换 | 第一位仅标章排除，第二位仅标本句否定公共记录资格，非其他法律判断
theorem categories :
 let classify := fun (legislature claimant staffReference : Bool) =>
  (legislature,claimant || staffReference)
 classify true false false = (true,false) ∧ classify false true false = (false,true) ∧
 classify false false true = (false,true) := by decide
abbrev published (bySchool byDistrict machine feasible : Bool) :=
 feasible → bySchool ∧ byDistrict ∧ machine
--@ 27097 | 技术可行时只公布全区汇总或仅公布不可机读的学校表均不足 | 假设年级、主要语言和项目分类及年度普查完整，网站公开，限可行情形，不推定不可行时免除统计
theorem census : published true true true true ∧ ¬published false true true true ∧
 ¬published true true false true := by decide
abbrev program (start year : Nat) (appropriated : Bool) :=
 appropriated ∧ start≤year ∧ year≤start+9
--@ 27104 | 启动财年另加九年为十个财年，预算每年足额时合计五千万美元，第十个后续年度不在明列范围 | 仅历史计划窗口，第一年外给，不主张现行拨付
theorem tenYears (s : Nat) : program s (s+9) true ∧ ¬program s (s+10) true ∧
 ¬program s (s+9) false ∧ 10*5000000=50000000 := by simp [program]
abbrev hearing (student parent guardian : Bool) :=
 student && (parent || guardian)
--@ 27361 | 纪律事由永久开除前，仅给父母和监护人听取机会而遗漏学生仍不足；学生及监护人可满足此项 | 仅听取机会，不以实际出席为必要，不推定开除合法
theorem exclusion : ¬hearing false true true ∧ hearing true false true ∧ hearing true true false := by decide
abbrev grandfather (employedAtStart : Bool) (application anniversary : Nat) :=
 employedAtStart ∧ application≤anniversary
--@ 27413 | 生效时已任职者在第二周年申请与后来入职者同日申请不同，迟一天也不满足 | 限第24节定义的两类图书馆职位，过渡规定，假定申请不早于生效且末日计入
theorem librarian (d : Nat) : grandfather true d d ∧ ¬grandfather false d d ∧
 ¬grandfather true (d+1) d := by simp [grandfather]
abbrev blocked (displaced general specific withdrawn : Bool) :=
 displaced && (withdrawn || !(general || specific))
--@ 27494 | 拆迁主体自身获指定项目资格可消除本条前置障碍，仅有提名或资格已有效撤销均不够 | 涉及住户或商业占用人迁离，资格指当前适用的安置咨询机关，撤销针对唯一资格
theorem relocation : ¬blocked true false true false ∧ blocked true false false false ∧
 blocked true true false true := by decide
--@ 27500 | 获批后发生重大变更时报告不能替代审查及批准 | 限第5节计划，审查和批准均指对变更本身
theorem modified :
 let compliance := fun (reported reviewed approved : Bool) => reported && reviewed && approved
 ¬compliance true false false ∧ ¬compliance true true false ∧ compliance true true true := by decide
abbrev speeding (metal : Bool) (tons mph : Nat) := metal ∧ 4<tons ∧ 4<mph
--@ 27767 | 总重与速度是双严格门槛，恰四吨或恰四英里每小时均不进入该项禁止 | 公共道路、含载荷，整数格点，未论其他限速
theorem metal : ¬speeding true 4 5 ∧ ¬speeding true 5 4 ∧ speeding true 5 5 ∧ ¬speeding false 5 5 := by decide
end MA.AccessStages
#print axioms MA.AccessStages.record
#print axioms MA.AccessStages.routing
#print axioms MA.AccessStages.equality
#print axioms MA.AccessStages.vote
#print axioms MA.AccessStages.separate
#print axioms MA.AccessStages.polls
#print axioms MA.AccessStages.inspection
#print axioms MA.AccessStages.categories
#print axioms MA.AccessStages.census
#print axioms MA.AccessStages.tenYears
#print axioms MA.AccessStages.exclusion
#print axioms MA.AccessStages.librarian
#print axioms MA.AccessStages.relocation
#print axioms MA.AccessStages.modified
#print axioms MA.AccessStages.metal
