import Std
namespace MA.Secured46
/- Future advances. Day 0 is the comparison event. Knowledge starts
   at the beginning of the stated day and persists. No prior commitment
   in the first tests. Compare separate transactions only. -/
def lienWins (learn advance : Nat) := 45 < advance ∧ learn ≤ advance
def buyerFree (learn advance : Nat) := min learn 45 < advance
--@ 29905 29876 | 未来垫款相同日序下，非正常经营买家能摆脱担保而留置债权人不获本款优先，恰在早知后至第45日或第45日后至晚知前 | 对照购买与成为留置债权人两组不同事实，非应收款买家等例外、无承诺、日初知悉
theorem twoIntervals (learn advance : Nat) :
    (buyerFree learn advance ∧ ¬lienWins learn advance) ↔
    (learn < advance ∧ advance ≤ 45) ∨ (45 < advance ∧ advance < learn) := by
  unfold buyerFree lienWins;omega
--@ 29905 | 在同一知悉偏移下若留置债权人通过本款垫款测试，独立买卖方案的买家也通过时间测试 | 无承诺，无(c)排除，比较布尔结果，不把两权人当同一主体
theorem direction (learn advance : Nat) :
    lienWins learn advance → buyerFree learn advance := by unfold buyerFree lienWins; omega
--@ 29905 | 两种未来垫款测试对每个垫款日完全相同，恰好在第45日或第46日才知悉 | 整数日，严格晚于知悉与垫款时已知悉区分；无承诺或另款例外
theorem equality (learn : Nat) :
    (∀ a, buyerFree learn a ↔ lienWins learn a) ↔ learn = 45 ∨ learn = 46 := by
  unfold buyerFree lienWins
  constructor
  · intro h
    have a := h 45
    have b := h 46
    omega
  · intro h a;omega
--@ 29905 | 第45日期满时才在不知情下作出承诺且该时点已达45日期满，知情后第46日或更晚垫款，留置款承诺例外仍可用，买家款承诺例外已不具备 | 假定承诺恰在期满时、知情在后、垫款时已知；无消费等外法变化
theorem promiseEndpoint (commitment learn advance : Nat)
    (c : commitment = 45) (h : commitment < learn) (g : learn ≤ advance) :
    buyerFree learn advance ∧ lienWins learn advance ∧
    commitment < learn ∧ ¬(commitment < learn ∧ commitment < 45) := by
  unfold buyerFree lienWins; omega
--@ 29905 29904 29891 29894 | 仅自动或临时完善的无合格承诺垫款按垫款日排位，改用原完善日会翻转严格先后次序的完整条件 | 两个担保权相争，无中断，另一方时间固定，无其他提前备案及特殊顺位、同日不算严格反转
theorem advanceRank (original other advance : Nat) (h : original ≤ advance) :
    ((original < other ∧ other < advance) ∨ (advance < other ∧ other < original)) ↔
    original < other ∧ other < advance := by omega

/- Change of governing law. Calendar month indices at matching anniversaries. -/
def relocate (old moved : Nat) := min old (moved+4)
def transfer (old passed : Nat) := min old (passed+12)
--@ 29898 29883 29889 | 自然人迁居与跨州转给成为债务人的他人，若同日发生于两套独立方案，一年路径独有的及时补完善区间为第4个月起至较早界点之前 | 住所地变更有效，两种场景分别仅有一种变更，普通非占有担保，旧法失效日相同，严格在界点前
theorem moveGap (old event redo : Nat) :
    (redo < transfer old event ∧ ¬redo < relocate old event) ↔
    event+4 ≤ redo ∧ redo < old ∧ redo < event+12 := by unfold relocate transfer;omega
--@ 29898 29907 | 移转给外州新债务人后若原法至迟第四个月届满，两种路径都受原截止限制，跨州一年路径不保证完整一年 | 仅测试无完善间断的前提，不判其他人设权已居劣后
theorem oldLaw (old event : Nat) :
    transfer old event = relocate old event ↔ old ≤ event+4 := by unfold transfer relocate;omega
--@ 29898 29875 29908 | 同日受让已有物并受原协议约束，转入物一年延续路径与新取得担保物四月路径截止差至多八个月，足八月仅当旧法还能维持一年 | 两类担保物分别符合(a)(3)与(i)，同一起点，未另发生迁居，不以继续完善推定优先
theorem eightMonths (old event : Nat) :
    transfer old event - relocate old event ≤ 8 ∧
    (transfer old event - relocate old event = 8 ↔ event+12 ≤ old) := by
  unfold transfer relocate;omega
--@ 29898 29908 29941 | 新债务人担保仅凭原名备案延续，遇另一经独立方法完善的担保可虽完善而顺位劣后 | 无多个原债务人特例，另一担保有效，原备案需仰赖§316(i)(1)或§508
theorem inherited (under316 under508 other independent : Prop) :
    ((under316 ∨ under508) ∧ ¬independent ∧ other) ↔
    (under316 ∧ other ∧ ¬independent) ∨ (under508 ∧ other ∧ ¬independent) := by grind
--@ 29885 29893 29898 29919 | 州证覆盖从合格申请和费用齐备起，若误从签证日起计四个月，假及时窗口长度恰是被旧法失效截断的签证延迟 | 另州完善物改受麻州权属证，适用购买人比较，未给无负担新证的另项特殊保护，旧法至少存四个月
theorem titleDelay (old delay : Nat) (h : 4 ≤ old) :
    min old (delay+4) - min old 4 = min delay (old-4) := by omega
--@ 29885 29898 29919 | 无负担提示的新证在四个月内签出时，可在一般四月窗口内已有满足签发后交付条件的受保护买方 | 合格申请及费用为零月，签后才给价并交付，非此类商人、不知情，原担保仍完善，整月观察
theorem cleanTitle (issue : Nat) :
    (∃ received, issue < received ∧ received < 4) ↔ issue ≤ 2 := by
  constructor
  · rintro ⟨n,h,g⟩;omega
  · intro h;exact ⟨issue+1,by omega⟩
--@ 29886 29898 29888 | 账户银行法域与信用证开证人法域变更适用各自四个月界点，若前者先变更，严格较早届满还要求旧法未先截断 | 分别独立样本，共同旧截止；开证人辖区是州，无仅靠§308(d)的例外
theorem jurisdiction (bank issuer old : Nat) :
    relocate old bank < relocate old issuer ↔ bank < issuer ∧ bank+4 < old := by
  unfold relocate;omega
--@ 29883 29884 29889 | 农产品留置与普通非占有担保完善可因产品地不同于合格住所地而适用不同法域 | 普通自然人，非凭证、非特殊物，仅比较完善的准据法与农产品留置，不扩大至所有优先规则
theorem farm (home crop district : Nat) (eligible : Bool) :
    ((if eligible then home else district) ≠ crop) ↔
    (eligible = true ∧ home ≠ crop ∨ eligible = false ∧ district ≠ crop) := by
  cases eligible <;> simp

/- Purchase money, proceeds and changed goods. -/
--@ 29865 29906 29890 | 已具购置款性质的普通设备可在收货后补完善，但相同延迟不能满足库存或农畜收货时已完善路径，差集恰1至20日 | 其余优先条件成立，无(g)竞合，按日初收货，日差零代表届时已完善
theorem stockGap (lag : Nat) :
    (lag ≤ 20 ∧ ¬lag = 0) ↔ 1 ≤ lag ∧ lag ≤ 20 := by omega
--@ 29906 29894 | 既有同类先备案触发通知，库存五年与农畜六个月的通知差集为提前7至60整月 | 分别对照、通知先收到且内容合格，按含最早日假设；不由临时完善自动免通知
theorem notification (lead : Nat) :
    (0 < lead ∧ lead ≤ 60 ∧ ¬(0 < lead ∧ lead ≤ 6)) ↔ 7 ≤ lead ∧ lead ≤ 60 := by omega
--@ 29906 29897 29909 | 可识别现金仍完善却错过库存优先的交货时间要件，恰在收款晚于向买家交付 | 原库存购置款条件满足，比较本项特别顺位，存款账户另按§327，无其他优先推论
theorem inventoryCash (delivered received : Nat) (cash : Prop) :
    (cash ∧ ¬(cash ∧ received ≤ delivered)) ↔ cash ∧ delivered < received := by
  by_cases h : cash <;> simp [h] <;> omega
--@ 29916 29906 | 设备收货后才成为不动产附着物，晚于普通购置款二十日仍可能在成为附着物后二十日内完成附着物备案 | 分别对物上担保和不动产在先权人，具场地权或占有，其他要件成立，无建设抵押例外
theorem fixtures (receive fixed filed : Nat) (h : receive ≤ fixed) :
    (receive+20 < filed ∧ filed ≤ fixed+20) ↔
    receive+21 ≤ filed ∧ filed-receive ≤ fixed-receive+20 := by omega
--@ 29897 29948 29946 | 仅凭同机关备案延续的非现金收益，原备案终止或届满若早于收益附着后第21日，收益完善不随即中断 | 原物已完善、原备案涵盖、非用现金收益购入，无其他完善依据，先确定实际备案终点
theorem laterEnd (attached stop : Nat) :
    max stop (attached+21) - stop = attached+21-stop := by omega
--@ 29897 29890 | 非现金收益无同处备案延续时，另行完善第20日仍能连续，第21日不合本条二十日条件 | 原物已完善，按日而非任意日内顺序，不主张日后不能重新完善
theorem proceeds (day : Nat) :
    (¬day ≤ 20 ∧ day ≤ 21) ↔ day=21 := by omega
--@ 29897 29918 29917 | 物品混同失去独立性时两已完善权利按混合时价值三比二等比例分担；与仍可识别的附合物区分 | 仅两项、可整分、同序且分配未达债权上限，比例模型不适用于仍可识别附合物
theorem mixture (x y n : Nat) (total : x+y=5*n) (ratio : 2*x=3*y) :
    x=3*n ∧ y=2*n := by omega
--@ 29915 29917 | 附合物担保权持续并不保证有权拆除，整体上另有优先占有留置时无法优于每位权利人 | 留置依普通经营服务、法定依占有有效，无相反规定，违约后，整体债权顺位独立认定
theorem remove (attached superior exceptionApplies : Prop) :
    (attached ∧ ¬(attached ∧ (¬superior ∨ exceptionApplies))) ↔
    attached ∧ superior ∧ ¬exceptionApplies := by grind

--@ 29875 29890 29892 29935 | 担保协议与其他附着条件齐备之前预先备案，完善时点不早于附着；若另约延后附着，须等较晚时点 | 普通备案路径，持续有效，条件时点包括价值和处分权
theorem attachment (filed conditions agreed : Nat) :
    max filed (max conditions agreed) - filed =
    max (conditions-filed) (agreed-filed) := by omega
--@ 29870 29875 29937 | 全部资产可通过备案担保物指示，却不能单靠此概括文字满足经认证协议中的担保物描述 | 假设无其他描述或替代占有、交付、控制，价值与处分权满足
theorem description (general detailed : Prop) :
    ((general ∨ detailed) ∧ ¬detailed) ↔ general ∧ ¬detailed := by grind
--@ 29876 29875 29891 | 消费品约定将来取得且非例外附合物，十日内取得权利与延后附着可以并存，不能因附着日晚于第十日排除 | 价款担保具备、无其他登记制度，价值日零，另约附着日期可晚
theorem afterAcquired (rights postpone : Nat) :
    (rights ≤ 10 ∧ 10 < max rights postpone) ↔ rights ≤ 10 ∧ 10 < postpone := by omega
--@ 29871 29872 29875 29892 | 买卖或租赁法定担保在债务人取得占有前，即使欠缺通常协议形式与备案，仍可同时享两项特则 | 枚举来源，其他要件齐，考察严格占有前，不推断之后当然失效
theorem special (now possession : Nat) (formal filed : Prop) :
    ((formal ∨ now < possession) ∧ (filed ∨ now < possession) ∧ ¬(formal ∧ filed)) ↔
    now < possession ∧ ¬(formal ∧ filed) := by grind
--@ 29891 29902 29893 | 普通家庭用品购置款担保附着时自动完善但未备案，仍有第二手家庭购买人免受其约束的时间窗口 | 个人用途双方，给价且不知，无占有或证书例外，无先于附着的购买
theorem resale (attached filed : Nat) :
    (∃ sale, attached ≤ sale ∧ sale < filed) ↔ attached < filed := by
  constructor
  · rintro ⟨d,h,g⟩; omega
  · intro h; exact ⟨attached,by omega⟩
--@ 29897 29902 29903 | 普通经营买受人仅知担保存在仍可能不受出卖人担保约束；承租人亦可能仅其租赁权不受约束，不能推出转让收益不再负担保 | 由出卖或出租方设权，无农场及占有例外，善意适格与收益可识别外给
theorem exchange (ordinary traceable released : Prop) :
    (ordinary ∧ traceable ∧ ¬(¬ordinary ∧ ¬released)) ↔ ordinary ∧ traceable := by grind
--@ 29871 29874 29900 29901 | 已售应收款卖方的拟制权利止于买方完善，寄售受托方的拟制权利以占有为界，两种对外路径可在不同日停止 | 两独立交易，均从零日开始，买家首次完善后持续，寄售排除(b)，仅对适格债权人与有偿买家
theorem deemed (perfected returned now : Nat) :
    (¬(now < perfected ↔ now < returned)) ↔
    min perfected returned ≤ now ∧ now < max perfected returned := by omega
--@ 29879 29882 29881 | 已售账款购买人即使因有追索而进入保管义务例外，也未因此进入普通账单答复及应收债务人解除义务 | 已占有相关担保物、追索为约定未付款追索，§210只比(b)普通路径
theorem recourse (buyer recourse possession : Prop) :
    (buyer ∧ possession ∧ (¬buyer ∨ recourse)) ↔ buyer ∧ possession ∧ recourse := by grind
--@ 29880 29881 29882 29986 | 同日收到三项合格请求，第11至14日答复仍在普通清单期限内，但两类十日解除均已过时 | 无余额与承诺，非出售，收款人已获转让通知，账户依协议控制，不判法定赔偿或实际损失
theorem release (day : Nat) :
    (day ≤ 14 ∧ ¬day ≤ 10) ↔ day=11 ∨ day=12 ∨ day=13 ∨ day=14 := by omega
--@ 29882 29986 | 半年一份免费答复、其余每份二十五美元上限，收费总上限首次等于单次五百美元法定金额需要二十一份 | 无合理原因未答复的赔偿与收费是两套独立对照，不抵销
theorem charge (count : Nat) : 25*(count-1) = 500 ↔ count = 21 := by omega
--@ 29866 29924 29877 | 保留支取权不妨碍已签三方控制协议的控制，客户单方面要求银行签约却不足 | 非开户行亦未成为客户，无其他控制路径，约定无须债务人再同意
theorem retained (request agreement access : Prop) :
    (request ∧ access ∧ ¬(agreement ∧ access)) ↔ request ∧ access ∧ ¬agreement := by grind
--@ 29866 29909 29922 29923 | 相较三方协议控制，成为账户客户的控制方式可同时优先于开户行并排除该行以对债务人债权抵销 | 两种控制方式分别成立，抵销债权归属单列，无相反银行约定
theorem setoff (customer debtorClaim : Prop) :
    (customer ∧ ¬(customer ∧ debtorClaim)) ↔ customer ∧ ¬debtorClaim := by grind
--@ 29866 29880 | 作为账户客户的担保方解除时足额返还或转入债务人账户，与协议控制发送解除说明区分 | 债务清讫无承诺，假定两路径单选，十日内，按余额全数、无拆分
theorem releaseAccount (pay transfer notice : Prop) :
    ((pay ∨ transfer) ∧ ¬notice) ↔ (pay ∧ ¬notice) ∨ (transfer ∧ ¬notice) := by grind
--@ 29867 29880 | 电子动产文书受让人即使系统足以确定其控制，若为买受人也不触发本款普通解除路径 | 清偿、无承诺、已收到合格请求，检验(b)(3)对象限制
theorem electronic (control buyer : Prop) :
    (control ∧ ¬(control ∧ ¬buyer)) ↔ control ∧ buyer := by grind
--@ 29869 29894 29933 | 排除信用证限制条款对设权的妨碍，不等于开证人或指定人已同意收益转让而形成控制 | 独立信用证权利，非从权利，无其他同意或适用惯例，未推定可直接收款
theorem letter (restriction issuer nominee : Prop) :
    (restriction ∧ ¬(issuer ∨ nominee)) ↔ restriction ∧ ¬issuer ∧ ¬nominee := by grind
--@ 29914 29909 29866 | 对存款账户有优先控制不当然追及已经划出的资金，受让人无串通时另受保护 | 已划付，账户担保有效，串通仅指与债务人串通侵害担保权
theorem funds (priority collusion : Prop) :
    (priority ∧ ¬(priority ∧ collusion)) ↔ priority ∧ ¬collusion := by grind
--@ 29920 29954 29949 | 初始邮址错误仍可已完善，但与依赖错误出资的另一已完善权利相比，劣后限度至多为其实际给价额 | 错误非缺失，部分给价可归因于合理信赖，未涉其他失效事由
theorem reliance (total unrelated : Nat) (h : unrelated ≤ total) :
    total - (total-unrelated) = unrelated := by omega
--@ 29904 29921 29907 | 仅凭较早备案原本领先的一方，对承受旧负担的物可因前权连续完善而转为劣后，另约让位独立存在 | 一般顺位条件齐，受让人设权本应只凭§322优先；不据未适用特则就肯定其他顺位
theorem displaced (earlier prior waived : Prop) :
    (earlier ∧ ¬(earlier ∧ ¬prior ∧ ¬waived)) ↔ earlier ∧ (prior ∨ waived) := by grind
--@ 29928 29929 29930 | 转让通知后尚未赚得的付款权仍可受善意修改约束，但同日新生的独立抗辩已不过通知前测试 | 商业账户，非同一交易抗辩，无放弃与例外，通知已认证有效
theorem revision (notice now : Nat) (earned : Prop) :
    ((¬earned ∨ now < notice) ∧ ¬now < notice) ↔
    ¬earned ∧ notice ≤ now := by by_cases h : earned <;> simp [h] <;> omega
--@ 29929 29930 | 有效通知已阻止完全履行合同的本款修改，但请求转让证明而未及时提供可恢复向让与人清偿的路径 | 非消费，已完全履行，付款在证明失期后，未获补正，不否定转让本身
theorem proofFailure (notified requested provided : Prop) :
    (notified ∧ (¬notified ∨ requested ∧ ¬provided)) ↔
    notified ∧ requested ∧ ¬provided := by grind

/- Time of a commitment and time of the advance are different inputs.
   Extensions are compared at the same offset from two different events. -/
def buyerWithPromise (knowledge promise advance : Nat) :=
  buyerFree knowledge advance ∧ ¬(promise < knowledge ∧ promise < 45)
def lienWithPromise (knowledge promise advance : Nat) :=
  lienWins knowledge advance ∧ ¬promise < knowledge
--@ 29905 29876 | 有承诺且先于知情时，两条承诺例外分歧要求承诺至早在四十五日期满，垫款又晚于四十五日 | 非普通经营买受人对比留置债权人，独立事件，承诺不晚于垫款，承诺时未知，日初计数
theorem promiseGap (k c a : Nat) (early : c < k) (ordered : c ≤ a) :
    (buyerWithPromise k c a ∧ ¬lienWithPromise k c a) ↔
    45 ≤ c ∧ 45 < a ∧ c ≤ a := by
  unfold buyerWithPromise lienWithPromise buyerFree lienWins;omega
--@ 29905 29876 | 若承诺时已知且承诺至迟垫款时作出，分歧仅剩早知路径，垫款最晚第四十五日 | 非普通经营买家、非应收款买方或寄售人，两个场景同偏移
theorem informed (k c a : Nat) (known : k ≤ c) (ordered : c ≤ a) :
    (buyerWithPromise k c a ∧ ¬lienWithPromise k c a) ↔
    k < a ∧ a ≤ 45 := by
  unfold buyerWithPromise lienWithPromise buyerFree lienWins;omega
--@ 29905 | 无承诺时知悉日若为46，两测试逐日一致；若第45日期满时另有未知情承诺，第46日明确分歧 | 承诺的时间是期满时点，垫款晚于知情事件，时间粒度假设见定义
theorem defeated :
    (∀ a, buyerFree 46 a ↔ lienWins 46 a) ∧
    buyerWithPromise 46 45 46 ∧ ¬lienWithPromise 46 45 46 := by
  exact ⟨(equality 46).mpr (by omega), (promiseGap 46 45 46 (by omega) (by omega)).mpr (by omega)⟩
--@ 29898 29875 29908 | 外州新债务人第3月取得新担保物且原备案还有效，一年路径第4月仍可续接转入旧物，四个月窗口已不能以该时点保持新物连续完善 | 初始转让与受约束日同为零，原法至第15月，严格早于到期，旧物和新物均无其他依据
theorem fourthMonth :
    3 < 4 ∧ 4 < transfer 15 0 ∧ ¬4 < relocate 15 0 := by
  unfold transfer relocate; decide
--@ 29897 29948 29946 | 第21日时仍可单靠同处备案条件延续当且仅当备案终止或届满晚于该日 | 适用收益路径(d)(1)且无现金或独立完善，按终止当时起失效
theorem dayTwentyOne (attach stop : Nat) :
    (attach+21 < max stop (attach+21)) ↔ attach+21 < stop := by omega

end MA.Secured46
#print axioms MA.Secured46.twoIntervals
#print axioms MA.Secured46.direction
#print axioms MA.Secured46.equality
#print axioms MA.Secured46.promiseEndpoint
#print axioms MA.Secured46.advanceRank
#print axioms MA.Secured46.moveGap
#print axioms MA.Secured46.oldLaw
#print axioms MA.Secured46.eightMonths
#print axioms MA.Secured46.inherited
#print axioms MA.Secured46.titleDelay
#print axioms MA.Secured46.cleanTitle
#print axioms MA.Secured46.jurisdiction
#print axioms MA.Secured46.farm
#print axioms MA.Secured46.stockGap
#print axioms MA.Secured46.notification
#print axioms MA.Secured46.inventoryCash
#print axioms MA.Secured46.fixtures
#print axioms MA.Secured46.laterEnd
#print axioms MA.Secured46.proceeds
#print axioms MA.Secured46.mixture
#print axioms MA.Secured46.remove
#print axioms MA.Secured46.attachment
#print axioms MA.Secured46.description
#print axioms MA.Secured46.afterAcquired
#print axioms MA.Secured46.special
#print axioms MA.Secured46.resale
#print axioms MA.Secured46.exchange
#print axioms MA.Secured46.deemed
#print axioms MA.Secured46.recourse
#print axioms MA.Secured46.release
#print axioms MA.Secured46.charge
#print axioms MA.Secured46.retained
#print axioms MA.Secured46.setoff
#print axioms MA.Secured46.releaseAccount
#print axioms MA.Secured46.electronic
#print axioms MA.Secured46.letter
#print axioms MA.Secured46.funds
#print axioms MA.Secured46.reliance
#print axioms MA.Secured46.displaced
#print axioms MA.Secured46.revision
#print axioms MA.Secured46.proofFailure
#print axioms MA.Secured46.promiseGap
#print axioms MA.Secured46.informed
#print axioms MA.Secured46.defeated
#print axioms MA.Secured46.fourthMonth
#print axioms MA.Secured46.dayTwentyOne
