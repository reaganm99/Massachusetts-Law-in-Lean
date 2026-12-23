import Std
namespace MA.License49
/- GL 140. Numeric amounts in dollars unless explicitly in cents. -/
abbrev fee (localSet : Bool) (n : Nat) := n ≤ 100 ∧ (localSet = true ∨ n ≤ 25)
abbrev lodgFee (fixed : Bool) (n : Nat) := n ≤ 50 ∧ (fixed = true ∨ n = 0)
--@ 34065 34280 | 普通市由市议员签字，偶数席恰半签字仍达不到法定多数 | 排除专设委员会等情形，席位均在任，签字仅为必要条件
theorem evenCity (half signed : Nat) (majority : 2 * half < 2 * signed) :
    half + 1 ≤ signed := by omega
--@ 34280 34295 | 非豁免会所的十元上限严格低于旅店未另定费时上限 | 仅比较金额上限，不移植旅店申请条件
theorem clubFee (n : Nat) (club : n ≤ 10) : fee false n ∧ n < 25 :=
  ⟨⟨by omega,Or.inr (by omega)⟩,by omega⟩
--@ 34280 34300 | 地方已定标准时，两类金额上限测试仅在51至100美元分离 | 按整美元，只验州法上限，忽略地方更低额
theorem feeDifference (n : Nat) :
    (fee true n ∧ ¬lodgFee true n) ↔ 51 ≤ n ∧ n ≤ 100 := by
  simp [fee,lodgFee]
  omega
--@ 34280 34300 | 未另定费时旅店可收费区间不等于出租住宿许可的免费默认 | 各取25美元，仅比较金额门槛
theorem noOrdinance : fee false 25 ∧ ¬lodgFee false 25 := by decide
--@ 34295 34296 | 会所第三次处罚分支不能覆盖仍持酒类指定许可证的俱乐部 | 只测§21E末段排除，其他要件给定
theorem exemptClub (count : Nat) (alcohol : Bool) (h : alcohol = true) :
    ¬(count > 2 ∧ alcohol = false) := by simp [h]
--@ 34361 34376 | 未装备旅店凭完整方案获附条件批准时可仍不符合持续接待准备义务 | 厨房、客房均缺，明确区分批准与实际签发，排除酒牌拟制用途
theorem planOnly (plan approved ready beds : Bool)
    (granted : plan = true ∧ approved = true) (unfinished : ready = false ∧ beds = false) :
    (plan = true ∧ approved = true) ∧
    ¬(approved = true ∧ ready = true ∧ beds = true) ∧ ¬(ready = true ∧ beds = true) :=
  ⟨granted,by simp [unfinished.1],by simp [unfinished.2]⟩

/- Registry projections. Street and municipality are fixed. -/
abbrev publicFields (cert pii houseNo : Bool) := cert = true ∧ pii = false ∧ houseNo = false
--@ 13577 13578 13579 13580 | 传统住宿站点列出证号与运营者身份保密可并行，不能以保密为由漏列证号 | 假设DOR登记、证号本身非身份资料，4.03要求与4.04许可并读
theorem certPrivacy : publicFields true false false ∧ ¬publicFields false false false := by decide
--@ 13577 13579 34337 | 有门牌且无其他特定描述时，旅店执照地址格式不能原样复制到公开位置字段 | 同一已登记旅店，街名城市固定，此处只检验门牌
theorem incompatibleAddress (number : Bool) (license : number = true) :
    ¬ publicFields true false number := by simp [publicFields,license]
--@ 34337 34300 34331 | 同年一月签发时普通住宿许可和公共住宿许可到期月不同 | 按§23援引§4期限，排除建筑法典调整，不推同一场所双证
theorem expiry : (12 : Nat) - 4 = 8 ∧ (4 : Nat) ≠ 12 := by decide
--@ 13579 34305 | 两项24小时义务因起点不同可有一项逾时另一项恰好合规 | DOR更新早于登记命令，更新可行，整小时
theorem twoClocks (update order : Nat) (h : update < order) :
    update + 24 < order + 24 ∧ order + 24 - order ≤ 24 := by omega

abbrev house (outsiders : Nat) (included excluded : Bool) :=
  (4 ≤ outsiders ∨ included = true) ∧ excluded = false
abbrev kitchen (total area : Nat) (accepted : Bool) :=
  5 < total ∧ total < 20 ∧ area ≥ 150 ∧ accepted = true
abbrev register (area : Nat) (ordered : Bool) := ordered = true ∧ area < 400
--@ 34297 34298 | 四名亲属范围外住宿者与两名近亲可同时跨过两个不同的人数门槛 | 已采纳且设施及建筑规范满足，无定义排除
theorem differentCounts : house 4 false false ∧ kitchen (4+2) 150 true ∧
    ¬kitchen 4 150 true := by decide
--@ 34297 34298 | 即使符合厨房人数面积，受州机构监管的集体住所仍受定义排除 | 仅测试§22至31定义范围
theorem excludedHome (n area : Nat) :
    ¬(house n false true ∧ kitchen n area true) := by simp [house]
--@ 34297 34299 34298 | 四名非亲属的普通出租住宿可进入微波炉许可而不进入完整烹饪设施条款 | 当地未采纳§22A，不把采纳条件外推到§22B
theorem microwave : house 4 false false ∧ ¬kitchen 4 150 false := by decide
--@ 34298 34304 34305 | 受命登记的住宿单间同时触发登记与厨房数值条件恰为6至19人且150至399平方英尺 | 单间面积等于平均值，非餐室，采纳且设备合规，登记令已生效
theorem kitchenRecord (n area : Nat) :
    (kitchen n area true ∧ register area true) ↔
    (6 ≤ n ∧ n ≤ 19 ∧ 150 ≤ area ∧ area ≤ 399) := by
  simp [kitchen,register]
  omega
--@ 34304 34305 34309 | 受命者400平方英尺房间不满足§27面积条件仍须在登记处张贴通知 | 只排除该房间的面积触发，不免除设簿
theorem noticeSurvives (n : Nat) (large : n ≥ 400) :
    ∀ ordered : Bool, ordered = true → ordered = true ∧ ¬register n ordered := by
  intro ordered h
  exact ⟨h,fun r => (Nat.not_lt.mpr large) r.2⟩
--@ 34304 34306 | 五人同一团体可指定一人代填但不得以此使用虚假姓名 | 入住前，排除真名和日常使用名
theorem groupEntry (n : Nat) (five : n ≥ 5) (entered legal ordinary : Nat)
    (falseName : entered ≠ legal ∧ entered ≠ ordinary) :
    n ≥ 5 ∧ ¬(n ≥ 5 ∧ (entered = legal ∨ entered = ordinary)) :=
  ⟨five,by simp [falseName.1,falseName.2]⟩
--@ 34301 34304 34306 | 无证营业和违反§27的罚金额度均与§29虚名罚金区间分离 | 假设分别选择罚金，不合并处罚
theorem fineGap (a b : Nat) (major : 100 ≤ a ∧ a ≤ 500) (minor : 10 ≤ b ∧ b ≤ 25) :
    75 ≤ a-b ∧ a-b ≤ 490 := by omega
--@ 34306 34310 34290 | §29定罪落入转送区间却超出§21之前条款范围 | 条号范围测试，不决定其他再犯规则
theorem convictionScope : 22 ≤ (29 : Nat) ∧ (29 : Nat) ≤ 31 ∧ ¬(29 < (21 : Nat)) := by decide
--@ 34302 34304 | 警察查看登记簿不以许可机关提出场所检查请求为前提 | 已持旅店许可证并有登记簿，仅比较两条授权
theorem inspection (police requested : Bool) (officer : police = true) :
    (police = true ∧ ¬(police = true ∧ requested = true)) ↔ requested = false := by
  simp [officer]

abbrev publicHouse (pop lodgers cents : Nat) (inn : Bool) :=
  50000 < pop ∧ lodgers ≥ 10 ∧ cents ≤ 25 ∧ inn = false
abbrev codeRoute (rooms high : Nat) := rooms ≥ 8 ∨ high ≥ 10
--@ 34330 34297 | 十人各付25美分可同时满足两组定义，城市人口减一可只余普通定义 | 从50001人减至50000，均属非近亲，无排除，非旅店，按日
theorem populationEdge : publicHouse 50001 10 25 false ∧ house 10 false false ∧
    ¬publicHouse 50000 10 25 false := by decide
--@ 34330 34332 | 十名住宿者并不必然触发建筑规范分支，二层以上人数另算 | 七间房，二层以上九人与十人对比，其余消防要求保留
theorem upstairs : publicHouse 60000 10 0 false ∧ ¬codeRoute 7 9 ∧ codeRoute 7 10 := by decide
--@ 34332 34333 | 消防逃生分支适用的最大房间和高层人数合计为16且卫生证明仍独立要求 | 仅两维上界之和，非容纳人数，卫生证缺失
theorem fireRoute (rooms high : Nat) (other : ¬codeRoute rooms high) (health : Bool)
    (missing : health = false) : rooms + high ≤ 16 ∧ ¬health = true := by
  unfold codeRoute at other
  exact ⟨by omega,by simp [missing]⟩
abbrev revoke (sectionNo : Nat) := 35 ≤ sectionNo ∧ sectionNo ≤ 38
--@ 34331 34334 34335 34338 34336 | 拒绝登记簿查阅和拒绝法定官员进入均落入即时撤证与百元罚金范围，无证经营条本身在范围外 | 已成立违规，持证经营人，§39另有罚金上限
theorem policeViolations : revoke 37 ∧ revoke 38 ∧ ¬revoke 39 := by decide
--@ 34308 34331 | 普通许可听证三日预告不能直接作为公共住宿即时撤证的同日听证安排 | 比较独立程序，假定当天才送达，不认定优先顺序
theorem sameDay (event : Nat) : ¬event + 3 ≤ event := by omega

/- Hotel admission, property and settlement. -/
abbrev removal (payFailure onSiteCause violation desk doors : Bool) :=
  payFailure = true ∨ onSiteCause = true ∨
    (violation = true ∧ desk = true ∧ doors = true)
abbrev refuse (payFailure publicCause : Bool) := payFailure = true ∨ publicCause = true
--@ 34119 34120 34121 34390 | 付费短住旅店仅有双处张贴规则违反可支持移出，却不在§12C列明拒客事由内 | 旅客请求住宿，无欠付能力等事由，不断言§7当然处罚或两条冲突
theorem distinctPowers :
    removal false false true true true ∧ ¬refuse false false ∧
    ¬removal false false true true false := by decide
--@ 34120 34121 | 同时有预付款与损害押金时两项未用余额之和可超过百元 | 已移出，分别预付150及押100，各合理使用50和80，不重复扣款
theorem separateRefund : ((150 : Nat)-50) + (100-80) > 100 := by decide
--@ 34121 34122 | 监护人无卡而交足押金时损害与修缮期间租金损失可超过押金，不能由押金上限推出责任上限 | 未成年人过失导致两项已证实损失，仅测§12D触发和金额差
theorem guardian (repair lost deposit : Nat) (cash : 0 < deposit) (cap : deposit ≤ 100)
    (damage : 100 < repair + lost) : (False ∨ deposit > 0) ∧ 1 ≤ repair + lost - deposit :=
  ⟨Or.inr cash,by omega⟩
--@ 34066 34123 | 符合张贴前提的室内保险箱与普通随身物品的限额差最高为七百美元 | 非火灾、不可抗力或特约，分开比较符合各自范围的损失
theorem capSpread (loss : Nat) :
    min loss 1000 - min loss 300 ≤ 700 ∧
    (min loss 1000 - min loss 300 = 700 ↔ loss ≥ 1000) := by omega
--@ 34066 34078 34213 | 火灾已尽合理通常注意时，专门寄存的千元限额本身不能建立赔偿 | 不推定旅客过失，排除独立契约，仅检验§11过失必要条件
theorem fireCare (loss : Nat) (care guestFault : Bool) (adequate : care = true)
    (positive : 0 < loss) (noFault : guestFault = false) :
    0 < min loss 1000 ∧ guestFault = false ∧ ¬(care = false ∧ 0 < loss) :=
  ⟨by omega,noFault,by simp [adequate]⟩
--@ 34092 | 住宿诈骗金额从百元到百零一元，监禁上限升十二个月而罚金上限反降四百 | 已具备法定构成，排除普通餐饮分支，两种处罚择一
theorem fraudStep :
    let months := fun v : Nat => if v > 100 then 24 else 12
    let dollars := fun v : Nat => if v > 100 then 600 else 1000
    months 101 - months 100 = 12 ∧ dollars 100 - dollars 101 = 400 := by decide
--@ 34168 | 首次报纸公告与办公室张贴同日起算时，提前21至27天只够报纸首期门槛 | 已保管满六个月，另需连续三周刊登、挂号信及清单等
theorem saleLead (days : Nat) :
    (21 ≤ days ∧ ¬4 * 7 ≤ days) ↔ 21 ≤ days ∧ days ≤ 27 := by omega
--@ 34168 34185 34201 | 依法拍卖后无留置债权且及时证明所有权时可返余额为正恰在价款超过合理费用时 | 三年内，假设费用清单相同且不重复扣减，不裁断有留置情形的解释
theorem auctionReturn (sale costs : Nat) :
    0 < (sale-costs)-0 ↔ costs < sale := by omega
--@ 34185 | 先扣仓储拍卖费再抵留置债权，交州余额与合并扣除结果相等 | 非负金额，余额不足时取零
theorem lienBalance (sale cost lien : Nat) :
    sale - cost - lien = sale - (cost+lien) := by omega
--@ 34235 34281 34301 | 招牌遗漏与无照旅店经营的法定金额之差为80，后者等于出租住宿无证罚金下限 | 分情形比较，不合并制裁
theorem signDifference (fine : Nat) (lodging : 100 ≤ fine ∧ fine ≤ 500) :
    fine - 20 ≥ 100 - 20 ∧ 100 - (20 : Nat) = 80 := by omega

--@ 34297 34298 | 未达§22一般定义四人门槛却通过§22A总人数测试时必有至少三名二亲等内者 | 人数分组互斥且穷尽，不推定特殊纳入或排除，测试不等于许可
theorem relativesGap (outside family area : Nat) (few : outside < 4)
    (passes : kitchen (outside+family) area true) :
    3 ≤ family ∧ family ≤ 19 - outside := by
  unfold kitchen at passes
  omega
--@ 34330 34332 | 仅靠二层以上十人触发建筑规范分支且全楼仅十名住宿者时二层及以下没有住宿者 | 公共住宿定义成立，楼层人数无重复，全楼不到八间
theorem allHigh (pop rooms high low cents : Nat) (scope : publicHouse pop (high+low) cents false)
    (small : rooms < 8) (limit : high+low ≤ 10) (route : codeRoute rooms high) :
    low = 0 ∧ high = 10 ∧ cents ≤ 25 := by
  unfold publicHouse at scope
  unfold codeRoute at route
  omega
--@ 34168 34185 | 拍卖净额可能足以清偿全部留置债权但交州余额仍为零，恰在售价等于费用与债权总和时 | 售价至少覆盖费用，债权非负，费用已核定合理
theorem exactCoverage (sale cost lien : Nat) (expense : sale ≥ cost) :
    (sale - cost ≥ lien ∧ sale - cost - lien = 0) ↔ sale = cost + lien := by omega
end MA.License49
#print axioms MA.License49.evenCity
#print axioms MA.License49.clubFee
#print axioms MA.License49.feeDifference
#print axioms MA.License49.noOrdinance
#print axioms MA.License49.exemptClub
#print axioms MA.License49.planOnly
#print axioms MA.License49.certPrivacy
#print axioms MA.License49.incompatibleAddress
#print axioms MA.License49.expiry
#print axioms MA.License49.twoClocks
#print axioms MA.License49.differentCounts
#print axioms MA.License49.excludedHome
#print axioms MA.License49.microwave
#print axioms MA.License49.kitchenRecord
#print axioms MA.License49.noticeSurvives
#print axioms MA.License49.groupEntry
#print axioms MA.License49.fineGap
#print axioms MA.License49.convictionScope
#print axioms MA.License49.inspection
#print axioms MA.License49.populationEdge
#print axioms MA.License49.upstairs
#print axioms MA.License49.fireRoute
#print axioms MA.License49.policeViolations
#print axioms MA.License49.sameDay
#print axioms MA.License49.distinctPowers
#print axioms MA.License49.separateRefund
#print axioms MA.License49.guardian
#print axioms MA.License49.capSpread
#print axioms MA.License49.fireCare
#print axioms MA.License49.fraudStep
#print axioms MA.License49.saleLead
#print axioms MA.License49.auctionReturn
#print axioms MA.License49.lienBalance
#print axioms MA.License49.signDifference
#print axioms MA.License49.relativesGap
#print axioms MA.License49.allHigh
#print axioms MA.License49.exactCoverage
