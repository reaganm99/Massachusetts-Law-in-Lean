import Std
namespace MA.MunicipalLien
abbrev canOrder (qualified notice hearing : Bool) := qualified && notice && hearing
abbrev canAppeal (served filed : Nat) := served < filed ∧ filed ≤ served+3
--@ 34042 34054 | 听证以前单有书面通知不能走命令路径，送达晚于命令时从命令起算会错误排除送达后第三日的起诉 | 危险建筑且其余条件具备，受害人已获合法送达，第1日至第3日按已处理休息日的相对序号表示
theorem lateService (order service : Nat) (h : order<service) :
 ¬canOrder true true false ∧ canOrder true true true ∧
 canAppeal service (service+3) ∧ ¬canAppeal order (service+3) := by
 simp [canOrder,canAppeal]; omega
inductive Verdict where | affirm | annul | alter
abbrev costs : Verdict → Option Bool
 | .affirm => some true
 | .annul => some false
 | .alter => none
--@ 34054 | 撤销与更改不能合并作业主必获诉讼费，更改分支保留裁量 | true为原告承担，false为向镇收回，只含三种陪审团结果
theorem discretion (v : Verdict) : costs v = none ↔ v = .alter := by cases v <;> simp [costs]
abbrev due (work bill : Nat) := max work bill
abbrev perfect (work bill file : Nat) := due work bill < file ∧ file ≤ due work bill + 90
--@ 34057 | 若出账严格晚于完工，以完工为唯一起算点会漏掉的备案日区间可精确描述 | 业主未履命令，拆除和送交账单均成立，主张书、签名及登记机关合格，按到期次日起算，无顺延
theorem missed (w b f : Nat) (h : w<b) :
 (perfect w b f ∧ ¬perfect w w f) ↔ (max b (w+90)<f ∧ f≤b+90) := by
 unfold perfect due; omega
--@ 34057 | 第10日施工完毕、第15日交账，第105日仍在窗内，第106日已逾期 | 仅计日和两个前提，不判断后续税收转入与留置权存续
theorem lateBill : perfect 10 15 105 ∧ ¬perfect 10 15 106 ∧ ¬perfect 10 10 105 := by decide
abbrev threshold (cents : Nat) (danger : Bool) := cents ≥ 100000 ∨ danger
abbrev notices (inspector fire health pay : Nat) := max inspector (max fire health)+10 ≤ pay
abbrev freeze (notice start pay : Nat) (pending : Bool) :=
 notice<pay ∧ notice≤start ∧ start≤notice+30 ∧ start≤pay ∧ pending
--@ 34058 | 小额损失若触发第143章第6条也需书面通知，三类收件方少一日就可能改变给付时点 | 以分计，假设三方均已依法发出，以最后发出为锚，未考虑另有冻结
theorem small (n : Nat) : threshold 99999 true ∧ ¬threshold 99999 false ∧
 threshold 100000 false ∧ ¬notices n (n+1) n (n+10) ∧ notices n (n+1) n (n+11) := by
 simp [threshold,notices] <;> omega
--@ 34057 34058 | 已等够10日且拟完善留置权程序仍在进行时，单凭十日通知不能放行。程序在收信后第30日和第31日启动结果有别 | 同日三方通知，市镇经认证邮件寄送的意向通知第1日送达，程序待决含起始日，第32日拟给付，不把待决等同已完成登记
theorem clocks : notices 0 0 0 32 ∧ freeze 1 31 32 true ∧ ¬freeze 1 32 32 true ∧
 ¬freeze 1 31 32 false ∧ ¬perfect 10 15 106 := by decide
--@ 34058 | 只要尚待决，法定30日限制的是启动而非整个停止给付期间 | 符合条款的通知和程序，按收信后第30日启动
theorem pending (n pay : Nat) (h : n+30≤pay) : freeze n (n+30) pay true := by
 simp [freeze]; omega
--@ 34047 34048 | 非法赌博场所的维持者所涉罚金和自由刑为并列条件，罚金上界不能替代三个月下界 | 限条文所指共同妨害，未考察其他量刑法，整美元和月
theorem both (d m : Nat) (h : 50≤d ∧ d≤100) (l : m<3) :
 ¬(50≤d ∧ d≤100 ∧ 3≤m ∧ m≤12) ∧ 50≤d := by omega
end MA.MunicipalLien
#print axioms MA.MunicipalLien.lateService
#print axioms MA.MunicipalLien.discretion
#print axioms MA.MunicipalLien.missed
#print axioms MA.MunicipalLien.lateBill
#print axioms MA.MunicipalLien.small
#print axioms MA.MunicipalLien.clocks
#print axioms MA.MunicipalLien.pending
#print axioms MA.MunicipalLien.both
