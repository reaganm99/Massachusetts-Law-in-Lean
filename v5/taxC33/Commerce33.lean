import Std
namespace MA.Commerce33

abbrev guide (value total : Nat) := 10*value<total ∨ 10*value>total
-- https://www.mass.gov/regulations/830-CMR-64h11-service-enterprises
--% m830-196 | 830 CMR 64H.1.1(1) | 以整数分表示时，服务交易数值指引恰好无法归类的金额存在当且仅当总额是十的倍数 | 双严格比较只是指引，事实可改变结论，不据此断定免税
theorem exactTenth (t : Nat) :
 (∃ v, v≤t ∧ ¬guide v t) ↔ t%10=0 := by
 unfold guide
 constructor
 · rintro ⟨v,_,hv⟩;omega
 · intro h;exact ⟨t/10,by omega⟩

def representation (original campaign material record invoice : Bool) :=
 original && campaign && (!material || (record && invoice))
-- https://www.mass.gov/regulations/830-CMR-64h12-advertising-agencies-and-graphic-design-firms
--% m830-197 | 830 CMR 64H.1.2(4)(b) | 广告代理保留充分记录但发票无税款声明，恰在非微小财产时失去该项推定 | 原样移交及指定广告用途，已缴税，只论推定，非最终代理关系
theorem invoiceProof (m : Bool) :
 ¬representation true true m true false ↔ m=true := by cases m <;> decide

def rebateBase (sale rebate : Nat) (now : Bool) := if now then sale-rebate else sale
-- https://www.mass.gov/regulations/830-CMR-64h14-discounts-coupons-and-rebates
--% m830-200 | 830 CMR 64H.1.4(3) | 同额制造商返款售后取得与当场抵价的税基相差全额返款 | 一般规则，非促销例外，不沿用旧例税率
theorem timing (s r : Nat) (h : r≤s) :
 rebateBase s r false - rebateBase s r true=r := by simp [rebateBase];omega

abbrev telephone (charge : Nat) := charge-30
-- https://www.mass.gov/regulations/830-CMR-64h16-telecommunications-services
--% m830-201 | 830 CMR 64H.1.6(5)(a),(c) | 住宅电话同月基本费与合格附加服务分别减免会低估税基，恰在两项都正且合计超30美元 | 同一住宅购买人同月，两项均合格，整美元
theorem sharedAllowance (a b : Nat) :
 telephone (a+b)>telephone a+telephone b ↔ a>0 ∧ b>0 ∧ a+b>30 := by unfold telephone;omega

def holiday (price : Nat) (clothes : Bool) :=
 if price≤2500 then 0 else if clothes then price-175 else price
-- https://www.mass.gov/regulations/830-CMR-64h18-sales-tax-holiday
--% m830-203 | 830 CMR 64H.1.8(3)(c)1 | 假期服装单价从2500至2501时税基从零跳到2326，不能把175叠加到门槛 | 已满足假期个人用途和时点条件，单件无折扣，一般非服装无其他豁免
theorem priceCliff : holiday 2500 true=0 ∧ holiday 2501 true=2326 ∧ holiday 2501 false=2501 := by decide

abbrev platform (direct facilitated : Nat) := direct+facilitated>100000
-- https://www.mass.gov/regulations/830-CMR-64h19-remote-retailers-and-marketplace-facilitators
--% m830-204 | 830 CMR 64H.1.9(1)(b),(3)(a)2 | 远程平台上年自营与促成各未超线而总额超线时，仅按促成额会漏判 | 2020起常规年度，若超线已在上年十月底前，限计入的州销售，不含豁免及另行登记
theorem platformCross (a b : Nat) (h : a≤100000) (k : b≤100000) :
 (platform a b ∧ ¬platform 0 b ∧ ¬platform a 0) ↔ b>100000-a := by unfold platform;omega

def denied (elapsed : Nat) (complete response : Bool) := complete && !response && decide (90≤elapsed)
-- https://www.mass.gov/regulations/830-CMR-64h31-direct-payment-program
--% m830-206 | 830 CMR 64H.3.1(4)(b),(c) | 收件九十日届满无回复可视为拒绝而上诉，不能从不完整申请推出该后果 | 只判默示拒绝，日末计，非明示拒绝、不判断上诉结果
theorem silence (d : Nat) :
 (denied d true false ∧ ¬denied d false false ∧ ¬denied d true true) ↔ d≥90 := by simp [denied]

def casualUse (special relative : Bool) := special && !relative
-- https://www.mass.gov/regulations/830-CMR-64h61-casual-and-isolated-sales
--% m830-207 | 830 CMR 64H.6.1(3)(a)–(b) | 非转售用旧物多次零星出售一般豁免仍不能排除特定车辆对非列明亲属的使用税 | 已属零星销售，无其他豁免，亲属仅配偶父母兄弟姐妹子女等列明者
theorem vehicle (kin : Bool) :
 (casualUse true kin ≠ casualUse false kin) ↔ kin=false := by cases kin <;> decide

def mail (invoice books : Bool) (postage envelopes : Nat) :=
 (invoice && books,envelopes,postage+envelopes)
-- https://www.mass.gov/regulations/830-CMR-64h62-printing
--% m830-208 | 830 CMR 64H.6.2(5)(a)–(b) | 邮资双重分列后仍须对信封全费征税，只在发票分列不满足邮资例外 | 三元组为邮资例外条件、信封税基和账单额，未推定分列不足必有税
theorem envelopes (p e : Nat) (h : p>0) :
 mail true true p e=(true,e,p+e) ∧ mail true false p e=(false,e,p+e) ∧ e<p+e := by
 simp [mail,h]

def exclusiveUse (other trivial : Bool) := !other || trivial
-- https://www.mass.gov/regulations/830-CMR-64h64-research-and-development
--% m830-210 | 830 CMR 64H.6.4(9) Exclusively 例1–2 | 两日管理报表与定期工资报表均有其他使用，但按两例微量结论对专用性给出不同答案 | 仅判专用要件，微量依事实由专员判断，无自定天数豁免
theorem incidental : exclusiveUse true true ∧ ¬exclusiveUse true false ∧ exclusiveUse false false := by decide

def baked (x y z : Nat) (takeOut carveout : Bool) := takeOut && !carveout && decide (x+y+z≥6)
-- https://www.mass.gov/regulations/830-CMR-64h65-sales-tax-on-meals
--% m830-212 | 830 CMR 64H.6.5(5)(e)3 | 混合烘焙品按总份数达六即可满足数量，但堂食或落入即时食用主业排除时不能沿用 | 三种独立单份，排除事实须另据组合和主业认定，不判其他出口
theorem six : baked 2 3 1 true false ∧ ¬baked 2 3 0 true false ∧
 ¬baked 2 3 1 false false ∧ ¬baked 2 3 1 true true := by decide

def destinationTax (designee outside carrier : Bool) := designee && !outside && carrier
-- https://www.mass.gov/regulations/830-CMR-64h67-out-of-state-sales-and-deliveries
--% m830-213 | 830 CMR 64H.6.7(3)(a)3–5 | 合同未定所有权时委托跨州承运与卖方自送税效不同恰在交给指定人且不能证明下单人在州外 | 约定义务州外交付，无其他豁免，外州身份指下单当时位置，州内交承运人
theorem carrier (d o : Bool) :
 destinationTax d o true≠destinationTax d o false ↔ d=true ∧ o=false := by
 cases d <;> cases o <;> decide

abbrev small (staff prev expected : Nat) := staff≤5 ∧ prev<1000000 ∧ expected<1000000
-- https://www.mass.gov/regulations/830-CMR-64h611-qualifying-small-business-energy-exemption
--% m830-214 | 830 CMR 64H.6.11(2),(3) | 两家关联企业各自达标，合并五人仍因当年预计总额刚到百万而失败 | 既有企业，关联已认定，合格人数互不重叠，无内部冲销，仅规模门槛
theorem groupIncome :
 small 2 400000 500000 ∧ small 3 400000 500000 ∧
 ¬small 5 800000 1000000 ∧ small 5 800000 999999 := by decide

def timelyFix (produced : Bool) (notice repair : Nat) :=
 repair≤(if produced then 60 else notice+60)
-- https://www.mass.gov/regulations/830-CMR-64h81-resale-and-exempt-use-certificates
--% m830-216 | 830 CMR 64H.8.1(4)(d)1.c,2.a | 第五十日才接更正通知时，从未受调取规则约束的凭证比已及时提交者多出整整五十天可用 | 日数以第一次调取为零点，书面实质缺陷通知，已提交分支不重启
theorem fixedClock (d : Nat) :
 (timelyFix false 50 d ∧ ¬timelyFix true 50 d) ↔ 61≤d ∧ d≤110 := by simp [timelyFix];omega

abbrev valuation (sale trade : Nat) := max sale trade
-- https://www.mass.gov/regulations/830-CMR-64h251-motor-vehicles
--% m830-217 | 830 CMR 64H.25.1(5)(b)2.a | 零星转让不现实低价时，实际支付提高一元仍不增加使用税计价基础恰在原价低于置换价值 | 1996修订文本，采用已按需调整的平均置换价，不引用历史税率
theorem tradeFloor (price v : Nat) :
 valuation (price+1) v=valuation price v ↔ price<v := by unfold valuation;omega

def levies (medical establishment adopted : Bool) :=
 let due := !(medical || establishment)
 (due,due && adopted)
-- https://www.mass.gov/regulations/830-CMR-64n11-marijuana-retail-taxes
--% m830-218 | 830 CMR 64N.1.1(3)(a)–(b) | 州零售消费税与地方选择税结论不同恰在无两类豁免且当地未采纳 | 合格医疗销售及另一持牌机构销售为已核事实，仅两税，不含一般销售税
theorem localOption (m e a : Bool) :
 (levies m e a).1≠(levies m e a).2 ↔ m=false ∧ e=false ∧ a=false := by
 cases m <;> cases e <;> cases a <;> decide

def overdue (principal months : Nat) (part : Bool) :=
 3*principal*(months+if part then 1 else 0)
-- https://www.mass.gov/regulations/830-CMR-943231-collection-of-amounts-deemed-to-constitute-abandoned-deposit-amounts
--% m830-219 | 830 CMR 94.323.1(5)(f) | 押金欠缴持续时间多出不足一月按整月计，利息增量与此前整月数无关 | 本金固定，月或部分月已独立计算，利息以本金货币的二百分之一为单位，不含罚金
theorem fragment (p n : Nat) : overdue p n true=overdue p n false+3*p := by
 simp [overdue,Nat.mul_add]

def reportMonths (part : Bool) (days : Nat) := if !part || decide (days>63) then 12 else 0
-- https://www.mass.gov/regulations/830-CMR-111m21-health-insurance-individual-mandate-personal-income-tax-return-requirements
--% m830-221 | 830 CMR 111M.2.1(4)(a)2 | 部分年度居民第64天触发逐月报告，63天时和全年居民一般报告义务分离 | 2008起提交或须提交者，只计该款须报告月数，非投保或处罚判断
theorem partialYear (d : Nat) :
 reportMonths true d≠reportMonths false 365 ↔ d≤63 := by
 simp [reportMonths]

abbrev premiumBase (gross medicare returned assumed : Nat) :=
 gross-medicare-(returned-assumed)
-- https://www.mass.gov/regulations/830-CMR-176i11-taxation-of-insurers-of-preferred-provider-arrangements
--% m830-223 | 830 CMR 176I.1.1(3)(b)–(c) | 将承受再保险退款也一并扣除会把保费基数低估恰为该项，医保补充保费先排除 | 已列全部退款含承受再保险，类别互不重叠，无其他扣减，限上年相关优选服务商保险
theorem reinsurance (g m r a : Nat) (h : a≤r) (k : m+r≤g) :
 premiumBase g m r a=(g-m-r)+a := by unfold premiumBase;omega

def pfml (shown due filed deadline : Nat) := (min shown due,max filed deadline)
-- https://www.mass.gov/regulations/830-CMR-175m81-administration-and-collection-of-paid-family-and-medical-leave-contributions
--% m830-224 | 830 CMR 175M.8.1(3)(a)–(c) | 自评金额和时间同时偏离申报表所示金额及提交时刻，恰在早报且高报 | 日期序号，法定期限为季末次月最后日，不推实收税额或免除补征
theorem earlyReturn (s d f t : Nat) :
 ((pfml s d f t).1≠s ∧ (pfml s d f t).2≠f) ↔ d<s ∧ f<t := by
 simp [pfml];omega

end MA.Commerce33
#print axioms MA.Commerce33.exactTenth
#print axioms MA.Commerce33.invoiceProof
#print axioms MA.Commerce33.timing
#print axioms MA.Commerce33.sharedAllowance
#print axioms MA.Commerce33.priceCliff
#print axioms MA.Commerce33.platformCross
#print axioms MA.Commerce33.silence
#print axioms MA.Commerce33.vehicle
#print axioms MA.Commerce33.envelopes
#print axioms MA.Commerce33.incidental
#print axioms MA.Commerce33.six
#print axioms MA.Commerce33.carrier
#print axioms MA.Commerce33.groupIncome
#print axioms MA.Commerce33.fixedClock
#print axioms MA.Commerce33.tradeFloor
#print axioms MA.Commerce33.localOption
#print axioms MA.Commerce33.fragment
#print axioms MA.Commerce33.partialYear
#print axioms MA.Commerce33.reinsurance
#print axioms MA.Commerce33.earlyReturn
