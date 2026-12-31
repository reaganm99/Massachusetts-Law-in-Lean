import Std
namespace MA.Offices70.Offices
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter2/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleI/Chapter3/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter10/Section56A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter12A/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter15C/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter18B/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19B/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19B/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23/Section9S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23A/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23J/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter23K/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter25/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16G1~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter29/Section2FFFF
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIII/Chapter30A/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62C/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter62F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter64A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleV/Chapter33/Section19A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVI/Chapter34/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter39/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40G/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40H/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40J/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter40M/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter44B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXI/Chapter67/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90/Section35D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section20A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter128/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section14C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section26A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section26B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section31A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section33A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section33B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section33C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section33D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section36G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section40A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter129/Section44A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section58
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section78
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter131/Section80A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section5A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIX/Chapter132B/Section6H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter108A/Section44
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110A/Section415
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter110G/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter93/Section42G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94C/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter98/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111/Section25N%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111D/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111F/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111L/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter111M/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12DD
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVI/Chapter112/Section12J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section143
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVIII/Chapter127/Section39H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section121
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section121A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section121B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section121C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section121D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section126
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section128
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section128A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section128B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section129C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section129D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section130%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131F%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXX/Chapter140/Section131S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXI/Chapter150F/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter159/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section193
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter160/Section206
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter174A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section193V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175/Section230
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter175A/Section5C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176V/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter176W/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXXII/Chapter180A/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter185/Section117
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter200A/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleI/Chapter214/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter266/Section119
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartIV/TitleI/Chapter272/Section62


--@ 18588 | 同号两次增订若仅保留末段，名称都保留时仍会漏掉小学气象教育用途 | 2014 c.206和208并存，fixed指前一指定仍正确；不推出指定学校或节次
theorem conflictingKey (fixed education volleyball : Bool) :
    (volleyball = true ∧ fixed = true ∧
     ¬ (fixed = true ∧ education = true ∧ volleyball = true)) ↔
    (fixed,education,volleyball) = (true,false,true) := by grind

--@ 18605 | 众院牧师按众院规则委员会定额给付，另以异额上限截断恰在限额不足时短付 | 固定委员会已定额、别无减付依据；截断为测试
theorem houseStipend (fixed cap : Nat) :
    min fixed cap < fixed ↔ cap < fixed := by omega

--@ 22209 24270 | 州与县两封公函按同纸裁切，至少一封适用可行性条件时宽长同时锁定 | 单位半英寸，仅尺寸，分别判定可行；不推不合规格函件无效
theorem officialPaper (stateOk countyOk : Bool) (width length : Nat) :
    ((stateOk = true → width = 17 ∧ length = 22) ∧
     (countyOk = true → width = 17 ∧ length = 22)) ↔
    (stateOk = false ∧ countyOk = false) ∨ (width = 17 ∧ length = 22) := by grind

--@ 26712 24524 | 宗教社团会议主持人有权命人带离的分支比有权命自行退席多了一步 | 固定已经警告，disorder 指仍扰乱，须已令退席且未照办；不推必须拘禁
theorem societyWithdrawal (disorder ordered left : Bool) :
    ((disorder = true ∧ ordered = true ∧ left = false) ≠ (disorder = true)) ↔
      disorder = true ∧ (ordered = false ∨ left = true) := by grind

--@ 18843 24842 24870 20357 21324 | 三个主体仅凭不受宿主控制即拒绝经济绩效报送，会遗漏下一年度计划与上年度评估中的缺项；两项汇总公开、提交各有期限 | 三者均适用明确双转引且经确定列报，已有拨款与机构。比较各自报告是否兼含计划和评估，以12月相对日计主任公开及厅长提交时间，不套给下级
theorem performanceReports (council mtdc park : Bool) (posted sent : Nat) :
    ¬ ((council && mtdc && park) = true ∧ posted ≤ 31 ∧ sent ≤ 31) ↔
      council = false ∨ mtdc = false ∨ park = false ∨ max posted sent > 31 := by grind

--@ 24865 21325 | CEDAC转入住房厅的一般指导不能单凭隶属关系推出监督或控制；一般指导与禁止越权可以并行 | 特别授权范围按行为分别判断，固定§16G½(c)列明机构；不就特别授权是否存在下事实判断
theorem guidance (guide supervise control allowSupervision allowControl : Bool) :
    (guide = true ∧ (supervise = true → allowSupervision = true) ∧
      (control = true → allowControl = true)) ↔
    guide = true ∧ ¬ ((supervise = true ∧ allowSupervision = false) ∨
      (control = true ∧ allowControl = false)) := by grind

--@ 24868 19001 | 技术园公司受监察长法约束，未支出公款也不能据此排除涉及采购的监督 | 仅§7防查浪费滥用欺诈职责范围，采购含物资服务工程
theorem procurementOversight (funds goods services construction : Bool) :
    (funds = true ∨ goods = true ∨ services = true ∨ construction = true) ∧ funds = false ↔
    funds = false ∧ ¬ (goods = false ∧ services = false ∧ construction = false) := by grind

--@ 24917 24909 39738 39739 | 满五公共实体依法组团且获证，普通保险法的排除不能取代第176V章明确纳入；集团风险框架也须适用于本体 | 固定均依法组建且获批、非政府机构工具本身、无豁免。比较按§1一般排除而漏审与依§17、176V实际审框架
theorem publicPool (members : Nat) (own member framework covers : Bool) :
    (5 ≤ members ∧ ¬ (5 ≤ members ∧
      (own = true ∨ (member = true ∧ framework = true ∧ covers = true)))) ↔
    4 < members ∧ own = false ∧
      (member = false ∨ framework = false ∨ covers = false) := by grind

--@ 38697 39747 39748 | 第175章单体承保人年度治理披露可就相同资料转引，但不能把免重复当免整份报告 | 固定非政府、无集团、6月申报，其他签署与递送齐备；仅检一项信息，assumed指已交基本相同资料
theorem governance (day : Nat) (assumed repeatInfo cite : Bool) :
    ((1 ≤ day ∧ day ≤ 1 ∧ (repeatInfo = true ∨ (assumed = true ∧ cite = true))) ∧ repeatInfo = false) ↔
    day = 1 ∧ assumed = true ∧ cite = true ∧ repeatInfo = false := by grind


--@ 28589 28590 | 依§31有效命令而生的§31A义务另有罚幅，两条幅度差只在300美元以上至500美元 | 固定有广告听证和批准且已公告的指定地区玉米螟令，分别假设违反§31命令、违反§31A且无适用延后或替代许可；不推并罚
theorem dependentOrder (fine : Nat) :
    ((25 ≤ fine ∧ fine ≤ 500) ∧ ¬ (25 ≤ fine ∧ fine ≤ 300)) ↔
    301 ≤ fine ∧ fine ≤ 500 := by omega

--@ 28589 28590 | 主管机关有权作成地区令不等于占有人当年已经负担12月1日期限义务 | 固定本年种植且土地占有、机关所需查明及其他条件齐备；有效令必经公告听证及批准，relief仅指覆盖本义务的许可
theorem fieldDeadline (hearing approval effective relief : Bool)
    (valid : effective = true → hearing = true ∧ approval = true) :
    ((hearing = true ∧ approval = true) ∧ ¬ (effective = true ∧ relief = false)) ↔
    (effective = false ∧ hearing = true ∧ approval = true) ∨ (effective = true ∧ relief = true) := by grind

--@ 28592 28593 | 发现法列巢脾问题即有告知责任，不能从告知倒推饲养人明知；法定损失补偿按群 | 固定维持第一句所列状态，排除另有违法，损失为检查方处置的蜂群数；未另估其他财产
theorem apiaryRights (discovered aware : Bool) (lost : Nat) :
    ((discovered = true ∧ ¬ (aware = true)) ∧ 2 * lost ≥ 10) ↔
    (discovered && !aware) = true ∧ 5 ≤ lost := by grind

def feeFloor (n : Nat) : Nat := if n ≤ 5 then 0 else if n ≤ 20 then 500 else 25 * n

--@ 28594 | 单次进口按件数计费的下限与年度上限可同时满足的精确条件 | 固定依法设费获批、非蜂王；超过20按全批计，分为单位，曾收不超250美元。本式比较字面上下限，不裁相抵时优先
theorem apiaryCaps (charged n : Nat) (h : charged ≤ 25000) :
    (∃ cost : Nat, feeFloor n ≤ cost ∧ charged + cost ≤ 25000 ∧ (n ≤ 5 → cost = 0)) ↔
    n ≤ 5 ∨ (6 ≤ n ∧ n ≤ 20 ∧ charged ≤ 24500) ∨ (20 < n ∧ charged + 25 * n ≤ 25000) := by
  unfold feeFloor
  constructor
  · rintro ⟨cost, hc, hb, _⟩
    split at hc <;> try split at hc
    all_goals omega
  · intro hp
    refine ⟨if n ≤ 5 then 0 else if n ≤ 20 then 500 else 25 * n, Nat.le_refl _, ?_, ?_⟩
    · split <;> try split
      all_goals omega
    · intro h5
      simp [h5]

--@ 28594 | 同总数分两次进口的最低额可以改变，年度上限也不能由逐批检验保证 | 分别六件一次及三件两次，另比较一次六件叠加全年既收246美元；无反拆分结论
theorem separateEntries :
    feeFloor 6 = 500 ∧ feeFloor 3 + feeFloor 3 = 0 ∧ 24600 + feeFloor 6 > 25000 := by decide

--@ 28668 | 适时为法定目的进入私人场所，所有人或承租人之一同意即可满足所列同意门 | 固定主管本人或授权代理，任一方授权有效且无撤销或其他争议；合取为误码
theorem privateEntry (owner tenant timely : Bool) :
    ((timely = true ∧ (owner = true ∨ tenant = true)) ∧
     ¬ (timely = true ∧ owner = true ∧ tenant = true)) ↔
    timely = true ∧ owner ≠ tenant := by grind

--@ 28735 28740 | §11无初付后查非病须估价补付，金额严格高于§14的可付上限 | 比较两案同正估值：甲已§11处置后查清未患所指疾病且非口蹄疫，乙§14适用、有预算无联邦分摊，排除其他拒付由
theorem reappraisal (value optional : Nat) (hp : 0 < value) (cap : 2*optional ≤ value) :
    optional < value ∧ value - optional ≥ optional := by omega

--@ 28739 28740 | 有联邦拨款时§13A明确扣残值，§14字面未列该扣项；两上限分离恰在残值为正且联邦额加残值过半 | 固定两案均已下令估价，有联邦拨款且联邦额等同实付，合计不超全价；以两倍金额避免取整，州款均为可付上限
theorem salvage (value federal residual : Nat) (h : federal + residual ≤ value) :
    min value (2 * (value - federal - residual)) < min value (2 * (value - federal)) ↔
    0 < residual ∧ value < 2 * (federal + residual) := by omega

--@ 28741 28742 | §14A规则生效的双批准与§14B个案撤证的农业主管批准不可通用 | 固定已提交规则和已认定违规的持证人；仅核各自必要批准，非当然生效或必须撤证
theorem approvingBody (governor council agriculture : Bool) :
    ((governor = true ∧ council = true) ∧ ¬ (agriculture = true)) ∨
    (agriculture = true ∧ ¬ (governor = true ∧ council = true)) ↔
    (governor && council) ≠ agriculture := by grind

--@ 28743 | 特定牲畜补偿的品种差价在公平市价超过80美元后才出现，联邦抵减可再次消除 | 两案同估价同联邦额，已确认无主观排除、有拨款；按法定基数减联邦额并以零封底，金额二倍美元
theorem breedDifference (value federal : Nat) :
    min value 100 - 2 * federal > min value 80 - 2 * federal ↔
    80 < value ∧ 2 * federal < value ∧ federal < 50 := by omega

--@ 28750 28752 28753 | 通常例检后书证须交付并存副本，怀疑路径的文书接收者比无病路径多一类 | 固定本镇普通牛只已查、无批发屠宰例外，查验结论互斥；同一签署且合式文件，比较所有人或管理人与其他利害人
theorem inspectionNotice (cleared ownerOrKeeper otherInterest copy : Bool) :
    (copy = true ∧ (if cleared then ownerOrKeeper = true else ownerOrKeeper = true ∨ otherInterest = true)) ∧
    ownerOrKeeper = false ↔
    cleared = false ∧ copy = true ∧ otherInterest = true ∧ ownerOrKeeper = false := by grind

--@ 28750 | 本镇例查与另受指令立即查的范围并不相同 | 非批发屠宰与许可事务，检验权限内家畜；ordinary指牛羊猪，另类以知悉或有理由怀疑为条件
theorem inspectorDuties (ordinary suspect directed : Bool) :
    ((ordinary = true ∨ (ordinary = false ∧ suspect = true) ∨ directed = true) ∧
      ¬ (ordinary = true ∨ suspect = true)) ↔
    (ordinary,suspect,directed) = (false,false,true) := by grind

--@ 28753 28764 | §21十日最低期与§29费用转由州负担的超过十日严格不同 | 固定原处、疑患、§21、禁售作食品且非抓咬案，仅此费用；不决定是否解除
theorem tenthDay (days : Nat) :
    ((10 ≤ days) ∧ ¬ (10 < days)) ↔ days = 10 := by omega

--@ 28762 28764 | 外来动物§27所有人或收货人费用文字与§29异地由州负担可能指向不同主体 | 假设依§27扣留且安全需要、同一笔费用且仅一方全付；抓咬时不测试州付，只测两条同时按字面读的重合区，不判断特别法优先
theorem importCost (seized offPremises injury : Bool) :
    (∃ statePays : Bool,
       (seized = true → statePays = false) ∧
       (offPremises = true ∧ injury = false → statePays = true)) ↔
    seized = false ∨ offPremises = false ∨ injury = true := by
  constructor
  · rintro ⟨payer, a, b⟩
    grind
  · intro _
    exact ⟨!seized, by grind⟩


--@ 28763 28777 | 一般报告送主管或属地检查员，特定知情人另欠向畜主或管理人报告；仅报官时仍可能遗漏通知 | 固定两条事实均齐备、通知即时书面且事项完整，政府收件人与私人收件人分离
theorem twoRecipients (head inspector owner keeper : Bool) :
    ((head = true ∨ inspector = true) ∧ ¬ ((head = true ∨ inspector = true) ∧
      (owner = true ∨ keeper = true))) ↔
    (head || inspector) = true ∧ (owner || keeper) = false := by grind

--@ 28753 28766 | 主管解除后三十日内检查员再命受限，与§21疑似即令的一般义务在特定输入相交 | 次日起按整数日，限定同只动物、检查员重新产生法定怀疑；检验不取上级令即签发与禁令是否可兼容
theorem renewedOrder (day : Nat) (suspected directed : Bool) (afterRelease : 1 ≤ day) :
    (∃ issued : Bool, (suspected = true → issued = true) ∧
       (day ≤ 30 ∧ directed = false → issued = false)) ↔
    suspected = false ∨ ¬ (1 ≤ day ∧ day < 31) ∨ directed = true := by
  constructor
  · rintro ⟨v, h1, h2⟩
    grind
  · intro h
    exact ⟨suspected, by grind⟩

--@ 28760 28761 28768 | 三种独立处罚条款的罚幅交集，首项上界固定，后两项初犯与再犯共同改变区间 | 三案分别已认定成立，§31A排除公共承运人及其雇员代理，后两案同一再犯状态，正整美元，仅比较可选数额
theorem overlappingFines (repeatOffense : Bool) (fine : Nat) (pos : 0 < fine) :
    (fine ≤ 200 ∧
    (if repeatOffense then 50 ≤ fine ∧ fine ≤ 200 else fine ≤ 100) ∧
    (if repeatOffense then 50 ≤ fine ∧ fine ≤ 500 else 25 ≤ fine ∧ fine ≤ 100)) ↔
    (if repeatOffense then 50 else 25) ≤ fine ∧ fine ≤ (if repeatOffense then 200 else 100) := by
  cases repeatOffense <;> simp <;> omega

--@ 28769 28770 | 不收服务费与财产补偿分离，公民身份不能补足既往持有期且无准入替代时的缺口 | 依法检查完成、畜主即申请人、其余补偿条件满足且无特例，approved指经核准检测入群
theorem compensationEntry (citizen approved : Bool) (days : Nat) :
    ((citizen = true ∧ ¬ (days ≥ 60 ∨ approved = true)) ∨
     (citizen = false ∧ (days ≥ 60 ∨ approved = true))) ↔
    citizen ≠ decide (60 ≤ days ∨ approved = true) := by grind

--@ 28770 28784 | 两条均按差额三分之二计算，普通级别两补偿额恰在差额超过225美元后分开 | 两个独立合格索赔，法列持有期或替代条件已满足且无拒付事由、无联邦付款，30日内；金额放大三倍，无取整假设
theorem twoThirds (loss : Nat) :
    (min (2 * loss) 600 = min (2 * loss) 450 ↔ loss ≤ 225) ∧
    (min (2 * loss) 600 - min (2 * loss) 450 = 150 ↔ 300 ≤ loss) := by omega

--@ 28770 28775 | 有合理规章不合规足以排除赔偿，条末拒绝遵守的罚款门槛不能简单换成任何不合规 | 已认定适用§34的拒绝必属未遵守，其他§33要件齐备，不把罚款强加给过失
theorem barWithoutFine (failed refused : Bool) (h : refused = true → failed = true) :
    ((failed = false → ¬ (refused = true)) ∧
     ((failed ≠ false ∧ ¬ (refused = true)) ↔ (failed,refused) = (true,false))) := by grind

--@ 28771 28776 | 仅选罚金时两罪的共同上限都是百元，§35另有20美元下限，§33A单独另有短期监禁 | 不推罚金与拘禁可并处；两个分别成立的案件，正整数额
theorem differentSentences (fine jailDays : Nat) (taken : 0 < fine ∨ 0 < jailDays) :
    (((0 < fine ∧ fine ≤ 100 ∧ jailDays = 0) ∨
      (fine = 0 ∧ jailDays ≤ 30)) ∧ ¬ (20 ≤ fine ∧ fine ≤ 100 ∧ jailDays = 0)) ↔
    (fine = 0 ∧ 0 < jailDays ∧ jailDays ≤ 30) ∨ (0 < fine ∧ fine < 20 ∧ jailDays = 0) := by omega

def petitionGate (signers owners stock total : Nat) : Prop :=
  4 * signers ≥ 3 * owners ∨ 20 * stock ≥ 17 * total

--@ 28772 28773 | 两条地方申请的双轨门槛中，若人人等额持有，则头数轨完全不改变申请结果 | 市镇、永久饲养、业主互异且每人五头，头数85%按下限；不推必须宣布，本例亦不把县纳入§33B
theorem equalHerds (owners signers : Nat) :
    petitionGate signers owners (5*signers) (5*owners) ↔ 4*signers ≥ 3*owners := by
  unfold petitionGate
  omega

--@ 28772 28773 | 四名业主两种分配下逐人单独申请均不足，两名指定业主联署却只有一种达到门槛 | 两个20头市镇，分别16、2、1、1和15、3、1、1；比较第一第三联署，此对联署在85%精确读法下也成立
theorem jointPetition :
    (∀ stock : Nat, stock ≤ 16 → ¬ petitionGate 1 4 stock 20) ∧
    petitionGate 2 4 (16+1) 20 ∧ ¬ petitionGate 2 4 (15+1) 20 ∧
    (∀ stock : Nat, petitionGate 3 4 stock 20) := by
  unfold petitionGate
  constructor
  · intro stock ht
    omega
  · refine ⟨by decide, by decide, ?_⟩
    intro stock
    omega

--@ 28772 28773 | 两个地方申请条文的单一县域差别和85%恰等解释的额外缺口 | 比较单独市镇或单独县申请，§33B另有全州分支不在此，§33C仅测提出申请足以进入裁量；头数下限为主读法
theorem countyPetition (signers owners stock total : Nat) (county : Bool) :
    (petitionGate signers owners stock total ∧
      ¬ (county = false ∧ (4*signers ≥ 3*owners ∨ 20*stock = 17*total))) ↔
    (county = true ∧ petitionGate signers owners stock total) ∨
    (county = false ∧ 4*signers < 3*owners ∧ 20*stock > 17*total) := by
  unfold petitionGate
  cases county <;> simp <;> omega

--@ 28774 | 历史过渡中1958年元旦起的强制职责与1960年前暂留许可曾有两年交叠 | 仅按历年比较法定时态，固定审批及分类前提，不外推今天执行方式
theorem historicalOverlap (year : Nat) :
    (¬ (year < 1958) ∧ year < 1960) ↔ year = 1958 ∨ year = 1959 := by omega

--@ 28779 28786 | 每头200美元特别罚额与每项500美元的行政罚上限各自适用，同一行动行政上限在超过50头时反较小 | 同批分别计算，假设每头正好一个合格违法且均行使拆分裁量，不逐日再拆，不推两罚合并
theorem penaltyCross (animals : Nat) :
    (min (500 * animals) 10000 < 200 * animals ↔ animals > 50) ∧
    (min (500 * animals) 10000 = 200 * animals ↔ animals = 0 ∨ animals = 50) := by omega

--@ 28781 28782 28783 | 年轻已接种牛的§36D证明门与另两条超过5月龄权限的适用域可重叠 | 逐项核证明、雌性繁育及合法指定人员门槛，月龄为整月时点；§36E测监管对象范围，不推有证可被禁或获放行
theorem independentImportPowers (age : Nat) (cert breeding officer : Bool) :
    ((age ≤ 18 ∧ cert = true) ∧ (5 < age ∧ breeding = true) ∧ (5 < age ∧ officer = true)) ↔
    6 ≤ age ∧ age ≤ 18 ∧ (cert && breeding && officer) = true := by grind

--@ 28786 | 持续拒交法定记录的吊证与执法令上诉中仍生效，除非法院另命 | 固定两项均已依法作出且正在上诉，允许法院按对象分别裁定
theorem interimEffect (stayLicense stayOrder : Bool) :
    (¬ (stayLicense = true) ∧ ¬ (stayOrder = true)) ∨
    (stayLicense = true ∧ stayOrder = true) ↔ stayLicense = stayOrder := by grind

--@ 28803 | 马匹赠与或出售均须移转许可，批准接收方不能替代移转许可 | 只验法律授权，固定§44A阳性个案、转让意向，排除其余处置路线；不涉及实际处理
theorem horseTransfer (sale gift permit destination : Bool) :
    ((sale = true ∨ gift = true) ∧ destination = true ∧
     ¬ ((sale = true ∨ gift = true) ∧ permit = true ∧ destination = true)) ↔
    (sale || gift) = true ∧ (permit,destination) = (false,true) := by grind


--@ 28970 29054 | §21A与§80A同有再犯终身禁证但类别不同；一次违规的有期拘禁上界相差六个月 | 仅各条本身，§21A狩猎及训犬、§80A捕兽及问题动物控制，固定法律认定、无豁免；不把连续日计罪直接当终身再犯
theorem credentialConsequences (secondTrack secondTrap : Bool) (months : Nat) :
    ((secondTrack = true ∧ secondTrap = false) ∨
      (secondTrack = false ∧ secondTrap = true) ↔ secondTrack ≠ secondTrap) ∧
    (months ≤ 12 ∧ ¬ (months ≤ 6) ↔ 7 ≤ months ∧ months ≤ 12) := by grind

--@ 29053 | 二人以上合伙不当然共用登记，须申请并声明同意，且登记两年期限与收费年度不同 | 既有有效登记、全员意愿声明、未暂停或撤销，固定合伙属实；years为自发证经过的完整年数
theorem partnershipCertificate (members years : Nat) (request statement : Bool) :
    ((2 ≤ members ∧ request = true ∧ statement = true ∧ years < 2) ∧
      ¬ (years = 0)) ↔
    members > 1 ∧ years = 1 ∧ (request && statement) = true := by grind

--@ 29037 | 同一违法定罪中器具须没收，交通工具可扣押，不能把两项措施都当作必须或都当作任意 | 固定两物均供该行为使用，裁量程序具备，讨论本条可行措施组合
theorem consequences (equipment vehicle : Bool) :
    (equipment = true ∧ (vehicle = true ∨ vehicle = false)) ↔
    (equipment,vehicle) = (true,true) ∨ (equipment,vehicle) = (true,false) := by grind

--@ 29035 29036 29050 | §78两项共同保留同时缩减§66、§67适用范围；删保留条只有在本来命中至少一个前置禁项时才改变结果 | 原始两个禁项为各自已满足时间地点和其他条件的独立判断；保护财产已符合§37，运输限列举范围，不推其他法许可
theorem savedActivities (raw66 raw67 protection transit : Bool) :
    let saved := protection || transit
    ((raw66 && !saved, raw67 && !saved) ≠ (raw66,raw67)) ↔
      saved = true ∧ (raw66 = true ∨ raw67 = true) := by grind

--@ 29022 29031 | 占用他人地与接到执法展示要求的判定主体不同，住所占有人同意不消灭展示分支 | 固定他人土地、在规定距离内、使用中住宅、合格车辆中持有法定对象、无本人产权或占用；区别住宅授权与所在地占用
theorem inspectionRequest (owner occupant demand : Bool) :
    ((owner = true ∨ occupant = true) ∧ demand = true) ↔
    (owner = true ∧ demand = true) ∨ (owner = false ∧ occupant = true ∧ demand = true) := by grind

--@ 29005 28668 | §43责任推定有物种排除，且§8A项下啮齿类控制另不适用§43；排除本身不证明合法 | 固定仅§43末句所列持有事实，非持证政府工作人员；pest为末句排除，official限§8A适用行为且假设同一行为
theorem evidentiaryExclusion (pest official : Bool) :
    ((pest = false ∧ official = false) ≠ (pest = false)) ↔
    official = true ∧ pest = false := by grind

--@ 29207 | 年报须送两院书记及联合委员会；恰有两处收件从不能满足全体递送 | 假设内容齐备，按独立法定收件单位计，非邮件份数
theorem reportRecipients (house senate joint : Nat)
    (h : house ≤ 1) (s : senate ≤ 1) (j : joint ≤ 1) :
    (house = 1 ∧ senate = 1 ∧ joint = 1) ↔ 3 ≤ house + senate + joint := by omega

--@ 29208 29209 | 限制使用产品的分销与使用资格须分别过关，获适当直接监督不替代遵守许可条款 | 固定同一有能力人员与同次适格监督、已登记，使用者亦受从业许可约束，其他条件满足；只查两条指定门槛
theorem distinctCredentials (qualified oversight respects : Bool) :
    ((qualified = true ∨ oversight = true) ∧
      ¬ ((qualified = true ∨ oversight = true) ∧ respects = true)) ↔
    (qualified || oversight) = true ∧ respects = false := by grind

--@ 29214 29215 29216 | 学校室内名单外与室外未过四门的申请均有紧急豁免申请路径，通常可用也可能因不足两天而可申请 | 2001年11月起，固定校方已作紧急认定，室外审查按各项累计，未取得其他豁免；仅可申请，非当然获批
theorem emergencyRequest (inside eligibleIndoor plan safe inert purposeOk : Bool) (elapsed : Nat) :
    let ordinary := if inside then eligibleIndoor else plan && safe && inert && purposeOk
    ((ordinary = false ∨ elapsed < 2) ∧ ¬ (ordinary = false)) ↔
      elapsed ≤ 1 ∧ ((inside = true ∧ eligibleIndoor = true) ∨
       (inside = false ∧ plan = true ∧ safe = true ∧ inert = true ∧ purposeOk = true)) := by grind

--@ 29215 | 学校室外纯美观用途的市镇放行只改变目的门；计划、致癌风险和惰性成分门任一不合格时最终判定不变 | 依通常合取读法，非紧急、无其他例外，比较同一美观用途从未准到准许
theorem aestheticException (plan safe inert : Bool) :
    ((plan && safe && inert && false) = (plan && safe && inert && true)) ↔
    plan = false ∨ safe = false ∨ inert = false := by grind

--@ 28571 44196 | 两项环境禁令对科研的明文例外不同，§119特定公共研究且有防治目的仍不免知情规避检疫这一独立支 | 分别固定各条客体和明知门所对应的两类行为，非同一物，研究限为州或联邦农业部进行；§20A仅指本条未设相同例外，evasion单列明知
theorem separateExceptions (knowing research purpose evasion : Bool) :
    ((knowing = true ∧ ¬ (research = true ∧ purpose = true) ∨ evasion = true) ≠
      (knowing = true)) ↔
    (knowing = true ∧ research = true ∧ purpose = true ∧ evasion = false) ∨
    (knowing = false ∧ evasion = true) := by grind


--@ 20538 | 2032年7月31日两项改文若如期生效，双认证变单认证只扩大投资已认证而税务未认证的一类 | 仅比较第23J章定义的两段文本，投资与税务分别作为认证内容判断；不预言将来立法或实际存在孤立证书
theorem offshoreDate (date : Nat) (investment credit : Bool) :
    let pre := investment && credit
    let currentText := if 20320731 ≤ date then investment else pre
    (pre ≠ currentText) ↔
    date ≥ 20320731 ∧ investment = true ∧ credit = false := by
  dsimp
  split <;> grind

--@ 23355 | 建材商法定主营门槛恰好一半也算，但不赋予原本没有的机械留置权申报资格 | 已满足营业种类与改善不动产用途，销售总量为正，向建筑承包人和其余人两类穷尽；只判本章定义
theorem materialThreshold (contractor other : Nat) (lien : Bool) :
    ((contractor + other > 0 ∧ 2 * contractor ≥ contractor + other ∧ lien = true) ∧
     ¬ (2 * contractor > contractor + other)) ↔
    contractor = other ∧ contractor > 0 ∧ lien = true := by grind

--@ 23708 | 历史燃油分销商自选路径把两个地点合计仓容代替单点会扩大资格，当且仅当两地各低于下限、合计达到且转售比例仍过门 | 仅2009至2017税年标注文本定义第2项，固定合资格交易及两常用麻州地点，无政府买方且总量正，排除第1项
theorem aggregateStorage (one two resale sales : Nat) :
    ((25000 ≤ one + two ∧ 4*resale ≥ 3*sales) ∧
     ¬ (25000 ≤ max one two ∧ 4*resale ≥ 3*sales)) ↔
    one < 25000 ∧ two < 25000 ∧ 25000 ≤ one + two ∧ 3*sales ≤ 4*resale := by omega

--@ 31174 | 烟草托管机构十亿资产达标仍可因恰好一成股权而失格 | 固定其他托管条件、无控制和共同控制或其他关联；股权以基点，金额美元
theorem escrowAffiliation (assets basis : Nat) :
    ((assets ≥ 1000000000 ∧ ¬ (basis ≥ 1000)) ≠
      (assets ≥ 1000000000 ∧ ¬ (basis > 1000))) ↔
      assets ≥ 1000000000 ∧ basis = 1000 := by grind

--@ 31312 | 住宅场所获政府资助仍可能不属公众可用站，超过四户也未必属于 | 仅住宅，资助含预期，已指定开放并确可进入；exclusive包括雇员或住户专用
theorem fundedStation (units : Nat) (received expects exclusive : Bool) :
    ((received = true ∨ expects = true) ∧
     ¬ ((received = true ∨ expects = true) ∧ ¬ (units ≤ 4 ∨ exclusive = true))) ↔
    (received || expects) = true ∧ (units < 5 ∨ exclusive = true) := by grind

--@ 31312 | 两处独立住宅充电站按各址户数豁免，用总户数会错纳原应豁免的站 | 固定分别安装于不同单一住宅地产，同属一运营者且无特别规定；仅§59(c)规章适用
theorem separateSites (a b : Nat) :
    ((a ≤ 4 ∨ b ≤ 4) ∧ ¬ (a + b ≤ 4)) ↔ min a b ≤ 4 ∧ 5 ≤ a + b := by omega

--@ 19433 19498 19445 19509 | 同名department须按章解析，合并统计能漏掉由错误机关负责的法定服务 | 仅第18章营养援助和第18B章收养服务，责任机关必须承担本章职责；比较排他分配模型，不否认可协作
theorem distinctDepartments (foodByDTA adoptionByDTA : Bool) :
    ((foodByDTA ≠ adoptionByDTA) ∧ ¬ (foodByDTA = true ∧ adoptionByDTA = false)) ↔
      foodByDTA = false ∧ adoptionByDTA = true := by grind

--@ 19539 19550 19614 19620 | 两厅各依本章必要性判断取得制定权限，一厅判断不能替代另一厅 | 精神健康和发展服务两厅分别由各自主管合法行事，各已有本章规则；只验权限并存，不验制定程序
theorem parallelPowers (mental needDevelopment : Bool) :
    ((mental,needDevelopment) ≠ (mental || needDevelopment, mental || needDevelopment)) ↔
    mental ≠ needDevelopment := by grind

--@ 25723 33784 35423 40792 | 税务与财务长的授权并未逐字附加制定义务，惩教与网约车两处有明确强制动词 | 四个不同的规则制定决定；固定均为法条目标范围内必要或适当规则，财务长仅按§13A本节，未引其他制定义务
theorem rulemakingModalities (revenue treasury corrections drivers : Bool) :
    ((corrections = true ∧ drivers = true) ∧
     ¬ (revenue = true ∧ treasury = true ∧ corrections = true ∧ drivers = true)) ↔
    (corrections && drivers) = true ∧ (revenue && treasury) = false := by grind

--@ 28011 28012 28013 28014 | 批准机场的近端坡度限制比通常限高单独更严时，拒绝许可后仍须及时书面要求听证 | 固定新建、属批准机场进近矩形、非洛根且无另订进近规章，建筑高于地面30英尺，无既有物或增建保留；水平距离与跑道相对高度为整英尺，拒绝已认证邮件通知，日从有效通知起
theorem approachHearing (distance height days : Nat) :
    (((height > 150 ∨ (distance ≤ 3000 ∧ 20*height > distance)) ∧
       ¬ (height > 150)) ∧ days ≤ 20) ↔
      height ≤ 150 ∧ distance < 20*height ∧ days ≤ 20 := by omega

--@ 28233 28237 | 交通告票并不触发本条指明的宪法令状要求，也不当然取代登记官既有职权 | 只考查本章告票及第90章既有职权，非一概免司法程序，未引其他法变更
theorem savedRegistrar (existing : Bool) :
    let preserved := (false,existing)
    let erased := (false,false)
    (preserved ≠ erased) ↔ existing = true := by grind

--@ 30069 41741 | 合伙法保留的公司股份追及条款同时含组织法与所在地门，额外要求债权人且债务之诉会误排 | 固定追及股份或权益，qualified指按州或美国法组织，地点分位于本州与设总办事处；§44按不影响读
theorem creditorStatus (qualified located office creditor debt : Bool) :
    let sectionSeven := qualified = true ∧ (located = true ∨ office = true)
    (sectionSeven ∧ ¬ (sectionSeven ∧ creditor = true ∧ debt = true)) ↔
    (qualified && (located || office)) = true ∧
    (creditor = false ∨ debt = false) := by grind

--@ 36605 36818 36835 | 州内轮船快递新申请人的部门推荐及书面赔偿承诺，不能代替个人季票的伤亡权利放免 | 固定州内地方业务且仅按类推适用的§206新申请人，无单独快递信使身份；推荐已听证，季票价格取可比同类
theorem steamboatTickets (recommend indemnity release : Bool) (quote passenger : Nat) :
    ((recommend = true ∧ indemnity = true) ∧
      ¬ (recommend = true ∧ indemnity = true ∧ release = true ∧ quote ≤ passenger)) ↔
    (recommend && indemnity) = true ∧ (release = false ∨ passenger < quote) := by grind

--@ 39872 | 机构基金法对联邦电子签名法的取代不及消费者同意款，也未授权电子发送§7003(b)特殊通知 | 比较消费者电子记录有明确同意且未撤回的必要门与本条无送达授权，其他授权和联邦其余必要条件不在结论内
theorem federalCarveout (affirmative withdrawn protectedNotice : Bool) :
    ((affirmative = true ∧ withdrawn = false) ∧
      ¬ (affirmative = true ∧ withdrawn = false ∧ protectedNotice = false)) ↔
    (affirmative,withdrawn,protectedNotice) = (true,false,true) := by grind

--@ 33684 44748 44737 | 超过六月的释放节点晚于普通§53(a)刑期上限；按§62另证前两次同罪认定的较长刑期才可能跨过 | 仅比较法条所述教养院、整月刑期且仍在执行，已改过、由适格机关并获法院批准，仅可释放；不判旧术语与当代适用
theorem dischargeWindow (served term : Nat) (twiceProved : Bool) :
    ((term ≤ 6 ∨ (twiceProved = true ∧ term ≤ 30)) ∧ served > 6 ∧ served < term) ↔
    7 ≤ served ∧ served < term ∧ term ≤ 30 ∧ twiceProved = true := by grind


--@ 38932 | 医责保险经验审查委员会若全体常任票二选一，额外公司代表可投票的平局必须恰半数赞成；把六名常任委员加一代表再要求偶数会误拒 | 至少六名常任、半数州执照医生，医生成员提名来源合格，代表列席不算常任，无弃权
theorem standingTie (yes no doctors : Nat)
    (size : 6 ≤ yes + no) (half : yes + no = 2 * doctors) :
    (yes = no ↔ yes = doctors) ∧ doctors ≥ 3 ∧
    ¬ (∃ k : Nat, yes + no + 1 = 2 * k) := by
  refine ⟨by omega, by omega, ?_⟩
  rintro ⟨_, _⟩
  omega

--@ 38932 | 经验审查每案共付额须同时容纳计划下限、索赔一半和五万美元硬上限 | 整美元无取整争议，仅§5C(a)(3)(vii)金额区间可满足性，不推应收共付
theorem copaymentExists (claim minimum : Nat) :
    (∃ c : Nat, minimum ≤ c ∧ 2*c ≤ claim ∧ c ≤ 50000) ↔
      minimum ≤ 50000 ∧ 2*minimum ≤ claim := by
  constructor
  · rintro ⟨_,_,_,_⟩
    omega
  · intro _
    exact ⟨minimum, by omega⟩

--@ 38932 | 通知日后30自然日起算的措施计划若不迟于收件后第十工作日，就不能同时保障在该日请求的事前会议 | 固定指定请求期恰十工作日、及时在最后一天请求，会议可同日召开，但按日模型必须早于执行日；实际同日先后和延期另议
theorem meetingWindow (receipt tenBusinessDays start : Nat) :
    (start ≥ 30 ∧ ¬ (∃ meeting : Nat, receipt + tenBusinessDays ≤ meeting ∧ meeting < start)) ↔
    30 ≤ start ∧ start ≤ receipt + tenBusinessDays := by
  constructor
  · rintro ⟨a,b⟩
    exact ⟨a, by
      by_cases h : start ≤ receipt + tenBusinessDays
      · exact h
      · exact False.elim (b ⟨receipt + tenBusinessDays, by omega⟩)⟩
  · rintro ⟨a,b⟩
    refine ⟨a, ?_⟩
    rintro ⟨_, _, _⟩
    omega

--@ 38932 | 受保人个案与计划审批两条审查程序默认停止效果相反，起诉日差也不同 | 个案已及时请求会议且有最终决定，计划案已参加听证，两者均受不利并适格；各从本案法定起点计相同天数，仅无另令的审理中
theorem reviewBranches (elapsed : Nat) (remedyActive planActive : Bool) :
    ((elapsed ≤ 30 ∧ ¬ (elapsed ≤ 20)) ↔ 21 ≤ elapsed ∧ elapsed ≤ 30) ∧
    (((elapsed ≤ 30 ∧ remedyActive = false) ∧ (elapsed ≤ 20 ∧ planActive = true)) ↔
       elapsed ≤ 20 ∧ (remedyActive,planActive) = (false,true)) := by grind

def discriminationBar (soleDisability actuarial experience : Bool) : Bool :=
  soleDisability && !(actuarial || experience)

--@ 38616 38617 | 对相对人的非歧视约束与至少一项主要保险供应约束不能互换，精算事实并不会取消后者 | 固定州内已提供至少一种主要险的适格医责保险人和持证医生，仅§193T列明残障；比较拒绝全部基本供应，不论等价保费或特别处置
theorem differentDuties (sole actuarial experience anyOffer : Bool) :
    ((discriminationBar sole actuarial experience = false ∨ anyOffer = true) ∧
      ¬ (anyOffer = true)) ↔
    (sole = false ∨ actuarial = true ∨ experience = true) ∧ anyOffer = false := by
  unfold discriminationBar
  grind

def totalRefusalTest (supplyDuty committeeDenies : Bool) : Prop :=
  supplyDuty = true → committeeDenies = false

--@ 38932 38616 38617 | §5C(a)(5)若以U替代印本T，局部审查改变恰在U供应义务成立且委员会全面拒保的组合 | 固定适格在保医生、无欠费或未完成措施；T本身无一般肯定供保命令，取其独立专项供应门为假，另保留反歧视约束；换号仅解释实验
theorem crossReferenceDelta (obligated denyAll : Bool) :
    (totalRefusalTest false denyAll ∧ ¬ totalRefusalTest obligated denyAll) ↔
      obligated = true ∧ denyAll = true := by
  unfold totalRefusalTest
  grind

def bundledReview (obligated offered denyAll : Bool) : Prop :=
  (obligated = true → offered = true) ∧ (denyAll = true → offered = false)

--@ 38932 38616 38617 | 限于委员会全面拒保必然导致同一保险人不供应任何主要险的模型，修正转引不改变合并审查 | §193U作为独立必要门，T歧视约束两边相同；假设同一时点同一产品范围，已排除不履行整改，不把供应等同承保
theorem substitutionInvariant (obligated offered denyAll noBias : Bool) :
    (bundledReview obligated offered denyAll ∧ noBias = true ∧ totalRefusalTest false denyAll) ↔
    (bundledReview obligated offered denyAll ∧ noBias = true ∧ totalRefusalTest obligated denyAll) := by
  unfold bundledReview totalRefusalTest
  grind

--@ 38932 38617 | 若委员会决定和公司供应为两个独立输出，转引替代会删去且只删去有义务、有供应而委员会全拒的组合 | 纯形式反事实，分离主体与行为；固定§193T未另触发且其余条件合格，未断言实际制度可实现该组合
theorem substitutionBoundary (obligated offered denyAll : Bool) :
    (((obligated = true → offered = true) ∧ totalRefusalTest false denyAll) ∧
      ¬ ((obligated = true → offered = true) ∧ totalRefusalTest obligated denyAll)) ↔
    (obligated,offered,denyAll) = (true,true,true) := by
  unfold totalRefusalTest
  grind

--@ 38617 38618 38932 | 经验审查可以加费或限制特定保障，不等于可以仅以受保护医疗活动作费率因子 | 分别比较合格医生与2025年11月5日起符合§193V的501(c)(3)机构，固定承保类型、相应受保护医疗服务均符合各自法定事实，机构不参加医师审查；只比较两独立决定的禁止分支
theorem protectedReasons (committeeApproved physicianBasis charityBasis : Bool) :
    (committeeApproved = true ∧ ¬ (physicianBasis = false ∧ charityBasis = false)) ↔
    (committeeApproved && (physicianBasis || charityBasis)) = true := by grind


--@ 31925 31935 | 地方政府单位也在person定义内，部门认有必要与已依法要求仍须区别 | 固定维持临床实验室、有章内发现、部门要求符合必要判断，仅验本条报告及对应保护；不免除其他责任
theorem reportTrigger (necessary required filed : Bool) (valid : required = true → necessary = true) :
    ((necessary = true ∧ ¬ (required = true ∧ filed = true)) ↔
     (necessary = true ∧ required = false) ∨ (required = true ∧ filed = false)) := by grind

--@ 31925 31935 | 即使外部请求者是政府机关，指定报告也不开放查阅；市镇维持检验机构不能以非公司身份退出报告主体 | 固定依法报送且仅按§6保密句，限本部门之外。municipality和company分别为§1主体，otherPerson排除机关
theorem reportAccess (municipality company anotherAgency otherPerson : Bool) :
    (((municipality = true ∨ company = true) ∧
      (anotherAgency = true ∨ otherPerson = true)) ∧ ¬ (company = true ∧ otherPerson = true)) ↔
    (municipality = true ∧ company = false ∧ (anotherAgency || otherPerson) = true) ∨
    (company = true ∧ anotherAgency = true ∧ otherPerson = false) := by grind

--@ 31960 31975 | 社区居民可获及时咨询协助，不当然达到拟增列物质时申请听证的影响与期限条件 | 同一市镇内雇主有法定活动，仅按居民一类且未兼其他资格；有书面请求，按公告经过天数，效果为安排听证日期
theorem hearingStanding (resident activity substantial specific : Bool) (days : Nat) :
    ((resident = true ∧ activity = true) ∧
     ¬ (substantial = true ∧ specific = true ∧ days ≤ 30)) ↔
    (resident && activity) = true ∧
      (substantial = false ∨ specific = false ∨ 31 ≤ days) := by grind

--@ 32073 | 子女在本州公校入读及本州选民登记分属居住认定路径，学费由法列他方支付时不影响选民路径 | 固定无其他居住依据，custody指监护，tuition涵盖本人、子女或受扶养人、其他教育辖区支付该项教育费用
theorem tuitionException (custody enrolled tuition voter : Bool) :
    ((voter = true ∨ (custody = true ∧ enrolled = true ∧ tuition = false)) ≠
     (voter = true ∨ (custody = true ∧ enrolled = true))) ↔
    voter = false ∧ (custody && enrolled && tuition) = true := by grind

--@ 32073 | 本章可计入保险文字列Medicare A或B，若改成交集，错失者限定于空档不超过63日且恰一部分 | 固定所列受保人、无其他路径或排除，仅本章定义，不套用具体计划双资格、税务罚则或规章
theorem medicareBranches (gap : Nat) (partA partB : Bool) :
    ((gap ≤ 63 ∧ (partA = true ∨ partB = true)) ∧
     ¬ (gap ≤ 63 ∧ partA = true ∧ partB = true)) ↔
    gap < 64 ∧ partA ≠ partB := by grind

--@ 32065 32071 | 合理费用报销与有价对价有边界，即使超过边界也须另查明知 | 固定§8(c)所列受规制交易已发生且无例外，仅审金额和主观要件，成本均属法定合理项目，没有其他对价
theorem consideration (cost repaid : Nat) (knowing : Bool) :
    ((knowing = true ∧ repaid > cost) ≠ (knowing = true ∧ repaid ≥ cost)) ↔
    knowing = true ∧ repaid = cost := by grind

--@ 32066 32069 | 小机构公共审查服务与个案书面批准为不同门，合同和适格规模不产生个案批准或永久归档 | 固定有拨款、法定项目受§3(b)约束，合同含合规合理费用；只比公共服务资格与批准归档，非唯一审查渠道
theorem reviewAndRecords (staff : Nat) (contract written boardFiles institutionFiles : Bool) :
    ((staff ≤ 50 ∧ contract = true) ∧
      ¬ (written = true ∧ (boardFiles = true ∨ institutionFiles = true))) ↔
    staff < 51 ∧ contract = true ∧
      (written = false ∨ (boardFiles = false ∧ institutionFiles = false)) := by grind

--@ 32067 | 知情同意书既要提供又要完整签回，仅收到签回不能替代说明与自愿考虑机会 | 固定属于本条的医疗服务，按(a)与(b)合读，packet含可理解语言说明册及同意书，opportunity包括减少不当影响
theorem informedChoice (packet returned opportunity : Bool) :
    (returned = true ∧ ¬ (packet = true ∧ returned = true ∧ opportunity = true)) ↔
    returned = true ∧ (packet = false ∨ opportunity = false) := by grind

--@ 32068 | 危及健康的专业判断解除本条可能的收集负担，不推迟第三孕期开始后30日告知 | 固定持牌医院且在诊孕妇，另无工作人员良心例外争议，按(d)与(b)分开；不反推安全时当然有收集义务
theorem donorNotice (days : Nat) (riskByDoctor riskByNurse : Bool) :
    ((riskByDoctor = true ∨ riskByNurse = true) ∧ ¬ (days ≤ 30)) ↔
     (riskByDoctor || riskByNurse) = true ∧ 31 ≤ days := by grind

--@ 32135 | 仅§12DD列明的长期情形超过四周，诊断已记载也不能替代治疗记载 | 固定本条有资质医生、法定临床判断及目的；仅在整周时点比较，不作医疗建议
theorem documentation (wholeWeeks : Nat) (diagnosis treatment : Bool) :
    ((wholeWeeks > 4 ∧ diagnosis = true) ∧
      ¬ (wholeWeeks > 4 ∧ diagnosis = true ∧ treatment = true)) ↔
    5 ≤ wholeWeeks ∧ (diagnosis,treatment) = (true,false) := by grind

--@ 32146 | 特定刑事程序书面同意终局推定的十八岁门为包含端点，未达门槛不反推无同意 | 固定§12J(a)II适格父母或监护人及内容，非例行病理；仅推定，不评判其他证明
theorem criminalPresumption (age : Nat) (signed : Bool) :
    ((signed = true ∧ age ≥ 18) ∧ ¬ (signed = true ∧ age > 18)) ↔
    signed = true ∧ age = 18 := by grind

--@ 31122 31169 | 主管的教育研究职责及联合订约权限不自动构成§8(h)法定除外 | 固定§8(a)至(g)通常适用的事务、联合订约既可行且成立；仅查(h)两门，不讨论个案程序
theorem contractVersusExemption (joint safe excluded : Bool) :
    ((joint = true ∨ (safe = true ∧ excluded = true)) ∧
     ¬ (safe = true ∧ excluded = true)) ↔
      joint = true ∧ (safe = false ∨ excluded = false) := by grind


--@ 34094 34149 | 保护令申请不只限家庭，另有近30日执法及近6个月医疗等适格申请人；一般免申请送达费与家庭专享资源义务范围不同 | 只取三路径，固定实际申请、形式及风险信念合格；days为官方接触经过日数，months按对应月日完整月，主体含法列医生、执法人员；不含许可机关和学校
theorem petitionSupport (family official provider : Bool) (days months : Nat) :
    ((family = true ∨ (official = true ∧ days ≤ 30) ∨ (provider = true ∧ months ≤ 6)) ∧
      ¬ (family = true)) ↔
    family = false ∧ ((official = true ∧ days < 31) ∨ (provider = true ∧ months < 7)) := by grind

--@ 34149 34150 | 公众查阅受限不等于对方当事人也看不到地址，后者变更动议由法院通知的特别路径还要求特定请求及命令 | 固定§131R(d)住所工作地址、未作其他公开或封存令，双方程序性通知仍须进行；只测特别通知起因
theorem privateAddress (specific order respondentMotion : Bool) :
    let hidden := specific && order
    ((respondentMotion = true ∧ hidden = true) ≠ (respondentMotion = true)) ↔
    respondentMotion = true ∧ (specific = false ∨ order = false) := by grind

--@ 34095 | 证书符合州法表面证据条件未必可在刑事庭使用；独立的对质门恰好消除缺少询问机会的该类证书 | 固定法列专家和送检、用于证明控方基本事实、无放弃或特殊例外；签署宣誓与既往法院专家资格齐备亦需审对质，未推翻判决
theorem confrontation (signed sworn prior opportunity : Bool) :
    ((signed = true ∧ sworn = true ∧ prior = true) ∧
      ¬ (signed = true ∧ sworn = true ∧ prior = true ∧ opportunity = true)) ↔
    (signed && sworn && prior) = true ∧ opportunity = false := by grind

--@ 34096 34097 | 两项实施规章都要公告宣传，另有一项明列协商，不能凭共同宣传即认均合规 | 只核§121B(f)与§121C(h)的公共通知、宣传及后者与刑事司法信息部门协商；不推前者禁止协商
theorem outreach (notice outreachB outreachC consultation : Bool) :
    ((notice = true ∧ outreachB = true) ∧ ¬ (notice = true ∧ outreachC = true ∧ consultation = true)) ↔
    (notice && outreachB) = true ∧ (outreachC = false ∨ consultation = false) := by grind

--@ 34112 | 系统留存记录与向双方分别提供验证是并行要求，向一方发送两份仍可能遗漏另一方 | 固定§128A(g)合规且已完成的交易，按各方收到的验证份数统计，无技术执行推论
theorem twoVerifications (kept : Bool) (seller buyer : Nat) :
    (kept = true ∧ seller + buyer = 2 ∧
     ¬ (kept = true ∧ 0 < seller ∧ 0 < buyer)) ↔
    kept = true ∧ ((seller = 2 ∧ buyer = 0) ∨ (seller = 0 ∧ buyer = 2)) := by grind

--@ 34109 34111 | 营业表面证据有两条不同来源，广告推定与法定出售或未遂推定的证据对象也不同 | 两个各自限定的事实，第一类仅商号从业告示，第二类仅§128末句所指案件；不是有罪推定
theorem businessInference (sign sale attempt : Bool) :
    ((sign = true ∧ ¬ (sale = true ∨ attempt = true)) ∨
       (sign = false ∧ (sale = true ∨ attempt = true))) ↔
    sign ≠ (sale || attempt) := by grind

--@ 34111 34133 | 撤证后十年不得再申请和一年不得获新证形成九个完整年度的时间差 | 两案分别已合法撤销，§128首句无许可例外、§131C无公务例外且已定罪；只算从撤销日起经过整年，屏障消失不等于准许
theorem distinctBars (years : Nat) :
    (years < 10 ∧ ¬ (years < 1)) ↔ 1 ≤ years ∧ years ≤ 9 := by omega

--@ 34113 34096 34140 | §128B与§121B初犯的罚金区间因纳入§131I下限而相同，再犯则§128B无仅罚金分支 | 三案分别成立且适用对应版本，正整美元，§121B仅到第二犯；§131I仅取罚金选项，不判断竞合
theorem reportingFines (amount : Nat) (second : Bool) :
    ((if second then False else 500 ≤ amount ∧ amount ≤ 1000) ∧
     amount ≤ (if second then 7500 else 1000) ∧ 500 ≤ amount) ↔
     second = false ∧ 499 < amount ∧ amount < 1001 := by
  cases second <;> simp <;> omega

--@ 34098 34144 34145 | §121D单项罚金与§131M和§131N同处区间，后两案至少一案第二次时只剩5000美元 | 独立案件且单一标的、各自违法已定无例外；后两案分别限第一次或第二次罚金，§131M取2025年8月5日修订后
theorem commonAmount (fine : Nat) (secondM secondN : Bool) :
    (fine ≤ 5000 ∧
      (if secondM then 5000 ≤ fine ∧ fine ≤ 15000 else 1000 ≤ fine ∧ fine ≤ 10000) ∧
      (if secondN then 5000 ≤ fine ∧ fine ≤ 15000 else 1000 ≤ fine ∧ fine ≤ 10000)) ↔
    fine = 5000 ∨ (secondM = false ∧ secondN = false ∧ 1000 ≤ fine ∧ fine < 5000) := by
  cases secondM <;> cases secondN <;> simp <;> omega

--@ 34144 | 2025年8月5日新增州执法人员路径只在原豁免未命中且资质和履职三门均过时改变结果 | 固定章6E定义内，restricted并含暂停、限制，duty指被准许履行所列职能，原三类汇总old；只测(e)
theorem stateCertification (date : Nat) (old certified restricted duty : Bool) :
    ((old = true ∨ (20250805 ≤ date ∧ certified = true ∧ restricted = false ∧ duty = true)) ≠
      (old = true)) ↔
      20250805 ≤ date ∧ (old,certified,restricted,duty) = (false,true,false,true) := by grind

--@ 34117 34146 | 自愿上交的限时占有保护与合规本州公民的持有免诉层次不同，其他罪名不受此免诉 | 对照单一自愿上交情形，按§131O合规政策，区分特定持有和其他指控；不推必诉或豁免其他人
theorem surrenderScope (complies citizen otherCharge : Bool) :
    ((complies = true) ∧ ¬ (complies = true ∧ citizen = true ∧ otherCharge = false)) ↔
    complies = true ∧ (citizen = false ∨ otherCharge = true) := by grind

--@ 34146 | 自愿上交物已报失窃且涉证时优先保管，返还与一般处置仅在不涉证时分流 | 限§131O下完成上交，讨论当前处理，暂不处理后续证据义务消灭
theorem threeDispositions (evidence stolen : Bool) :
    ((if evidence then 1 else 0 : Nat) + (if stolen && !evidence then 1 else 0) +
     (if !stolen && !evidence then 1 else 0)) = 1 := by
  cases evidence <;> cases stolen <;> decide

--@ 34118 | 储存费欠缴满90天与交付满一年是不同拍卖指示路径，扣完必要成本后的正差额才返还 | 仅§129D(d)持牌保管商、无涉罪或禁有排除，假设依法选择拍卖，费用含储存；不推没收或其他资金流向
theorem auctionSurplus (annual : Bool) (arrears proceeds charges : Nat) :
    (((annual = true ∨ arrears ≥ 90) ∧ proceeds - charges > 0) ∧
      ¬ (annual = true ∧ proceeds - charges > 0)) ↔
    annual = false ∧ 90 ≤ arrears ∧ charges < proceeds := by grind

--@ 34142 34143 | 未满十八的自伤不触发§131K的自伤免责，但§131L(e)鲁莽证据仍取决于另有条件 | 固定非授权使用人自伤、未有其他免责、已构成存放违规且取得并致伤、无合法持证例外；trespass表示非法进入，foreseeable表示可预见
theorem youthEvidence (age : Nat) (trespass foreseeable : Bool) :
    (¬ (18 ≤ age) ∧ ¬ (age < 18 ∧ (trespass = false ∨ foreseeable = true))) ↔
    age < 18 ∧ trespass = true ∧ foreseeable = false := by grind


--@ 20556 | 博彩牌照可附条件、暂停或撤销的列举理由包含外地民事违规，不以刑事定罪为唯一门槛 | §1(9)仅比较列举理由与仅判刑模型，违约含未完成承诺，unsuitable须委员会认定；不取代具体听证与程序保障
theorem licenseGrounds (breach civil criminal unsuitable : Bool) :
    ((breach = true ∨ civil = true ∨ criminal = true ∨ unsuitable = true) ∧
      ¬ (criminal = true)) ↔
    criminal = false ∧ (breach || civil || unsuitable) = true := by grind

--@ 20669 22316 | 公用事业厅官印须获司法认知，在行政裁决程序引用该事实仍有通知和争执机会要求 | 固定第30A章适用的裁决、机构主动认知该印，区分法院义务和机构选择；只论§11(5)
theorem sealNotice (takesNotice partyNotified opportunity : Bool) :
    (¬ (takesNotice = true → partyNotified = true ∧ opportunity = true)) ↔
    takesNotice = true ∧ (partyNotified && opportunity) = false := by grind

--@ 21936 31591 | 住院医师培训补助须由单列基金支出，毕业生恰过半规则不替代资金来源 | 固定项目其余条件具备，两年内合格与不合格毕业生穷尽且总数正；住院或专科超过一半者已剔除；只判必要条件
theorem dedicatedFund (qualifies other grant earmarked elsewhere : Nat) :
    ((2*qualifies ≥ qualifies + other ∧ grant = earmarked + elsewhere) ∧
     ¬ (2*qualifies ≥ qualifies + other ∧ grant = earmarked ∧ elsewhere = 0)) ↔
    qualifies ≥ other ∧ grant = earmarked + elsewhere ∧ elsewhere > 0 := by omega

--@ 23516 | 州税收入增长限额的政策假设并不在本条内另加优先支出义务，硬加会误排哪些组合 | 仅§1明示非强制的地方援助、养老金、债务三项优先关注，不推其他法律也无要求；budget为已满足其余约束
theorem budgetAssumption (budget towns pensions debt : Bool) :
    ((budget = true) ∧ ¬ (budget = true ∧ towns = true ∧ pensions = true ∧ debt = true)) ↔
    budget = true ∧ ¬ ((towns,pensions,debt) = (true,true,true)) := by grind

--@ 30378 | 2018年10月1日前开始并延续的同一侵占不因后来仍继续而进入商业秘密统一解释条款适用域 | 2018 c.228 §70，固定一项持续行为，比较以首次和末次为准的时间筛选；日期YYYYMMDD，不涉及新独立行为
theorem continuingWrong (first last : Nat) (chron : first ≤ last) :
    ((first ≥ 20181001) ≠ (last ≥ 20181001)) ↔
    first < 20181001 ∧ 20181001 ≤ last := by grind

--@ 30215 30264 | 电子证券交易中跨州统一不能替代联邦协调与合理电子实践两项解释指引 | 固定两章适用、其他法与便利交易及实践扩展指标均满足；比较解释目标覆盖，非交易生效要件
theorem dualConstruction (uniform federal practice : Bool) :
    ((uniform = true ∧ federal = true) ≠ (uniform = true ∧ practice = true)) ↔
    uniform = true ∧ federal ≠ practice := by grind

--@ 35422 35430 35431 | 网约车行业多数通过并不完成政府监督，批准也不能降低法定劳动标准 | 仅协商建议路径，票数全有效，排除仲裁，floor为其他法适用的可比较同口径最低待遇；未断言联邦豁免
theorem bargainingFloor (yes no offer floor : Nat) (approved : Bool) :
    (yes > no ∧ ¬ (2*yes > yes+no ∧ approved = true ∧ offer ≥ floor)) ↔
    yes > no ∧ (approved = false ∨ offer < floor) := by grind

--@ 38217 38220 | 保险费率章容许合理竞争，不能把政策目标改成所有保险人必须采用相同费率 | 仅§5(b)一般规则，不涉达到费率要求确有必要之处及特别集团安排；假设两家公司均有同一整档连续合格区间，证明不同费率存在当且仅当区间至少两档，不推具体费率
theorem rateDiversity (low high : Nat) :
    (∃ a b : Nat, low ≤ a ∧ a ≤ high ∧ low ≤ b ∧ b ≤ high ∧ a ≠ b) ↔
    low < high := by
  constructor
  · rintro ⟨_,_,_,_,_,_,_⟩
    omega
  · intro h
    exact ⟨low,high,by omega⟩

--@ 40160 | 土地法院自行作分区图与聘用人员不可互相强制，聘请须与制图相连且人员胜任 | 仅指注册土地分区图及本条所授权限，未评其他人事权限
theorem sectionalPlans (plan hire competent : Bool) :
    (hire = true → plan = true ∧ competent = true) ↔
    (plan,hire) = (false,false) ∨ (plan,hire) = (true,false) ∨
      (plan,hire,competent) = (true,true,true) := by
  cases plan <;> cases hire <;> cases competent <;> decide


--@ 19318 19330 | 州补充教育信贷计划独立于另设营销公司的权限，不能以该公司同意取代拨款限制 | 假设已建立项目，专款仅用于合理必要的开发或储备保障，排除其他法；同意是有意添加的错误门
theorem independentProgram (amount development reserves : Nat) (consent : Bool) :
    ((amount = development + reserves) ∧ ¬ (consent = true ∧ amount = development + reserves)) ↔
    amount = reserves + development ∧ consent = false := by grind

--@ 24027 24024 24007 | 军械库委员会隶属军事部门时，适用一般合同审批的建设交易必须另查总司令对地点、方案与总额批准 | 固定合同确属军事部门订立，无法定替代，工程为§126新建；合同与支出审批有别，不推所有委员会行为均需合同
theorem constructionApprovals (contract site plan total : Bool) :
    ((contract = true ∧ site = true ∧ plan = true ∧ total = true) ≠
      (site = true ∧ plan = true ∧ total = true)) ↔
    contract = false ∧ (site && plan && total) = true := by grind

--@ 20300 20296 20297 | 联合劳资委员会属于劳资关系部门，争议解决处职员可受派协助其市警消防调查；不推出上级可干预裁判人事 | 按§9O所列归属辨认§9S委员会，division不擅改为特定更下级机构；限行政管理与裁判职能之别，非委员会一切行为的定性
theorem laborOffice (jointCommittee policeFire adjudicatory : Bool) :
    ((jointCommittee = true ∧ policeFire = true) ∧
      ¬ (jointCommittee = true ∧ policeFire = true ∧ adjudicatory = false)) ↔
    (jointCommittee,policeFire,adjudicatory) = (true,true,true) := by grind

--@ 34125 34137 | 未成年活动与影视表演两项例外的法定监督要求不能混成同一资格，前者另有家庭同意门 | 只比较各自条款所列必要资格，固定活动和人员范围，不推未成年人可实际使用、其他许可或其他法律不适用
theorem separateSupervision (qualified immediate parent guardian : Bool) :
    ((qualified = true ∧ (parent = true ∨ guardian = true)) ≠ (immediate = true)) ↔
    (immediate = false ∧ qualified = true ∧ (parent || guardian) = true) ∨
    (immediate = true ∧ (qualified = false ∨ (parent = false ∧ guardian = false))) := by grind

--@ 28798 28786 | 特别条款列一次无偿赠与即在禁项内，一次行政罚可选范围不取决于另有销售 | 专限既已查明法定标的且单一行为，固定无其他处罚，未逐日分项；金额美元，不推就此必处罚或可交易
theorem gratuitousAct (sale gift : Bool) (penalty : Nat) :
    ((sale = true ∨ gift = true) ∧ 0 < penalty ∧ penalty ≤ 500 ∧
     ¬ (sale = true ∧ 0 < penalty ∧ penalty ≤ 500)) ↔
    sale = false ∧ gift = true ∧ 1 ≤ penalty ∧ penalty < 501 := by grind


--@ 18838 18843 24844 24842 24873 24870 21324 20357 | 两个技术公司与文化委员会的宿主不同，按是否隶属经济发展厅筛选会漏文化委员会，按宿主当然有控制权筛选会漏三者 | 三者顺序为文化、技术发展、技术园。只比较绩效指标转引与通常宿主控制两种假设筛选，固定公共机构资格、依法纳入与拨款；特定授权另计
theorem agencyScreens (culture development park : Bool) :
    let expresslyIncluded := culture || development || park
    let housedInEconomic := development || park
    let generalControl := false
    (expresslyIncluded ≠ housedInEconomic ↔ culture = true ∧ development = false ∧ park = false) ∧
    (expresslyIncluded ≠ generalControl ↔ culture = true ∨ development = true ∨ park = true) := by
  cases culture <;> cases development <;> cases park <;> decide

--@ 33784 40792 | §39H实施授权限定于39至39H，财务长§13A只写本节；两处套同一整章范围的误扩位置不同 | 修订事项各一项，前者用条号39与后缀序位0至8，后者用条号13与后缀1，固定均属本章，别无其他授权；不判断起草错误
theorem scopeOfRulemaking (number suffix : Nat) (correction : Bool) :
    let applies := if correction then number = 39 ∧ suffix ≤ 8 else number = 13 ∧ suffix = 1
    ¬ applies ↔
    (correction = true ∧ (number ≠ 39 ∨ 9 ≤ suffix)) ∨
    (correction = false ∧ (number ≠ 13 ∨ suffix ≠ 1)) := by
  cases correction <;> simp <;> omega

--@ 29214 29215 29216 | 一个室内名单类别与室外四门给同一产品不同结论时，收到通知满两日后仍可仅属室外申请情形 | 固定室内仅检§6F(a)，不落(b)至(f)，无已准豁免，§6G按四项累计读，其他法律条件满足。紧急认定指校方提出法定理由，非当然批准
theorem schoolLocations (listed plan safe inert nonAesthetic city urgent : Bool) :
    let outGate := plan && safe && inert && (nonAesthetic || city)
    ((urgent = true ∧ outGate = false) ∧ ¬ (urgent = true ∧ listed = false)) ↔
    urgent = true ∧ listed = true ∧ (plan = false ∨ safe = false ∨ inert = false ∨
      (nonAesthetic = false ∧ city = false)) := by grind

--@ 38932 | 计划按不同补救限额独立筛选时，百分之五十相同仍不可把保费加费上限错套五万美元 | 仅§5C(a)(3)(vii)和(viii)，每项计划最低额满足，比较同一正金额、索赔和总保额对应保费数额相等的两种审查
theorem separateCaps (proposal basis : Nat) :
    ((2 * proposal ≤ basis) ∧ ¬ (2 * proposal ≤ basis ∧ proposal ≤ 50000)) ↔
    50001 ≤ proposal ∧ 2 * proposal ≤ basis := by omega

--@ 38932 | 个案与计划司法审查从起点到指派审理分别至迟六十与三十七日 | 分别从个案最终通知和计划决定归档算至排期指派，固定适格且均走程序，不把指派日当判决日；取可连续相加的计日，不含顺延
theorem reviewAssignments (filed returned assigned : Nat) (order : filed ≤ returned ∧ returned ≤ assigned)
    (individual : filed ≤ 30 ∧ returned ≤ filed + 20 ∧ assigned ≤ returned + 10) :
    assigned ≤ 60 ∧
    ((filed ≤ 20 ∧ returned ≤ filed + 7) → assigned ≤ 37) ∧
    (37 < assigned → 20 < filed ∨ filed + 7 < returned) := by omega

end MA.Offices70.Offices
#print axioms MA.Offices70.Offices.conflictingKey
#print axioms MA.Offices70.Offices.houseStipend
#print axioms MA.Offices70.Offices.officialPaper
#print axioms MA.Offices70.Offices.societyWithdrawal
#print axioms MA.Offices70.Offices.performanceReports
#print axioms MA.Offices70.Offices.guidance
#print axioms MA.Offices70.Offices.procurementOversight
#print axioms MA.Offices70.Offices.publicPool
#print axioms MA.Offices70.Offices.governance
#print axioms MA.Offices70.Offices.dependentOrder
#print axioms MA.Offices70.Offices.fieldDeadline
#print axioms MA.Offices70.Offices.apiaryRights
#print axioms MA.Offices70.Offices.apiaryCaps
#print axioms MA.Offices70.Offices.separateEntries
#print axioms MA.Offices70.Offices.privateEntry
#print axioms MA.Offices70.Offices.reappraisal
#print axioms MA.Offices70.Offices.salvage
#print axioms MA.Offices70.Offices.approvingBody
#print axioms MA.Offices70.Offices.breedDifference
#print axioms MA.Offices70.Offices.inspectionNotice
#print axioms MA.Offices70.Offices.inspectorDuties
#print axioms MA.Offices70.Offices.tenthDay
#print axioms MA.Offices70.Offices.importCost
#print axioms MA.Offices70.Offices.twoRecipients
#print axioms MA.Offices70.Offices.renewedOrder
#print axioms MA.Offices70.Offices.overlappingFines
#print axioms MA.Offices70.Offices.compensationEntry
#print axioms MA.Offices70.Offices.twoThirds
#print axioms MA.Offices70.Offices.barWithoutFine
#print axioms MA.Offices70.Offices.differentSentences
#print axioms MA.Offices70.Offices.equalHerds
#print axioms MA.Offices70.Offices.jointPetition
#print axioms MA.Offices70.Offices.countyPetition
#print axioms MA.Offices70.Offices.historicalOverlap
#print axioms MA.Offices70.Offices.penaltyCross
#print axioms MA.Offices70.Offices.independentImportPowers
#print axioms MA.Offices70.Offices.interimEffect
#print axioms MA.Offices70.Offices.horseTransfer
#print axioms MA.Offices70.Offices.credentialConsequences
#print axioms MA.Offices70.Offices.partnershipCertificate
#print axioms MA.Offices70.Offices.consequences
#print axioms MA.Offices70.Offices.savedActivities
#print axioms MA.Offices70.Offices.inspectionRequest
#print axioms MA.Offices70.Offices.evidentiaryExclusion
#print axioms MA.Offices70.Offices.reportRecipients
#print axioms MA.Offices70.Offices.distinctCredentials
#print axioms MA.Offices70.Offices.emergencyRequest
#print axioms MA.Offices70.Offices.aestheticException
#print axioms MA.Offices70.Offices.separateExceptions
#print axioms MA.Offices70.Offices.offshoreDate
#print axioms MA.Offices70.Offices.materialThreshold
#print axioms MA.Offices70.Offices.aggregateStorage
#print axioms MA.Offices70.Offices.escrowAffiliation
#print axioms MA.Offices70.Offices.fundedStation
#print axioms MA.Offices70.Offices.separateSites
#print axioms MA.Offices70.Offices.distinctDepartments
#print axioms MA.Offices70.Offices.parallelPowers
#print axioms MA.Offices70.Offices.rulemakingModalities
#print axioms MA.Offices70.Offices.approachHearing
#print axioms MA.Offices70.Offices.savedRegistrar
#print axioms MA.Offices70.Offices.creditorStatus
#print axioms MA.Offices70.Offices.steamboatTickets
#print axioms MA.Offices70.Offices.federalCarveout
#print axioms MA.Offices70.Offices.dischargeWindow
#print axioms MA.Offices70.Offices.standingTie
#print axioms MA.Offices70.Offices.copaymentExists
#print axioms MA.Offices70.Offices.meetingWindow
#print axioms MA.Offices70.Offices.reviewBranches
#print axioms MA.Offices70.Offices.differentDuties
#print axioms MA.Offices70.Offices.crossReferenceDelta
#print axioms MA.Offices70.Offices.substitutionInvariant
#print axioms MA.Offices70.Offices.substitutionBoundary
#print axioms MA.Offices70.Offices.protectedReasons
#print axioms MA.Offices70.Offices.reportTrigger
#print axioms MA.Offices70.Offices.reportAccess
#print axioms MA.Offices70.Offices.hearingStanding
#print axioms MA.Offices70.Offices.tuitionException
#print axioms MA.Offices70.Offices.medicareBranches
#print axioms MA.Offices70.Offices.consideration
#print axioms MA.Offices70.Offices.reviewAndRecords
#print axioms MA.Offices70.Offices.informedChoice
#print axioms MA.Offices70.Offices.donorNotice
#print axioms MA.Offices70.Offices.documentation
#print axioms MA.Offices70.Offices.criminalPresumption
#print axioms MA.Offices70.Offices.contractVersusExemption
#print axioms MA.Offices70.Offices.petitionSupport
#print axioms MA.Offices70.Offices.privateAddress
#print axioms MA.Offices70.Offices.confrontation
#print axioms MA.Offices70.Offices.outreach
#print axioms MA.Offices70.Offices.twoVerifications
#print axioms MA.Offices70.Offices.businessInference
#print axioms MA.Offices70.Offices.distinctBars
#print axioms MA.Offices70.Offices.reportingFines
#print axioms MA.Offices70.Offices.commonAmount
#print axioms MA.Offices70.Offices.stateCertification
#print axioms MA.Offices70.Offices.surrenderScope
#print axioms MA.Offices70.Offices.threeDispositions
#print axioms MA.Offices70.Offices.auctionSurplus
#print axioms MA.Offices70.Offices.youthEvidence
#print axioms MA.Offices70.Offices.licenseGrounds
#print axioms MA.Offices70.Offices.sealNotice
#print axioms MA.Offices70.Offices.dedicatedFund
#print axioms MA.Offices70.Offices.budgetAssumption
#print axioms MA.Offices70.Offices.continuingWrong
#print axioms MA.Offices70.Offices.dualConstruction
#print axioms MA.Offices70.Offices.bargainingFloor
#print axioms MA.Offices70.Offices.rateDiversity
#print axioms MA.Offices70.Offices.sectionalPlans
#print axioms MA.Offices70.Offices.independentProgram
#print axioms MA.Offices70.Offices.constructionApprovals
#print axioms MA.Offices70.Offices.laborOffice
#print axioms MA.Offices70.Offices.separateSupervision
#print axioms MA.Offices70.Offices.gratuitousAct
#print axioms MA.Offices70.Offices.agencyScreens
#print axioms MA.Offices70.Offices.scopeOfRulemaking
#print axioms MA.Offices70.Offices.schoolLocations
#print axioms MA.Offices70.Offices.separateCaps
#print axioms MA.Offices70.Offices.reviewAssignments
