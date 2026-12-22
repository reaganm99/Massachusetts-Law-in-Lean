import Std
namespace MA.CorridorScope
structure Display where
  visible : Bool
  urban : Bool
  aimed : Bool
  official : Bool
  onSite : Bool
  realty : Bool
  zoned : Bool
  actualUse : Bool
  landmark : Bool
  permit : Bool

def exempt (s : Display) := s.official || s.onSite || s.realty ||
  ((s.zoned || s.actualUse || s.landmark) && s.permit)
def mayIssue (s : Display) (localOK standards agreements : Bool) :=
  !s.onSite && !s.realty && (s.official || s.zoned || s.actualUse || s.landmark) &&
  localOK && standards && agreements
def near (s : Display) (d : Nat) := s.visible && decide (d ≤ 660) && !exempt s
def far (s : Display) (d : Nat) := s.visible && decide (660 < d) && !s.urban && s.aimed
def nuisanceRoute (s : Display) (d : Nat) := near s d || far s d
--@ 30492 30493 30494 | 两条距离禁令不可能同时适用于同一可见广告的同一测距结果 | 距离取整英尺格点，§2的within含等号，锁定同一适格公路及路权边缘，定义无语境例外
theorem disjoint (s : Display) (d : Nat) : ¬(near s d ∧ far s d) := by
 simp [near,far]; intro h; omega
--@ 30492 30493 30494 30496 | 在可见且非城市、为主道读者设立的情形，若近侧例外全失，单靠移动距离无法消除这两条产生的公共妨害路径 | 各地点除距离外属性保持不变、均属本章户外广告，按§2A未明列§2例外作字面读法，仅证此路径
theorem noDistance (s : Display) (v : s.visible = true) (u : s.urban = false)
 (a : s.aimed = true) (e : exempt s = false) (d : Nat) : nuisanceRoute s d := by
 simp [nuisanceRoute,near,far,v,u,a,e]; omega
--@ 30493 30494 30496 | 近侧获例外时，向外移动一英尺反而新增本章公共妨害路径，当且仅当起点恰为660英尺且满足远侧三个要件 | 仅两项距离禁令，固定全部非距离属性。其他法规或解释可能改变判断
theorem reversal (s : Display) (d : Nat) (h : exempt s = true) :
 (¬nuisanceRoute s d ∧ nuisanceRoute s (d+1)) ↔
 (d=660 ∧ s.visible ∧ ¬s.urban ∧ s.aimed) := by
 simp [nuisanceRoute,near,far,h] <;> grind
--@ 30493 30494 | 将第2条例外直接移植给2A会漏掉的恰是例外成立且远侧要件全满足的实例 | 比较两种解读，不主张法院必按其中之一处理
theorem importGap (s : Display) (d : Nat) :
 (nuisanceRoute s d ∧ ¬(nuisanceRoute s d && !exempt s)) ↔
 (far s d ∧ exempt s) := by
 unfold nuisanceRoute near; cases h : exempt s <;> simp <;> grind
def shop : Display := ⟨true,false,true,false,true,false,false,false,false,false⟩
--@ 30493 30494 30495 | 本地经营广告不适用§3，近侧可走§2(b)例外，越过界点后在字面分读下仍落入§2A | 举例时同一地块跨越界点且始终是本地业务，禁止与发证授权分开，未纳入更严规章
theorem counter : ¬mayIssue shop true true true ∧ ¬near shop 660 ∧ far shop 661 := by decide
def zoneAd : Display := {shop with onSite := false, zoned := true}
--@ 30493 30495 | 商业分区广告具备发证授权前提不等于已获许可，缺证时§2(d)仍失败 | 无其他例外，地方规范、联邦标准及协议均满足，§3仅授裁量
theorem discretion : mayIssue zoneAd true true true ∧ near zoneAd 600 ∧
 ¬near {zoneAd with permit := true} 600 ∧ ¬mayIssue zoneAd true true false := by decide
--@ 30493 30494 | 若将within改作严格小于，唯一可能新增的空隙是可见、无例外且恰660英尺 | 整英尺，备选读法在此界点不另并入2A
theorem openReading (s : Display) (d : Nat) :
 (nuisanceRoute s d ∧ ¬((s.visible && decide (d<660) && !exempt s) || far s d)) ↔
 (s.visible ∧ d=660 ∧ ¬exempt s) := by
 simp [nuisanceRoute,near,far] <;> grind
end MA.CorridorScope
#print axioms MA.CorridorScope.disjoint
#print axioms MA.CorridorScope.noDistance
#print axioms MA.CorridorScope.reversal
#print axioms MA.CorridorScope.importGap
#print axioms MA.CorridorScope.counter
#print axioms MA.CorridorScope.discretion
#print axioms MA.CorridorScope.openReading
