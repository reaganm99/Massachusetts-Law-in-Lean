import Std
namespace MA.Hearing37
-- https://www.mass.gov/regulations/830-CMR-62c371-abatements

-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section37
-- https://www.mass.gov/administrative-procedure/ap-627-applications-for-abatement
-- Compare exception categories, holding request, possible denial and sufficiency
-- of the showing constant. The three inputs are independently classified.
structure Grounds where
  facts : Prop
  precedent : Prop
  issue : Prop

def statuteGate (prior : Prop) (g : Grounds) :=
  ¬ prior ∨ g.facts ∨ g.precedent

def regulationGate (prior : Prop) (g : Grounds) :=
  ¬prior ∨ g.facts ∨ g.precedent ∨ g.issue

--% m830-134 | 830 CMR 62C.37.1(7) 对照第62C章第37条 | 按明列类别比较，规章的一次听证例外比法条限定段多出的输入，恰为已开过会、只有未讨论的新争点且无新事实及新先例的情形 | 固定有效请求、存在不利决定可能、各自举证要求已满足，三类可独立；法条另有宽段，未宣告规章无效
theorem exceptionDelta (p : Prop) (g : Grounds) :
    (regulationGate p g ∧ ¬statuteGate p g) ↔
    p ∧ g.issue ∧ ¬g.facts ∧ ¬g.precedent := by
  unfold regulationGate statuteGate
  grind

--% m830-134 | 830 CMR 62C.37.1(7) 对照第62C章第37条 | 若每一个新争点都必带新事实或新先例，两个类别测试对全部案件相同；反向也成立 | 对任意可实现事由集合做条件证明，未假定新争点都可独立存在，专看有前次会者
theorem agreement (possible : Grounds → Prop) :
    (∀ g, possible g → (regulationGate True g ↔ statuteGate True g)) ↔
    (∀ g, possible g → g.issue → g.facts ∨ g.precedent) := by
  constructor
  · intro all g h i
    have r : regulationGate True g := Or.inr (Or.inr (Or.inr i))
    simpa [statuteGate] using (all g h).mp r
  · intro all g h
    have := all g h
    unfold regulationGate statuteGate
    grind

--% m830-134 | 830 CMR 62C.37.1(7) 及 AP 627 | 已会而仅提出新争点时，规章类别测试与法条限定段结果不同，重提旧争点则二者皆不过 | 示例假设事实及适用先例均未变，仅提出原会议未审的新法律问题。AP 627仍要求可能全部或部分驳回；不推定准许
theorem pureIssue :
    regulationGate True ⟨False,False,True⟩ ∧
    ¬statuteGate True ⟨False,False,True⟩ ∧
    ¬regulationGate True ⟨False,False,False⟩ ∧
    ¬statuteGate True ⟨False,False,False⟩ := by
  simp [regulationGate,statuteGate]

def timely (inApplication separateWritten : Prop) (request decision : Nat) :=
  inApplication ∨ (separateWritten ∧ request < decision)
--% m830-134 | 830 CMR 62C.37.1(7) | 另行书面申请若把机关采取行动之前误写为不晚于，会多算且只多算恰同一时点的请求，申请书内已请求者不受影响 | 自然数表示事件顺序，未断定同一日两行为先后关系，假设有效申请已提出
theorem beforeAction (inside written : Prop) (r d : Nat) :
    ((inside ∨ (written ∧ r ≤ d)) ∧ ¬timely inside written r d) ↔
    ¬inside ∧ written ∧ r = d := by
  unfold timely
  grind
--% m830-134 | 830 CMR 62C.37.1(7) | 若书面通知不能先于独立申请，给定听证日可找到满足十日间隔的通知日当且仅当从申请日起至少有十天 | 按相差整日，假设准许并安排听证，未另加机关内部准备时间，不推导最迟举行期限
theorem noticeSpace (request hearing : Nat) :
    (∃ n, request ≤ n ∧ n+10 ≤ hearing) ↔ request+10 ≤ hearing := by
  constructor
  · rintro ⟨n,h,k⟩
    omega
  · intro h
    exact ⟨request,by omega⟩


end MA.Hearing37
#print axioms MA.Hearing37.exceptionDelta
#print axioms MA.Hearing37.agreement
#print axioms MA.Hearing37.pureIssue
#print axioms MA.Hearing37.beforeAction
#print axioms MA.Hearing37.noticeSpace
