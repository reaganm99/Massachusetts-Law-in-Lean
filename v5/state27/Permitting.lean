import Std
namespace MA.PermitPeriods
structure Site where
  priority : Bool
  growth : Bool
  certificate : Bool
  wetland : Bool
  tideland : Bool
  habitat : Bool
  critical : Bool

def expedited (s : Site) := s.priority && s.growth && s.certificate &&
 !(s.wetland || s.tideland || s.habitat || s.critical)
def duration (comment : Bool) : Nat := if comment then 210 else 180
def deadline (complete : Nat) (comment : Bool) (restart : Option Nat) :=
 restart.getD complete + duration comment
abbrev deemed (n : Nat) (publicInput : Bool) (restarted : Option Nat) (decision : Nat) :=
 deadline n publicInput restarted < decision
def compelled (otherAgency judicial enforcement : Bool) := otherAgency || judicial || enforcement
def negotiated (goodCause applicantRequest consentAgency agencyRequest consentApplicant : Bool) :=
 goodCause && ((applicantRequest && consentAgency) || (agencyRequest && consentApplicant))
--@ 25569 | 两种指定地位和证明同时满足时，即便仅项目的一部分落在列举排除区也会阻断快审资格 | 按四分项累积理解，地理与资格事实外给，habitat指依法划定的优先栖息地
theorem partialOverlap (s : Site) (h : expedited s) :
 ¬expedited {s with habitat:=true} ∧ ¬expedited {s with wetland:=true} ∧
 expedited {s with critical:=false} := by
 simp [expedited] at *; grind
--@ 25569 25570 | 相同完整通知日和同一最终处理日下，无公众评论程序推定批准但有评论程序未逾期，恰为第181至210日 | 适格项目，§4无阻却，无延长或放弃，完整通知次日算第1日；比较两个假设流程，尚未加届满后申请人义务
theorem thirtyDays (n action : Nat) :
 (deemed n false none action ∧ ¬deemed n true none action) ↔
 n+181≤action ∧ action≤n+210 := by simp [deemed,deadline,duration]; omega
--@ 25572 | 司法程序妨碍时没有申请人同意也可触发必须延长，但协商路径中机关提出书面请求并不能代替对方同意 | 机关已认定各事由，enforcement只指可能导致撤销现有许可且拒绝申请的执法程序，书面通知与副本另核
theorem distinct :
 compelled false true false ∧ ¬negotiated true false true true false ∧
 negotiated true true true false false ∧ ¬negotiated false true true true true := by decide
def pauseEnd (initial suspended resumed : Nat) (comments : Bool) :=
 initial + duration comments + (resumed-suspended)
--@ 25569 25572 | 若按原因消失通知次日重新给足审查期，相比仅冻结中间时段，新增时间正好等于暂停之前已过天数 | 限强制延长，首次完整通知至暂停至恢复依次发生，日差口径，无再次暂停；仅冻结为对照解释
theorem elapsed (n s r : Nat) (c : Bool) (h : n≤s ∧ s≤r) :
 deadline n c (some r) = pauseEnd n s r c + (s-n) := by
 simp [deadline,pauseEnd]; omega
--@ 25569 25570 25572 | 两种延期解释会使同一决定得到不同默示许可结果的充要条件是暂停前已经经过至少一天 | 存在某决定日，暂停在原期限内，适格、§4无阻却且无其他延长。依据第5条重启与备选冻结读法做敏感性检验
theorem interpretation (n s r : Nat) (c : Bool) (h : n≤s ∧ s≤r) (_before : s≤n+duration c) :
 (∃ a, r≤a ∧ pauseEnd n s r c<a ∧ ¬deemed n c (some r) a) ↔ n<s := by
 have eqn := elapsed n s r c h
 constructor
 · rintro ⟨a,_,b,d⟩; unfold deemed at d; omega
 · intro l
   refine ⟨deadline n c (some r), ?_, by omega, ?_⟩
   · simp [deadline]
   · unfold deemed; omega
--@ 25569 25570 25572 | 普通流程第40天停、第60天恢复，按冻结法第200天到期、重启法第240天到期，第201天的决定两解分离 | 序日零为完整通知，§4无阻却，原因消失当日通知，未代入周末假日
theorem witness : pauseEnd 0 40 60 false=200 ∧ deadline 0 false (some 60)=240 ∧
 pauseEnd 0 40 60 false<201 ∧ ¬deemed 0 false (some 60) 201 := by decide
abbrev followUp (expiry filed : Nat) (attached facts certifiedAll : Bool) :=
 expiry<filed ∧ filed≤expiry+3 ∧ attached ∧ facts ∧ certifiedAll
--@ 25570 | 申请人第三日按期提交也须附申请、事实并说明已向所有法定对象认证邮寄；单有推定批准不保证履行此义务 | 不由通知遗漏直接推出批准失效，计日无顺延
theorem duty (d : Nat) : followUp d (d+3) true true true ∧
 ¬followUp d (d+3) true true false ∧ ¬followUp d (d+4) true true true := by
 simp [followUp]
abbrev approvals (energy housing : Bool) := energy && housing
--@ 25575 | 经济发展负责人制定实施规章需两方批准，不能把两个机关的个别同意当成完整批准 | 不含各发证机关为其许可另订规则的裁量
theorem approval : approvals true true ∧ ¬approvals true false ∧ ¬approvals false true := by decide
def preliminary (complete approvable : Bool) (decisionDay : Nat) :=
 complete && approvable && decide (60<decisionDay)
--@ 24980 | 只补齐材料而不具可批性不能触发60天默示批准，合格时第60日处理与第61日处理分离 | 初步资格阶段，decisionDay是首次行动日，后续确认30日规则不套用本结论
theorem eligibility : ¬preliminary true false 61 ∧ ¬preliminary true true 60 ∧ preliminary true true 61 := by decide
def existing (approved builtAfter : Bool) := (approved && builtAfter,approved,false)
--@ 24976 | 原有分区获批后支出优先与新建触发的一次密度奖金可以分离，二者均不自动给分区激励付款 | 三位依次为奖金、优先、激励，假定符合第9条其他条件，仅限本条原有分区
theorem construction : existing true false=(false,true,false) ∧ existing true true=(true,true,false) := by decide
structure Exceptions where
 timelyFinding : Bool
 properNotice : Bool
 timelyCure : Bool
 misleading : Bool
 substantial : Bool

def veto (x : Exceptions) :=
 (x.timelyFinding && x.properNotice && !x.timelyCure) || x.misleading || x.substantial
def grantPath (permit : Bool) (site : Site) (due decision : Nat) (x : Exceptions) :=
 permit && expedited site && decide (due<decision) && !veto x
def appealAnchor (grant : Bool) (filed : Option Nat) :=
 if grant then filed else none
--@ 25571 | 材料不齐分支需要及时认定、适当通知、未及时补正三项同时成立；补正不能抵消虚假信息等独立阻却 | misleading与substantial指主管已认定的最终虚假误导或影响处理所需信息的重大变更
theorem exceptions (x : Exceptions) :
 ¬veto x ↔ ((x.timelyFinding ∧ x.properNotice → x.timelyCure) ∧
 ¬x.misleading ∧ ¬x.substantial) := by
 simp [veto]; grind
--@ 25568 25569 25570 25571 | 同一适格地点和同一逾期日，若属定义排除的豁免请求或已认定虚假，均不能只凭逾期认定许可 | 仅快照列示路径，permit是§1适格许可，非对联邦授权和实际管辖权作推论，未改变§7保留事项
theorem notAutomatic (s : Site) (h : expedited s) (d : Nat) :
 let clear := Exceptions.mk false false false false false
 grantPath true s d (d+1) clear ∧
 ¬grantPath false s d (d+1) clear ∧
 ¬grantPath true s d (d+1) {clear with misleading:=true} := by
 simp [grantPath,veto,h]
--@ 25569 25570 25571 25572 | 对独立合格申请，同时纳入三类阻却后，冻结与重启两种读法出现不同许可结果的完整区间 | 假定项目条件与排除事实不因解释变化，未放弃期限，恢复日当日通知。仅对快照法条建模
theorem materialGap (x : Exceptions) (s : Site) (p : Bool) (n paused r d : Nat) (c : Bool) :
 (grantPath p s (pauseEnd n paused r c) d x ∧ ¬grantPath p s (deadline n c (some r)) d x) ↔
 (p ∧ expedited s ∧ ¬veto x ∧ pauseEnd n paused r c < d ∧ d≤deadline n c (some r)) := by
 simp [grantPath]; grind
--@ 25570 25571 25573 | 默示许可成立后第三天合法提交通知，诉期起点随通知移动，阻却成立则不能从该通知推出同一诉期 | 只看§3许可的上诉期起点，无效、缺失或迟延通知的另行救济未决
theorem appeal (d : Nat) :
 followUp d (d+3) true true true ∧
 appealAnchor true (some (d+3)) = some (d+3) ∧
 appealAnchor false (some (d+3)) = none ∧ d≠d+3 := by simp [followUp,appealAnchor]

end MA.PermitPeriods
#print axioms MA.PermitPeriods.partialOverlap
#print axioms MA.PermitPeriods.thirtyDays
#print axioms MA.PermitPeriods.distinct
#print axioms MA.PermitPeriods.elapsed
#print axioms MA.PermitPeriods.interpretation
#print axioms MA.PermitPeriods.witness
#print axioms MA.PermitPeriods.duty
#print axioms MA.PermitPeriods.approval
#print axioms MA.PermitPeriods.eligibility
#print axioms MA.PermitPeriods.construction
#print axioms MA.PermitPeriods.exceptions
#print axioms MA.PermitPeriods.notAutomatic
#print axioms MA.PermitPeriods.materialGap
#print axioms MA.PermitPeriods.appeal
