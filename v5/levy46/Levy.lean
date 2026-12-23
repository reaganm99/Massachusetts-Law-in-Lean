import Std
namespace MA.Levy46.Levy
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section12C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21A1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section21C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section2D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section38G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section42A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section52B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section57
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section58A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5C1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5C3~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section5O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section60
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section61A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section65A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section65C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section65D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section70
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section70A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section78A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter59/Section82

/- Nonnegative values. Scaled sums keep fractional rates exact.
   Independent clocks in days and calendar months, as tagged. -/
def chargeLimit (prior optional increase : Nat) := 40*increase ≤ prior + 40*optional
def levyLimit (base total : Nat) := 40*total ≤ base
def districtVote (board yes towns approvals : Nat) :=
  2*board ≤ 3*yes ∧ 2*towns ≤ 3*approvals

--@ 22917 22918 22923 | 同为百分之二点五，一般实体和区域水区初始费用增量线容纳本地自选服务增量，但同数值不能当市镇估值总税线 | §§20A、20B与21C(b)独立口径对照，前期费用与全额公平估值假设同值，排除超限程序及另列调整
theorem distinctBases (n x : Nat) (h : 0<x) :
    chargeLimit (40*n) x (n+x) ∧ ¬levyLimit (40*n) (n+x) := by
  unfold chargeLimit levyLimit; omega

--@ 22918 | 七席理事会及五个成员市镇分别至少五票、四处同意才能通过区域水区超限直接批准 | 两阶段依序，全部席位参加，非二成员区
theorem districtRound (y a : Nat) : districtVote 7 y 5 a ↔ 5≤y ∧ 4≤a := by
  unfold districtVote; omega

--@ 22918 | 二成员区两地都未同意时，即便理事会过关，特别会议计票平局仍不够，少一张反对票则可过 | 假设两地方均未批准且已合法召集，限出席且投票人数
theorem townTie (n : Nat) (h : 0<n) :
    ¬districtVote 6 4 2 0 ∧ ¬(2*n<2*n) ∧ 2*n-1<2*n := by
  unfold districtVote; omega

def reductionCeiling20 (prior cap : Nat) := max (17*prior) (20*cap)

--@ 22923 | 已超总税线时，若十五个百分点的压减将低于法定线，则只要求压至该线 | §21C(d)无(e)调整，cap为按(b)算出的税额，二十倍上界，非全套征税公式
theorem transition (prior cap : Nat) (h : cap<prior) :
    reductionCeiling20 prior cap < 20*prior ∧
    (reductionCeiling20 prior cap = 20*cap ↔ 17*prior ≤ 20*cap) := by
  unfold reductionCeiling20; omega

def bonus10 (a halfAccepted fullTime : Bool) (salary : Nat) :=
  if a then min salary (if fullTime then 10000 else 5000)
  else if halfAccepted then salary else 0

--@ 22920 22921 | 两项都采纳时§21A排除无上限条款，兼职年薪超过五千美元才比仅采纳后者少 | 合格证及证明齐备、全年在岗、双证只计一次，年薪美元，结果十倍
theorem certificateChoice (s : Nat) :
    bonus10 true true false s < bonus10 false true false s ↔ 5000<s := by
  simp [bonus10]; omega

--@ 22920 | 全职与兼职同薪时，证书加给年差至多五百美元，满差须年薪至少一万 | §21A采纳、同资格且全年任职，金额十倍
theorem bonusGap (s : Nat) :
    bonus10 true false true s ≤ bonus10 true false false s + 5000 ∧
    (bonus10 true false true s = bonus10 true false false s + 5000 ↔ 10000≤s) := by
  simp [bonus10]; omega

def improvement (before change : Nat) := before < 2*change
def buildingDue (notice ordinary : Nat) := max (notice+30) ordinary

--@ 22940 | 建造上升与灾损下降两路都严格超过一半，土地价值若误入分母会漏掉真实越线 | §2D(a)(e)本地未书面拒用，变动只计建筑物，另核入住许可、灾因和相关年份
theorem excludeLand (b land delta : Nat) :
    improvement b delta ∧ ¬ improvement (b+land) delta ↔
    b<2*delta ∧ 2*delta≤b+land := by unfold improvement; omega

--@ 22940 | 火灾致建筑估值减半不够，减半再多一单位满足幅度门槛 | (e)当地适用，非退款金额，未减免时另核一年申请
theorem halfLoss (n : Nat) (h : 0<n) :
    ¬improvement (2*n) n ∧ improvement (2*n) (n+1) ∧ n+1≤2*n := by
  unfold improvement; omega

--@ 22940 22987 | 合格建筑补税通知日起三十日与普通无息末日取晚，通知距普通末日不足三十天才后移 | §2D(c)对照§57普通年度账单，采用已校正普通末日，排除特殊分期及闭门
theorem paymentLag (n d : Nat) : d<buildingDue n d ↔ d<n+30 := by
  unfold buildingDue; omega

def residential (avg full base add : Nat) :=
  20*add ≤ 7*avg ∧ 10*(base+add) ≤ 9*full

--@ 22998 23000 | 住宅减免即使经排除相反特别法的授权，取平均估值最高比例也仍受单户剩余一成底线制约 | §5C、5C3/4，2016年7月1日起财政年，合资格主宅，base是其他减免折算额，无第十八款
theorem averageCap (k full base : Nat) :
    residential (20*k) full base (7*k) ↔ 10*base+70*k≤9*full := by
  unfold residential; omega

--@ 22998 | 平均住宅估值三十万、单户十万时，无其他豁免的个户至多减九万 | 同一版本，地方比例取上限，非实际批准金额
theorem lowHome (x : Nat) : residential 300000 100000 0 x ↔ x≤90000 := by
  unfold residential; omega

def supplemental (original add full earlier : Nat) :=
  add≤original ∧ 10*(original+add)≤9*full ∧ earlier+original+add≤full

--@ 22999 | 原减免与增补均过金额及一成底线，仍可能因去年实缴底线失效 | §5C1/2已采纳、全额估值、符合列举资格，固定同税率以等值估值计、无其他减免及第十八款
theorem lastYearFloor (p : Nat) : supplemental 300 300 1000 p ↔ p≤400 := by
  unfold supplemental; omega

def smallShop (v here other amount : Nat) :=
  here+other≤10 ∧ v<1000000 ∧ 10*amount≤v

--@ 23006 | 商业豁免合并各地年均用工，十人可纳入而估值一百万整排除 | §5I已认证、地方采纳、单一合格商户，整数平均与美元，核前一历年
theorem storefront :
    smallShop 999990 6 4 99999 ∧ ¬smallShop 1000000 6 4 99999 ∧
    ¬smallShop 999990 6 5 99999 := by unfold smallShop; omega

--@ 22998 23006 22994 | 住宅和小商业在地方给付遗漏后，申请期同引§59豁免截止，账单后三月若晚于四月一日则两者均可用较晚窗口 | 2016年7月1日起财政年，假定表式和书面提交合格，月份已换算同一天序，无休假问题
theorem exemptionWindow (april billPlusThree filed : Nat) (later : april<filed) :
    filed ≤ max april billPlusThree ↔ filed ≤ billPlusThree := by omega

def historic (years tranche : Nat) := min years 5 * tranche

--@ 23007 | 历史自住房合格修复的评估增额在第五年完全计入，不随第六年再递增 | 地方条例、名录与历史委员会标准均满足，增额为五个等份，其余估值不动
theorem fifth (n : Nat) :
    historic 4 n + n = historic 5 n ∧ historic 6 n = 5*n := by
  simp [historic, Nat.succ_mul]

def service (cap earned : Nat) := min cap earned

--@ 23008 23011 | 老年志愿与退伍军人志愿计划默认上限仅在按小时可抵额超过一千五百时分离，差不超过五百 | 2023年1月1日起纳税年，地方分别采纳且合格、无125小时替代、税额充足，以美元计，不推叠加
theorem serviceGap (v : Nat) :
    (service 1500 v < service 2000 v ↔ 1500<v) ∧
    service 2000 v ≤ service 1500 v + 500 := by unfold service; omega

--@ 23008 23011 | 同改按一百二十五小时且按州最低时薪计抵，小时上限高于退伍默认而低于老年默认当且仅当时薪在十二和十六之间 | 假定服务满额、同一时薪以美分计、税额足，不断言实际时薪，地方已合法调整
theorem alternativeHours (cents : Nat) :
    150000 < 125*cents ∧ 125*cents < 200000 ↔ 1200<cents ∧ cents<1600 := by omega

def guardWindow (endDay day : Nat) := endDay<day ∧ day≤endDay+180

--@ 23009 22987 | 州外服役结束第一百八十日可已过普通无息末日却仍在军属延缓期 | §5L当地采纳，合资格国民警卫队或预备役受扶养人，§57仅对照，不推期后追溯利息
theorem guard (last ordinary : Nat) (h : ordinary<last+180) :
    ∃ d, ordinary<d ∧ guardWindow last d ∧ ¬guardWindow last (d+1) := by
  exact ⟨last+180,h,by unfold guardWindow; omega, by unfold guardWindow; omega⟩

def gateway (years percent : Nat) := 5≤years ∧ years≤20 ∧ 10≤percent ∧ percent≤100

--@ 23010 | 住房开发区同样百分比年数乘积不足以证明期限与幅度均合格 | §5M合格门户市、市场单元增值、项目认证与审批另核，不比较实际税额
theorem rateYears : gateway 10 10 ∧ ¬gateway 20 5 ∧ 10*10=20*5 := by
  unfold gateway; omega

def rentIncome (house localLimit ami : Nat) := house≤localLimit ∧ localLimit≤2*ami

--@ 23012 | 收入恰为区域中位数两倍仅当地上限也取两倍才过 | §5O(a) 2023年起采纳项目，全年入住按年可负担租约，收入材料齐备
theorem rentEdge (m l : Nat) : rentIncome (2*m) l m ↔ l=2*m := by
  unfold rentIncome; omega

--@ 23012 | 合格单元面积六百平方英尺、整栋二千四百时免税不得超过原税额四分之一 | 单栋，收益法已按全部单元公平市场租金评估，以不舍入同单位表示
theorem mixedUnits (tax exempt : Nat) : 2400*exempt ≤ 600*tax ↔ 4*exempt≤tax := by omega

def tenantRight (bill obligation : Nat) := bill<2*obligation
def mortgageRight (bill paid remaining : Nat) (prior : Prop) :=
  bill≤2*paid ∧ remaining<10 ∧ ¬prior

--@ 22994 | 租户负担义务与抵押权人已付金额取相同数值，减税申请资格的半数边界仅在恰半时分离 | §59 2016年7月1日起财政年，付租与持押分案比较，最后十日内且被评税人未申请，无其他资格
theorem standing (bill amount : Nat) :
    mortgageRight bill amount 0 False ∧ ¬tenantRight bill amount ↔ bill=2*amount := by
  simp [mortgageRight, tenantRight]; omega

--@ 22994 | 抵押权人已付足但距离截止还有十个完整日期或被评税人先申请，均不能走特定最后十日通道 | 最后一日编号零，连续开放，专指该款
theorem lastTen (b : Nat) :
    mortgageRight b b 9 False ∧ ¬ mortgageRight b b 10 False ∧ ¬ mortgageRight b b 0 True := by
  simp [mortgageRight]; omega

def retainRent (tax paid : Nat) (different : Prop) := tax≤paid ∧ ¬different

--@ 22908 22994 | 付租租户全额缴清评在自己名下的正数税且无另约，可抵租但不必满足另行租户申请的义务比例 | §12C与§59，租金足额，假定仅须承担一半，不排除直接被评税人资格
theorem rentVsStanding (k : Nat) : retainRent (2*k) (2*k) False ∧ ¬tenantRight (2*k) k := by
  simp [retainRent, tenantRight]

def securedShare (gross lien : Nat) := gross-lien

--@ 22905 22906 | 单笔固定额已登记抵押未交宣誓陈述时，按公平现金价值封顶的抵押权估值与抵押人剩余之和恰为总估值 | §12、12A 非豁免，单镇未分割，总估值取公平现金值，假设按记载额封顶计价
theorem lienSplit (gross stated : Nat) :
    min gross stated + securedShare gross (min gross stated) = gross := by
  unfold securedShare; omega

def estimatedShares (places estates : Nat) := 1<places ∨ 1<estates

--@ 22905 22947 | 单镇多地产同押一款也触发分项估计要求，未达到跨镇分摊的地理条件 | §34自愿提交宣誓陈述且抵押已登记，§12跨镇条款仅对照
theorem multiParcel (towns parcels : Nat) :
    estimatedShares towns parcels ∧ ¬(1<towns) ↔ towns≤1 ∧ 1<parcels := by
  unfold estimatedShares; omega

def divide (jan recorded request assessment ad : Nat) :=
  jan<recorded ∧ recorded≤request ∧ request≤assessment ∧ assessment<ad

--@ 23038 23041 | 分割在一月一日后并已登记、公告前依法分摊，三十日上诉期可延至公告之后 | 假定分割登记同日，权利人书面请求在登记后，§81从分摊行为计，末日开放
theorem appealAfterAd (advert assessed : Nat) (h : 5≤assessed) :
    divide 1 3 5 assessed advert ∧ advert<assessed+30 ↔
    assessed<advert ∧ advert-assessed<30 := by
  unfold divide; omega

--@ 23038 23042 | 两宗价值一比二分摊全额，若第一宗误收超额，排除违法超额恰还原其应负一份 | §78A、82 假设只有分摊错误，整除且无费用利息，不推其他瑕疵有效
theorem excessiveShare (first second over : Nat) (ratio : second=2*first) :
    3*((first+over)-over) = first+second ∧
    (first+over)-over+second = first+second := by omega

def verifyUntil (due filed : Nat) := max due filed + 36
def amendUntil (due filed : Nat) := max due filed + 42

--@ 22936 22944 | 动产清单法定审查终点因迟报顺延，提前报送不缩短 | §29要求提交，§31A按周年月序，不含未提交情形
theorem laterFiling (d f : Nat) : verifyUntil d f > d+36 ↔ d<f := by
  unfold verifyUntil; omega

--@ 22944 22969 | 同一管道或电信申报核账的三年终点后仍有六个月可更正认证 | §42A援引§31A，取实际与应报日较晚，具合理理由，证据已获，不延长核查权限
theorem sixMore (d f : Nat) :
    amendUntil d f = verifyUntil d f+6 ∧ f+42 ≤ amendUntil d f := by
  unfold verifyUntil amendUntil; omega

--@ 22969 | 更正认证后两月内评税交付与首发通知后一月内上诉，若提交即发账，合计不超三月 | §42A，日相同的月序，分清交付征收员与首次寄发
theorem amendedAppeal (cert assess appeal : Nat) (h : assess≤cert+2) (k : appeal≤assess+1) :
    appeal≤cert+3 ∧ (appeal=cert+3 ↔ assess=cert+2 ∧ appeal=assess+1) := by omega

def telephoneBar (missing unable knownFalse : Prop) := (missing ∧ ¬unable) ∨ knownFalse

--@ 22967 22968 | 电信公司不可控漏报仍须由专员估值，漏报抗辩不排除明知重大虚假这一独立障碍 | §41、42 估值上诉，虚假陈述与未报分案对照，未获延长
theorem estimateAnyway (missing : Prop) (h : missing) :
    missing ∧ ¬ telephoneBar missing True False ∧ telephoneBar False True True := by
  simp [telephoneBar, h]

def personalBar (days : Nat) (unable falseMaterial : Prop) :=
  (60<days ∧ ¬unable) ∨ falseMaterial
def abatementBar (days : Nat) (unable good : Prop) := 30<days ∧ ¬unable ∧ ¬good
def extensionOpen (unable good : Prop) := unable ∨ good

--@ 22956 23016 | 同日发起的动产估值信息与减税核查两请求，第三十一至六十日答复只越过后者 | §§38F、61A 真实完整，无善意尝试与不可控例外，单看各自上诉障碍
theorem requestClocks (d : Nat) :
    abatementBar d False False ∧ ¬personalBar d False False ↔ 31≤d ∧ d≤60 := by
  simp [abatementBar, personalBar]; omega

--@ 22954 22956 23016 | 逾六十日善意尝试可保留不动产延期空间并排除减税核查障碍，但动产一般书面申报仍受阻 | 三种独立请求，假定无不可控原因且无虚假，延期非当然给付
theorem goodFaith (d : Nat) (h : 60<d) :
    extensionOpen False True ∧ ¬abatementBar d False True ∧ personalBar d False False := by
  simp [extensionOpen, abatementBar, personalBar, h]

def penalty (classNo : Nat) (warned failed : Bool) :=
  if warned && failed then
    if classNo=1 then 50 else if classNo=3 ∨ classNo=4 then 250 else 0
  else 0

--@ 22954 | 有预警且申报不合格，商工两类次年加罚相同，为住宅额五倍，未预警不产生这项罚款 | §38D住宅罚业主，商工为业主或承租人，不将警告要求延及驳回
theorem warning (c : Nat) :
    penalty 3 true true = 5*penalty 1 true true ∧
    penalty 4 true true = penalty 3 true true ∧ penalty c false true=0 := by simp [penalty]

--@ 22955 22957 | 无不动产或动产书面申报时，第五十九条减税申请人身份仍可独立触发宣誓证言要求 | §38E、38G仅核可要求证言资格，申请人资格独立
theorem testimony (realReturn personalReturn applicant : Prop) :
    (realReturn ∨ applicant) ∧ (personalReturn ∨ applicant) ↔
    applicant ∨ (realReturn ∧ personalReturn) := by grind

def personalOpen (court official auditor contingent self : Prop) :=
  court ∨ official ∨ (auditor ∧ ¬contingent) ∨ self
def valuationOpen (court official atb comparable self : Prop) :=
  court ∨ official ∨ atb ∨ comparable ∨ self

--@ 22945 22981 | 仅有税务上诉委员会命令足以打开列举估值资料，却不等于法院命令打开动产清单明细 | §32、52B 局外人非审计或当事人，两个独立档案，非可比销售数据例外
theorem twoOrders :
    valuationOpen False False True False False ∧ ¬ personalOpen False False False False False := by
  simp [valuationOpen, personalOpen]

--@ 22945 | 私审计师报酬只要系于稽核结果或抗辩能否维持即不合资格，即使已经选定 | 仅检查履职所需且无其他阅档依据，或包含费用支付与金额
theorem feeContingency (outcome appeal : Prop) :
    personalOpen False False True (outcome ∨ appeal) False ↔ ¬outcome ∧ ¬appeal := by
  simp [personalOpen]

def excess2 (tax normal : Nat) := 2*tax-3*normal

--@ 22936 22949 22950 23015 23019 | 动产清单迟交无正当事由且估税超过正常额一半以上，初审上诉均只减超过一倍半的部分 | 已补交且配合核验，正常额指及时清单反事实，双倍精确金额，§37受§61例外限制
theorem lateList (tax normal : Nat) (h : 3*normal<2*tax) :
    2*tax-excess2 tax normal = 3*normal ∧ 0<excess2 tax normal := by
  unfold excess2; omega

--@ 23015 22993 | 迟交动产清单产生的超额为正仍可能达不到一美元最低减额 | 假定本应缴一百美元、无正当事由，按美分，最低门槛按单项
theorem oneDollar : 0<excess2 15099 10000 ∧ excess2 15099 10000<200 ∧
    excess2 15100 10000=200 := by unfold excess2; omega

def timelyAppeal (filed entered : Nat) := entered≤filed+3+3
def latePetition (filed noticeDays petition : Nat) (mistake : Prop) :=
  10<noticeDays ∧ mistake ∧ filed+6<petition ∧ petition≤filed+6+2

--@ 23018 23019 23020 23023 | 三个月不作为、三个月普通上诉、两个月迟延补救，在第八个月最后时点仍可请求救济 | 无书面同意延长、通知逾十日、已因错误漏期，同日月序，§65C须通知听证并由委员会裁量
theorem eightMonths (f : Nat) : ¬timelyAppeal f (f+8) ∧
    latePetition f 11 (f+8) True ∧ ¬latePetition f 11 (f+9) True := by
  simp [timelyAppeal, latePetition]

--@ 23018 23023 23024 | 恰十日送出不作为通知排除未通知补救，而另一付款错误路线从发现时起算两月 | 分案比较，§65D另假设及时上诉、依65B付款而误未足65及评税方协议，不推自动减免
theorem discovered (filed discovery : Nat) (h : filed+8<discovery) :
    ¬latePetition filed 10 (filed+7) True ∧
    filed+8 < discovery+2 ∧ discovery+1≤discovery+2 := by
  unfold latePetition; omega

def priorPaid (v p q paid : Nat) := v≤5000 ∨ p+q ≤ 2*paid

--@ 23019 23020 | 大额不动产上诉若前三年仅两年有应缴额，误将零年计入会降低门槛 | 县或ATB途径对照，排除Revere、Winthrop，假设采用历史平均且分期均无息，已减相关减免
theorem skipZero :
    ¬priorPaid 8000 6000 3000 3000 ∧ 6000+3000≤3*3000 ∧
    priorPaid 8000 6000 3000 4500 := by unfold priorPaid; omega

--@ 23019 | 年不动产税恰五千不触发超额付款条件，高一美元则须另核 | 仅§64该条件，假设有两个历史缴税年度，其他条件另核
theorem fiveThousand : priorPaid 5000 5000 5000 0 ∧ ¬priorPaid 5001 5000 5000 0 := by
  unfold priorPaid; omega

def firstBase2 (bill paid : Nat) := bill - 2*paid
def secondBase2 (bill paid : Nat) := min bill (2*(bill-paid))

--@ 22987 | 普通双期税款若十一月截止至五月截止间无新还款，两段计息本金之和恰为未清金额 | 2017年7月1日起财政年，已扣减免，无附加项目，及时发单，排除豁免与特殊期，两倍本金，起息点分别核
theorem principal (bill paid : Nat) :
    firstBase2 bill paid + secondBase2 bill paid = 2*(bill-paid) := by
  unfold firstBase2 secondBase2; omega

--@ 22987 22992 | 首期及时付半可使首段计息本金归零，却不够取得提前全额支付折扣 | 已采纳§58，非季度，正额、无其他项目，普通截止内支付，折扣以未折全额三个百分点计算
theorem halfNotFull (n : Nat) (h : 0<n) :
    firstBase2 (2*n) n=0 ∧ 100*n < 97*(2*n) := by unfold firstBase2; omega

def waiver (reassessed : Prop) (days : Nat) := ¬reassessed ∧ days≤30

--@ 22987 23036 23037 | §77重评税虽一般按普通规则计息，却排除首发三十日内交本金的强制免息 | §78与§57，重评合法、已产生利息，限本句豁免
theorem reassessment (d : Nat) (h : d≤30) : waiver False d ∧ ¬waiver True d := by
  simp [waiver,h]

def correctionWindow (sent received : Nat) := received≤sent+3

--@ 23035 23036 22994 | §76无意误估或§77重评账单首发后三月申请，即使超过通常截止仍可在特别期限内 | §59，对照普通期限，月序，非周末顺延，§76另受§75约束
theorem corrected (sent usual : Nat) (h : usual≤sent) :
    correctionWindow sent (sent+3) ∧ usual<sent+3 ∧ ¬correctionWindow sent (sent+4) := by
  unfold correctionWindow; omega

def refundGate (bill paid abated : Nat) := bill≤paid+abated
def refundable (abatement interest charges costs : Nat) :=
  (abatement + interest + charges + costs) - costs

--@ 23017 23026 | 原税全清且获减免，申请前法定成本即便已付也不并入返还额 | §62、69，列示的利息和收费均已付且不含法定成本，另计退税利息
theorem costsOut (a i c k : Nat) (h : 0<k) :
    refundable a i c k=a+i+c ∧ refundable a i c k<a+i+c+k := by
  unfold refundable; omega

--@ 23026 23027 | 已获减免即可取得证明，不代表净税尚欠时可领退款 | 正欠款，证书按获批事实，退款只检验余额障碍
theorem outstanding (bill paid abated : Nat) (h : paid+abated<bill) (approved : Prop) (ha : approved) :
    approved ∧ ¬refundGate bill paid abated := by exact ⟨ha,Nat.not_le.mpr h⟩

--@ 23026 | 支付在到期前则退税息从到期起，支付在后则从支付起，净税未清期间不计 | 单次结清，无中断，按日期索引，年率百分之八另算
theorem interestStart (paid due now : Nat) :
    now-max paid due = min (now-paid) (now-due) := by omega

def reserve (balance outstanding : Nat) := balance-outstanding

--@ 22932 23028 | 税权账户内最终减掉本章税本金亦须冲减备抵，若未收权证余额同步等额下降，超额转储金额不变 | §70A按2016年218章249条适用，§25认证余额，无费用利息，假定同一笔两侧均足额
theorem overlay (b o x : Nat) (_hb : x≤b) (ho : x≤o) :
    reserve (b-x) (o-x) = reserve b o := by unfold reserve; omega

--@ 23021 23028 | 先有效提出减税、后市镇取得房产，税权账户税额扣减可与按减免前置重算的赎回本金一致 | 仅本金，其他收费利息分别重算，申请在启动前，减免已终局且已记账
theorem redemption (base later cut : Nat) (h : cut≤base) :
    base+later-cut = (base-cut)+later := by omega

def publicReview (record application authorized : Prop) := record ∨ (application ∧ authorized)

--@ 23014 22981 | 公开的减免登记不能单独打开相应申请书或列举的估价材料 | 无诉讼例外、无令状或当事人资格、无可比销售请求，局外人
theorem files :
    publicReview True False False ∧ ¬publicReview False True False ∧
    ¬valuationOpen False False False False False := by simp [publicReview, valuationOpen]

end MA.Levy46.Levy
#print axioms MA.Levy46.Levy.distinctBases
#print axioms MA.Levy46.Levy.districtRound
#print axioms MA.Levy46.Levy.townTie
#print axioms MA.Levy46.Levy.transition
#print axioms MA.Levy46.Levy.certificateChoice
#print axioms MA.Levy46.Levy.bonusGap
#print axioms MA.Levy46.Levy.excludeLand
#print axioms MA.Levy46.Levy.halfLoss
#print axioms MA.Levy46.Levy.paymentLag
#print axioms MA.Levy46.Levy.averageCap
#print axioms MA.Levy46.Levy.lowHome
#print axioms MA.Levy46.Levy.lastYearFloor
#print axioms MA.Levy46.Levy.storefront
#print axioms MA.Levy46.Levy.exemptionWindow
#print axioms MA.Levy46.Levy.fifth
#print axioms MA.Levy46.Levy.serviceGap
#print axioms MA.Levy46.Levy.alternativeHours
#print axioms MA.Levy46.Levy.guard
#print axioms MA.Levy46.Levy.rateYears
#print axioms MA.Levy46.Levy.rentEdge
#print axioms MA.Levy46.Levy.mixedUnits
#print axioms MA.Levy46.Levy.standing
#print axioms MA.Levy46.Levy.lastTen
#print axioms MA.Levy46.Levy.rentVsStanding
#print axioms MA.Levy46.Levy.lienSplit
#print axioms MA.Levy46.Levy.multiParcel
#print axioms MA.Levy46.Levy.appealAfterAd
#print axioms MA.Levy46.Levy.excessiveShare
#print axioms MA.Levy46.Levy.laterFiling
#print axioms MA.Levy46.Levy.sixMore
#print axioms MA.Levy46.Levy.amendedAppeal
#print axioms MA.Levy46.Levy.estimateAnyway
#print axioms MA.Levy46.Levy.requestClocks
#print axioms MA.Levy46.Levy.goodFaith
#print axioms MA.Levy46.Levy.warning
#print axioms MA.Levy46.Levy.testimony
#print axioms MA.Levy46.Levy.twoOrders
#print axioms MA.Levy46.Levy.feeContingency
#print axioms MA.Levy46.Levy.lateList
#print axioms MA.Levy46.Levy.oneDollar
#print axioms MA.Levy46.Levy.eightMonths
#print axioms MA.Levy46.Levy.discovered
#print axioms MA.Levy46.Levy.skipZero
#print axioms MA.Levy46.Levy.fiveThousand
#print axioms MA.Levy46.Levy.principal
#print axioms MA.Levy46.Levy.halfNotFull
#print axioms MA.Levy46.Levy.reassessment
#print axioms MA.Levy46.Levy.corrected
#print axioms MA.Levy46.Levy.costsOut
#print axioms MA.Levy46.Levy.outstanding
#print axioms MA.Levy46.Levy.interestStart
#print axioms MA.Levy46.Levy.overlay
#print axioms MA.Levy46.Levy.redemption
#print axioms MA.Levy46.Levy.files
