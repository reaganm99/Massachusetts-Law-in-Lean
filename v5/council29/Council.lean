import Std
namespace MA.Council29
/- Distinct seats, not attendance. A substitute uses the absent delegate's seat.
   We compare two readings of "shall consist of". No actual roster is assumed. -/
structure Roster where
  boards : Nat
  elected : Nat
  appointed : Nat
  total : Nat
  deriving Repr

def partitioned (r : Roster) := r.total = r.elected + r.appointed
def stateSeats (r : Roster) (exhaustive : Prop) :=
  r.elected = r.boards ∧ (exhaustive → r.total = r.elected)
def codeSeats (r : Roster) :=
  r.total = 45 ∧ r.elected = r.boards ∧ r.appointed = 5
def both (r : Roster) (closedList : Prop) :=
  partitioned r ∧ stateSeats r closedList ∧ codeSeats r

--@ 5642 | 州级理事会45席分属选举与任命两类、另任五席时反推40个选举单位 | 一地一席且各选举席互异，不计候补为附加席位
theorem impliedBoardCount (r : Roster) (p : partitioned r) (h : codeSeats r) :
    r.boards = 40 := by unfold partitioned codeSeats at *; omega

--@ 19505 5642 | 州级组成按穷尽读法与另委任五个不同席位不可同时满足，无须先假设地区数或总额 | 不断言穷尽读法正确；同一人兼任时另检
theorem extraSeats (r : Roster) (p : partitioned r) (n : r.appointed = 5) :
    ¬stateSeats r True := by unfold stateSeats partitioned at *; grind

--@ 5627 5642 19505 | 州级人数同时合规的充要条件，开放读法唯一计数为40选出加5任命，恰好符合规章概述 | 同时适用且满编，模型仅检查席位，不判任命权或委任合法
theorem exactFeasibility (r : Roster) (e : Prop) :
    both r e ↔ ¬e ∧ r.boards = 40 ∧ r.elected = 40 ∧ r.appointed = 5 ∧ r.total = 45 := by
  unfold both partitioned stateSeats codeSeats; grind

--@ 19505 5642 5627 | 仅要求每地派一人时存在一致计数，若排除其他成员则同一计数失败 | 不能由第16节未提委任直接推出禁止
theorem contrasting :
    both ⟨40,40,5,45⟩ False ∧ ¬ both ⟨40,40,5,45⟩ True := by
  simp [exactFeasibility]

/- Count distinct individuals allowing overlapping appointments. -/
def unionCount (boards overlap total : Nat) :=
  overlap ≤ 5 ∧ overlap ≤ boards ∧ total + overlap = boards + 5
--@ 5627 5642 | 恰40名选举代表时，五名任命人与选举代表如有重合，唯一人数不能达到45 | 不允许另加未列类别，人数按自然人去重，候补不增席
theorem overlapFails (k : Nat) : unionCount 40 k 45 ↔ k = 0 := by unfold unionCount; omega
--@ 19505 5642 | 容许重合且选举代表穷尽成员时，要有45人只能来自45地且五名任命全重合 | 单独放松规章15.01的40地以检验敏感性，未推定可兼任
theorem dualRoles (b k : Nat) :
    unionCount b k 45 ∧ b = 45 ↔ b = 45 ∧ k = 5 := by unfold unionCount; omega
--@ 5642 | 允许候补只在当选者缺席时代投，不能增大当席代表人数 | 各席至多一名候补，限有效投票席
theorem substitutes (b absent alternates : Nat) (ha : absent ≤ b) (hx : alternates ≤ absent) :
    b - absent + alternates ≤ b ∧ (b - absent + alternates = b ↔ alternates = absent) := by omega

/- The statute demands at least one skilled member. A local quota is
   insufficient if local boards may select another member. -/
def onePossible (members skilled : Nat) (chooseSkilled : Bool) :=
  skilled ≤ members ∧ if chooseSkilled then 0 < skilled else skilled < members
--@ 19502 19505 | 每个23人地区委员会有两名财务技能者，仍可全部选出非该类代表，使州级技能要求落空 | 此例不含其他财务技能人员，选择合格性仅核技能维度
theorem localDoesNotForce :
    onePossible 23 2 false ∧ onePossible 23 2 true ∧
    (∃ picks : List Bool, picks.length = 40 ∧ true ∉ picks ∧ ∀ b ∈ picks, onePossible 23 2 b) := by
  refine ⟨by simp [onePossible], by simp [onePossible], List.replicate 40 false, ?_⟩
  simp [onePossible]

--@ 19505 5642 | 仅委任者有财务技能时，技能要求限于选出者还是全体会改变结论的精确区间 | 假设开放读法，技能计数按来源互斥，未确定such member回指
theorem financialMember (electedQualified appointedQualified : Nat) :
    (1 ≤ electedQualified + appointedQualified ∧ ¬1 ≤ electedQualified) ↔
      electedQualified = 0 ∧ 1 ≤ appointedQualified := by omega

/- The generally conferred boundary-setting power supplies no number here.
   A bijection between areas and boards is an explicit model assumption. -/
def aligned (authorized serviceAreas boards : Nat) :=
  serviceAreas = authorized ∧ boards = serviceAreas
--@ 21311 19516 19502 5627 | 若经划定的服务地区与委员会一一对应，存在40个委员会的模型恰需划定40区 | 将边界一致简化为数量一致，不能仅凭所引授权条款推出实际划区数量
theorem boundaries (a : Nat) : (∃ s, aligned a s 40) ↔ a = 40 := by
  constructor
  · rintro ⟨s, e, h⟩; omega
  · intro h; exact ⟨40, h.symm, rfl⟩

/- Disapproval replacement is analytically distinct from an independent
   supplementary appointment. Both are hypotheses to test, not entitlements. -/
def approvedList (days names chosen supplemental : Nat) :=
  days ≤ 30 ∧ 21 ≤ names ∧ names ≤ 50 ∧ chosen = 21 ∧
  chosen ≤ names ∧ chosen + supplemental = 23
--@ 19502 19503 | 适时且全部获认可名单若允许另补，存在满编路径当且仅当按期、名单21到50人且另补两席 | 仅测试人数，未证明另补任命有法律依据，名单实质资格外给
theorem timely (d n rest : Nat) :
    (∃ selected, approvedList d n selected rest) ↔
    d ≤ 30 ∧ 21 ≤ n ∧ n ≤ 50 ∧ rest = 2 := by
  constructor
  · rintro ⟨s, h⟩; unfold approvedList at h; omega
  · intro h; exact ⟨21, by unfold approvedList; omega⟩
--@ 19502 19503 | 如否决后只在原21名拟任者中逐一替换，不能填平23席总额 | 不排除另按第13条重组名单；不把等量替换当成法律唯一读法
theorem replaceOnly (rejected : Nat) (h : rejected ≤ 21) :
    21 - rejected + rejected ≠ 23 := by omega
--@ 19502 19503 | 如第13条约束下可从名单外补足，已保留名额决定名单外最低必要人数 | 条件为存在否决且外补允许，非认定补足获授权
theorem beyondReplacement (rejected fresh : Nat) (h : rejected ≤ 21) :
    21 - rejected + fresh = 23 ↔ fresh = rejected + 2 := by omega
def noList (appointDay members : Nat) :=
  30 < appointDay ∧ appointDay ≤ 60 ∧ members = 23
--@ 19502 19503 | 若逾期无名单则直接依第13条任满，与按期名单仅选21人的分歧在第31日可见 | 委员会任命日计零，第二个30日自首个期限届满算，未据此认定逾期提交效力
theorem fallback (n : Nat) (h : 21 ≤ n) (k : n ≤ 50) :
    noList 31 23 ∧ ¬noList 30 23 ∧ ¬noList 61 23 ∧
    ¬(∃ chosen, approvedList 30 n chosen 0) ∧ (∃ chosen, approvedList 30 n chosen 2) := by
  simp [timely,noList,h,k]
end MA.Council29
#print axioms MA.Council29.impliedBoardCount
#print axioms MA.Council29.extraSeats
#print axioms MA.Council29.exactFeasibility
#print axioms MA.Council29.contrasting
#print axioms MA.Council29.overlapFails
#print axioms MA.Council29.dualRoles
#print axioms MA.Council29.substitutes
#print axioms MA.Council29.localDoesNotForce
#print axioms MA.Council29.financialMember
#print axioms MA.Council29.boundaries
#print axioms MA.Council29.timely
#print axioms MA.Council29.replaceOnly
#print axioms MA.Council29.beyondReplacement
#print axioms MA.Council29.fallback
