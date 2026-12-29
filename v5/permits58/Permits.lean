import Std
namespace MA.Permits58

/- Chapter 140. Manufacture, use, licensure, and remedies are distinct layers. -/
def homeSize (ftWidth ftLength sqft : Nat) : Prop :=
  ftWidth ≥ 8 ∨ ftLength ≥ 40 ∨ sqft ≥ 320

def park (homes days : Nat) (fair dorm : Bool) : Prop :=
  homes ≥ 3 ∧ ¬ (fair = true ∧ days ≤ 10) ∧ dorm = false

--@ 34327 34316 | 两户之外第三座符合任一尺寸即越过三户线，展会人员十日内和高校缺宿舍安置保留 | §32Q仅A至P，固定国标、底盘、住宅连接用途、可运输等，宽长按运输状态，面积按架设后，展会主体和用途外给
theorem thirdUnit (w l a days : Nat) (fair dorm : Bool) :
    (park (if w ≥ 8 ∨ l ≥ 40 ∨ a ≥ 320 then 3 else 2) days fair dorm ↔
      homeSize w l a ∧ (fair = false ∨ days > 10) ∧ dorm = false) := by
  unfold homeSize park
  split <;> grind

--@ 34311 34315 34316 | 三座住宅的十一日合格展会用地落入社区，无证经营两日的逐日罚额超过单次无证汽车旅馆上限 | §§32A、E、F，固定同一业主兼经营者，汽车旅馆须为无旅店牌照的临时旅客住宿，逐日同一违反不叠加
theorem unlicensed (days : Nat) (h : 2 ≤ days) :
    park 3 11 true false ∧ ¬park 3 10 true false ∧
    (∀ motel, 10 ≤ motel ∧ motel ≤ 100 → motel < 100 * days) := by
  exact ⟨by unfold park; decide, by unfold park; decide, fun _ _ => by omega⟩

--@ 34312 34322 | 规则寄出提前六十日不保证申请日两部门均已收到六十日，居民副本另须提前三十日 | §32L(5)挂号回执和§32B申请证明，取同日寄出、两部门同日到，已提供签收副本且无不批准，不推沉默即批准
theorem receiptLag (effect delay filing residents : Nat) (early : effect ≥ 60)
    (copies : residents + 30 ≤ effect) (delivery : delay ≤ residents) :
    effect ≥ 60 ∧ residents + 30 ≤ effect ∧
      (¬ (filing ≥ delay + 60) ↔ filing < delay + 60) ∧
      (effect = 60 → filing = effect → (filing ≥ delay + 60 ↔ delay = 0)) := by
  omega

--@ 34312 34313 34321 | 部门认定污染并通知后不按期双重纠正须停或撤，地方卫生检查单独有通知听证的裁量路径，救济与复牌门槛分离 | §§32B、C、K，已发生污染和地方不卫生认定，水源禁用即时另办，复牌取已停牌者，不替代受害方高等法院上诉
theorem sanitation (days : Nat) (dep board hearing aggrieved compliant : Bool) :
    let cure := days ≤ 30 ∧ dep = true ∧ board = true
    let restore := dep = true ∧ board = true ∧ compliant = true
    let appeal := aggrieved = true
    (¬cure ∧ restore ↔ 30 < days ∧ restore) ∧
      (hearing = false → aggrieved = true → appeal ∧ ¬(hearing = true)) := by
  simp only
  grind

--@ 34318 34314 34312 | 设施未建成的附条件授予不等于发证，发证经营后规则只贴管理处也可满足位置要件，过期旧版本仍不行 | §§32H、B、D，固定计划、逐项估价、批准和守法，无撤销或暂停，当年内，显著位置及现场管理处
theorem conditionalPost (complete current gate office : Bool) :
    let issued := complete
    let posted := current && (gate || office)
    (issued && !posted = true ↔ complete = true ∧
      (current = false ∨ (gate = false ∧ office = false))) ∧
      (current = true → office = true → posted = true) := by
  simp
  grind

--@ 34317 34312 | 有效地方调高选择下，满月非豁免每户附加费最少六最多十二，与年证十元默认、五十封顶分离 | §§32G、B，按月全额，剔除军人税籍例外，清单次月五日前与解交十日前分别计含端点
theorem additionalCharge (homes rate annual filed deposited : Nat)
    (h : homes ≥ 9) (r : 6 ≤ rate ∧ rate ≤ 12) (cap : annual ≤ 50) :
    annual < rate * homes ∧
    (filed = deposited → (filed ≤ 5 ∧ deposited ≤ 10 ↔ deposited ≤ 5)) := by
  have bound := Nat.mul_le_mul r.1 h
  omega

--@ 34319 | 永久登记载体不排除按最后一次登记起至少一年保存的独立要求，罚则另需明知及故意 | §32I，固定登记义务和最后登记日，周年后只比较最短留存，未推销毁授权
theorem registerFault (elapsed : Nat) (know will : Bool) :
    let breach := elapsed < 12
    let penal := breach ∧ will = true ∧ know = true
    (breach ∧ ¬penal ↔ elapsed < 12 ∧ (know = false ∨ will = false)) ∧
    (elapsed = 12 → ¬breach) := by
  simp only
  grind

--@ 34320 34326 | 十五日告知与二十日未补救诉讼门槛相差五日另加递送时差，告知期外付清未必可诉 | §§32J、P，初次欠租，告知日期和寄出同日，排除重复违规，书面三十日等其他门槛另核，只核补救项
theorem cureGap (mail lag paid : Nat) :
    let received := mail + lag
    (received + 20) - (mail + 15) = lag + 5 ∧
    (paid = received + 19 → mail + 15 < paid ∧ ¬(received + 20 < paid)) := by
  omega

--@ 34320 | 非欠租单次违规若最后违规在通知之前，三十日通知与最后违规三十日内起诉两个计时窗无交集 | §32J假设通知开始即计且足三十日后才能起诉，不计持续或六个月内同一规则再犯，非断言司法解释
theorem singleViolation (last start : Nat) :
    (∃ filed : Nat, start + 30 ≤ filed ∧ filed ≤ last + 30) ↔ start ≤ last := by
  constructor
  · rintro ⟨filed,h⟩
    omega
  · exact fun h => ⟨start+30,by omega⟩

--@ 34323 34324 34325 | 合规买方遭拒报案后六个月内非欠租终止推定与一年内抗辩为两关，执行准入之诉裁判须两方送副本 | §§32M、N、O，非持证方所有住宅，固定合格家庭、适格机关报告及收受通知，取完整周年月内点，推定可反驳，仅N报复损害诉本身不生O义务
theorem buyerReport (notice action : Nat) (rent servedAG servedBoard : Bool)
    (ord : notice ≤ action) :
    let presumption := rent = false ∧ notice < 6
    let defence := presumption ∧ action < 12
    let copied := servedAG = true ∧ servedBoard = true
    (presumption ∧ ¬defence ↔ rent = false ∧ notice < 6 ∧ action ≥ 12) ∧
    (servedAG = true → (copied ↔ servedBoard = true)) ∧
    (action < 6 → rent = false → defence) := by
  simp only
  grind

--@ 34323 34322 34329 | 非经营者所有住宅的合规买家遭拒触发M及L第七项的不公平行为分类，独立制规权不因另一来源消失 | §§32M、L(7)、S，固定买卖或拟售，其他不合规与两条制规依据分别输入，双重分类不推双赔
theorem ruleSources (operator rules refused other housing general : Bool) :
    let m := !operator && rules && refused
    let broad := other || m
    (m || broad = broad) ∧
    ((housing || general) != general) = (housing && !general) ∧
    (other = false → operator = false → rules = true → broad = refused) := by
  simp
  grind

--@ 34324 | 报复成立时实际损害超过五个月租金则所有允许酌定额给同一最大值 | §32N只核损害，不含另付诉讼费与合理律师费，不从推定直接推出报复
theorem reprisal (rent actual picked : Nat) (range : rent ≤ picked ∧ picked ≤ 5*rent) :
    max picked actual = actual ∨ (rent ≤ max picked actual ∧ max picked actual ≤ 5*rent) := by
  omega

--@ 34326 34328 | 严格过半与至少百分之五十一在同分母下最早于五十一户分离，二十六户只过前一关 | §32P告知与§32R(b)(c)普通整区出售，同一人一户一租户业主均居住且有权受通知，书面表达并有同户批准证据，未及同等报价及交易时限
theorem majorityGap (yes total : Nat) :
    (2 * yes > total ∧ 100 * yes < 51 * total → total ≥ 51) ∧
    2*26 > 51 ∧ 100*26 < 51*51 ∧ 100*27 ≥ 51*51 := by
  omega

--@ 34328 | 代表资格和已住户表决分开计，提案四十五日、融资及交割各九十日的后两段锚在签约日及上一段期末 | §32R(c)，购买、无协议展期、需融资，假设表示资格与批准各自已核，交易等价和融资在先另给
theorem distinctClocks (sent signed offer loan closed : Nat)
    (h : sent ≤ offer ∧ offer ≤ signed ∧ signed ≤ loan ∧ loan ≤ closed) :
    (offer ≤ sent + 45 ∧ loan ≤ signed + 90 ∧ closed ≤ signed + 180) →
    closed ≤ sent + 225 + (signed - offer) := by
  omega

--@ 34328 | 实质等价要约一般超过三个月另起，原曾须通知的同买主超过六月才另起，两读差为三月以上六月以内 | §32R(d)，固定两次均须通知、无优先权排除项，历月周年整点，非不同要约
theorem renewedOffer (months : Nat) (same : Bool) :
    let renew := if same then months > 6 else months > 3
    ((months > 3 ∧ ¬renew) ↔ same = true ∧ 3 < months ∧ months ≤ 6) := by
  cases same <;> simp <;> omega

--@ 34322 34328 | 未要求且未发要约通知的交易一年内新业主作停用通知，四年门槛剔除一般两年至不足四年 | §§32L(8)、32R(f)，购买、合法善意停用、已过听证等要件、取周年前，合同更长限制另核
theorem newOwnerWarning (months : Nat) (required given early : Bool) :
    let extended := required = false ∧ given = false ∧ early = true
    (months ≥ 24 ∧ ¬ (if extended then months ≥ 48 else months ≥ 24)) ↔
      extended ∧ 24 ≤ months ∧ months < 48 := by
  dsimp only
  split <;> grind


--@ 34307 34269 | 旅店牌照须明载两组转引且发照时交摘要，餐饮牌照仅触发后者中的共同步骤 | §§3、19，仅核此两条，摘要由州秘书供给且在授权时交付
theorem innPacket (inn ownRefs penalRefs delivered : Bool) :
    let packet := delivered && (!inn || (ownRefs && penalRefs))
    (packet = true ∧ !(ownRefs && penalRefs) = true ↔
      delivered = true ∧ inn = false ∧ (ownRefs = false ∨ penalRefs = false)) := by
  simp
  grind

--@ 34389 | 供餐的持证旅店或餐饮人即使不参加自愿指定，职员海报和所有菜单提示仍缺一不可 | §6B(b)(f)(g)，指定申请另核全部配料表，仅审必要条件，不创设私诉
theorem allergy (serve poster menus program listOpen : Bool) :
    let floor := !serve || (poster && menus)
    let gate := floor && (!program || listOpen)
    (gate != floor) = (floor && program && !listOpen) ∧
      (serve = true → gate = true → poster = true ∧ menus = true) := by
  simp only
  grind

--@ 34413 34429 | 餐饮持证者季节停业本身不等于认定歇业，认定停止经营或设备缺失即触发撤证 | §§9、9A，主管意见作为独立事实，排除另行不当经营和第二次定罪
theorem season (seasonal ceased equip : Bool) :
    let mandatory := ceased || !equip
    ((mandatory || seasonal) != mandatory) =
      (seasonal && !ceased && equip) := by
  cases seasonal <;> cases ceased <;> cases equip <;> decide

--@ 34413 | 六月内第四次和第五次的不当经营罚金范围只在一万元交叠 | §9，通知和合理听证机会及证据具备，选择罚款，排除必须撤证路径
theorem offenceBands (fine : Nat) :
    (5000 ≤ fine ∧ fine ≤ 10000 ∧ fine ≥ 10000) ↔ fine = 10000 := by omega

--@ 34358 34294 | 接受本节的镇中主营茶饮兼售外带软饮，外带豁免不抹去茶馆执照门槛 | §§47、21D，另假设地方已实行软饮许可，非旅店、餐饮、药商或主营食品肉类，区分饮料类别与场所
theorem teaAndSoda (adopted tea takeaway : Bool) :
    let place := adopted && tea
    let drink := !takeaway
    ((place || drink) != drink) = (adopted && tea && takeaway) := by
  cases adopted <;> cases tea <;> cases takeaway <;> decide

--@ 34303 | 未实际发生行为也未必阻却定罪，登记证据中的面积严格小于四百 | §26仅对客房路径，固定实际主管、许可入住、知道意图及满足登记、卧具、不同日与对象等证据事实，不检验旧文合宪性或证明有罪
theorem roomEvidence (area : Nat) (actual knows : Bool) :
    let noAutomaticBar := actual || knows
    (area ≥ 400 → ¬area < 400) ∧
      (knows = true → noAutomaticBar = true) ∧
      (noAutomaticBar = true ∧ actual = false → knows = true) := by
  simp only
  grind

--@ 34360 34362 | 餐车占路费即使不超百元，非镇有道路缺沿线书面同意仍不能发证 | §§49、50，申请信誉与公众便利意见成立，另须不妨碍交通，未推出必须发证
theorem streetCart (fee : Nat) (town consent blocks : Bool) :
    let gate := fee ≤ 100 ∧ blocks = false ∧ (town = true ∨ consent = true)
    (fee ≤ 100 ∧ ¬gate ↔ fee ≤ 100 ∧
      (blocks = true ∨ (town = false ∧ consent = false))) := by
  simp only
  grind

--@ 34364 34365 34366 | 已获授权者应医生请求跨地为病人蒸浴无须第二许可，仍不能妨碍当地警察检查蒸浴场所 | §§51(b)、52、53，本地营业场所，固定原许可有效，排除其他许可例外及独立违法，罚金不超过百元
theorem localVisit (request second blocked localPolice : Bool) :
    let violation := !(second || request)
    let interference := blocked && localPolice
    (request = true → (violation || interference) = (blocked && localPolice)) ∧
    (request = false → second = false → violation = true) := by
  simp
  grind

--@ 34364 | 理发注册者的面部或头皮按摩例外不扩张至其他部位，保险相关停牌超过一年另限从业 | §51(a)(b)，仅此注册分支，未另持有效按摩证则不得履一般业务，未处理吊销
theorem massageScope (registered faceScalp licence : Bool) (months : Nat) :
    let gate := licence || (registered && faceScalp)
    (gate = true ∧ licence = false ↔ licence = false ∧ registered = true ∧ faceScalp = true) ∧
    (months > 12 ∧ gate = true → ¬(gate = true ∧ months ≤ 12)) := by
  simp
  grind

--@ 34367 34369 34370 | 逐地收购二手货仅买卖书币等例外不落本支，慈善团体的免收费不等于免证 | §§54–56，地方已实施许可，仅走二手货收购分支，无废金属或其他业务，不论事先合同
theorem collections (travels booksOnly charity licensed : Bool) :
    let required := travels && !booksOnly
    let feeDue := required && !charity
    let sanction := if required && !licensed then 20 else 0
    (sanction = 20 ∧ feeDue = false ↔
     travels = true ∧ booksOnly = false ∧ licensed = false ∧ charity = true) := by
  simp only
  grind

--@ 34371 | 靶场首次申请需先交核定保证金，通常二十元的原证费上限不能代替五千元保证金额度 | §56A，仅公众目标射击场所，金额核定、担保人认可等外给，不比较续期条文歧义
theorem gallery (amount fee : Nat) (before : Bool) :
    let original := amount ≤ 5000 ∧ before = true ∧ fee ≤ 20
    (original → amount + fee ≤ 5020) ∧
      (before = true → amount = 4999 → fee = 21 → amount + fee ≤ 5020 ∧ ¬original) := by
  dsimp only
  grind

def siteTests (shared scrap industry commerce : Bool) :=
  (shared || (scrap && industry), shared || (scrap && (industry || commerce)))

--@ 34368 34375 | 两种旧车场许可的纯废料回收地点相比，仅商业而非工业且无共同通道时分离 | §§54A、59A，分别固定相应经营定义，建筑物内、铁路码头、距离和遮挡合为共同通道并锁定相同，非认定只需一证
theorem commercialGap (shared scrap industry commerce : Bool) :
    let gates := siteTests shared scrap industry commerce
    ((gates.1 != gates.2) = (scrap && commerce && !industry && !shared)) ∧
      (gates.1 = true → gates.2 = true) := by
  cases shared <;> cases scrap <;> cases industry <;> cases commerce <;> decide

--@ 34368 34375 | 遮挡路径的围栏高度至少六英尺与转交副本三工作日不可互抵，距离另走严格大于 | 两条(c)，排除建筑、纯回收、天然物，假设符合其他审批与不可见性要求，距离均按相应各类最近处
theorem fence (major state site height days : Nat) :
    let distant := major > 1000 ∧ state > 600 ∧ site > 300
    let screened := height ≥ 6 ∧ days ≤ 3
    (major = 1000 → (distant ∨ screened ↔ height ≥ 6 ∧ days ≤ 3)) ∧
      (major = 1001 → state = 601 → site = 301 → distant ∨ screened) := by
  omega

--@ 34372 34386 | 以融资为主营而附带收售者与租车附带向公众出售者不同，无证牵涉后者第二次定罪即通知检察长 | §§57、68，取互斥主体，排除拍卖和其他主营，历次均属§68
theorem leaseDealer (rental publicSale licensed : Bool) (prior : Nat) :
    let requires := rental && publicSale
    let violation := requires && !licensed
    (violation = true ∧ prior + 1 ≥ 2 ↔
      rental = true ∧ publicSale = true ∧ licensed = false ∧ prior ≥ 1) := by
  simp
  grind

--@ 34373 34374 | 二类车商同一担保二万五千为累计上限，两案分别达标仍可合计超额，修理能力及营业场所独立 | §§58(c)、59，单名称单市，同一承保期事故、终局判决与起诉时限均达，授权抵押替代未用
theorem dealerBond (left right : Nat) (repair location surety : Bool)
    (h : left ≤ 25000 ∧ right ≤ 25000) :
    let gate := repair && location && surety
    (gate = true → repair = true ∧ location = true) ∧
    (25000 < left+right ↔ right > 25000-left) ∧ 20000 + 6000 > 25000 := by
  simp
  grind

--@ 34374 | 三类车商初证听证七日邻地通知，波士顿外才有续证豁免，拒证后十日上诉另计 | §59，只审初证与续证程序、受损者拒证后本县高院救济时间，不推自动撤销
theorem classThree (days appeal : Nat) (boston waived : Bool) :
    let original := days ≥ 7
    let maySkip := boston = false ∧ waived = true
    ((original ∨ maySkip) ∧ ¬original ↔ days < 7 ∧ maySkip) ∧
      (days = 6 → appeal = 10 → ¬original ∧ appeal ≤ 10) := by
  dsimp only
  grind

--@ 34379 34377 34387 | 经准电子记录不必重复建档，近七日与现场同时满足才中批量打印支路，仍可单独指定，合规制规违反无另罚才用兜底 | §§62、60、69，固定曾交易且均被要求提供，电子格式核准，打印要求与重复维护分开
theorem printout (age : Nat) (onSite specific missed special : Bool) :
    let batch := onSite = true ∧ age ≤ 7
    let breach := (specific = true ∨ batch) ∧ missed = true
    let residual := breach ∧ special = false
    (age > 7 → (residual ↔ specific = true ∧ missed = true ∧ special = false)) ∧
      (special = true → ¬residual) := by
  dsimp only
  grind

--@ 34383 34384 34387 | 有权检查旧车账册时，负责人拒绝与任何人故意阻挠分别触发专条，兜底五百不接替二百上限 | §§66–67、69，限授权检查，其他指同一行为无另罚路径，排除宪法争议，仅比较罚金
theorem dealerInspection (empowered manager refuse willInterfere otherBreach : Bool) (fine : Nat) :
    let specific := empowered && ((manager && refuse) || willInterfere)
    let breach := specific || otherBreach
    let residual := breach && !specific
    let within := if specific then fine ≤ 200 else residual = true ∧ fine ≤ 500
    (specific = true → residual = false) ∧
    (manager = false → specific = (empowered && willInterfere)) ∧
    (200 < fine → fine ≤ 500 → (within ↔ otherBreach = true ∧ specific = false)) := by
  dsimp only
  grind

--@ 34385 28258 | 报废接收后十日内交回产权文件还须维护注销记录，通知后停撤与书面同意再发证相分离 | §67A、c.90D §20E(a)，固定§54或59持证、实际为报废接收，登记官通知属裁量，再发证另有条件
theorem scrapTitle (days : Nat) (ledger notified written : Bool) :
    let breach := days > 10 ∨ ledger = false
    let suspend := breach ∧ notified = true
    (suspend ∧ ¬(written = true) ↔
      (days > 10 ∨ ledger = false) ∧ notified = true ∧ written = false) ∧
      (days = 10 → ledger = false → breach) := by
  dsimp only
  grind

--@ 34430 34432 34437 | 存放拆解车件场落入废车场继而旧物场，千英尺内可见、无工业等例外才形成违反及妨害禁令申请基础 | c.140B §§1、2、7，固定营业场所，排除垃圾场和其他废物，距离取明显内外点，仅限本违反
theorem corridor (parts within visible zoned actualIndustry : Bool) :
    let graveyard := parts
    let junkyard := graveyard
    let nuisance := junkyard && within && !( !visible || zoned || actualIndustry )
    (nuisance = true ↔ parts = true ∧ within = true ∧ visible = true ∧
      zoned = false ∧ actualIndustry = false) := by
  simp
  grind

--@ 34433 34434 | 遮挡材料可受规制但不等于允许为迁址取地，地形不容或经济不可行与为遮挡本身取地的最佳利益分列 | c.140B §§3、4，限定章内屏障的材料规则，假设必要土地已界定，分支只核授权门槛不推征收，费用限核准
theorem screenLand (required material terrain cost best : Bool) :
    let regulated := required && material
    let relocation := terrain || cost
    let shielding := best
    ((regulated && !relocation) = true ↔
      required=true ∧ material=true ∧ terrain=false ∧ cost=false) ∧
      ((relocation != shielding)=true ↔
        ((terrain=true ∨ cost=true) ∧ best=false) ∨
        (terrain=false ∧ cost=false ∧ best=true)) := by
  dsimp only
  grind

--@ 34435 34436 34438 | 旧物检查拒入专设罚金上限二百不适用一般首犯罚则，非负责人仍可因故意阻挠受罚 | c.140B §§5、6、8，§54或59持证、州授权代理检查§2、排除并违c.140 §68
theorem junkEntry (keeper refused deliberate : Bool) (fine : Nat) :
    let specific := (keeper && refused) || deliberate
    (keeper = false → specific = deliberate) ∧
      (fine > 100 → fine ≤ 200 → ¬(50 ≤ fine ∧ fine ≤ 100) ∧ fine ≤ 200) := by
  simp
  grind

--@ 34438 34386 34387 | 同时违反旧物场章与车辆无证经营时转用§68，二百至一千与前章单独首犯五十至一百无交集，§69亦不叠 | c.140B §8末句，c.140 §§68、69，只比较选择罚金的定罪路径
theorem penaltyPriority (fine : Nat) (joint : Bool) :
    let band := if joint then 200 ≤ fine ∧ fine ≤ 1000 else 50 ≤ fine ∧ fine ≤ 100
    (band → (joint = true ↔ fine ≥ 200)) ∧
      (band → joint = true → ¬ (50 ≤ fine ∧ fine ≤ 100)) := by
  cases joint <;> simp <;> omega

--@ 34439 34431 | 相邻干线废场的联邦协议履行授权与既有道路经费用途授权互不替代 | c.140B §§9、10，分别核Title23协议及章与联邦美化目的，资金已属条列道路类别，不推必须支出
theorem agreement (adjacent federal project funds : Bool) :
    let implement := adjacent && federal
    let spend := project && funds
    ((implement && spend) != implement) = (implement && (!project || !funds)) ∧
      (funds = false → implement = true → spend = false) := by
  simp
  grind


/- Ordinary proposed sale with continued use. Model the notice threshold, not the sale itself. -/
def statutoryNotice (requests total : Nat) := 2 * requests > total
def guideNotice (requests total : Nat) := 100 * requests ≥ 51 * total
def roundedNotice (requests total : Nat) := 200 * requests ≥ 101 * total

--@ 34326 34328 | 指南的百分之五十一即使按最接近整数百分比且半数进位解释，仍最早在一百零一户中的五十一份书面请求漏掉严格过半 | §§32P、32R(b)，普通整区继续经营出售，住户、居住租户和业主一人一户同分母，无团体追加，指南p41第3项为外部比较
theorem roundedGap (n k : Nat) (hn : 0 < n) (hk : k ≤ n) :
    (guideNotice k n → roundedNotice k n) ∧
    (roundedNotice k n → statutoryNotice k n) ∧
    (statutoryNotice k n ∧ ¬roundedNotice k n → 101 ≤ n) ∧
    statutoryNotice 51 101 ∧ ¬roundedNotice 51 101 ∧ ¬guideNotice 51 101 ∧
    roundedNotice 26 51 ∧ ¬guideNotice 26 51 := by
  unfold statutoryNotice guideNotice roundedNotice
  omega

--@ 34326 34328 | 一百零一户固定任意至多四十九户的书面选择，是否过通知门槛两结果在法规与指南精确读法都可实现 | §§32P、32R(b)，计数等价于任意指定子集，剩余各户书面选择自由，只核触发不核实际寄送
theorem partialNotice (fixed sign : Nat) (small : fixed ≤ 49) (valid : sign ≤ fixed) :
    (∃ more : Nat, more ≤ 101 - fixed ∧
      statutoryNotice (sign+more) 101 ∧ guideNotice (sign+more) 101) ∧
    (∃ more : Nat, more ≤ 101 - fixed ∧
      ¬statutoryNotice (sign+more) 101 ∧ ¬guideNotice (sign+more) 101) := by
  unfold statutoryNotice guideNotice
  exact ⟨⟨101-fixed,by omega⟩,⟨0,by omega⟩⟩

--@ 34326 34328 | 固定五十户时只有全部未请求才使触发可能性分离，不触发则始终可实现 | §§32P、32R(b)，总计一百零一户，未固定五十一户逐人可选，指南精确阈值，不主张机关真实行为
theorem boundaryNotice (sign : Nat) (valid : sign ≤ 50) :
    (∃ more : Nat, more ≤ 51 ∧ statutoryNotice (sign+more) 101) ∧
    ((∃ more : Nat, more ≤ 51 ∧ guideNotice (sign+more) 101) ↔ sign > 0) ∧
    ¬statutoryNotice sign 101 ∧ ¬guideNotice sign 101 := by
  unfold statutoryNotice guideNotice
  refine ⟨⟨51, by omega⟩, ⟨?_, fun h => ⟨51, by omega⟩⟩, by omega, by omega⟩
  rintro ⟨m,h⟩
  omega

--@ 34326 34328 | 五十一份请求过一百零一名租户书面比例但两项优先购买百分比均未过，另有一户批准也只补后一关 | §§32P、32R(b)(c)，同一人一户分别作为居住租户、有权受通知的居住业主及已住户，团体代表数及同意户数独立给定
theorem separateDenominators :
    statutoryNotice 51 101 ∧
    ¬(100 * 51 ≥ 51 * 101) ∧ 100 * 52 ≥ 51 * 101 ∧
    ¬(100 * 51 ≥ 51 * 101 ∧ 100 * 52 ≥ 51 * 101) := by
  unfold statutoryNotice
  decide

--@ 34326 34328 | 对一百零一户任意既有请求数量限制，指南精确阈值替换不影响通知结果恰在恰好五十一份请求不可能时 | §§32P、32R(b)，固定合格普通交易及同分母，背景为给定数量的可实现性，不比较购买权
theorem noticeInert (possible : Nat → Prop) :
    (∀ k, k ≤ 101 → possible k → (statutoryNotice k 101 ↔ guideNotice k 101)) ↔
      ¬possible 51 := by
  unfold statutoryNotice guideNotice
  constructor
  · intro h hp
    have hh := h 51 (by decide) hp
    omega
  · intro hn k hk hp
    have diff : k ≠ 51 := by intro e; exact hn (e ▸ hp)
    omega


/- Licensed pawnbrokers, other deposit lenders, and small-loan companies. -/
--@ 34391 34284 34285 34286 | 地方已采行的非波士顿典当许可四月预发不表示当月生效，迁址无同意则不覆盖 | §§70、202–204，固定书记签字交付前登记、五月一日生效的预发选择、有效期内无撤销
theorem futurePawn (permitted dateOK samePlace removal : Bool) :
    let protects := permitted && dateOK && (samePlace || removal)
    (protects = true ∧ samePlace = false ↔
      permitted = true ∧ dateOK = true ∧ samePlace = false ∧ removal = true) ∧
      (permitted = false → protects = false) := by
  simp
  grind

--@ 34287 34396 | 典当撤照记入案面不同于书面通知，两种送交通道任一到达后继续营业落入撤照后分支 | §§205、75，仅核通知后营业，固定已撤销、指定处留置或当面送交即获通知，其他无证路径另核
theorem revocationEntry (marked hand left operates : Bool) :
    let received := hand || left
    let afterNotice := received && operates
    let clerkDone := marked && received
    (afterNotice && !clerkDone) = (operates && received && !marked) := by
  cases marked <;> simp [Bool.and_comm] <;> grind

--@ 34392 34393 | 个人服装按非易腐，留存满四月且拍卖前至少十日挂号通知，利率超限独立生罚 | §§71、72，固定未赎、超二十五元、届满后公开拍卖、已按地址寄发，地方已定对应上限
theorem apparel (months days rate cap : Nat) :
    let durable := months ≥ 4 ∧ days ≥ 10
    let perishable := months ≥ 1
    let apparelViolation := ¬durable ∨ rate > cap
    (perishable ∧ rate ≤ cap ∧ apparelViolation ↔
     months ≥ 1 ∧ rate ≤ cap ∧ (months < 4 ∨ days < 10)) := by
  omega

--@ 34392 | 未赎公开拍卖所得超过债额和通知拍卖费合计才有正余额供权利人请求 | §71，费用及债额外给，不审其他抵销
theorem surplus (sold debt cost : Nat) :
    sold - debt - cost > 0 ↔ sold > debt + cost := by omega

--@ 34397 34398 34284 | 任一城市或万人以上镇质物交付且非证券才落入本支，证费百元封顶与三百元两保证人非通用两元下限 | §§76、77、202，固定个人财产质借、地方定费、核准担保人、不处理其他许可路径
theorem pawnThreshold (people price bond sureties : Nat) (city deposit securities : Bool) :
    let scope := (city = true ∨ people ≥ 10000) ∧ deposit = true ∧ securities = false
    let paid := price ≤ 100 ∧ bond = 300 ∧ sureties = 2
    (scope ∧ people < 10000 ↔ city = true ∧ people < 10000 ∧ deposit = true ∧ securities = false) ∧
    (paid → bond + price ≤ 400) ∧
    (price = 1 → bond = 300 → (paid ↔ sureties = 2 ∧ ¬(price ≥ 2))) := by
  dsimp only
  grind

--@ 34399 34393 34404 | 同一已定典当利率在两条禁超规则作用域交会时，选择罚金的两许可区间交集仅五十 | §§72、78、82，§76存物范围内且两支均适用，罚金非必选，不断言叠罚或刑事竞合结论
theorem pawnInterest (rate maximum fine : Nat) :
    (rate > maximum ∧ fine ≤ 50 ∧ 50 ≤ fine ∧ fine ≤ 300 ↔
      rate > maximum ∧ fine = 50) := by omega

--@ 34400 34402 34405 | 典当物发现被盗，缺照片即使已给免费签据也可能触发贷款损失，反之只向签据收费不单独触发该项 | §§79、80、82A，固定借款登记与周报完备、签据其余齐备、已发生损失
theorem stolenArticle (photo fee stolen : Bool) :
    let bookBreach := !photo
    let reclaim := stolen && bookBreach
    let violation := bookBreach || fee
    (stolen = true → ((violation && !reclaim) = (photo && fee))) ∧
    (stolen = true → photo = false → reclaim = true) := by
  simp
  grind

--@ 34394 34395 34403 | 官员查验典当物和书册与获书面授权者在合理时间仅查账本的权限不同 | §§73、74、81，固定营业处，州警或仅由市长书面授权且出示者，排除其他身份和故意妨碍，假定检查合法
theorem pawnBook (stateOfficer mayorAgent reasonable refusedItem : Bool) :
    let mayBook := stateOfficer || (mayorAgent && reasonable)
    let penalty74 := stateOfficer && refusedItem
    ((mayBook && !stateOfficer) = true ↔ mayorAgent = true ∧
      reasonable = true ∧ stateOfficer = false) ∧
      (stateOfficer = false → penalty74 = false) := by
  simp
  grind

--@ 34406 34407 | 工具出售或出质人错签地址与典当人明知错写或明知放任错签独立，后者二犯另撤照禁业一年 | §§83、84，适用工具、持证典当人，未引入其他责任，prior指同类既往一次或零
theorem toolRegister (signedWrong wroteWrong knew : Bool) (prior : Nat) (h : prior ≤ 1) :
    let broker := knew && (wroteWrong || signedWrong)
    let firstFine := if broker = true ∧ prior = 0 then 100 else 0
    let barMonths := if broker = true ∧ prior = 1 then 12 else 0
    (broker = true ↔ firstFine + barMonths > 0) ∧
      (signedWrong = true → knew = false → broker = false) ∧
      (barMonths > 0 → firstFine = 0) := by
  dsimp only
  grind

--@ 34408 34409 34402 | 同一寄存抵押事实由持证典当人办理时退出普通对号票路径，但仍有典当签据的及时无费要求 | §§85、86、80，固定符合§76地点、物品、行业且无其他例外，只比相应凭据的必要条件
theorem ticketNumber (licensed timely free : Bool) (entry receipt : Nat) :
    let regular := licensed = false → entry = receipt
    let pawn := licensed = true → timely = true ∧ free = true
    (entry ≠ receipt → (regular ∧ pawn ↔ licensed = true ∧ timely = true ∧ free = true)) := by
  dsimp only
  grind

--@ 34410 34411 34412 | 合格书面授权者出示后查见疑赃并给书面令，六十日内仅原官书面撤回才提前结束该保管，故意违反另罚 | §§87–89，§86非典当寄存，固定疑赃、已书面通知，elapsed按完整日，排除其他拒检
theorem holdOrder (elapsed : Nat) (same written returned intentional : Bool) :
    let hold := elapsed < 60 ∧ ¬(same = true ∧ written = true)
    let penalty := hold ∧ returned = true ∧ intentional = true
    (penalty ↔ elapsed < 60 ∧ (same = false ∨ written = false) ∧
      returned = true ∧ intentional = true) ∧
      (elapsed = 60 → ¬hold) := by
  dsimp only
  grind

--@ 34414 34423 34067 | 对持证公司原排除的一千五百以内贷款，双重上限空缺才对超过三百而不到一千者恢复§90 | §§90、95、100，实际留存整数美元、约定年率超六、排除c.168 §37，仅作无上限反事实
theorem fallback (retained : Nat) (board statutory : Bool) (h : retained ≤ 1500) :
    let absent := !(board || statutory)
    let restored := absent = true ∧ retained > 300 ∧ retained < 1000
    (restored ↔ board = false ∧ statutory = false ∧ 301 ≤ retained ∧ retained ≤ 999) ∧
      (restored → retained ≤ 1500) := by
  dsimp only
  grind

--@ 34414 34420 34422 | 非豁免小额质贷提前清偿的六个月利息下限、十八封顶和五元费用上限，利害关系人清偿后经请求仍拒还涉及侵权 | §§90、91、94，实借八百、整年率百分数、六个月内清偿、未逾期、无既付，损害与因果另证
theorem earlyPledge (rate cost tender : Nat) (interest demand refused : Bool)
    (above : rate > 6) :
    let due := 800 + 4 * min rate 18 + min cost 5
    let failure := interest = true ∧ tender ≥ due ∧ demand = true ∧ refused = true
    (due ≤ 877) ∧
      (rate ≥ 18 → cost ≥ 5 → (failure ↔
        interest = true ∧ tender ≥ 877 ∧ demand = true ∧ refused = true)) ∧
      (828 ≤ due) := by
  dsimp only
  grind

def mortgageRule (value homes amount : Nat) (occupied : Bool) : Prop :=
  value ≤ 40000 ∧ homes ≤ 6 ∧ amount > 1500 ∧ occupied = true

--@ 34415 34424 | 同笔其他条件符合六千美元以内个人小贷的贷款，在合格自住抵押门触发时退出§96 | §§90A、96，按法定评估值、户容量及发放时合格居住，实收无旧债、利费超十二，排除另有豁免
theorem occupiedMortgage (value homes amount : Nat) (occupied : Bool)
    (h : amount ≤ 6000) :
    let small := amount ≤ 6000 ∧ ¬mortgageRule value homes amount occupied
    (¬small ↔ value ≤ 40000 ∧ homes ≤ 6 ∧ 1500 < amount ∧ occupied = true) ∧
    (amount = 1500 → small) := by
  simp only [mortgageRule]
  grind

--@ 34415 34419 | 连续违约满六个月后的月息上限由一百五十降为一百基点，差异精确落在左开右闭区间 | §§90A、E，固定合格封闭式抵押、无其他费、按月初未付余额，无其他法优先，处罚另审
theorem defaultMonths (bps elapsed : Nat) :
    let cap := if elapsed ≥ 6 then 100 else 150
    (bps ≤ 150 ∧ bps > cap ↔ elapsed ≥ 6 ∧ 100 < bps ∧ bps ≤ 150) := by
  dsimp only
  split <;> omega

--@ 34416 34417 | 注册信索票据十五日与止赎前提前十五日送函方向相反，收据经注册信书面索取仍遭拒才另丧失利息 | §§90B、90C，固定已付款、适格请求且无c.140D冲突，只比较在期当日的权利暂停与利息后果，后续补办另核
theorem receiptRemedies (copyAfter prior : Nat) (registered refused : Bool) :
    let compliant := copyAfter ≤ 15 ∧ prior ≥ 15
    let forfeited := registered = true ∧ refused = true
    ((copyAfter = prior ∧ compliant) ↔ copyAfter = 15 ∧ prior = 15) ∧
      (registered = false → refused = true → ¬forfeited) := by
  dsimp only
  grind

--@ 34415 34418 | 违反住房抵押上限的专门清偿以实际借得本金计年十八，范围门槛却把既欠债一起计算 | §§90A、D，实得一千五、同贷方有既欠、整年清偿、无中间支付或其他抗辩，利息按简单年额
theorem aggregateDebt (earlier : Nat) (h : earlier > 0) :
    mortgageRule 40000 6 (1500 + earlier) true ∧
    1500*118 = 1770*100 ∧ 1770*100 < (1500+earlier)*118 := by
  unfold mortgageRule
  exact ⟨⟨by decide,by decide,by omega,rfl⟩,by decide,by omega⟩

--@ 34079 34424 | 六千实际留存、全年利费超十二的两笔推定营业与无证营业借据当然无效须分步核实 | §§96、110，固定普通个人贷款、无其他例外、同一被告计数，证据非终局，营业独立外给
theorem loanBusiness (net annual count : Nat) (business licensed : Bool) :
    let terms := net ≤ 6000 ∧ annual > 1200
    let evidence := count ≥ 2 ∧ terms
    let void := terms ∧ business = true ∧ licensed = false
    (evidence ∧ ¬void ↔ evidence ∧ (business = false ∨ licensed = true)) ∧
      (net = 6000 → annual = 1201 → business = true → licensed = false → count = 1 → void ∧ ¬evidence) := by
  dsimp only
  grind

--@ 34079 34071 34067 | 同一超上限且须许可的小贷，无证支当然无效，持证违反§100支需借款人申请且法院有裁量 | §§103、110，固定实质营业及真实超限，非豁免，仅比较无效结果，未审独立刑责
theorem nullity (licensed petition grants : Bool) :
    let automatic := !licensed
    let equitable := licensed && petition && grants
    ((automatic || equitable) != true) = (licensed && (!petition || !grants)) ∧
      (automatic && equitable) = false := by
  cases licensed <;> cases petition <;> cases grants <;> decide

--@ 34067 34074 34071 | 重设上限最早在寄发通知六十日后且不溯及既贷，超限已付款人两年内诉权不受行政投诉阻断 | §§100、103、106，以适用上限外给、无争议时点的月数判断、诉讼索回违法额和两倍法定费用，不推已判
theorem priorRate (made effective oldCap newCap charge months : Nat) (complaint : Bool)
    (notice : effective ≥ 60) (early : made < 60) :
    let cap := if made < effective then oldCap else newCap
    let timely := charge > cap ∧ months < 24
    (timely ↔ charge > oldCap ∧ months < 24) ∧
    (timely ∧ complaint = true → charge > oldCap) := by
  dsimp only
  split <;> omega

--@ 34069 34070 34072 | 分址执照与迁址先批、地址变更即报并列，豁免送达代理不免原始宣誓及地址公示要求 | §§101、102、104，非多州变通系统，十月一日起一年内，一个址一份有效并公示证，迁址申请费等另给
theorem offices (places posted : Nat) (sworn prior changeFiled excused agent : Bool) :
    let valid := posted ≥ places ∧ sworn = true ∧ prior = true ∧ changeFiled = true ∧
      (excused = true ∨ agent = true)
    (excused = true → (valid ↔ posted ≥ places ∧ sworn = true ∧ prior = true ∧ changeFiled = true)) ∧
      (posted < places → ¬valid) := by
  dsimp only
  grind

--@ 34425 34428 | 持证贷方证券公开广告另需许可，已获许可仍可能违反合法传唤义务 | §§96A、99，固定章内证券、适格有效传唤、无独立妨碍，仅比较无正当理由拒绝作证和广告
theorem securitiesInquiry (publicAd permit refused good : Bool) :
    let adBreach := publicAd && !permit
    let summonsBreach := refused && !good
    ((summonsBreach && !adBreach) = true ↔ refused = true ∧ good = false ∧
      (publicAd = false ∨ permit = true)) := by
  simp
  grind

--@ 34426 34427 34082 | 年报副本收件满三年后可奉令处置，与许可人保存业务原件及十五日补正不同 | §§97、98、113，已通知补正，整数逾期日每日五十，正当且非故意疏忽例外，监管人收件后完整年
theorem reporting (days years : Nat) (good wilful ordered : Bool) :
    let fine := if good && !wilful then 0 else 50 * (days - 15)
    let dispose := years ≥ 3 ∧ ordered = true
    (fine > 0 ↔ days > 15 ∧ (good = false ∨ wilful = true)) ∧
    (dispose → years ≥ 3) ∧ (days = 16 → good = false → fine = 50) := by
  dsimp only
  grind

--@ 34083 34427 34081 | 专章公司与单一雇主职工且仅向成员放款的互助团体免领牌仍须受监督年报，警察执行指示范围止于113 | §§114、98、112，固定普通个人贷款且无其他豁免，执行对象仅比较98与114两条
theorem charter (special oneEmployer members : Bool) :
    let exemptSupervised := special || (oneEmployer && members)
    let reporting := exemptSupervised
    (reporting = true ∧ special = false ↔ special = false ∧ oneEmployer = true ∧ members = true) ∧
    (96 ≤ 98 ∧ 98 ≤ 113 ∧ ¬(114 ≤ 113)) := by
  simp
  grind

--@ 34075 34076 | 工资让与需实额期限利率费用四项，未来垫款担保在足额清偿后另看书面请求和后续垫付 | §§107–108，固定真实有费用、付款或提存者有权、让与及担保分别存在，未把准确记载推成充分有效
theorem securityRelease (accurate term rate expense future request advanced : Bool) :
    let wage := accurate && term && rate && expense
    let mustRelease := !future || (request && !advanced)
    (accurate = true → term = true → rate = true → wage = expense) ∧
      (mustRelease = false ↔ future = true ∧ (request = false ∨ advanced = true)) := by
  simp
  grind

--@ 34077 34071 34417 | 普通小贷当场收据无须请求并须列已付前款，住房抵押收据须请求并区分本息 | §§109、103与90C分场景比较，给定日期、本次金额、签字、贷款标识齐全，不断言同笔同时适用
theorem receipts (requested delivered previous splitAmount : Bool) :
    let small := delivered && previous
    let mortgage := !requested || (delivered && splitAmount)
    ((mortgage && !small) = true ↔
      (requested = false ∨ (delivered = true ∧ splitAmount = true)) ∧
      (delivered = false ∨ previous = false)) ∧
    (requested = false → delivered = false → small = false ∧ mortgage = true) := by
  simp
  grind

--@ 34080 34067 | 无另约的百分之六年率与到期满一年后十二或原票较低者不同，原为六时两计相同 | §§111、100，保留c.107 §3无其他法率情形，与另有原票利率情形作数值对照，非为所有贷款设十二
theorem defaultRate (note : Nat) :
    (min note 1200 = 600 ↔ note = 600) ∧
    (min note 1200 < 600 ↔ note < 600) := by omega

--@ 34084 34067 | §114A特定机构的小贷分段有一段超过参照额，只要整体不超仍过综合门槛 | §§100、114A，封闭式六千以内、排除展期违约延期费用，比较同余额时段可计金额，不判联邦优先
theorem composite (left right lCap rCap : Nat) (high : left > lCap) :
    (left + right ≤ lCap + rCap ↔
      right ≤ rCap ∧ left - lCap ≤ rCap - right) := by omega

--@ 34085 | 循环计划逾期十五日与提前三十日通知共同满足才开收费门，余额百元起十美元封顶 | §114B未付全、变更通知已寄且合格，整数美元余额按角计，排除其他法限制，非必须收
theorem delinquency (late notice dollars : Nat) :
    let charge := if late > 15 ∧ notice ≥ 30 then min dollars 100 else 0
    (charge = 100 ↔ late ≥ 16 ∧ notice ≥ 30 ∧ dollars ≥ 100) ∧
    (late = 15 → charge = 0) := by
  dsimp only
  split <;> omega

--@ 34086 | 年费须前一期账单披露，该期外年中取消按三分之二的剩余比例退，半期恰为原费三分之一 | §114C，合格持卡人与发卡人，年费以六的倍数、按剩余半年折算，预告期内无罚金另核
theorem cardRefund (k priorCycle charged : Nat) :
    (priorCycle+1 = charged → priorCycle < charged) ∧
      (6*k)*2/3/2 = (6*k)/3 := by omega


/- Performers, venues and patrons. -/
--@ 34230 | 种马广告前未按期制交证明会丧失报酬，明知故意作虚假证明另有百元罚项 | §176，固定供配种并广告，只对照完全未制交和及时制作但虚假两种输入，不推虚假可获报酬
theorem advertised (filed ad : Nat) (falseInfo knew will : Bool) :
    let timely := filed < ad
    let penalty := if falseInfo && knew && will then 100 else 0
    (timely ∧ penalty > 0 ↔ filed < ad ∧ falseInfo = true ∧ knew = true ∧ will = true) ∧
    (filed = ad → ¬timely) := by
  dsimp only
  grind

--@ 34231 34233 34236 | 保龄馆原证须报刊及两类邻地七日通知，已办牌照仍有区域限定的逐月罚金 | §§177、178、180，固定营利娱乐、非赌博、主事者占用，收费按完整月上界，排除未开业
theorem bowling (paper adjacent opposite months : Nat) (licensed area : Bool) :
    let notice := paper ≥ 7 ∧ adjacent ≥ 7 ∧ opposite ≥ 7
    let unlicensedCap := if licensed then 0 else 100
    let areaCap := if area then 0 else months*50
    (notice ↔ min paper (min adjacent opposite) ≥ 7) ∧
      (licensed = true → area = false → months > 2 → unlicensedCap = 0 ∧ areaCap > 100) := by
  dsimp only
  grind

--@ 34232 34233 | 自动游戏机同址同类替换才受原证覆盖，不同种或迁址无变更不能由替换消除无证项 | §§177A、178，收费投币技能设备、非老虎机、唯一原证有效，未另改址发证
theorem substitution (sameType place payable : Bool) :
    let covers := sameType && place
    let penalty := if payable && !covers then 100 else 0
    (penalty > 0 ↔ payable = true ∧ (sameType = false ∨ place = false)) := by
  dsimp only
  grind

--@ 34234 34277 | 台球与售酒保龄球的书面同意年龄差在十六十七，许可娱乐场未满十四的成年人陪同另核 | §§179、197，固定营业且兼属许可娱乐场、晚上、无例外，§197取禁止事实未推处罚
theorem gamesAge (age : Nat) (written adult : Bool) :
    let pool := age < 18 ∧ written = false
    let bowl := age < 16 ∧ written = false
    let general := age < 14 ∧ adult = false
    (pool ∧ ¬bowl ↔ written = false ∧ 16 ≤ age ∧ age < 18) ∧
      (pool ∧ ¬bowl → ¬general) ∧
      (age = 13 → written = true → adult = false → ¬pool ∧ general) := by
  dsimp only
  grind

--@ 34253 | 一般招牌不等于每一餐厅入口的一英寸最低消费额标示，十三岁以下即使全贴亦不许收 | §183D，固定持证餐饮者、两入口、标示完整清晰、确实索费，年龄按周岁
theorem coverCharge (age left right : Nat) (nameSign : Bool) :
    let posted := min left right ≥ 1
    let chargeGate := age ≥ 13 ∧ posted
    (nameSign = true ∧ ¬chargeGate ↔
      nameSign = true ∧ (age < 13 ∨ left = 0 ∨ right = 0)) ∧
      (age < 13 → ¬chargeGate) := by
  dsimp only
  grind

--@ 34237 34238 34239 | 州内餐厅舞台演出的经纪人取证需两居民证明、公告距授证十日、名单距听证十日，持证后至少一州内办事处 | §§180A–C，真实演出和代理身份，书面申请与听证已办，取整日提前量
theorem stageAgent (affidavits paper board offices : Nat) (agent performance : Bool) :
    let covered := agent && performance
    let preliminary := affidavits ≥ 2 ∧ min paper board ≥ 10
    let fail := covered = true ∧ (¬preliminary ∨ offices = 0)
    (fail ↔ agent = true ∧ performance = true ∧
      (affidavits < 2 ∨ paper < 10 ∨ board < 10 ∨ offices = 0)) := by
  dsimp only
  grind

--@ 34239 34240 | 持证人仅提出聘约也须一式三份并分给双方及自存，欠缺此项阻却续证 | §§180C、D，固定两方、给定其他内容合规与续证条件，未推充分发证
theorem stageCopies (offered secured client employer retained : Bool) :
    let needed := offered || secured
    let renewBar := needed && !(client && employer && retained)
    (offered = true → secured = false →
      (renewBar = true ↔ client = false ∨ employer = false ∨ retained = false)) ∧
    (needed = false → renewBar = false) := by
  simp
  grind

--@ 34241 34242 | 演艺许可千元担保对超约扣款仅覆盖超额且最多一千，个人担保人要求至少两名 | §§180E、F，州财长名义、无其他已偿付、未用担保公司选项
theorem stageBond (taken agreed sureties : Nat) :
    let recover := min 1000 (taken - agreed)
    (recover = 1000 ↔ taken ≥ agreed+1000) ∧
      (taken ≤ agreed → recover = 0) ∧
      (sureties = 1 → ¬(sureties ≥ 2)) := by omega

--@ 34243 34245 | 有偿化名公开演出有单独申报义务，不落§180G只及经纪A至F的授权，逐次罚金上限百元 | §§180G、181A，切片比较执行范围，不排除其他授权或个人兼任经纪
theorem stageNames (paid alias filed : Bool) (count : Nat) :
    let duty := paid && alias
    let cap := if duty && !filed then 100*count else 0
    let agentRange := fun n : Nat => 1801 ≤ n ∧ n ≤ 1806
    (cap > 0 ↔ paid = true ∧ alias = true ∧ filed = false ∧ count > 0) ∧
    agentRange 1806 ∧ ¬agentRange 1811 := by
  dsimp only
  grind

--@ 34244 34250 | 普通演出与餐饮常设表演两套申请时限总和同为七十五但各关互换，提前通知天数不同 | §§181、183A，分别比较初答与听证结束后决定的同一耗时向量，通知均取不少于，未把阶段相加作法定总期限
theorem hearingVectors (initial decision notice : Nat) :
    let regular := initial ≤ 30 ∧ decision ≤ 45 ∧ notice ≥ 10
    let dining := initial ≤ 45 ∧ decision ≤ 30 ∧ notice ≥ 7
    (regular ∧ dining ↔ initial ≤ 30 ∧ decision ≤ 30 ∧ notice ≥ 10) ∧
    (regular ∧ ¬dining ↔ regular ∧ decision > 30) ∧
    (dining ∧ ¬regular ↔ dining ∧ (initial > 30 ∨ notice < 10)) ∧ 30+45=45+30 := by
  omega

--@ 34244 34250 | 一年内同类再申请普通演出看原情势实质变化材料，餐饮常设表演看主管裁量，任一方向可分离 | §§181与183A不同适用对象，首次已拒，只核再申请障碍，周年后不推可获批
theorem anotherShow (months : Nat) (changed leave : Bool) :
    let regular := months < 12 ∧ changed = false
    let dining := months < 12 ∧ leave = false
    (¬(regular ↔ dining) ↔ months < 12 ∧ changed ≠ leave) := by
  dsimp only
  grind

--@ 34244 34246 | 外州巡演马戏的责任险额至少二万五千，价格表须每售点至少一英寸字体，单项达标不足 | §§181、181B，面向公众付费、非本州主营地、工伤保障等另核，两个售点
theorem circus (policy box booth : Nat) :
    let gate := policy ≥ 25000
    let signs := box ≥ 1 ∧ booth ≥ 1
    (gate ∧ ¬signs ↔ 25000 ≤ policy ∧ min box booth = 0) ∧
    (signs ∧ policy = 24999 → ¬gate) := by omega

--@ 34247 34250 34252 | 日常餐饮表演进入专条即退出普通无证处罚，违反许可条件也可独立进入专条罚则 | §§182、183A、183C，固定经营者、通常业务和一般演出事实，排除其他豁免，未推定罪或公司后果
theorem cabaret (covered effective breach : Bool) :
    let ordinary := !covered && !effective
    let specific := covered && (!effective || breach)
    (ordinary && specific) = false ∧
      (effective = false → (ordinary || specific) = true) ∧
      (effective = true → specific = (covered && breach)) := by
  cases covered <;> cases effective <;> cases breach <;> decide

--@ 34247 34244 | 私宅演出所在套间座位达到四百就不再享该例外，首犯和三犯逐日费率相差十倍 | §§181–182，其他有偿公开演出条件全具，无宗教学校或§183A例外，限文字范围不处理前条指涉
theorem apartment (seats days : Nat) (positive : days > 0) :
    let barred := seats < 400
    let first := if barred then 0 else 50*days
    let third := if barred then 0 else 500*days
    third = 10 * first ∧ (third > 0 ↔ seats ≥ 400) := by
  dsimp only
  split <;> omega

--@ 34249 34254 | 付费演出执照阻断售酒演出无证项却独立触发舞场照明要求，舞毕仍有顾客不能熄灯 | §§183、184，固定兼属两者的须证公开舞会、有组织者同意并售酒，非酒类许可
theorem danceLight (licensed active patrons dark : Bool) :
    let alcoholBranch := !licensed
    let lightBreach := (active || patrons) && dark
    (licensed = true → active = false → patrons = true →
      alcoholBranch = false ∧ lightBreach = dark) ∧
    (dark = false → lightBreach = false) := by
  simp
  grind

--@ 34248 34262 | 非豁免票的转让限制披露和确认均须购买前，所有收益专归合格公益或农业展会利润不分配时退出 | §§182A(b)、185G，固定清楚醒目与确有转让限制，豁免输入含全部收益及合格主体
theorem transfer (disclose confirm purchase : Nat) (allCharity fair distributed : Bool) :
    let excepted := allCharity || (fair && !distributed)
    let barred := excepted = false ∧ ¬(disclose < purchase ∧ confirm < purchase)
    (barred ↔ allCharity = false ∧ (fair = false ∨ distributed = true) ∧
      max disclose confirm ≥ purchase) := by
  dsimp only
  grind

--@ 34256 34262 | 正常营利转售撮合达到两方才触发本支，推迟至九月与原一月的适用期差精确位于2026年前八个月 | §185A、185G，取2026月序，仅对比2025 c.14 §97与后续c.73据主管指引延期，排除直接售票者与其他许可，不判九月后实际执行
theorem delayedTickets (parties month : Nat) (excused : Bool) (period : month ≥ 1 ∧ month ≤ 12) :
    let gate := parties ≥ 2 ∧ excused = false
    let january := gate ∧ month ≥ 1
    let september := gate ∧ month ≥ 9
    (january ∧ ¬september ↔ gate ∧ month ≤ 8) ∧
    (september → january) := by
  dsimp only
  grind

--@ 34257 | 票务保证金答复期以收悉为准，最早划款日以送达为准，两者相差五日减收悉时差 | §185B(c)(2)，固定书面决定及合式送达，比较计时锚点不判准许提前划款
theorem ticketBondClocks (service received : Nat) (h : service ≤ received) :
    (service+25 < received+20 ↔ received-service > 5) ∧
      (service = received → service+25 = received+20+5) := by omega

--@ 34257 | 已诉总额达二万五千触发同额新担保，履行期自要求后三十日，旧担保赔付上限不等于起诉额 | §185B(c)(1)(3)(4)，诉讼刚启动、已提出要求、无其他担保金例外，逾期仅为撤证事由
theorem replacement (sued paid elapsed : Nat) (h : paid ≤ 25000) :
    let trigger := sued ≥ 25000
    let ground := trigger ∧ elapsed > 30
    (ground ∧ paid < 25000 ↔ sued ≥ 25000 ∧ elapsed ≥ 31 ∧ 25000-paid > 0) ∧
    paid + (25000-paid) = 25000 := by omega

--@ 34258 | 明知使用购票软件的最低民罚与知情未报的定额分开计，三十日内已报不消使用责任 | §185C(c)(d)，固定算法外部认定、无重复罚金合并结论，非法获利没收及持证裁判另核
theorem softwareNotice (uses omissions days : Nat) (h : uses > 0) :
    let report := if days > 30 then 500 * omissions else 0
    let useMin := 500 * uses
    (days ≤ 30 → report = 0 ∧ useMin > 0) ∧
      (report > useMin ↔ days > 30 ∧ omissions > uses) := by
  dsimp only
  split <;> omega

def refundTrigger (cancel noEntry late buyerFault differs assent : Bool) :=
  cancel || noEntry || (late && !buyerFault) || (differs && !assent)

--@ 34259 | 预同意换票仅处理描述不符，不豁免取消、不得入场或非买方所致迟交 | §185D(b)，固定合格交易，全额含服务费，后续免费同场可比替代另核
theorem refundPreapproval (cancel noEntry late fault differs : Bool) :
    ((refundTrigger cancel noEntry late fault differs false !=
      refundTrigger cancel noEntry late fault differs true) =
      (differs && !cancel && !noEntry && (!late || fault))) := by
  unfold refundTrigger
  grind

--@ 34259 34248 | 票面发行价与首列含费未税总价分别达标仍可能遗漏选票前费用明细 | §§182A(a)、185D(c)，固定发行人兼售票持证、有费用、无豁免，发行价与总价分别校验，未含税
theorem ticketPrices (base fee shown itemized selected : Nat)
    (h : fee > 0) (first : shown = base + fee) :
    shown > base ∧ (selected ≤ itemized → ¬itemized < selected) ∧
    (shown - base = fee) := by omega

--@ 34260 34258 34261 | 违反有效票业规章的普通罚则与许可处分听证分离，§185A两次定罪后再违加重不由单纯规章违反触发 | §§185E、185C(b)、185F，规则已合法制定，固定无其他违规，保留末条排字及程序问题
theorem ruleOffence (violation licence hearing proof direct : Bool) (prior : Nat) :
    let finePath := violation || direct
    let licencePath := violation && licence && hearing && proof
    let aggravated := direct = true ∧ prior ≥ 2
    (direct = false → violation = true → finePath = true ∧ ¬aggravated) ∧
      (licencePath = true → finePath = true) ∧
      (hearing = false → licencePath = false) := by
  simp
  grind


--@ 34263 | 舞校在波士顿或采行地须在指定地点经营，五美元费额以内不能替代地点条件 | §185H，限工作日、当期有效证、排除其他禁令
theorem danceSchool (boston accepts designated : Bool) (fee : Nat) :
    let localRule := boston || accepts
    let limits := designated = true ∧ fee ≤ 5
    (localRule = true ∧ fee ≤ 5 ∧ ¬limits ↔
      (boston = true ∨ accepts = true) ∧ fee ≤ 5 ∧ designated = false) := by
  dsimp only
  grind

--@ 34264 | 算命许可若依平等保护排除连续居住一年，门槛差仅在其余要件满足且不满十二月时 | §185I文字与州法院图书馆所述联邦案的条件性对照，固定有偿、原申请、无转让，不主张全州一律不适用
theorem residence (months fee : Nat) (other : Bool) :
    let remaining := fee ≤ 50 ∧ other = true
    let textGate := remaining ∧ months ≥ 12
    (¬(remaining ↔ textGate) ↔ remaining ∧ months < 12) ∧
      (textGate → remaining) := by
  dsimp only
  grind

--@ 34264 | 仅删除居住条件时，任意给定申请池里结果全不变当且仅当没有其余合格的短住申请 | §185I假想审查器，仅申请资格层，other已含合规费用，不比较真实发证
theorem residenceInert (other : Nat → Prop) :
    (∀ tenure, (other tenure ∧ tenure ≥ 12 ↔ other tenure)) ↔
      (∀ tenure, tenure < 12 → ¬other tenure) := by
  constructor
  · intro h n hn ok
    exact Nat.not_lt_of_ge ((h n).mpr ok).2 hn
  · intro h n
    exact ⟨And.left, fun ok => ⟨ok, Nat.le_of_not_lt (fun hn => h n hn ok)⟩⟩

--@ 34265 34266 34288 | 营业机械摩天轮的地方营业许可与全州设备证分离，前者无证罚上限五百，后者不因地方许可自动满足 | §§186、187、205A，固定机械载客、收费游乐、地方许可适用、非手动及轨道例外，比较独立信号不并罚
theorem wheel (localPermit statePermit : Bool) :
    let townLimit := if localPermit then 0 else 500
    let stateLimit := if statePermit then 0 else 1000
    ((townLimit = 0 ∧ stateLimit = 0) ↔ localPermit = true ∧ statePermit = true) ∧
    ((townLimit > 0 ∧ stateLimit > 0) ↔ localPermit = false ∧ statePermit = false) := by
  cases localPermit <;> cases statePermit <;> decide

--@ 34267 34268 34283 | 采行地收费野餐林地须证即落执法进入范围，未办证与妨碍进入可在不同事实成立 | §§188、189、201，固定营利、合法执法目的、适格警官，仅比较文字且保留宪法限制
theorem picnic (adopted licensed blocked : Bool) :
    let breach := adopted && !licensed
    let obstruction := adopted && blocked
    (breach != obstruction) = (adopted && (licensed == blocked)) := by
  cases adopted <;> cases licensed <;> cases blocked <;> decide

--@ 34270 | 获牌野餐林地活动期间半英里内售卖摊位，还要排除就近居所或固定营业地及同意 | §190，固定饮食摊位、不含其他行为，英尺整数且避开恰半英里的端点
theorem refreshments (stall house shop : Nat) (permission : Bool)
    (h : stall ≠ 2640 ∧ house ≠ 2640 ∧ shop ≠ 2640) :
    (stall < 2640 ∧ ¬(house < 2640 ∨ shop < 2640) ∧ permission = false ↔
      stall < 2640 ∧ min house shop > 2640 ∧ permission = false) := by
  grind

--@ 34271 34272 34273 | 非联邦海事辖区动力收费载客船在两地上下客均须牌照，双证共同载客数取两证较低限 | §§191–193，两地同段按两证核，期限不超一年及张贴等另给，不以有一证替代
theorem boat (people left right : Nat) (one two : Bool) :
    let fit := one = true ∧ people ≤ left ∧ two = true ∧ people ≤ right
    (fit ↔ one = true ∧ two = true ∧ people ≤ min left right) ∧
      (one ≠ two → ¬fit) := by
  dsimp only
  grind

--@ 34274 34275 34276 | 大池出租章采纳即须附近公示，只有另行要求执照时无证经营才落十元罚则 | §§194–196，固定镇内水域出租业务，采纳不推已禁，公示缺失对可执行性另核
theorem pond (accept requirePermit licensed : Bool) :
    let posting := accept
    let cap := if accept && requirePermit && !licensed then 10 else 0
    (posting = true ∧ cap = 0 ↔ accept = true ∧
      (requirePermit = false ∨ licensed = true)) := by
  dsimp only
  grind

--@ 34277 34278 | 许可营业夜舞，任一成人陪同不足以替代特定亲属等陪同，十四或十五仍受舞场门槛 | §§197、198，固定夜间、收费、无公益学校例外或欺骗，法定家属等陪同者均已成年，§197未及投诉处罚
theorem escort (age : Nat) (adult family : Bool) (h : family = true → adult = true) :
    let general := age < 14 ∧ adult = false
    let dance := age ≤ 15 ∧ family = false
    (general → dance) ∧
    (dance ∧ ¬general ↔ age ≤ 15 ∧ family = false ∧ (age ≥ 14 ∨ adult = true)) := by
  dsimp only
  grind

--@ 34278 34279 34282 | 未违反夜舞年龄项也可能欠入口张贴，溜冰厅独立触发张贴和罚则 | §§198–200，仅公共厅、入口未贴或年龄违规，罚金选择五至一百，可另没收执照
theorem hallCopy (skate dance posted ageBreach : Bool) (h : ageBreach = true → dance = true) :
    let violation := ((skate || dance) && !posted) || ageBreach
    (dance = false → violation = (skate && !posted)) ∧
      (posted = true → violation = ageBreach) := by
  dsimp only
  grind

--@ 34289 | 公共露天地下池关闭后七日内排水或覆盖的泉溪例外不取消年检及闩锁要求 | §206，固定公众开放和闸门自锁，闩锁高度按条文四英尺或另有儿童不可及，未处理围栏材料解释
theorem poolClosing (elapsed latch : Nat) (spring protectedChild checked : Bool) :
    let gate := latch = 4 ∨ protectedChild = true
    let all := checked = true ∧ gate ∧ (spring = true ∨ elapsed ≤ 7)
    (elapsed > 7 → (all ↔ spring = true ∧ checked = true ∧ gate)) ∧
      (spring = true → checked = false → ¬all) := by
  dsimp only
  grind

--@ 34288 14431 | 治疗伤且可归于设备故障或有主管认定危险即停，维修双方满意仍差部门复检安全关 | §205A、520 CMR 5.06，已在适用范围，伤与合理归因须同一事件，核停运和重开必要条件
theorem rideClosure (medical defect hazard regulator insurer reinspected : Bool) :
    let shutdown := (medical && defect) || hazard
    let fixed := regulator && insurer
    let gate := fixed && reinspected
    (shutdown = true ∧ medical = false ↔ hazard = true ∧ medical = false) ∧
    ((fixed && !gate) = (regulator && insurer && !reinspected)) := by
  dsimp only
  grind

--@ 34288 14427 14434 | 普通游乐设备和充气设备年证均截于保险较早届满，法条的年限不让无保险设备继续运行 | §205A、520 CMR 5.02、5.09，同一起点、保险届满不续，整月且无提前撤销
theorem coverageCliff (insurance elapsed : Nat) :
    let statute := elapsed < 12
    let rule := elapsed < min 12 insurance
    (statute ∧ ¬rule ↔ insurance ≤ elapsed ∧ elapsed < 12) ∧
      ((∀ t : Nat, t < 12 ↔ t < min 12 insurance) ↔ 12 ≤ insurance) := by
  refine ⟨by omega,?_, ?_⟩
  · intro h
    have m := h 11
    omega
  · intro h t
    omega

--@ 14439 14440 14426 | 挑战项目与攀岩场均须列明主管，十八岁现场人员资格年龄不替代二十一岁主管 | 520 CMR 5.01、5.14、5.15，只看角色年龄与提交姓名，培训等另核
theorem supervisors (age : Nat) (listed : Bool) :
    let managerGate := age ≥ 21 ∧ listed = true
    let staffGate := age ≥ 18
    (staffGate ∧ listed = true ∧ ¬managerGate ↔ 18 ≤ age ∧ age < 21 ∧ listed = true) ∧
    (managerGate → staffGate) := by
  dsimp only
  grind

--@ 14439 14440 | 两类年度许可被拒书面请求听证二十一日，听证后仍拒的司法上诉三十日自新通知收悉起 | 520 CMR 5.14、5.15的初始拒照复议，非特别豁免的短时限
theorem refusalStages (initial request final court : Nat)
    (h : initial ≤ request ∧ request ≤ final ∧ final ≤ court) :
    (request ≤ initial+21 ∧ court ≤ final+30) →
      court ≤ initial + 51 + (final-request) ∧
      (request = initial + 21 → court = final + 30 →
        (court ≤ initial+51 ↔ final = request)) := by omega

--@ 14429 14430 | 非充气设备接收通报十四日内转交、完成七日内交证明，与厂家设计期或末次生产后二十年取长的保存不同 | 520 CMR 5.04、5.05，设计终点与二十周年在同一时间轴，尚有未报废设备
theorem manufacturer (delay certification design last years : Nat) :
    let retain := years < max design (last+20)
    (retain ↔ years < design ∨ years < last+20) ∧
    (delay=certification → (delay ≤ 14 ∧ certification ≤ 7 ↔ delay ≤ 7)) ∧
    (delay=14 → certification=8 → delay+certification>21 ∧ ¬certification≤7) := by omega

--@ 14432 14433 | 适用防护栏和门各四十二英寸为下限，合格仍不得省略开门前当天两类检查 | 520 CMR 5.07、5.08，非充气且确实设有用于保护观众和乘客的围栏门，其他标准另核
theorem rideDay (fence gate : Nat) (maintenance operator : Bool) :
    let structureOK := fence ≥ 42 ∧ gate ≥ 42
    let ready := structureOK ∧ maintenance = true ∧ operator = true
    (structureOK ∧ ¬ready ↔ min fence gate ≥ 42 ∧
      (maintenance = false ∨ operator = false)) := by
  dsimp only
  grind

--@ 14433 14435 | 无轨列车另需有效驾驶证，满足游乐操作年龄并不够，新设计时间界限只用于设计项 | 520 CMR 5.08、5.10，固定其他资质和现场条件
theorem train (age : Nat) (driverLicence after design : Bool) :
    let operatorGate := age ≥ 18
    let trainGate := operatorGate ∧ driverLicence = true
    let compliant := trainGate ∧ (after = true → design = true)
    (operatorGate ∧ ¬compliant ↔ operatorGate ∧
      (driverLicence = false ∨ (after = true ∧ design = false))) := by
  dsimp only
  grind

--@ 14436 | 永久赛道卡丁车侧翻保护的文件例外须胜任人员、记录及结论全部满足 | 520 CMR 5.11，固定电池或内燃机动力，按评估项独立核对，非赛车分级规则
theorem documented (protection competent records needless : Bool) :
    let gate := protection || (competent && records && needless)
    ((gate != protection) = (competent && records && needless && !protection)) := by
  cases protection <;> cases competent <;> cases records <;> cases needless <;> decide

--@ 14437 | 竞赛卡丁车两级驾驶条件非简单递进，成年持照不自动满足二级，课程实测分支可共通 | 520 CMR 5.12，限定收费竞赛场，排除普通模拟娱乐、获运动组织认可的赛事与私人自用，签署及其他条件另核
theorem competition (age sessions : Nat) (trained licence racing : Bool) :
    let classOne := trained = true ∨ (age ≥ 18 ∧ licence = true)
    let classTwo := racing = true ∨ sessions ≥ 6 ∨ trained = true
    (classOne ∧ ¬classTwo ↔ age ≥ 18 ∧ licence = true ∧ racing = false ∧
      sessions < 6 ∧ trained = false) ∧ (trained = true → classOne ∧ classTwo) := by
  dsimp only
  grind

--@ 14438 | 蹦极专项规则下二百五十元申请费与每事故二百万保险不能按合计互抵 | 520 CMR 5.13(2)等，限商家专项申请，认证票据及全方位保障另核
theorem bungee (fee insurance : Nat) :
    let gate := fee = 250 ∧ insurance ≥ 2000000
    (gate → fee + insurance ≥ 2000250) ∧
    (fee + insurance = 2000250 → (gate ↔ fee = 250)) ∧
    (fee = 251 → insurance = 1999999 → ¬gate ∧ fee + insurance = 2000250) := by omega

--@ 34748 34750 34753 | 设备保险人申请须书面请求，三人初审被拒后的五人复审不得与前次考官重叠，至少需八名 | c.146 §§60A、61A、63，保险人书面附费申请，撤证仅说无此明列复审费门，终局另待批准
theorem freshExam (first again overlap : Nat) (written initialFee appealFee refused : Bool)
    (h : first=3 ∧ again=5 ∧ overlap≤first) :
    let application := written && initialFee
    let feeGate := !refused || appealFee
    let path := application=true ∧ feeGate=true ∧ overlap=0
    (path ↔ written=true ∧ initialFee=true ∧ (refused=false ∨ appealFee=true) ∧
      first+again-overlap ≥ 8) ∧
      (refused=true → appealFee=false → ¬path) ∧
      (refused=false → application=true → overlap=0 → path) := by
  dsimp only
  grind

--@ 34752 34288 | 一般新检验员证生日须在生效后逾十二且不超二十四月，停业检验满一年另失效，开张前十日证件另核 | c.146 §62A与c.140 §205A，月份周年整点，非二月底、无军职延长或撤销，提交时仍须合格
theorem inspectionDate (birthday gap lead : Nat) :
    let expiry := if birthday > 12 then birthday else birthday + 12
    (1 ≤ birthday ∧ birthday ≤ 12 →
      (12 < expiry ∧ expiry ≤ 24 ∧ (gap ≥ 12 → ¬(gap < 12 ∧ lead ≥ 10)))) ∧
    (birthday = 12 → expiry = 24) := by
  dsimp only
  split <;> omega


/- Public oversight, access, and the three distinct elevator bodies.
Role indices 0–8 follow c.22 §11, not the order of names in an annual report. -/
--@ 20115 | 将九项身份各指定给八名委员之一，必有两项同人，把不同身份都硬译为不同人会无解 | c.22 §11，临时代行不添席、主席由成员指定，仅固定满编、每项至少一位代表，不预断能否兼任
theorem elevatorRoles (seat : Nat → Nat) (bounded : ∀ i, i ≤ 8 → seat i < 8) :
    ∃ i j, i < j ∧ j ≤ 8 ∧ seat i = seat j := by
  have pigeon : ∀ n : Nat, ∀ f : Nat → Nat, (∀ i, i ≤ n → f i < n) →
      ∃ i j, i < j ∧ j ≤ n ∧ f i = f j := by
    intro n
    induction n with
    | zero =>
      intro f h
      have contra := h 0 (by omega)
      omega
    | succ n ih =>
      intro f h
      by_cases direct : ∃ i, i ≤ n ∧ f i = f (n+1)
      · obtain ⟨i,hi,he⟩ := direct
        exact ⟨i,n+1,by omega,by omega,he⟩
      have away (i : Nat) (hi : i ≤ n) : f i ≠ f (n+1) :=
        fun e => direct ⟨i,hi,e⟩
      let g := fun i => if f i = n then f (n+1) else f i
      have narrow (i : Nat) (hi : i ≤ n) : g i < n := by
        have hx := h i (by omega)
        have hy := h (n+1) (by omega)
        have hz := away i hi
        unfold g
        split <;> omega
      obtain ⟨i,j,hi,hj,e⟩ := ih g narrow
      have ai := away i (by omega)
      have aj := away j hj
      refine ⟨i,j,hi,by omega,?_⟩
      unfold g at e
      split at e <;> split at e <;> omega
  exact pigeon 8 seat bounded

--@ 20115 | 若仅在模型中允许两项兼任，则八席覆盖九角色可构造，前八项仍各占一席 | c.22 §11，假设最后一项与首项可由同一人充任，只作计数反例，不认定现实资质、任命或利益冲突可兼容
theorem elevatorOverlap :
    ∃ seat : Nat → Nat, (∀ i, i ≤ 8 → seat i < 8) ∧
      (∀ j, j < 8 → seat j = j) ∧ seat 8 = seat 0 := by
  refine ⟨fun i => if i = 8 then 0 else i, ?_, ?_, rfl⟩
  · intro i hi
    dsimp only
    split <;> omega
  · intro i hi
    dsimp only
    split <;> omega

--@ 20115 | 把总席数八改九不改变严格多数的五人门槛，但增补一人到席恰在原到席四人时改变是否具备议事人数 | c.22 §11，假设修正、满编无回避，比较可议事非投票门槛，少数延期除外
theorem elevatorMajority (present : Nat) (extra : Bool) (h : present ≤ 8) :
    let next := present + (if extra then 1 else 0)
    ((2 * present > 8) ↔ (2 * present > 9)) ∧
      (¬ (2 * present > 8 ↔ 2 * next > 9) ↔ present = 4 ∧ extra = true) := by
  cases extra <;> simp <;> omega

--@ 20115 | 任意三席以内的出席投影连同可否议事在八九两制均可扩充；固定四席缺席时只有九席制还能到五人 | §11假设总额调整，其他席位出席自由，不假设真实改法或实际出席分布
theorem elevatorProjection (k yes : Nat) (h : yes ≤ k ∧ k ≤ 3) :
    (∀ n : Nat, n=8 ∨ n=9 →
      (∃ r, r ≤ n-k ∧ 2*(yes+r)>n) ∧ (∃ r, r ≤ n-k ∧ 2*(yes+r)≤n)) ∧
      (¬∃ r : Nat, r ≤ 8-4 ∧ 2*r>8) ∧
      (∃ r : Nat, r ≤ 9-4 ∧ 2*r>9) := by
  refine ⟨fun n hn => ⟨⟨n-k,by omega⟩,⟨0,by omega⟩⟩,?_,⟨5,by omega⟩⟩
  rintro ⟨r,hr⟩
  omega

--@ 20115 20116 20112 | 电梯上诉会虽处一般监督体系但不受专员控制，七席不能兼任规章会，按八席文本两会共十五人，四人仅够上诉会议事 | c.22 §§1、11、11A，均满编、按独立自然人计，排除临时代行，不将考试委员会并入
theorem appealsSeparate (regulators appointees overlap : Nat) (officeControl appealControl : Bool)
    (h : regulators=8 ∧ appointees=6 ∧ overlap=0)
    (law : officeControl=true ∧ appealControl=false) :
    let distinct := regulators + (1+appointees) - overlap
    let inheritAll := officeControl=true → appealControl=true
    distinct=15 ∧ ¬inheritAll ∧
      (2*4>appointees+1 ∧ ¬2*4>regulators) := by
  dsimp only
  grind

--@ 20114 | 管业局共十一人含十名州长任命者，而任期四档各两人的封闭分组仅覆盖八人 | c.22 §10A，若初任分组穷尽十席则差二席，允许另有过渡任期另论，不推现实空缺
theorem initialTerms (one two three four remainder : Nat)
    (groups : one=2 ∧ two=2 ∧ three=2 ∧ four=2) :
    (1 + one + two + three + four + remainder = 11 ↔ remainder = 2) ∧
      ¬(one + two + three + four = 10) := by omega

--@ 20114 20115 20116 | 管业局按五十元日额十五日触顶，两电梯会任命成员按同一最低额四十日触顶，第四十一日两条硬限不能兼得 | c.22 §§10A、11、11A，仅按任命成员个人服务日，年度总额优先可截断，费用另计
theorem memberPay (days : Nat) :
    (min (days*50) 750 = min (days*50) 2000 ↔ days ≤ 15) ∧
    ((∃ payment : Nat, 50*days ≤ payment ∧ payment ≤ 2000) ↔ days ≤ 40) := by
  refine ⟨by omega,⟨?_, fun h => ⟨50*days,by omega⟩⟩⟩
  rintro ⟨payment,h⟩
  omega

--@ 20113 | 锅炉规则委员会主席可由指定检验员替代但四名专任分工不变，主席非第五位助理 | §10，经营工程师、用户、制造商、保险人各一，主席指定及法定身份另给
theorem boilerBoard (chief designated : Bool) (engineer users makers insurance : Nat)
    (roles : engineer=1 ∧ users=1 ∧ makers=1 ∧ insurance=1) :
    let size := engineer+users+makers+insurance+(if chief || designated then 1 else 0)
    (size=5 ↔ chief=true ∨ designated=true) ∧ size ≤ 5 := by
  dsimp only
  grind

--@ 20133 20135 20136 20141 | 区域检验员虽有任命权限仍不得任命重罪者，任命十日内宣誓和履职前宣誓须分别满足 | c.22 §§4A、6、6A、8，固定已符合任职资格、增编已批或不增编，区分任命无效与先行履职
theorem inspectorOath (oath began : Nat) (qualified felony : Bool) :
    let appointment := qualified = true ∧ felony = false
    let timely := oath ≤ 10
    let service := appointment ∧ timely ∧ oath < began
    (service ↔ qualified = true ∧ felony = false ∧ oath ≤ 10 ∧ oath < began) ∧
      (began = 8 → oath = 9 → timely ∧ ¬service) := by
  dsimp only
  grind

--@ 20137 20138 20139 | 执勤损害补偿的公共道路通勤拟制不涵盖全部行程，医疗费用授权另有无过错致残，工资另有缴费宣誓 | §§7、7A、7B，只对比独立文本条件，不将补偿拟制当然移入其他费用授权，警务和训练另给
theorem serviceTravel (commute publicWay actual training noFault disabled oath : Bool) :
    let deemed := actual || (commute && publicWay)
    let medical := (actual || training) && noFault && disabled
    (commute = true → publicWay = true → actual = false → training = false →
      deemed = true ∧ medical = false) ∧
      ((medical && !oath) = true → noFault = true ∧ disabled = true ∧ oath = false) := by
  dsimp only
  grind

--@ 20120 | 适用日期后的三户以上住宅有无电梯改变楼上单元的适应性范围，地面层不变 | c.22 §13A，1991年3月13日后首住新建，多户出租等定义，制规义务非具体验收，不混同百分之五完全适应
theorem accessFloors (units : Nat) (recent ground : Bool) :
    let scope := fun elevator : Bool => units ≥ 3 ∧ recent = true ∧
      (elevator = true ∨ ground = true)
    (¬(scope true ↔ scope false) ↔ units ≥ 3 ∧ recent = true ∧ ground = false) := by
  dsimp only
  grind

--@ 20120 | 二十户起完全适应性默认百分之五，调低须有事实依据且闲置单元不能方便租给他人，调高不超十 | §13A特定地区出租类，按二十的倍数排除取整，假定需求认定方向适合，核调整前提而非个案配额
theorem accessFraction (blocks selected : Nat) (evidence hardToLet : Bool) (h : blocks ≥ 1) :
    let lower := selected < blocks
    let necessary := selected ≤ 2*blocks ∧
      (selected ≠ blocks → evidence = true) ∧ (lower → hardToLet = true)
    (necessary ∧ evidence = false → selected = blocks) ∧
    (necessary ∧ hardToLet = false → selected ≥ blocks) ∧
    20 ≤ 20*blocks ∧ 100 * blocks = 5 * (20*blocks) ∧ 100*(2*blocks) = 10*(20*blocks) := by
  dsimp only
  grind

--@ 20120 20133 | 无障碍条文列明的无许可翻修达估价百分之五仍符合改建定义，专门规则排除普通撤改权 | §§13A、4A，固定公共建筑、无检验员另定，依法认定专门规范，未排其他执法权
theorem specialisedReview (cost value : Nat) (permit specialised contrary : Bool) :
    let alteration := permit = true ∨ 20 * cost ≥ value
    let ordinary := specialised = false ∧ contrary = false
    (permit = false → (alteration ↔ 20 * cost ≥ value)) ∧
      (specialised = true → ¬ordinary) ∧ (contrary = true → ¬ordinary) := by
  dsimp only
  grind


/- Elevator, ski, and film licence proceedings. -/
--@ 34602 34603 34604 | 住宅斜梯排除与新装私人住宅电梯检查不同，事先方案及批准或要求书与完工试验发证不能互代 | §§62、62A、63，固定新装私人住宅电梯非住宅楼梯升降椅，案卷和指定检验员在场，未推实际启用
theorem acceptance (filed approved requirements tested satisfied : Bool) :
    let prior := filed && (approved || requirements)
    let certificate := tested && satisfied
    (prior = true ∧ certificate = false ↔ filed = true ∧
      (approved = true ∨ requirements = true) ∧ (tested = false ∨ satisfied = false)) ∧
    (requirements = true → filed = true → prior = true) := by
  dsimp only
  grind

--@ 34605 34618 | 限用载客梯定义三条件相交，按§64原文已归类者周期至少二年与通常不超一年区间不交 | §§64、71E，普通动力载客梯、固定主管分类与定义相符，无自住单户、临时加检或特别命令，文字核验不作保养建议
theorem interval (capacity travel gap : Nat) (fire : Bool) :
    let limited := capacity ≤ 1400 ∧ travel ≤ 25 ∧ fire = false
    let regular := gap ≤ 12
    let rule := if limited then gap ≥ 24 else regular
    (rule ∧ regular ↔ ¬limited ∧ gap ≤ 12) ∧
      (rule ∧ ¬regular ↔ limited ∧ gap ≥ 24) := by
  dsimp only
  split <;> grind

--@ 34605 34607 | 地方首长请求检查十四日、完成后书面报告十日两时钟，事故报告副本则应报告人或涉事人请求给付 | §§64、66，固定事故同时有书面检查请求，立即检查独立优先，未把一般上限当作事故宽限
theorem accidentCopy (exam report : Nat) (asked reporter involved : Bool)
    (h : exam ≤ 14 ∧ exam ≤ report ∧ report ≤ exam+10) :
    let copy := asked && (reporter || involved)
    report ≤ 24 ∧ (report = 24 → exam = 14) ∧
      (reporter = false → copy = (asked && involved)) := by
  dsimp only
  grind

--@ 14396 14423 34606 20129 | 在第22条可通知范围内，过期运行罚转入专门规章，普通民罚规章不因可发通知而覆盖 | 520 CMR 1.01、16.01及c.143 §65、c.22 §22(a)(5)，固定有权主体、过期运行或其他本来适用的一般事项，未判两类罚可累加
theorem expiredRoute (expired operated other : Bool) :
    let special := expired && operated
    let notice := special || other
    let ordinary := notice && !special
    ((ordinary || special) = notice) ∧ (ordinary && special) = false ∧
      (expired = true → operated = true → notice = true ∧ ordinary = false) := by
  cases expired <;> cases operated <;> cases other <;> decide

def overdueFine (request withdrawn capDays : Nat) :=
  min (100 * min request withdrawn) (100*capDays)

--@ 34606 14424 | 假设法条请求日读为寄出，规章读为收件，累计额只在寄出早于收件、批准停用和封顶三者时不同 | c.143 §65、520 CMR 16.02(2)–(6)，持续视为运行、无豁免，过期日起未含停止日的应计天数，书面请求，非认定寄出即依法请求
theorem stopClock (sent received withdrawn capDays : Nat) (h : sent ≤ received) :
    (overdueFine sent withdrawn capDays ≠ overdueFine received withdrawn capDays ↔
      sent < received ∧ sent < withdrawn ∧ sent < capDays) := by
  unfold overdueFine
  omega

--@ 34606 14424 | 五千与二万两封顶额在应计不超五十日完全相同，满二百日后差额固定一万五千 | 比较明确属自住单户二十五英尺内轮椅升降机和明确其他普通客梯，分别假定确需有效证且一直计费无豁免
theorem fineCaps (request withdrawn : Nat) :
    let small := overdueFine request withdrawn 50
    let large := overdueFine request withdrawn 200
    ((small = large) ↔ min request withdrawn ≤ 50) ∧
      (large - small = 15000 ↔ min request withdrawn ≥ 200) := by
  dsimp only [overdueFine]
  omega

--@ 34606 34612 | 危险电梯禁用令即使提起上诉也不进入一般待决免履行项，其他合格命令则可 | §§65、70(d)，限定安装改造命令，待决中且禁止使用未解除，不推其他救济
theorem noStay (danger appeal petition : Bool) :
    let pending := appeal || petition
    let excused := pending && !danger
    (pending != excused) = (danger && pending) := by
  cases danger <;> simp

--@ 34609 34610 | 担架通行规则修订需平卧且不改变担架，六城各至少一报提前十日，送存十日与听证前十日分开 | §§68–69，固定多层住宅、委员会主动修订和适格听证，城市按被覆盖城市去重，报数本身不够
theorem elevatorRules (cities papers lead filing : Nat) (flat bent : Bool)
    (h : cities ≤ 6 ∧ cities ≤ papers) :
    let dimensions := flat && !bent
    let process := cities=6 ∧ lead ≥ 10 ∧ filing ≤ 10
    (process → papers ≥ 6) ∧
    (cities = 5 → papers = 6 → ¬process) ∧
      (flat = true → bent = true → dimensions = false) := by
  dsimp only
  grind

--@ 34612 20116 | 安装争议依次向规章会、独立上诉会和高院推进，同日收文无展期时分段上限合二百二十日 | §70(a)–(c)、c.22 §11A，仅计算十、三十、三十、三十、三十、六十、三十这七段，无特别日历或合理性提前要求入模
theorem elevatorAppeal (first h1 decision receipt h2 order court : Nat)
    (h : first ≤ 10 ∧ h1 ≤ first+30 ∧ decision ≤ h1+30 ∧ receipt ≤ decision+30 ∧
      h2 ≤ receipt+30 ∧ order ≤ h2+60 ∧ court ≤ order+30) :
    court ≤ 220 ∧ (court=220 → first=10 ∧ h1=40 ∧ decision=70 ∧
      receipt=100 ∧ h2=130 ∧ order=190) := by omega

--@ 34612 | 同一上诉案件裁判费例外有非对称性，仅重大疏忽在委员会侧有明列而在上诉人侧没有 | §70(c)，相同主观事实独立代入，例外仅解除不得课费，不推须课费
theorem costs (gross bad malice : Bool) :
    let board := gross || bad || malice
    let appellant := bad || malice
    ((board != appellant) = (gross && !bad && !malice)) := by
  cases gross <;> cases bad <;> cases malice <;> decide

--@ 34613 34617 20129 | 电梯一般违法与技工无证的专条罚金额仅五百交界，两者还各列入民事通知授权 | §§71、71D、c.22 §22(a)(5)，分设事件、不作罚则竞合或实际罚金推断
theorem licenceFines (fine : Nat) :
    let ordinary := fine ≤ 500
    let unqualified := 500 ≤ fine ∧ fine ≤ 1000
    let citation := fine ≤ 5000
    (ordinary ∧ unqualified ↔ fine=500) ∧ (ordinary ∨ unqualified → citation) ∧
      (fine > 1000 → citation → ¬ordinary ∧ ¬unqualified) := by omega

--@ 34614 34616 | 三名以上考试委员与技工初考的三年六千小时及课堂四百五十小时分别满足，总小时不充分 | §§71A、71C(1)，固定获认可证据、注册学徒和监管等，初次书面付费、主席等资格均另核
theorem mechanicExam (members months field classroom : Nat) :
    let req := members ≥ 3 ∧ months ≥ 36 ∧ field ≥ 6000 ∧ classroom ≥ 450
    (req → field+classroom ≥ 6450) ∧
      (field = 5999 → classroom = 451 → field+classroom = 6450 ∧ ¬req) ∧
      (members=2 → ¬req) := by
  dsimp only
  grind

--@ 34615 34616 34619 | 一周紧急临时证不能替代受雇检验员正式证，非自动梯互锁电工例外另行判断 | §§71B、C、F，非历史豁免，紧急异州已授权指定范围、未续、未暂停，固定只做相应电气工作
theorem temporary (weeks : Nat) (permanent emergency electric automaticCar : Bool) :
    let interim := emergency = true ∧ weeks < 1
    let exemption := electric = true ∧ automaticCar = false
    let works := permanent = true ∨ interim ∨ exemption
    let inspector := permanent = true
    (works ∧ ¬inspector ↔ permanent = false ∧ (interim ∨ exemption)) ∧
      (weeks ≥ 1 → automaticCar = true → (works ↔ inspector)) := by
  dsimp only
  grind

--@ 34620 34616 | 操作证与技工证续证均保持届满年的奇偶，采用下一个同奇偶生日不会是一年后 | §§71G、71C，正常连续续证，生日周年，二月二十九依法以三月一日代，非逾期补考
theorem parityRenewal (year next : Nat) (after : next > year)
    (same : next % 2 = year % 2) (soon : next ≤ year+2) :
    next=year+2 ∧ next ≠ year+1 := by omega

--@ 34621 34622 34624 34625 | 拖绳属六类收费申请之一，委员中专占一名运营方，核准报告不能替代牌照和最长一年 | §§71H、I、K、L，manual为握绳拖行或类似特征，非本类的其他收费另论，两种运营方委员各一
theorem ropeTow (tow other term : Nat) (manual issued report feePaid : Bool) :
    let board := tow=1 ∧ other=1 ∧ tow+other+3=5
    let feeGate := manual=false ∨ feePaid=true
    let gate := issued = true ∧ term ≤ 12
    (manual=true → report=true → feePaid=false → ¬feeGate) ∧
    (report=true → issued=false → ¬gate) ∧
    (tow+other=2 → (¬board ↔ tow=0 ∨ other=0)) ∧
    (term=13 → ¬gate) := by
  dsimp only
  grind

--@ 34626 34612 | 索道令上诉不自动中止，对比一般电梯安装上诉自动暂免；法院另准或危险禁用会改变比较 | §71M、§70(d)，分别在有效上诉待决，索道法院裁定与电梯危险例外各自给定
theorem stayContrast (pending court dangerous : Bool) :
    let tram := pending && court
    let lift := pending && !dangerous
    (tram != lift) = (pending && (court == dangerous)) := by
  cases pending <;> cases court <;> cases dangerous <;> decide

--@ 34623 34627 34628 | 滑雪告示标准与障碍物碰撞责任的正确标识前提相连，紧急出车只免专门告示不免灯 | §§71J、N(1)–(3)(6)、O，固定公用开放道、作业车辆与另有固定障碍，行业标识和其他章内例外输入，不推损害结果
theorem trailMarking (emergency top lights proper exception : Bool) :
    let vehicle := (emergency || top) && lights
    let collisionBranch := proper && !exception
    (emergency = true → vehicle = lights) ∧
      (lights = false → vehicle = false) ∧
      (proper = false → collisionBranch = false) := by
  simp
  grind

--@ 34622 34627 34629 | 雪场普通人身伤索赔九十日通知有实际知情、合理机会或无实质不利等补救，但不自动延长一年起诉 | §§71I、N(5)、P，固定适格滑雪者、区域与运营方、非死亡，票背两时限提示义务独立，不涉及中止或未成年等
theorem skiNotice (days : Nat) (mail known chance prejudice withinYear : Bool) :
    let notice := mail = true ∧ days ≤ 90
    let excuse := known = true ∨ chance = true ∨ prejudice = false
    let gate := withinYear = true ∧ (notice ∨ excuse)
    (days > 90 → (gate ↔ withinYear = true ∧ excuse)) ∧
      (withinYear = false → ¬gate) := by
  dsimp only
  grind

--@ 34630 34628 | 警告后不听从的乘用权丧失与明知事故中他人需协助仍未留身份未求助即离场的罚款并非同一触发 | §§71O、Q，固定本人明知卷入、已离开且未采取任一措施、另有违反滑雪者义务情形，取无语义歧义子集
theorem skiAccident (warning disregarded aware : Bool) :
    let forfeited := warning && disregarded
    let lowerFine := if aware then 100 else 0
    (forfeited = false ∧ lowerFine > 0 ↔
      (warning = false ∨ disregarded = false) ∧ aware = true) := by
  dsimp only
  grind

--@ 34631 34624 20129 | 牌照停撤后仍运营的逐日百元到第三日高于普通二百上限，第十一日高于单张千元民罚上限 | §§71K、71R、c.22 §22(b)，仅比较法定路径金额，不将民罚并算
theorem tramFine (days : Nat) :
    (100 * days > 200 ↔ days ≥ 3) ∧ (100*days > 1000 ↔ days ≥ 11) := by omega

--@ 34632 34622 34288 | 娱乐索道认定排除一般游乐设备及列举运输章节，普通载客设备不由此豁免 | §§71I、S及c.140 §205A，仅看索道例外，固定其余关联前提，未判其他监管
theorem classification (tram general : Bool) (chapter : Nat) :
    let amusement := general && !tram
    let transportOut := tram = true ∧ 159 ≤ chapter ∧ chapter ≤ 162
    (transportOut → amusement = false) ∧
    (tram = true → (transportOut ↔ chapter=159 ∨ chapter=160 ∨ chapter=161 ∨ chapter=162)) ∧
    (tram = false → amusement = general) := by
  dsimp only
  grind

--@ 34633 34634 34635 34644 | 公众建筑三十五毫米安全片达放映间检查收费门槛，醋酸片例外须严格小于该尺寸且不超五百瓦 | §§72–74、83，固定仅醋酸安全片并用于公共放映；小规格高瓦不因例外落空自动归§72
theorem filmScope (mm watt : Nat) (inspected fee : Bool) :
    let exempt := mm < 35 ∧ watt ≤ 500
    let booth := mm ≥ 35
    let steps := inspected = true ∧ fee = true
    (exempt → ¬booth) ∧
      (¬exempt ∧ ¬booth ↔ mm < 35 ∧ watt > 500) ∧
      (booth → fee = false → ¬steps) := by
  dsimp only
  grind

--@ 34636 34642 34643 34646 | 普通放映员考试十八岁、撤照申诉与特别放映许可有别，特定机构另有三美元特别人员许可 | §§75、81、82、85，固定公众建筑、未获通常资格的对照，特别路径均为可酌准
theorem projector (age fee : Nat) (exam approvedSite institution revoked : Bool) :
    let regular := age ≥ 18 ∧ exam = true ∧ revoked = false
    let specialEvent := approvedSite
    let specialPerson := specialEvent = true ∧ institution = true ∧ fee = 3
    (age < 18 → ¬regular) ∧ (revoked = true → ¬regular) ∧
      (specialEvent = true → (specialPerson ↔ institution = true ∧ fee=3)) := by
  dsimp only
  grind

--@ 34645 34648 34650 | 大规格硝酸片公映与错误标称安全片的两罚金区间交集从百元起，普通放映设备罚条不自动及于§89 | §§84、87、89，固定公开放映、有意标称的不同事实，排除独立设备违法，罚金路径不推累加
theorem nitrate (mm fine : Nat) :
    let screen := mm ≥ 35 ∧ 50 ≤ fine ∧ fine ≤ 500
    let label := 100 ≤ fine ∧ fine ≤ 500
    (screen ∧ label ↔ mm ≥ 35 ∧ 100 ≤ fine ∧ fine ≤ 500) ∧
      ¬(72 ≤ 89 ∧ 89 ≤ 84) := by omega


/- Animal licensing, procedure and individual entitlements. Ages are exact anniversaries. -/
--@ 34158 34160 34159 | 单一私养四只已满三月的犬再加恰三月犬进入五只犬舍门，未满三月犬不计费数 | §§136A、137、137A，私用无繁殖交易或临时寄养，犬舍许可尚需通过检查，个犬免证仅有有效犬舍证后
theorem fifthDog (months : Nat) (valid : Bool) :
    let count := 4 + (if months ≥ 3 then 1 else 0)
    let personal := count > 4
    let individual := months > 6 ∧ valid = false
    (personal ↔ months ≥ 3) ∧
    (personal ∧ ¬individual ↔ months ≥ 3 ∧ (months ≤ 6 ∨ valid = true)) := by
  dsimp only
  split <;> grind

--@ 34159 34178 34176 | 恰六个月本地犬的接种年龄已到而个犬证门尚未过，有接种证明亦不能代证面症状文字 | §§137、145、145B，通常在地犬，无研究、犬舍、迁入或豁免情形，仅比较文本要件
theorem sixthMonth (months : Nat) (vaccinated letter printed : Bool) :
    let issue := (vaccinated || letter) && printed
    (months ≥ 6 ∧ ¬months > 6 ↔ months = 6) ∧
      (printed = false → issue = false) ∧
      (vaccinated = false → printed = true → issue = letter) := by
  dsimp only
  grind

--@ 34159 34164 34178 | 外地持证幼犬若到州第三十日恰满六月，§138的提前达到分支不触发，接种后到期仍在第三十日 | §§137、138、145B，固定抵达尚未满六月，before严格读，年龄按周年日期，接种例外未启
theorem arrivingPuppy (toSix : Nat) (h : toSix > 0) :
    let imported := toSix < 30
    let vaccinationDay := max 30 toSix
    (¬imported ∧ vaccinationDay = 30 ↔ toSix = 30) ∧
      (imported → vaccinationDay = 30) ∧
      (toSix = 30 → ¬ (6 > 6)) := by omega

--@ 34161 34170 | 犬舍交付未领证犬有两周替代与两种返还路径，逾期未走任一路即触发持证人通知和§141受责风险 | §§137B、141，同日买收、完整项圈证签、一律用足两周，处罚以实际违反为前提，未把宠物店纳入
theorem kennelDelivery (day : Nat) (fullReturn tag clerkProof : Bool) :
    let done := day ≤ 14 ∧ (fullReturn = true ∨ (tag = true ∧ clerkProof = true))
    let notify := ¬done
    (notify ↔ day > 14 ∨ (fullReturn = false ∧ (tag = false ∨ clerkProof = false))) ∧
    ((if done then 0 else 50) = 50 ↔ notify) := by
  dsimp only
  grind

--@ 34162 34160 | 许可以检查为先决，每年一次例检不排二十五公民申请的七、十四、七日程序及十日复查 | §§137A、137C，合格请愿，调查日同作令及书面通知，不另作顺延
theorem kennelReview (notice hearing investigation review : Nat) (passed : Bool)
    (h : notice ≤ 7 ∧ hearing ≤ notice+14 ∧ investigation ≤ hearing+7 ∧
      review ≤ investigation+10) :
    (review ≤ 38 ∧ (review=38 → notice=7 ∧ hearing=21 ∧ investigation=28)) ∧
      (passed = false → ¬(passed = true ∧ investigation ≤ 28)) := by
  grind

--@ 34163 34197 | 两种五年不得领证若不同日开始，重合时解除最后一项以较迟截止日为准 | §§137D、157(h)，固定两次适格发现、同时处于两起算日之后，无特别法，按周年月，旧证交回另核
theorem dogBan (finding violation now : Nat) (h : max finding violation ≤ now) :
    let first := now < finding+60
    let second := now < violation+60
    ((¬first ∧ ¬second) ↔ now ≥ max finding violation + 60) ∧
      (now < min finding violation + 60 → first ∧ second) := by omega

--@ 34171 34172 34170 34159 | 两类持牌例外独立截断通常个犬执照及五十元最低罚项，不能只查其中一证 | §§137、141、141A、141B，单列非研究、无犬舍证且犬逾六月未持证者，c.49A机构与c.129 §39A宠物店资格另给
theorem shopException (institute shop : Bool) (months : Nat) :
    let usual := months > 6 ∧ institute = false ∧ shop = false
    let minimum := if usual then 50 else 0
    (months > 6 ∧ minimum = 0 ↔ months > 6 ∧ (institute = true ∨ shop = true)) := by
  dsimp only
  grind

def dogFee (age fixed : Nat) (service localRelief : Bool) :=
  if service = true ∨ (localRelief = true ∧ age ≥ 70) then 0 else fixed

--@ 34166 | 服务犬一律免，采纳地方的七十岁主人亦免，绝育与未绝育严格价差仅在两种豁免均未触发时保留 | §139(a)–(c)，取法定ADA服务犬身份、当地合法标准费及合格绝育证据，区分费率表与实际应收
theorem feesCompared (age low high : Nat) (service localRelief : Bool)
    (order : low < high) :
    (dogFee age low service localRelief < dogFee age high service localRelief ↔
      service = false ∧ (localRelief = false ∨ age < 70)) ∧
    (dogFee age low service localRelief = dogFee age high service localRelief ↔
      service = true ∨ (localRelief = true ∧ age ≥ 70)) := by
  unfold dogFee
  split <;> grind

--@ 34166 | 本地引入长者免证费对所有现有持证人无影响，恰当原无七十岁以上非服务犬有正费者 | §139(c)，不变以逐人实际收费计，数据集中原价及服务身份外给，仅审该次选择
theorem seniorWaiverInert (age base : Nat → Nat) (service : Nat → Bool) :
    (∀ i, dogFee (age i) (base i) (service i) true =
      dogFee (age i) (base i) (service i) false) ↔
    (∀ i, age i ≥ 70 → service i = false → base i = 0) := by
  constructor
  · intro h i old ordinary
    have eq := h i
    simp [dogFee,old,ordinary] at eq
    exact eq.symm
  · intro h i
    unfold dogFee
    have hi := h i
    split <;> split <;> grind

--@ 34167 34173 34174 | 许可收容所地点例外不解除幼龄或未绝育交付门，八周整且书面协议仍缺四十元押金不可 | §§139A、141C、141D，限合格收容所或非豁免卖方在列举场所向个人出售永久安置、未绝育，其他适用法律另核
theorem shelterSale (weeks deposit : Nat) (agreement shelter : Bool) :
    let ageBar := weeks < 8
    let intactBar := shelter = true ∧ ¬(agreement = true ∧ deposit ≥ 40)
    let locationBar := !shelter
    (¬(ageBar ∨ intactBar ∨ locationBar = true) ↔
      shelter = true ∧ weeks ≥ 8 ∧ agreement = true ∧ deposit ≥ 40) ∧
    (weeks=8 → agreement=true → deposit=39 → shelter=true → ¬ageBar ∧ intactBar) := by
  dsimp only
  grind

--@ 34173 34174 | 非豁免户外交付三只幼犬，逐动物分别计反复违法与单一首犯上界不同 | §§141C、141D，只核已出售永久安置，不依C项对单纯要约的漏列，D项序次假定三个独立先后案件
theorem marketAnimals (prior : Nat) :
    let cap := fun k : Nat => if k=0 then 50 else if k=1 then 100 else 300
    (cap prior + cap (prior+1) + cap (prior+2) ≥ 450) ∧
    3*100 < 450 ∧ (prior=0 → cap prior + cap (prior+1) + cap (prior+2)=450) := by
  dsimp only
  grind

--@ 34177 | 无保险居民可能暴露亦进入申请供给，波士顿除外只切掉选医权 | §145A，固定申请、居住、按公共卫生规章，不涉及医学判断或其他保障
theorem physician (uninsured actual possible boston : Bool) :
    let free := uninsured && (actual || possible)
    let selection := free && !boston
    ((free != selection) = (free && boston)) ∧
      (uninsured=true → possible=true → free=true) := by
  dsimp only
  grind

--@ 34164 34179 34180 | 同地换主人即时书面通知与跨镇永久迁移三十日内原证牌换领相分离，波士顿换主收件人为警务专员 | §§138、146、147，原证有效，分别处理同地与迁镇，不解释同日迁入波士顿的转证机关差异
theorem municipalTransfer (change permanent boston : Bool) (days : Nat) :
    let notifyPolice := change && boston
    let transferLate := permanent = true ∧ days > 30
    (notifyPolice = true ∧ ¬transferLate ↔ change = true ∧ boston = true ∧
      (permanent = false ∨ days ≤ 30)) := by
  dsimp only
  grind

--@ 34180 34184 34186 | 犬只调查拒答罚款至少二十，与证费解缴同入地方款并须另记动物收支，不以证件公开登记替代 | §§147、149、150，已收款、实际入库净证费，排除其他进出，不解释书记员留款单位，调查对象不限有证
theorem dogLedger (netFees fine expenditure balance : Nat) (minimum : fine ≥ 20)
    (entries : balance + expenditure = netFees + fine) :
    balance + expenditure ≥ netFees + 20 ∧
    (balance = netFees ↔ expenditure = fine) := by omega

--@ 34158 34188 34192 | 犬只扣留七日后可供领养仍需无病、至少三元及十八岁受领人，令状表式不能抹去年龄门槛 | §§136A、151A、153，固定为宠物照管、无其他命令、留置条件均已核，许可非强制
theorem adoption (detained price age : Nat) (healthy : Bool) :
    let form := detained ≥ 7 ∧ price ≥ 3 ∧ healthy = true
    let adopt := form ∧ age ≥ 18
    (form ∧ ¬adopt ↔ form ∧ age < 18) ∧
      (detained=7 → price=3 → healthy=true → (adopt ↔ age ≥ 18)) := by
  dsimp only
  grind

--@ 34187 34188 | 动管员与市镇均不得将所管动物转给列明研究或经销主体，满七日不解除这一限制 | §§151(b)、151A，固定有联邦注册或许可、非普通个人领养、以机关控制动物转交
theorem researchRecipient (officer municipality facility dealer : Bool) (days : Nat) :
    let barred := (officer || municipality) && (facility || dealer)
    (officer = true ∨ municipality = true → days ≥ 7 →
      (barred = true ↔ facility = true ∨ dealer = true)) ∧
      (dealer = true → officer = true → barred = true) := by
  dsimp only
  grind

--@ 34188 34191 34192 | 十月、元月、四月和任满报回不可替代个案三十日副本和两年保存 | §§151A(b)、152、153，取四个不同报回日，个案起算外给，未声称覆盖同日合并
theorem returns (oct jan apr term : Bool) (copyDays archiveMonths : Nat) :
    let warrant := oct && jan && apr && term
    let file := copyDays ≤ 30 ∧ archiveMonths ≥ 24
    (warrant = true ∧ ¬file ↔ oct=true ∧ jan=true ∧ apr=true ∧ term=true ∧
      (copyDays>30 ∨ archiveMonths<24)) := by
  dsimp only
  grind

--@ 34189 | 道路受伤犬猫救护覆盖至辨明主人或二十四小时较早者，未知主人地方支付上界二百五十 | §151B，仅比较合格兽医费用条款，不推完整支付或医学义务
theorem emergencyBill (identified hours billed : Nat) :
    let cutoff := min identified 24
    (hours ≤ cutoff ↔ hours ≤ identified ∧ hours ≤ 24) ∧
    (identified > 24 → billed > 250 → cutoff=24 ∧ min billed 250=250) := by omega

--@ 34190 | 任职十二月内培训优先并不替代私人课程报销批准 | §151C，依基金可用、已开设课程，仅核必要条件
theorem animalCourse (months : Nat) (privateCourse approved : Bool) :
    let preference := months ≤ 12
    let reimbursementGate := !privateCourse || approved
    (preference ∧ reimbursementGate = false ↔
      months ≤ 12 ∧ privateCourse = true ∧ approved = false) := by
  dsimp only
  grind

--@ 34194 34197 | 同一未满七岁受伤者的侵权与危险犬程序均有有利推定，覆盖事实集合并不完全相同 | §§155、157(a)，推定可反驳，固定未成年，其他侵权不必等于犯罪，也不把判责当危险认定
theorem youngVictim (age : Nat) (crime otherTort provoked trespass : Bool) :
    let minorPresumption := age < 7
    let civil := otherTort || trespass || provoked
    let review := crime || trespass || provoked
    (minorPresumption ∧ civil ≠ review ↔
      age < 7 ∧ otherTort ≠ crime ∧ trespass = false ∧ provoked = false) := by
  dsimp only
  grind

--@ 34194 34195 | 官方警犬致损侵权抗辩不决定警员获防御费补偿，州与地方的代理人要求各异 | §§155、155A，固定职务照管、已被诉及费用，未成年人另核，只取所有人或饲养人路径
theorem indemnity (civilException state attorneyGeneral municipalCounsel : Bool) :
    let civilGate := !civilException
    let reimbursed := if state then attorneyGeneral else municipalCounsel
    (civilGate = false ∧ reimbursed = true ↔
      civilException = true ∧ ((state=true ∧ attorneyGeneral=true) ∨
        (state=false ∧ municipalCounsel=true))) := by
  cases state <;> simp

--@ 34158 34197 | 仅滋扰投诉不能直接作危险认定，危险投诉也可降认滋扰，合理迫近风险不需既有伤害 | §§136A、157(a)，固定可信证据、已公开听证，排除单纯叫声、品种及防卫等，必要条件非必须定性
theorem dogHearing (dangerComplaint injury threat nuisance : Bool) :
    let mayDanger := dangerComplaint && (injury || threat)
    let mayNuisance := nuisance
    (dangerComplaint = false → mayDanger = false) ∧
    (injury = false → threat = true → nuisance = true → dangerComplaint = true →
      mayDanger = true ∧ mayNuisance = true) := by
  simp
  grind

--@ 34197 34198 | 允许危险犬由未成年照管须核双方严格年龄，知情标准与转让告知的应知不同 | §§157、157A(b)(c)，危险已正式认定，固定许可照管或无告知转让，非一般犬
theorem dangerousTransfer (adultAge childAge : Nat) (actual constructive : Bool) :
    let custody := adultAge > 17 ∧ childAge < 17 ∧ actual=true
    let warning := actual || constructive
    (custody → warning=true) ∧
    (childAge=17 → ¬custody) ∧
      (actual=false → constructive=true → warning=true ∧ ¬custody) := by
  dsimp only
  grind

--@ 34197 | 违反命令扣押，十日原审查及七日返还申请起算不同 | §157(d)(h)，固定饲养人违反、有权机关处理，主人收到扣押通知，排除野生或其他特别事实
theorem orderNotice (order notice request : Nat) (h : order ≤ notice ∧ notice ≤ request) :
    let review := request ≤ order+10
    let returned := request ≤ notice+7
    (returned ∧ ¬review → notice-order ≥ 4) ∧
    (review ∧ ¬returned → notice-order ≤ 2) ∧
      (notice = order + 3 → (review ↔ returned)) := by omega

--@ 34200 34209 34203 | 同一牲畜损失既可具三倍请求要素又可具地方估价要素，已选任一救济不可再走另一条 | §§159、161、166，固定危险犬已认定后伤畜、发生在犬主地外，法定选择以实际启动为准，不计算可获总赔
theorem routes (direct city : Bool) (damage : Nat) (h : damage > 0) :
    let compatible := !(direct && city)
    (compatible = true → direct = true → city = false) ∧
      (compatible = true → city = true → direct = false) ∧ 3 * damage > damage := by
  dsimp only
  grind

--@ 34159 34204 | 自己另养未领证三月至六月的普通犬，即使个犬领证门尚未到，按未持证字面也可能被排除牲畜补偿 | §§137、161、161A，第三方犬致害、受损者自有另一未领证犬，单一无例外、无地方加严，比较状态与违反义务两读，非实际拒赔
theorem licenceGap (months : Nat) (licensed : Bool) :
    let required := months > 6
    let literal := months ≥ 3 ∧ licensed=false
    let violation := literal ∧ required
    (literal ∧ ¬violation ↔ 3 ≤ months ∧ months ≤ 6 ∧ licensed=false) ∧
      (violation → literal) := by
  dsimp only
  grind

--@ 34203 34204 | 估损超过百元用三人宣誓而非依最终给付额判，公平市值封顶可能压到百元以下 | §§161、161A，合格畜禽和适格受损人、初估与核定前损失相同，只取金额上界
theorem appraisal (damage market : Nat) :
    let panel := if damage > 100 then 3 else 1
    (panel = 3 ∧ min damage market ≤ 100 ↔ damage > 100 ∧ market ≤ 100) ∧
      (damage = 100 → panel = 1) := by
  dsimp only
  split <;> omega

--@ 34203 34208 34215 | 地方核令偿付后的对犬主侵权请求，与证据和偿付能力信念均有且未先和解时的起诉义务不同 | §§161、165、171，固定畜禽损害已报告，仅核已命金额与起诉条件，不推必收回
theorem recoup (ordered : Nat) (sufficient solvent settled : Bool) :
    let mustSue := sufficient && solvent && !settled
    (ordered > 0 ∧ mustSue=false ↔ ordered>0 ∧
      (sufficient=false ∨ solvent=false ∨ settled=true)) := by
  dsimp only
  grind

--@ 34202 34206 34207 | 约束担保准备七日剔除周日及假日，另一听证后命令二十四小时不以此延长 | §§160、163–164，假设各自前提齐备、已分别通知、只比较时钟，不涉及具体强制处置
theorem livestockClocks (excluded elapsed : Nat) (h : excluded ≤ elapsed) :
    let eligibleDays := elapsed - excluded
    (eligibleDays ≤ 7 ∧ elapsed > 7 ↔ 7 < elapsed ∧ elapsed ≤ 7+excluded) ∧
      (elapsed=2 → 24 < elapsed*24 ∧ eligibleDays ≤ 7) := by omega

--@ 34210 34211 | 普遍约束令公告后二十四小时与个别送达后十二小时比较，送达滞后十二小时才重合 | §§167–168，公告程序合格且另交认证件，留置至多七日与每日四十元返还款另算
theorem restraint (lag days : Nat) (held : days ≤ 7) :
    ((lag+12 = 24) ↔ lag=12) ∧ ((lag+12<24) ↔ lag<12) ∧ 40*days ≤ 280 := by omega

--@ 34212 34219 | 地方官员拒行犬务或故意怠行时最低百元，向检察长官报告不替代行为地县区法院追收 | §§169、174，适格犬务及受损者，选择追收仅限此管辖授权，报告对象为地区检察官
theorem officerFine (refuses neglects will sameCounty : Bool) (amount : Nat) :
    let misconduct := refuses || (neglects && will)
    let route := misconduct = true ∧ sameCounty = true ∧ amount ≥ 100
    (route ∧ will = false ↔ refuses=true ∧ will=false ∧
      sameCounty=true ∧ amount ≥ 100) := by
  dsimp only
  grind

--@ 34217 34218 34197 | 地方增订不得抵触且不能按品种管犬，替代罚额不得低于四级表 | §§173、173A与157(c)，仅在当地另订程序的数额审查，滋扰特别路径保留
theorem localDogs (offence fee : Nat) (consistent breed : Bool) (h : offence ≥ 1) :
    let minimum := if offence=1 then 50 else if offence=2 then 100 else if offence=3 then 300 else 500
    let gate := consistent=true ∧ breed=false ∧ fee≥minimum
    (gate → fee≥50 ∧ breed=false ∧ offence≥1) ∧
      (offence≥4 → gate → fee≥500) ∧ (offence=3 → fee=200 → ¬gate) := by
  dsimp only
  grind

--@ 34221 34225 | 公路休息区牵引要求与未满六月不得户外拴系须区分手持牵引 | §§174B、174E(a)，固定正式休息区户外步行、仅审该拴系条款，不推其他动物福利合规
theorem handLeash (age : Nat) (hand tether : Bool) (separate : ¬(hand=true ∧ tether=true)) :
    let restraintOK := hand || tether
    let youngBar := age < 6 ∧ tether=true
    (age < 6 → (restraintOK=true ∧ ¬youngBar ↔ hand=true)) := by
  dsimp only
  grind

--@ 34196 34220 34188 | 事件报告与该章一般动物福利标准、紧急特别例外分别触发 | §§156、174A、151A，限定同时落入156报告及174A标准、exception为已满足151A紧急例外，不推仅紧急即足
theorem eventRecord (exception regular prompt owner officer police : Bool) :
    let standard := regular || exception
    let report := prompt && (owner || officer || police)
    (standard=true ∧ report=false ∧ regular=false ↔
      exception=true ∧ regular=false ∧
      (prompt=false ∨ (owner=false ∧ officer=false ∧ police=false))) ∧
    (exception=true → owner=false → officer=false → (report=true ↔ prompt=true ∧ police=true)) := by
  dsimp only
  grind

--@ 34223 34224 | 研究机构许可不利决定的双重认定与后续宠物领养合理努力的例外门独立 | §§174D、174D½，限法律资格与福利移交，固定双重适格机构、已通知听证，风险及症状评价作为独立输入
theorem placement (unfit publicAgainst risk symptoms newbornNeeds : Bool) :
    let denial := unfit && publicAgainst
    let placementException := risk || symptoms || newbornNeeds
    (publicAgainst=false → denial=false) ∧
      (placementException=false ↔ risk=false ∧ symptoms=false ∧ newbornNeeds=false) ∧
      (unfit=false → symptoms=true → denial=false ∧ placementException=true) := by
  simp
  grind

--@ 34226 | 非公务救助的预先报警等必要条件与公务人员移出后留书面通知分属不同路径 | §174F，限豁免文字核验，先行合理寻主、迫切危险及其余必要性要件固定，不推其他行为免责
theorem civilian (official callBefore stays noticeLeft : Bool) :
    let privateGate := !official && callBefore && stays
    let officialNoticeBreach := official && !noticeLeft
    (privateGate && officialNoticeBreach) = false ∧
      (noticeLeft=true → callBefore=false → privateGate=false) := by
  cases official <;> simp <;> grind

--@ 34228 | 年报三月三十日与委员会三月一日并非同一截止，准时申报仍可能晚于本年立法报告 | §174H(c)(d)，同一日历年三月，未假定委员会须含尚未收到的当年数据，个人记录不公开
theorem felineCalendar (day : Nat) (valid : 1 ≤ day ∧ day ≤ 31) :
    (day ≤ 30 ∧ day > 1 ↔ 2 ≤ day ∧ day ≤ 30) ∧
    (day=30 → day-1=29) ∧ (day≤1 → day=1) := by omega


--@ 34198 34199 | 饲养人初犯可并科，若把再犯或字作互斥则相同非零组合消失，违令扣押另不以公共安全威胁为条件 | §§157A(a)、158，违令事实作输入，限非野生，威胁只审该款最严处置必要性，未断言再犯解释或量刑
theorem enforcementOptions (fine days : Nat) (violation threat : Bool) (f : fine > 0) (j : days > 0) :
    let first := violation=true ∧ fine ≤ 500 ∧ days ≤ 60
    let later := violation=true ∧ ((fine ≤ 1000 ∧ days = 0) ∨ (fine = 0 ∧ days ≤ 90))
    let detention := violation
    let serious := detention && threat
    (first ∧ ¬later ∧ detention=true ∧ serious=false ↔
      violation=true ∧ fine ≤ 500 ∧ days ≤ 60 ∧ threat=false) ∧
      (first → fine ≤ 1000 ∧ days ≤ 90) ∧
      (violation=false → detention=false ∧ serious=false) := by
  dsimp only
  grind


/- Building regulation. The two readings change separate coordinates. -/
def liabilityScope (ordinary broad fire onlyFire controlled causal : Bool) :=
  (if broad then true else ordinary) && (!onlyFire || fire) && controlled && causal

--@ 34542 34592 | 将消防限定放宽与把通常建筑定义收窄可使个案净结果不变，若只改其一却会翻转 | §§1、51及Sheehan，固定通常定义内、建筑规范违反、控制和因果，ordinary 表示语境下仍属受保护建筑，比较解释步骤
theorem mixedUse (ordinary fire : Bool) :
    let old := liabilityScope ordinary true fire true true true
    let wide := liabilityScope ordinary true fire false true true
    let now := liabilityScope ordinary false fire false true true
    ((old != now) = (fire != ordinary)) ∧
    (old = now ∧ wide ≠ old ↔ ordinary=false ∧ fire=false) := by
  cases ordinary <;> cases fire <;> decide

--@ 34592 | 仅删除消防限制时，固定范围案件池全部责任门槛不变恰在没有可归责非消防项 | §51和Sheehan，案件池均属狭义适用场所且有建筑规范违反，未决定违反或民事赔偿额
theorem fireInert (causal fire : Nat → Bool) :
    (∀ i, liabilityScope true false (fire i) true true (causal i) =
      liabilityScope true false (fire i) false true (causal i)) ↔
    (∀ i, causal i = true → fire i = true) := by
  simp [liabilityScope]

--@ 34542 34564 34592 | 超四百座营业舞台剧院的牌照附款违反与控制人规范违反有别，刑诉另有书面通知满三十日与整改门 | §§1、35、51，固定适格布景舞台，持证人亦属控制人，排除其他场所，附款违反本身不假设也违反规范
theorem theatre (seats days : Nat) (condition code remedied : Bool) :
    let venue := seats > 400
    let licence := venue ∧ (condition=true ∨ code=true)
    let prosecution := venue ∧ code=true ∧ days≥30 ∧ remedied=false
    (prosecution → licence) ∧
    (licence ∧ ¬prosecution ↔ seats≥401 ∧ (condition=true ∨ code=true) ∧
      (code=false ∨ days<30 ∨ remedied=true)) := by
  dsimp only
  grind

--@ 34551 | 附随保险的安检建议损害免责须遇主动疏忽、造成状态、近因三者齐备才被本例外切断 | §16A，限定适格保险人、代理或员工及职务相关损害，提供和未提供都在范围，未判责任成立
theorem insurer (active created proximate : Bool) :
    let protection := !(active && created && proximate)
    ((protection != !active) = (active && (!created || !proximate))) ∧
    (created=false → protection=true) := by
  cases active <;> cases created <;> cases proximate <;> decide

--@ 34558 34559 34560 | 州议会大厦不直接套用一般私人建筑路径，但窗洁与电梯纳入，消防疏散另须计划演练且合作可请求 | §§2A–C，对比其他州有建筑，固定同用途、专项规则已颁，未将波士顿协作列为强制
theorem stateHouse (capitol special fireRule plans drills boston : Bool) :
    let ordinary := !capitol || special
    let bespoke := !capitol || (fireRule && plans && drills)
    (ordinary = false ∧ bespoke = true ↔
      capitol=true ∧ special=false ∧ fireRule=true ∧ plans=true ∧ drills=true) ∧
    (capitol=true → special=true → boston=false → ordinary=true) := by
  simp
  grind

--@ 34554 34579 | 十户多户公寓无障碍出口符号与独立照明均要，四至九户则仅命中此二条中的门锁门槛 | §§21D、3R，固定普通出租住宅、无书面豁免及机构例外，主门至少一自动、其他门锁合格，未排他法
theorem aptScope (units : Nat) (automatic others power symbol : Bool) :
    let locks := units>3 ∧ (automatic=false ∨ others=false)
    let lights := units≥10 ∧ (power=false ∨ symbol=false)
    (automatic=false → symbol=false → (locks ∧ ¬lights ↔ 4≤units ∧ units≤9)) ∧
    (lights → automatic=false → locks) := by
  dsimp only
  grind

--@ 34580 | 非住户业主无住户经理且另聘不住场经理时，面积二十平方英寸与双方联系方式缺一继续按日计 | §3S，固定出租、自有自然人、张贴位置合格及同一状态延续，金额仅罚金上界
theorem landlordNotice (area days : Nat) (resident owner manager : Bool) :
    let breach := resident=false ∧ (area<20 ∨ owner=false ∨ manager=false)
    let cap := if breach then 50*days else 0
    (cap > 500 ↔ days≥11 ∧ breach) ∧
    (resident=false → area=20 → owner=true → manager=false → cap=50*days) := by
  dsimp only
  split <;> grind

--@ 34555 34556 | 同在室外逃生楼梯，二十分钟以内也可阻碍通行而触发楼梯款，超过二十分钟即使未妨碍也触发外梯款 | §§22、23，固定业主明许放置且同处落入两定义，公害即刻成立，仅比较罚则门不累计
theorem stairway (minutes : Nat) (impedes : Bool) :
    let exterior := minutes > 20
    let stairs := impedes=true
    (stairs ∧ ¬exterior ↔ impedes=true ∧ minutes≤20) ∧
    (exterior ∧ ¬stairs ↔ minutes≥21 ∧ impedes=false) ∧
    (minutes=20 → ¬exterior) := by
  dsimp only
  grind

--@ 34562 | 城市学校书面通知满六月仍缺出口，百名联署与未拨用余额、成本百分之十五双重限额分开 | §32，计期已满的整月，同城公民或纳税人去重，固定未整改、用途相符，市长酌定
theorem schoolPetition (months people cost available grant : Nat) :
    let gate := months≥6 ∧ people≥100 ∧ grant≤available ∧ 100*grant≤15*cost
    (gate → 20*grant≤3*cost) ∧
    (months=6 → people=100 → cost=1000 → (gate ↔ grant ≤ min available 150)) := by
  dsimp only
  omega

--@ 34581 34582 34583 | 商业入口玻璃受安全材料及标识双重规制，雇员罚则例外不解除禁冒贴或合规材料标识要求 | §§3T–V，明知安装，非其他危险地点，员工系合规责任人的员工，label为真实完整标识或同式误贴
theorem glazing (commercial tested construction label employee : Bool) :
    let safe := tested && construction
    let markViolation := (commercial && safe && !label) || (!safe && label)
    let penalty := commercial && !safe && !employee
    (penalty=true → (markViolation = label)) ∧
    (employee=true → penalty=false) ∧
    (commercial=true → safe=true → label=false → markViolation=true ∧ penalty=false) := by
  dsimp only
  grind

--@ 34589 | 已按检查员指定在外墙增设逃生出口时，异议权不阻却但通行地役宽度一半仍为边界 | §43，限通行权而非公路伸出，整长度单位、固定有权安装者
theorem escape (width reach : Nat) (objected : Bool) :
    let permitted := fun _ : Bool => 2*reach ≤ width
    (permitted objected ↔ permitted (!objected)) ∧
      (permitted objected ∧ ¬permitted (!objected) → False) ∧
      (permitted objected ∧ 2*(reach+1)>width ↔ width=2*reach ∨ width=2*reach+1) := by
  dsimp only
  omega


--@ 34599 34546 | 开放于风雨的空弃建筑即使未认定危险也进入书面保护通知，州外人公证送达印证可足 | §§6、11，固定报称即事实、有权所有人、检查完成，公证仅取此充分途径，楼面图两部门另核
theorem exposed (empty weather danger away stamped : Bool) :
    let secure := empty && weather
    let written := secure || danger
    let evidence := written && away && stamped
    (evidence=true ∧ danger=false ↔ empty=true ∧ weather=true ∧ danger=false ∧
      away=true ∧ stamped=true) ∧ (away=false → evidence=false) := by
  simp
  grind

--@ 34548 34549 34599 | 同一危险报告触发地方立即检查，州检查员另需市镇请求，发现危险后强制处理与可提诉分开 | §§13、14、6，限本地建筑不取闲置支路，危险为检查结论，不判起诉或排除其他权源
theorem dualInspect (reported called found : Bool) :
    let state := reported && called
    let stateOrder := state && found
    let localOrder := reported && found
    ((stateOrder != localOrder) = (reported && found && !called)) ∧
      (reported=false → state=false) := by
  cases reported <;> cases called <;> cases found <;> decide

--@ 34640 34651 34547 | 逾期仍未遵令需勘查，危险报告即具待决禁令路径，随后拒绝与否决定地方强制门 | §§8、9、12，排除空弃及另有违章，合式报告已送且争议待决，无自动禁令或实际强制推断
theorem survey (missed uncorrected danger continues : Bool) :
    let panel := missed && uncorrected
    let interim := panel && danger
    let compulsory := interim && continues
    ((interim != compulsory) = (missed && uncorrected && danger && !continues)) ∧
      (uncorrected=false → interim=false) := by
  cases missed <;> cases uncorrected <;> cases danger <;> cases continues <;> decide

--@ 34651 34543 | 启动救济不阻执行，陪审撤销例外只在本命题中切断原通知日起追罚路径，工程债另核完工和交账 | §§9、10，固定合法程序、持续拒不履行及有权申请，日数按可罚整日，未裁决债务对撤销的抗辩
theorem ownerReview (days : Nat) (appeal annulled complete rendered : Bool)
    (h : annulled=true → appeal=true) :
    let debtGate := complete && rendered
    let minimum := if annulled then 0 else 100 * days
    (appeal=false → minimum=100*days) ∧
    (minimum>0 ∧ debtGate=false ↔ days≥1 ∧ annulled=false ∧
      (complete=false ∨ rendered=false)) := by
  dsimp only
  grind

--@ 34663 | 危屋处置波及他地，若当事人也持危屋权益即失本项，生效前三年内行为由生效日再起一年 | §9A，固定另地权益及法院属地，旧案于生效后申请，整周年，不推其他侵权或征收权
theorem abutter (yearsBefore yearsAfter : Nat) (interest : Bool) :
    let transitional := yearsBefore≤3 ∧ yearsAfter≤1 ∧ interest=false
    let ordinary := yearsBefore+yearsAfter≤1 ∧ interest=false
    (transitional ∧ ¬ordinary ↔ interest=false ∧ yearsBefore≤3 ∧
      yearsAfter≤1 ∧ yearsBefore+yearsAfter>1) ∧
    (yearsBefore=3 → yearsAfter=1 → interest=false → transitional ∧ ¬ordinary) := by
  dsimp only
  grind

--@ 34591 34597 34596 | 执法检查未遂阻挠也进五十到一百罚档及区院并行程序，衡平制止不服从须另核命令效力 | §§50、57、58，固定公务合法入内及适格建筑、检查员执行权限，仅核本章程序
theorem hinder (attempt actual openOrder : Bool) (fine : Nat) :
    let concurrent := (attempt || actual) = true ∧ 50≤fine ∧ fine≤100 ∧ 3≤(50:Nat) ∧ (50:Nat)≤52
    let restraint := openOrder=true
    (actual=false → (concurrent ∧ ¬restraint ↔ attempt=true ∧ 50≤fine ∧ fine≤100 ∧ openOrder=false)) ∧
    (fine=101 → ¬concurrent) := by
  dsimp only
  grind

--@ 34598 34600 | 地方检查员两种申请权不等，市镇本身可求移除，检查员一般执行须有权限，代拆费用再需业主违令 | §§59、60，固定违法建筑及有权法院、未列其他官员，仅核授权条件，波士顿推定不在内
theorem courtRoutes (inspector town authorized defaulted : Bool) :
    let process := inspector && authorized
    let removal := town || inspector
    let substitute := removal && defaulted
    (process=true → removal=true) ∧
      (substitute=true ∧ process=false ↔ (town=true ∨ inspector=true) ∧
        defaulted=true ∧ (inspector=false ∨ authorized=false)) := by
  dsimp only
  grind

--@ 34561 34586 34587 | 两年副学士可过地方检查员资历支路而不及主管，采纳任期与兼职条款后不得因前任余期缩短任期或查本人项目 | §§3、3Y、3Z，固定适格专业、其他知识与证照、无等同认定，合格兼职人员，只对比接任时长与自查
theorem partTime (supervision years : Nat) (assoc bachelor selfWork replacement : Bool) :
    let assistant := supervision≥5 ∨ assoc=true
    let chief := supervision≥5 ∨ bachelor=true
    let localGate := assistant ∧ years≥3 ∧ (selfWork=false ∨ replacement=true)
    (localGate ∧ ¬chief ↔ supervision<5 ∧ assoc=true ∧ bachelor=false ∧ years≥3 ∧
      (selfWork=false ∨ replacement=true)) ∧
    (years=2 → ¬localGate) := by
  dsimp only
  grind

--@ 34561 34662 | 无地方检查员时三十日州员临时授权及成本偿还，不得以临时身份剥夺已参加培训者薪假权益 | §§3、99，主管已批准指派、空缺持续、参加指定培训，正常权利与实际成本各自给定
theorem interimCourse (duration charge cost : Nat) (payLoss vacationLoss : Bool) :
    let term := duration≤30
    let chargeOK := charge=cost
    let training := payLoss=false ∧ vacationLoss=false
    (term ∧ chargeOK ∧ ¬training ↔ duration≤30 ∧ charge=cost ∧
       (payLoss=true ∨ vacationLoss=true)) ∧ (duration=31 → ¬term) := by
  dsimp only
  grind

--@ 34566 34654 | 历史区外观冲突优先与旧许可六个月内开工善意持续分别阻却新规范，删除一门不一定改变结果 | §§3A、92，合法生效前许可且按证开工，冲突仅取法定区外观，排除桥梁，适用改变只取两项
theorem existingPermit (months : Nat) (continuous historic conflict : Bool) :
    let grandfather := months≤6 ∧ continuous=true
    let district := historic=true ∧ conflict=true
    let changed := ¬grandfather ∧ ¬district
    (¬(changed ↔ ¬district) ↔ grandfather ∧ ¬district) ∧
      (months=6 → continuous=true → ¬changed) := by
  dsimp only
  grind

--@ 34594 34601 | 专业图纸免盖章并不使新建许可免除签发后七日向估价员通知，盖章不解除另法禁止执业 | §§54A、61，固定新建且地方已发证，免章依c.112两条外给，通知含姓名与地址
theorem sealNotice (stamped exempt prohibited : Bool) (delay : Nat) :
    let plans := (stamped || exempt) && !prohibited
    let notice := delay ≤ 7
    (plans=true ∧ stamped=false ∧ ¬notice ↔
      exempt=true ∧ prohibited=false ∧ stamped=false ∧ delay≥8) ∧
      (prohibited=true → plans=false) := by
  dsimp only
  grind

--@ 34573 34577 | 受雇布线完工、书面不准、申诉听证和裁定至法院救济五段最多一百二十日，开工另有五日通知 | §§3L、3P，完工即书面通知，各段即时送达、无展期且不计合理时限缩短，申诉有效
theorem wiring (start refusal entry hearing decision suit : Nat)
    (h : start≤5 ∧ refusal≤5 ∧ entry≤refusal+10 ∧ hearing≤entry+30 ∧
      decision≤hearing+45 ∧ suit≤decision+30) :
    suit≤120 ∧ (suit=120 → refusal=5 ∧ entry=15 ∧ hearing=45 ∧ decision=90) ∧
      (suit=120 → start≤5) := by omega

--@ 34575 34576 | 波士顿燃气许可与他地先行通知有别，特种替代只及特定镇 | §§3N、3O，按成文文字，另行制规或转引有效性未推，固定合格候补及证明，非容器许可
theorem gasOffice (boston permit notice town sole unavailable : Bool)
    (h : boston=true → town=false) :
    let filing := if boston then permit else notice
    let special := town && sole && unavailable
    (special=true → filing=notice) ∧
    ((filing != notice) = (boston && (permit != notice))) := by
  dsimp only
  grind

--@ 34578 | 既有护理院二十五床只在确因规模不需或不可行等条件下走替代，新建则原则上全院 | §3Q，固定适格持证，旧院无增改、只看床数理由，听证后主管认定必要另核，非实务建议
theorem sprinkler (beds : Nat) (newHome hearing necessary impractical : Bool) :
    let throughout := newHome
    let oldRule := !newHome && hearing && necessary
    let alternative := newHome=false ∧ beds≤25 ∧ impractical=true
    (beds=25 → impractical=false → ¬alternative) ∧
    (alternative → throughout=false) ∧
    (oldRule=true ∧ ¬alternative ↔ newHome=false ∧ hearing=true ∧
      necessary=true ∧ (beds≥26 ∨ impractical=false)) := by
  dsimp only
  grind


--@ 34584 | 若§15两个发证入口都无实例则§3W附加要求空转，要求书有文字不等于已核实际符合 | c.143 §3W，限定所引旧证或要求书，废止事实及替代程序在外，空转不等于免除无障碍
theorem crossReference (certificate specification conforms requiresAccess : Bool) :
    let additional := (certificate=true → conforms=true) ∧
      (specification=true → requiresAccess=true)
    (certificate=false → specification=false → additional) ∧
      (conforms=false → requiresAccess=false →
       (additional ↔ certificate=false ∧ specification=false)) ∧
      (certificate=true → requiresAccess=true → conforms=false → ¬additional) := by
  dsimp only
  grind

--@ 34656 34658 34659 34544 | 专项规范一般免普通处罚与公众提改，专项能源伸展规范仍可上诉，漏写反例外恰少这一类 | §§94(a)、96、97、100，部门专项节能属于专项，固定违反且及时上诉、适格人及普通提案，排除独立特别罚
theorem stretchAppeal (special stretch : Bool) (h : stretch=true → special=true) :
    let penalty := !special
    let petition := !special
    let appeal := !special || stretch
    ((penalty,petition,appeal) = (false,false,true) ↔ stretch=true) ∧
      ((appeal != !special) = stretch) ∧ (penalty=true → appeal=true) := by
  cases special <;> cases stretch <;> simp_all

--@ 34656 34659 | 至少每五年修订不取代提案提前六十日、最后听证后九十日多数通过、登记后四十五日发送 | §§94(h)、97，普通规则、定期听证、首次无重大修改，分别计两段上限不含登记耗时，取全会严格多数，题设人数为非负，固定不迟延的其他条件
theorem codeRevision (years lead vote copy yes size : Nat) (h : yes≤size) :
    let timetable := years≤5 ∧ lead≥60 ∧ vote≤90 ∧ copy≤45
    let passed := 2*yes>size
    (timetable → vote+copy≤135) ∧
      (vote+copy=135 → timetable → vote=90 ∧ copy=45) ∧
      (timetable → passed → yes > size-yes) ∧
      (years=5 → lead=59 → ¬timetable) := by
  dsimp only
  omega

--@ 34657 34544 | 减排目标可容差别待遇仍不得影响住户健康安全，三人听证组多数不能补足目标门 | §§95(c)、100，仅核减排优待路径、两票同意及与目标一致的必要条件，不推上诉会可自行改标准
theorem carbon (votes : Nat) (emission safe : Bool) (h : votes≤3) :
    let permissible := votes≥2 ∧ emission=true ∧ safe=true
    ((permissible ∧ votes≠3) ↔ votes=2 ∧ emission=true ∧ safe=true) ∧
      (safe=false → ¬permissible) := by
  dsimp only
  grind

--@ 34660 34544 | 住宅兼夜店消防命令上诉时限与听证、决定累计一百零五日，临危证据另影响停止程序 | §§97A(b)、100，限已送达积极命令而非不作为，固定直接州级申诉、无展期、合式申请，未推必准
theorem nightclubAppeal (file notice hearing decision : Nat) (peril : Bool)
    (h : file ≤ 45 ∧ notice≥file ∧ notice+10≤hearing ∧ hearing≤file+30 ∧ decision≤hearing+30) :
    let stay := !peril
    decision ≤ 105 ∧ notice ≤ 65 ∧
      (decision=105 → file=45 ∧ hearing=75 ∧ (stay=false ↔ peril=true)) := by
  dsimp only
  grind

--@ 34661 | 严于州规范的消防系统规定在无市政供水且四十五日内无书面决定时才进入视为批准款 | §98，仅比特别通道，完整收件当日为零，已过四十五日期满，逾期明示决定后效未推
theorem waterSilence (day : Nat) (water written yes : Bool) :
    let actual := written=true ∧ day≤45
    let silence := water=false ∧ ¬actual
    let special := water=false ∧ (¬actual ∨ yes=true)
    (silence ↔ water=false ∧ (written=false ∨ day≥46)) ∧
      (special ∧ ¬silence ↔ water=false ∧ actual ∧ yes=true) := by
  dsimp only
  grind

--@ 34665 34673 | 两章独居家庭共用楼梯口径并非包含链，两家在屋内做饭与三家均不做饭给出相反方向 | c.144、145各§2首支，限同幢独立家庭、共同楼梯，排除连排及住宿、公寓等列举路径，定义比较不判适用地域
theorem familyHouse (families : Nat) (cook : Bool) :
    let city := families≥2 ∧ cook=true
    let town := families>2
    (city ∧ ¬town ↔ families=2 ∧ cook=true) ∧
    (town ∧ ¬city ↔ families≥3 ∧ cook=false) := by
  dsimp only
  grind

--@ 34665 34673 | 同一直角交叉地块，两路最窄十六至十九与正面五十至七十之间可使两章角地区分双向翻转 | c.144、145各§2，位置均在纵深一百英尺内，不涉许可结论
theorem corner (narrow frontage : Nat) :
    let cities := narrow≥16 ∧ frontage≤50
    let towns := narrow≥20 ∧ frontage≤70
    (cities ∧ ¬towns ↔ 16≤narrow ∧ narrow≤19 ∧ frontage≤50) ∧
      (towns ∧ ¬cities ↔ narrow≥20 ∧ 51≤frontage ∧ frontage≤70) := by
  dsimp only
  omega

--@ 34668 34677 34670 | 两条同文的非住户代理备案与被贴违规告示实名登记独立，长租承租人列举严格逾十年 | c.144 §§95A、C及c.145 §60A，后者同引c.144 §2，另固定按各章适格所有人，仅c.144列举，不将承租身份等于所有人
theorem absentOwner (years : Nat) (resident posted : Bool) :
    let listed := years>10
    let attorney := !resident
    let ownName := posted
    (listed ∧ attorney=true ∧ ownName=false ↔
      years≥11 ∧ resident=false ∧ posted=false) ∧
      (years=10 → posted=true → resident=true → ¬listed ∧ ownName=true ∧ attorney=false) := by
  dsimp only
  grind

--@ 34668 34669 34677 34678 | 非住户未指定代理时两章均有书记员拟制，未收到回执不免原告宣誓，收到则还须提交 | c.144 §§95A、B与c.145 §§60A、B，分别假定适用且无贴告示事项，已向书记员送达，固定副本及时挂号要求回执，排除展期
theorem clerkProcess (designated affidavit received attached : Bool) :
    let route := !designated
    let proof := affidavit && (!received || attached)
    (route=true ∧ proof=true ∧ attached=false ↔
      designated=false ∧ affidavit=true ∧ received=false ∧ attached=false) ∧
      (received=false → affidavit=false → proof=false) := by
  dsimp only
  grind

--@ 34675 34676 | 镇内整屋或两套以上承租人的四月年报与登记代理亲收命令提前十日独立 | c.145 §§59、60，固定非所有人非控制承租人、无特款，代理已登记，限亲收认证副本，十日从宽按至少十日
theorem april (units month lead : Nat) (whole : Bool) :
    let must := whole=true ∨ units≥2
    let breach := must ∧ month≠4
    let served := lead≥10
    (breach ∧ served ∧ units=1 ↔
      whole=true ∧ month≠4 ∧ lead≥10 ∧ units=1) ∧
    (month=4 → lead=9 → ¬breach ∧ ¬served) := by
  dsimp only
  grind


--@ 34660 | 混合夜店住宅的全楼喷淋规定仅在核准日门、容纳百人及至少一住宅同时达到时切入 | §97A(a)，固定夜店、新建或重大改建，许可年日以年月日数字升序，另有更严规则不排除
theorem mixedNightclub (capacity homes permitDate : Nat) :
    let rule := capacity≥100 ∧ homes≥1 ∧ permitDate≥20041201
    let wrong := capacity≥100 ∧ permitDate≥20041201
    (wrong ∧ ¬rule ↔ capacity≥100 ∧ homes=0 ∧ permitDate≥20041201) ∧
      (capacity=100 → homes=1 → permitDate=20041201 → rule) := by
  dsimp only
  omega


--@ 20115 20116 | 规章会五人、上诉会四人刚够议事时，一人因直接私权不得参与对两会的边界不同 | §§11、11A，假定按全额八席与七席计多数，回避者不计本事项参加人员，未判现实回避是否降低法定分母
theorem recusal (present : Nat) (h : 1 ≤ present ∧ present ≤ 7) :
    let loses := fun total : Nat => 2*present > total ∧ 2*(present-1) ≤ total
    (loses 8 ↔ present=5) ∧ (loses 7 ↔ present=4) ∧
      ¬(loses 8 ∧ loses 7) := by
  dsimp only
  omega

end MA.Permits58
#print axioms MA.Permits58.thirdUnit
#print axioms MA.Permits58.unlicensed
#print axioms MA.Permits58.receiptLag
#print axioms MA.Permits58.sanitation
#print axioms MA.Permits58.conditionalPost
#print axioms MA.Permits58.additionalCharge
#print axioms MA.Permits58.registerFault
#print axioms MA.Permits58.cureGap
#print axioms MA.Permits58.singleViolation
#print axioms MA.Permits58.buyerReport
#print axioms MA.Permits58.ruleSources
#print axioms MA.Permits58.reprisal
#print axioms MA.Permits58.majorityGap
#print axioms MA.Permits58.distinctClocks
#print axioms MA.Permits58.renewedOffer
#print axioms MA.Permits58.newOwnerWarning
#print axioms MA.Permits58.innPacket
#print axioms MA.Permits58.allergy
#print axioms MA.Permits58.season
#print axioms MA.Permits58.offenceBands
#print axioms MA.Permits58.teaAndSoda
#print axioms MA.Permits58.roomEvidence
#print axioms MA.Permits58.streetCart
#print axioms MA.Permits58.localVisit
#print axioms MA.Permits58.massageScope
#print axioms MA.Permits58.collections
#print axioms MA.Permits58.gallery
#print axioms MA.Permits58.commercialGap
#print axioms MA.Permits58.fence
#print axioms MA.Permits58.leaseDealer
#print axioms MA.Permits58.dealerBond
#print axioms MA.Permits58.classThree
#print axioms MA.Permits58.printout
#print axioms MA.Permits58.dealerInspection
#print axioms MA.Permits58.scrapTitle
#print axioms MA.Permits58.corridor
#print axioms MA.Permits58.screenLand
#print axioms MA.Permits58.junkEntry
#print axioms MA.Permits58.penaltyPriority
#print axioms MA.Permits58.agreement
#print axioms MA.Permits58.roundedGap
#print axioms MA.Permits58.partialNotice
#print axioms MA.Permits58.boundaryNotice
#print axioms MA.Permits58.separateDenominators
#print axioms MA.Permits58.noticeInert
#print axioms MA.Permits58.futurePawn
#print axioms MA.Permits58.revocationEntry
#print axioms MA.Permits58.apparel
#print axioms MA.Permits58.surplus
#print axioms MA.Permits58.pawnThreshold
#print axioms MA.Permits58.pawnInterest
#print axioms MA.Permits58.stolenArticle
#print axioms MA.Permits58.pawnBook
#print axioms MA.Permits58.toolRegister
#print axioms MA.Permits58.ticketNumber
#print axioms MA.Permits58.holdOrder
#print axioms MA.Permits58.fallback
#print axioms MA.Permits58.earlyPledge
#print axioms MA.Permits58.occupiedMortgage
#print axioms MA.Permits58.defaultMonths
#print axioms MA.Permits58.receiptRemedies
#print axioms MA.Permits58.aggregateDebt
#print axioms MA.Permits58.loanBusiness
#print axioms MA.Permits58.nullity
#print axioms MA.Permits58.priorRate
#print axioms MA.Permits58.offices
#print axioms MA.Permits58.securitiesInquiry
#print axioms MA.Permits58.reporting
#print axioms MA.Permits58.charter
#print axioms MA.Permits58.securityRelease
#print axioms MA.Permits58.receipts
#print axioms MA.Permits58.defaultRate
#print axioms MA.Permits58.composite
#print axioms MA.Permits58.delinquency
#print axioms MA.Permits58.cardRefund
#print axioms MA.Permits58.advertised
#print axioms MA.Permits58.bowling
#print axioms MA.Permits58.substitution
#print axioms MA.Permits58.gamesAge
#print axioms MA.Permits58.coverCharge
#print axioms MA.Permits58.stageAgent
#print axioms MA.Permits58.stageCopies
#print axioms MA.Permits58.stageBond
#print axioms MA.Permits58.stageNames
#print axioms MA.Permits58.hearingVectors
#print axioms MA.Permits58.anotherShow
#print axioms MA.Permits58.circus
#print axioms MA.Permits58.cabaret
#print axioms MA.Permits58.apartment
#print axioms MA.Permits58.danceLight
#print axioms MA.Permits58.transfer
#print axioms MA.Permits58.delayedTickets
#print axioms MA.Permits58.ticketBondClocks
#print axioms MA.Permits58.replacement
#print axioms MA.Permits58.softwareNotice
#print axioms MA.Permits58.refundPreapproval
#print axioms MA.Permits58.ticketPrices
#print axioms MA.Permits58.ruleOffence
#print axioms MA.Permits58.danceSchool
#print axioms MA.Permits58.residence
#print axioms MA.Permits58.residenceInert
#print axioms MA.Permits58.wheel
#print axioms MA.Permits58.picnic
#print axioms MA.Permits58.refreshments
#print axioms MA.Permits58.boat
#print axioms MA.Permits58.pond
#print axioms MA.Permits58.escort
#print axioms MA.Permits58.hallCopy
#print axioms MA.Permits58.poolClosing
#print axioms MA.Permits58.rideClosure
#print axioms MA.Permits58.coverageCliff
#print axioms MA.Permits58.supervisors
#print axioms MA.Permits58.refusalStages
#print axioms MA.Permits58.manufacturer
#print axioms MA.Permits58.rideDay
#print axioms MA.Permits58.train
#print axioms MA.Permits58.documented
#print axioms MA.Permits58.competition
#print axioms MA.Permits58.bungee
#print axioms MA.Permits58.freshExam
#print axioms MA.Permits58.inspectionDate
#print axioms MA.Permits58.elevatorRoles
#print axioms MA.Permits58.elevatorOverlap
#print axioms MA.Permits58.elevatorMajority
#print axioms MA.Permits58.elevatorProjection
#print axioms MA.Permits58.appealsSeparate
#print axioms MA.Permits58.initialTerms
#print axioms MA.Permits58.memberPay
#print axioms MA.Permits58.boilerBoard
#print axioms MA.Permits58.inspectorOath
#print axioms MA.Permits58.serviceTravel
#print axioms MA.Permits58.accessFloors
#print axioms MA.Permits58.accessFraction
#print axioms MA.Permits58.specialisedReview
#print axioms MA.Permits58.acceptance
#print axioms MA.Permits58.interval
#print axioms MA.Permits58.accidentCopy
#print axioms MA.Permits58.expiredRoute
#print axioms MA.Permits58.stopClock
#print axioms MA.Permits58.fineCaps
#print axioms MA.Permits58.noStay
#print axioms MA.Permits58.elevatorRules
#print axioms MA.Permits58.elevatorAppeal
#print axioms MA.Permits58.costs
#print axioms MA.Permits58.licenceFines
#print axioms MA.Permits58.mechanicExam
#print axioms MA.Permits58.temporary
#print axioms MA.Permits58.parityRenewal
#print axioms MA.Permits58.ropeTow
#print axioms MA.Permits58.stayContrast
#print axioms MA.Permits58.trailMarking
#print axioms MA.Permits58.skiNotice
#print axioms MA.Permits58.skiAccident
#print axioms MA.Permits58.tramFine
#print axioms MA.Permits58.classification
#print axioms MA.Permits58.filmScope
#print axioms MA.Permits58.projector
#print axioms MA.Permits58.nitrate
#print axioms MA.Permits58.fifthDog
#print axioms MA.Permits58.sixthMonth
#print axioms MA.Permits58.arrivingPuppy
#print axioms MA.Permits58.kennelDelivery
#print axioms MA.Permits58.kennelReview
#print axioms MA.Permits58.dogBan
#print axioms MA.Permits58.shopException
#print axioms MA.Permits58.feesCompared
#print axioms MA.Permits58.seniorWaiverInert
#print axioms MA.Permits58.shelterSale
#print axioms MA.Permits58.marketAnimals
#print axioms MA.Permits58.physician
#print axioms MA.Permits58.municipalTransfer
#print axioms MA.Permits58.dogLedger
#print axioms MA.Permits58.adoption
#print axioms MA.Permits58.researchRecipient
#print axioms MA.Permits58.returns
#print axioms MA.Permits58.emergencyBill
#print axioms MA.Permits58.animalCourse
#print axioms MA.Permits58.youngVictim
#print axioms MA.Permits58.indemnity
#print axioms MA.Permits58.dogHearing
#print axioms MA.Permits58.dangerousTransfer
#print axioms MA.Permits58.orderNotice
#print axioms MA.Permits58.routes
#print axioms MA.Permits58.licenceGap
#print axioms MA.Permits58.appraisal
#print axioms MA.Permits58.recoup
#print axioms MA.Permits58.livestockClocks
#print axioms MA.Permits58.restraint
#print axioms MA.Permits58.officerFine
#print axioms MA.Permits58.localDogs
#print axioms MA.Permits58.handLeash
#print axioms MA.Permits58.eventRecord
#print axioms MA.Permits58.placement
#print axioms MA.Permits58.civilian
#print axioms MA.Permits58.felineCalendar
#print axioms MA.Permits58.enforcementOptions
#print axioms MA.Permits58.mixedUse
#print axioms MA.Permits58.fireInert
#print axioms MA.Permits58.theatre
#print axioms MA.Permits58.insurer
#print axioms MA.Permits58.stateHouse
#print axioms MA.Permits58.aptScope
#print axioms MA.Permits58.landlordNotice
#print axioms MA.Permits58.stairway
#print axioms MA.Permits58.schoolPetition
#print axioms MA.Permits58.glazing
#print axioms MA.Permits58.escape
#print axioms MA.Permits58.exposed
#print axioms MA.Permits58.dualInspect
#print axioms MA.Permits58.survey
#print axioms MA.Permits58.ownerReview
#print axioms MA.Permits58.abutter
#print axioms MA.Permits58.hinder
#print axioms MA.Permits58.courtRoutes
#print axioms MA.Permits58.partTime
#print axioms MA.Permits58.interimCourse
#print axioms MA.Permits58.existingPermit
#print axioms MA.Permits58.sealNotice
#print axioms MA.Permits58.wiring
#print axioms MA.Permits58.gasOffice
#print axioms MA.Permits58.sprinkler
#print axioms MA.Permits58.crossReference
#print axioms MA.Permits58.stretchAppeal
#print axioms MA.Permits58.codeRevision
#print axioms MA.Permits58.carbon
#print axioms MA.Permits58.nightclubAppeal
#print axioms MA.Permits58.waterSilence
#print axioms MA.Permits58.familyHouse
#print axioms MA.Permits58.corner
#print axioms MA.Permits58.absentOwner
#print axioms MA.Permits58.clerkProcess
#print axioms MA.Permits58.april
#print axioms MA.Permits58.mixedNightclub
#print axioms MA.Permits58.recusal
