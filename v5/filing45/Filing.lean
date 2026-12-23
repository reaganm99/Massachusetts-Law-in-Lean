import Std
namespace MA.Filing45
/- The request is sent on calendar day zero. The response reports an
   accurate as-of snapshot. No waiver changes the notification date.
   All time inputs below are elapsed calendar days unless labeled otherwise. -/
def inquiry (notify : Nat) := 20 ≤ notify ∧ notify ≤ 30
def listed (indexed notify : Nat) := indexed + 10 ≤ notify
def gap (snap indexed notify : Nat) :=
  inquiry notify ∧ snap < indexed ∧ listed indexed notify
--@ 29972 29958 29953 | 处置通知的查询路径可与十日前应列名册不重合，差集恰为查询快照日后至通知前十日已完成索引的有效备案 | 普通非消费品、正确姓名与机关、持续完善、无其他权利通知，假定备案与入索引同日，无放弃
theorem laterFiling (snap indexed notify : Nat) (h : inquiry notify) :
    gap snap indexed notify ↔ snap < indexed ∧ indexed ≤ notify-10 := by
  unfold gap listed inquiry at *
  omega
--@ 29972 29958 | 采用请求当日快照时，合规查询窗口内至少有十个至多二十个后续整数日会进入直接名单而未进快照 | 一日一时点，日数是潜在区间宽度，不假定每天机关营业，通知日等于实际发出日
theorem windowWidth (notify : Nat) (h : inquiry notify) :
    10 ≤ notify-10 ∧ notify-10 ≤ 20 := by unfold inquiry at h; omega
--@ 29972 29958 | 从第20日到第30日可自由选择通知日，较晚入索引者在至少一种排期被快照遗漏恰需在第1至20日入索引 | 请求当天快照、其他条件同上，按日历日计算
theorem someDate (idx : Nat) :
    (∃ n, gap 0 idx n) ↔ 1 ≤ idx ∧ idx ≤ 20 := by
  unfold gap inquiry listed
  constructor
  · rintro ⟨n,h⟩; omega
  · intro h; exact ⟨30,by omega⟩
--@ 29972 29958 | 所有允许的通知日均有同一遗漏时，入索引日的精确范围收窄至第1至10日 | 请求和快照同日，持续完善，无放弃与其他变化
theorem everyDate (idx : Nat) :
    (∀ n, inquiry n → gap 0 idx n) ↔ 1 ≤ idx ∧ idx ≤ 10 := by
  constructor
  · intro h
    have g := h 20 (by unfold inquiry; decide)
    unfold gap listed at g
    omega
  · intro h n a
    unfold gap inquiry listed at *
    omega
--@ 29972 29973 29971 | 同时采用查询合规路径及非消费十日通知充分条件，最早处置日从查询起至少三十日，给定较晚入索引日时还须预留二十日才能同时出现名单差 | 违约在先、无免通知例外，所列最早日即拟处置日；仅比较充分路径
theorem joint (idx sale : Nat) :
    (∃ n, gap 0 idx n ∧ n+10 ≤ sale) ↔
      0 < idx ∧ idx ≤ 20 ∧ max 30 (idx+20) ≤ sale := by
  unfold gap inquiry listed
  constructor
  · rintro ⟨n,h⟩;omega
  · intro h; exact ⟨max 20 (idx+10),by omega⟩
--@ 29972 29982 29958 29953 29973 | 第0日查询与快照，第2日收到答复，第3日另有有效备案并当日编入，第20日通知、第30日处置，直接名单与答复名单分离；独立抵债提案也命中十日测试 | 第1至3日均营业，答复在通知前且已逐一通知所列合格人，抵债比较取同日同意，不把查询路径移植到抵债
theorem dayThree :
    gap 0 3 20 ∧ 2 < 3 ∧ 20+10 ≤ 30 ∧ listed 3 20 := by unfold gap inquiry listed; decide
--@ 29972 29982 | 先发处置通知后作抵债同意的两种独立方案，只有后者命中十日前名单的入索引日恰在两参照日减十之间 | 两时点均不早于第十日，持续有效担保权益，排除其他通知途径
theorem proposalShift (idx notify consent : Nat) (h : 10 ≤ notify) (k : notify ≤ consent) :
    (listed idx consent ∧ ¬listed idx notify) ↔
    notify-10 < idx ∧ idx ≤ consent-10 := by unfold listed; omega
--@ 29972 29985 | 全部适格者违约后先放弃通知可把名册回溯基准前移，恰好排除其后窗口才入索引的人 | 第三人仍按名单测试，放弃真实且已认证，独立比较无放弃方案，不讨论直接申报
theorem waiverShift (idx sent waived : Nat) :
    (listed idx sent ∧ ¬listed idx (min sent waived)) ↔
    waived < idx+10 ∧ idx+10 ≤ sent := by unfold listed; omega
--@ 29949 29951 29953 29972 | 同一有效备案因机关迟编未赶上通知前十日索引截点，独立的备案效力保留但名单项不满足 | 错误仅在机关，已正确提交并持续有效，入册后一直可检索
theorem indexing (filed indexed notify : Nat) :
    (filed + 10 ≤ notify ∧ ¬listed indexed notify) ↔
      filed+10 ≤ notify ∧ notify < indexed+10 := by unfold listed; omega
--@ 29958 29959 29934 | 州秘书机关最早可报的快照与无免责最晚答复相距五个营业日，达到上界仅在两端都取满时 | 同一营业日历，快照不晚于请求；不动产登记处不套此两日上限，规则未另缩短
theorem snapshotAge (back response : Nat) (h : back ≤ 3) (k : response ≤ 2) :
    back+response ≤ 5 ∧ (back+response = 5 ↔ back=3 ∧ response=2) := by omega
--@ 29953 29954 29959 29961 | 州秘书机关一般两营业日与更短实施期限均超期时，不可控中断须再有合理勤勉方有本条免责 | 编目及拒绝通知分别测试，超期与原因外给，无单独宽限
theorem excuse (late outage diligent : Prop) :
    (late ∧ ¬(outage ∧ diligent)) ↔ (late ∧ ¬outage) ∨ (late ∧ ¬diligent) := by grind

/-- Matched monthly anniversaries. Expiration itself is excluded. -/
def timely (expiration filed : Nat) := filed < expiration ∧ expiration ≤ filed+6
--@ 29948 29943 29949 29954 | 普通五年备案首次续期按整月时点仅54至59月通过续期时间门槛及受理时间门槛 | 以最初备案为零，窗口首日含，其他拒绝理由均无，未实际受理也不保证有效
theorem ordinary (filed : Nat) :
    timely 60 filed ↔ 54 ≤ filed ∧ filed ≤ 59 := by unfold timely; omega
--@ 29948 29943 | 正确标注的三十年公共融资首次续期窗口与普通窗口平移三百月，续期增加的是五年 | 非公用传输企业、非抵押登记，相同月日，后续起点为失效日
theorem longTerm (filed : Nat) :
    (timely 360 (filed+300) ↔ timely 60 filed) ∧ 360+60 = 420 := by unfold timely; omega
--@ 29943 29948 29945 | 及时续期从原到期日延长，若误从提交日加五年会少算一至六个整月，普通增补不会重置期限 | 首次普通续期，按整月网格不含到期日
theorem renewalError (filed : Nat) (h : timely 60 filed) :
    1 ≤ 120-(filed+60) ∧ 120-(filed+60) ≤ 6 := by unfold timely at h; omega
--@ 29945 29948 | 新增担保物仅自增补日生效，到期前最后六整月增补时剩余效力至多半年且不倒溯 | 普通五年备案、无续展，其他要件满足
theorem added (amend : Nat) (h : amend < 60) :
    (60-amend ≤ 6 ↔ 54 ≤ amend) ∧ 0 < 60-amend := by omega
--@ 29944 29947 29942 29943 29948 | 仅一名记录担保权人授权续期，不当然续及另一名；普通五年届满后效力差可达六十个月 | 部分权力转让且原权利人未删除，两人独立，第一人及时续一次第二人不续
theorem twoParties (m : Nat) :
    (m < 120 ∧ ¬m < 60) ↔ 60 ≤ m ∧ m < 120 := by omega
--@ 29953 29957 29958 29948 | 一方多续一期使按全部失效才启动的索引保留与档案维持下限同推迟六十个月，最后一年仍须留存但通常查询不再必列 | 无其他续展，适用普通备案；末周年当天不在保留测试，查询时点即观察点
theorem archive (lastFirst lastSecond m : Nat) :
    (m < max lastFirst lastSecond + 12 ∧ ¬(m < lastFirst ∨ m < lastSecond)) ↔
    max lastFirst lastSecond ≤ m ∧ m < max lastFirst lastSecond + 12 := by omega
--@ 29946 29948 29953 29957 | 已注明的传输公用事业若有有效终止登记，此后三项目的失效时点随终止，可能早于普通五年 | 假定全部终止、整数月，仅算索引及资料保留最低终点，排除其他延长期
theorem utility (ended : Nat) :
    ended+12 < 60+12 ↔ ended < 60 := by omega
--@ 29940 29941 29939 | 姓名致严重误导与新债务人受约束分别起算四个月，后一事件较晚时仅新债务人窗口覆盖的取得日精确范围 | 比较两个独立未补正场景，非持续处分例外，事件后取得、按整月观察
theorem clocks (change bound acquired : Nat) :
    (¬acquired ≤ change+4 ∧ acquired ≤ bound+4) ↔
     change+5 ≤ acquired ∧ acquired ≤ bound+4 := by omega
--@ 29935 29936 29939 | 个人姓名只给姓和第一个名，抵押登记特例可能允许而普通备案在最新有效证件姓名不符且标准检索不见时仍属严重误导 | 同一自然人，其他要件齐，非抵押文件无其他姓名补救
theorem nameMismatch (shortForm license hit : Prop) :
    (shortForm ∧ ¬(license ∨ hit)) ↔ shortForm ∧ ¬license ∧ ¬hit := by grind
--@ 29937 29935 29938 | 全部资产文字可满足备案担保物指示，但提前备案不能单独证明买卖或租赁实际担保债务 | 无其他担保物描述，债务及担保事实独立给定，未认定担保协议内容充分
theorem broad (allAssets described attached : Prop) (h : ¬described) :
    ((allAssets ∨ described) ∧ ¬attached) ↔ allAssets ∧ ¬attached := by grind
--@ 29935 29949 29954 29956 | 标准书面表缺债务人邮址应拒收，已受理且满足基本要素仍可能有效 | 确认使用指定表式，缺漏而非错误信息，无其他无效事由；不依赖图表内容
theorem accepted (missing taken basic : Prop) :
    (missing ∧ taken ∧ basic ∧ ¬(¬missing ∧ basic)) ↔ missing ∧ taken ∧ basic := by grind
--@ 29949 29951 29954 | 错误拒收与机关索引错误对信赖档案缺项的有偿购买人后果不同，拒收例外必须合理信赖并给付价值 | 2006年6月30日后，正确投递足额交费，余件有效；不判顺位
theorem refusal (value reliance : Prop) :
    ¬(¬value ∨ ¬reliance) ↔ value ∧ reliance := by grind
--@ 29952 29943 29942 | 信息声明不能替代授权，亦不使已获授权且其他要件齐备的备案自行失效 | 仅对两个状态做比较，不决定纠纷实体
theorem infoOnly (authorized info : Prop) :
    ((authorized ∧ info) ∨ (authorized ∧ ¬info)) ↔ authorized := by grind
--@ 29946 29942 29986 | 消费品清偿且无后续承诺，认证请求能严格提前终止登记期限当且仅当请求距一个月届满尚余超过二十日 | 一个月用真实日差输入，清偿为零、请求在后；不直接推断赔偿成立
theorem terminate (month demand : Nat) :
    min month (demand+20) < month ↔ demand+20 < month := by omega
--@ 29946 29942 29943 | 非消费品合格请求后二十日内仅发送未登记可满足发送或备案义务，却不使档案立即停止有效 | 普通无余额无承诺，不涉及出售账户或寄售，未触发债务人代为登记
theorem sentOnly (sent filed : Prop) :
    ((sent ∨ filed) ∧ ¬filed) ↔ sent ∧ ¬filed := by grind
--@ 29960 29958 | 仅查是否在档与担保权人名的十美元收费，三次才与一次三十美元完整请求等额 | 无远程访问，按次收费，不合并请求
theorem fees (count : Nat) : (count*10 ≤ 30 ↔ count ≤ 3) ∧ (count*10 = 30 ↔ count = 3) := by omega

/- Default and enforcement. All day counts here use whole days. -/
--@ 29962 29967 29972 29973 | 农业留置权判决执行的追溯日可早于违约日，从追溯日发通知即便距处置满十天也未必满足违约后通知充分路径 | 法定可执行日为违约，整日严格在后，非消费交易；追溯日由完善、备案、法定日最早者确定
theorem relation (perfected filed statutory enforce : Nat) :
    ¬(enforce < min perfected (min filed statutory)) ↔
    perfected ≤ enforce ∨ filed ≤ enforce ∨ statutory ≤ enforce := by omega
--@ 29963 29964 29970 | 非司法取回的和平义务既不可通过约定标准规避，又独立于普通标准是否显失合理 | 违约后一般物品，仅比较非司法路径，不判司法程序可得性
theorem peace (reasonable peaceful : Prop) :
    (reasonable ∧ ¬(reasonable ∧ peaceful)) ↔ reasonable ∧ ¬peaceful := by grind
--@ 29965 29970 | 移除附着物致物理损坏时非债务人业主可要求的修复成本不含因缺件的估值跌幅 | 已对所有相关权益优先、违约后和平移除，费用无重叠，另行保证问题未判
theorem fixtures (repair lost deduction : Nat) (h : deduction = repair) :
    repair+lost-deduction = lost := by omega
--@ 29966 29989 | 知悉债务人身份却不知如何联络时，对备案权利人的身份义务门槛与对债务人三要件门槛分开 | 只比§605和§628(b)的必要条件，不跳过§628(a)另有限制
theorem identities (role identity contact : Prop) :
    (role ∧ identity ∧ ¬(role ∧ identity ∧ contact)) ↔ role ∧ identity ∧ ¬contact := by grind
--@ 29968 29969 29962 | 应收账款购买人有追索且自行收款时须合理收取，买卖例外仍排除本款盈余与不足结算 | 真正出售而非担保，已主动收取，追索包括有限追索
theorem accounts (sale recourse collects : Prop) :
    (sale ∧ recourse ∧ collects ∧ ¬(¬sale ∧ collects)) ↔ sale ∧ recourse ∧ collects := by grind
--@ 29969 29976 | 收款和处置的费用不同，净款超过费用与所担保债务总额才有可分余额 | 单一普通担保债权，无次顺位或寄售等请求，现金，费用均合格
theorem proceeds (gross expense debt : Nat) :
    (gross-expense-debt > 0 ↔ gross > expense+debt) ∧
    gross-expense-debt = gross-(expense+debt) := by omega
--@ 29970 31653 32078 | 所有权转移日提交申请暂具许可效力，若纳入持证医院且项目为法定器械，双通知满六十日后临时许可窗口仍有余量的充要条件 | 假设暂效也适用，未获正式许可，三个月届满按实际日数，器械满足诊疗用途且非化学非代谢，通知均不早于转移
theorem provisional (hospital department expires : Nat) :
    (∃ d, hospital+60 ≤ d ∧ department+60 ≤ d ∧ d < expires) ↔
    max hospital department + 60 < expires := by
  constructor
  · rintro ⟨d,h,g,k⟩; omega
  · intro h; exact ⟨max hospital department + 60, by omega⟩
--@ 29970 29971 29972 29973 | 医院内直接处置医疗器械时，非消费十日通知充分条件可早于双重通知六十日门槛，提前的区间由较晚送出日决定 | 医院已获许可，违约在所有通知之前，按至少六十日解释，不把两个通知程序互相替代
theorem hospitalGap (d hospital department notice : Nat) :
    (notice+10 ≤ d ∧ ¬(hospital+60 ≤ d ∧ department+60 ≤ d)) ↔
    notice+10 ≤ d ∧ d < max hospital department + 60 := by omega
--@ 29970 29972 29973 | 同日发双通知与一般处置通知，满足十日而未满六十日的整日共有五十个 | 无通知免除，非消费，假设三方书件各合格，普通十日仅充分
theorem fifty (d : Nat) :
    (10 ≤ d ∧ ¬60 ≤ d) ↔ ∃ i : Nat, i < 50 ∧ d=i+10 := by
  constructor
  · intro h; exact ⟨d-10,by omega⟩
  · rintro ⟨i,h,g⟩; omega
--@ 29971 29972 29988 | 仅有广泛标准报价可使私售自购通过种类门槛，却未必免通知也不单独证明通常市场的合理处置 | 无易腐急贬，排除其他商业合理路径，非公售
theorem quotes (market quoted : Prop) :
    ((market ∨ quoted) ∧ ¬market) ↔ quoted ∧ ¬market := by grind
--@ 29974 29975 29984 | 一般处置通知列项完整且附额外资料邮址仍不能取代消费品通知要求的赎回金额电话 | 将§614原文§613(l)作指向第一项的解释，欠额说明已给，非裁定瑕疵后果
theorem phone (core address redemption : Prop) :
    (core ∧ address ∧ ¬(core ∧ address ∧ redemption)) ↔ core ∧ address ∧ ¬redemption := by grind
--@ 29977 29976 | 消费品处置后的余额说明如既需按首次书面追索或支付日又需按请求后十四日交付，上限取较早者 | 两事件均有，选择说明而非放弃不足；请求已在处置后有效提出
theorem explanation (sent demand request : Nat) :
    (sent ≤ demand ∧ sent ≤ request+14) ↔ sent ≤ min demand (request+14) := by omega
--@ 29977 29970 | 违约后占有时用占有日前三十五日而非处置日前三十五日作计算基准下限；两种测试的差集 | 计算日在占有前或当日，处置在后，均有至少三十五日历史
theorem valuation (valued possession sale : Nat) (h : 35 ≤ possession) (_k : possession ≤ sale) :
    (valued+35 ≥ possession ∧ ¬valued+35 ≥ sale) ↔
    possession-35 ≤ valued ∧ valued < sale-35 := by omega
--@ 29977 29986 29989 | 本应发说明却未发的单次孤立违反不单触发模式性五百美元，亦排除本条消费品最低赔偿 | 仅§616(b)(1)瑕疵，有资格主体，不排实际损失，也不涉及(b)(2)
theorem pattern (failure recurring : Prop) :
    (failure ∧ ¬(failure ∧ recurring)) ↔ failure ∧ ¬recurring := by grind
--@ 29978 29983 | 善意受让与接受抵债均可在有程序瑕疵时排除次顺位权，普通处置善意保障另有条件 | 抵债已有效，独立比较两种路径，对价已给，不断言非善意时当然不解除
theorem junior (good valid : Prop) :
    ((good ∨ valid) ∧ ¬good) ↔ valid ∧ ¬good := by grind
--@ 29979 29980 29984 | 次债务人受让并承担义务与单改权属登记都不是处置，只有前者在本对照中解除原担保权人后续义务 | 无另行处置合同、收取或抵债，不从权属记录推断赎回截止
theorem handoff (assigned transfer assumeDuty subrogated titleOnly : Prop) :
    (titleOnly ∧ ¬(assigned ∨ transfer ∧ assumeDuty ∨ subrogated)) ↔
     titleOnly ∧ ¬assigned ∧ (transfer → ¬assumeDuty) ∧ ¬subrogated := by grind
--@ 29981 29982 | 两名异议人一人获提案、一人未获但有次顺位权，其二十日异议期分别自本人通知和最后通知起；仅后者仍及时的范围 | 提案已发送多份、均有权反对、认证到达、最后通知较晚或同日
theorem objections (own last received : Nat) (h : own ≤ last) :
    (¬received ≤ own+20 ∧ received ≤ last+20) ↔
    own+21 ≤ received ∧ received-own ≤ last-own+20 := by omega
--@ 29981 | 消费品六成门槛按购买价与本金不同，同一付额只达前者当且仅当五倍付额夹在两种三倍基数之间 | 假定六成以上含等号，购置款担保和非购置款分别比较，已占有且无处分豁免
theorem sixty (paid price principal : Nat) :
    (3*price ≤ 5*paid ∧ ¬3*principal ≤ 5*paid) ↔
      3*price ≤ 5*paid ∧ 5*paid < 3*principal := by omega
--@ 29981 29985 29963 | 受强制九十日处分约束时，即便所有人同意延长也不等于债务人已放弃处分义务 | 已满足六成，延期在违约后认证，强制处分豁免另需明确，较长日数外给
theorem extended (day longer : Nat) (_h : 90 < longer) :
    (day ≤ longer ∧ ¬day ≤ 90) ↔ 91 ≤ day ∧ day < longer+1 := by omega
--@ 29981 29985 29984 | 消费品交易可有强制处分放弃却不可按同一路径放弃赎回，消费交易也不得部分抵债 | 违约后认证，交易同时属于两类，其他要件另验
theorem rights (authenticated goods consumer : Prop) :
    (authenticated ∧ ¬(authenticated ∧ ¬goods) ∧ ¬(authenticated ∧ ¬consumer)) ↔
    authenticated ∧ goods ∧ consumer := by grind
--@ 29984 29971 29968 29983 | 赎回截止在收取、订立处置合同或接受抵债中最早者，可能先于实际出售 | 先订合同后按合同卖出，足额清偿含费用，不考虑放弃，未发生的事件设为远期上界
theorem cutoff (collect contract accept sale : Nat) (h : contract ≤ sale) :
    min collect (min contract (min sale accept)) = min collect (min contract accept) := by omega
--@ 29987 29976 29989 | 非消费交易未证明合规时，不足额上限等于按两种收入分别计算的缺口较小者 | 已提出合规争议，法定责任限制不适用，输入含合格费用，未涉及关联买受人
theorem deficiency (debt actual compliant : Nat) :
    debt - max actual compliant = min (debt-actual) (debt-compliant) := by omega
--@ 29987 29986 | 未证明假设合规收入低于全部担保债务与费用时，上限归零而盈余损失仍须另证 | 非消费且已争议，未证合规，无法定例外，合规收入按推定值
theorem presumed (debt actual : Nat) : debt - max actual debt = 0 := by omega
--@ 29987 29988 29976 | 合规假设售价高于实收才可能收窄正缺口，单有更高可能售价不自动证明违规 | 非消费、违规及反事实金额已证，无免责，已计费用
theorem smaller (debt actual compliant : Nat) :
    debt - max actual compliant < debt-actual ↔ actual < debt ∧ actual < compliant := by omega

/- One later filer and complete notice to everyone returned in the report.
   The only notification path tested by 'queryRoute' is 9-611(c)(3)(B).
   The counterexample uses same-day filing and indexing. -/
def queryRoute (n answer : Nat) (allNamed : Prop) :=
  inquiry n ∧ (n ≤ answer ∨ (answer < n ∧ allNamed))
def missed (n answer idx : Nat) (allNamed : Prop) :=
  queryRoute n answer allNamed ∧ answer < idx ∧ listed idx n
--@ 29972 29953 29958 | 收到查询结果且通知其列出的全部相关人，仍可能漏掉答复后入册而在直接名单内的人；这样的入册日存在当且仅当答复比通知至少早十一日 | 查询方式合理、无其他通知依据、答复准确且不含后来者、营业日可用性另核，认证通知均在基准日前，按整日
theorem afterResponse (n answer : Nat) (ok : inquiry n) :
    (∃ idx, missed n answer idx True) ↔ answer+11 ≤ n := by
  unfold missed queryRoute listed
  constructor
  · rintro ⟨i,h,g,k⟩;omega
  · intro h
    exact ⟨answer+1, ⟨ok, Or.inr ⟨by omega,trivial⟩⟩, by omega⟩
--@ 29972 29973 29982 | 第2日收答、第3日备案并索引，查询合规路径对十日前名单可满足，抵债方案仍触发直接提案名单，最早第30日处置的两个充分时间条件同时满足 | 处置和抵债是两组独立情景，基准日均第20日，早于该日已通知答复中全部相关人，唯一遗漏人无另行申报，非消费
theorem differentRoutes :
    missed 20 2 3 True ∧ listed 3 20 ∧ 20+10 ≤ 30 := by
  unfold missed queryRoute inquiry listed;decide
--@ 29972 29958 29973 | 第2日收到准确答复，最早第30日处置时若并用两个充分路径，则通知日唯一为第20日；答复后进直接名单的可能入册日恰第3至10日 | 日历日有别于营业日，只给数量区间，不主张八天每天均可受理
theorem fixedSale (n idx : Nat) :
    (missed n 2 idx True ∧ n+10 ≤ 30) ↔ n=20 ∧ 3 ≤ idx ∧ idx ≤ 10 := by
  unfold missed queryRoute inquiry listed
  constructor
  · rintro ⟨⟨⟨⟨h,g⟩,_⟩,u,v⟩,k⟩;omega
  · rintro ⟨rfl,g,k⟩
    exact ⟨⟨⟨by omega,Or.inr ⟨by omega,trivial⟩⟩,by omega⟩,by omega⟩
--@ 29972 29973 29970 | 医院器械处置若第0日查询且同日向医院和主管部门发特别通知，最早第60日，查询与十日路径均不再推迟此下限 | 假设特别通知按至少六十天，普通通知在第20至30日，违约在先，所有独立要求满足，未判断适用其他法律
theorem deviceSale (sale : Nat) :
    (∃ n, inquiry n ∧ n+10 ≤ sale ∧ 60 ≤ sale) ↔ 60 ≤ sale := by
  constructor
  · rintro ⟨n,_,_,k⟩;exact k
  · intro h;exact ⟨20,by unfold inquiry;omega⟩

end MA.Filing45
#print axioms MA.Filing45.laterFiling
#print axioms MA.Filing45.windowWidth
#print axioms MA.Filing45.someDate
#print axioms MA.Filing45.everyDate
#print axioms MA.Filing45.joint
#print axioms MA.Filing45.dayThree
#print axioms MA.Filing45.proposalShift
#print axioms MA.Filing45.waiverShift
#print axioms MA.Filing45.indexing
#print axioms MA.Filing45.snapshotAge
#print axioms MA.Filing45.excuse
#print axioms MA.Filing45.ordinary
#print axioms MA.Filing45.longTerm
#print axioms MA.Filing45.renewalError
#print axioms MA.Filing45.added
#print axioms MA.Filing45.twoParties
#print axioms MA.Filing45.archive
#print axioms MA.Filing45.utility
#print axioms MA.Filing45.clocks
#print axioms MA.Filing45.nameMismatch
#print axioms MA.Filing45.broad
#print axioms MA.Filing45.accepted
#print axioms MA.Filing45.refusal
#print axioms MA.Filing45.infoOnly
#print axioms MA.Filing45.terminate
#print axioms MA.Filing45.sentOnly
#print axioms MA.Filing45.fees
#print axioms MA.Filing45.relation
#print axioms MA.Filing45.peace
#print axioms MA.Filing45.fixtures
#print axioms MA.Filing45.identities
#print axioms MA.Filing45.accounts
#print axioms MA.Filing45.proceeds
#print axioms MA.Filing45.provisional
#print axioms MA.Filing45.hospitalGap
#print axioms MA.Filing45.fifty
#print axioms MA.Filing45.quotes
#print axioms MA.Filing45.phone
#print axioms MA.Filing45.explanation
#print axioms MA.Filing45.valuation
#print axioms MA.Filing45.pattern
#print axioms MA.Filing45.junior
#print axioms MA.Filing45.handoff
#print axioms MA.Filing45.objections
#print axioms MA.Filing45.sixty
#print axioms MA.Filing45.extended
#print axioms MA.Filing45.rights
#print axioms MA.Filing45.cutoff
#print axioms MA.Filing45.deficiency
#print axioms MA.Filing45.presumed
#print axioms MA.Filing45.smaller
#print axioms MA.Filing45.afterResponse
#print axioms MA.Filing45.differentRoutes
#print axioms MA.Filing45.fixedSale
#print axioms MA.Filing45.deviceSale
