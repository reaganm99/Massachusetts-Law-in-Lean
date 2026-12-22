import Std
namespace MA.Households28
def sever (invalid remainder : Nat) (survives : Prop) :=
 invalid ≠ 5 ∧ remainder ≠ 5 ∧ survives
--@ 39754 | 保守地把第5节排除放在失效项和保留项两端，独立可施行仍不保证适用 | 不推定第五节当然无效，适用对象与条文本身分开
theorem skipFive (i j : Nat) : ¬sever i j True ↔ i = 5 ∨ j = 5 := by
 unfold sever
 grind

def approval (lawful consistent s17 s18 endorsed : Prop) :=
 endorsed → lawful ∧ consistent ∧ s17 ∧ s18
--@ 39816 | 两个后续条款满足一个仍不能背书，即使目的合法且章程无违法 | 以州务卿确信为输入，不推出必须批准
theorem incomplete (a b : Prop) (h : ¬(a ∧ b)) : approval True True a b False ∧ ¬approval True True a b True := by
 unfold approval
 grind

def instrument (substance lawyer furnished : Bool) (executionVersion : Nat) :=
 (if substance then some executionVersion else none, lawyer && substance && !furnished)
--@ 40135 | 律师使用定义词却未给副本，引用仍固定在签立时版本，交付义务可独立违反 | 假定无修改、未约定其他引入方式
theorem omission (v later : Nat) (h : v ≠ later) :
 instrument true true false v = (some v,true) ∧
 (instrument true true true v).1 ≠ some later := by simp [instrument,h]

def continuation (existing spouse minor occupies intends remarried : Bool) :=
 (existing && (spouse || minor) && (occupies || intends), remarried)
--@ 40357 | 已有住宅权益的未成年子女只拟作主要居所，也受继续保护，配偶再婚不改变结果 | 限3或4节下死亡或离婚，未处理债务清偿
theorem intendedHome (r : Bool) : (continuation true false true false true r).1 = true ∧
 (continuation true true false false false r).1 = false := by simp [continuation]

def barred (operator admin employee patient resident applied blood marriage adoption : Prop) :=
 (operator ∨ admin ∨ employee) ∧ (patient ∨ resident ∨ applied) ∧ ¬(blood ∨ marriage ∨ adoption)
--@ 40868 | 同一机构员工面对仅申请入院的成年人，收养关系可解除本条障碍 | 代理签署时，排除血亲婚亲，无其他资格结论
theorem pending (kin : Prop) : barred False False True False False True False False kin ↔ ¬kin := by simp [barred]

def feeElection (yearEnd elected : Nat) (override : Prop) :=
 ¬override ∧ yearEnd ≤ elected ∧ elected ≤ yearEnd + 6
--@ 40952 | 连续两个日历年的报酬选择窗口不交叠，后一年选择不能挽救前一年漏选 | 年末起按月，未包含其他约定或法院命令，报销另计
theorem noCarry (y e : Nat) (h : feeElection (y+12) e False) : ¬feeElection y e False := by
 unfold feeElection at *
 omega

def titleShield (jur required approved notice auction goodFaith : Prop) :=
 jur ∧ (required → approved) ∧ notice ∧ auction ∧ goodFaith
--@ 41102 | 有管辖权且依通知拍卖并善意购入持有，未给核准保证时安全港取决于是否要求保证 | 只防交契超年或程序瑕疵撤销，不推出反面
theorem noBond (r : Prop) : titleShield True r False True True True ↔ ¬r := by simp [titleShield]

def separatePay (husband child expressContrary : Prop) := ¬husband ∧ ¬child ∧ ¬expressContrary
--@ 41351 | 已婚女性劳动的单独账户推定，外人有明确反约与为子女工作均不触发 | 仅推定，未裁定收入实际归属
theorem familyWork : separatePay False False False ∧ ¬separatePay False True False ∧
 ¬separatePay False False True := by simp [separatePay]

def excludesParent (agreement overrideJ : Prop) (transfer birth : Nat) :=
 ¬overrideJ ∧ ¬(agreement ∧ (transfer ≤ 36 ∨ birth ≤ 45))
--@ 41418 | 死亡在移植前且协议另约，两时间窗必须都逾期才落入否定 | 死后月份，假定无28J另规，未反推亲权成立
theorem twoLate (t b : Nat) : excludesParent True False t b ↔ 37 ≤ t ∧ 46 ≤ b := by
 simp [excludesParent]; omega
--@ 41418 | 两种单独满足时序的例子均能排除否定，缺协议则同时及时也不行 | 月份为条文对照用输入
theorem asymmetric : ¬excludesParent True False 37 45 ∧ ¬excludesParent True False 36 46 ∧
 excludesParent False False 36 45 := by simp [excludesParent]
def performance (medical established blockedRights blockedDuties : Prop) :=
 ¬medical ∧ established ∧ (blockedRights ∨ blockedDuties)
--@ 41420 | 确认亲权且妨碍即时履责，强制履行救济仍受医疗事项禁令约束 | 仅28J第d、e款，不把救济可用推成必判
theorem veto (m r : Prop) : performance m True r True ↔ ¬m := by simp [performance]
end MA.Households28
#print axioms MA.Households28.skipFive
#print axioms MA.Households28.incomplete
#print axioms MA.Households28.omission
#print axioms MA.Households28.intendedHome
#print axioms MA.Households28.pending
#print axioms MA.Households28.noCarry
#print axioms MA.Households28.noBond
#print axioms MA.Households28.familyWork
#print axioms MA.Households28.twoLate
#print axioms MA.Households28.asymmetric
#print axioms MA.Households28.veto
