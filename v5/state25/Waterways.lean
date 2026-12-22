import Std
namespace MA.HarborExcise
abbrev principal (registered : Bool) (reg year : Nat) := if registered then reg else year
abbrev filing (summer : Option Nat) (registered : Bool) (reg year : Nat) :=
 summer.getD (principal registered reg year)
def collection (base : Nat) (multipleOwners : Bool) (soleMaintainer portion : Option Nat) :=
 match portion with
 | some m => m
 | none => if multipleOwners then soleMaintainer.getD base else base
--@ 23208 23209 | 无泊位时已登记船舶走登记地、未登记走主要所在地，有夏季常泊地则优先常泊地 | 仅申报地点，地域输入均有事实基础，非登记船的文书登记不替代法定登记
theorem location (s r y : Nat) :
 filing (some s) true r y=s ∧ filing none true r y=r ∧ filing none false r y=y := by
 simp [filing,principal]
--@ 23208 23209 | 申报地与评征地可以分离，港内多市镇分段维护时，所在段维护市镇可异于常泊地 | 假设地理归属与维护归属不同，portion仅在多个市镇维护时提供，按后但书优先，未主张现实港区存在
theorem different (s r y m : Nat) (h : s≠m) :
 let dest := filing (some s) true r y
 dest ≠ collection dest true none (some m) := by exact h
abbrev carve (fishing : Bool) (value : Nat) :=
 if fishing then value≤10000 else value≤1000
--@ 23210 | 商业捕鱼组总价值与其他船舶用同额比较，恰在1000美元以上至10000美元含上界出现不同豁免结果 | 前者自有、自用且专营，含器具渔网，后者不落任何其他豁免，未从缺失的估值表推算价值
theorem thresholds (v : Nat) : (carve true v ∧ ¬carve false v) ↔ 1000<v ∧ v≤10000 := by
 simp [carve]; omega
abbrev lateWindow (aug oct submit : Nat) (excused : Bool) :=
 aug < submit ∧ submit≤oct ∧ excused
abbrev reduce (usual before after : Nat) := after<before ∧ 3*usual≤2*after
--@ 23209 | 即使具有合理理由并在十月底前补报，实际减额存在的充要条件仍是减前税额至少比向上取整的1.5倍常规税额多一个货币单位 | 仅第2(e)款严格减少路径，整分，不预设减前评定的算法，不合并其他减免
theorem room (e b : Nat) :
 (∃ a, reduce e b a) ↔ (3*e+1)/2 < b := by
 constructor
 · rintro ⟨a,h⟩; unfold reduce at h; omega
 · intro h; exact ⟨(3*e+1)/2,by unfold reduce; omega⟩
--@ 23209 | 若把减前税额等同常规税额，即使十月末合格补报也没有严格减额见证 | 只反驳该基数假设，不断言权限矛盾；保留第2(g)等其他途径
theorem noRoom (e aug oct : Nat) (h : aug<oct) :
 lateWindow aug oct oct true ∧ ¬∃ a, reduce e e a := by
 rw [room]; simp [lateWindow,h]; omega
--@ 23209 | 就算另加恰为50%的迟报负担，若以合计金额为唯一减前基数，仍没有严格减额空间 | 外给的减前额情形，未将表格中的可能罚则改写为法定必加，不排除其他评估或减免程序
theorem atFloor (e b : Nat) (h : 2*b=3*e) : ¬∃ a, reduce e b a := by rw [room]; omega
--@ 23209 | 假设常规100、另有减前评定200，可以减到150但不能149；8月1日及时申报不进入迟报支路 | 按8月1日起算第0日、10月31日为第91日，仅区分假设基数，不推导加倍评定权
theorem alternate : lateWindow 0 91 91 true ∧ ¬lateWindow 0 91 0 true ∧
 ¬lateWindow 0 91 92 true ∧ reduce 100 200 150 ∧ ¬reduce 100 200 149 := by decide
def penalty5 (tax : Nat) := max 10000 tax
--@ 23211 | 以美分计，逾期税额不超过100美元时罚额恰为20美元，更高则比例项胜出 | 按整笔未付且无宽免，罚额放大五倍避免舍入，利息另计
theorem crossover (e : Nat) : penalty5 e=10000 ↔ e≤10000 := by unfold penalty5; omega
--@ 23209 23211 | 即使把未付罚金错误并入减前额，按20美元或20%取大者计算，40美元及以上也无法严格减到常规税额的150%或以上 | 故意检验错误合并算法；未付和未报是两个不同事件，法条没有据此并账的结论
theorem separate (e b : Nat) (h : 4000≤e) (x : 5*b=5*e+penalty5 e) :
 ¬∃ a, reduce e b a := by rw [room]; unfold penalty5 at x; omega
abbrev unpaid (issued paidBy : Nat) := issued+60<paidBy
--@ 23211 | 若按收信日起算会漏掉的逾期区间为发出后60日以外而收到后60日以内 | 已有效发出，收信未早于发出，60日届满当天付款及时，无顺延；未收到不当然使税无效
theorem shifted (i r p : Nat) : (unpaid i p ∧ ¬unpaid r p) ↔ i+60<p ∧ p≤r+60 := by
 simp [unpaid]
--@ 23209 | 转让当月不计入剩余月，十二个财政月内相邻月份的减免差为全年税额的十二分之一 | 按申请且符合转让规定，以12倍减免额计算；不涉及迁居、舍入和其他减免
theorem monthly (month tax : Nat) (h : 1≤month ∧ month<12) :
 (12-month)*tax=(12-(month+1))*tax+tax := by
 rw [show 12-month=12-(month+1)+1 by omega,Nat.add_mul,Nat.one_mul]
abbrev localAssessment (resident hq : Bool) (usual : Option Nat) := resident || hq || usual.isSome
--@ 23199 23204 | 州外主体车辆常驻州内时仍可本地评征，常驻地覆盖登记地址，缺少这三种联系则回到专员 | 排除首节例外，usual仅取州内确定市镇，编码不同市镇
theorem situs : localAssessment false false (some 2) ∧ (some 2).getD 1 = 2 ∧ ¬localAssessment false false none := by decide
abbrev warrant (due demand checkDay : Nat) (unpaidNow useDeputy : Bool) :=
 due+1<demand ∧ demand+14≤checkDay ∧ unpaidNow ∧ useDeputy
--@ 23200 | 仅等满十四日不能修复过早催告；依首次可催告日计算发通知最早为到期后第十六日 | 按完整日差，持续未付且选用代理征收人，限发出令状通知之前提
theorem earliest (due day : Nat) :
 (∃ d, warrant due d day true true) ↔ due+16≤day := by
 constructor
 · rintro ⟨d,h⟩; unfold warrant at h; omega
 · intro h; exact ⟨due+2,by simp [warrant]; omega⟩
--@ 23207 | 若具体延期短于180日，延期已满而利息罚款保护尚在的区间可以非空 | 采纳地、符合资格且州外服役完成，按第1至180日含末日模型，不裁断实际延期长度
theorem grace (term : Nat) :
 (∃ d, term<d ∧ d≤180) ↔ term<180 := by
 constructor
 · rintro ⟨d,a,b⟩; omega
 · intro l; exact ⟨180,l,by omega⟩
end MA.HarborExcise
#print axioms MA.HarborExcise.location
#print axioms MA.HarborExcise.different
#print axioms MA.HarborExcise.thresholds
#print axioms MA.HarborExcise.room
#print axioms MA.HarborExcise.atFloor
#print axioms MA.HarborExcise.noRoom
#print axioms MA.HarborExcise.alternate
#print axioms MA.HarborExcise.crossover
#print axioms MA.HarborExcise.separate
#print axioms MA.HarborExcise.shifted
#print axioms MA.HarborExcise.monthly
#print axioms MA.HarborExcise.situs
#print axioms MA.HarborExcise.earliest
#print axioms MA.HarborExcise.grace
