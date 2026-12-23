import Std
namespace MA.Insurance49

def initial (risks amount surplus : Nat) :=
  risks ≥ 25 ∧ amount ≥ 1250000 ∧ surplus ≥ 100000
def ongoing (assets liabilities floor : Nat) :=
  liabilities + max 200000 floor ≤ assets
--@ 38887 38891 | 临时许可的起步盈余门槛与持续最低盈余并列读时，相差恰十万美元的区间不能只看临时门槛 | 固定25项普通独立风险，按临时比例计提保费准备金后，其他偿付标准不高于20万，无提高合同最低数
theorem twoFloors (s debt : Nat) :
    initial 25 1250000 s ∧ ¬ongoing (debt+s) debt 200000 ↔
    100000 ≤ s ∧ s < 200000 := by
  unfold initial ongoing;omega

--@ 38887 38891 | 同一临时期间仍能同时满足两项盈余门槛，因此较低门槛本身不构成逻辑矛盾 | 金额非负，假定两条均适用，仅证明最低额相容
theorem coexist (debt other : Nat) :
    ∃ s, initial 25 1250000 s ∧ ongoing (debt+s) debt other := by
  exact ⟨max other 200000, by unfold initial ongoing;omega⟩

--@ 38891 38888 | 外州互保交易所声明引用持续资产要求，返还补充存款后仍达标恰取决于返还额不超过余量 | 原有资产已足额，返还减少资产但不减计入负债，暂不审查其他返还条件
theorem returnBound (a debt need refund : Nat) (h : ongoing a debt need) :
    ongoing (a-refund) debt need ↔ refund ≤ a-(debt+max 200000 need) := by
  unfold ongoing at *;omega

def full (risks amount surplus : Nat) :=
  risks ≥ 50 ∧ amount ≥ 2500000 ∧ surplus ≥ 200000
--@ 38887 | 从临时最低规模起步，普通永久许可三项门槛按同倍数提升 | 仅普通险种，临时按初始最低额，不推断实际合同增加所需补款
theorem scale (r a s : Nat) :
    initial r a s ↔ full (2*r) (2*a) (2*s) := by unfold initial full;omega

--@ 38887 38888 38884 | 足额投保的50至99名参与者各一份普通独立风险时，满足本州永久许可风险数量但不满足外州人数 | 仅对照数量与金额，本州合格申请和外州有效保险分别给定，不把申请当已生效
theorem holders (n a s : Nat) (ha : a ≥ 2500000) (hs : s ≥ 200000) :
    full n a s ∧ ¬(n ≥ 100 ∧ a ≥ 2500000) ↔ 50 ≤ n ∧ n ≤ 99 := by
  unfold full;omega

--@ 38887 38888 | 职工赔偿保险中，100项风险不总是100名参与者，即使工资总额相同 | 每人两项不同风险，按本州申请和外州在保分别对照，假设已适当再保险
theorem payroll : 2*50 ≥ 100 ∧ 2500000 ≥ 2500000 ∧ ¬(50 ≥ 100) := by decide

def auto (cars premiums : Nat) := cars ≥ 1000 ∧ premiums ≥ 100000
--@ 38887 38888 38876 | 车险车辆数指标与保费并行，外州在保门槛也不能证明已存本州交易所所需款项 | 按车辆计，比较§94D(h)(b)与§94E(c)及§93存款方式，不推论外州其他存款豁免
theorem vehicle (p deposit : Nat) :
    auto 1000 p ∧ ¬(auto 1000 p ∧ 200000 ≤ deposit) ↔
      100000 ≤ p ∧ deposit < 200000 := by unfold auto;omega

--@ 38886 38887 | 临时证书若在初证周年前不足180天签发，期满日在初证周年之后 | 周年日为输入，区分初步招募与营业许可，不据此决定退款
theorem anniversary (issue anniversaryDay : Nat) (h : issue ≤ anniversaryDay) :
    issue+180 > anniversaryDay ↔ anniversaryDay-issue<180 := by omega

--@ 38886 38794 38795 | 仅由本州自然人发起时，互保交易所满足人数但股份公司及相互公司均不足的人数区间为3到9 | 其他资格独立审查，未将交易所等同相互公司
theorem founders (people : Nat) :
    3 ≤ people ∧ ¬(10 ≤ people) ↔ 3 ≤ people ∧ people ≤ 9 := by omega

def admittedLine (line : Nat) := line ≠ 4 ∧ line ≠ 10 ∧ line ≠ 11 ∧ line ≠ 16
def mutualLine (line : Nat) := line ≠ 11 ∧ line ≠ 14 ∧ line ≠ 15 ∧ line ≠ 17
--@ 38885 38795 38888 | 第四、第十及第十六类被交易所明列排除而未被单类相互公司排除清单列出 | 只对照两份排除清单，含外州不得经营本州交易所禁营类别之承诺，未断言实际授权
theorem exclusions (line : Nat) :
    mutualLine line ∧ ¬admittedLine line ↔ line=4 ∨ line=10 ∨ line=16 := by
  unfold mutualLine admittedLine;omega

def fishing (used equipped normal aiding : Bool) :=
  used || equipped || normal || aiding
def fishingReview (commercial submitted certified : Bool) :=
  !commercial || (submitted && certified)
--@ 38884 38885 38889 | 仅已装配捕鱼用途即可进入渔船定义，但商业渔船船主组成的交易所提交风险标准后仍需获认证 | 分别输入商业船主构成，定义不等同商业认定，其他许可条件另审
theorem fish : fishing false true false false=true ∧
    fishingReview true true false=false ∧ fishingReview true true true=true := by decide

--@ 38894 38895 38884 | 三人最低顾问委员会成员均为各自签署授权书的参与者时，三人签署时均有权取得真实副本 | 每人各一份授权书，计迟交或漏交人数，排除合并计算
theorem copies (onTime late omitted : Nat) (h : onTime+late+omitted=3) :
    onTime=3 ↔ late=0 ∧ omitted=0 := by omega

def single (risk surplus simultaneous : Nat) := 10*risk ≤ surplus+10*simultaneous
--@ 38660 38893 | 单一风险超限时必须同步再保的最少整美元等于原风险减去盈余十分之一向下取整 | 交易所适用单一风险条款，仅承认符合法定标准且同时生效的部分
theorem retention (risk surplus re : Nat) :
    single risk surplus re ↔ risk-surplus/10 ≤ re := by unfold single;omega

--@ 38887 38891 38893 38660 | 若25项风险均分临时最低保险总额且盈余20万，则每项至少需要3万同步再保 | 假定此盈余即保单持有人盈余，风险独立且按保险额判断，不论再保人信用
theorem reinsurance (r : Nat) :
    25*50000 = 1250000 ∧ (single 50000 200000 r ↔ r≥30000) := by
  unfold single;omega

--@ 38660 38893 | 迟一天才生效的足额再保不能满足同时生效条件 | 超额1美元，后续罚金只按另已认定的违法持续天数计算
theorem lateCover (days : Nat) (h : 1 ≤ days) :
    ¬single 20001 200000 0 ∧ single 20001 200000 1 ∧ 5000*days ≥ 5000 := by
  unfold single;omega

def credit (affidavit domesticRoute : Bool) (years trust : Nat) (trustees : Bool) :=
  affidavit=true ∧ (domesticRoute=true ∨ (years≥10 ∧ trust≥50000000 ∧ trustees=true))
--@ 38893 | 无法取得本州再保的宣誓路径下，境外再保人信托资金再高也不能补足不足十年的准入记录 | 对照无及有另一州同等偿付标准路径，年数为连续获准年数，受托人及受益人均合格
theorem trustPeriod (years trust : Nat) (h : years < 10) :
    ¬credit true false years trust true ∧ credit true true years trust true := by
  simp [credit];omega


--@ 38648 38660 | 全部风险仅一项且盈余足够覆盖风险的两倍半时，正好分出75%可过单项限额且未越书面批准比例线 | 本州非寿险公司，分保同时生效且符合其他要求，仅§20(a)本项
theorem cession (q surplus : Nat) :
    (single (4*q) surplus (3*q) ∧ ¬(100*(3*q)>75*(4*q))) ↔ 10*q ≤ surplus := by
  unfold single;omega

--@ 38648 38660 | 若单项风险的五倍严格大于盈余的两倍，则满足单项上限的再保必越75% | 仅一项风险且仅一个非寿险再保合同，本州公司，比例同额计算
theorem approval (risk surplus re : Nat) (h : 5*risk>2*surplus)
    (hc : single risk surplus re) : 100*re>75*risk := by unfold single at hc;omega

def minimum (capital multiplier : Nat) := max 1200000 (capital+multiplier*capital)
--@ 38794 38795 38871 38876 38878 | 单一第四类和普通第六类的合计最低额相差160万，本项不计算兼营总额 | 普通第六类取(b)路径，两例分开，§93B按业务引入保证资本，未计算组合要求，排除豁免过渡加码
theorem capitalGap : minimum 400000 6 - minimum 200000 2 = 1600000 ∧
    minimum 200000 2=1200000 := by decide

--@ 38794 38854 38871 38879 | 第四类单险种相互公司的保证资本至少需12000股百元面值股份 | 设立时适用§90B援引§79，书面豁免及提高标准均无，§93C一般授权保留强制例外
theorem shares (n : Nat) : n*100 ≥ minimum 200000 2 ↔ n ≥ 12000 := by
  change n*100 ≥ 1200000 ↔ _;omega

--@ 38794 38795 38897 | 单险交易所转制比较只保疾病意外与一般第六类，对应盈余最低额上升 | 仅作两份同类业务转制方案比较，不推断转制允许变更业务，无豁免
theorem converted (s : Nat) :
    s ≥ minimum 100000 6 ∧ s < minimum 400000 6 ↔ 1200000 ≤ s ∧ s < 2800000 := by
  change s ≥ 1200000 ∧ s < 2800000 ↔ _;omega

def small (prior commitment : Nat) (approved : Bool) :=
  prior ≤ 100000 ∧ commitment ≤ 100000 ∧ approved=true
--@ 38794 38876 | 上年保费达到第六类签单门槛且仍在申请小额豁免的量级内，只能恰好十万美元 | 假设上年全部直保均来自合格申请且无分入，承诺合格且获批仅一年，两个时期不作法律等同
theorem intersection (n : Nat) :
    small n 100000 true ∧ n ≥ 100000 ↔ n=100000 := by simp [small];omega

def fifth (risks insured : Nat) := risks≥100 ∧ insured≥1000000
def seventh (risks premiums : Nat) := risks≥200 ∧ premiums≥25000
--@ 38875 38877 38878 38795 | 第五与第七类兼营的相互公司，不能用合计风险量替代逐类申请门槛 | 风险按类别分开，本州，第五类巨灾分保另已满足
theorem combined : 150+150=300 ∧ fifth 150 1000000 ∧ ¬seventh 150 25000 := by
  unfold fifth seventh;decide

--@ 38875 38877 38880 38849 | 第七类恢复申请数量与保费后仍需复业证书，200项第七类风险低于§74自身火险400项线 | 第七类曾跌破门槛，§93D引用证书程序，未套用火险本身的恢复数量或一年例外
theorem resume (certificate : Bool) :
    seventh 200 25000 ∧ 200 < 400 ∧ ((seventh 200 25000 ∧ certificate=true) ↔ certificate=true) := by
  unfold seventh;cases certificate <;> decide

--@ 38849 38857 38794 | 现金保费制相互火险恢复业务时，净在保数额达到百万仍可能缺少本州独立风险 | 无超额损失分保一年例外，合格申请可计，无重复
theorem restoration (n a extra amount : Nat) (h : a+amount≥1000000) :
    (n+extra≥400 ∧ a+amount≥1000000) ↔ extra≥400-n := by omega

--@ 38854 38856 | 相互火险保证资本平价退出的2%利润点恰在可积累利润上限的一半 | 在保额为100整数倍，排除停止新业务限制和§93例外
theorem profits (n p : Nat) (h : 100*p=2*(100*n)) :
    100*(2*p)=4*(100*n) := by omega

--@ 38896 38856 | 相同分类的互保参与者按同一比率返还，保费存款相差一倍时同额正返还不可行 | 州内风险，假定协议以各自存款为基数且精确计算，不作舍入，排除另分类
theorem returns (amount : Nat) (h : amount > 0) :
    ¬∃ rate : Nat, 100*amount=1000*rate ∧ 100*amount=2000*rate := by
  rintro ⟨rate,h1,h2⟩;omega

--@ 38890 38857 | 应追加缴款的普通交易所参与者和相互火险成员，约定最低追加义务均使原款加追加额至少翻倍 | 资金不足且已要求，分别使用年存款或现金保费，非免追加保单，不计算实际损失额
theorem contingent (premium extra : Nat) :
    premium ≤ extra ↔ 2*premium ≤ premium+extra := by omega

def yearsRule (years surplus : Nat) := years≥10 ∨ surplus≥1000000
--@ 38440 38862 38882 38890 | 连续经营不足十年的外州相互公司也可跨过年限例外，但百万盈余例外不自动满足同类财务标准 | 仅比较外州相互公司与交易所所引财务标准，未把年限例外直接套给交易所，示例同类要求120万
theorem foreignException (y s : Nat) (h : y<10) :
    yearsRule y s ∧ s < 1200000 ↔ 1000000 ≤ s ∧ s < 1200000 := by
  unfold yearsRule;omega

--@ 38440 38862 38882 | 外州全美保户共同受益存款可以计入20万要求，不能一概叠加 | 金额均为合格存款，按同一资产池计算，两种免追加路径比较
theorem deposit (other : Nat) :
    other+(200000-other) = max 200000 other := by omega

def postYears (modern authorized : Bool) (active : Nat) :=
  if modern then authorized=true ∨ active≥10 else active≥5
--@ 38897 38862 | 1995年分界两侧，如无既有免追加授权，恰在五至九年区间旧交易所有转制年限优势 | 转制即日，连续美国业务年数一致，只测§85A年限例外及信用，其他财务条件另审
theorem vintage (n : Nat) :
    postYears false false n ∧ ¬postYears true false n ↔ 5 ≤ n ∧ n < 10 := by
  simp [postYears]

--@ 38897 38894 | 顾问委员会投票与参与者投票分立，只有投票者作分母可令低于全体半数的赞成票通过 | 有效召集，6票中4票赞成，10名有表决权者，委员会首投另用于资格时间
theorem turnout : 3*4≥2*6 ∧ 2*4<10 ∧ 3*4<2*10 := by decide

def qualifying (paidInForce continuedParticipating : Bool) :=
  paidInForce || continuedParticipating
def eligible (voter dec committee : Bool) := voter && dec && committee
--@ 38897 38894 | 转制日有表决权且上一年末有效保单仍不充分，委员会首投日的持续分红非丧失给付可补足 | 两个截点不同，第二个截点没有全额有效且清缴保单
theorem eligibility (continued : Bool) :
    eligible true (qualifying true false) (qualifying false continued) = continued := by
  simp [eligible,qualifying]

def cashOnly (price : Nat) (exclude restricted : Bool) :=
  (exclude=true ∧ price≤2000) ∨ restricted=true
--@ 38897 | 2000至2001美元间优先认购例外切换仅在计划排除小额且无异地障碍时发生 | 已具分配资格，异地障碍合并输入，适用例外须付现金
theorem cash (e r : Bool) :
    cashOnly 2000 e r ∧ ¬cashOnly 2001 e r ↔ e=true ∧ r=false := by
  cases e <;> cases r <;> unfold cashOnly <;> decide

--@ 38897 38892 | 转制对价基数严格低于报表盈余恰在两项扣减至少一项为正 | 最新已交报表盈余已含自愿准备金，不计未认可资产及在保业务价值，非个别定价
theorem consideration (s debt shares : Nat) (h : debt+shares ≤ s) :
    s-(debt+shares)<s ↔ 0<debt ∨ 0<shares := by omega


def visitLimit (applied granted audited : Bool) :=
  if applied && granted && audited then 5 else 3
--@ 38892 38706 | 每年报表与独立审计都已完成仍不能自行把三年检查周期改成五年 | 审计须符合主管核准的范围及人员条件，允许随时加查
theorem visits (a g : Bool) :
    4 ≤ visitLimit a g true ↔ a=true ∧ g=true := by cases a <;> cases g <;> decide

--@ 38706 38708 | 3月1日常规报表与6月1日审计报告相隔92日，常规报表仅获60日延期仍早32日 | 外部211 CMR 26.05(1)，适用两义务的本州公司，无提前通知或其他延期，非NAIC副本
theorem audit (march : Nat) : march+92-(march+60)=32 ∧ march+92-(march+90)=2 := by omega

--@ 38708 38706 | 提前要求审计报告时，在3月1日发出90日预告最多可比6月1日提前两天 | 外部211 CMR 26.05(1)，无其他期限调整，仅检验预告
theorem advance (m due : Nat) :
    m+90 ≤ due ∧ due<m+92 ↔ due=m+90 ∨ due=m+91 := by omega

--@ 38708 38706 | 仅提出延期申请与实际获批两种情形的迟报罚款最多相差3000美元 | 外部211 CMR 26.05(2)，一次30日批准，其他要件已足，假设迟报构成持续怠于履行且按整日计算
theorem auditPenalty (due filed : Nat) :
    100*(filed-due)-100*(filed-(due+30))=100*min 30 (filed-due) := by omega


--@ 38706 38708 | 若3月1日要求提前并满足90日通知，延期申请要对所有合规提前日都满足十日前要求，最迟须在3月1日后第80日提交 | 外部211 CMR 26.05(1)(2)，只作提前后仍可申请的假设性稳健检验，不认定有权获批
theorem request (m t : Nat) :
    (∀ due, m+90 ≤ due → due<m+92 → t+10 ≤ due) ↔ t ≤ m+80 := by
  constructor
  · intro h;have hu := h (m+90) (by omega) (by omega);omega
  · intro h due hd _;omega


end MA.Insurance49
#print axioms MA.Insurance49.twoFloors
#print axioms MA.Insurance49.coexist
#print axioms MA.Insurance49.returnBound
#print axioms MA.Insurance49.scale
#print axioms MA.Insurance49.holders
#print axioms MA.Insurance49.payroll
#print axioms MA.Insurance49.vehicle
#print axioms MA.Insurance49.anniversary
#print axioms MA.Insurance49.founders
#print axioms MA.Insurance49.exclusions
#print axioms MA.Insurance49.fish
#print axioms MA.Insurance49.copies
#print axioms MA.Insurance49.retention
#print axioms MA.Insurance49.reinsurance
#print axioms MA.Insurance49.lateCover
#print axioms MA.Insurance49.trustPeriod
#print axioms MA.Insurance49.cession
#print axioms MA.Insurance49.approval
#print axioms MA.Insurance49.capitalGap
#print axioms MA.Insurance49.shares
#print axioms MA.Insurance49.converted
#print axioms MA.Insurance49.intersection
#print axioms MA.Insurance49.combined
#print axioms MA.Insurance49.resume
#print axioms MA.Insurance49.restoration
#print axioms MA.Insurance49.profits
#print axioms MA.Insurance49.returns
#print axioms MA.Insurance49.contingent
#print axioms MA.Insurance49.foreignException
#print axioms MA.Insurance49.deposit
#print axioms MA.Insurance49.vintage
#print axioms MA.Insurance49.turnout
#print axioms MA.Insurance49.eligibility
#print axioms MA.Insurance49.cash
#print axioms MA.Insurance49.consideration
#print axioms MA.Insurance49.visits
#print axioms MA.Insurance49.audit
#print axioms MA.Insurance49.advance
#print axioms MA.Insurance49.auditPenalty
#print axioms MA.Insurance49.request
