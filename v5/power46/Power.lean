import Std
namespace MA.Power46

def withinTest (measured standard : Nat) :=
  98*standard ≤ 100*measured ∧ 100*measured ≤ 102*standard

--@ 37309 37311 | 正误差超过2%才越过法定正确区间上端，恰2%仍被视为正确 | 正基准，客户请求检验的电表，计数偏快不自动认定退款金额
theorem fastMeter (m s : Nat) (h : s ≤ m) :
    ¬withinTest m s ↔ 102*s < 100*m := by unfold withinTest;omega

--@ 37309 37311 | 低读逾2%同样在视为正确范围外，但不满足过快退检验费条件 | 电表，仅区分费用触发与读数，是否对客户不利另判
theorem slowMeter (m s : Nat) (h : 100*m < 98*s) :
    ¬withinTest m s ∧ ¬(102*s < 100*m) := by unfold withinTest;omega

--@ 37309 37310 | 审定检验支出在年上限内时，费用不足由公司承担的差额加已覆盖部分等于总支出 | 年支出含报酬及旅费等，费用按实际收到总额，非重复计入客户退款
theorem assessment (expense fees : Nat) (h : expense ≤ 3000) :
    min expense fees + (expense-fees)=expense ∧ expense-fees ≤ 3000-fees := by omega

--@ 37305 37307 37370 | 家庭照明电按两档费率收费，千瓦时总量及合计款一致仍不足以替代分档用量和分项费率 | 1998年过渡后，两档用量均正，反例只比较用量分解不固定费率，燃料项另列
theorem consumption (base : Nat) :
    (base+1)+2=(base+2)+1 ∧ base+1 ≠ base+2 ∧
    2*(base+1)+2*3=2*(base+2)+4*1 := by omega

--@ 37306 37313 | 同一十二个月家用额达七美元而不满九美元时，气表附加费禁线已到、电表尚未到 | 分开比较两种单一供应，非市营，排除已获批季节等例外，金额美分，未判低额收费有效
theorem chargeBand (cents : Nat) :
    (7*100 ≤ cents ∧ ¬9*100 ≤ cents) ↔ 700 ≤ cents ∧ cents ≤ 899 := by omega

--@ 37313 37315 37306 | 仅欠家电购价且无合法服务费表费欠款，不能靠表费例外获得停供事由 | 家电向同一公司购买，普通住宅，分别输入有效服务和表费欠款
theorem applianceOnly (service meter appliance : Nat) :
    (0 < service+meter+appliance ∧ ¬0 < service+meter) ↔
    0 < appliance ∧ service=0 ∧ meter=0 := by omega

--@ 37312 37313 | 两台预付表存款火灾损失不能只按大额一表计算，公司总责任超过该值恰在两表均有损失 | 同一公司，无其他损失，未判断是否抵扣欠费
theorem prepaid (a b : Nat) : max a b < a+b ↔ 0 < a ∧ 0 < b := by omega

--@ 37300 37301 | 灾害时警方准入危险建筑的条件与平常查表权限不等价，持证并不补足未书面授权 | 火灾、潜在公共危险、为断供入内；普通查表另需供应场所和合理时间
theorem emergencyAccess (written badge routine : Prop) :
    ((written ∧ badge) ∧ ¬(written ∧ badge ∧ routine)) ↔ written ∧ badge ∧ ¬routine := by grind

--@ 37303 37370 | 已提供竞争供应商报价仍不足以在设施未全部部署时实施三工作日切换 | §116C(d)2022核准计划，住宅或小商户；不引用受特别生效条款约束的(a)
theorem switching (offers deployed : Prop) (days : Nat) (h : offers) :
    (offers ∧ ¬(deployed ∧ days ≤ 3)) ↔ ¬deployed ∨ 3 < days := by grind

--@ 37313 37317 | 租客公告与入内通知分别达标的同日方案受较迟者支配，且公告所列日期不能超过第30日 | 非登记客户租客，假设拟列日即入内日，三日排除周末假日的最早合法日从外部日历给定，另须符合规章
theorem listedDate (posted entryFloor : Nat) :
    (∃ day, posted+15 ≤ day ∧ day ≤ posted+30 ∧ entryFloor ≤ day) ↔
      entryFloor ≤ posted+30 := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨posted+30,by omega⟩

--@ 37317 | 租客对份额未达成协议且公告列日当时无裁定，续供裁定期最晚可到公告后第45日，取等须两段均到上界 | 公告日后15至30日为原定日，延期最多15日，非确认届时可断供
theorem tenantDecision (posted listed ruled : Nat) (a : listed ≤ posted+30) (b : ruled ≤ listed+15) :
    ruled ≤ posted+45 ∧ (ruled=posted+45 ↔ listed=posted+30 ∧ ruled=listed+15) := by omega

--@ 37317 | 租客代付款在连续两期租金抵扣后剩余额恰为原付款减两期合计的非负部分 | 选择抵租路径，每次尽量抵扣，未同时向房东索还
theorem rentCredit (paid rent nextRent : Nat) :
    paid-min paid rent-min (paid-min paid rent) nextRent=paid-(rent+nextRent) := by omega

--@ 37316 37313 | 持牌护理机构向客户与主管部门发书面通知，较晚一方延误会逐日推迟14日下界 | 仅通知时限，仍受主管部门条件与其他章内要求限制
theorem hospital (client agency day : Nat) :
    (client+14 ≤ day ∧ agency+14 ≤ day) ↔ max client agency +14 ≤ day := by omega

def hardshipBlock (hard serious heatWinter : Prop) (months : Nat) :=
  hard ∧ (serious ∨ heatWinter ∨ months < 12)
--@ 37314 37319 37321 | 婴儿满周岁时，三项欠费停供保护由有转无恰要求经济困难且另两项均未成立 | 同一住家，严重疾病含有效书证，供暖含法定冬季，月龄11至12，无更幼同住者，不推断可停供
theorem birthday (hard serious winter : Prop) :
    (hardshipBlock hard serious winter 11 ∧ ¬hardshipBlock hard serious winter 12) ↔
      hard ∧ ¬serious ∧ ¬winter := by simp [hardshipBlock];grind

--@ 37318 37321 | 有住所内未满一岁者即不可能同时满足所有住户均满65岁 | 婴儿为实际居民，年龄按整月，最低年龄含所有居民，未否定混龄户其他保护
theorem residents (youngest infant : Nat) (k : youngest ≤ infant) (h : infant < 12) :
    ¬(65*12 ≤ youngest) := by omega

--@ 37314 37319 37321 | 已认证且经济困难时，婴儿或冬季单一分支遇较早欠费停供可与法规复供条件分离 | 外部220 CMR 25.03(1)，此前分别指出生或11月15日前，疾病不受该条件；只对照字面不推导复供权
theorem earlierCut (ill infant winter preBirth preSeason : Prop) :
    ((ill ∨ infant ∨ winter) ∧ ¬(ill ∨ (infant ∧ ¬preBirth) ∨ (winter ∧ ¬preSeason))) ↔
    ¬ill ∧ (infant ∨ winter) ∧ (infant → preBirth) ∧ (winter → preSeason) := by grind

--@ 37321 37314 | 婴儿书证与困难表的七日时钟自不同事件起算，同日寄回应满足较早截止日 | 外部220 CMR 25.03，婴儿通知及困难表收件日期独立，先收到表才能同日寄回，无延期
theorem infantPaper (notice receipt : Nat) :
    (∃ sent, receipt ≤ sent ∧ sent ≤ receipt+7 ∧ sent ≤ notice+7) ↔
      receipt ≤ notice+7 := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨receipt,by omega⟩

--@ 37317 37320 | 租客交足裁定份额与住宅客户令人满意的部分付款均可有余额，恢复不必以清偿全部作为数值条件 | 两条路径分别已获认可且服务确停，租客须尽快恢复，未合并主体
theorem partialPayment (due portion : Nat) (h : 0 < portion) (k : portion < due) :
    0 < due-portion ∧ due-portion < due ∧ portion+(due-portion)=due := by omega

--@ 37322 37317 | 租客公告干扰罚金不超过25，企业故意违反保护条款经听证的100上限有更宽区间 | 仅比较上限，非同一主体或合并罚金
theorem penalties (fine : Nat) : (fine ≤ 100 ∧ ¬fine ≤ 25) ↔ 26 ≤ fine ∧ fine ≤ 100 := by omega

--@ 37323 37529 | 新申请人无本人欠款时，不得仅因前客欠款拒供，不等于主管部门必可命令仅输气企业供应 | 有请求与通知，限仅输气且会永久亏损例外，公共利益、替代品另审
theorem arrears (old own : Nat) (transmit loss : Prop) :
    ((old>0 ∧ own=0) ∧ ¬¬(transmit ∧ loss)) ↔ old>0 ∧ own=0 ∧ transmit ∧ loss := by grind


def dailyMax (days : Nat) := min (500000*days) 50000000
--@ 37376 37377 | 相关系列按违法日项累计，上限首次饱和在100项，实际征收才冲回客户 | 投资者所有配电公司，日项为各违规持续日数之和，以美元计最高值，分配方式另定
theorem seriesCap (days : Nat) : dailyMax days = 50000000 ↔ 100 ≤ days := by unfold dailyMax;omega

--@ 37376 37377 | 同一系列两项违规分开封顶会高估可冲回总上界的精确条件 | 同一符合条件企业，不把无关联系列合并，比较两项分别为正的情形
theorem pooledCap (a b : Nat) :
    dailyMax (a+b) < dailyMax a + dailyMax b ↔ 0<a ∧ 0<b ∧ 100<a+b := by
  unfold dailyMax;omega

--@ 37376 | 应急标准调查申请从补救后90日算，不能统一用违规开始日代替 | 有权申请主体，比较两个截止，无依职权程序
theorem petition (started fixed : Nat) (h : started ≤ fixed) :
    (∃ filed, started+90 < filed ∧ fixed ≤ filed ∧ filed ≤ fixed+90) ↔ started < fixed := by
  constructor
  · rintro ⟨_,_,_,_⟩;omega
  · intro _;exact ⟨fixed+90,by omega⟩

--@ 37371 37370 | 100美元以下损害调解档不含整百美元，分别低于上限的两项合计可越界 | 两项美分金额，未判断能否合并，账单争议教育程序另论
theorem damages (a b : Nat) (h : a<10000) (k : b<10000) :
    ((a<10000 ∧ b<10000) ∧ ¬ a+b<10000) ↔ 10000-a ≤ b := by omega

--@ 37288 37289 37293 | 热值有正式替代标准时，低于一般值而达到较低个别值的读数不因一般值自动计入缺陷 | 纯度另合格，通知听证程序已履行，个别豁免有效期内，无后续标准
theorem localGas (normal localBTU measured : Nat) :
    (measured < normal ∧ ¬measured < localBTU) ↔ localBTU ≤ measured ∧ measured < normal := by omega

--@ 37290 37294 | 年供售量严格超过1500万立方英尺才进入量热室要求，地点恰四分之一英里不低于下限 | 主管部门已要求，体积口径，不将批准使用的热量单位直接替代体积，距离英尺
theorem calorimeter (sales feet : Nat) :
    (sales>15000000 ∧ 4*feet ≥ 5280) ↔ sales≥15000001 ∧ feet≥1320 := by omega

--@ 37293 37289 | 三次非连续不达标检查即使中间有合格检查仍可在30连续日内触发 | 按日序含首尾，三个固定热值缺陷经指定平均，无不可避免原因或事故，不推定已追缴
theorem anyThirty (first last : Nat) (h : first ≤ last) :
    (∃ window, window ≤ first ∧ last < window+30) ↔ last-first ≤ 29 := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro _;exact ⟨first,by omega⟩

--@ 37293 | 若三次检查本身连续，则首末相隔30日或更久也可按另一分支触发 | 三次均低于有效标准，未被认定为不可避免或意外
theorem consecutive (span : Nat) (consec : Prop) :
    ((consec ∨ span ≤ 29) ∧ ¬span ≤ 29) ↔ consec ∧ 30 ≤ span := by grind

--@ 37533 37534 | 价格投诉普通客户凑足二十人时触发听证，十九人还差一人，但无须客户门槛的主体可独立提出 | 书面有效，特定公职主体或机关主动另列，不推断改变价格
theorem complaints (count : Nat) (alternate : Prop) :
    (¬(20 ≤ count ∨ alternate) ∧ (20 ≤ count+1 ∨ alternate)) ↔
      count=19 ∧ ¬alternate := by grind

--@ 37534 | 电五年与气十年最低备案频率同时达标须以较早期限为准，起点不同会反转先后 | 各自上次备案周年月日相同，排除第165章主体、发电及供应商，更严指定日另审
theorem rateCycles (electric gas : Nat) :
    gas+10 < electric+5 ↔ gas+5 < electric := by omega

--@ 37534 | 法定14日期满的次月首日与一般涨价听证提前21日不保证同序 | 同日备案刊登，次月1日按实际日历输入，未另获授权或暂停；不推定听证前即可收费
theorem rateHearing (file first : Nat) (h : file+14 < first) :
    (file+14 < first ∧ first < file+21) ↔ 15 ≤ first-file ∧ first-file ≤ 20 := by omega

--@ 37534 37535 | 车辆压缩气销售不受费率规制仍不得让非车辆客户成本上升或可用量下降 | 加气站气商已分账，成本与用量比较限可归因于该业务的变化
theorem vehicleSales (oldCost newCost oldQty newQty : Nat) :
    ¬(newCost ≤ oldCost ∧ oldQty ≤ newQty) ↔ oldCost < newCost ∨ newQty < oldQty := by omega

def reviewClause (months : Nat) (approval review : Prop) := months ≤ 12 ∨ approval ∨ review
--@ 37536 37537 37538 | 同期超一年关联采购与服务合同均未获批时，一项价格复核条款不能替代另一项报酬复核 | 两份独立合同，限首句缔约条件，无生产商、替代能源或获准豁免，不解读末句无效范围，合理性举证另审
theorem affiliatePair (months : Nat) (price fee : Prop) (h : 12 < months) :
    (reviewClause months False price ∧ reviewClause months False fee) ↔ price ∧ fee := by
  simp [reviewClause,Nat.not_le.mpr h]

--@ 37538 | 两项关联投资先汇总再取成本较低者会在哪些情况下高估逐项估值之和 | 假定分别估值，实际成本与有用资产净原价固定，不判收益率
theorem valuation (a b x y : Nat) :
    min a x + min b y < min (a+b) (x+y) ↔ (a<x ∧ y<b) ∨ (x<a ∧ b<y) := by omega

--@ 37544 37534 | 住宅单元适用费率下调而公共区未动时，原来合规的公共区费率可能越界 | 仅业主专用共用区，新表已生效并按适用读表期，单一可比住宅费率
theorem condo (common oldRate newRate : Nat) :
    (common ≤ oldRate ∧ ¬common ≤ newRate) ↔ newRate < common ∧ common ≤ oldRate := by omega

--@ 37545 37534 | 两类等额反向收入调整总额中性，正向类别仍可能严格超10%分期门槛 | 基础配电费程序，假定影响按正向类别原收入测算，等收益分配已完成，未规定分期期数
theorem neutral (base other shift : Nat) (h : shift ≤ other) :
    (base+shift+(other-shift)=base+other ∧ 100*shift>10*base) ↔ base/10 < shift := by omega

--@ 37546 | 事故供应方与警长同为24小时限期但从知悉时差产生不同截止点，法医另有七日 | 合格伤亡事故，警长及法医同刻得知，日为24小时，书面报告
theorem accident (incident notice : Nat) (h : incident < notice) :
    incident+24 < notice+24 ∧ notice+7*24-(notice+24)=144 := by omega

--@ 37324 37539 37533 37534 | 政府过期合同继续供能仍须考虑55日罚金禁期，丧失早付折扣并非该罚金 | 同一气电公司，未签新约且依旧约或备案及命令计价，天数为已届整日，不判断期满后可收费
theorem unpaidPublic (bill paid : Nat) (h : bill ≤ paid) :
    paid < bill+55 ↔ paid-bill ≤ 54 := by omega

--@ 37539 37306 | 家用失去早付折扣后可回至原账单，不由此产生超出原额的迟付罚金 | 无其他增项，不含未经许可表费，折扣不超过原额
theorem discount (bill d extra : Nat) (h : d ≤ bill) :
    bill-d+d+extra > bill ↔ extra>0 := by omega


--@ 9128 9192 9131 9196 | 地方能源管理RFP与RFQ两路，提前15工作日备案与签后15工作日内交执行本可选的签署日区间 | 以工作日序表示，签署当日可交，完整材料，非一般售能合约
theorem emsDates (draft signed copyDay : Nat) :
    (draft+15 ≤ signed ∧ signed ≤ copyDay ∧ copyDay ≤ signed+15) ↔
    max (draft+15) (copyDay-15) ≤ signed ∧ signed ≤ copyDay := by omega

--@ 9131 9196 | 两次报送间隔没有固定30工作日上限，可因第一份提前而任意增长 | 两路能源合同均无其他提前量限制的局部检验
theorem earlyDraft (extra : Nat) :
    ∃ sign copyDay, 15 ≤ sign ∧ sign ≤ copyDay ∧ copyDay ≤ sign+15 ∧ 30+extra=copyDay :=
  ⟨15+extra,30+extra,by omega⟩

--@ 9133 9198 9131 9196 | 签约后第15工作日才随执行本报修订，拟第24工作日生效会少一天 | RFP或RFQ均未超范围，修订至少提前十工作日备案，无豁免
theorem amendment (signed effective : Nat) :
    signed+15+10 ≤ effective ↔ signed+25 ≤ effective := by omega

--@ 9134 9199 | 两路最终报告期限差为终止后第91日起至满六个月之前 | 比较两份地方合同同日终止，六个月周年由日历给出，10.07按严格早于，无豁免
theorem finalReport (endDay sixMonths filed : Nat) :
    (endDay ≤ filed ∧ filed < sixMonths ∧ ¬filed ≤ endDay+90) ↔
      endDay+91 ≤ filed ∧ filed < sixMonths := by omega

--@ 9132 9197 | 年度保证节约额若首年不足次年超额，跨年合并会低估逐年缺口 | 两年等额保证，计量同口径，RFQ补偿书面保证，RFP按年补足方式另定
theorem guarantee (target first second : Nat) (a : first < target) (b : target < second) :
    2*target-(first+second) < (target-first)+(target-second) := by omega

--@ 9195 9196 | 第三顺位开始谈判时，审计已完且第一第二顺位均已正式结束才能满足顺序 | RFQ，前两轮未达成，假设各审计条件满足于同一时点，以时序编号区分先后
theorem negotiation (audit first second third : Nat) (h : first < second) :
    (audit < third ∧ first < third ∧ second < third) ↔ max audit second < third := by omega

--@ 9135 9200 | 两路调查可由主管部门主动发起，RFQ选择承包人上诉限制不等于阻止调查 | 无正式投诉，合理根据独立输入，非欺诈或串谋时只检验选择上诉限制
theorem inquiry (cause own fraud collusion : Prop) :
    ((cause ∧ (False ∨ own)) ∧ ¬(fraud ∨ collusion)) ↔
    cause ∧ own ∧ ¬fraud ∧ ¬collusion := by grind

--@ 9136 9201 9198 9133 | 即使有效豁免修订提前报送，超出采购范围的问题仍独立存在 | 仅该项书面豁免，其他法规和法律完整适用，不判批准义务
theorem limitedWaiver (timely waiver inScope : Prop) (h : waiver) :
    ((timely ∨ waiver) ∧ inScope) ↔ inScope := by simp [h]


--@ 37313 37300 | 同时受供两处，仅第一处欠费时不得仅依欠费条款进入第二处，常规查表权限另核 | 两处账单已分配，合法欠款非负，通知和时段另满足，不授权依检查权停供
theorem distinctSites (one two : Nat) :
    (0 < one+two ∧ ¬0 < two) ↔ 0 < one ∧ two=0 := by omega

--@ 37313 37316 | 护理机构两处书面通知均到14日与入内三日排除休日要求同时满足，最早日期取三项最大 | 欠费入内，排除日折为外部实算日差，部门另定条件满足，尚须核小时
theorem entryDate (cust dept mailed skipped day : Nat) :
    (cust+14 ≤ day ∧ dept+14 ≤ day ∧ mailed+3+skipped ≤ day) ↔
      max (max cust dept+14) (mailed+3+skipped) ≤ day := by omega

--@ 37313 | 欠费入内窗口内部各整分钟，严格晚于早八点且早于下午四点时，以中午为中心相差不到四小时 | 仅窗口内部，不裁断恰在08或16点，分钟从午夜计，其他条件另核
theorem insideHours (minute : Nat) :
    (8*60 < minute ∧ minute < 16*60) ↔
      minute-720 < 240 ∧ 720-minute < 240 := by omega

--@ 37317 37313 | 原列停供日符合15到30日窗口，不足以推出实际停供也在该窗口内 | 公告规定该日或之后，举例因裁定而延后，非授权第31日必可停
theorem notActualCap (given : Nat) :
    ∃ listed later, given+15 ≤ listed ∧ listed ≤ given+30 ∧
      listed < later ∧ later ≤ listed+15 ∧ given+30 < later := by
  exact ⟨given+30,given+31,by omega⟩

--@ 37534 | 法定暂停期限上限以原本生效日算，连续两次暂停不能各取满十个月 | 按连续整月合计，原生效日固定，不涉及另行命令更改费表
theorem suspension (first second : Nat) (h : first ≤ 10) :
    first+second ≤ 10 ↔ second ≤ 10-first := by omega


end MA.Power46
#print axioms MA.Power46.fastMeter
#print axioms MA.Power46.slowMeter
#print axioms MA.Power46.assessment
#print axioms MA.Power46.consumption
#print axioms MA.Power46.chargeBand
#print axioms MA.Power46.applianceOnly
#print axioms MA.Power46.prepaid
#print axioms MA.Power46.emergencyAccess
#print axioms MA.Power46.switching
#print axioms MA.Power46.listedDate
#print axioms MA.Power46.tenantDecision
#print axioms MA.Power46.rentCredit
#print axioms MA.Power46.hospital
#print axioms MA.Power46.birthday
#print axioms MA.Power46.residents
#print axioms MA.Power46.earlierCut
#print axioms MA.Power46.infantPaper
#print axioms MA.Power46.partialPayment
#print axioms MA.Power46.penalties
#print axioms MA.Power46.arrears
#print axioms MA.Power46.seriesCap
#print axioms MA.Power46.pooledCap
#print axioms MA.Power46.petition
#print axioms MA.Power46.damages
#print axioms MA.Power46.localGas
#print axioms MA.Power46.calorimeter
#print axioms MA.Power46.anyThirty
#print axioms MA.Power46.consecutive
#print axioms MA.Power46.complaints
#print axioms MA.Power46.rateCycles
#print axioms MA.Power46.rateHearing
#print axioms MA.Power46.vehicleSales
#print axioms MA.Power46.affiliatePair
#print axioms MA.Power46.valuation
#print axioms MA.Power46.condo
#print axioms MA.Power46.neutral
#print axioms MA.Power46.accident
#print axioms MA.Power46.unpaidPublic
#print axioms MA.Power46.discount
#print axioms MA.Power46.emsDates
#print axioms MA.Power46.earlyDraft
#print axioms MA.Power46.amendment
#print axioms MA.Power46.finalReport
#print axioms MA.Power46.guarantee
#print axioms MA.Power46.negotiation
#print axioms MA.Power46.inquiry
#print axioms MA.Power46.limitedWaiver
#print axioms MA.Power46.distinctSites
#print axioms MA.Power46.entryDate
#print axioms MA.Power46.insideHours
#print axioms MA.Power46.notActualCap
#print axioms MA.Power46.suspension
