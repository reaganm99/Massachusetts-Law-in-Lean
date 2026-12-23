import Std
namespace MA.Receipt48

-- The fixed statutory and regulatory snapshots supply the endpoints.
-- External context: 2014 c.70 §§3–4, 2017 c.5 §9 and the Board's application sheet.
-- Only valid dates encoded YYYYMMDD in the historical comparison are interpreted.
def award (received : Nat) :=
  if received < 20140324 then 100000 else if received < 20170315 then 150000 else 300000
def crosses (x y : Nat) (cut : Nat) := x < cut ∧ cut ≤ y
--@ 22491 16797 | 按州退休委员会申请表的三个收件时段，事件日代替收件日会低估金额恰在中间跨过至少一个界点时 | 历史说明的三档金额，拨款与资格假定，次序为事件在前，日期有效性外部核
theorem wrongEvent (event received : Nat) (h : event ≤ received) :
    award event < award received ↔ crosses event received 20140324 ∨ crosses event received 20170315 := by
  unfold award crosses; repeat' split <;> try omega
--@ 22491 16797 | 若错用批准日取代收件日，偏高额等于跨过的两次增量之和 | 2014与2017修法，批准不早于收件，限历史表
theorem exactGap (received approved : Nat) (h : received ≤ approved) :
    award approved - award received =
      (if received < 20140324 ∧ 20140324 ≤ approved then 50000 else 0) +
      (if received < 20170315 ∧ 20170315 ≤ approved then 150000 else 0) := by
  unfold award; repeat' split <;> try omega
--@ 22491 16797 | 只在规章十万与法典三十万间二选一遗漏的全部日期恰为中间时段 | 以委员会申请材料为历史比较基准，非个案裁决
theorem missingMiddle (d : Nat) :
    (award d ≠ 100000 ∧ award d ≠ 300000) ↔ 20140324 ≤ d ∧ d < 20170315 := by
  unfold award; split <;> first | omega | split <;> omega
--@ 22491 16797 | 两个端点文本对中间时段分别低估五万和高估十五万 | 已批准且属中间时段，端点为固定快照
theorem middleBias (d : Nat) (a : 20140324 ≤ d) (b : d < 20170315) :
    award d - 100000 = 50000 ∧ 300000 - award d = 150000 := by
  simp [award, Nat.not_lt.mpr a, b]
--@ 22491 16797 | 2014修法批准日前已经存在新版金额对应的收件日期 | 2014年法第70章第4节指定3月24日起算，4月10日批准；不推定此期间实际已给付
theorem beforeSignature : ∃ d, 20140324 ≤ d ∧ d < 20140410 ∧ award d = 150000 :=
  ⟨20140324, by decide⟩

end MA.Receipt48
#print axioms MA.Receipt48.wrongEvent
#print axioms MA.Receipt48.exactGap
#print axioms MA.Receipt48.missingMiddle
#print axioms MA.Receipt48.middleBias
#print axioms MA.Receipt48.beforeSignature
