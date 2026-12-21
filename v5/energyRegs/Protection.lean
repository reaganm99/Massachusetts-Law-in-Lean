import Std
namespace MAPrograms

def interpret (technical special conflicts repugnant : Bool) :=
  (technical || special, !conflicts && !repugnant)
-- @ 6204|118技术词及有法律特义的词适用专义，普通解释规则遇违背立法明意或语境时另论|不裁断实际词义，变量为解释判断
theorem technicalMeaning :
    interpret false true false false = (true,true) ∧ interpret true false false true = (true,false) := by decide

def audit (deidentified aggregate countNamed appealed overturned : Bool) :=
  deidentified && aggregate && countNamed && appealed && overturned
-- @ 6210|登记年度审计须同时去标识及汇总，载明名单人数与上财年上诉和撤销数|只抽取三项计数字段的有无，不代表全部报告合规
theorem anonymization :
    audit true false true true true = false ∧ audit true true true true false = false ∧
    audit true true true true true = true := by decide

inductive Partner where | state | federal | federalCreated | privateEntity | unclassified
  deriving DecidableEq
def agreement (p : Partner) (mandate regulation discretion : Bool) :=
  p != .unclassified && mandate && regulation && discretion
-- @ 6212|委员会可裁量为履行c.19C与118规定同私营实体协议，私营身份不当然排除|只测列举对手方及法定目的，不推导强制义务
theorem privatePartner : agreement .privateEntity true true true = true ∧ agreement .privateEntity false true true = false := by decide

def discrimination (subject recipient commissionServices listedGround excluded denied otherwiseAdverse : Bool) :=
  (subject || recipient) && commissionServices && listedGround && (excluded || denied || otherwiseAdverse)
-- @ 6214|基于语言等法定原因排除报告对象参与委员会服务，即使不是保护服务接收人仍受禁止|listedGround含列举歧视因果，不裁断事实或救济
theorem protectedSubject :
    discrimination true false true true true false false = true ∧
    discrimination false true true false true false false = false := by decide

def advisory (n : Nat) (employeeVotes chairFromMembers annual : Bool) :=
  decide (3 ≤ n ∧ n ≤ 15) && !employeeVotes && chairFromMembers && annual
-- @ 6216|咨询委员会3至15人，委员会雇员不能作为表决成员，主席须从成员中选且至少每年开会|主席任期及特别州雇员身份另计
theorem employeeVote :
    advisory 15 false true true = true ∧ advisory 15 true true true = false ∧ advisory 2 false true true = false := by decide

def petition (businessSinceReceipt calendarPastDeadline : Nat) (good : Bool) (grant : Nat) :=
  decide (businessSinceReceipt ≤ 10) ||
    (good && decide (0 < grant ∧ grant ≤ 30 ∧ calendarPastDeadline ≤ grant))
def division (businessSinceMail : Nat) := decide (businessSinceMail ≤ 13)
-- @ 6218 6219|报告复核收件后十工作日，正当理由经准最多加三十自然日，照护人员再诉从决定寄发计十三工作日|只测适格案件时钟，工作日与逾期自然日独立输入，不互相折算
theorem successiveReview :
    petition 11 1 true 0 = false ∧ petition 11 1 true 30 = true ∧
    petition 35 31 true 30 = false ∧ division 13 = true ∧ division 14 = false := by decide

def prospective (consentBefore notified searched absent : Bool) := consentBefore && notified && searched && absent
def currentSearch (elects consentBefore notified : Bool) := !elects || (consentBefore && notified)
-- @ 6226 6227|新聘照护人员须先书面同意并查无登记，在职人员查询有裁量但决定查询仍须事先书面同意与告知|只测查询和结果前提，不处理既有登记后续措施
theorem currentDiscretion :
    prospective true true false false = false ∧ currentSearch false false false = true ∧
    currentSearch true false true = false := by decide

def developmental (substantialAreas onset : Nat) (cause indefinite support : Bool) :=
  cause && indefinite && support && decide (onset < 22 ∧ 3 ≤ substantialAreas)
-- @ 6231|发育障碍定义要求22岁前显现及至少三个主要生活领域实质受限，并须满足病因、长期性和支持需求|未将此定义等同一般残障，医学和跨规章判断外给
theorem manifestation :
    developmental 3 21 true true true = true ∧ developmental 4 22 true true true = false ∧
    developmental 2 18 true true true = false := by decide

def discharged (received : Bool) (named : List Nat) (reporter : Nat) := received && named.contains reporter
-- @ 6234|同一涉嫌虐待事件的合并报告须实际送达并列名才为该名强制报告人履责|编号为合成人物，同一事件及其余形式要件预设
theorem groupReport :
    discharged true [1,2] 2 = true ∧ discharged true [1,2] 3 = false ∧ discharged false [1,2] 1 = false := by decide

def emergencyResponse (hoursAfterReceipt : Nat) (completed filed : Bool) :=
  decide (hoursAfterReceipt ≤ 24) && completed && filed
-- @ 6243|紧急案件从调查机关收到报告起24小时内完成初次响应并另须提交表格|时限仅指完成响应，表格期限未推断
theorem completion :
    emergencyResponse 24 false true = false ∧ emergencyResponse 25 true true = false ∧
    emergencyResponse 24 true true = true := by decide

def companion (age : Nat) (supervisor requested consent participates : Bool) :=
  decide (age ≥ 18) && (!supervisor || (requested && consent)) && !participates
-- @ 6250|假定无其他利害，主管陪同须证人请求及调查员同意，陪同不许参与实际访谈|主管限涉案雇主主管或管理人，其余利害关系措辞未裁定
theorem silentCompanion :
    companion 18 true true true false = true ∧ companion 18 true true false false = false ∧
    companion 19 false true true true = false := by decide

def quorum (commissioners : Nat) := decide (commissioners ≥ 2)
-- @ 6258|调查听证出席法定人数是至少两名委员，增加其他人员不能凑足|限6.04调查听证，不推定其他会议法定人数
theorem commissionerCount (n : Nat) : quorum (n+1) = true ↔ n ≥ 1 := by simp [quorum]

def planFiled (days : Nat) (narrative supervisors performers start extras : Bool) :=
  decide (days ≤ 30) && narrative && supervisors && performers && start && extras
-- @ 6263|保护服务提供者须委员会接受调查报告后30日内制订提交计划，列明监督者、履行者、起始日等|起始日含拟定或实际，extras为所需补充信息
theorem protectionPlan :
    planFiled 30 true true true true true = true ∧ planFiled 30 true true false true true = false ∧
    planFiled 31 true true true true true = false := by decide

def hearing (hours : Nat) (harm attempts waiver : Bool) :=
  decide (hours ≥ 24) || (harm && attempts && waiver)
-- @ 6268|紧急保护听证通常提前24小时通知，缩短须法院认定延迟会立即产生可合理预见伤害且已合理尝试通知并准许免除|仅通知，不替代贫困者律师等保障
theorem emergencyWaiver :
    hearing 0 true true true = true ∧ hearing 0 true false true = false ∧ hearing 24 false false false = true := by decide

def confidentiality (authorized commission eohhs referred : Bool) :=
  !(authorized && (commission || (eohhs && referred)))
-- @ 6272|报告个人资料保密，EOHHS机关人员须有授权并获调查或保护服务转介才符合该项例外|仅9.03(1)工作人员例外，未推出可向其他主体披露
theorem referralRequired :
    confidentiality true false true false = true ∧ confidentiality true false true true = false := by decide
end MAPrograms

#print axioms MAPrograms.technicalMeaning
#print axioms MAPrograms.anonymization
#print axioms MAPrograms.privatePartner
#print axioms MAPrograms.protectedSubject
#print axioms MAPrograms.employeeVote
#print axioms MAPrograms.successiveReview
#print axioms MAPrograms.currentDiscretion
#print axioms MAPrograms.manifestation
#print axioms MAPrograms.groupReport
#print axioms MAPrograms.completion
#print axioms MAPrograms.silentCompanion
#print axioms MAPrograms.commissionerCount
#print axioms MAPrograms.protectionPlan
#print axioms MAPrograms.emergencyWaiver
#print axioms MAPrograms.referralRequired
