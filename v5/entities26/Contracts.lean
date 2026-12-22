import Std
namespace MA.Entities26
-- 149A §§1,4 and §§14,16. Ordinary files versus annual exempt procedures.
def procedure (value : Nat) (exempt notice approvedProcedures : Bool) :=
  decide (5000000 ≤ value) && (if exempt then approvedProcedures else notice)
--@ 35326 35342 35331 35334 | 风险施工管理与设计施工总承包均为五百万美元起，普通项目走开工通知门槛，豁免机构走程序批准门槛 | 合格项目、各自机构名单独立输入，限§4及§16(a)(d)(e)，不免两阶段采购
theorem approvalPaths :
    procedure 5000000 true false true ∧ ¬ procedure 5000000 false false true ∧
    ¬ procedure 4999999 false true false ∧ ¬ procedure 5000000 true true false := by decide
def ordinaryCM (submitted decided : Nat) := decide (submitted+60 ≤ decided)
def ordinaryDB (submitted decided : Nat) := decide (decided ≤ submitted+60)
def regulation (complete decided : Nat) := decide (complete ≤ decided ∧ decided ≤ complete+60)
def cmJoint (submitted complete decided : Nat) :=
  ordinaryCM submitted decided && regulation complete decided
def dbJoint (submitted complete decided : Nat) :=
  ordinaryDB submitted decided && regulation complete decided
--@ 35342 | 风险施工管理普通申请按不少于60天，叠加945 CMR 2.06完整申请日起60天内，同日提交齐全则只剩第60日 | 条件推论，及时性另判，假定相同计日及决定事件。行政法规另见cross.csv
theorem singleton (s d : Nat) : cmJoint s s d ↔ d = s+60 := by
  simp [cmJoint,ordinaryCM,regulation];omega
--@ 35342 | 初次提交起算若早于齐备，兼容区间下端为齐备日与初次加60日较晚者，上端为齐备加60日，始终有解 | 假定法条从初次提交算且不暂停，行政法规从齐备算，未处理休日
theorem intervalCM (s c d : Nat) (h : s ≤ c) :
    (cmJoint s c d ↔ max c (s+60) ≤ d ∧ d ≤ c+60) ∧ cmJoint s c (c+60) := by
  simp [cmJoint,ordinaryCM,regulation];omega
--@ 35334 | 设计施工总承包按初次提交后60天内且不得早于齐备日决定，则可选日期存在当且仅当齐备延迟不超60天 | 假设两起算点分离且不暂停，后者为945 CMR 3.06的程序读法，非实务结论
theorem possibleDB (s c : Nat) (_h : s ≤ c) :
    (∃ d, dbJoint s c d) ↔ c ≤ s+60 := by
  constructor
  · rintro ⟨d,hd⟩
    simp [dbJoint,ordinaryDB,regulation] at hd;omega
  · intro k
    exact ⟨c,by simp [dbJoint,ordinaryDB,regulation,k]⟩
--@ 35342 35334 | 对照一般项目两种60日文本，迟61日补齐在分起算读法下只剩施工管理可行；同日起算设计施工仍可较早决定 | 两种采购途径不是同一申请必须同时遵守的规范
theorem contrastingClocks :
    cmJoint 0 61 61 ∧ ¬ dbJoint 0 61 61 ∧ dbJoint 61 61 70 ∧
    ¬ cmJoint 61 61 70 ∧ cmJoint 61 61 121 := by decide

def transfer (city mayor selectmen unfit willing writing : Bool) :=
  (if city then mayor else selectmen) && unfit && willing && writing
def reversion (received sold hired : Bool) := received && (sold || hired)
--@ 33860 | 市长与镇选举委员会批准不可互代，合格受托方书面承诺后若出租也触发收益及保管回归 | 患病或失能不适任的公用马，受托机构适格及已交付另判
theorem returnCustody : transfer true true false true true true ∧
    ¬ transfer false true false true true true ∧ reversion true false true ∧
    ¬ reversion false true true := by decide

def treble (paid : Nat) (chapter23K chapter23N expired effectiveGoodFaith : Bool) :=
  if !chapter23K && !chapter23N && expired && !effectiveGoodFaith then 3*paid else 0
def venue (knowledge consent exempt : Bool) (winnerLiability : Nat) :=
  if (knowledge || consent) && !exempt then winnerLiability else 0
--@ 33895 33896 | 指定赌博付款三个月内未以非串通方式有效追诉，第三人三倍路径传至知情或同意的非豁免场所责任人 | 只看第一类且全额支付，法定例外按23K及23N，三月是否已满外给，金额0仅指无此路径
theorem derivative (p : Nat) (k c exempt : Bool) (h : 0 < p) :
    (0 < venue k c exempt (treble p false false true false) ↔ (k ∨ c) ∧ ¬ exempt) ∧
    treble p false true true false = 0 ∧ treble p false false true true = 0 := by
  cases k <;> cases c <;> cases exempt <;> simp [treble,venue,h]

-- 140D §26: only the amount within all necessary limitations.
def cardLimit (useTime noticeSteps otherCap : Nat)
    (accepted warning lossInstructions idMethod proved : Bool) :=
  if accepted && warning && lossInstructions && idMethod && proved && decide (useTime < noticeSteps)
  then min 5000 otherCap else 0
--@ 34459 | 持卡人未经授权责任以合理通知步骤完成时为界，即使实际收件更迟也不能据后者追索 | 假定其他条件和发卡人举证已满足，分为单位，比较必要上限而非判债
theorem noticeMismatch (useTime steps receipt cap : Nat) (h : 0 < cap) :
    (cardLimit useTime steps cap true true true true true = 0 ∧
      0 < cardLimit useTime receipt cap true true true true true) ↔ steps ≤ useTime ∧ useTime < receipt := by
  by_cases hs : useTime < steps <;> by_cases hr : useTime < receipt <;>
    simp [cardLimit,hs,hr] <;> omega
def corporate (employees : Nat) (sameIssuer contract employee : Bool) :=
  decide (10 ≤ employees) && sameIssuer && contract && !employee
--@ 34452 34459 34461 | 商业交易的一般除外不能排除第26条；同一发卡人十名员工起可约定组织责任但员工不脱离第26条 | 限第2(a)条除外，其他独立除外与协议效力外判，员工上限受更低协议约束
theorem staffCap (n cap : Nat) :
    ¬ corporate n true true true ∧ (corporate n true true false ↔ 10 ≤ n) ∧
    cardLimit 1 2 cap true true true true true ≤ cap ∧
    cardLimit 1 2 cap true true true true true ≤ 5000 := by
  simp [corporate,cardLimit];omega

def reciprocity (outLicensed equivalent : Bool) := outLicensed && equivalent
--@ 34484 | 外州电工资格本身不足，须考官认为法律标准实质相当才进入免试裁量 | 不推定获发证，年费另定
theorem boardView : ¬ reciprocity true false ∧ reciprocity true true ∧ ¬ reciprocity false true := by decide
def duration (joined jointInApplication : Bool) (months : Nat) :=
  if !joined then 0 else if jointInApplication then max 6 months else 6
--@ 35355 | 仅联合申请的当事人受六个月约束，申请中双方约定只可延长 | 适格申请下有效决定，整月，零仅无本条约束
theorem extension (m : Nat) :
    (duration true true m > duration true false m ↔ 6 < m) ∧
    duration false true m = 0 := by simp [duration];omega
def exam (denominational religiousConflict unreasonable : Bool) :=
  let excuse := !denominational && religiousConflict
  (excuse,excuse && !unreasonable)
--@ 35610 | 非宗教学校学生因宗教信仰无法考试，补考构成不合理负担时不当然撤销原考试豁免 | 限考试且但书只约束补考的读法，不推定可收费或处罚
theorem accommodation : exam false true true = (true,false) ∧
    exam false true false = (true,true) ∧ exam true true false = (false,false) := by decide

def binding (months : Nat) (debtByExecution standard acceptance copyNow copyEmployer account : Bool) :=
  let valid := decide (months ≤ 24) && debtByExecution && standard && acceptance && copyNow
  (valid,valid && copyEmployer && account)
--@ 35837 35838 | 未来工资让与两年内形式完备且签立当日交本人副本，不代表已约束雇主，仍需向雇主交副本及明细 | 限非第2条且无第8条例外，书面标准及接受含其他法定要求，婚姻条款效力未判
theorem employerAccount : binding 24 true true true true true false = (true,false) ∧
    binding 24 true true true true true true = (true,true) ∧
    binding 25 true true true true true true = (false,false) := by decide
def dues (deducted due paid : Nat) (petition : Bool) :=
  !petition && decide (max deducted due + 14 < paid)
--@ 35842 | 会费逾期以实际扣款与合同到期较晚者后14日为界，确定收款人之法定诉请阻断处罚 | 仅工会等会费处罚触发，最多100美元，非其他扣款的七工作日规则
theorem laterTrigger (d t p : Nat) :
    (dues d t p false ↔ d+14 < p ∧ t+14 < p) ∧ ¬ dues d t p true := by simp [dues];omega
end MA.Entities26
#print axioms MA.Entities26.approvalPaths
#print axioms MA.Entities26.singleton
#print axioms MA.Entities26.intervalCM
#print axioms MA.Entities26.possibleDB
#print axioms MA.Entities26.contrastingClocks
#print axioms MA.Entities26.returnCustody
#print axioms MA.Entities26.derivative
#print axioms MA.Entities26.noticeMismatch
#print axioms MA.Entities26.staffCap
#print axioms MA.Entities26.boardView
#print axioms MA.Entities26.extension
#print axioms MA.Entities26.accommodation
#print axioms MA.Entities26.employerAccount
#print axioms MA.Entities26.laterTrigger
