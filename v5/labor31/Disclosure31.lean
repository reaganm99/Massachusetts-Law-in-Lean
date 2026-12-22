import Std
namespace MA.Disclosure31
-- https://www.mass.gov/regulations/930-CMR-5
-- https://www.mass.gov/regulations/930-CMR-6
-- https://www.mass.gov/regulations/930-CMR-7

abbrev substantial (market cost face recipients : Nat) :=
 recipients>0 ∧ max market (max cost face)≥5000*recipients
--% m930-81 | 930 CMR 5.05 | 同一礼物送给多人时，先取市场、成本、票面较高者再等分，恰达实质价值的最大人数就是最高金额除五千美分取整 | 人数正，精确有理分摊，不按人四舍五入；不含活动入场特例及合并裁量
theorem recipientsBound (market cost face count : Nat) (h : 0<count) :
 substantial market cost face count ↔ count≤max market (max cost face)/5000 := by
 unfold substantial;omega

def aggregationBand (a b : Nat) := a<5000 ∧ b<5000 ∧ a+b≥5000
--% m930-81 | 930 CMR 5.05 | 同一赠与者同一雇员两笔都低于五十美元，若行使合并估值裁量，第二笔只有在填足第一笔缺口后才达线 | 美分，假定同一365日窗口且无其他礼品，不把合并视作强制或认定受贿
theorem combine (a b : Nat) (ha : a<5000) (hb : b<5000) :
 aggregationBand a b ↔ b≥5000-a := by unfold aggregationBand;omega

abbrev admitRebuttal (event attendees personal guests tip : Nat) :=
 attendees>0 ∧ event≥5000*attendees ∧ personal+guests+tip<5000
--% m930-81 | 930 CMR 5.05 | 按活动成本均摊达线后，个人消费低于五十美元仍可能因来宾及小费失去低额反证途径；刚好五十不够 | 只检查列明证据，可否采信另定；按人打包场租已计入，单独场租已剔除
theorem rebuttalRoom (p g t : Nat) (h : p<5000) :
 admitRebuttal 10000 2 p g t ↔ g+t<5000-p := by
 unfold admitRebuttal;omega

def ordinarySmallGift (unsolicited appearance disclosedBeforeAction lobbyBan : Bool) :=
 unsolicited && (!appearance || disclosedBeforeAction) && !lobbyBan
--% m930-81 | 930 CMR 5.07 | 非索取低值礼物引起不当影响外观时，事先书面公开披露可满足该项而不能解除另适用的游说者赠礼禁令 | 确属低值，事先指涉及赠与者的公务行为前，排除§5.09特别豁免及贿赂情形
theorem distinctBar : ordinarySmallGift true true true false ∧
 ¬ordinarySmallGift true true false false ∧ ¬ordinarySmallGift true true true true := by decide

def schoolParticipation (charter singleEvent singleFamily commission clerk : Bool) :=
 !singleEvent && !singleFamily && (if charter then commission else clerk)
--% m930-107 | 930 CMR 6.09(2)–(3) | 一般校费事项受托人向伦理委员会先披露与地方校委向市镇书记先披露不能互换，单一活动或单一家属收费即使双报也不能用本豁免 | 假定合格学校项目费用且影响所列亲属子女，已披露指参与前财务利益披露
theorem wrongRecipient : schoolParticipation true false false true false ∧
 ¬schoolParticipation false false false true false ∧
 ¬schoolParticipation false true false true true ∧ ¬schoolParticipation true false true true true := by decide

def unitPurchase (participated responsibility sameTerms publicized : Bool) :=
 !participated && !responsibility && sameTerms && publicized
--% m930-107 | 930 CMR 6.19(2)–(3) | 多单元楼宇交易即使向公众提供同等条款，没有通知公众的措施或虽未参与却负有列举职责，均不能依此豁免 | 限与公共机关订约的住房或车位，职责包括磋商批准及项目管理，其他禁令保留
theorem sameTermsInsufficient : ¬unitPurchase false false true false ∧
 ¬unitPurchase false true true true ∧ unitPurchase false false true true := by decide

def feeTransfer (municipal selecting commission clerk : Bool) :=
 !selecting && (if municipal then clerk else commission)
--% m930-107 | 930 CMR 6.10(2) | 不动产权利转让中州县人员向委员会披露与市镇人员向书记披露的适用差异，仅在不涉选址且只向其中一处披露时出现 | 仅适格标的，selecting含官方职责，须事前披露；不替代第7章40J
theorem roleSplit (involved commission clerk : Bool) :
 (feeTransfer true involved commission clerk ≠ feeTransfer false involved commission clerk) ↔
 involved=false ∧ commission≠clerk := by
 cases involved <;> cases commission <;> cases clerk <;> decide

def associated (direct nested independent outsideJurisdiction : Bool) :=
 direct || (nested && !(independent && outsideJurisdiction))
--% m930-163 | 930 CMR 7.00(b)–(c) | 仅被置于行政办公室内但独立且不受其管辖的机构不因组织位置自动纳入；曾直接任职则可有独立关联依据 | 限268A §5(e)，direct按离开州政府前一年内任职或服务，独立性包括法定安置，其他关系外给
theorem directBasis (direct : Bool) : (associated direct true true true ↔ direct=true) ∧
 associated direct true true false := by simp [associated]

def personnel (served nested independent outside worksThere : Bool) :=
 associated served nested independent outside && worksThere
--% m930-163 | 930 CMR 7.00(a)–(c) | 同一上级下两个平行机关，前雇主的下属机关雇员可纳入，兄弟机关雇员不能只靠共同上级纳入 | 仅一个原机关且无其他直接关联，组织隶属朝下判断，未由此推定具体离职后禁令成立
theorem noSibling : personnel false true false false true ∧
 ¬personnel false false false false true ∧ ¬personnel false true true true true := by decide

end MA.Disclosure31
#print axioms MA.Disclosure31.recipientsBound
#print axioms MA.Disclosure31.combine
#print axioms MA.Disclosure31.rebuttalRoom
#print axioms MA.Disclosure31.distinctBar
#print axioms MA.Disclosure31.wrongRecipient
#print axioms MA.Disclosure31.sameTermsInsufficient
#print axioms MA.Disclosure31.roleSplit
#print axioms MA.Disclosure31.directBasis
#print axioms MA.Disclosure31.noSibling
