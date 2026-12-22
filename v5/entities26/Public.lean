import Std
namespace MA.Entities26
-- 111L: institutional governance only
def council (meetings : Nat) (publicMeetings records annual timely update recipients : Bool) :=
  decide (2 ≤ meetings) && publicMeetings && records && annual && timely && update && recipients
--@ 32072 | 咨询理事会每年至少两次且全部公开，公开记录、年底前送达全体指定收件人并含法定更新为独立要求 | 仅第9条d至f，适当周期及内容充分性外判
theorem publicRecords :
    council 2 true true true true true true ∧ ¬ council 3 false true true true true true ∧
    ¬ council 2 true false true true true true ∧ ¬ council 2 true true true true false true := by decide

-- 112A §3: conditions under the compact, not a representation that MA has implemented it.
inductive Move where | compact | nonParty
def dualPermitted (oldActive evidence qualified : Bool) :=
  evidence && qualified && !oldActive
def afterMove (to : Move) (oldActive evidence qualified : Bool) :=
  match to with
  | .compact => (true, dualPermitted oldActive evidence qualified, false)
  | .nonParty => (false,false,true)
--@ 32728 | 两成员州间可提前申请但不能同时持两州多州证，须证明迁居并符合新州条件，迁至非成员州则原证转单州 | 协定运行的假设，麻州尚未实施。输出为新多州证申请路径、签发与持有门槛、旧证转换
theorem advanceApplication :
    afterMove .compact true true true = (true,false,false) ∧
    afterMove .compact false false true = (true,false,false) ∧
    afterMove .compact false true true = (true,true,false) ∧
    afterMove .nonParty true true true = (false,false,true) := by decide

-- 113 §3, repealed 2025-11-25. Gate dated snapshots, not transitional cases.
def historicalRequest (yyyymmdd elapsedDays : Nat) (satisfied friend kin request : Bool) : Option Bool :=
  if yyyymmdd < 20251125 then
    some (satisfied && (friend || kin) && request && decide (elapsedDays < 14))
  else none
--@ 32738 | 历史条文仅2025年11月25日废止前，十四日内经认可的朋友或亲属提出指定请求触发依请处理义务 | 2025 c.73 §31。仅旧法适用期内第1条对象，按经过整日小于14，排除过渡情形
theorem formerClaim :
    historicalRequest 20251010 13 true true false true = some true ∧
    historicalRequest 20251010 1 false true true true = some false ∧
    historicalRequest 20251125 2 true true true true = none := by decide

def veteranAnnual (allOffices analysis changes priorities website : Bool) :=
  (allOffices && analysis && changes && priorities,website)
--@ 32900 | 退伍军人事务倡导人年度报送含服务分析、改革建议与实施优先顺序，网站公开不能替代 | 指定收件机关逐一齐备作为输入，报告活动等其他内容假定齐备
theorem publishing :
    veteranAnnual true true true false true = (false,true) ∧
    veteranAnnual true true true true false = (true,false) ∧
    veteranAnnual false true true true true = (false,true) := by decide

def plan (regulations law agreement allServices funds administration reporting termination : Bool) :=
  regulations && law && agreement && allServices && funds && administration && reporting && termination
--@ 32948 | 社保扩展计划符合州规则仍须六项条件，含全部适格服务及重大不履行时授权终止 | 仅4(a)，资金来源及充足保障、报告和终止程序分别整体输入，非实际终止
theorem nonOmission : plan true true true true true true true true ∧
    ¬ plan true true true true true true true false ∧
    ¬ plan true true true false true true true true := by decide

def waiver (lack causal finding : Bool) := (lack && causal,lack && causal && finding)
def overdue (now : Nat) (notice : Option Nat) (necessaryActions : Bool) :=
  match notice with
  | none => false
  | some t => !necessaryActions && decide (t+180 < now)
--@ 33119 33121 | 偏远供应商缺宽带与不能履行须有因果，认定后可豁免，恢复后180日行动期按通知起算 | 已授予互联所涉特定义务的临时豁免，未通知不推定永久免除，非隐私义务豁免
theorem deadlineFromNotice (available lag : Nat) (h : 0 < lag) :
    waiver true true false = (true,false) ∧ waiver true false true = (false,false) ∧
    overdue (available+181) (some available) false ∧
    ¬ overdue (available+181) (some (available+lag)) false := by
  simp [waiver,overdue];omega
def ehr (everySecure direct facility interop linked statePrivacy federalPrivacy : Bool) :=
  (everySecure && (direct || facility),interop && linked && statePrivacy && federalPrivacy)
--@ 33118 33119 | 可由机构提供患者访问机制，互联及州联邦隐私要求并不因访问合格自动满足 | 仅一般规则，所有本人记录可安全访问，未涉及豁免
theorem accessPrivacy :
    ehr true false true true true false true = (true,false) ∧
    ehr false true true true true true true = (false,true) := by decide
end MA.Entities26
#print axioms MA.Entities26.publicRecords
#print axioms MA.Entities26.advanceApplication
#print axioms MA.Entities26.formerClaim
#print axioms MA.Entities26.publishing
#print axioms MA.Entities26.nonOmission
#print axioms MA.Entities26.deadlineFromNotice
#print axioms MA.Entities26.accessPrivacy
