import Std
namespace MA.EquityProcedure
def venues (fled : Bool) (old now : Nat) := if fled then [old,now] else [now]
--@ 41361 | 为避免虐待迁居使本节住所路径增加可选法院地点，当且仅当原住所与现住所在不同管辖地 | 用管辖区域编号而非住址，普通与特殊路径均限适格法院，未推定排他管辖
theorem choice (o n : Nat) :
 (∃ v, v ∈ venues true o n ∧ v ∉ venues false o n) ↔ o≠n := by
 simp [venues]
abbrev emergency (closed hardship threat : Bool) := (closed || hardship) && threat
abbrev filed (person representative hardship affidavit : Bool) :=
 person || (representative && hardship && affidavit)
--@ 41367 41368 | 休庭与身体严重困难为择一，但都不能替代紧迫危险证明；先取得紧急救济不自动免除次日补诉 | 未提交诉状分支，身体状况导致到庭严重困难，司法裁量另给，补诉日指下个可用工作日
theorem closure : emergency true false true ∧ emergency false true true ∧
 ¬emergency true true false ∧ ¬filed false true false true ∧
 filed false true true true ∧ ¬filed false true true false := by decide
def orderState (issued certified : Bool) := (issued, issued && certified)
--@ 41368 | 书记官认证前紧急令可已生效，认证后才由该认证引发程序启动效果 | 假定依法签发且未失效，元组第二项仅追踪认证这一启动来源
theorem certify : orderState true false = (true,false) ∧ orderState true true = (true,true) := by decide
--@ 41367 41368 | 第五条援用第四条听取机会，若从次日认证起算十个法院工作日会比从签发起算多一天 | 按紧急令签发为序号起点、认证为下一法院工作日，正当通知已具备；不同起算解释待核
theorem hearingDay (d : Nat) :
 d+11>d+10 ∧ d+11≤d+1+10 := by omega
abbrev panel (d e f : Nat) (highCourt lawyerJudge layBar : Bool) :=
 d≠e ∧ d≠f ∧ e≠f ∧ ¬highCourt ∧ ¬lawyerJudge ∧ ¬layBar
--@ 41626 | 九人及各组三人均正确时，法官部门重复、律师组含法官或公众组含律师仍分别不合格 | 任命机关及人数已固定，highCourt表示法官组含本院大法官
theorem composition : panel 1 2 3 false false false ∧ ¬panel 1 1 3 false false false ∧
 ¬panel 1 2 3 false true false ∧ ¬panel 1 2 3 false false true := by decide
def repeatAllowed (qualified vacancy : Bool) := qualified && vacancy
--@ 41626 | 曾补缺者可不受自我接任禁令，但失去资格不因补缺经历恢复 | 只核两项条件，不赋予自动续任权
theorem successor : repeatAllowed true true ∧ ¬repeatAllowed true false ∧ ¬repeatAllowed false true := by decide
def alternate (chief : Nat) (seniors : List Nat) := chief :: (seniors.filter (· != chief)).take 6
--@ 41636 | 替代审理时应先排除上诉庭首席再取资历最深六人，否则首席位于前六会少一名 | 最高法院成员被控，资历排序及名单外给，不处理另行回避
theorem substitute : alternate 3 [1,2,3,4,5,6,7,8]=[3,1,2,4,5,6,7] := by decide
abbrev possible (personal equivalent practical : Bool) :=
 !personal && !equivalent && practical
--@ 41737 | 有金钱救济但不等价且履行可行时，非纯人身服务可进入实际履行裁量；纯人身服务不由本句解除障碍 | 法院已认定无其他等价替代，本款裁量不推为命令
theorem performance : possible false false true ∧ ¬possible true false true ∧
 ¬possible false true true ∧ ¬possible false false false := by decide
abbrev federalBar (trial peace : Bool) := !trial && !peace
abbrev refereeBar (peace clerk : Bool) := !peace || clerk
--@ 42016 42017 | 联邦司法任职条款对trial justice的例外不能覆盖破产裁判人条款，治安法官本身两条均例外 | 依快照术语比较两类兼任限制，假设身份分别成立，不确认历史职务仍存在
theorem incompatible : ¬federalBar true false ∧ refereeBar false false ∧
 ¬federalBar false true ∧ ¬refereeBar true false ∧ refereeBar true true := by decide
abbrev waiver (advice explained voluntary approved withdrawn : Bool) :=
 advice && explained && voluntary && approved && !withdrawn
inductive Assistance where | waived | qualified | certified deriving DecidableEq
def select (waived unavailable : Bool) :=
 if waived then Assistance.waived else if unavailable then .certified else .qualified
--@ 42209 42210 | 未请求翻译不等于放弃，合规放弃被撤回后恢复指定，届时如无合理可用的合格者转至认证者 | 按条文两个称谓分开，不表示资格高低，解释须经译员在公开法庭由法官完成，voluntary含明知，批准记录义务另计
theorem retract : select (waiver false false false false false) false=.qualified ∧
 select (waiver true true true true false) true=.waived ∧
 select (waiver true true true true true) true=.certified := by decide
--@ 42210 | 已咨询、获解释且法官批准但不自愿时仍不能通过，补批准也不能取代咨询 | 只列必要条件，未穷尽无效理由
theorem safeguards : ¬waiver true true false true false ∧ ¬waiver false true true true false := by decide
abbrev nondisclosure (expectation intent permission : Bool) :=
 (expectation || intent) && !permission
--@ 42211 | 庭外经翻译的沟通，合理保密期待与意图任选其一可触发未获许可不得披露的路径 | 按期待或意图分读，许可仅指非英语发言人本人，不处理其他保密依据
theorem confidentiality : nondisclosure true false false ∧ nondisclosure false true false ∧
 ¬nondisclosure true true true := by decide
abbrev remove (falseAct knowing willful standardsFailed unable : Bool) :=
 (falseAct && knowing && willful) || standardsFailed || unable
--@ 42212 | 自报不能胜任无需再证故意，单次非故意误译不满足故意虚假分支 | 仅(a)(c)(d)，无另行泄密，其他规范违反外给，正当理由不等于必然罢免
theorem selfReport : remove false false false false true ∧ ¬remove true true false false false := by decide
def survivor (parties deaths : Nat) :=
 if deaths<parties then "survivors" else "last representative"
--@ 42457 | 同侧最后一名当事人死亡改变适格续行主体，不能沿用首次死亡时的分支 | 私人诉讼诉因存续，判决前，最后一人由其遗嘱执行人或管理人代表
theorem lastParty (n : Nat) : survivor (n+2) (n+1)="survivors" ∧
 survivor (n+2) (n+2)="last representative" := by simp [survivor]
abbrev excuse (affidavit known futile : Bool) := affidavit && known && futile
--@ 42674 | 穷尽行政救济的例外须附宣誓书同时说明机关知悉和徒劳，三者分别不可缺 | 仅第2条所指惯行，拒绝仍须记明理由
theorem discretion : excuse true true true ∧ ¬excuse true true false ∧ ¬excuse true false true ∧
 ¬excuse false true true := by decide
abbrev joined (interested municipality ag : Bool) := interested && municipality && ag
--@ 42679 | 涉及市条例效力及合宪问题时，通知总检察长不能代替纳入市镇为当事人，反之亦然 | 普通非集体诉讼，ag只代表通知和听取机会，非强制列为当事人
theorem municipal : joined true true true ∧ ¬joined true true false ∧ ¬joined true false true := by decide
end MA.EquityProcedure
#print axioms MA.EquityProcedure.choice
#print axioms MA.EquityProcedure.closure
#print axioms MA.EquityProcedure.certify
#print axioms MA.EquityProcedure.hearingDay
#print axioms MA.EquityProcedure.composition
#print axioms MA.EquityProcedure.successor
#print axioms MA.EquityProcedure.substitute
#print axioms MA.EquityProcedure.performance
#print axioms MA.EquityProcedure.incompatible
#print axioms MA.EquityProcedure.retract
#print axioms MA.EquityProcedure.safeguards
#print axioms MA.EquityProcedure.confidentiality
#print axioms MA.EquityProcedure.selfReport
#print axioms MA.EquityProcedure.lastParty
#print axioms MA.EquityProcedure.discretion
#print axioms MA.EquityProcedure.municipal
