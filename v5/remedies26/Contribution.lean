import Std
namespace MA.ContributionRemedies
def cap (paid own other reasonable : Nat) :=
 min (min paid reasonable - own) other
--@ 42681 | 剔除不合理和解部分后按超付额与对方份额取小，最高可请求数额为正的精确条件 | 仅两方同一损害共同责任，份额已定、无抵偿及独立补偿权；不把上界当实际裁判
theorem positive (p x y r : Nat) : 0<cap p x y r ↔ x<p ∧ x<r ∧ 0<y := by
 unfold cap; omega
--@ 42681 | 和解实付持续增加并不保证追偿空间继续增加，严格增加一单位的条件可定位到两个封顶点 | 整数非负，先截掉不合理支付，各自份额及合理金额不变，不考虑豁免
theorem marginal (p x y r : Nat) :
 cap (p+1) x y r > cap p x y r ↔ x≤p ∧ p<r ∧ p<x+y := by unfold cap; omega
--@ 42681 42682 | 三人均分时一人独付120可超份额80；另两人因衡平合一份后最多60 | 假设法院采等份且认定合组，不用过错比例；对方输入是其合计承担上限
theorem grouping : cap 120 40 80 120=80 ∧ cap 120 60 60 120=60 := by decide
def subrogated (complete : Bool) (p x : Nat) := if complete then p-x else 0
--@ 42681 | 清偿自身保险义务与清偿全部共同责任不同，部分赔付超份额且已履全保险义务仍有代位空间 | 已部分解除被保人债务，限本条(d)，不涉及其他代位关系
theorem insurer : subrogated true 70 50=20 ∧ subrogated false 70 50=0 ∧ 70<100 := by decide
abbrev allowed (indemnity releasedOther : Bool) (p x y r : Nat) :=
 if indemnity || releasedOther then 0 else cap p x y r
--@ 42681 42684 | 纵有超付，目标侵权人已获善意免责仍不负分摊；独立全额补偿的对应部分另行处理 | indemnity表示本次全部处于(e)排除关系，release来自受害人，未认定免责方自己的追偿权
theorem overrideCap : allowed false false 100 40 60 100=60 ∧
 allowed false true 100 40 60 100=0 ∧ allowed true false 100 40 60 100=0 := by decide
def residual (claim stated consideration : Nat) (extendsOthers : Bool) :=
 if extendsOthers then 0 else claim - max stated consideration
--@ 42684 | 单用实付对价扣减会高估其余请求权，当且仅当对价低于约定扣额且对价低于原请求 | 免责未明及其他人，善意，余额最低为零
theorem larger (c s p : Nat) : residual c s p false < c-p ↔ p<s ∧ p<c := by
 simp [residual]; omega
--@ 42684 | 对外余额可为正而被释放方对内分摊已为零，二者不是同一金额 | 善意免责仅指一人，约定扣减70、对价40、原请求120
theorem twoSides : residual 120 70 40 false=50 ∧ allowed false true 120 60 60 120=0 := by decide
abbrev noJudgment (payment suit limitEnd payAnniversary agree agreeAnniversary : Nat) (pending : Bool) :=
 payment≤suit ∧ ((payment≤limitEnd ∧ suit≤payAnniversary) ∨
 (pending ∧ agree≤payment ∧ payment≤agreeAnniversary ∧ suit≤agreeAnniversary))
--@ 42683 | 未判决时，原请求时效内清偿与待决期间约定清偿是备选路径。超过原时效后付款仍可走约定路径 | 共同债务已全付，法定周年端点外给，序号用月，含截止点，按付款不晚于起诉处理
theorem alternative :
 noJudgment 14 23 12 26 11 23 true ∧ ¬noJudgment 14 23 12 26 11 23 false ∧
 ¬noJudgment 14 24 12 26 11 23 true := by decide
--@ 42683 | 若付款日在原诉时效后，把协议周年错换为付款周年会扩大起诉窗口 | 限无判决，待决时订约且在约定周年内全付，两个周年先后已确定
theorem wrongAnchor (p s l pe a ae : Nat) (h : l<p ∧ a≤p ∧ p≤ae) :
 (p≤s ∧ s≤pe ∧ ¬noJudgment p s l pe a ae true) ↔ ae<s ∧ s≤pe := by
 simp [noJudgment]; omega
abbrev toll (answered action offered : Nat) (withCosts : Bool) :=
 action<offered ∧ offered+4≤answered ∧ withCosts
--@ 42690 42691 | 起诉后有整日可提存式给付的必要窗口为答辩截止与起诉相差至少五个序日 | 限诉后整日且排除同日起诉，足额含费用，接受后双方另交撤诉约定，不把接受作为及时性条件
theorem window (answer suit : Nat) :
 (∃ offer, toll answer suit offer true) ↔ suit+5≤answer := by
 constructor
 · rintro ⟨o,h⟩; unfold toll at h; omega
 · intro h; exact ⟨suit+1,by simp [toll]; omega⟩
abbrev wasteCosts (casual involuntary disclaimer proof deposited afterSuit expenses : Bool) (damages tender : Nat) :=
 casual ∧ involuntary ∧ disclaimer ∧ proof ∧ deposited ∧ (afterSuit → expenses) ∧ damages≤tender
--@ 43165 | 偶然且非自愿侵入案件在诉后提出足额给付还须涵盖已生费用，损失等于给付额仍可满足数额条件 | 答辩时已向法院交存且相关主张经查属实，其余手续已满足
theorem expenses (d : Nat) :
 wasteCosts true true true true true true true d d ∧
 ¬wasteCosts true true true true true true false d d ∧
 ¬wasteCosts true true true true true true true (d+1) d := by simp [wasteCosts]
--@ 43165 42690 | 把合同的答辩前四日条件直接移入侵入损害规则，会排除其明列条件允许的部分样例 | 仅比较条文局部前提，未判其他程序法是否补充适用；序日10答辩，诉后第9日给付
theorem contrast : wasteCosts true true true true true true true 20 20 ∧ ¬toll 10 0 9 true := by decide
end MA.ContributionRemedies
#print axioms MA.ContributionRemedies.positive
#print axioms MA.ContributionRemedies.marginal
#print axioms MA.ContributionRemedies.grouping
#print axioms MA.ContributionRemedies.insurer
#print axioms MA.ContributionRemedies.overrideCap
#print axioms MA.ContributionRemedies.larger
#print axioms MA.ContributionRemedies.twoSides
#print axioms MA.ContributionRemedies.alternative
#print axioms MA.ContributionRemedies.wrongAnchor
#print axioms MA.ContributionRemedies.window
#print axioms MA.ContributionRemedies.expenses
#print axioms MA.ContributionRemedies.contrast
