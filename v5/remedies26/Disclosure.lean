import Std
namespace MA.TransferReading
structure Statement where
  daysBeforeFirstObligation : Nat
  bold : Bool
  points : Nat
  nineItems : Bool
def validStatement (s : Statement) := decide (10≤s.daysBeforeFirstObligation) &&
 s.bold && decide (14≤s.points) && s.nineItems
def grounded (sectionId : Nat) (s : Statement) : Option Bool :=
 if sectionId=2 then some (!validStatement s) else none
def penaltyCandidate (sectionId : Nat) (s : Statement)
 (file firstAnniversary : Nat) (provedDefense : Bool) : Option Bool :=
 (grounded sectionId s).map (fun breach =>
   breach && decide (file ≤ firstAnniversary) && !provedDefense)
def nine : Statement := ⟨9,true,14,true⟩
def ten : Statement := {nine with daysBeforeFirstObligation := 10}
--@ 42686 | 提前十日、十四点粗体且信息完整满足所选披露项，少一天或少一点或缺粗体、项目均单独失败 | 首次承担转让义务为锚，九类信息的实质和指定措辞合规外给，其他转让条件未判
theorem boundary : validStatement ten ∧ ¬validStatement nine ∧
 ¬validStatement {ten with points:=13} ∧ ¬validStatement {ten with bold:=false} ∧
 ¬validStatement {ten with nineItems:=false} := by decide
--@ 42686 42687 42688 | 第4(b)明引第3条，按本章显式列项检索找不到独立披露标准，不能因此把未解析判作“不违反” | 检索表只含第2(a)(2)对受让人要求的披露，第3条规定不可放弃及转让失败保护。未排除间接纳入或法院解释
theorem unresolved (s : Statement) (d endDay : Nat) (excuse : Bool) :
 penaltyCandidate 3 s d endDay excuse = none ∧
 penaltyCandidate 3 s d endDay excuse ≠ some false := by
 simp [penaltyCandidate,grounded]
--@ 42686 42687 42688 | 若将第4(b)目标解释为第2(a)(2)，罚金候选要求披露不合格、起诉不晚于首期到期一周年且无第4(c)抗辩 | 仅假设读法，限已经转让且适用本章、事实足够的情形，期限按违例类型分读，未处理中止与其他法律
theorem readTwo (s : Statement) (d endDay : Nat) (excuse : Bool) :
 penaltyCandidate 2 s d endDay excuse = some true ↔
 (¬validStatement s ∧ d≤endDay ∧ ¬excuse) := by
 simp [penaltyCandidate,grounded,and_assoc]
--@ 42686 42687 42688 | 同一九日披露、期限内且无抗辩的个案，保持原引用得未决，改读第2条得候选；第十日合规披露则候选消失 | 显式三值模型，未自动修订条号，不推断转让有效性或赔偿
theorem diverge (endDay : Nat) :
 penaltyCandidate 3 nine endDay endDay false = none ∧
 penaltyCandidate 2 nine endDay endDay false = some true ∧
 penaltyCandidate 2 ten endDay endDay false = some false := by
 simp [penaltyCandidate,grounded,validStatement,nine,ten]
def defense (unintentional bonaFide procedures proof : Bool) :=
 unintentional && bonaFide && procedures && proof
--@ 42688 | 错误非故意仍不足，须同时有善意错误、合理防错程序和满足证明标准。抗辩成立不自动删除超额返还 | §4(a)(c)，假定贴现或融资收费违反另已成立，proof为优势证据，金额按收款合计减净预付
theorem mistake (paid net : Nat) (h : paid>net) :
 ¬defense true true false true ∧ defense true true true true ∧ 0<paid-net := by
 simp [defense]; omega
--@ 42688 | 将首期到期日和末期到期日混同会改变时效分类，分离区间是首期一周年之后至末期一周年含当日 | 按两种违例各自适用第4(d)对应项的解释，周年序号外给，不将原文and解释为必须双重违反
theorem clocks (first last : Nat) :
 (∃ d, ¬d≤first ∧ d≤last) ↔ first<last := by
 constructor
 · rintro ⟨d,h,k⟩; omega
 · intro h; exact ⟨last,by omega⟩
abbrev advisor (engaged connected compensated conditional : Bool) :=
 engaged && !connected && !compensated && !conditional
def adviceGate (independent waived : Bool) := independent || waived
--@ 42685 42686 42687 | 顾问报酬取决于转让结果则不属独立意见，放弃接受意见与放弃遵守整条程序是不同命题 | 仅第2(a)(4)明列选择，假定放弃特定权利合法；不据第3条径行否定该选项，其他要件仍须满足
theorem waiverScope :
 let bad := advisor true false false true
 ¬adviceGate bad false ∧ adviceGate bad true ∧
 ¬(adviceGate bad true && validStatement nine) := by decide
--@ 42686 | 若提前20日递交通知、同日送达，15日答复届满距听证至少5日；送达延误6日足以打破该保证 | 区分filing和service，法定日差已确定，未判延迟送达本身是否合法
theorem serviceGap (file hearing : Nat) (h : file+20≤hearing) :
 file+15+5≤hearing ∧ (file+6+15>hearing ↔ hearing=file+20) := by omega
--@ 42686 | 承认判决授权的可执行金额上限按已付减去两处已收，任何一处达到已付额都消除正余额 | 非负整数，截减到零，同款不得双计，仅本条限制
theorem balance (advance obligor payee : Nat) :
 (advance-(obligor+payee)>0 ↔ obligor+payee<advance) ∧
 (advance≤obligor ∨ advance≤payee → advance-(obligor+payee)=0) := by omega
--@ 42686 42689 | 即使取得事先终局令，依其他适用法律无效的转让仍不能单靠本章生效 | 把两项必要条件合并，未将其视为充分条件
theorem externalBar (effective finalOrder validElsewhere : Prop)
 (h : effective → finalOrder) (j : effective → validElsewhere)
 (x : ¬validElsewhere) : ¬effective ∧ (effective → finalOrder) := ⟨fun e => x (j e),h⟩
end MA.TransferReading
#print axioms MA.TransferReading.boundary
#print axioms MA.TransferReading.unresolved
#print axioms MA.TransferReading.readTwo
#print axioms MA.TransferReading.diverge
#print axioms MA.TransferReading.mistake
#print axioms MA.TransferReading.clocks
#print axioms MA.TransferReading.waiverScope
#print axioms MA.TransferReading.serviceGap
#print axioms MA.TransferReading.balance
#print axioms MA.TransferReading.externalBar
