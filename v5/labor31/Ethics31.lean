import Std
namespace MA.Ethics31
-- https://www.mass.gov/regulations/930-CMR-1
-- https://www.mass.gov/regulations/930-CMR-2
-- https://www.mass.gov/regulations/930-CMR-3
-- https://www.mass.gov/regulations/930-CMR-4

def enforcementCutoff (learned lastAction : Nat) := min (learned+5) (lastAction+6)
--% m930-49 | 930 CMR 1.02(8)(a),(e),(f) | 最后相关行为晚于或等于正式知悉前一年时由知悉五年线控制或并列；知悉迟超过一年才被六年线严格截短 | 仅新制单案年距，同月同日周年；不假定调查咨询算知悉，不评价连续行为拆分及恰六年特殊措辞
theorem longStop (learned lastAction : Nat) :
 learned+5-enforcementCutoff learned lastAction = learned-(lastAction+1) ∧
 (enforcementCutoff learned lastAction < learned+5 ↔ learned>lastAction+1) := by
 unfold enforcementCutoff;omega

def learned (listedActual adviceOnly complaintReceived : Bool) :=
 (listedActual && !adviceOnly) || complaintReceived
def newRule (conductNew pending orderFiled alreadyBarred : Bool) :=
 (conductNew || (pending && !orderFiled)) && !alreadyBarred
--% m930-49 | 930 CMR 1.02(8)(b)–(e) | 咨询中获得信息不自行启动知悉时钟，另收合格投诉可启动；过渡日待决未提交说明理由令亦不能复活已失时效请求 | 2009年9月29日，adviceOnly仅限定咨询渠道，投诉为独立渠道，已备案命令案件旧制另计
theorem independentComplaint : ¬learned true true false ∧ learned true true true ∧
 newRule false true false false ∧ ¬newRule false true false true ∧ ¬newRule false true true false := by decide

def counselReliance (filed withinClass accurate goodFaith : Bool) (sentAfter : Option Nat) :=
 filed && withinClass && accurate && goodFaith && !(sentAfter.any fun n => decide (n≤30))
--% m930-49 | 930 CMR 1.03(2)–(3) | 市镇法律顾问意见已报备而委员会第31日才通知异议，三十日沉默分支与第30日通知不同，但沉默不能补正重大遗漏 | 仅请求人及其所代表者，事实完整准确且无恶意，按收件后发出通知起算，不断言事后救济
theorem opinionReliance :
 counselReliance true true true true (some 31) ∧ ¬counselReliance true true true true (some 30) ∧
 ¬counselReliance true true false true none ∧ ¬counselReliance false true true true none := by decide

def deletion (elapsed : Nat) (position written reasons certified pay chart description : Bool) :=
 written && (decide (elapsed≤60) || (reasons && certified && pay && chart && (!position || description)))
--% m930-57 | 930 CMR 2.04(2)–(3) | 逾六十日仅删除人员时不必附所删职位的职务说明；其他资料齐全但缺该说明，删人员和删职位恰在窗口后分歧 | 以收到执行主任请求为起点，其他书面项目满足，不含新增规则
theorem positionAfterWindow (elapsed : Nat) :
 (deletion elapsed false true true true true true false ≠ deletion elapsed true true true true true true false)
 ↔ elapsed>60 := by simp [deletion]

abbrev annualList (received submit : Nat) := received≤submit ∧ submit≤received+60
abbrev newHire (employed submit : Nat) := employed≤submit ∧ submit≤employed+10
--% m930-57 | 930 CMR 2.03(2),2.05 | 若名单请求后才有新任人员，等到名单最迟日才一并报姓名，只在入职不早于请求后第五十日才及时 | 假定入职在该六十日窗口内，仅比较两项报送期限，不把新任人员当然列为报告年任职者
theorem lateBatch (r hired : Nat) (inside : r≤hired) (endWindow : hired≤r+60) :
 (annualList r (r+60) ∧ newHire hired (r+60)) ↔ r+50≤hired := by
 unfold annualList newHire;omega

def inquiryConfidential (voted published authorized : Bool) := !(voted && published && authorized)
def identityDuty (memberOrStaff : Bool) := memberOrStaff
--% m930-71 | 930 CMR 3.01(2)–(6) | 合理依据认定表决及授权已公开可解除针对调查存在性的保密要求，不能仅据此解除投诉人身份保密要求 | 限委员与雇员，不处理向法院或执法机关的另行披露许可
theorem protectedIdentity :
 inquiryConfidential true false true ∧ ¬inquiryConfidential true true true ∧ identityDuty true := by decide

def disclosurePath (appointingAllowed boardMember appearance boardAllowed redacted : Bool) :=
 redacted && (appointingAllowed || (boardMember && appearance && boardAllowed))
--% m930-71 | 930 CMR 3.02(3)(a)–(c) | 保密规则阻断向任命机关披露时，转交委员会完整件仅适用于特定外观冲突披露，公开删节件本身不足 | 仅需保密的材料，假设标注及交付符合要求，appearance为268A §23(b)(3)，两路均不可行则不得依赖披露行事
theorem boardFallback (appearance can redacted : Bool) :
 disclosurePath false true appearance can redacted ↔ appearance=true ∧ can=true ∧ redacted=true := by
 cases appearance <;> cases can <;> cases redacted <;> decide

def counter (form idOK : Bool) (payment copying : Nat) :=
 (form && idOK,form && idOK && decide (payment≥copying))
def post (form signedID bankCheck : Bool) (amount copying mail : Nat) :=
 form && signedID && bankCheck && decide (amount≥copying+mail)
--% m930-77 | 930 CMR 4.01(3)–(5) | 表单证件齐全且仅付足复制费，柜台可取得副本但邮寄副本在邮费为正时仍不足；现场查阅本身无复制费门槛 | 邮寄申请另附含签名的身份证明副本和银行支票，费用额由委员会确定
theorem postageGap (copy fee : Nat) :
 counter true true copy copy=(true,true) ∧
 (counter true true 0 copy).1=true ∧
 (¬post true true true copy copy fee ↔ fee>0) := by simp [counter,post]


def inspections (filer years requester address represented principalNamed signed dated : Bool) :=
 filer && years && requester && address && (!represented || principalNamed) && signed && dated
--% m930-77 | 930 CMR 4.01(3)–(5) | 代理他人查阅时遗漏委托人并不能靠提交合格证件及付费补救，邮寄与柜台路径同样受此缺项影响 | 假设其余表格栏项正确，委托人若确存在须填写，自行申请不需虚填
theorem requesterRole (represented : Bool) :
 let complete := inspections true true true true represented false true true
 ((counter complete true 10 10).2=true ∧ post complete true true 20 10 10=true) ↔ represented=false := by
 cases represented <;> decide

end MA.Ethics31
#print axioms MA.Ethics31.longStop
#print axioms MA.Ethics31.independentComplaint
#print axioms MA.Ethics31.opinionReliance
#print axioms MA.Ethics31.positionAfterWindow
#print axioms MA.Ethics31.lateBatch
#print axioms MA.Ethics31.protectedIdentity
#print axioms MA.Ethics31.boardFallback
#print axioms MA.Ethics31.postageGap
#print axioms MA.Ethics31.requesterRole
