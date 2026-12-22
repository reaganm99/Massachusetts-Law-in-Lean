import Std
namespace MA.CivilReview
def counsel (count : Nat) (courtLeave : Bool) := courtLeave || decide (count≤2)
--@ 42097 | 每一方分别由两人管理案件即使全案共四人也不触发人数许可；同一方三人则需许可 | 只看每方实际管理人数，执业资格和诉讼能力另核
theorem perParty (a b : Nat) :
 (counsel a false ∧ counsel b false) ↔ max a b ≤ 2 := by
 simp [counsel]; omega
--@ 42097 | 一方三人获准与另一方两人无需许可可以并存，不能按案合计 | 各方资格合格且法院许可真实
theorem counselExample : counsel 2 false ∧ counsel 3 true ∧ ¬counsel 3 false := by decide
def sessions (simultaneous : Nat) (sameCounty needed : Bool) :=
 sameCounty && needed && decide (2≤simultaneous)
--@ 41722 | 同县两处郡治同时开庭在公众便利有需要时进入本条授权，跨县组合不能由本条推出 | 地点均为郡治，未定跨县其他授权
theorem concurrent : sessions 2 true true ∧ ¬sessions 2 true false ∧ ¬sessions 2 false true := by decide
def abroad (required served : List Nat) := required.all (fun p => served.contains p)
--@ 42398 | 域外送达指定两人，另送第三人不能替代遗漏的指定人；顺序颠倒仍全覆盖 | 指定范围已经外给，送达方式合法是独立前提
theorem designated : abroad [7,8] [8,7] ∧ ¬abroad [7,8] [7,9] ∧ abroad [7] [7,9] := by decide
def estateNew (underSix received : Bool) (day firstAnniversary : Nat) :=
 underSix && received && decide (firstAnniversary < day)
--@ 42470 | 第六条款项由遗产管理人收取，逝世一周年期限届满后才进入新资产规则，恰在界点与随后有别 | 输入为依法确定的届满时点和实际收款时点，按严格晚于解释
theorem later (a r : Nat) : estateNew true true r a ↔ a+1≤r := by simp [estateNew]; omega
def attachmentBar (special leave issuingCounty : Bool) :=
 !special && !(leave && issuingCounty)
--@ 42486 | 诉中扣押遗产获非任命县许可仍受本条限制，任命县遗嘱检验法院许可或第197章第29条诉讼则移出此限制 | 假设对死者债务或请求的诉中程序，移出本条并不自动允许
theorem properCourt : attachmentBar false true false ∧ ¬attachmentBar false true true ∧
 ¬attachmentBar true false false := by decide
def canRecover (requested established part : Nat) :=
 decide (0 < part ∧ part ≤ established ∧ part ≤ requested)
--@ 43024 | 请求整幅但只证明部分产权时仍可就证明部分请求恢复，不能据此涵盖未证明部分 | 同一地块可分的已请求部分，按百分份额线性包含，其余要件满足
theorem partialTitle (s : Nat) (h : 0<s) (l : s<100) :
 canRecover 100 s s ∧ ¬canRecover 100 s 100 := by simp [canRecover];omega
def improvements (partition evicted qualifies : Bool) := partition && evicted && qualifies
--@ 43140 | 依法分割取得的持有人被逐且符合第237章改良补偿要求时进入补偿，单有改良不够 | 第237章资格由外部给定，不证明金额
theorem eviction : improvements true true true ∧ ¬improvements true false true ∧
 ¬improvements true true false := by decide
def stay (motion undertaking : Bool) (months : Nat) :=
 motion && undertaking && decide (months ≤ 6)
--@ 43168 | 被告申请且承诺按期消除妨害时六个月暂缓可被许可，七个月或无承诺不在该授权中 | 仅判断期限上限和两个门槛，裁量未定
theorem sixMonths (m : Nat) :
 (stay true true m ∧ ¬stay true true (m+1)) ↔ m=6 := by simp [stay];omega
def beforeRedemption (filed expiry : Nat) (deficient : Bool) :=
 deficient && decide (filed<expiry)
--@ 43195 | 已主张清偿提出但被认定不足，赎回期届满前起诉仍依未主张先前提出处理；届满时不满足严格在先 | 法定三年期届满点已知，不推断迟诉的其他救济
theorem redemption (t : Nat) : beforeRedemption t (t+1) true ∧
 ¬beforeRedemption t t true := by simp [beforeRedemption]
def stateJudgment (prevails qualified : Bool) := (prevails,prevails && qualified)
--@ 43231 | 州胜诉时被告负担租金收益与符合第237章条件的改良抵扣可以并存 | 后一资格独立输入，不做实际净额抵消
theorem concurrentAccounts : stateJudgment true true = (true,true) ∧
 stateJudgment true false = (true,false) := by decide
def taxed (bondApproved plaintiffWins : Bool) (fee : Nat) :=
 if bondApproved && plaintiffWins then some fee else none
--@ 43329 | 担保获准同时原告胜诉才由本款将审理裁决费列入原告费用，单独一项不够 | 费用由第262章第23条外给，未判其他费用来源
theorem fee (n : Nat) : taxed true true n = some n ∧ taxed false true n = none ∧
 taxed true false n = none := by simp [taxed]
def petition (aggrieved refusal : Bool) (elapsed anniversary : Nat) :=
 aggrieved && refusal && decide (elapsed ≤ anniversary)
--@ 43440 | 因市镇拒绝受损者在其后一年内可向县委员提出原始申请式处理请求，超期一天不在本路径 | 末日含于一年期间，依法计日和拒绝均作为输入
theorem timeToPetition (a : Nat) : petition true true a a ∧ ¬petition true true (a+1) a :=
 by simp [petition]
def landSale (executionMethod : Bool) (d : Nat) := executionMethod && decide (d≤90)
--@ 43534 | 本章售地权益按执行出售方式赎回，第九十日与九十一日不同；日数合格不能取代方式 | 自出售后计算无顺延，方法合规由外部确认
theorem ninety : landSale true 90 ∧ ¬landSale true 91 ∧ ¬landSale false 89 := by decide
def protectedAmount (actual claimed : Nat) (knows : Bool) :=
 !(knows && decide (actual < claimed))
--@ 43583 | 就造船留置申报金额误差的保护，已知高报一元与不知情高报、已知低报路径不同 | 船舶可识别，知情由事实认定，只测错误保护例外，未宣告留置失效
theorem overclaim (due claimed : Nat) :
 ¬protectedAmount due claimed true ↔ claimed>due := by simp [protectedAmount]
def premium (covered conflict : Bool) (finance general : Nat) : Option Nat :=
 if covered && conflict then some general else if covered && finance == general then some finance else none
--@ 43664 | 保险费融资交易两章冲突时第140D章要求优先，即使第255C章假设值更高 | 仅编码冲突优先级，数值为假设，未发现具体两条相抵
theorem priority (x y : Nat) : premium true true x y = some y := by simp [premium]
def words (wholePages : Nat) := 224*wholePages
--@ 43974 | 按字数衡量的完整页数恰能还原，增加不足224词不会多出一整页 | 只算完整页，不推断零头如何计费
theorem whole (n r : Nat) (h : r < 224) : (words n + r) / 224 = n := by
 unfold words;omega
def splitIncome (amount : Nat) := (amount,9*amount)
--@ 40987 | 清算资产收款按十分之一单位存储，收入与本金和恒为原额，且本金恰为收入九倍 | 假设属于清算资产，不引入分币舍入
theorem liquidate (n : Nat) : (splitIncome n).1+(splitIncome n).2=10*n ∧
 (splitIncome n).2=9*(splitIncome n).1 := by unfold splitIncome;simp;omega
def impartial (beneficiaries : Nat) (neutral interests : Bool) :=
 decide (2≤beneficiaries) && !(neutral && interests)
--@ 40974 | 两名以上受益人时，声称中立仍忽视不同利益，不能通过本项测试 | 中立、不同利益是否考虑均为独立事实，并不要求平均分配
theorem beneficiaries : impartial 2 true false ∧ ¬impartial 2 true true ∧ ¬impartial 1 true false := by decide
def partitionPower (unsold unredeemed : Bool) (recipients : Nat) :=
 unsold && unredeemed && decide (2≤recipients)
--@ 41166 | 抵押遗产未赎未售并分配给至少两人时法院可决定分割，只有一人欠缺该人数条件 | 已满足受托方式与分配规则，裁量另定
theorem division : partitionPower true true 2 ∧ ¬partitionPower true true 1 ∧
 ¬partitionPower true false 2 := by decide
def proofBarrier (subscribing : Nat) := subscribing == 0
--@ 39927 | 没有签署见证人时前述契据证明方式受阻，一名仅解除这一数量障碍 | 不判契据效力和其他证明方式
theorem deed : proofBarrier 0 ∧ ¬proofBarrier 1 := by decide
end MA.CivilReview
#print axioms MA.CivilReview.perParty
#print axioms MA.CivilReview.counselExample
#print axioms MA.CivilReview.concurrent
#print axioms MA.CivilReview.designated
#print axioms MA.CivilReview.later
#print axioms MA.CivilReview.properCourt
#print axioms MA.CivilReview.partialTitle
#print axioms MA.CivilReview.eviction
#print axioms MA.CivilReview.sixMonths
#print axioms MA.CivilReview.redemption
#print axioms MA.CivilReview.concurrentAccounts
#print axioms MA.CivilReview.fee
#print axioms MA.CivilReview.timeToPetition
#print axioms MA.CivilReview.ninety
#print axioms MA.CivilReview.overclaim
#print axioms MA.CivilReview.priority
#print axioms MA.CivilReview.whole
#print axioms MA.CivilReview.liquidate
#print axioms MA.CivilReview.beneficiaries
#print axioms MA.CivilReview.division
#print axioms MA.CivilReview.deed
