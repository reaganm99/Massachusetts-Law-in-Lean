import Std
namespace MA.Labor54.Labor
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section29F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section106
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section107
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section108
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section109
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section110
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section111
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section112
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section113
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section114
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section115
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section116
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section118
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section11A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section120
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section122
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section123
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section124
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section125
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section127
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section129
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section129A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section129B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section129C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section129D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section130
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section131
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section132
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section133
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section134
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section135
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section136
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section137
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section138
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section139
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section141
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section141A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section142G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section144
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section145
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section146
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section146A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section147H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section173
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section175
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section176
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section177
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section189
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section18I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section192
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section194
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section195
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section196
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section197
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section198
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section199
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section19C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section200
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section201
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section202
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section203
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section20E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section22A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section23B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section27H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section29F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44D%203~4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44D1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44E%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter149/Section44M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter151A/Section14
-- https://www.mass.gov/regulations/454-CMR-2100-right-to-know-law-mgl-c111f
-- https://www.mass.gov/regulations/454-CMR-2300-occupational-lead-poisoning-registry
-- https://www.mass.gov/regulations/454-CMR-2600-apprentice-standards
-- https://www.mass.gov/regulations/454-CMR-3000-professional-employer-organization-regulations
-- https://www.mass.gov/regulations/810-CMR-1000-prequalification-of-subcontractors-to-bid-on-public-building-contracts-pursuant-to-mgl-c-149-ssss-44a-through-44j
-- https://www.mass.gov/regulations/810-CMR-900-prequalification-of-general-contractors-to-bid-on-public-building-contracts-pursuant-to-mgl-c-149-ssss-44a-through-44j

/-
Local implications in Massachusetts G.L. c.149 and 454 CMR.
For safety rules we test statutory text, conditional on jurisdiction and
absence of displacement. No implication that OSHA permits state enforcement.
A failed predicate excludes only this route. Days and weeks are elapsed.
-/

-- Humidifying water and drinking water are two separate uses.
abbrev drinkingDefect (pure access : Bool) := !pure || !access
abbrev humidOK (supply pure nonPotableSafe clean odor injurious : Bool) :=
  (supply || pure || nonPotableSafe) && clean && !odor && !injurious
abbrev afterDemand (requested defect : Bool) (fine : Nat) := requested ∧ defect ∧ 0 < fine ∧ fine ≤ 300
--@ 34996 34997 35002 35003 | 纺织厂获认定安全的非饮用水用于加湿且无异味或健康损害仍须清洁管道，不能替代员工饮水，管道违例受请求后罚款门槛约束 | §106 限营业工时无其他新鲜纯净饮水；§111 非饮用按总检察长意见，仅测试管道已被监察员要求改正而未改的 §112 路径
theorem separateWater :
    drinkingDefect false true ∧ humidOK false false true true false false ∧
    ¬humidOK false false true false false false ∧
    ¬humidOK true false false true true false ∧ ¬humidOK true false false true false true ∧
    ¬afterDemand false true 100 ∧ afterDemand true true 300 ∧ ¬afterDemand true true 301 := by decide

abbrev alternative (approvedSystem frequentSling useApproved preserved : Bool) :=
  (approvedSystem || frequentSling) && useApproved && preserved
abbrev instrumentsDue (alt double : Bool) (sets : Nat) :=
  ¬alt ∧ sets < (if double then 2 else 1)
--@ 34998 34999 | 使用吊带湿度计时，如已频繁测量并获使用方式批准，缺少按要求留存记录仍会使一组温度计不足 | 已有一组标准仪器且监察员要求两组，织纺车间以水加湿；§109 留存含获区卫生监察员知情同意后销毁，仅替代 §108
theorem chartException (records : Bool) :
    (instrumentsDue (alternative false true true records) true 1 ↔ ¬records) ∧
    ¬instrumentsDue false false 1 ∧ instrumentsDue (alternative true false false true) true 1 := by
  cases records <;> decide

abbrev afternoon (gas : Bool) (minute : Nat) :=
  let start := if gas then 960 else 900
  start < minute ∧ minute < start + 60
--@ 34998 | 燃气照明将下午读数窗口整体后移一小时，相同读数时点不能兼过两种窗口 | §108(b) 有人工作的当天，不适用 §109。以午夜后分钟计，between 保守取开区间；上午两次和记录另核
theorem gasHour (n : Nat) :
    (afternoon false n ↔ afternoon true (n+60)) ∧ ¬(afternoon true n ∧ afternoon false n) := by
  simp [afternoon]
  omega

abbrev heated (building inUse dph food : Bool) (md : Nat) :=
  building ∧ inUse ∧ ¬(dph ∧ food) ∧ (1015 ≤ md ∨ md ≤ 515)
--@ 35004 | 即便卫生部门监管，食品法规条件缺失时仍不能排除供暖；跨年区间在五月十六日和十月十四日均不触发 | 已就业的非在建楼房，实际使用，日期为合法月日码，暂按两端含当日；food 指同时受 c.94 §73A 约束，不判断室温
theorem winterRoom :
    heated true true true false 1015 ∧ heated true true false true 515 ∧
    ¬heated true true true true 115 ∧ ¬heated true false false false 115 ∧
    ¬heated true true false false 516 ∧ ¬heated true true false false 1014 := by decide

abbrev lighting (officer : Bool) (workers : Nat) := officer ∨ 5 ≤ workers
abbrev visionStudy (collecting practicable : Bool) := collecting && practicable
abbrev requireGuard (risk feasible directive : Bool) := risk && feasible && directive
abbrev neglect (received : Bool) (weeks : Nat) := received ∧ 4 ≤ weeks
--@ 35005 35006 35007 | 五名员工请求足以启动照明调查，采集照明信息伴随可行的眼疾调查，仍不自动产生书面眼部防护命令及其刑事起诉条件 | 工厂同时为工业场所，§114 可行性由总检察长评估，§115 风险和减害为监察员判断，需总检察长指令及收书面命令后四周持续不履行
theorem lightingStudy :
    ¬lighting false 4 ∧ lighting false 5 ∧ lighting true 0 ∧
    visionStudy true true ∧ ¬visionStudy true false ∧
    ¬requireGuard true true false ∧ requireGuard true true true ∧
    ¬neglect false 10 ∧ ¬neglect true 3 ∧ neglect true 4 := by decide

abbrev changePenalty (ordered failed externalCause : Bool) (amount : Nat) :=
  ordered ∧ failed ∧ ¬externalCause ∧ 0 < amount ∧ amount ≤ 500
--@ 35007 | 对已命令且未改的照明，若罚款在明文正额范围内，免责差异恰为非本人可控制的原因 | 已合理勤勉期限届满，已通知并指定改造内容，只限所有权人或承租人，非免除调查
theorem lightingControl (outside : Bool) (fine : Nat) (lo : 0 < fine) (hi : fine ≤ 500) :
    ¬changePenalty true true outside fine ↔ outside := by simp [changePenalty,lo,hi]

abbrev vent (employees : Nat) (injurious practicable : Bool) := 1 ≤ employees ∧ injurious ∧ practicable
abbrev demandFan (process substantial reasonable directed : Bool) :=
  process && substantial && reasonable && directed
--@ 35008 35009 35015 | 有害外来粉尘也须尽可行通风，专项风机义务还需工艺引发、经济合理的实质减害和指示，前两条起诉共用书面命令后四周条件 | 工艺粉尘可吸入至有害程度为 process，投入及减害由监察员评估；只测对 §§117–118 违反而持续不遵命的刑事程序必要条件
theorem externalDust :
    vent 1 true true ∧ ¬demandFan false true true true ∧
    ¬demandFan true true false true ∧ ¬demandFan true true true false ∧
    demandFan true true true true ∧ ¬neglect true 3 ∧ neglect true 4 := by decide

abbrev dryWheel (inches : Nat) (wet solidWood primary : Bool) :=
  ¬wet ∧ ¬solidWood ∧ ¬(inches ≤ 6 ∧ ¬primary)
abbrev apparatus (protect caught effective approved outside bin : Bool) :=
  protect && caught && effective && approved && (outside || bin)
--@ 35010 35013 35014 | 有害砂轮的六英寸排除仅及非主营磨削场所；排至合适容器可替代排至室外，但不能替代有效抽送与批准 | 仅有害砂轮。wet 指磨削接触点用水，solidWood 指木工场所实心砂轮；已装罩或斗、抽吸管和风机，另查离心收集及总检察长批准
theorem wheelScope :
    ¬dryWheel 6 false false false ∧ dryWheel 6 false false true ∧
    dryWheel 7 false false false ∧ ¬dryWheel 7 true false true ∧ ¬dryWheel 7 false true true ∧
    apparatus true true true true false true ∧ ¬apparatus true true false true true false ∧
    ¬apparatus true true true false false true := by decide

abbrev triggeredVisit (scope signedInformed : Prop) := scope ∧ signedInformed
abbrev waitCondition (number : Nat) (received : Bool) (weeks : Nat) :=
  number ∈ [117,118] → neglect received weeks
--@ 35014 35015 35016 | 非主营磨削场所干式非木工砂轮，知情人签报缺件触发检查恰在直径超过六英寸；§122 的四周等待未列 §119 或 §120 | 假定砂轮有害且厂房无其他触发设备，§123 入内在工时内，确认后另须向有权法院或法官控告，不推出立即起诉合法
theorem wheelComplaint (size : Nat) :
    (triggeredVisit (dryWheel size false false false) True ↔ 6 < size) ∧
    waitCondition 119 false 0 ∧ waitCondition 120 false 0 ∧ ¬waitCondition 117 false 0 := by
  constructor
  · simp [triggeredVisit,dryWheel]
  · decide

abbrev dustSentence (later : Bool) (fine months : Nat) :=
  ((25 ≤ fine ∧ fine ≤ 100) ∧ (months = 0 ∨ (later ∧ months ≤ 2))) ∨
  (later ∧ fine = 0 ∧ 0 < months ∧ months ≤ 2)
--@ 35015 | 初犯与再犯可行处罚的差异恰为一至二月监禁，罚款为零或原有区间 | §§117–121 确有构成违法的行为，罚款按整美元，监禁按整月取样，零为未科处，未定义前科
theorem laterPenalty (f m : Nat) :
    (dustSentence true f m ∧ ¬dustSentence false f m) ↔
      0 < m ∧ m ≤ 2 ∧ (f = 0 ∨ (25 ≤ f ∧ f ≤ 100)) := by
  simp [dustSentence]
  omega


abbrev roomGap (steam necessary tube bell control approved : Bool) :=
  steam && necessary && !(tube || bell || control || approved)
abbrev machineryForfeit (received : Bool) (weeks fine : Nat) :=
  neglect received weeks ∧ 100 ≤ fine ∧ fine ≤ 500
--@ 35017 35018 | 蒸汽机械房缺联络设施在有必要性认定时才触发所测缺陷，其他满意方式也可满足；四周届满后拟处罚额仍有上下限 | 假设监察员的必要性意见及替代方式认可均已确定，§125 测制造场所占用人或经理收到书面命令后持续不改路径
theorem steamSignals :
    roomGap true true false false false false ∧ ¬roomGap true false false false false false ∧
    ¬roomGap true true false false false true ∧ ¬machineryForfeit true 3 100 ∧
    machineryForfeit true 4 500 ∧ ¬machineryForfeit true 5 99 := by decide

abbrev doorClass (supervised code industrial marked : Bool) (count : Nat) :=
  (supervised ∧ code) ∨ (industrial ∧ marked ∧ 10 ≤ count)
abbrev fireRisk (explosive flammable blocked danger : Bool) :=
  (explosive || flammable) && (blocked || danger)
--@ 35019 35028 | 受监管且建筑规范指定的门无需十人门槛；九人未指定的工业门即使不落前两类，易燃物使火灾疏散危险仍独立命中 | 营业时间门由内无法按列明方式开启，§126 仅首句，不涉及消防部门另认定的其他建筑，§130 在工作场所
theorem fireExits :
    doorClass true true false false 1 ∧ ¬doorClass false false true true 9 ∧
    doorClass false false true true 10 ∧ ¬doorClass false false true false 12 ∧
    fireRisk false true false true ∧ ¬fireRisk true false false false := by decide

abbrev removed (shutdown forRepair : Bool) := !(shutdown && forRepair)
abbrev runningClean (running steamEngine : Bool) := running && !steamEngine
abbrev repairSafe (stopped lockable locked sign : Bool) :=
  stopped && (!lockable || locked) && sign
--@ 35020 35129 | 停机检修可退出拆护罩禁令，但有可锁控制器时仅张贴告示仍不足；运行清洗的蒸汽机例外只按 §127 测 | 制造工厂，能够停机，§18C 单测已停机检修，锁在关闭位置。未把无法停机长柄工具条款当作运行清洗的一般许可
theorem guardsOff :
    ¬removed true true ∧ removed true false ∧ removed false true ∧
    ¬repairSafe true true false true ∧ ¬repairSafe true true true false ∧
    repairSafe true false false true ∧ runningClean true false ∧ ¬runningClean true true := by decide

abbrev muleScope (built installed : Nat) :=
  18960528 < built ∨ (built < 18960528 ∧ 18960528 < installed)
--@ 35021 | 若跑车安装日不早于建厂日，法定两类时间要件等价于安装日晚于基准日且工厂非当日建成 | 棉纺厂自动走锭机，日期为合法年月日码，严格区分 after 与 previously，假设允许靠近固定物至十一英寸，不确定基准日漏洞的裁判
theorem dateSeam (built installed : Nat) (order : built ≤ installed) :
    muleScope built installed ↔ 18960528 < installed ∧ built ≠ 18960528 := by
  unfold muleScope
  omega

abbrev hoistOpening (inUse trap auto directed : Bool) :=
  !inUse && !(trap || auto || directed)
abbrev railing (height width : Nat) (loading pallets : Bool) :=
  48 ≤ height ∧ ¬loading ∧ ¬(width < 48 ∧ pallets)
--@ 35022 35127 | 正在使用的提升口可退出持续防护条件，邻接四英尺高、恰四英尺宽的货台临空边仍未达窄台排除 | 仅储物台，无主要装卸铁路车或货车用途，pallets 指仅规定设备装卸托盘，均以英寸计，不推定实际使用解除安装义务
theorem twoOpenings :
    ¬hoistOpening true false false false ∧ hoistOpening false false false false ∧
    ¬hoistOpening false false true false ∧ railing 48 48 false true ∧
    ¬railing 48 47 false true ∧ railing 48 47 false false ∧ ¬railing 47 48 false false := by decide

abbrev shoring (water grave : Bool) (inches hours : Nat) :=
  ¬grave ∧ 60 ≤ inches ∧ ¬(water ∧ inches = 78 ∧ hours < 48)
abbrev capReading (water grave : Bool) (inches hours : Nat) :=
  ¬grave ∧ 60 ≤ inches ∧ ¬(water ∧ inches ≤ 78 ∧ hours < 48)
--@ 35023 | 供水管沟槽例外取恰六英尺半与至多六英尺半两个读法时，差异严格落在五英尺至不足六英尺半且开放不足四十八小时 | 地方政府自营非墓穴，深度整英寸、工期整小时。排除范围是解释变量，未认定其他防护或联邦标准无效
theorem trenchAmbiguity (d h : Nat) :
    (shoring true false d h ∧ ¬capReading true false d h ↔ 60 ≤ d ∧ d < 78 ∧ h < 48) ∧
    (capReading true false d h → shoring true false d h) := by
  simp [shoring,capReading]
  omega

--@ 35023 | 七十八英寸水管沟在四十七与四十八小时之间跨越两读法共同的时间边界，墓穴不在本条 | 只测城镇等主体项目；一般沟槽不享水管例外
theorem trenchAtFortyEight :
    ¬shoring true false 78 47 ∧ shoring true false 78 48 ∧ capReading true false 78 48 ∧
    shoring false false 78 47 ∧ ¬shoring false true 78 48 := by decide

abbrev stiltCap (required knows : Bool) (prior : Nat) :=
  if required || knows then (if prior = 0 then 500 else if prior = 1 then 3000 else 5000) else 0
abbrev basket (certified bungee otherApproved : Bool) := certified && (bungee || otherApproved)
--@ 35024 35026 | 建筑工人使用缚腿高跷，要求或明知而允许均进入分档；吊篮有认证还要审用途，不能凭认证放行任意高处作业 | 前科按既有次数，金额为该次罚款上限；吊篮由起重机械承载，仅测 §129D 禁止阻止乘坐的前提，设备互异
theorem elevationDevices :
    stiltCap true false 0 = 500 ∧ stiltCap false true 1 = 3000 ∧
    stiltCap true true 2 = 5000 ∧ stiltCap false false 3 = 0 ∧
    basket true true false ∧ ¬basket true false false ∧ ¬basket false false true := by decide

abbrev partner (troubleCall atStructure assisted : Bool) (ground : Nat) :=
  ¬troubleCall ∧ atStructure ∧ 750 < ground ∧ ¬assisted
abbrev hotTool (troubleCall tools clearance : Bool) (phase ground : Nat) :=
  ¬troubleCall ∧ (15000 < phase ∨ 8500 < ground) ∧ ¬(tools ∧ clearance)
--@ 35025 | 升降斗在结构内，助手在场不替代高压工具及净距条件；两个高压阈值均为严格大于且任一足够 | 明知允许合资格线路工带电作业，助手含合格学徒且位置正确；troubleCall 限 troubleman 正执行所列事项，未判多罪是否并罚
theorem twoVoltages :
    ¬partner false true false 750 ∧ partner false true false 751 ∧
    ¬partner false true true 8501 ∧ ¬hotTool false false false 15000 8500 ∧
    hotTool false false true 15001 8500 ∧ hotTool false true false 15000 8501 ∧
    ¬hotTool true false false 17000 9200 ∧ ¬partner true true false 9200 := by decide

abbrev loomSafe (prevents approved : Bool) := prevents && approved
abbrev shuttleForbidden (suction mouth lips : Bool) := suction || mouth || lips
--@ 35029 35030 | 已有获批有效梭护具，普通梭若用唇接触线仍不能使用；吸梭本身另列 | 织机工厂已允许使用，mouth 和 lips 均含梭的任何部分或线，部门批准材料与位置，未合并两个处罚
theorem shuttleChoice :
    loomSafe true true ∧ ¬loomSafe true false ∧
    shuttleForbidden false false true ∧ shuttleForbidden true false false ∧
    ¬shuttleForbidden false false false := by decide

abbrev railSanitation (n : Nat) (publicUse : Bool) := 3 ≤ n ∧ ¬publicUse
abbrev contribution (tenant inspector otherInterest : Bool) (elapsed : Nat) :=
  tenant ∧ inspector ∧ otherInterest ∧ elapsed ≤ 30
abbrev prosecuteChanges (agNotice neglected : Bool) := agNotice && neglected
--@ 35031 35032 35033 | 铁路分支恰三人且无公众设施可入范围，承租人按检查令改造后第三十日可诉分担，检查令不自动满足刑诉通知 | 假设不另属工业机构，tenant 含占用人。计自完工而非收令，费用由法院衡平分配；刑诉另查总检察长通知后怠于改正
theorem railSanitationPaths :
    railSanitation 3 false ∧ ¬railSanitation 2 false ∧ ¬railSanitation 3 true ∧
    contribution true true true 30 ∧ ¬contribution true true true 31 ∧
    ¬contribution true false true 2 ∧ ¬prosecuteChanges false true ∧ prosecuteChanges true true := by decide

abbrev referHealth (elsewhere chapter : Bool) := elsewhere && !chapter
abbrev foundry (workers : Nat) (unworkable : Bool) := 10 ≤ workers ∧ ¬unworkable
abbrev vandal (willful damages : Bool) := willful && damages
--@ 35034 35035 35036 | 铸造厂供水排污缺失造成不可行时特殊配置可退出，不能据此免除故意污损现有器具；转报卫生委员会须本章无救济 | 仅铸造金属。转报按监察员意见、其他公共卫生法可处罚或补救；故意污损涉及已有职场器具，不把厂方设施义务混同个人行为
theorem sanitaryFallback :
    foundry 10 false ∧ ¬foundry 9 false ∧ ¬foundry 10 true ∧
    vandal true true ∧ ¬vandal false true ∧ referHealth true false ∧
    ¬referHealth true true ∧ ¬referHealth false false := by decide

abbrev locker (change individual lock key : Bool) := change && !(individual && lock && key)
abbrev treatment (machine requested : Bool) (n : Nat) := machine ∧ 100 ≤ n ∧ requested
abbrev storeChest (n : Nat) := 20 ≤ n
--@ 35037 35040 | 商业场所须更换几乎全部外衣时锁具缺钥匙不因人数少而免责，医药箱二十人和机械工厂医疗设施百人另查 | 上工前因工作性质必需，排除内衣；箱依部门标准，机械限非电梯、非供暖起吊设备，医疗空间需部门要求
theorem shopThresholds :
    locker true true true false ∧ ¬locker false true true false ∧
    ¬storeChest 19 ∧ storeChest 20 ∧ ¬treatment true true 99 ∧
    treatment true true 100 ∧ ¬treatment true false 100 := by decide

abbrev liftBan (regular hand : Bool) (one two : Nat) := regular ∧ hand ∧ 325 < one + two
--@ 35041 | 雇主要求同次徒手搬两件时，逐件核三百二十五磅会漏掉的恰是每件未超而第二件超过余额 | 纺织厂以照管或修理机械为主业者，固定常规职责，整磅，不将分次举起相加
theorem combinedLoad (a b : Nat) :
    (liftBan true true a b ∧ ¬liftBan true true a 0 ∧ ¬liftBan true true 0 b) ↔
      a ≤ 325 ∧ b ≤ 325 ∧ 325-a < b := by
  simp [liftBan]
  omega

abbrev press (cloth alternateMaterial : Bool) := cloth || alternateMaterial
--@ 35042 35020 | 使用卫生替代材料符合印刷机清洁材料条款，不能解除运行中清洗非蒸汽机的禁令 | 同时为工厂的印刷商，两个变量均指卫生材料，机器已确认非蒸汽机
theorem pressInMotion (moving : Bool) :
    (press false true ∧ runningClean moving false) ↔ moving := by cases moving <;> decide


-- Hazard labels. Select a single pure chemical or one mixture containing it.
abbrev exemptionClass (closed holder outside fuel low : Bool) :=
  (closed && holder && outside) || fuel || low
abbrev labelFault (vehicle exemption mixture name contains warning visible form : Bool) :=
  !vehicle && !exemption && !((if mixture then contains else name) && warning && visible && form)
--@ 35043 35044 35045 35046 | 纯苯标名不能替代混合物的含苯标识；密封且合格持有人仅为州外使用满足豁免类别，尚须实际联合规则并满足限制 | 仅苯和含苯两情形，纯物与混合物词组分别精确匹配，警示及字号位置按有效规则；vehicle 为专供户外运输的车辆组成部分
theorem mixtureLabel :
    ¬labelFault false false false true false true true true ∧
    labelFault false false true true false true true true ∧
    labelFault false false true false true true false true ∧
    ¬labelFault true false true false false false false false ∧
    exemptionClass true true true false false ∧
    ¬exemptionClass true true false false false ∧
    ¬labelFault false true true true false true true true := by decide

--@ 35046 35044 | 纯作车用燃料与低危百分比认定是密封州外用途之外的独立类别；误把可豁免自动当作已豁免仅在类别成立且未获有效豁免时漏报无标 | 厂内含苯材料容器，无车辆排除，低危按最后配制重量百分比和联合认定；grant 指确有适用且限制已满足的联合规则
theorem exemptionNotAutomatic (fuel low grant : Bool) :
    let candidate := exemptionClass false false false fuel low
    (labelFault false (candidate && grant) true false false true true true ∧
      ¬labelFault false candidate true false false true true true) ↔ ((fuel ∨ low) ∧ ¬grant) := by
  cases fuel <;> cases low <;> cases grant <;> decide

abbrev hazardReport (joint rule covered failure : Bool) := joint && rule && covered && failure
abbrev hazardPenalty (report damage willful : Bool) (fine : Nat) :=
  (report ∨ (damage ∧ willful)) ∧ 0 < fine ∧ fine ≤ 1000
abbrev agencyHealth (employment workerHealth : Bool) := employment && workerHealth
abbrev agencyStorage (mercantile publicSale : Bool) := mercantile && publicSale
--@ 35047 35048 35049 | 危害报告缺交与故意毁标可分别进入千元上限；商店存货同时影响职工健康且为公众销售时两机关可各有职责 | 联合认定与合法申报规则均具才测缺报；仅取两项违法路径，毁标针对合规标识，两机关仅在各自事项范围执法
theorem exposureAndSale :
    hazardPenalty (hazardReport true true true true) false false 1000 ∧
    ¬hazardPenalty (hazardReport true false true true) true false 1 ∧
    hazardPenalty false true true 500 ∧ ¬hazardPenalty true false false 1001 ∧
    agencyHealth true true ∧ agencyStorage true true ∧ ¬agencyStorage true false := by decide

-- Industrial homework, not ordinary remote office work.
abbrev homeWork (furnished returned personal dwelling domestic : Bool) :=
  furnished && returned && !personal && dwelling && !domestic
abbrev outsideHomeCode (massInc education charity blindSupervised : Bool) :=
  (massInc && (education || charity)) || blindSupervised
abbrev bannedWork (home excluded medical garment hosiery millinery : Bool) :=
  home && !excluded && (medical || (garment && !hosiery && !millinery))
--@ 35050 35052 35064 | 住所内缝制服装返交供料人时，袜类例外仅及服装，不放行绷带；本人家庭自用或盲人委员会监督的工作可退出所测禁令 | 州内非家政，供料人本人或家属自用排除；medical 仅绷带，millinery 仅女帽，其他禁品和行业命令另核。慈善教育组织另须本州设立
theorem domesticArticles :
    homeWork true true false true false ∧ ¬homeWork true true true true false ∧
    ¬homeWork true true false true true ∧ bannedWork true false false true false false ∧
    ¬bannedWork true false false true true false ∧ bannedWork true false true false false false ∧
    ¬bannedWork true (outsideHomeCode false false false true) true false false false ∧
    outsideHomeCode true false true false ∧ ¬outsideHomeCode false true true false := by decide

abbrev orderBasis (harm maintain enforce : Bool) := harm || maintain || enforce
abbrev orderDates (notice hearing promulgated effect : Nat) :=
  notice + 30 ≤ hearing ∧ hearing ≤ promulgated ∧ promulgated + 90 ≤ effect
--@ 35053 35054 | 即使只因执行劳动标准过难而下令且未另立调查，公告至生效至少一百二十日，取等须听证与公布同日且两个期限同时取最小值 | §145–146 总检察长已作实质认定，单场公开听证及参与机会、场地合格，先听后发可同日。不等同 §144 所列 commissioner 调查程序
theorem twoWaitingPeriods (n h p e : Nat) (ok : orderDates n h p e) :
    orderBasis false false true ∧ n+120 ≤ e ∧
      (e = n+120 ↔ h = n+30 ∧ p = h ∧ e = p+90) := by
  unfold orderDates at ok
  exact ⟨by decide, by omega, by omega⟩

abbrev plantRoute (plant nonhome direct : Bool) := (plant || nonhome) && direct
abbrev delivery (senderPermit recipientPermit certificate : Bool) :=
  senderPermit && (recipientPermit || certificate)
abbrev personalWork (certificate applicant ownHome : Bool) := certificate && applicant && ownHome
--@ 35055 35056 35057 | 受领人有雇主许可可过交付证件条件，不能替代个人在家工作的证明；州内非住宅营业地点亦不免直接分发 | 排除 §147H 和禁品，适格州内雇主及其工人，证件有效且在持有中。仅测交付及作业分别必要的条件，不认可转包或转借
theorem deliveryVsWork :
    delivery true true false ∧ ¬personalWork false true true ∧
    delivery true false true ∧ ¬personalWork true false true ∧ ¬personalWork true true false ∧
    ¬delivery false true true ∧ plantRoute false true true ∧
    ¬plantRoute true false false ∧ ¬plantRoute false false true := by decide

abbrev applicant (age : Nat) (infected sanitary : Bool) := 16 ≤ age ∧ ¬infected ∧ sanitary
abbrev strikeBar (strike agUnlawful : Bool) := strike && !agUnlawful
abbrev demandUnlawful (crime discrimination unfair : Bool) := crime || discrimination || unfair
--@ 35056 35057 35158 | §20C(e)(1) 所列要求雇主违法歧视为非法争议理由，但雇主许可与工人证明的罢工例外仍取决于总检察长认定；十六岁及卫生条件独立 | 仅原始发证且为罢工工厂工作，discrimination 指违反 c.151B，卫生含本人无传染病且家居清洁无疫；不判断续证或联邦先占
theorem originalCredentials :
    demandUnlawful false true false ∧ strikeBar true false ∧ ¬strikeBar true true ∧
    applicant 16 false true ∧ ¬applicant 15 false true ∧ ¬applicant 16 true true ∧
    ¬applicant 16 false false := by decide

abbrev markedHome (possible each package : Bool) := each || (!possible && package)
abbrev disposeHome (notice claimed : Bool) (days : Nat) := notice ∧ ¬claimed ∧ 30 < days
--@ 35058 35059 | 逐件标记确不可行时可改标包装；移走违法加工物后处置期限从挂号告知起算，非移走日 | 标记含显著易读英文姓名地址，已按标识向正确的人通知，按整日已过第三十日、从未认领，权限非自动销毁
theorem markedPackage :
    markedHome false false true ∧ ¬markedHome true false true ∧
    ¬disposeHome false false 40 ∧ ¬disposeHome true false 30 ∧
    disposeHome true false 31 ∧ ¬disposeHome true true 31 := by decide

abbrev ledger (workers places articles hours gross sent : Bool) :=
  workers && places && articles && hours && gross && sent
abbrev homeSanction (statutory rule refused : Bool) (fine months : Nat) :=
  (statutory ∨ rule ∨ refused) ∧ (fine = 0 ∨ (300 ≤ fine ∧ fine ≤ 3000)) ∧
  months ≤ 2 ∧ 0 < fine + months
--@ 35060 35061 35063 | 有许可且保留工时未记毛现金工资仍未满足收发货记录条件；违反执行规则可独立进入 §147G 罚则 | 雇主或代理人，送达含按规定期限表格转报，拒绝限法定检查。罚款整美元、监禁整月，零表示不处该项，只测此附加罚则
theorem grossWages :
    ¬ledger true true true true false true ∧ ¬ledger true true true true true false ∧
    homeSanction true false false 300 0 ∧ homeSanction false true false 0 2 ∧
    homeSanction false false true 3000 2 ∧ ¬homeSanction false true false 299 1 ∧
    ¬homeSanction false true false 0 0 := by decide

abbrev subpoenaEscalation (summoned paid refused application : Bool) :=
  summoned && paid && refused && application
--@ 35062 35063 | 已传唤的雇主拒交相关账簿且已有司法申请时，未支付证人费可阻断司法命令路径，但不当然排除另行拒查罚则 | 同时另有独立拒绝依法检查记录行为，§147F 仅法官可下令的条件，证人程序与拒查事实分开
theorem witnessFee (paid : Bool) :
    (homeSanction false false true 300 0 ∧ ¬subpoenaEscalation true paid true true) ↔
      ¬paid := by cases paid <;> decide


-- Occupational lead reporting. Compare triggers, not the entire reporting regime.
abbrev leadLab (mass onSite sent : Bool) := mass && (onSite || sent)
abbrev registry (lab available passed : Bool) (level : Nat) :=
  lab ∧ 0 < level ∧ (¬available ∨ passed)
abbrev resultsOnly (lab passed : Bool) := lab && passed
--@ 13804 13805 13806 35011 | 已知过十五岁生日且属州内报告实验室，逐字测全部检测结果与只报升高值的唯一差域为零；不能把升高门槛默默并入州法 | c.149 §11A 和 454 CMR 23.01–.03，按同一已过生日读法，定量检测值以固定精度整数计，不处理未检出与生日当日，比较文字触发集合非断言零值可不报
theorem leadZero (here onSite sent : Bool) (v : Nat) :
    let lab := leadLab here onSite sent
    (resultsOnly lab true ∧ ¬registry lab true true v) ↔
       here ∧ (onSite ∨ sent) ∧ v = 0 := by
  cases here <;> cases onSite <;> cases sent <;> simp [resultsOnly,leadLab,registry]

--@ 13804 13805 13806 | 未知年龄时正值仍须登记，已知未过门槛反而不同；州内委托州外实验室不免，单在州外检测并不当然落入 | 只测麻州临床实验室向登记簿报告而非医务人员，年龄无数据不推断实际年龄，周报时限和字段另计
theorem unavailableAge :
    registry (leadLab true false true) false false 1 ∧
    ¬registry (leadLab true false true) true false 1 ∧
    ¬registry (leadLab true true false) false false 0 ∧
    ¬registry (leadLab false true false) true true 2 := by decide

abbrev providerFault (ordered written called contact knownOccupation included : Bool) :=
  ordered && (written || called) && !(contact && (!knownOccupation || included))
abbrev researchAccess (publicHealth analysis : Bool) := publicHealth && analysis
--@ 13804 13807 13808 | 对已过十五岁的受检人，电话请求也触发医方告知，未知职业不阻却地址电话义务；公共卫生部门研究访问与公开分离 | 限开单医方，contact 指住址和电话均提供，其余已知项假设齐备。仅列 §23.05 研究分析访问，不推论其他授权均无效
theorem occupationField :
    providerFault true false true false false false ∧
    ¬providerFault true false true true false false ∧ providerFault true true false true true false ∧
    ¬providerFault false true true false false false ∧
    researchAccess true true ∧ ¬researchAccess false true ∧ ¬researchAccess true false := by decide

-- Work on docks and equipment, conditional on application of §§18A–I.
abbrev confined (free warned ventilated necessary gear : Bool) :=
  free && warned && ventilated && (!necessary || gear)
--@ 35128 | 受限空间判断中，防护装备按必要时提供，通风和警示各自不可由装备替代 | 存在所列物质的可能，进入许可前；条件尚含已清除危害，不视为完整准入
theorem beforeEntry (notice vent need : Bool) :
    (confined true notice vent need true ∧ ¬confined true notice vent need false) ↔
      notice ∧ vent ∧ need := by
  cases notice <;> cases vent <;> cases need <;> decide

abbrev crane (rated safe load : Nat) := load ≤ min rated safe
--@ 35130 | 吊机只按额定载荷核准时漏掉的区间为超过安全工作负荷且不高于额定值；两数顺序相反时没有漏项 | 同一计量单位及设备，载荷含所有计入项目，索具及信号等另审
theorem loadRange (rated safe load : Nat) :
    (load ≤ rated ∧ ¬crane rated safe load ↔ safe < load ∧ load ≤ rated) ∧
    ((∀ n, n ≤ rated → crane rated safe n) ↔ rated ≤ safe) := by
  unfold crane
  constructor
  · omega
  constructor
  · intro h
    have hr := h rated (Nat.le_refl rated)
    omega
  · intro h n hn
    omega

abbrev dockSafety (rings : Nat) (vests ladder : Bool) := (2 ≤ rings ∨ vests) ∧ ladder
--@ 35131 | 码头落水风险中，全员穿救生衣与两套有绳救生圈可替代，均不替代通至最低水位的梯子 | 无另行指定必须穿衣的紧迫风险，圈位置合规，便携梯另满足固定条件
theorem drowningOptions :
    dockSafety 2 false true ∧ dockSafety 0 true true ∧ ¬dockSafety 1 false true ∧
    ¬dockSafety 2 true false := by decide

abbrev explosiveDuties (coast blocked danger : Bool) :=
  coast ∧ ¬fireRisk true false blocked danger
--@ 35132 35028 | 码头储存爆炸物时，即使外部海岸警卫规则已符合，州文本还独立禁止造成火灾逃生危险或阻塞 | 两条适用性先给定，外规合规为外部输入，未证明联邦标准事实上容许任一危险
theorem dockEgress (blocked danger : Bool) :
    ¬explosiveDuties true blocked danger ↔ blocked ∨ danger := by
  cases blocked <;> cases danger <;> decide

abbrev backRest (high small unstable canopy : Bool) :=
  high && (small || unstable) && !canopy
abbrev hornDue (walkOperator : Bool) := !walkOperator
--@ 35133 | 高举叉车装小物或不稳载荷任一足够，合格顶棚可排除后挡板但不排除非步行操纵时警报器 | 均为工业车；只测相关部件，顶棚须满足前款。步行操纵仅影响首句
theorem canopyDifference :
    backRest true true false false ∧ backRest true false true false ∧
    ¬backRest true true true true ∧ hornDue false ∧ ¬hornDue true := by decide

abbrev signal (height distance letters width length : Nat) :=
  36 ≤ height ∧ height ≤ 60 ∧ 120 ≤ distance ∧ 4 ≤ letters ∧ 12 ≤ width ∧ 15 ≤ length
abbrev signalFine (bad : Prop) (fine : Nat) := bad ∧ fine = 1000
--@ 35134 35135 | 站车危险作业前蓝色停牌设在五英尺高度、距车十英尺可过尺寸条件，距离少一英寸即失败；罚款为千元定额 | 白字 STOP、可视位置、方向、日间及指定人员均合规，以英寸计，仅测试一项违例，未决联邦管辖
theorem railroadSign :
    signal 60 120 4 12 15 ∧ ¬signal 61 120 4 12 15 ∧
    signalFine (¬signal 36 119 4 12 15) 1000 ∧ ¬signalFine (¬signal 36 119 4 12 15) 999 := by decide


-- Professional employer organizations (PEOs). Keep program-specific roles separate.
abbrev majorityCovered (covered rest : Nat) :=
  0 < covered+rest ∧ (rest = 0 ∨ covered+rest < 2*covered)
abbrev validDelegation (written informed : Bool) := written && informed
abbrev jointlyControlled (count : Nat) (majority common : Bool) :=
  2 ≤ count ∧ (majority ∨ common)
--@ 35139 13892 | 非空单位中，全部或多数纳入恰为纳入人数多于余数；两个同控机构可构成集团仍不当然允许委托职责 | 先按 §192 确定同一客户或单一部门的实际覆盖人，排除法定例外，集团按同一控制人。委托须合同授权且告知职工
theorem peoMajority (covered rest : Nat) :
    (majorityCovered covered rest ↔ rest < covered) ∧
    jointlyControlled 2 false true ∧ ¬jointlyControlled 1 true true ∧
    ¬validDelegation true false ∧ validDelegation true true := by
  constructor
  · unfold majorityCovered
    omega
  · decide

abbrev privateShield (agreed writing : Bool) := !(agreed && writing)
abbrev transferDefect (cbaChanged rightsReduced : Bool) := cbaChanged || rightsReduced
--@ 35140 35139 | PEO 明确书面承接限制性约款责任可以退出该项免责，但不能据此修改集体协议或削减法定雇员权利 | 仅 §193(c)(ii) 特定约款；退出免责不等于承担全部责任。检测的是试图以 PEO 协议本身造成变动
theorem covenantCarveOut :
    privateShield true false ∧ ¬privateShield true true ∧
    transferDefect true false ∧ transferDefect false true := by decide

abbrev licensing (requires solelyClient clientDirect : Bool) :=
  !requires || (solelyClient && clientDirect)
abbrev shiftRegistration (priorWritten registered : Bool) := priorWritten && registered
--@ 35141 13898 | 职业资质视同客户单方雇用并由其控制持牌活动，与 PEO 自身注册转让须书面事前批准且不得移转给未注册者分开 | 限有执照要求的覆盖员工，transfer 同时移交经营权利，只列必要条件，不因委托专业雇主即免客户监管
theorem licensedControl :
    licensing true true true ∧ ¬licensing true false true ∧ ¬licensing true true false ∧
    ¬shiftRegistration true false ∧ ¬shiftRegistration false true ∧ shiftRegistration true true := by decide

abbrev benefitCount (own ordinary : Nat) := own + ordinary
abbrev incentiveCount (own _otherClients : Nat) := own
--@ 35142 35153 13897 13899 | 按公平就业保障计客户全员时剔除 PEO 覆盖者，会漏掉且仅漏掉未覆盖者单独不足而合计达到门槛的客户；就业税惠不并入其他客户人员 | k 为外给正整数，按 §201 无另定。税惠仅比较不同客户间的已覆盖员工，PEO 填 W-2 不改变客户归属，未断言其余员工待遇或具体税额
theorem headcountGap (own direct other k : Nat) :
    (k ≤ benefitCount own direct ∧ ¬k ≤ direct ↔ direct < k ∧ k ≤ own + direct) ∧
    incentiveCount own other = incentiveCount own 0 := by
  unfold benefitCount incentiveCount
  omega

abbrev splitViolation (knowing intentional split sole : Bool) :=
  knowing && intentional && split && sole
--@ 35154 35153 13897 | 客户四名普通加两名覆盖人员跨越假定六人阈值，不因此自动成立专为规避法律拆分人员的主观要件 | §202(a)(iii) 已建立关系，sole 指唯一规避目的。六仅为给定示例，不代表所有保护法均用该人数
theorem intentionalSplit :
    6 ≤ benefitCount 2 4 ∧ splitViolation true true true true ∧
    ¬splitViolation true true true false ∧ ¬splitViolation true false true true := by decide

abbrev perHead (clientCovered peoOwn : Nat) := (clientCovered,peoOwn)
abbrev payrollRelief (totalPayroll clientEligible : Bool) := totalPayroll && clientEligible
--@ 35145 | 按人头评估时，错误地将客户覆盖人员并入 PEO 自有人员，仅当覆盖人员为零时不会多计 | 只取该客户覆盖员工及 PEO 自有非覆盖员工，非应纳额。§198(a) 的已付福利抵扣另审
theorem twoAssessments (c p : Nat) :
    (perHead c p).2 = c+p ↔ c = 0 := by simp

--@ 35145 13899 | 两项税基不可替换，客户具资格仍不使按人头征收转成工资总额减免 | 仅 §198(b) 和 30.09(3) 指定减免，不表示无其他税收优惠
theorem reliefRoute (base : Bool) :
    (payrollRelief base true ∧ ¬payrollRelief base false) ↔ base := by cases base <;> decide

abbrev secured (deficit value : Nat) := deficit + 250000 ≤ value
abbrev retainBond (active liabilities : Bool) := active || liabilities
--@ 35143 13894 | 非正营运资本替代担保路径只查二十五万元会误收的精确差额区间是基额已达但不足基额加缺口；期满仍负债不能停保 | §196(l)–(m) 与 30.04(3) 整美元。可接受的债券、不可撤销信用证或证券，只测最低市值；停保命题单指(l)的保证债券。排除集团、替代认证
theorem bondShortfall (deficit value : Nat) :
    ((250000 ≤ value ∧ ¬secured deficit value) ↔
      250000 ≤ value ∧ value - 250000 < deficit) ∧
    retainBond false true ∧ ¬retainBond false false := by
  constructor
  · unfold secured
    omega
  · decide

abbrev initialReview (percent months : Nat) (named latest : Bool) :=
  (25 ≤ percent → named) ∧ latest ∧ months ≤ 13
--@ 35143 13894 | 初始登记持股恰四分之一必须列明，审计满十三个月未超限但即使更近也须最近可用版 | 个人或一致行动持股按整百分点，named 包含经营经历，排除经营不足十二个月、延期、集团及替代保证
theorem initialAudit :
    initialReview 24 13 false true ∧ ¬initialReview 25 13 false true ∧
    initialReview 25 13 true true ∧ ¬initialReview 25 14 true true ∧
    ¬initialReview 25 1 true false := by decide

abbrev directory (name address phone number : Bool) := name && address && phone && number
abbrev restrictedFile (submission ordinaryPublic : Bool) := submission && ordinaryPublic
--@ 35143 13895 13908 | 注册名单须列名称地址电话及编号，但年度公开不延及客户清单和财务等注册材料 | 普通公众查阅，排除履职及州联邦法律另准，处分信息可披露另计
theorem publicListPrivateFiles :
    directory true true true true ∧ ¬directory true true false true ∧
    restrictedFile true true ∧ ¬restrictedFile true false := by decide

abbrev opening (post personal carrierInside : Bool) := post && personal && carrierInside
abbrev packet (post personal carrierInside separate : Bool) :=
  post && personal && (carrierInside || separate)
--@ 35144 13896 | 只查启动时向客户交付的材料，若允许保险人和保单号另件送达，整体材料与单张载明标准的差域恰为其他义务满足而仅另件具备 | §197(c)、30.06(1)–(2)。post 与 personal 指客户已张贴并按惯常方式给员工，其他内容齐；分件限 PEO 给客户，未消灭对员工的告知义务
theorem insurerAttachment (post personal inside separate : Bool) :
    (packet post personal inside separate ∧ ¬opening post personal inside) ↔
      post ∧ personal ∧ ¬inside ∧ separate := by
  cases post <;> cases personal <;> cases inside <;> cases separate <;> decide

abbrev dualCoverage (pIns pEnd cIns cEnd : Bool) := (pIns && pEnd) || (cIns && cEnd)
abbrev peoContributes (paid term : Bool) := paid && term
abbrev accountOk (clientAccount clientRate : Bool) := clientAccount && clientRate
--@ 35146 35152 13897 | 工伤保险由任一方投保并加列对方可形成共同雇主认定，失业缴费仍按客户账号及经验费率由 PEO 就协议期内其所付工资负责 | 已知有效替代雇主附加条款；工伤仅两条明文路径，未检验 c.152 全部条件。失业险不把缴费人等同于人员归属
theorem insuranceRoles :
    dualCoverage true true false false ∧ dualCoverage false false true true ∧
    ¬dualCoverage true false false false ∧ peoContributes true true ∧
    ¬peoContributes false true ∧ ¬peoContributes true false ∧
    ¬accountOk true false ∧ ¬accountOk false true ∧ accountOk true true := by decide

abbrev defaultPay (override : Bool) := !override
abbrev peoPayFailure (initial later due missed : Bool) := (initial || later) && due && missed
abbrev feeDefect (worker serviceFee : Bool) := worker && serviceFee
--@ 35144 35155 13897 13902 | 默认客户承担工资与 PEO 后续书面承接后的欠薪责任须分开，服务费禁收对象是覆盖员工 | 假设后续有效书面修订替换默认条款，due 已核法定应付工资，missed 是未付；§30.12 只测服务行政费用，不给客户收费作全面背书
theorem payAmendment :
    defaultPay false ∧ ¬defaultPay true ∧
    peoPayFailure false true true true ∧ ¬peoPayFailure false false true true ∧
    ¬peoPayFailure true false false true ∧ feeDefect true true ∧ ¬feeDefect false true := by decide


abbrev appealWindow (decision receipt filed : Nat) :=
  decision ≤ receipt ∧ receipt ≤ filed ∧ filed ≤ receipt+30
abbrev decisionWindow (filed decision : Nat) := filed ≤ decision ∧ decision ≤ filed + 40
abbrev timelyRenew (filed expiration : Nat) := filed + 30 ≤ expiration
abbrev existingRegistration (unexpired pending : Bool) := unexpired || pending
--@ 13900 13901 35143 | 最迟提前三十日提交续期，主管用足四十日才决定可有十日跨期；所有合规情形下跨期至多十日，待决中旧证仍有效 | 仅完整续期、无撤销或中断且日历日。§30.11(2) 转引 §30.10，续期与初次申请区分；不推定逾期默准
theorem pendingBridge (filed expiry decision : Nat)
    (renew : timelyRenew filed expiry) (done : decisionWindow filed decision) :
    decision - expiry ≤ 10 ∧
    (decision - expiry = 10 ↔ filed+30 = expiry ∧ decision = filed+40) ∧
    existingRegistration false true ∧ ¬existingRegistration false false := by
  unfold decisionWindow at done
  unfold timelyRenew at renew
  refine ⟨by omega, by omega, ?_⟩
  decide

--@ 13900 | 拒绝或附不可接受条件后的申诉自收到决定起算；第40日决定、第45日收件，可在第75日申诉 | 普通申请第0日完整提交，日历日，假定申请人不接受条件。司法审查另行处理
theorem receiptAppeal :
    decisionWindow 0 40 ∧ ¬decisionWindow 0 41 ∧
    appealWindow 40 45 75 ∧ ¬appealWindow 40 45 76 ∧ ¬appealWindow 40 40 75 := by decide

abbrev ordinaryEnd (contract employee : Nat) := min contract employee + 3
abbrev preserveUntil (contract employee disposition : Nat) (notice relevant : Bool) :=
  let basic := ordinaryEnd contract employee
  if notice && relevant then max basic disposition else basic
--@ 13903 | 专业雇主保存期取协议和该雇佣关系先终止者后三年，员工程序已通知且相关文件才按较晚终局日延长 | 两终止均发生，按同一月日的年份坐标，持续保管义务读成普通期限与程序保护同时满足，未处理提前删除、补通知及其他法令
theorem litigationHold (contract employee disposition : Nat) :
    (ordinaryEnd contract employee < preserveUntil contract employee disposition true true ↔
      contract+3 < disposition ∨ employee+3 < disposition) ∧
    preserveUntil contract employee disposition false true = ordinaryEnd contract employee := by
  simp [ordinaryEnd,preserveUntil]
  omega

abbrev appealComplaint (written form peo client : Bool) :=
  written && form && (peo || client)
abbrev hearingTimes (filed received owner hearing : Nat) :=
  filed ≤ owner ∧ owner ≤ filed+10 ∧ received ≤ hearing ∧ hearing ≤ received+30
abbrev agencyDecision (presided : Bool) (recordClosed receivedProposed decision : Nat) :=
  let start := if presided then recordClosed else receivedProposed
  start ≤ decision ∧ decision ≤ start+8
--@ 35154 13905 | 州法可投诉客户，规章所测 PEO 听证时钟不应自动移用；负责人主持与否改变八工作日决定起点 | 仅举 PEO 或客户两个对象，书面表格合规。投诉通知和听证以日历日，决定以独立工作日索引，未考虑延期
theorem proceduralDates :
    appealComplaint true true false true ∧ ¬appealComplaint false true true false ∧
    hearingTimes 1 3 11 33 ∧ ¬hearingTimes 1 3 12 33 ∧ ¬hearingTimes 1 3 11 34 ∧
    agencyDecision false 10 14 22 ∧ ¬agencyDecision true 10 14 22 ∧
    agencyDecision true 10 14 18 := by decide

abbrev inspectionCause (refused interfered : Bool) := refused || interfered
abbrev sanctionGate (cause notice hearing finding : Bool) :=
  cause && notice && hearing && finding
abbrev materialCap (n value : Nat) := 0 < value ∧ value ≤ n*1000
abbrev newRegistrationBar (revoked affiliated : Bool) (months : Nat) :=
  revoked ∧ affiliated ∧ months < 36
--@ 13904 13906 13907 35154 | 妨碍检查可进入处分事由，不取代州法通知和听证机会；重大违法两项各千元为限，三年再注册限制只就撤销测试 | 仅测发现妨碍的 PEO；finding 指调查后认定，按每项独立重大违规合计上限，关联身份已确定，不断言自动科罚。再登记取整月且避开满三年当日
theorem disciplineGates :
    inspectionCause false true ∧ ¬sanctionGate true true false true ∧
    sanctionGate true true true true ∧ materialCap 2 2000 ∧ ¬materialCap 2 2001 ∧
    newRegistrationBar true true 35 ∧ ¬newRegistrationBar false true 35 ∧
    ¬newRegistrationBar true true 37 := by decide


-- Labor relations. These tests do not resolve federal preemption.
abbrev coercion (compelled condition antiJoin : Bool) := compelled && condition && antiJoin
abbrev noRelief (join stay leaveIfMember : Bool) := join || stay || leaveIfMember
--@ 35151 35156 | 自愿签订不得加入工会的承诺可触及不得据此救济而不满足胁迫禁令；退出雇佣的会员条件也在不得救济支内 | §20 只测以获聘或留任为条件的强迫，§20A 测员工或求职者合约，假设承诺本身是唯一请求权基础，口头亦可
theorem unenforceablePromise :
    ¬coercion false true true ∧ noRelief true false false ∧
    coercion true true true ∧ ¬coercion true false true ∧ noRelief false false true := by decide

abbrev interested (target industry interest membership : Bool) :=
  target && (industry || interest || membership)
abbrev proofOfActs (participated authorized ratified knew : Bool) :=
  participated || authorized || (ratified && knew)
--@ 35157 35158 | 组织被请求救济且有间接利害即可进入劳动争议责任特别门槛，仅有事后追认清楚证据时须有此前实际知情 | §20C(b) 同行业、直接或间接利益、适格组织关系任一；§20B 针对个人违法行为，变量均指清楚证明，过门槛不推出必然负责
theorem ratification (ratified knows : Bool) :
    interested true false true false ∧ ¬interested false true true true ∧
    (proofOfActs false false ratified knows ↔ ratified ∧ knows) ∧
    proofOfActs false true false false := by
  cases ratified <;> cases knows <;> decide

abbrev boycott (goods other : Nat) (strikeWork : Bool) :=
  ¬(other < goods ∨ strikeWork)
abbrev persuasionShield (lawfulAct harm disorder unlawfulDispute secondary conspiracyOutside : Bool) :=
  lawfulAct && !(harm || disorder || unlawfulDispute || secondary || conspiracyOutside)
--@ 35158 35167 | 次级抵制对象的代表期相关商品业务恰半仍不属多数；替工安排为另一例外，可改变和平劝说排除责任条件 | 预设 §20C(f) 一般构成及主要争议合法，业务同量纲两类穷尽；strikeWork 为与该雇主约定且实际要求本方员工替做。§24 只取劝行合法无违责且无其他例外
theorem majorityBoycott :
    boycott 5 5 false ∧ ¬boycott 6 4 false ∧ ¬boycott 5 5 true ∧
    ¬persuasionShield true false false false true false ∧
    persuasionShield true false false false false false ∧
    ¬persuasionShield true true false false false false := by decide

abbrev influence (offered accepted improper wage market lawfulFee : Bool) :=
  (offered || accepted) && improper && !(wage || market || lawfulFee)
--@ 35159 | 承诺给付无需实际受领即可触发干预组织权禁令，按市价向代表购货或合法发表意见报酬等须另排 | offered 指已约定支付而非单方邀约，限适格双方和干预目的，wage 限雇主向工会代表员工支付工资，另排债务、会费及福利基金
theorem protectedPayments :
    influence true false true false false false ∧ influence false true true false false false ∧
    ¬influence true true true false true false ∧ ¬influence true false true false false true ∧
    ¬influence true true false false false false := by decide

abbrev mobileWorker (unlocalized partly baseMA noBase directedMA controlElsewhere resident : Bool) :=
  unlocalized && partly && (baseMA || (noBase && directedMA) || (controlElsewhere && resident))
abbrev contractContinues (covered expired agreed : Bool) := covered && !expired && !agreed
--@ 35160 | 跨州未固定服务地，州内部分服务且无基地者可由州内指挥进入；有现成基地不能仅凭州内指挥走该支，合并本身也不终止劳动合同 | 移动服务分支，不含州内固定或州外附带服务；controlElsewhere 表示基地或指挥地不在任一工作州。既有集体合同因法定合并存续至期限或另约
theorem mobileAgreement :
    mobileWorker true true false true true false false ∧
    ¬mobileWorker true true false false true false false ∧
    mobileWorker true true false false false true true ∧
    ¬mobileWorker true false false true true false true ∧
    contractContinues true false false ∧ ¬contractContinues true false true := by decide

abbrev purchaseAd (falseKnown purchase condition price : Bool) :=
  falseKnown || (purchase && !(condition && price))
abbrev disputeAd (active clear : Bool) (font largest : Nat) :=
  active ∧ ¬(clear ∧ largest ≤ font)
abbrev replacement (procure active clear : Bool) (font largest : Nat) :=
  procure ∧ disputeAd active clear font largest
--@ 35161 35162 35164 | 招聘广告已列强制购买条件及价格仍可能因罢工说明字号不足触及雇主义务和协助招替工禁令；醒目说明也不补价格遗漏 | 罢工持续，报纸广告正文最大字亦为全广告最醒目字，境内外同测 §23，已尝试招徕。购货物有价值且是就业条件，§21 另含明知虚假
theorem parallelAds :
    ¬purchaseAd false true true true ∧ disputeAd true true 11 12 ∧
    replacement true true true 11 12 ∧ ¬replacement false true true 11 12 ∧
    ¬disputeAd true true 12 12 ∧ purchaseAd false true true false ∧ purchaseAd true false false false := by decide

abbrev professional (habit major : Bool) := habit && major
abbrev strikeHiring (know prof lock lawful protection : Bool) :=
  know && prof && (lock || lawful) && !protection
abbrev strikeAgency (registered : Bool) := !registered
--@ 35163 35162 | 明知聘职业替工，维护财产以便随时复工的必要性可排 §22A 该支，但通过中介招聘的预先挂号通知另存 | 工人经常且惯常靠替代因停工罢工直接停下的员工赚取主要生计；lock 指闭厂，lawful 指合法罢工。仅逐字测试，不推论联邦法效力
theorem protectedMaintenance :
    professional true true ∧ ¬professional true false ∧
    strikeHiring true true true false false ∧ ¬strikeHiring true true false false false ∧
    ¬strikeHiring true true false true true ∧ strikeAgency false := by decide

abbrev licensedGuard (months : Nat) (licensed : Bool) := licensed ∧ 2 ≤ months
abbrev guardEmployee (citizen felony : Bool) := citizen && !felony
abbrev auxiliaryBar (asSuch dispute picket : Bool) := asSuch && (dispute || picket)
--@ 35165 35166 | 持牌武装警卫在争议前须有两月许可期，其雇员还单核州公民及重罪记录；民防辅助警察即使是警务人员也须另审禁用 | 排除常设守卫等其他基础，雇员例中持牌人已合格，§23B 限原由民防组织且以该身份服务，不决定警察例外与其他法相互效力
theorem auxiliaryService :
    licensedGuard 2 true ∧ ¬licensedGuard 1 true ∧
    guardEmployee true false ∧ ¬guardEmployee true true ∧ ¬guardEmployee false false ∧
    auxiliaryBar true true false ∧ auxiliaryBar true false true ∧ ¬auxiliaryBar false true true := by decide


-- Public construction. A contractor identity cannot substitute for checking the work.
abbrev tiedEmployment (work condition lodge board trade : Bool) :=
  work && condition && (lodge || board || trade)
abbrev preliminary (soil bore incidental orderedSafety : Bool) :=
  soil || bore || incidental || orderedSafety
abbrev twoTownFloor (scheduled one two : Nat) := max scheduled (max one two)
--@ 35181 35186 35180 | 公共工程前期试钻亦可落入建设；跨两镇劳工不能只取较低镇额，符合工资率仍不许指定住宿作为条件 | 假设合格政府工程承包劳工，非公路局等特殊薪制，行业及协议下限已在给定小时表率内；住宿条件有独立合同义务，§27D 本身只扩展 §§26–27C
theorem sitePreparation :
    preliminary false true false false ∧ ¬preliminary false false false false ∧
    twoTownFloor 28 27 30 = 30 ∧ twoTownFloor 32 27 30 = 32 ∧
    tiedEmployment true true true false false ∧ ¬tiedEmployment true false true false false := by decide

abbrev gravel (toSite fromSite : Bool) := toSite || fromSite
abbrev wageDeficit (scheduled paid planCredit : Nat) := scheduled - (paid + planCredit)
--@ 35181 35182 | 纳入费率的三类合格福利若未缴须直接给付；已知费率足够涵盖抵扣额时，补足款相同，不能在全表率之外再加已含的福利 | 同工时单位整数，已确定适格职业和方案实际抵扣，现金及缴费均归同一人同一工时；不处理其他扣除
theorem benefitsOnce (rate paid credit : Nat) (h : credit ≤ rate) :
    wageDeficit rate paid credit = (rate-credit)-paid ∧
    (wageDeficit rate paid credit = 0 ↔ rate ≤ paid+credit) ∧
    (paid ≤ rate-credit → paid+credit+wageDeficit rate paid credit = rate) := by
  unfold wageDeficit
  omega

--@ 35182 | 进场送填料和离场运剩料为独立方向；若仅按旧表给付且新表升高，短缺恰为升幅 | 合格公共工程自营车主，非一般运输，合同已过年度更新日且取得新表，给付含全部可抵扣福利，限适用年度更新的合同
theorem annualSchedule (old current : Nat) :
    gravel true false ∧ gravel false true ∧ ¬gravel false false ∧
    (0 < wageDeficit current old 0 ↔ old < current) ∧
    (old ≤ current → old + wageDeficit current old 0 = current) := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  unfold wageDeficit
  omega

abbrev challenge (firms members residents days : Nat) (officer writing : Bool) :=
  writing ∧ days ≤ 5 ∧ (2 ≤ firms ∨ 2 ≤ members ∨ officer ∨ 5 ≤ residents)
abbrev afterHearing (closed decided : Nat) := closed ≤ decided ∧ decided ≤ closed+3
--@ 35183 | 两雇主或两工会成员可于首公告后第五日书面申请，一人加一人并四居民均不足；听证关闭后另起三日 | 合格劳动雇主、同一劳工组织成员、当地居民或授标官员，仅费率或工种核定的申诉，由主管收悉，不计假日顺延
theorem challengeClocks :
    challenge 2 0 0 5 false true ∧ challenge 0 2 0 5 false true ∧
    ¬challenge 1 1 4 5 false true ∧ challenge 0 0 5 5 false true ∧
    ¬challenge 0 0 5 6 true true ∧ afterHearing 8 11 ∧ ¬afterHearing 8 12 := by decide

abbrev weekly (mail email complete signed apprentice copy : Bool) :=
  (mail || email) && complete && signed && (!apprentice || copy)
abbrev declaration (partEnd delivered : Nat) := partEnd ≤ delivered ∧ delivered ≤ partEnd+15
--@ 35184 35182 | 在岗学徒本人持卡不能替代该周工资记录所附复印件；合规声明自本方完工计十五日而非总合同完工 | 合规预付一类邮件或电邮，含真实完整记录及雇主签认，另查学徒持卡，档案保存三年不按本方完工日起算
theorem apprenticeCard (hasCard copy : Bool) :
    (hasCard ∧ ¬weekly false true true true true copy ↔ hasCard ∧ ¬copy) ∧
    weekly true false true true false false ∧ declaration 3 18 ∧ ¬declaration 3 19 := by
  cases hasCard <;> cases copy <;> decide

abbrev publicBan (willful later : Bool) (months : Nat) :=
  let generalMax := if later then 36 else 6
  (willful → months = 60) ∧ months ≤ generalMax
abbrev gradedBan (willful later : Bool) (months : Nat) :=
  if willful then months = 60 else months ≤ (if later then 36 else 6)
--@ 35185 | §27C(a)(3) 若把两句限制施于同一禁入总期限，故意定罪无论首犯再犯均无共同月数；按故意特则分别适用则五年可行 | 只测所列定罪承包商对州工程、同一起算同一禁令、一般句不补主观排除的读法；非故意仅测试上限。未断言两句必冲突，未计民事禁入
theorem disjointDurations (later : Bool) :
    (∀ months, ¬publicBan true later months) ∧
    gradedBan true later 60 ∧ (∀ months, publicBan false later months ↔ gradedBan false later months) := by
  cases later <;> simp [publicBan,gradedBan] <;> omega

abbrev concurrentBan (specific general : Nat) := max specific general
--@ 35185 | 若将一般禁入理解为独立同时运行的禁令，六个月或三十六个月以内的处罚对五年期间并集无影响 | 仅共同禁止的州工程，同日生效、不中断，两个期限都从定罪起算；与特则优先得到相同终日而理由不同
theorem overlappingOrders (later : Bool) (g : Nat) (h : g ≤ if later then 36 else 6) :
    concurrentBan 60 g = 60 := by
  unfold concurrentBan
  cases later <;> simp at h <;> omega

abbrev civilCap (convicted cited noIntentFound : Bool) :=
  if convicted || cited then 25000 else if noIntentFound then 7500 else 15000
--@ 35185 | 民事罚额的一万五千与七千五百两档仅限无前科且无既往引证，降档以总检察长无特定故意认定为条件 | (b)(1)–(2) 仅单项违法、列举主体、适用章节定罪或本条引证，不把未证明故意视作肯定认定无故意，实际裁量另核
theorem citationHistory (convicted cited : Bool) :
    (civilCap convicted cited true < civilCap convicted cited false ↔ ¬convicted ∧ ¬cited) ∧
    (civilCap convicted cited false = 25000 ↔ convicted ∨ cited) := by
  cases convicted <;> cases cited <;> decide

abbrev districtQuota (residents nonresidents : Nat) :=
  3*(residents+nonresidents) ≤ 4*residents
--@ 35187 | 公路区四分之三本地居住门槛等价于每名区外人员至少对应三名区内人员；正好达线时多一名区外需另补三人 | 只算公路部门所列工程的非公务员岗位，以人头非工时，给定地区和统计时点
theorem residenceRatio (r n : Nat) :
    (districtQuota r n ↔ 3*n ≤ r) ∧
    (r = 3*n → ∀ add, districtQuota (r+add) (n+1) ↔ 3 ≤ add) := by
  unfold districtQuota
  constructor
  · omega
  · intro h add
    omega

abbrev directPlanPay (cleaning : Bool) (health pension : Nat) :=
  health + if cleaning then pension else 0
abbrev agreementBlocked (stipulation : Bool) := !stipulation
--@ 35188 35189 35190 | 车辆设备和办公搬运明列健康福利，州清洁维护另含养老金；无计划时只算前一项的短付恰为应付养老金 | 三个适用合同分开比较，均以州为当事人，无任何相应计划，设健康福利同额，仅限条文指明转现金的组成，其他规范另核；未订费率条款不得据合同支付
theorem serviceBenefits (health pension : Nat) :
    directPlanPay true health pension - directPlanPay false health pension = pension ∧
    (directPlanPay false health pension < directPlanPay true health pension ↔ 0 < pension) ∧
    agreementBlocked false := by
  simp [directPlanPay,agreementBlocked]

abbrev sueWages (filed suit expiry : Nat) (writtenAssent : Bool) :=
  filed ≤ suit ∧ (filed+90 ≤ suit ∨ writtenAssent) ∧ suit ≤ expiry
--@ 35188 35189 35190 | 已在三年窗口内投诉且书面提前许可有效时，可新增的起诉日恰为投诉日至未满九十日与剩余时限交集 | 三个服务类条文均有该支；外给自违法起算三年末日，许可在起诉前已生效，不计中止延长或其他救济
theorem earlySuit (filed suit expiry : Nat) :
    (sueWages filed suit expiry true ∧ ¬sueWages filed suit expiry false) ↔
      filed ≤ suit ∧ suit < filed+90 ∧ suit ≤ expiry := by
  simp [sueWages]
  omega

abbrev principalCap (due stated : Nat) := min due stated
abbrev townRecovery (otherLabor sworn paidFee : Bool) (filing suit : Nat) :=
  ¬otherLabor ∧ sworn ∧ paidFee ∧ filing ≤ 30 ∧ filing ≤ suit ∧ suit ≤ 60
--@ 35191 | 对城镇自有工程的本人劳务债，第三十日宣誓申报不重启六十日诉期，少报金额仍限制可追回本金 | 已具合法授权合同和完整信息，限先报后诉，两时钟自停止劳动同日起算，金额上界取债务与申报较小者，不含利息
theorem townDeadlines :
    townRecovery false true true 30 60 ∧ ¬townRecovery false true true 30 61 ∧
    ¬townRecovery true true true 10 50 ∧ ¬townRecovery false true false 30 60 ∧
    principalCap 1000 850 = 850 := by decide


-- Public and private construction bonds and payment.
abbrev bondRequirement (value bond : Nat) :=
  25000 < value → value ≤ 2*bond
abbrev surety (domestic authorized treasury federal : Bool) :=
  (domestic || authorized) && treasury && federal
--@ 35192 35196 | 公共工程总价恰二万五千元不触发本款强制担保，超一元则整元保额一万二千五百不足；金额合格不能替代担保公司资格 | §29 首段项目及合同机关，金额整美元；§29D 按两类公司均须财政部批准和联邦资格读法，不含采购法另设比例
theorem halfBond :
    bondRequirement 25000 0 ∧ ¬bondRequirement 25001 12500 ∧
    bondRequirement 25001 12501 ∧ ¬surety true false false true ∧
    surety false true true true ∧ ¬surety false false true true := by decide

abbrev privateBond (written supplied condition _relied : Bool) := written && supplied && condition
abbrev reservationBar (relied adjacent : Bool) := relied && !adjacent
--@ 35193 35194 | 已出具私人建筑支付保证的受益供料人无须证明信赖；招标文件中取消保证的保留抗辩却取决于信赖及紧接位置 | 合格私产书面工程，索赔符合保证条款；另测招标要求存在且有保留，紧邻只排该抗辩障碍，未认定必然有效
theorem bondReliance (relied : Bool) :
    privateBond true true true relied ∧ (reservationBar relied false ↔ relied) ∧
    ¬reservationBar relied true := by cases relied <;> decide

abbrev indemnityDefect (requires subcontractor worker agent lowerTier : Bool) :=
  requires && !(subcontractor || worker || agent || lowerTier)
--@ 35195 | 把施工赔偿因果只归于分包人本人会多报的恰为本人无因而员工、代理或下级分包至少一方致害 | 仅检验合约要求覆盖的单一伤损情形，不判断过错比例、保险、抗辩义务或合约全部效力
theorem attribution (own worker agent lower : Bool) :
    (¬own ∧ ¬indemnityDefect true own worker agent lower) ↔
      ¬own ∧ (worker ∨ agent ∨ lower) := by
  cases own <;> cases worker <;> cases agent <;> cases lower <;> decide

abbrev promptScope (lien : Bool) (original dwellings : Nat) :=
  lien ∧ 3000000 ≤ original ∧ ¬(1 ≤ dwellings ∧ dwellings ≤ 4)
abbrev retention (payment held : Nat) := 20*held ≤ payment
--@ 35197 35198 | 进度款和保留金条款同用与业主合同初价三百万门槛，非住宅零户亦可能纳入，一至四户剔除；保留金上限按每笔而非合计 | 预设可依 c.254 §§2 或4 设留置且合同在适用年代，户数含设计户数；5% 按精确比值，金额无四舍五入
theorem retainagePerPayment :
    promptScope true 3000000 0 ∧ ¬promptScope true 3000000 4 ∧
    promptScope true 3000000 5 ∧ ¬promptScope false 4000000 5 ∧
    ¬promptScope true 2999999 10 ∧
    retention (100+100) (6+4) ∧ ¬retention 100 6 ∧ retention 100 4 := by decide

--@ 35198 | 若总额恰用足合并上限，逐笔也合格当且仅当两笔分别恰达百分之五 | 两笔进度款同一合同，均按精确比率，仅测 §29F(b) 的逐笔条件
theorem pooledCap (p q a b : Nat) (full : 20*(a+b) = p+q) :
    (retention p a ∧ retention q b) ↔ 20*a = p ∧ 20*b = q := by
  unfold retention
  omega

abbrev rejection (writing facts terms certified : Bool) := writing && facts && terms && certified
abbrev deemedByDue (submitted tier action : Nat) (valid : Bool) :=
  let ordinary := submitted+15+7*tier
  ordinary < action ∧ ¬(valid ∧ action < ordinary+45)
--@ 35197 | 逾通常审批期仍可能在付款日前有效拒绝；首层分包提交后第66日有效拒绝与第67日拒绝结果不同，无诚信认证不走例外 | §29E(c) 假设无明示批准，仅一次迟拒。业主层十五日、下层每级实给七日延展，视同批准即通常期限届满，四十五日付款，不适用(e)付款条件；非放弃实体抗辩
theorem cureBeforePayment :
    rejection true true true true ∧ ¬rejection true true true false ∧
    ¬deemedByDue 0 1 66 true ∧ deemedByDue 0 1 67 true ∧
    deemedByDue 0 1 66 (rejection true true true false) ∧ deemedByDue 0 0 60 true := by decide

--@ 35197 | 假想系统在通常期限届满就永久认定批准，其误报范围精确为普通期限后至付款日前发生合规拒绝 | 仅上述一次拒绝及采用合同最长期间模型，已届付款日再回溯；未判断程序期间能否依赖暂时批准
theorem lateCorrection (s k action : Nat) (ok : Bool) :
    (s+15+7*k < action ∧ ¬deemedByDue s k action ok) ↔
      ok ∧ s+15+7*k < action ∧ action < s+60+7*k := by
  cases ok <;> simp [deemedByDue] <;> omega


-- Hazard communication. Distinguish disclosure duties from a right to refuse.
abbrev noticeFailure (exposed grant english otherLanguage otherPosted : Bool) :=
  exposed && !grant && !(english && (!otherLanguage || otherPosted))
abbrev chapterBreach (direct regulation : Bool) := direct || regulation
abbrev grantPossible (hardship prevented safety request : Bool) :=
  (hardship || prevented) && safety && request
--@ 13779 13781 13786 | 多语员工场所仅贴英文仍有规章违反并按 §21.08 视作违反母法，申明困难不能替代实际豁免 | 假设适用公告要求且有实际、往昔或潜在暴露，grant 为仍有效的具体豁免，须适格书面请求、困难必要性或现状阻碍及合理保护。未认定刑事主观要件
theorem bilingualNotice :
    chapterBreach false (noticeFailure true false true true false) ∧
    ¬chapterBreach false (noticeFailure true false true true true) ∧
    ¬noticeFailure true true true true false ∧ ¬grantPossible true false false true ∧
    grantPossible false true true true := by decide

abbrev transferImmediate (labeled controlled alone sameShift : Bool) :=
  labeled && controlled && alone && sameShift
abbrev secondLabel (exempt special stays labeled : Bool) :=
  !exempt && !special && stays && !labeled
--@ 13780 13783 | 同班由转移人单用但已失去控制不属即用；持续罩着的容器外层仍须标识，内层已有标签不足 | 前者 §21.02 定义，后者 §21.05(5) 已有内标，独立排查母法 §7 豁免或特殊考虑，不把即用定义本身读成豁免
theorem containerUse :
    transferImmediate true true true true ∧ ¬transferImmediate true false true true ∧
    ¬transferImmediate true true false true ∧ secondLabel false false true false ∧
    ¬secondLabel false false false false ∧ ¬secondLabel true false true false := by decide

abbrev missingSheet (workingDays : Nat) (diligent proof : Bool) :=
  4 ≤ workingDays ∧ ¬diligent ∧ ¬proof
abbrev defectiveSheet (incomplete obsolete : Bool) := incomplete || obsolete
abbrev constituentAlone (mixtureBad _constituentMissing : Bool) := mixtureBad
--@ 13782 13784 | 材料安全表届四工作日仍未交须另查未尽力且不能证明；已交表过时可独立触发，仅缺组分表不能当作该事由 | 合格非必要服务员工已依程序请求，约定第四个工作日已结束。仅缺组分单表而混合物表本身完整有效，未免提供义务，§21.04(4) 工资待遇以合法拒绝为前提
theorem refusalReasons :
    missingSheet 4 false false ∧ ¬missingSheet 3 false false ∧
    ¬missingSheet 5 true false ∧ ¬missingSheet 5 false true ∧
    defectiveSheet false true ∧ ¬constituentAlone false true := by decide

abbrev labelMixed (allChemicals _common : Bool) := allChemicals
abbrev dataMixed (allChemicals common : Bool) := allChemicals && common
--@ 13783 13784 | 混合物通用名在容器标签属建议，在资料表必须列，化学名齐全而缺通用名恰为两项名称测试差异 | 单一混合物无豁免，化学名逐一列明，其他成分、比例、排版和商业秘密均另审
theorem mixtureName (chem common : Bool) :
    (labelMixed chem common ∧ ¬dataMixed chem common) ↔ chem ∧ ¬common := by
  cases chem <;> cases common <;> decide

-- Apprenticeship: program, employment and procedure.
abbrev apprenticeScope (applies joins : Bool) := applies || joins
abbrev eligibleAge (age higher : Nat) := max 16 higher ≤ age
abbrev signedApprentice (minor parent submitted approved : Bool) :=
  (!minor || parent) && submitted && approved
--@ 13841 13842 13846 | 参加已注册项目安排者即使并非申请方仍可纳入，十六岁最低线服从更高法定年龄，未成年另需家长或监护签字及提交批准 | 假定在就业中接受合格训练和关联教学，未成年为外给，合约已由双方签字，排除明知不能提供全期全职等提交障碍，未判准入充分
theorem minorApprentice :
    apprenticeScope false true ∧ eligibleAge 16 16 ∧ ¬eligibleAge 16 18 ∧
    ¬signedApprentice true false true true ∧ ¬signedApprentice true true true false ∧
    signedApprentice true true true true := by decide

abbrev registerable (occupation terms equalPlan : Bool) := occupation && terms && equalPlan
abbrev evaluation (quality fairness completion : Bool) := quality && fairness && completion
abbrev assistance (program national : Nat) := program < national
--@ 13843 13847 | 平等就业计划是初始登记条件，后续评估仍须含平等合规审查，技术援助比较同一职业全国完成率且严格低于才命中 | §26.03(1) 只取首组必要条件，§26.07(3)–(5) 按同一比例尺整数，不表示同率禁止其他协助
theorem continuingEquality :
    ¬registerable true true false ∧ registerable true true true ∧
    ¬evaluation true false true ∧ evaluation true true true ∧
    assistance 74 75 ∧ ¬assistance 75 75 := by decide

abbrev changeClock (received approved recorded : Nat) :=
  received ≤ approved ∧ approved ≤ received+90 ∧ approved ≤ recorded ∧ recorded ≤ approved+90
--@ 13843 | 对注册项目变更的批准和记录有两个九十日期限，合计不得超过一百八十日，合计达标不足以倒推分段达标 | 仅决定批准并记录确认的同一变更，第五款收件起算，排除假日等调整
theorem twoNineties (s a r : Nat) :
    (changeClock s a r → r ≤ s+180) ∧ ¬changeClock 0 91 170 ∧ changeClock 0 90 180 := by
  constructor
  · unfold changeClock
    omega
  · decide

abbrev timeRoute (hours : Nat) := 2000 ≤ hours
abbrev honorCredit (graduated accepted : Bool) := graduated && accepted
abbrev agreementHours (listedHours : Option Nat) (costStated : Bool) := listedHours.isSome && costStated
--@ 13844 13845 13846 | 计时制至少两千在岗小时独立于每年建议一百五十教学小时，协议须列时数及费用负担；预学徒预定学分以毕业且获收为条件 | 不推及能力制或混合制，限相应书面协议和正常录取程序，不排除行业或课程另加硬性标准
theorem creditVsAdmission :
    timeRoute 2000 ∧ ¬timeRoute 1999 ∧
    ¬honorCredit true false ∧ honorCredit true true ∧
    agreementHours (some 149) true ∧ ¬agreementHours (some 150) false ∧ ¬agreementHours none true := by decide

abbrev probation (program trial : Nat) := trial ≤ 12 ∧ 4*trial ≤ program
--@ 13844 13848 | 只查一年上限而不查四分之一时，存在误放整月试用期当且仅当项目不足四十八个月 | 预计时长按整月，未处理合理性及更严约款；满试用期应全额计入，不表示短项目必定符合其他要求
theorem trialBoundary (program : Nat) :
    (∃ t, 0 < t ∧ t ≤ 12 ∧ ¬probation program t) ↔ program < 48 := by
  constructor
  · rintro ⟨t,h,p,q⟩
    unfold probation at q
    omega
  · intro h
    exact ⟨12,by decide,by decide,by unfold probation; omega⟩

abbrev sponsorCancel (allAgree cause informed correction : Bool) :=
  (allAgree || cause) && informed && correction
abbrev archive (duration : Nat) (centralMA live cancelled : Bool) :=
  10 ≤ duration ∧ centralMA ∧ live ∧ cancelled
--@ 13848 13852 | 试用期后主办方以充分理由解约仍须通知和合理补正机会，取消协议副本仍属至少十年集中留存范围 | 排除副主管另行取消、学徒主动申请等，通知学徒与三十日内书面通知主管机构分开；年数为法定文档保有期，不设未明起点
theorem afterProbation :
    ¬sponsorCancel false true true false ∧ sponsorCancel false true true true ∧
    ¬archive 10 true true false ∧ archive 10 true true true ∧ ¬archive 9 true true true := by decide

abbrev reinstatement (months : Nat) (remedied : Bool) := 6 ≤ months ∧ remedied
abbrev suspensionHours (actual scheduled : Nat) := min actual scheduled
--@ 13850 | 注销后未满六月不得申请恢复，恢复停办项目的实操抵扣则受对应期间工时所限 | 注销与暂停分开，假定已举充分改正证据，恢复仍属裁量。仅实操设上限，不自行扩至相关教学
theorem twoInterruptions :
    ¬reinstatement 5 true ∧ ¬reinstatement 6 false ∧ reinstatement 6 true ∧
    suspensionHours 340 320 = 320 ∧ suspensionHours 300 320 = 300 := by decide

abbrev ordinaryComplaint (equal localFailed bargaining signed : Bool) (elapsed : Nat) :=
  ¬equal ∧ localFailed ∧ ¬bargaining ∧ signed ∧ elapsed ≤ 60
abbrev preserveStandard (stricter special illegal : Bool) :=
  stricter || (special && !illegal)
--@ 13851 13853 | 歧视申诉不由学徒普通六十日程序处理；未受集体协议覆盖的普通争议可在第六十日申请，集体协议更严标准仍保留 | 已注册协议，最终当地决定后计，完整签名书面及附件。平等争议依 c.151B 或 29 CFR 30，妇女少数族群退伍军人特别措施须不另违法
theorem equalityChannel :
    ordinaryComplaint false true false true 60 ∧ ¬ordinaryComplaint false true false true 61 ∧
    ¬ordinaryComplaint true true false true 1 ∧ ¬ordinaryComplaint false true true true 1 ∧
    preserveStandard true false false ∧ preserveStandard false true false ∧
    ¬preserveStandard false true true := by decide


-- Public bidding, fixed snapshot. For estimates affected by possible later
-- amendments we use examples well away from both candidate thresholds.
abbrev bidTrack (value : Nat) (integralPump : Bool) :=
  150000 < value ∧ ¬integralPump
abbrev tradeSection (estimate : Nat) (listed : Bool) := listed ∧ 25000 < estimate
abbrev statutoryMandate (value : Nat) (exempt : Bool) := ¬exempt ∧ 10000000 ≤ value
abbrev statutoryChoice (value : Nat) (exempt : Bool) :=
  exempt ∨ (100000 ≤ value ∧ value ≤ 10000000)
abbrev regulatoryChoice (value : Nat) (exempt : Bool) :=
  exempt ∨ (100000 < value ∧ value < 10000000)
--@ 35234 35235 16337 16394 16336 16393 | 非豁免机构一般建设项目，两个法定估值段仅在一千万元重叠，规章自选段与强制段分离；高于十万时两套自选上界仅差该点 | 均按美元。总包与单一符合门槛分包各自测算，固定 §44A 适用，排除 c.149A 风险管理交付、安保特例、豁免机构及后续法变，不由 may elect 推出可拒绝履行 shall
theorem estimateSeam (v : Nat) (above : 100000 < v) :
    (statutoryMandate v false ∧ statutoryChoice v false ↔ v = 10000000) ∧
    ¬(statutoryMandate v false ∧ regulatoryChoice v false) ∧
    (statutoryChoice v false ∧ ¬regulatoryChoice v false ↔ v = 10000000) := by
  simp [statutoryMandate,statutoryChoice,regulatoryChoice]
  omega

--@ 35229 35238 35234 35235 16336 16393 16337 16394 | 千万美元普通公建且屋面工种十万元进入两项强制预审，豁免机关则可单独选择总包或分包；整体泵站特例须另排 | §44A(2)(D) 和 §44F(1)(a) 仅取库中版本，非其他交付途径；州资本资产管理部门为豁免例，屋面金额严格超过分包门槛。泵站限作为依 c.30 §39M 招标的水务排污工程整体部分
theorem roofSubcontract :
    bidTrack 10000000 false ∧ tradeSection 100000 true ∧
    statutoryMandate 10000000 false ∧ ¬statutoryMandate 10000000 true ∧
    statutoryChoice 10000000 true ∧ regulatoryChoice 10000000 true ∧
    ¬bidTrack 10000000 true := by decide

abbrev repeatRequired (mandatory alreadyRepeated : Bool) (qualified : Nat) :=
  mandatory ∧ ¬alreadyRepeated ∧ qualified < 3
abbrev invitePair (mandatory alreadyRepeated : Bool) (qualified : Nat) :=
  (¬mandatory ∨ alreadyRepeated) ∧ qualified < 3 ∧ 2 ≤ qualified
--@ 35234 35235 16342 16399 | 不足三家时，强制与自选预审在能否直接邀请两家这一个输出上有差异当且仅当首次正好两家达标；经重发仍两家则相同 | §§44D½、44D¾(i)，810 CMR 9.08 和 10.08(11) 单工种或总包；不把可重新征集或放弃预审等选项一并编码，少于两家不表示两程序整体等价
theorem exactlyTwo (already : Bool) (n : Nat) :
    (invitePair false already n ∧ ¬invitePair true already n ↔ ¬already ∧ n = 2) ∧
    (invitePair true already n → invitePair false already n) := by
  cases already <;> simp [invitePair] <;> omega

--@ 35234 35235 16336 16393 16337 16394 16342 16399 | 同一机构同一估值和人数下，错误地以法定自选段覆盖强制段会新增直接邀两家选项，精确条件为千万边界、首次、两家 | 仅 §44A 非豁免、普通交付、适格工种或总包且已启动预审。假想优先顺序是比较对象，没有发现真实机关误编
theorem electionError (v n : Nat) (already : Bool) (above : 100000 < v) :
    let required := decide (statutoryMandate v false ∧ ¬regulatoryChoice v false)
    let override := decide (statutoryMandate v false ∧ ¬statutoryChoice v false)
    (invitePair override already n ∧ ¬invitePair required already n) ↔
      v = 10000000 ∧ ¬already ∧ n = 2 := by
  cases already <;> simp [statutoryMandate, statutoryChoice, regulatoryChoice, invitePair] <;> omega

--@ 35234 35235 16342 16399 | 两家达标初次必须重发如改成自选就可直接邀请，已重发仍两家则两路均可邀请；一家时虽均不得邀两家，重发要求仍区别 | 仅比较法定最低一次重发与直接邀请两家。已经重发表示对同一项目或同一工种按规定再征集
theorem shortageCounterexample :
    repeatRequired true false 2 ∧ ¬invitePair true false 2 ∧ invitePair false false 2 ∧
    invitePair true true 2 ∧ invitePair false true 2 ∧ ¬invitePair false false 1 ∧
    ¬invitePair true false 1 ∧ repeatRequired true false 1 ∧ ¬repeatRequired false false 1 := by decide

abbrev commitment (general written : Bool) (project trade capacity : Nat) :=
  written ∧ (if general then project else trade) ≤ capacity
--@ 16335 16392 16339 16396 | 在同一保证公司容量下，能覆盖分包而不足总包的差域正是承诺额介于本工种与全工程估值之间 | 测书面承诺函中可出具两类全额保证的金额必要条件，假设额度内确会承保，非正式出具，两类申请人为对照
theorem bondableCapacity (project trade capacity : Nat) :
    (commitment false true project trade capacity ∧ ¬commitment true true project trade capacity) ↔
    trade ≤ capacity ∧ capacity < project := by simp [commitment]

abbrev managerQual (registered similar independent : Bool) (years : Nat) :=
  similar ∧ independent ∧ (if registered then 5 else 7) ≤ years
abbrev committee (awardSeats designerSeats : Nat) (requires inside : Bool) :=
  awardSeats = 3 ∧ designerSeats = 1 ∧ (requires → inside)
--@ 35230 16338 16395 | 已有员工任项目经理须有类似规模复杂度经验，注册人员五年和其他人七年；必配经理占授标方三席之一，不增第五席 | 项目金额千万、设计路径适格，注册指本州建筑师或专业工程师，独立于设计和承包方；仅总包或分包普通委员会，排除特准变更
theorem projectManagerSeat :
    managerQual true true true 5 ∧ ¬managerQual false true true 6 ∧
    managerQual false true true 7 ∧ ¬managerQual true false true 10 ∧
    committee 3 1 true true ∧ ¬committee 4 1 true true ∧ ¬committee 3 1 true false := by decide

abbrev scored (management references capacity : Nat) :=
  25 ≤ management ∧ 15 ≤ references ∧ 10 ≤ capacity ∧
  70 ≤ management + references + capacity
abbrev qualifiedSOQ (form material mandatory : Bool) (mg ref cap : Nat) :=
  form ∧ material ∧ mandatory ∧ scored mg ref cap
--@ 16339 16396 16340 16397 16342 16399 | 三类至多五十、三十、二十分时，达到九十分保证全部分类最低分，八十九仍有反例；满分不能挽救强制项或格式缺陷 | 共识分数以整数计，三类依次管理经验、参考评价、履约能力；第四类资格硬条件无分值。假设无其他排除，material 指实质遵守 RFQ
theorem scoreFrontier (m r c : Nat) (hm : m ≤ 50) (hr : r ≤ 30) (hc : c ≤ 20) :
    (90 ≤ m+r+c → scored m r c) ∧ ¬scored 50 30 9 ∧
    qualifiedSOQ true true true 35 20 15 ∧
    ¬qualifiedSOQ false true true 50 30 20 ∧ ¬qualifiedSOQ true true false 50 30 20 := by
  constructor
  · unfold scored
    omega
  · decide

--@ 16339 16396 16342 16399 | 总分七十已足仍可分别只漏管理、参考、履约一类，三项都过底线也可能总分不足 | 两种预审均以 25、15、10 及总分 70 门槛为准，数例仅限分数向量，另核实质资格
theorem categoryMisses :
    ¬scored 24 30 16 ∧ ¬scored 40 14 16 ∧ ¬scored 41 20 9 ∧
    ¬scored 25 15 10 ∧ scored 25 25 20 := by decide

abbrev rfqNotice (paper central buys _website : Bool) (lead : Nat) :=
  paper ∧ central ∧ buys ∧ 14 ≤ lead
abbrev bidAd (posted published : Nat) (second : Bool) :=
  7 ≤ posted ∧ (if second then 7 else 14) ≤ published
--@ 16341 16398 35242 | 预审征集至少提前两周且机关网站不能替代 COMMBUYS；原分包保留的第二次总包开标公告可缩短，不自动压缩预审 | 分开测 RFQ 和投标两个阶段，second 限 §44J(8) 拒全或无总标并保留原分包，现场张贴持续到期，估算未过年，其他渠道合格
theorem twoAdvertisements :
    rfqNotice true true true false 14 ∧ ¬rfqNotice true true false true 14 ∧
    ¬rfqNotice true true true true 7 ∧ bidAd 7 7 true ∧ ¬bidAd 7 7 false ∧
    ¬bidAd 6 14 false := by decide

abbrev resultNotice (elapsed : Nat) (letters posted : Bool) := elapsed ≤ 14 ∧ letters ∧ posted
abbrev invitation (qualified written : Bool) (lead : Nat) := qualified ∧ written ∧ 14 ≤ lead
--@ 16343 16400 16344 16401 35236 | 结果通知的十四日为最长间隔，书面邀请至投标的十四日为最短间隔；若同一间隔长度同时通过两检验只能恰十四日 | 总包或相应已预审工种，正常路径，无重发中放弃预审。结果自评估结束起、投标自邀请发出起；实际时钟不同，不合并为同一时限
theorem fourteenDays (n : Nat) :
    (resultNotice n true true ∧ invitation true true n ↔ n = 14) ∧
    ¬invitation false true 30 ∧ ¬resultNotice 1 true false := by
  constructor
  · simp [resultNotice,invitation]
    omega
  · decide

abbrev scoreAccess (submitted requested _success : Bool) := submitted && requested
abbrev contest (arbitrary capricious fraud collusion proof : Bool) :=
  (arbitrary || capricious || fraud || collusion) && proof
--@ 16402 35235 | 总包申请未获预审不妨碍书面索分，取得分数本身不替代推翻决定的列明理由及优势证据 | 同一参加者已交资格声明，取 §44D½(h) 与 9.11，限证明列举异议实质成立，不将胜诉证明负担设作提交前置条件
theorem scoreVsReview :
    scoreAccess true true false ∧ ¬scoreAccess false true true ∧
    ¬contest false false false false true ∧ ¬contest true false false false false ∧
    contest false false false true true := by decide


abbrev forfeiture (failed exception : Bool) (deposit bid nextBid : Nat) :=
  if failed && !exception then min deposit (nextBid-bid) else 0
--@ 35231 | 投标押金为百分之五，差价上限会削减没收额的精确条件为下家报价不足原价的百分之一百零五 | 总包人确实拒签或不按要求交保证，已有下一适格报价且不低于前价。排除死亡、残疾、重大善意笔误等，押金可精确表示
theorem bidDifference (bid nextBid deposit : Nat)
    (order : bid ≤ nextBid) (amount : 20*deposit = bid) :
    (forfeiture true false deposit bid nextBid < deposit ↔ 20*nextBid < 21*bid) ∧
    forfeiture true true deposit bid nextBid = 0 := by
  simp [forfeiture]
  omega

abbrev suspensionHearing (requested indictment delay : Bool) :=
  requested && !indictment && !delay
abbrev startsIn (trigger action days : Nat) := trigger ≤ action ∧ action ≤ trigger + days
--@ 35232 21896 | §44C 转引 c.29 §29F，停权非基于公诉书且已请求无延期，听证自处分三十日内启动；禁入则自收到请求六十日内举行 | 同一主管权限下分别模拟，禁入请求在收到拟处分后十四日内，排除延期。公诉书排除该听证命令不代表禁止举行
theorem debarmentProcedure :
    suspensionHearing true false false ∧ ¬suspensionHearing true true false ∧
    startsIn 10 40 30 ∧ ¬startsIn 10 41 30 ∧
    startsIn 1 15 14 ∧ startsIn 15 75 60 ∧ ¬startsIn 15 76 60 := by decide

abbrev certificationSteps (preliminary final received appeal : Nat) :=
  startsIn preliminary final 30 ∧ final ≤ received ∧ startsIn received appeal 5
--@ 35233 | 资格终局决定三十工作日自初步决定而非收件起算，申请人五工作日书面申诉则从收到终局决定起算 | 未协定延期，工作日索引，适格申请人向总检察长申诉；与索取初审材料的五日不同
theorem certificationReview (delay : Nat) :
    certificationSteps 0 30 (30+delay) (35+delay) ∧
    (certificationSteps 0 30 30 (35+delay) ↔ delay = 0) := by
  unfold certificationSteps startsIn
  omega

abbrev historicalSubmission (cert update : Bool) := cert && update
abbrev higherPrice (explanation : Bool) (years : Nat) := explanation ∧ 6 ≤ years
abbrev twoBonds (price payment performance : Nat) := payment = price ∧ performance = price
--@ 35237 35233 | 特定历史建筑程序要求资格证书及更新声明，非最低价中选的加价书面理由至少保留六年，付款和履约保证均须全额 | 仅州议会大厦或历史 Suffolk 县法院修缮且主管采用此程序。理由含额外成本正当性，六年自最后付款起算，未认定可任意舍低取高
theorem historicBid :
    ¬historicalSubmission true false ∧ historicalSubmission true true ∧
    ¬higherPrice true 5 ∧ higherPrice true 6 ∧
    ¬twoBonds 100 50 100 ∧ twoBonds 100 100 100 := by decide

abbrev alternateOrder (first second third : Bool) :=
  (second → first) ∧ (third → first ∧ second)
abbrev allowanceBar (requiredSum labor : Bool) := requiredSum && labor
--@ 35239 | 总标三个备选项目只允许按优先序前缀计入；指定投标人统一使用的人工暂定金额不能据此合法化 | 题设优先级已定，项目计入含加减，人工含人工材料。不能由此推断必须采用任何备选
theorem alternates (a b c : Bool) :
    (alternateOrder a b c ↔ (¬b ∧ ¬c) ∨ (a ∧ b)) ∧
    allowanceBar true true := by
  cases a <;> cases b <;> cases c <;> decide

abbrev procurementRef (effective newRef oldRef sameCommon postAwardEquality : Bool) :=
  !postAwardEquality && (sameCommon || if effective then newRef else oldRef)
--@ 35240 | 2025年11月25日第44H条修订，转引替换只在未被共同项吸收、非授标后等同性审查且新旧引用恰一命中时改变文本覆盖 | newRef 为第7C章44–57，oldRef 为第7章38C–38N。其余 §44A–H、c.30 §39M、c.149A 不变且无特别排除，未断言所指实质职责不同
theorem revisionReference (newRef oldRef common equal : Bool) :
    (procurementRef true newRef oldRef common equal ≠
     procurementRef false newRef oldRef common equal) ↔
    ¬equal ∧ ¬common ∧ newRef ≠ oldRef := by
  cases newRef <;> cases oldRef <;> cases common <;> cases equal <;> decide

abbrev aloneInvalid (sameProvision sameApplication : Bool) := sameProvision && sameApplication
--@ 35239 35241 | 假定暂定金额禁令仅就某一适用情形被宣告无效，不能由此删除另一条备选项目规则，也不能及于未涉的其他适用 | 仅检验 §44I 的可分性，剔除单个适用，未声称有此判决或他项一定有效
theorem alternateSeverance :
    aloneInvalid true true ∧ ¬aloneInvalid true false ∧ ¬aloneInvalid false true ∧
    ¬alternateOrder false true false := by decide

abbrev largeAddition (old added estimate : Nat) :=
  old ≤ 10 * added ∧ 100000 < estimate
abbrev energyClear (code director approved : Bool) := code && director && approved
--@ 35244 | 增建恰达原建筑总楼面一成且估价严格超过十万元入新楼支，成本摘要两处都报仍须主管批准 | 适格公共发包机关需初步设计的增建，不涉及独立能源系统更换；禁止招标、授标及许可三环节，非认定其他条件都满足
theorem lifeCycleGate :
    largeAddition 1000 100 100001 ∧ ¬largeAddition 1000 100 100000 ∧
    ¬largeAddition 1000 99 100001 ∧ ¬energyClear true true false ∧
    ¬energyClear true false true ∧ energyClear true true true := by decide

-- Other workplace protections and contribution accounting.
abbrev annualSet (mandatory advisable supplied : Bool) :=
  mandatory && (!advisable || supplied)
abbrev disposal (governor council noValue : Bool) := governor && council && noValue
--@ 35038 35095 | 年报中的必报项目不因主管认为无须附加生活必需品资料而退出；无价值档案的处置还要事先取得州长及委员会授权 | mandatory 为 §14 各转引中另已核实仍须提交的报告均齐备，不判断转引各法现状，不从年报结束推出档案无价值。仅测 §173 权限，其他保存法另查
theorem reportsAndArchives :
    ¬annualSet false false false ∧ annualSet true false false ∧
    ¬annualSet true true false ∧ ¬disposal true false true ∧
    ¬disposal true true false ∧ disposal true true true := by decide

abbrev bellPermission (notice writing form time : Bool) := notice && writing && form && time
--@ 35097 35017 | 通知工人鸣铃在指定方式时段内还要书面指定，蒸汽机械房使用电铃满足联络分支不替代对工人鸣铃的书面指定 | 同厂两种用途分别适用，前者市镇机关指定含大小重量，后者电铃构成有效房间联络，不断言必须使用电铃
theorem bells (written : Bool) :
    (¬roomGap true true false true false false ∧ ¬bellPermission true written true true) ↔
      ¬written := by cases written <;> decide

abbrev barredAppointment (emergency resident regularProtectsOwner : Bool) :=
  emergency && !resident && !regularProtectsOwner
abbrev armedRequest (resident regular armed : Bool) := !resident && !regular && armed
abbrev policeCall (danger regularPolice : Bool) := danger && regularPolice
--@ 35098 35099 | 紧急财产保护中的州外常雇员排除与普通警察求援不同；无武器可排持械求助禁令却不消去特别警察任命限制 | 假设受保护财产属于用工人，专测州外人员，未推论取得任命资格或持械攻击获得正当化
theorem emergencyGuards :
    barredAppointment true false false ∧ ¬armedRequest false false false ∧
    ¬barredAppointment true false true ∧ ¬armedRequest false true true ∧
    armedRequest false false true ∧ policeCall true true := by decide

abbrev emacBps (staff consecutive applicableYear : Nat) :=
  if staff ≤ 5 ∨ consecutive < 12 then 0 else
    if applicableYear = 1 then 12 else if applicableYear = 2 then 24 else 34
abbrev taxableNew (base prior transfer current : Nat) :=
  min current (base-(prior+transfer))
--@ 35125 35463 | 雇主医疗贡献人数五与六分界、连续十二个月门槛和适用首二历年不同，按基点分别为零、十二、二十四及通常三十四 | §189(a)(d) 对接 c.151A §14(b)(1)， 受 c.151A 相应条款约束的新雇主，给定季度人数及适用年序，连续月数为计算日止可记账月份，并非注册经过月份，排除后续变更及其他附加征款
theorem contributionYears :
    emacBps 5 24 2 = 0 ∧ emacBps 6 11 1 = 0 ∧ emacBps 6 12 1 = 12 ∧
    emacBps 6 24 2 = 24 ∧ emacBps 6 36 3 = 34 := by decide

--@ 35125 | 同一自然年计入转出雇主已付报酬将严格减少当笔计费工资当且仅当本笔与转付额均为正、原上限未尽且合计超过上限 | §189(c) 单员工、给定失业税工资基数及合格转移事实，prior 不含转移额，单位同一。只求工资基数差不判实际费额
theorem transferredBase (cap prior transfer now : Nat) :
    taxableNew cap prior transfer now < taxableNew cap prior 0 now ↔
      0 < now ∧ 0 < transfer ∧ prior < cap ∧ cap < prior + transfer + now := by
  unfold taxableNew
  omega


-- A missing numerical table is never replaced by guessed values.
abbrev humidityViolation (control textile permitHigh : Bool) (actual bound : Nat) :=
  control ∧ textile ∧ permitHigh ∧ bound < actual
--@ 35001 34999 34998 35003 | 获准替代湿度测量只能排除前条仪表要求，若另已核定适用上限，允许超限且经监察要求不改仍触发罚款；恰达上限不超 | §110 固定库缺数值表，limit 为外部给定的同条件适用阈值，不提供实际湿度标准。假设管理者控制织纺部门，§112 从其请求后不改，非执法建议
theorem alternateMeter (limit : Nat) :
    ¬instrumentsDue (alternative true false true true) true 0 ∧
    ¬humidityViolation true true true limit limit ∧
    humidityViolation true true true (limit+1) limit ∧
    afterDemand true (decide (humidityViolation true true true (limit+1) limit)) 300 := by
  refine ⟨by decide, ?_, ?_, ?_⟩ <;> simp [humidityViolation, afterDemand]

abbrev inquiryException (statusAsked authorizedAsked : Bool) :=
  statusAsked && authorizedAsked
abbrev stateScreen (knowing listed permit federalAuthorization inquiry : Bool) :=
  knowing && listed && !permit && !federalAuthorization && !inquiry
--@ 35149 | 在列明人员条件已固定时，工作许可与联邦授权是两个单独的文字排除项，仅问公民身份并未覆盖后续合法授权询问 | 仅抽取州法历史文字，对非公民的善意询问按两阶段且授权项完整，未处理证明细节。8 USC §1324a(h)(2) 联邦先占须另核，不据此断言州罚可执行或推荐雇用筛查
theorem statutoryExclusions :
    ¬stateScreen true true true false false ∧ ¬stateScreen true true false true false ∧
    stateScreen true true false false (inquiryException true false) ∧
    ¬stateScreen true true false false (inquiryException true true) := by decide

abbrev emacNumerator (rate previous transfer now : Nat) :=
  rate * taxableNew 15000 previous transfer now
--@ 35125 35463 | 在2015年起的一万五千美元工资基数和通常三十四基点下，单人全年最高五十一美元，首两适用年度满基数分别十八和三十六美元 | 雇主人数、季度、计算日十二个月及年序资格另核，整美元工资，税额以万分之一美元为单位，假设整年同档、无转移、无其他调整或分期舍入
theorem annualMaximum (wages : Nat) :
    emacNumerator 34 0 0 wages ≤ 51*10000 ∧
    (emacNumerator 34 0 0 wages = 51*10000 ↔ 15000 ≤ wages) ∧
    emacNumerator 12 0 0 15000 = 18*10000 ∧ emacNumerator 24 0 0 15000 = 36*10000 := by
  unfold emacNumerator taxableNew
  omega

end MA.Labor54.Labor
#print axioms MA.Labor54.Labor.separateWater
#print axioms MA.Labor54.Labor.chartException
#print axioms MA.Labor54.Labor.gasHour
#print axioms MA.Labor54.Labor.winterRoom
#print axioms MA.Labor54.Labor.lightingStudy
#print axioms MA.Labor54.Labor.lightingControl
#print axioms MA.Labor54.Labor.externalDust
#print axioms MA.Labor54.Labor.wheelScope
#print axioms MA.Labor54.Labor.wheelComplaint
#print axioms MA.Labor54.Labor.laterPenalty
#print axioms MA.Labor54.Labor.steamSignals
#print axioms MA.Labor54.Labor.fireExits
#print axioms MA.Labor54.Labor.guardsOff
#print axioms MA.Labor54.Labor.dateSeam
#print axioms MA.Labor54.Labor.twoOpenings
#print axioms MA.Labor54.Labor.trenchAmbiguity
#print axioms MA.Labor54.Labor.trenchAtFortyEight
#print axioms MA.Labor54.Labor.elevationDevices
#print axioms MA.Labor54.Labor.twoVoltages
#print axioms MA.Labor54.Labor.shuttleChoice
#print axioms MA.Labor54.Labor.railSanitationPaths
#print axioms MA.Labor54.Labor.sanitaryFallback
#print axioms MA.Labor54.Labor.shopThresholds
#print axioms MA.Labor54.Labor.combinedLoad
#print axioms MA.Labor54.Labor.pressInMotion
#print axioms MA.Labor54.Labor.mixtureLabel
#print axioms MA.Labor54.Labor.exemptionNotAutomatic
#print axioms MA.Labor54.Labor.exposureAndSale
#print axioms MA.Labor54.Labor.domesticArticles
#print axioms MA.Labor54.Labor.twoWaitingPeriods
#print axioms MA.Labor54.Labor.deliveryVsWork
#print axioms MA.Labor54.Labor.originalCredentials
#print axioms MA.Labor54.Labor.markedPackage
#print axioms MA.Labor54.Labor.grossWages
#print axioms MA.Labor54.Labor.witnessFee
#print axioms MA.Labor54.Labor.leadZero
#print axioms MA.Labor54.Labor.unavailableAge
#print axioms MA.Labor54.Labor.occupationField
#print axioms MA.Labor54.Labor.beforeEntry
#print axioms MA.Labor54.Labor.loadRange
#print axioms MA.Labor54.Labor.drowningOptions
#print axioms MA.Labor54.Labor.dockEgress
#print axioms MA.Labor54.Labor.canopyDifference
#print axioms MA.Labor54.Labor.railroadSign
#print axioms MA.Labor54.Labor.peoMajority
#print axioms MA.Labor54.Labor.covenantCarveOut
#print axioms MA.Labor54.Labor.licensedControl
#print axioms MA.Labor54.Labor.headcountGap
#print axioms MA.Labor54.Labor.intentionalSplit
#print axioms MA.Labor54.Labor.twoAssessments
#print axioms MA.Labor54.Labor.reliefRoute
#print axioms MA.Labor54.Labor.bondShortfall
#print axioms MA.Labor54.Labor.initialAudit
#print axioms MA.Labor54.Labor.publicListPrivateFiles
#print axioms MA.Labor54.Labor.insurerAttachment
#print axioms MA.Labor54.Labor.insuranceRoles
#print axioms MA.Labor54.Labor.payAmendment
#print axioms MA.Labor54.Labor.pendingBridge
#print axioms MA.Labor54.Labor.receiptAppeal
#print axioms MA.Labor54.Labor.litigationHold
#print axioms MA.Labor54.Labor.proceduralDates
#print axioms MA.Labor54.Labor.disciplineGates
#print axioms MA.Labor54.Labor.unenforceablePromise
#print axioms MA.Labor54.Labor.ratification
#print axioms MA.Labor54.Labor.majorityBoycott
#print axioms MA.Labor54.Labor.protectedPayments
#print axioms MA.Labor54.Labor.mobileAgreement
#print axioms MA.Labor54.Labor.parallelAds
#print axioms MA.Labor54.Labor.protectedMaintenance
#print axioms MA.Labor54.Labor.auxiliaryService
#print axioms MA.Labor54.Labor.sitePreparation
#print axioms MA.Labor54.Labor.benefitsOnce
#print axioms MA.Labor54.Labor.annualSchedule
#print axioms MA.Labor54.Labor.challengeClocks
#print axioms MA.Labor54.Labor.apprenticeCard
#print axioms MA.Labor54.Labor.disjointDurations
#print axioms MA.Labor54.Labor.overlappingOrders
#print axioms MA.Labor54.Labor.citationHistory
#print axioms MA.Labor54.Labor.residenceRatio
#print axioms MA.Labor54.Labor.serviceBenefits
#print axioms MA.Labor54.Labor.earlySuit
#print axioms MA.Labor54.Labor.townDeadlines
#print axioms MA.Labor54.Labor.halfBond
#print axioms MA.Labor54.Labor.bondReliance
#print axioms MA.Labor54.Labor.attribution
#print axioms MA.Labor54.Labor.retainagePerPayment
#print axioms MA.Labor54.Labor.pooledCap
#print axioms MA.Labor54.Labor.cureBeforePayment
#print axioms MA.Labor54.Labor.lateCorrection
#print axioms MA.Labor54.Labor.bilingualNotice
#print axioms MA.Labor54.Labor.containerUse
#print axioms MA.Labor54.Labor.refusalReasons
#print axioms MA.Labor54.Labor.mixtureName
#print axioms MA.Labor54.Labor.minorApprentice
#print axioms MA.Labor54.Labor.continuingEquality
#print axioms MA.Labor54.Labor.twoNineties
#print axioms MA.Labor54.Labor.creditVsAdmission
#print axioms MA.Labor54.Labor.trialBoundary
#print axioms MA.Labor54.Labor.afterProbation
#print axioms MA.Labor54.Labor.twoInterruptions
#print axioms MA.Labor54.Labor.equalityChannel
#print axioms MA.Labor54.Labor.estimateSeam
#print axioms MA.Labor54.Labor.roofSubcontract
#print axioms MA.Labor54.Labor.exactlyTwo
#print axioms MA.Labor54.Labor.electionError
#print axioms MA.Labor54.Labor.shortageCounterexample
#print axioms MA.Labor54.Labor.bondableCapacity
#print axioms MA.Labor54.Labor.projectManagerSeat
#print axioms MA.Labor54.Labor.scoreFrontier
#print axioms MA.Labor54.Labor.categoryMisses
#print axioms MA.Labor54.Labor.twoAdvertisements
#print axioms MA.Labor54.Labor.fourteenDays
#print axioms MA.Labor54.Labor.scoreVsReview
#print axioms MA.Labor54.Labor.bidDifference
#print axioms MA.Labor54.Labor.debarmentProcedure
#print axioms MA.Labor54.Labor.certificationReview
#print axioms MA.Labor54.Labor.historicBid
#print axioms MA.Labor54.Labor.alternates
#print axioms MA.Labor54.Labor.revisionReference
#print axioms MA.Labor54.Labor.alternateSeverance
#print axioms MA.Labor54.Labor.lifeCycleGate
#print axioms MA.Labor54.Labor.reportsAndArchives
#print axioms MA.Labor54.Labor.bells
#print axioms MA.Labor54.Labor.emergencyGuards
#print axioms MA.Labor54.Labor.contributionYears
#print axioms MA.Labor54.Labor.transferredBase
#print axioms MA.Labor54.Labor.alternateMeter
#print axioms MA.Labor54.Labor.statutoryExclusions
#print axioms MA.Labor54.Labor.annualMaximum
