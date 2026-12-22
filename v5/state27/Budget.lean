import Std
namespace MA.MunicipalFunding
abbrev majority (members contributors : Nat) := contributors≤members ∧ members<2*contributors
--@ 25029 | 旅游区委员会付费住宿业主恰占半数仍不足，新增一名非该类成员恰在原先只多一票时使多数消失 | 同一委员会全体成员为分母，业主按人计而非按营业额
theorem lostSeat (m p : Nat) :
 (majority m p ∧ ¬majority (m+1) p) ↔ 2*p=m+1 := by unfold majority; omega
abbrev update (years : Nat) (copies municipal commissioner : Bool) :=
 years≤5 ∧ copies ∧ municipal ∧ commissioner
--@ 25029 | 及时送达全体成员还须向地方治理机构及专员备案，少一处不能以提前更新替代 | 以已完成的一次更新距上次的周年格点为输入，另假设第9条限制满足
theorem service : update 5 true true true ∧ ¬update 4 true false true ∧
 ¬update 4 true true false ∧ ¬update 6 true true true := by decide
abbrev rate (rent assessment : Nat) := 100*assessment≤2*rent
--@ 25031 | 若每类应税租金单独适用2%上限，合计不会超限；反向不成立 | 费率可分区分类，输入按64G计税，分别适用是受检假设，未裁定分母范围
theorem pooled (a b x y : Nat) (ha : rate a x) (hb : rate b y) :
 rate (a+b) (x+y) ∧ rate 200 4 ∧ ¬rate 100 3 := by unfold rate at *; omega
abbrev lookback (start vote intended : Nat) := start≤intended ∧ intended≤vote
--@ 25689 | 表决日之前已有的追溯空间由财政年边界决定，最早日再提前一天即越界 | start为依法确定的最早财政年度起点，不裁判prior的跨年度解释，已合法通过加薪
theorem cutoff (s v : Nat) (h : 0<s ∧ s≤v) :
 lookback s v s ∧ ¬lookback s v (s-1) := by unfold lookback; omega
abbrev treasurer (localTreasurer : Bool) (sec fine : Nat) :=
 localTreasurer ∧ 23≤sec ∧ sec≤25 ∧ 100≤fine ∧ fine≤500
--@ 25679 | 带首尾条号及金额边界的组合，第25节最高额合格，下一节不能由本条罚，低额亦排除 | 仅镇或区财务官，相关违反已定，整美元
theorem band : treasurer true 25 500 ∧ treasurer true 23 100 ∧
 ¬treasurer true 26 100 ∧ ¬treasurer true 24 99 := by decide
abbrev earmarks (r openSpace historic housing : Nat) :=
 r≤10*openSpace ∧ r≤10*historic ∧ r≤10*housing
abbrev admin (r cost setup : Nat) := 20*(cost+setup)≤r
--@ 25728 | 开放空间、历史和住房三笔用途各有10%下限，合计30%只是必要条件，不能替代各项判断 | 当年支出与合法预留合并，同额不重复使用，有委员会建议，未核其他用途限制
theorem notPooled (r a b c : Nat) (h : earmarks r a b c) :
 3*r≤10*(a+b+c) ∧ ¬earmarks 100 9 11 10 ∧ 9+11+10=30 := by
 unfold earmarks at *; omega
--@ 25728 | 当年收入不能整除十个最小单位时，三类支出最低总额均须各自向上取整后再求和 | 不重叠的款项，全年同一计价单位，证明可取等的最低数额，不认定可用余额充足
theorem exactMin (r : Nat) :
 let k := (r+9)/10
 earmarks r k k k ∧ ∀ a b c, earmarks r a b c → 3*k≤a+b+c := by
 dsimp [earmarks]; constructor
 · omega
 · intros; omega
--@ 25728 | 首年软件实施成本与管理费共同受5%约束，已有管理费合格时，剩余最大可支出恰为下取整上限减管理费 | 已通过拨款，软件服务确属首年必要开支，整数最小单位
theorem residual (r a t : Nat) (h : admin r a 0) :
 admin r a t ↔ t≤r/20-a := by unfold admin at *; omega
--@ 25728 | 管理和实施分别低于5%仍可能共同超支，同时三个用途的最低预留全部合格 | 首个执行年度，以100个最小单位为收入
theorem twoCaps : admin 100 4 0 ∧ admin 100 0 2 ∧ ¬admin 100 4 2 ∧
 earmarks 100 10 10 10 := by decide
abbrev revoke (expiry now : Nat) (proper : Bool) := expiry<now ∧ proper
def survives (revoked obligations : Bool) := !revoked || obligations
--@ 25722 | 五年届满并合法撤回后，撤回前合同义务未全清偿仍保留附加费，含未来交易应付税 | 已适用第3至7节，expiry为五年届满日，严格之后处理，按尚欠义务状态判断
theorem outstanding (d : Nat) : revoke d (d+1) true ∧ ¬revoke d d true ∧
 survives true true ∧ ¬survives true false := by simp [revoke,survives]
abbrev interest (adopted : Bool) (net charge : Nat) := adopted ∧ charge≤net+200
--@ 27655 | 将高出2%读为加两个百分点而非按比例上调2%，净利率4%时5%的评征在两个模型下分离 | 已采纳本条，按基点计，仅未付污水改良评征余额，本条未指定比例换算细节
theorem percentage : interest true 400 500 ∧ 100*500>102*400 ∧ interest true 400 600 ∧
 ¬interest true 400 601 ∧ ¬interest false 400 500 := by decide
end MA.MunicipalFunding
#print axioms MA.MunicipalFunding.lostSeat
#print axioms MA.MunicipalFunding.service
#print axioms MA.MunicipalFunding.pooled
#print axioms MA.MunicipalFunding.cutoff
#print axioms MA.MunicipalFunding.band
#print axioms MA.MunicipalFunding.notPooled
#print axioms MA.MunicipalFunding.exactMin
#print axioms MA.MunicipalFunding.residual
#print axioms MA.MunicipalFunding.twoCaps
#print axioms MA.MunicipalFunding.outstanding
#print axioms MA.MunicipalFunding.percentage
