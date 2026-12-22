import Std
namespace MA.Process36
-- https://devensec.com/rules-regs/decregs706.html
-- https://devensec.com/rules-regs/decregs103.html
-- https://devensec.com/rules-regs/decregs104.html
-- https://devensec.com/rules-regs/decregs702.html
-- https://devensec.com/rules-regs/decregs705.html
-- https://devensec.com/rules-regs/decregs108.html

-- 7.06 sends procedural questions to Chapter 1. 7.02 classifies minor
-- modifications separately. 7.05 also names 1.04 for review.
inductive Authority where
 | director | commission
deriving DecidableEq
def historic (minor : Bool) := if minor then Authority.director else Authority.commission
--% m974-61 | 974 CMR 7.06 × 7.02,7.05,1.03,1.04 | 若把7.05对一级程序引用解为排他指定负责人，则与7.02分级的决定人冲突恰在非轻微项目 | 限历史区证书申请，非协议例外，唯一决定人是假设，若仅借程序不覆盖权限则不成立
theorem assign (minor : Bool) :
 (∃ a, a=historic minor ∧ a=Authority.director) ↔ minor=true := by
 cases minor <;> simp [historic]

abbrev certificateTime (site variance : Bool) :=
 max 45 (max (if site then 75 else 0) (if variance then 90 else 0))
--% m974-61 | 974 CMR 7.06 × 1.08 表3 | 合并二级适当性证书与场地审查时把整包固定为45日会错判46至75日，另并变通申请则延至90日 | 三项同一DOC，均无延期，按最终表决计，期限末日假定无假日周末顺延
theorem bundled (v : Bool) (elapsed : Nat) :
 (elapsed≤certificateTime true v ∧ elapsed>45) ↔
 46≤elapsed ∧ elapsed≤if v then 90 else 75 := by
 cases v <;> simp [certificateTime] <;> omega

abbrev onTime (receipt doc vote : Nat) := receipt≤doc ∧ doc≤vote ∧ vote≤doc+45
--% m974-61 | 974 CMR 7.06 × 1.08 表3 | 单独二级适当性审查在DOC后第45天表决，若从收件误算，恰在DOC晚于收件时被误判过期 | 日期偏移整数，无其他组件或书面延长，截止工作日；不裁推定完整时点
theorem startingPoint (r d : Nat) :
 (onTime r d (d+45) ∧ r+45<d+45) ↔ r<d := by unfold onTime;omega

end MA.Process36
#print axioms MA.Process36.assign
#print axioms MA.Process36.bundled
#print axioms MA.Process36.startingPoint
