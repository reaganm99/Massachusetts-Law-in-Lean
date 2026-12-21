import Std
namespace MA.Purposes
-- Historical Chapter V and amendment LIX. Different predicates for an existing
-- right, the possibility of legislative change, and a completed change.
structure College where
  titleAtRatification : Bool
  corporateSuccessor : Bool
  withinGrant : Bool
  changeBeneficial : Bool
  interestOfLetters : Bool
  lawfulChange : Bool
  removesRight : Bool
def ratified (c : College) := c.titleAtRatification && c.corporateSuccessor
def changeNotBlocked (c : College) := c.changeBeneficial && c.interestOfLetters
def amendable (c : College) := c.withinGrant
def removed (c : College) := c.lawfulChange && c.removesRight
--@ 18514 18516 18319 | 对哈佛合格继受者，原权利获确认、治理变更不被该条禁止、特许可修改三者可并存，均不证明权利已被撤销 | 假设所查权利属于LIX所称特许，确认时点为制宪时，未裁断具体特许范围、损害和联邦限制
theorem college : ∃ c : College, ratified c ∧ changeNotBlocked c ∧ amendable c ∧ ¬ removed c := by
 exact ⟨⟨true,true,true,true,true,false,false⟩,by decide⟩
inductive Town where | cambridge | watertown | charlestown | boston | roxbury | dorchester | other
def clergy (t : Town) (congregational minister : Bool) :=
 congregational && minister && match t with | .other => false | _ => true
--@ 18516 | 即使属于列举六镇之一也仍需满足公理会教会牧师身份；其他镇身份相同不足以命中该列举 | 旧监督人构成条款，仅检验牧师路径，未判今天的治理权
theorem overseer :
 clergy .cambridge true true ∧ clergy .dorchester true true ∧
 ¬ clergy .boston false true ∧ ¬ clergy .other true true := by decide

def sect (asks attends : Bool) := asks && attends
def attendance (teacher conscientious convenient : Bool) :=
 teacher && conscientious && convenient
--@ 18452 | 宗派划款须请求并实际听讲，与可否要求出席所用的良心和便利条件相互独立 | 《权利宣言》原第三条已由修正案XI替换；两个测试只取原文明确条件，非现行义务
theorem worship :
 (attendance true true true ∧ ¬ sect false true) ∧
 (sect true true ∧ ¬ attendance true true false) := by decide

-- A satisfaction test on selected duties, not a computable definition of justice.
structure Legislature where
 fairMaking : Bool
 impartialInterpretation : Bool
 faithfulExecution : Bool
 observanceMaking : Bool
 observanceExecution : Bool
 grievanceSessions : Bool
 correctionSessions : Bool
 neededNewLaws : Bool
 lawmakingSessions : Bool
def framing (l : Legislature) :=
 l.fairMaking && l.impartialInterpretation && l.faithfulExecution
def exactObservance (l : Legislature) := l.observanceMaking && l.observanceExecution
def purposes (l : Legislature) :=
 l.grievanceSessions && l.correctionSessions && (!l.neededNewLaws || l.lawmakingSessions)
def exampleLegislature : Legislature := ⟨true,true,true,true,true,true,true,false,false⟩
--@ 18408 18429 | 序言的公平制定、公正解释和忠实执行与第十八条在立法和执行中可要求持续遵守原则，两个清单互不自动补齐 | 测试明文要求的完备性，各评价外给；不赋予诉权，不判断事实是否可同时实现
theorem separateChecks :
 let a := { exampleLegislature with impartialInterpretation := false }
 let b := { exampleLegislature with observanceExecution := false }
 (exactObservance a ∧ ¬ framing a) ∧ (framing b ∧ ¬ exactObservance b) := by decide
--@ 18434 | 仅经常处理申诉和维护旧法，若公共福祉另需新法则遗漏一项集会目的；缺少制定新法需要时无此项遗漏 | 目的清单测试，频繁性外给，未从应然用语推出集会次数或法院命令
theorem legislation (needed : Bool) :
 purposes {exampleLegislature with neededNewLaws := needed} = !needed := by
 cases needed <;> decide

inductive Institution where | cambridge | publicSchool | grammarSchool deriving DecidableEq
def schoolScope (promoted : Institution → Bool) :=
 promoted .cambridge && promoted .publicSchool && promoted .grammarSchool
def civicScope (privateSocieties publicInstitutions : Bool) :=
 privateSocieties && publicInstitutions
--@ 18517 | 即使同时鼓励私人社团和公共机构，单独扶持剑桥大学仍遗漏两类特别列举学校；补一类仍不足 | 仅列举对象覆盖，不设定支出水平、每校拨款义务或平等资助标准；其他修正案另审
theorem education :
 civicScope true true ∧ ¬ schoolScope (fun i => i == .cambridge) ∧
 ¬ schoolScope (fun i => i != .grammarSchool) ∧ schoolScope (fun _ => true) := by decide

#print axioms MA.Purposes.college
#print axioms MA.Purposes.overseer
#print axioms MA.Purposes.worship
#print axioms MA.Purposes.separateChecks
#print axioms MA.Purposes.legislation
#print axioms MA.Purposes.education
end MA.Purposes
