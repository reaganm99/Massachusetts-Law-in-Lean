import Std
namespace MA.Parking36
-- https://devensec.com/rules-regs/decregs304.html
-- https://devensec.com/rules-regs/Appendix_B_Figures.PDF
-- https://devensec.com/rules-regs/decregs306.html

-- Aisle and travel lane are different nouns in the supplied text.
-- same is an interpretive assumption, never inferred from the parking use.
abbrev pair (same : Bool) (aisle lane : Nat) :=
 aisle≥24 ∧ lane≤20 ∧ (same=true → aisle=lane)
--% m974-28 | 974 CMR 3.04(3)(a)1.b,2.f | 多户停车场通道至少24英尺与行车车道至多20英尺同一测量对象时无解，分开测量即有满足见证 | 假定两款均无豁免，same 仅指同一宽度必须满足两约束，非裁定两个术语同义
theorem sameWidth (same : Bool) :
 (∃ a l, pair same a l) ↔ same=false := by
 constructor
 · rintro ⟨a,l,h,k,r⟩
   cases same
   · rfl
   · have z := r rfl;omega
 · intro h;exact ⟨24,12,by simp [pair,h]⟩

--% m974-28 | 974 CMR 3.04(3)(a)1.b,2.f | 若一个通道由两条等宽车道组成，二者宽度要求同时满足恰在每条12至20英尺 | 两道不重叠且合成全宽为假设，整数英尺，仅证解释可相容，不主张工程许可
theorem twoLanes (w : Nat) :
 pair false (w+w) w ↔ 12≤w ∧ w≤20 := by simp [pair] <;> omega

def accessTrigger (length width : Nat) := decide (length>180 ∨ width>180)
def shortBay (length width : Nat) := decide (length<180 ∨ width<180)
--% m974-28 | 974 CMR 3.04(3)(a)1.e | 两个方向均恰180时，超过180的附加要求与不足180的分区条款均不由该尺寸触发 | 只判这两条文字触发，非豁免图示或其他行人及绿岛要求，非货车区
theorem neither (x y : Nat) :
 (accessTrigger x y=false ∧ shortBay x y=false) ↔ x=180 ∧ y=180 := by
 simp [accessTrigger,shortBay] <;> omega

def figA (x y : Nat) := decide (x>180 ∨ y>180)
def figB (x : Nat) := decide (x≤180)
--% m974-32 | 974 CMR 3.08(2)图B(a),(b) × 3.04(3)(a)1.e | 在两图注同时命中的停车场，附加行人衔接条件总被触发，但正文72英尺分区门槛仅在沿通道不足180时命中 | 图中横向大于180，按正文任一方向读法，不把图(b)当成取消图(a)义务，未决交叉引用
theorem bothCaptions (x y : Nat) (a : figA x y=true) (b : figB x=true) :
 accessTrigger x y=true ∧ (shortBay x y=true ↔ x<180) := by
 simp [figA,figB] at a b
 simp [accessTrigger,shortBay] <;> omega

abbrev measured (countEnds : Bool) (x y : Nat) :=
 9*x+9*y+18+(if countEnds then 20 else 0)
abbrev layout (ends : Bool) (x y : Nat) :=
 9*x≤72 ∧ 9*y≤72 ∧ measured ends x y≤180
--% m974-28 | 974 CMR 3.04(3)(a)1.b,e × 3.08(2)图B(b) | 两排段各八个普通位虽各长72，按一个中岛和两个端岛全计至少182，若端岛不计则可装16位 | 沿通道方向两段、最小9英尺横宽，场地另一边不足180，图的尺寸线是否包括端岛保持两读法
theorem endpoint : measured true 8 8=182 ∧ ¬layout true 8 8 ∧ layout false 8 8 := by decide

--% m974-28 | 974 CMR 3.04(3)(a)1.b,e × 3.08(2)图B(b) | 计入两端岛的单列双段模型中，180英尺以内普通车位最多15，且7加8满足这些数值 | 最小宽度且无其他损耗，非货车，第二方向不足180，不判断布局其余条件
theorem fifteen : layout true 7 8 ∧ ∀ x y, layout true x y → x+y≤15 := by
 constructor
 · decide
 · intro x y h;simp [layout,measured] at h;omega

abbrev compactRow (compact allSpaces : Nat) :=
 compact≤9 ∧ 10*compact≤allSpaces ∧ 8*compact+9*(9-compact)≤72
--% m974-28 | 974 CMR 3.04(3)(a)1.b,e,2.f | 在72英尺一段内正好放九位只能九个全紧凑且全场至少90位，仍跨越多户每排超过八位的中岛门槛 | 按全场占比分母，平行于排长计宽；仅测试单段长度与额度，不排该排另应分隔
theorem nine (c n : Nat) :
 compactRow c n ↔ c=9 ∧ n≥90 := by unfold compactRow;omega

abbrev textual (needed front : Nat) := 10*front≤needed
abbrev graphical (total front : Nat) := 10*front≤total ∧ front≤20
--% m974-28 | 974 CMR 3.04(3)(a)1.a × 3.08(1)图A | 若应有与实际总数相同且全为许可位置的访客位，图示20位封顶首次限制正文所容数量是在210位 | 普通区无铁路工业贸易例外；图A系典型图，未认定附加上限强制，实读印刷3-45页
theorem visitorCap (n : Nat) :
 (∃ f, textual n f ∧ ¬graphical n f) ↔ n≥210 := by
 constructor
 · rintro ⟨f,h,j⟩;unfold textual at h;unfold graphical at j;omega
 · intro h;exact ⟨21,by unfold textual graphical;omega⟩

end MA.Parking36
#print axioms MA.Parking36.sameWidth
#print axioms MA.Parking36.twoLanes
#print axioms MA.Parking36.neither
#print axioms MA.Parking36.bothCaptions
#print axioms MA.Parking36.endpoint
#print axioms MA.Parking36.fifteen
#print axioms MA.Parking36.nine
#print axioms MA.Parking36.visitorCap
