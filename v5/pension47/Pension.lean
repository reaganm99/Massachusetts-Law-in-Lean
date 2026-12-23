import Std
namespace MA.Pension47

def chapterAward (dollars : Nat) := dollars=300000
def regulationAward (dollars : Nat) := dollars=100000
--@ 22491 16797 | 同一笔因公死亡一次性给付若同时取§100A与规章固定字面额，则无任何金额满足 | 假设同一合格消防员、单一配偶及拨款，§100A(c)与941 CMR 2.07(5)快照，诊断版本差异，不认定两额同时有效
theorem awardMismatch : ¬∃ dollars, chapterAward dollars ∧ regulationAward dollars := by
  unfold chapterAward regulationAward;omega

--@ 22491 16797 22490 | 把§100另付的配偶首期年额基数纳入两套现金合计后，差额仍固定20万美元 | 合格消防员因出警事故死亡，初始年养老金按职位最高薪，忽略以后调薪，非两笔死亡金相加
theorem spousePackage (salary maximum : Nat) (h : salary ≤ maximum) :
    (maximum+300000)-(maximum+100000)=200000 ∧
    maximum+300000-(salary+100000)=200000+(maximum-salary) := by omega

inductive Relative where | spouse | kids | parent | none deriving DecidableEq
def family (spouse kids parent : Bool) :=
  if spouse then Relative.spouse else if kids then Relative.kids
  else if parent then Relative.parent else Relative.none
--@ 22491 16797 | 父母达到依赖证明门槛后，按亲属顺序仍须无配偶且无子女方列入 | 上一年正分母，父母在世，顺序按(d)先配偶再子女再父母，仅文件条件，不认定额外法定资格
theorem parentPriority (spouse kids : Bool) (income support : Nat) (h : income ≤ 2*support) :
    (income ≤ 2*support ∧ family spouse kids true = Relative.parent) ↔
      spouse=false ∧ kids=false := by cases spouse <;> cases kids <;> simp [h,family]

--@ 22491 16797 | 假定总供养基数为正整美元，父母的至少50%依赖证明门槛在奇数时须向上取整 | 仅2.07(2)(h)文件项，上一年口径，配偶子女均不在世，分母由主管方输入
theorem dependentProof (support odd : Nat) :
    50*(2*odd+1) ≤ 100*support ↔ odd+1 ≤ support := by omega

--@ 16797 16801 | 签署首份表格不能提前整套提交日期，若开听证并在交齐时发通知则以最晚交表后30日为最早日期 | 两份均为必需表件，电子方式假设已获准，30日按至少解释，不假定必开听证
theorem completion (a b hearing : Nat) :
    max a b+30 ≤ hearing ↔ a+30 ≤ hearing ∧ b+30 ≤ hearing := by omega

--@ 22681 22682 | 心血管和呼吸疾病条款的伤残程度条件仅在部分伤残且无完全伤残或死亡时分开 | 共同覆盖的受薪制服消防员，分别满足病种及检查，未有反证，仅比较后果门槛
theorem partialOnly (part total death : Prop) :
    ((part ∨ total ∨ death) ∧ ¬(total ∨ death)) ↔ part ∧ ¬total ∧ ¬death := by grind

--@ 22683 22491 22681 22682 | 即使服役满五年且职业病推定在其他程序可满足，单凭推定不能补足§100A独立因公要件 | 消防员列举癌症，检查、暴露、现场出勤和死亡均满足，无反证，§100A(e)排除三种推定
theorem noPresumption (years : Nat) (direct : Prop) :
    ((5 ≤ years ∨ direct) ∧ ¬direct) ↔ 5 ≤ years ∧ ¬direct := by grind

--@ 22683 | 发现时服役至少五年与离开后五年内发现是两个独立界线，延迟发现不能弥补短服役 | 连续服役，退役后才首次发现且无更早应知，按整周年并含末日，仅时间条件
theorem discovery (start last found : Nat) (h : start ≤ last) (k : last ≤ found) :
    (5 ≤ last-start ∧ found-last ≤ 5) ↔ start+5 ≤ last ∧ found ≤ last+5 := by omega

def pension72 (event annual : Nat) := 72 * max event annual
--@ 22660 | 事故死亡年金两基数先取较大再乘72%，基数有差时用较小者会低估 | 普通在职分支，非已意外伤残退休，美元基数转美分，未套其他限制
theorem bases (a b : Nat) :
    pension72 a b - 72*min a b = 72*(max a b-min a b) := by unfold pension72;omega

--@ 22660 22499 | 同一受益人两路均有资格必须择一，若两额均正，并领会严格超过任一合法选择 | §9与Option C，无其他独立权利，不允许拆给不同受益人双领全额
theorem election (accident c : Nat) :
    max accident c < accident+c ↔ accident>0 ∧ c>0 := by omega

--@ 22500 22501 22660 22499 | 待决期间按Option D或§12B已领额从§9首笔扣除后总额守恒，扣除额唯一 | 死亡后一年内合法选择，先付总额不超过首笔，首笔起原支付停止
theorem offset (interim first net : Nat) (h : interim ≤ first) :
    interim+net=first ↔ net=first-interim := by omega

--@ 22500 22660 | 待决先付超过首笔时，非负金额模型不可能完整冲抵 | 反例诊断，仅字面首笔减总额公式，未推定实务必有此情形或授权负给付
theorem excessInterim (interim first : Nat) :
    (¬∃ net, interim+net=first) ↔ first<interim := by
  constructor
  · intro h;have k : ¬interim ≤ first := fun _ => h ⟨first-interim,by omega⟩;omega
  · rintro h ⟨_,_⟩;omega

def childBase (n : Nat) := if n=0 then 0 else 120 + 90*(n-1)
--@ 22501 22493 | §12B首名与后续儿童月基数不同，将同一家庭拆成两组分别套首名基数会多算30美元 | 两组均非空，未计§102(e)生活费用补充及总额上限
theorem splitChildren (m n : Nat) (h : 0<m) (k : 0<n) :
    childBase m + childBase n = childBase (m+n)+30 := by
  simp [childBase,Nat.ne_of_gt h,Nat.ne_of_gt k];omega

--@ 22501 22493 | 仅适用§12B时再增一名儿童的年度基数增量受死亡时工资上限的剩余额限制 | 原有一名以上，月基数未调增，其余年额固定，取上限算术，不计算个体份额
theorem cappedIncrease (n other salary : Nat) :
    min salary (other+12*childBase (n+2)) - min salary (other+12*childBase (n+1)) =
      min 1080 (salary-(other+12*childBase (n+1))) := by
  simp [childBase];omega

--@ 22501 22502 | 未入会者遗属补缴本金但未付累息，在同样两年服务及一年婚龄下仍未达到补足条件 | 原可入会，§12C遗孀及子女，其他条件成立，利息外生
theorem nonMember (service marriage principal interest : Nat) :
    (24 ≤ service ∧ 12 ≤ marriage ∧ principal < principal+interest) ↔
      2*12 ≤ service ∧ 12 ≤ marriage ∧ interest>0 := by omega

--@ 22501 | 排除丧失谋生能力情形，持续全日制身份改变资格的完整年龄区间是18至21岁 | 合格在校，未婚、未再被收养、存活，无较早停学
theorem studentBand (age : Nat) :
    ((age<18 ∨ age<22) ∧ ¬age<18) ↔ 18 ≤ age ∧ age ≤ 21 := by omega

--@ 22504 | 年额取至12美分倍数，距离恰六美分时上下两个候选同距 | 1945年底后生效，取整前以美分输入，不指定并列处理惯例
theorem roundTie (cents : Nat) :
    (cents-12*(cents/12) = 12*(cents/12+1)-cents) ↔ cents%12=6 := by omega

--@ 22504 | 已按12美分倍数确定年额后，书面申请一次结清的中档等价月额30至不足50美元 | §13(2)以正常年额判断，须首次到期日前提交规定表，不处理强制小额结清
theorem cashOutBand (monthly : Nat) :
    (36000 ≤ 12*monthly ∧ 12*monthly<60000) ↔ 3000 ≤ monthly ∧ monthly<5000 := by omega

--@ 22504 22660 | 死亡待遇在月末前生效，首月按比例期从生效次日算，与整月尚差生效日前及当日天数 | 只比较§13(1)(b)支付期日数，最后工资不晚于生效日，不判断实际日率
theorem partialMonth (day length : Nat) (h : 0 < day) (k : day ≤ length) :
    length-day < length ∧ (0 < length-day ↔ day < length) := by omega


--@ 22557 16799 | 两段合同之间及末段至入会各180日并非共同180日预算，总间隔可达360日 | 州雇员在职且已有十年可计服务、直接州合同且职位实质相似，非退款前旧段，无2006年前退休排除
theorem twoGaps (gapA gapB : Nat) (h : gapA ≤ 180) (k : gapB ≤ 180) :
    gapA+gapB ≤ 360 ∧ (gapA+gapB=360 ↔ gapA=180 ∧ gapB=180) := by omega

--@ 22557 16799 | 不能用拟购年资自举申请时的十年门槛，四年最高数也无法补到十年的情形为原有不足六年 | 整年、独立非重叠州合同，按申请前条件，未推定有权购买
theorem noBootstrap (years : Nat) :
    (¬∃ buy, buy ≤ 4 ∧ 10 ≤ years+buy) ↔ years < 6 := by
  constructor
  · intro h;have k : ¬10 ≤ years+4 := fun t => h ⟨4,by omega⟩;omega
  · rintro h ⟨_,_,_⟩;omega

--@ 22557 16799 | 相同9个月合同的两学年按十二月制合并只得一年半，不能按两整年计 | 全职非重叠、两段已合格，未超限，按月计
theorem academic (first next : Nat) (a : first=9) (b : next=9) :
    (first+next)/12=1 ∧ (first+next)%12=6 ∧ first+next < 2*12 := by omega

--@ 22557 16799 | 半时合同与全时合同在四年上限内的剩余可购全时月数取决于半时折算 | 半时长度偶数月，已核准且不并行，无其他扣减
theorem partTime (full half : Nat) (h : half%2=0) :
    full+half/2 ≤ 4*12 ↔ 2*full+half ≤ 96 := by omega

--@ 22557 16799 16805 | 接通知180日内订分期协议并不替代退休生效前付清，付款终日还受五年上限 | 2002年后，已依法签约，五周年实算日输入，不将五年化为固定天数
theorem finalInstallment (notice agreement last anniversary retired : Nat)
    (h : agreement ≤ notice+180) :
    (agreement ≤ notice+180 ∧ last ≤ anniversary ∧ last < retired) ↔
      last < min (anniversary+1) retired := by omega

--@ 22557 16799 16801 | 合同买回电子表格即使被接受也不重置通知后180日付款或签约时钟 | 仅电子文书获准，排除未获批准的其他证明问题
theorem buybackNotice (notice form paid : Nat) (h : notice ≤ form) :
    (paid ≤ form+180 ∧ notice+180 < paid) ↔
      0 < paid-(notice+180) ∧ paid-(notice+180) ≤ form-notice := by omega

--@ 22496 22663 16801 | 合格复职缴款的入职日按放弃待遇与复职较早者，若先放弃则单看复职日晚算整个间隔 | 仅§5或§10退休，已完成有效放弃并获准复职，电子表被接纳，不以部分放弃推定复职
theorem waiverEntry (waived resumed : Nat) :
    resumed - min waived resumed = resumed-waived := by omega

--@ 22496 | 全职复职已付清且扣款齐全，追加一月使未满五年退款分支转至计入服务分支仅在59个月时 | §105(b)(c)整月比较，普通扣款另已完成，满五年但未付清另有比例分支
theorem reinstated (months : Nat) (complete : Prop) (h : complete) :
    (months < 60 ∧ 60 ≤ months+1 ∧ complete) ↔ months=59 := by simp [h];omega

--@ 22497 | 仅在最后四或五年有年假折现时，2012年4月2日前后入会的末期排除测试不同 | 持续整年参与同类开放计划，2018年5月1日在职且此前已开始收款，支付未因退休通知，其他条件满足
theorem leavePay (span : Nat) :
    (¬ span ≤ 3 ∧ span ≤ 5) ↔ span=4 ∨ span=5 := by omega

--@ 22495 16806 | 超出§415上限的州雇员专款与受限实际给付之和还原未套该上限但已含工资上限的年额 | 符合生效日前在职等条件，§104(b)单独基金，基准外生，不再解除401(a)(17)
theorem excess (before415 actual supplement : Nat) (h : actual ≤ before415) :
    supplement=before415-actual ↔ actual+supplement=before415 := by omega

--@ 22495 16806 | 把工资上限一并解除会把两个基金对应的差额混在一起，超计额恰等工资限制带来的差 | 三档年额已核定且单调，仅比较§415基金计算，未推定两基金都可领
theorem twoFunds (gross wageLimited paid : Nat) (h : paid ≤ wageLimited) (k : wageLimited ≤ gross) :
    (gross-paid)-(wageLimited-paid)=gross-wageLimited := by omega

def hearingGate (cut age years : Nat) :=
  (cut ≤ age ∧ 15 ≤ years) ∨ (age < cut ∧ 20 ≤ years)
--@ 22508 22574 16796 | 非自愿退休听证按55或60岁分界的条件差异恰为55至59岁且15至19年 | 第一组按新旧具体文字分别测试，未裁断一般文字是否排除新成员，非认定强制退休条件成立
theorem hearingCohorts (age years : Nat) :
    (hearingGate 55 age years ∧ ¬hearingGate 60 age years) ↔
    55 ≤ age ∧ age ≤ 59 ∧ 15 ≤ years ∧ years ≤ 19 := by unfold hearingGate;omega

--@ 22508 16796 | 收件后15日内请求，听证最早请求后10日最晚30日，所有可安排日期为收件后10至45日 | 仅合格在职人员，收件当日可请求，无另行延期，按整日差
theorem involuntary (receipt day : Nat) :
    (∃ request, receipt ≤ request ∧ request ≤ receipt+15 ∧ request+10 ≤ day ∧ day ≤ request+30) ↔
    receipt+10 ≤ day ∧ day ≤ receipt+45 := by
  constructor
  · rintro ⟨_,_,_,_,_⟩;omega
  · intro _;exact ⟨min (receipt+15) (day-10),by omega⟩

--@ 22508 22507 16796 | 听证在开庭当日结束且三段期限取满时发决定副本最迟收件后60日 | §16(1)直接及§15(2)仅在适用相同程序时，未将开庭期限冒充结案期限
theorem certificate (receipt request heard sent : Nat)
    (a : request ≤ receipt+15) (b : heard ≤ request+30) (c : sent ≤ heard+15) :
    sent ≤ receipt+60 ∧ (sent=receipt+60 → heard=receipt+45 ∧ request=receipt+15) := by omega

--@ 22507 16800 | 已领取加未来六个月预计额恰等累计扣款不触发严格超过的预扣审查条件 | 固定月给付，指控未决，排除因罪名丧失余额返还等其他事由，仅启动审查裁量
theorem temporary (paid monthly deductions : Nat) (h : paid ≤ deductions) :
    deductions < paid+6*monthly ↔ (deductions-paid)/6 < monthly := by omega

--@ 22507 16800 | 全部返还只消除§15(3)的返还障碍，不消除独立的职务犯罪年金禁领 | 同时符合(3)与(4)罪种，定罪含判决及量刑，限年金而非扣款返还
theorem restitution (convicted restored officeCrime : Prop) (h : restored) :
    ((¬convicted ∨ restored) ∧ ¬(convicted ∧ officeCrime)) ↔ ¬convicted ∨ ¬officeCrime := by grind

--@ 22510 22509 | 未交材料经第二次通知停职后达到最高年龄，退休与领取分开，代行权不能替代实际补件 | 假定已依法停职且尚未到最高龄时通知送达，非第31章程序，仅看补件日
theorem delayedAllowance (suspended maximum filed day : Nat) (h : suspended ≤ maximum) :
    (suspended ≤ day ∧ maximum ≤ day ∧ day < filed) ↔ maximum ≤ day ∧ day < filed := by omega

def rehireCap (months current base : Nat) :=
  if months < 12 then current else max current base + 15000
--@ 22674 | 退休满十二个月时收入上界的提升不总是15000，原计薪高于现薪时还加差额 | 普通公共返聘，不含特别教师等例外，按周年月序，比较静态界限，不跨年分摊
theorem anniversary (current base : Nat) :
    rehireCap 12 current base-rehireCap 11 current base=15000+(base-current) := by
  simp [rehireCap];omega

--@ 22674 | 两份公共返聘各自不超过1200小时仍会超过合计，第二份剩余额精确为1200减第一份 | 同一日历年，§91(b)含符合的顾问或独立承包人，另核收入
theorem hours (a b : Nat) (h : a ≤ 1200) :
    a+b ≤ 1200 ↔ b ≤ 1200-a := by omega

--@ 22674 | 退休首年超出薪酬界限应退的是超额收入，退后保留额等于剩余工资空间 | 养老金不超过现职薪酬，首12个月，普通返聘，工时另满足
theorem earningsRefund (p wage salary : Nat) (h : p ≤ salary) :
    wage-(p+wage-salary)=min wage (salary-p) := by omega

--@ 22674 22675 | 同一薪级基准且唯一收入为公共返聘时，满一年后通过§91但仍越过伤残§91A的差额带 | §91现薪与假设在职工资相等，年金基薪可能更高，工时满足，未核其他扣减
theorem disabilityGap (now base pension pay : Nat) :
    (pension+pay ≤ rehireCap 12 now base ∧ now+15000 < pension+pay) ↔
    now+15000 < pension+pay ∧ pension+pay ≤ base+15000 := by simp [rehireCap];omega

--@ 22675 22676 | 伤残收入申报豁免即使前十年零收入并签具承诺，退休恰二十年仍不进裁量范围 | 退休时长按整月，排除隐匿及未申报，年度工资匹配不替代申报
theorem reporting (months : Nat) (affidavit : Prop) (h : affidavit) :
    (20*12 < months ∧ affidavit) ↔ 241 ≤ months := by simp [h];omega

--@ 22675 22676 22677 | 工资交叉核查触发通知不等于犯罪记录比对也出现行动理由，均不能代替减发前程序 | §6或7退休者，年度两项分别输入，限书面通知和听取机会门槛
theorem matching (wages criminal notice hearing : Prop) :
    ((wages ∨ criminal) ∧ ¬(notice ∧ hearing)) ↔
      (wages ∨ criminal) ∧ (¬notice ∨ ¬hearing) := by grind


--@ 22492 22493 | §101标准遗孀补助与两个补充档是替代额，将两补充档累加高估9000美元 | 系统已有效选择12000档，未计§102(e)生活费用补贴，本人服务所得不作为失格条件
theorem widow (own : Nat) :
    own+9000+12000-(own+12000)=9000 ∧ own+12000=own+2*6000 := by omega

--@ 22493 22504 | 州系统普通生活调整只对最高13000美元基数计增，超过部分保留，非整份年金封顶 | 已立法指定3%举例，整美元基数转美分，无专购及(e)特别补贴，未取月额舍入
theorem stateIncrease (annual : Nat) (h : annual ≥ 13000) :
    100*annual+3*min annual 13000 = 103*13000+100*(annual-13000) := by omega

--@ 22493 22494 22528 | 地方12000基数以1000整数倍提高后与州13000基数相等当且仅当增一档 | §22F计划、§103(j)表决均合法，普通州调整，比较上限不推断实际采用
theorem baseStep (steps : Nat) :
    12000+1000*steps=13000 ↔ steps=1 := by omega

--@ 22494 22528 | 县或区域调高生活调整上限的会议须提前至少60日通知，分次通知由最晚者制约 | 两名成员的通知覆盖，其余演示和审批要求另满足
theorem council (first second meeting : Nat) :
    (first+60 ≤ meeting ∧ second+60 ≤ meeting) ↔ max first second+60 ≤ meeting := by omega

--@ 22528 | 修订计划首年支出增长恰8%尚不足以请求放宽通常4%摊销增长线 | 非州或教师系统，增长率用不同分母，未获放宽，最终须不晚于2040年6月30日
theorem funding (old nextPay oldAmort nextAmort : Nat)
    (h : 100*nextPay=108*old) (k : 104*oldAmort<100*nextAmort) :
    old ≤ nextPay ∧ ¬(108*old<100*nextPay ∨ 100*nextAmort ≤ 104*oldAmort) := by omega

--@ 22528 | 总拨款不降低不保证摊销分量增长合规，可由其他分量下降抵消 | 例以正额百份为基，摊销增长5%，没有8%以上的首年总增幅
theorem flatFunding (unit : Nat) (h : unit > 0) :
    100*unit+10*unit = 105*unit+5*unit ∧ 104*(100*unit)<100*(105*unit) := by omega

--@ 22664 22667 22668 | 同为25年且其他条件满足，半薪允许整美元额严格超过地方15000上限须可比年薪至少30002 | 地方分别已接受相应路径，§90D另需接受§90C，不合并，比较可允许的最大值
theorem halfSalary (salary : Nat) :
    (∃ award, 15000 < award ∧ 2*award ≤ salary) ↔ 30002 ≤ salary := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro _; exact ⟨15001,by omega⟩

--@ 22662 22666 22664 | 1992年7月前特定州警正常退休调增20年线与地方普通25年线差在20到24年 | 不同主体对照，州警因公伤害另走§90A，不能移植年资门槛
theorem policeBand (years : Nat) :
    (20 ≤ years ∧ ¬25 ≤ years) ↔ 20 ≤ years ∧ years ≤ 24 := by omega

--@ 22665 22668 | 州与已表决地方路径同为25年且15000上限，旧额达到该值则严格调高无可行值 | 忽略§102(e)补充，仅比较增额空间，地方裁量不推定提高
theorem increaseRoom (current : Nat) :
    (∃ amount, current < amount ∧ amount ≤ 15000) ↔ current < 15000 := by
  constructor
  · rintro ⟨_,_,_⟩;omega
  · intro _;exact ⟨15000,by omega⟩

--@ 22662 22664 22667 22668 | 同样投票人数过半仍可能达不到三分之二阈值，九名全投时差集只有五票 | 只比人数，区分市议会与退休委员会，另需市长或立法批准
theorem voteBand (yes : Nat) :
    (9 < 2*yes ∧ ¬2*9 ≤ 3*yes) ↔ yes=5 := by omega

--@ 22669 22667 22664 22662 | 职类已废止时三条前置接受任一即可，§90D以§90C为前提故可化为两个独立入口 | 地方同级比较调整，另有裁量，无其他独立依据
theorem abolished (a c d : Prop) (h : d → c) :
    (a ∨ c ∨ d) ↔ a ∨ c := by grind

--@ 22673 22494 | 同属接受后触发的地方条款，通过投票但尚未备案时不能仅凭投票确定两者生效 | 继续任职超70岁年度体检费用与地方生活调整，分别已通过表决，各自证书及收件机关独立
theorem certificates (costDate colaDate today : Nat) :
    (costDate ≤ today ∧ ¬colaDate ≤ today) ↔ costDate ≤ today ∧ today<colaDate := by omega



--@ 22491 16797 | 同一输入若把两金额理解为外部版本选择则可分别满足，差异恰为200000 | 固定两份文字，版本开关仅为审校工具，非允许个案任选待遇，拨款资格独立
theorem versioned (statute : Bool) :
    ∃ cash, (if statute then chapterAward cash else regulationAward cash) ∧
      cash-100000 = (if statute then 200000 else 0) := by
  cases statute
  · exact ⟨100000,by simp [regulationAward]⟩
  · exact ⟨300000,by simp [chapterAward]⟩

--@ 22674 22675 | 仅有公共返聘时首12个月通过普通收入限制却超过伤残收入线不可能，加入其他劳动收入后仍可超线 | 假设现职与在职工资相同，正额养老金，工资和年金之和恰到现薪，收入同期
theorem privateWages (pay pension salary other : Nat) (h : pay+pension=salary) :
    pay+pension ≤ salary+15000 ∧
      (salary+15000 < pay+pension+other ↔ 15000 < other) := by omega

--@ 22674 | 工时与收入是两道独立上限，满足首年收入条件不排除超一小时 | 工时1201且总报酬正数，无豁免，收入上限等于退休职位现薪
theorem hoursWitness (salary pension : Nat) (h : pension < salary) :
    ∃ wage hours, wage > 0 ∧ pension+wage ≤ salary ∧ hours>1200 := by
  exact ⟨salary-pension,1201,by omega⟩




end MA.Pension47
#print axioms MA.Pension47.awardMismatch
#print axioms MA.Pension47.spousePackage
#print axioms MA.Pension47.parentPriority
#print axioms MA.Pension47.dependentProof
#print axioms MA.Pension47.completion
#print axioms MA.Pension47.partialOnly
#print axioms MA.Pension47.noPresumption
#print axioms MA.Pension47.discovery
#print axioms MA.Pension47.bases
#print axioms MA.Pension47.election
#print axioms MA.Pension47.offset
#print axioms MA.Pension47.excessInterim
#print axioms MA.Pension47.splitChildren
#print axioms MA.Pension47.cappedIncrease
#print axioms MA.Pension47.nonMember
#print axioms MA.Pension47.studentBand
#print axioms MA.Pension47.roundTie
#print axioms MA.Pension47.cashOutBand
#print axioms MA.Pension47.partialMonth
#print axioms MA.Pension47.twoGaps
#print axioms MA.Pension47.noBootstrap
#print axioms MA.Pension47.academic
#print axioms MA.Pension47.partTime
#print axioms MA.Pension47.finalInstallment
#print axioms MA.Pension47.buybackNotice
#print axioms MA.Pension47.waiverEntry
#print axioms MA.Pension47.reinstated
#print axioms MA.Pension47.leavePay
#print axioms MA.Pension47.excess
#print axioms MA.Pension47.twoFunds
#print axioms MA.Pension47.hearingCohorts
#print axioms MA.Pension47.involuntary
#print axioms MA.Pension47.certificate
#print axioms MA.Pension47.temporary
#print axioms MA.Pension47.restitution
#print axioms MA.Pension47.delayedAllowance
#print axioms MA.Pension47.anniversary
#print axioms MA.Pension47.hours
#print axioms MA.Pension47.earningsRefund
#print axioms MA.Pension47.disabilityGap
#print axioms MA.Pension47.reporting
#print axioms MA.Pension47.matching
#print axioms MA.Pension47.widow
#print axioms MA.Pension47.stateIncrease
#print axioms MA.Pension47.baseStep
#print axioms MA.Pension47.council
#print axioms MA.Pension47.funding
#print axioms MA.Pension47.flatFunding
#print axioms MA.Pension47.halfSalary
#print axioms MA.Pension47.policeBand
#print axioms MA.Pension47.increaseRoom
#print axioms MA.Pension47.voteBand
#print axioms MA.Pension47.abolished
#print axioms MA.Pension47.certificates
#print axioms MA.Pension47.versioned
#print axioms MA.Pension47.privateWages
#print axioms MA.Pension47.hoursWitness
