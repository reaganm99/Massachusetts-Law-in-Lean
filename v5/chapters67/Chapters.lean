import Std
namespace MA.Chapters67.Chapters
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter21A/Section19H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38II
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38KK
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleIX/Chapter63/Section38QQ
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleVII/Chapter43E/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXIV/Chapter90B/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXV/Chapter94G/Section14A
-- https://www.mass.gov/regulations/301-CMR-1200-areas-of-critical-environmental-concern
-- https://www.mass.gov/regulations/301-CMR-1400-conservation-land-tax-credit
-- https://www.mass.gov/regulations/301-CMR-1500-provisions-for-administration-of-the-dam-and-sea-wall-repair-or-removal-fund
-- https://www.mass.gov/regulations/301-CMR-1600-cranberry-bog-renovation-tax-credit
-- https://www.mass.gov/regulations/301-CMR-2000-coastal-zone-management-program
-- https://www.mass.gov/regulations/301-CMR-2500-designation-of-port-areas
-- https://www.mass.gov/regulations/301-CMR-2700-ocean-sanctuaries
-- https://www.mass.gov/regulations/301-CMR-2800-ocean-management-plan
-- https://www.mass.gov/regulations/301-CMR-4000-toxic-use-fee
-- https://www.mass.gov/regulations/301-CMR-4100-toxic-or-hazardous-substance-list
-- https://www.mass.gov/regulations/309-CMR-200-introductory-provisions
-- https://www.mass.gov/regulations/309-CMR-300-licensing-of-licensed-site-professionals
-- https://www.mass.gov/regulations/309-CMR-400-rules-of-professional-conduct
-- https://www.mass.gov/regulations/309-CMR-500-advisory-rulings
-- https://www.mass.gov/regulations/309-CMR-700-procedure-governing-disciplinary-proceedings-and-other-dispositions
-- https://www.mass.gov/regulations/309-CMR-800-administrative-penalty-regulations
-- https://www.mass.gov/regulations/309-CMR-900-inactive-status
-- https://www.mass.gov/regulations/312-CMR-200-massachusetts-underwater-archaeological-resources
-- https://www.mass.gov/regulations/313-CMR-1100-watershed-protection
-- https://www.mass.gov/regulations/313-CMR-400-interbasin-transfer
-- https://www.mass.gov/regulations/322-CMR-1200-protected-species
-- https://www.mass.gov/regulations/322-CMR-200-adopting-administrative-regulations
-- https://www.mass.gov/regulations/322-CMR-700-permits
-- https://www.mass.gov/regulations/322-CMR-800-coastal-fisheries-conservation-and-management
-- https://www.mass.gov/regulations/322-CMR-900-management-of-sea-herring
-- https://www.mass.gov/regulations/323-CMR-100-motorboat-titling
-- https://www.mass.gov/regulations/323-CMR-200-the-use-of-vessels
-- https://www.mass.gov/regulations/323-CMR-300-the-use-of-recreational-vehicles-and-snow-vehicles
-- https://www.mass.gov/regulations/323-CMR-400-the-operation-of-personal-watercraft
-- https://www.mass.gov/regulations/323-CMR-600-commercial-uses-on-the-deerfield-river
-- https://www.mass.gov/regulations/325-CMR-200-atlantic-salmon-management-in-the-connecticut-river
-- https://www.mass.gov/regulations/360-CMR-100-adjudicatory-proceedings
-- https://www.mass.gov/regulations/360-CMR-1000-sewer-use
-- https://www.mass.gov/regulations/360-CMR-1100-continuation-of-contract-water-supply
-- https://www.mass.gov/regulations/360-CMR-1200-leak-detection-regulations
-- https://www.mass.gov/regulations/360-CMR-200-enforcement-and-administrative-penalties
-- https://www.mass.gov/regulations/400-CMR-1000-live-theater-tax-credit
-- https://www.mass.gov/regulations/400-CMR-300-expedited-state-permitting
-- https://www.mass.gov/regulations/400-CMR-700-national-guard-hiring-tax-credit
-- https://www.mass.gov/regulations/400-CMR-800-cannabis-social-equity-trust-fund-0
-- https://www.mass.gov/regulations/400-CMR-900-qualified-data-centers
-- https://www.mass.gov/regulations/429-CMR-200-manufacturing-workforce-training-tax-increment-financing


--@ 10716 10720 10722 | 保护价值举证可采一项州域或区域图件或两项地方图件；满足证据数不必获认证，已肯定认定才进入发号义务 | 301 CMR 14.05(1)非唯一举证方式，固定地图确有充分保护，14.07裁量在认定阶段，14.01双通知限肯定决定
theorem landIdentification (wide municipal : Nat) (determined owner revenue : Bool) :
    let evidence := 1≤wide ∨ 2≤municipal
    let both := owner ∧ revenue
    let performance := determined → both
    (evidence ∧ ¬performance ↔
      (0<wide ∨ 1<municipal) ∧ determined ∧ (¬owner ∨ ¬revenue)) ∧
    (evidence ∧ ¬determined → performance) ∧
    (evidence ∧ municipal<2 → wide>0) := by grind

--@ 10717 10719 | 私人保护组织须具标准采行证据并承诺持续实施；公私取得主体另共同承诺保护捐赠目的 | 固定c.184 §32等要求均已符合，公主体有持有权限，私主体符合资格税法与授权，非以一般标准承诺替代特定保护承诺
theorem doneePromises (government standards progress conservation : Bool) :
    let route := government ∨ (standards ∧ progress)
    (route ∧ ¬(route ∧ conservation) ↔
      ¬conservation ∧ (government ∨ (standards ∧ progress))) ∧
    (conservation ∧ ¬route ↔
      conservation ∧ ¬government ∧ (¬standards ∨ ¬progress)) := by grind

--@ 10721 | 规章内州法冲突选择偏向州法，但2008年第509号法直接要求联邦法的部分例外 | 仅写本规章的选择函数，排除宪法优先、联邦先占等外部问题；无冲突时不启动
theorem conservationChoice (conflict mandate : Bool) :
    let state := conflict ∧ ¬mandate
    let federal := conflict ∧ mandate
    ((state ∨ federal) ↔ conflict) ∧ ¬(state ∧ federal) ∧
    (conflict ∧ ¬state ↔ federal) := by grind

--@ 10732 10733 10734 | 蔓越莓销售半数含等号；单一承租者至少再有三年权源，尚须签字协议，业主独有自行经营不进共同签字门 | 2026日历年，农业纳税人、总收入正，仅独有或租赁，申请已提交，计划及其他许可齐；三年从信用年末算
theorem bogApplicant (sales other years copies : Nat) (owns signed : Bool) (applied : 0<copies) :
    let primary := sales+other≤2*sales
    let tenure := owns ∨ 3≤years
    let documents := copies≤1 ∧ (¬owns → signed)
    (primary ∧ tenure ∧ documents ↔
      other≤sales ∧ copies=1 ∧ (owns ∨ (2<years ∧ signed))) ∧
    (sales=other ∧ owns ∧ copies=1 → primary ∧ tenure ∧ documents) := by grind

--@ 10731 10732 10735 10737 | 2023年后资格通知与资金可用决定分立，单核支出在通知后会漏掉先开工的整段 | 通常事前批准，先后不同日，排除16.05(7)(c)剩余裁量，已具正面资格认定，支出项目本身是否合格另输，非主张期间内费用当然失权
theorem priorDetermination (notice funding start expense : Nat) (ordered : notice<funding)
    (later : start≤expense) (accepted : Bool) :
    let transaction := accepted ∧ notice<expense
    let regular := transaction ∧ funding<start
    (transaction ∧ ¬regular ↔ accepted ∧ notice<expense ∧ start≤funding) ∧
    (regular → accepted ∧ funding<expense) ∧
    (funding<start → (regular ↔ accepted)) := by grind

--@ 10735 | 2023后上年恰35000仍在第一轮，跨至35001才转第二轮；迟交另按收件顺序排尾 | 只论受理后顺位层级，同层不判概率，首个2023税年全为第一轮但逾抽签截止另排，未裁资金最终获批
theorem lotteryTier (year prior : Nat) (start : 2023≤year) (late : Bool) :
    let tier := if late then 3 else if year=2023 ∨ prior≤35000 then 1 else 2
    (tier=2 ↔ ¬late ∧ year≥2024 ∧ 35001≤prior) ∧
    (tier=3 ↔ late) ∧
    (¬late ∧ prior=35000 → tier=1) := by
  dsimp; split <;> grind

--@ 10735 | 补齐申请十五工作日与申请重议十五日，在按自然日理解后者时，差异恰为已逾十五日且工作日未过十五 | 分案均自发出通知计，未延展，法定材料足，未把两阶段起点当同一通知
theorem lotteryClocks (calendar excluded : Nat) (reasonable : excluded≤calendar) :
    let completion := calendar-excluded≤15
    let review := calendar≤15
    (completion ∧ ¬review ↔ 15<calendar ∧ calendar≤15+excluded) ∧
    (review → completion) ∧
    ((completion ↔ review) ↔ calendar≤15 ∨ calendar>15+excluded) := by omega

--@ 10731 10735 23606 | 两笔追加核准即使分别过每纳税人十万美元上限及合并年度二百万，上限仍可单独放行两笔而拒绝联合结果 | 2026公司，固定本年两户各已有九万，已算总额含个人及公司两章，每户超预算合格支出四万元，§16.05(7)(c)仅法定预算可行性，非有权获批
theorem jointRenovation (allocated : Nat) (positive : 180000≤allocated) :
    let each := 25*40000/100
    let single := 90000+each≤100000 ∧ allocated+each≤2000000
    let pair := single ∧ allocated+2*each≤2000000
    (single ∧ ¬pair ↔ 1980001≤allocated ∧ allocated≤1990000) ∧
    (single → allocated<2000000) ∧
    (allocated=1990000 → single ∧ ¬pair) := by omega

--@ 10731 10735 23606 | 最终抵税先抵后退或结转，错误把同一余额两次使用的差值为超额正部，零差当且仅当抵税不超过剩余税 | 2026公司，四元支出单位，16.05核准已完成，排除抵扣欠款，830 CMR 62.6W.1(6)二择一，结转面值限随后五税年未折现
theorem creditElection (quarters liability : Nat) (carry : Bool) :
    let authorized := min quarters 100000
    let paid := min liability authorized
    let refund := if carry then 0 else authorized-liability
    let forward := if carry then authorized-liability else 0
    let twice := paid + 2*(authorized-liability)
    paid+refund+forward=authorized ∧
    twice-(paid+refund+forward)=authorized-liability ∧
    ((twice=authorized) ↔ authorized≤liability) ∧
    (refund=0 ∨ forward=0) := by
  cases carry <;> simp <;> omega


--@ 10697 10698 | 重点环境区已由秘书指定即入定义，但程序仍须发布结果，未公告与未指定需要区分 | 前三步提名、审查和听证已办，决定作出且为肯定与否另输，限EOEEA内机构后续关注，不主张未发布亦已对外生效
theorem criticalArea (designated published eea : Bool) :
    let internal := designated ∧ eea
    let closed := published
    (internal ∧ ¬closed ↔ eea ∧ ¬published ∧ designated) ∧
    (closed ∧ ¬internal ↔ published ∧ (¬eea ∨ ¬designated)) := by grind

--@ 10724 10725 | 水工基金私人申请主体的宽定义不等于目的条明列私人坝主，借款申请获批后还须签约才是借款人 | 已申请的私人非公益法人，非地方机关，贷款已决定或未决定均考虑，只比明列范围，不裁基金给付
theorem infrastructureLoan (owner award agreement : Bool) :
    let borrower := award ∧ agreement
    (owner ∧ ¬borrower ↔ owner ∧ (¬award ∨ ¬agreement)) ∧
    (award ∧ ¬borrower ↔ award ∧ ¬agreement) ∧
    ((¬owner ∧ borrower) ↔ award ∧ ¬owner ∧ agreement) := by grind

--@ 10740 10741 | 属EEA且因项目或政策职权列入网络机构，授予CZM程序地位仍须明定备忘录及书面请求 | 限影响实施的程序，EEA单位，排除其他联邦列名途径；另有规定的资格不论
theorem agencyStanding (coastal statutory program express written : Bool) :
    let network := coastal ∨ statutory ∨ program
    let standing := network ∧ express ∧ written
    (network ∧ ¬standing ↔ network ∧ (¬express ∨ ¬written)) ∧
    (standing ∧ ¬coastal ↔ ¬coastal ∧ (statutory ∨ program) ∧ express ∧ written) := by grind

--@ 10741 10768 10776 | 在保护区内既有许可法要求保护生态或外观，涉海洋规划的获授权一致性审查仍覆盖区外影响项目 | 固定法定活动且适用规划标准，内外指沿海区内外，固定影响保护区，生态、外观为已达显著或其他危及门，比较两项义务，不推自动拒证或另生救济
theorem coastEffects (inside affects approved ecology appearance : Bool) :
    let review := approved ∧ (inside ∨ affects)
    let risk := ecology ∨ appearance
    (review ∧ risk ∧ ¬inside ↔ approved ∧ affects ∧ ¬inside ∧ (ecology ∨ appearance)) ∧
    (risk ∧ ¬review ↔ risk ∧ (¬approved ∨ (¬inside ∧ ¬affects))) := by grind

--@ 10754 10756 | 港区航道有两个授权工程时设计深度取较深项；错用均值将排除一部分已达二十英尺单项门的航道 | 授权文件整英尺，平均低潮口径，其余连接与用途条件固定，仅测试深度一门，保留实质相符认定
theorem channelDepth (deep shallow : Nat) (order : shallow≤deep) :
    let design := max deep shallow
    (20≤design ∧ ¬40≤deep+shallow ↔
      20≤deep ∧ deep≤39 ∧ shallow<20 ∧ shallow≤39-deep) ∧
    (20≤shallow → 40≤deep+shallow ∧ 20≤design) := by omega

--@ 10756 | 港区两地合看时道路与公用设施邻近各有出处而逐地均失败，恰为互补两种组合 | 依25.04(3)同一协调规划单元，以任一地有即视单元邻近作假设；路轨与供水排水分别配对，其余条地形岸线等均足
theorem portGrouping (roadA utilityA roadB utilityB : Bool) :
    let together := (roadA ∨ roadB) ∧ (utilityA ∨ utilityB)
    let separate := (roadA ∧ utilityA) ∨ (roadB ∧ utilityB)
    ((together ∧ ¬separate) ↔
      (roadA ∧ ¬utilityA ∧ ¬roadB ∧ utilityB) ∨ (¬roadA ∧ utilityA ∧ roadB ∧ ¬utilityB)) ∧
    (separate → together) := by grind

--@ 10757 10758 | 新港区默认含整条界路，但旧项目须公示前已启动91章公众期且其余申请全已受理才免新划入 | 项目只在该路，另定不含为明文排除，时间按日；取最晚必要申请受理日，至少一项，已提交，未裁证件合法性
theorem boundaryProject (comment acceptance notice : Nat) (excluded : Bool) :
    let exceptionApplies := comment<notice ∧ acceptance<notice
    let applies := ¬excluded ∧ ¬exceptionApplies
    (applies ↔ ¬excluded ∧ notice≤max comment acceptance) ∧
    (applies ∧ comment<notice ↔ ¬excluded ∧ comment<notice ∧ notice≤acceptance) := by grind

--@ 10758 | 提交意见与书面要求通知并附地址为两条独立送达门，书面陈述不另要求该请求门 | 非另列本须通知者且CZM未特别指定，必须不晚于公示日发出，书面意见已依法提交
theorem boundaryNotice (comment request address : Bool) (sent published : Nat) :
    let recipient := comment ∨ (request ∧ address)
    ((recipient ∧ ¬address) ↔ comment ∧ ¬address) ∧
    (recipient ∧ ¬(recipient → sent≤published) ↔
      published<sent ∧ (comment ∨ (request ∧ address))) := by grind

--@ 10795 10800 | 费用与名录的使用者定义均排除仅有地权利益的业主，出租人另参与经营不得仅凭地权排除 | 列明行业及物质和行为已核，私企，经营人不能同时仅有不动产利益；非证明具体缴费
theorem passiveLandlord (owner operator interest : Bool) :
    let passive := owner ∧ ¬operator ∧ ¬interest
    let fee := (owner ∨ operator) ∧ ¬passive
    let listed := operator ∨ (owner ∧ (interest ∨ operator))
    (fee ↔ listed) ∧ ((owner ∨ operator) ∧ ¬fee ↔ passive) ∧
    (fee ∧ ¬operator ↔ owner ∧ interest ∧ ¬operator) := by grind


--@ 10833 10841 | 同一票数可能足以通过许可及纪律两种门槛，却不足以改规则或准驳豁免 | 分别在适用的会议比较，合法召集且足额，处分排除偏见、参与调查或利益冲突者，全体与出席人数分开，不推实际表决
theorem boardDenominators (all present eligible votes : Nat) (attend : votes≤present)
    (canVote : votes≤eligible) (p : present≤all) (q : eligible≤all) :
    let full := all<2*votes
    let discipline := eligible<2*votes
    let license := present<2*votes
    (license ∧ discipline ∧ ¬full ↔ max present eligible<2*votes ∧ 2*votes≤all) ∧
    (votes≤min present eligible ∧ (full → license ∧ discipline)) ∧
    (votes=5 ∧ all=11 ∧ present=9 ∧ eligible=8 → license ∧ discipline ∧ ¬full) := by omega

--@ 10834 | 对外部非本人，免公开的个人数据即使委员会拟酌情公布也须授权或本人同意 | 个人数据依66A独立认定，只比较披露限制和酌准，授权含合法相容规章，其他禁令不论
theorem confidentialAccess (exempt personal lawful consent willing : Bool) :
    let permitted := ¬personal ∨ lawful ∨ consent
    let release := exempt ∧ willing ∧ permitted
    (exempt ∧ willing ∧ ¬release ↔ exempt ∧ willing ∧ personal ∧ ¬lawful ∧ ¬consent) ∧
    (release ∧ personal ∧ ¬lawful → consent ∧ willing) := by grind

--@ 10835 10837 10841 10844 | 复申六个月内可沿用推荐信，已交学历资料不必重交，仍须新表及足额付费，豁免不及费用 | 无禁申，公告发出起算，按相应日是否已越六月门输入，电邮交件且未另指定，法定支付方式，余件齐
theorem reapply (withinSix newReferences newForms tuitionPetition : Bool) (paid due : Nat) :
    let reuse := withinSix ∨ newReferences
    let gate := reuse ∧ newForms ∧ paid=due
    let lax := reuse ∧ newForms ∧ (paid=due ∨ tuitionPetition)
    (lax ∧ ¬gate ↔ reuse ∧ newForms ∧ paid≠due ∧ tuitionPetition) ∧
    (gate ∧ ¬newReferences ↔ withinSix ∧ newForms ∧ paid=due ∧ ¬newReferences) := by grind

--@ 10836 10839 10840 10848 10849 19852 | 申请人听证邮寄以邮戳视为提交，若放弃条款另按实收，则结果只在邮戳及时实收逾期段分离 | 条件式适用19H，固定有资格且时限为合理上限21日；不适考决定以电邮送出即发即收；完整书面主张，次日起21日含末日，顺延到首开门日，未获另延；两种读法不裁优先
theorem appealMail (sent closed post arrived : Nat) (transport : post≤arrived) :
    let issued := sent
    let received := issued
    let deadline := received+21+closed
    let timely := post≤deadline
    let waiverByReceipt := deadline<arrived
    let waiverByFiling := ¬timely
    ((waiverByReceipt ↔ waiverByFiling) ↔ arrived≤deadline ∨ post>deadline) ∧
    (waiverByReceipt ∧ ¬waiverByFiling ↔ post≤deadline ∧ deadline<arrived) ∧
    (post=sent+21 ∧ arrived=post+2 → (waiverByReceipt ↔ closed<2) ∧ timely) := by omega

--@ 10835 10836 10848 | 同一闭门时段的邮戳与非办公时电邮提交在顺延与次工作日合并计算时可同属及时 | 假定首开门日也是下一工作日，间隔无更早工作日，合法邮寄和书面电邮，单论3.07拟制提交
theorem reopening (lastDay opened nextBusiness : Nat) (roll : lastDay≤opened)
    (same : opened=nextBusiness) :
    let original := lastDay
    let mail := original
    let email := nextBusiness
    (mail≤opened ∧ email≤opened) ∧
    (mail≤original ∧ ¬email≤original ↔ lastDay<opened) := by omega

--@ 10842 10843 10846 | 标准与替代学历轨道导致许可必拒条件分离，近五年相关经验三年是共同瓶颈 | 比较两申请人各具相应学历，合格经验已按兼职折算整年，其他申请条件充足，考试通过另输，不推满足即发证
theorem experienceTracks (total relevant recent : Nat) (passed : Bool) :
    let reject (a b : Nat) := ¬(a≤total ∧ b≤relevant ∧ 3≤recent ∧ passed)
    (reject 14 7 ∧ ¬reject 8 5 ↔
      passed ∧ 3≤recent ∧ 8≤total ∧ 5≤relevant ∧ (total<14 ∨ relevant<7)) ∧
    (recent≤2 → reject 8 5 ∧ reject 14 7) ∧ (reject 8 5 → reject 14 7) := by grind

--@ 10841 10847 10850 | 常规续照中最后六月整门一分课程结转限六分且不得复用；豁免教育也不能代付费 | 持续在照，非首续、失效或90日延长，普通三年段，课程类别等另足，前期未用，按期交表，按最多可转判可行性
theorem renewalCredits (earned unused : Nat) (paid waived : Bool) :
    let aggregate := earned+min unused 6
    let possible := paid ∧ (waived ∨ 36≤aggregate)
    (possible ↔ paid ∧ (waived ∨ (30≤earned ∧ 36≤earned+unused))) ∧
    (paid ∧ ¬waived ∧ 36≤earned+unused ∧ ¬possible ↔
      paid ∧ ¬waived ∧ 36≤earned+unused ∧ earned<30) := by grind

--@ 10851 10852 10855 10863 | 超能力服务的合理专业协助例外不消除利益导致的失范，任何知情者仍可据此投诉 | 均为持证者，利益指所有权、报酬或留任已影响至不达标；不由违反本身推出私人诉权或处分
theorem professionalGrievance (outside relied qualified financial : Bool) :
    let conduct := outside ∧ ¬(relied ∧ qualified)
    let grievance := conduct ∨ financial
    ((grievance ∧ outside ∧ ¬conduct) ↔ outside ∧ relied ∧ qualified ∧ financial) ∧
    (¬grievance ↔ ¬financial ∧ (¬outside ∨ (relied ∧ qualified))) := by grind

--@ 10856 10857 10858 | 书面签日请求满足形式不保证裁量发出，已发须送副本，事实重大误遗漏可使拘束力落空 | 固定请求人持证且本人的后续程序，余形式已足；拘束限未改撤、本人善意信赖，非论所有刑案抗辩
theorem advisoryCopy (written signedDated chosen material goodFaith current : Bool) :
    let copyDue := written ∧ signedDated ∧ chosen
    let binding := copyDue ∧ ¬material ∧ goodFaith ∧ current
    (copyDue ∧ ¬binding ↔ copyDue ∧ (material ∨ ¬goodFaith ∨ ¬current)) ∧
    (binding → written ∧ signedDated ∧ chosen ∧ current) ∧
    (written ∧ signedDated ∧ ¬copyDue ↔ written ∧ signedDated ∧ ¬chosen) := by grind


--@ 10854 | 关联利益引起异议仅要求提出终止选项，无法履责才触发终止委任；互冲报酬全体同意例外不能自动替代后者 | 同址，显著利益已扣除全职薪酬福利，全部披露，终止门限自认利益致不能履责，异议指客户或雇主异议
theorem professionalConflict (substantial objection incapable unanimous : Bool) :
    let offer := substantial ∧ objection
    let terminate := substantial ∧ incapable
    (offer ∧ ¬terminate ↔ substantial ∧ objection ∧ ¬incapable) ∧
    (unanimous ∧ terminate ∧ ¬offer ↔ unanimous ∧ substantial ∧ incapable ∧ ¬objection) := by grind

--@ 10861 10863 10864 10866 | 非持照者仅广告自称即可受投诉及纪律管辖；调查组建议处分应附补充意见，仍可能被其余委员驳回 | 投诉已受理、已组队、未发回，两组对根据是否充足分判；驳回须通知双方，警告并非纪律
theorem complaintRecord (acts advertises holds recommends otherMembers : Bool) :
    let covered := acts ∨ advertises ∨ holds
    let extra := covered ∧ recommends
    let dismiss := covered ∧ ¬otherMembers
    (extra ∧ dismiss ↔ covered ∧ recommends ∧ ¬otherMembers) ∧
    (¬acts ∧ advertises → covered ∧ (dismiss ↔ ¬otherMembers)) ∧
    (covered ∧ ¬extra ∧ ¬dismiss ↔ covered ∧ ¬recommends ∧ otherMembers) := by grind

--@ 10864 10866 10868 10870 | 建议事实裁判与处分建议分工，未及时答复也可触发检方建议；组员不得参与终局 | 已立纪律程序，检方是组内律师；终局表决人另固定无其他排除，实体建议充分门以终局认定输入，非以调查组初步建议代替
theorem decisionRoles (team lawyer onBoard sufficient defaulted : Bool)
    (staff : lawyer → team) :
    let vote := onBoard ∧ ¬team
    let memo := lawyer ∧ (sufficient ∨ defaulted)
    (memo → ¬vote) ∧
    (memo ∧ ¬sufficient ↔ lawyer ∧ defaulted ∧ ¬sufficient) ∧
    (vote ∧ team → False) := by grind

--@ 10868 10870 | 书面证言欠缺交叉询问且无合意须排除；对建议裁判及时异议仍有答辩期，逾九十日目标不自动终局 | 已交书面证言，无特别延长，异议期30、答复期20日，固定建议已送，终局须另投票发布
theorem recommendedRecord (cross agreed voted issued : Bool) (objection reply elapsed : Nat) :
    let exclude := ¬cross ∧ ¬agreed
    let final := voted ∧ issued
    (exclude ∧ objection≤30 ∧ reply≤20 ↔
      ¬(cross ∨ agreed) ∧ max (objection+20) (reply+30)≤50) ∧
    (elapsed>90 ∧ ¬final ↔ elapsed>90 ∧ (¬issued ∨ ¬voted)) := by grind

--@ 10869 10875 19852 | 紧急停牌可即行，但申请必要性听证推迟告知客户的证明义务至维持时，普通停牌九十日另有硬门 | 已作停牌令，紧急案有迫近危险且已启动裁决、未另令，机会须七日内，客户取原令时，非撤销，末日开门
theorem suspensionLetter (summaryOrder requested upheld : Bool) (days hearing : Nat) :
    let document := if summaryOrder then ¬requested ∨ upheld else 90≤days
    let opportunity := summaryOrder → hearing≤7
    (summaryOrder ∧ ¬document ↔ summaryOrder ∧ requested ∧ ¬upheld) ∧
    (days<90 ∧ document ∧ opportunity ↔
      days<90 ∧ summaryOrder ∧ (¬requested ∨ upheld) ∧ hearing≤7) := by
  cases summaryOrder <;> simp <;> grind

--@ 10871 10872 10873 | 单一漏缴费事由依预告补正时须终止该项程序，另案调查中自愿交还仍需同意，协议放弃另限接受事项 | 已依法提前七日预告，另案纪律调查持续，协议仅提出不等于接受，二程序不互代
theorem cureAndSettlement (paid consent accepted : Bool) (cureDay : Nat) :
    let noHearingRoute := ¬(paid ∧ cureDay≤7)
    let barred := ¬consent
    let waiveFurther := accepted
    (¬noHearingRoute ∧ barred ∧ ¬waiveFurther ↔ paid ∧ cureDay≤7 ∧ ¬consent ∧ ¬accepted) ∧
    (paid ∧ waiveFurther ∧ ¬consent → (noHearingRoute ↔ 7<cureDay) ∧ barred) := by grind

--@ 10862 10874 10894 10896 10897 | 同列公开非活跃名单，任意转入者两年内通知复职与因失能转入者证明能力并满足请求间隔的资格并不相同 | 非1999过渡，均缴年费且在两年内已交书面表示，后者只有请求资格；两年内未实际恢复则后者执照失效
theorem inactiveRegister (directed demonstrates interval restored : Bool) :
    let noticePath := ¬directed
    let petition := directed ∧ demonstrates ∧ interval
    let lapses := directed ∧ ¬restored
    (¬noticePath ∧ ¬petition ↔ directed ∧ (¬demonstrates ∨ ¬interval)) ∧
    (petition ∧ lapses ↔ directed ∧ demonstrates ∧ interval ∧ ¬restored) ∧
    ¬(noticePath ∧ lapses) := by grind

--@ 10876 10877 10879 10880 10881 19851 | 三种不经先行违规通知的罚款通道独立，均不能追溯至要求生效或约束本人之前 | 未发先行通知，不替代另发拟罚通知；重复模式和显著后果已依法认定，故意还须排除错误；裁量
theorem withoutPrior (effective bound patternFound willful error substantial : Bool) :
    let bypass := patternFound ∨ (willful ∧ ¬error) ∨ substantial
    let gate := effective ∧ bound ∧ bypass
    (gate ∧ ¬patternFound ∧ ¬substantial ↔
      effective ∧ bound ∧ ¬patternFound ∧ willful ∧ ¬error ∧ ¬substantial) ∧
    (gate ∧ error ↔ effective ∧ bound ∧ error ∧ (patternFound ∨ substantial)) ∧
    (bypass ∧ ¬gate ↔ bypass ∧ (¬bound ∨ ¬effective)) := by grind

--@ 10878 10879 19851 | 先行通知路径下及时合格书面计划能改变判断，四年两次异项或五年一次同项仅是模式考量 | 取8.03未完成亦未提案读法，固定已送达具合理期限通知且行为时受约束，持续或再犯含届期日，模式认定另看威胁干扰诸因素
theorem correctionPlan (cured proposal continues : Bool) (same other : Nat) :
    let path := ¬(cured ∨ proposal) ∧ continues
    let historyFlag := same≥1 ∨ other≥2
    (continues ∧ ¬cured ∧ ¬path ↔ continues ∧ ¬cured ∧ proposal) ∧
    (path ∧ ¬historyFlag ↔ continues ∧ ¬cured ∧ ¬proposal ∧ same=0 ∧ other≤1) := by grind

--@ 10875 10882 10883 10884 19851 | 两名客户漏告分两违反；若同项聚合处罚还受千元总限，逐项上限会多放入共同超额区 | 比较两个一般非19D罚额同时受19G(1)(c)(iii)合计限制之情形，整数美元，各项可罚且拟罚，不断言所有分案均聚合
theorem twoClients (first second : Nat) :
    let separate := 100≤first ∧ first≤1000 ∧ 100≤second ∧ second≤1000
    let joint := separate ∧ first+second≤1000
    (joint ↔ 100≤min first second ∧ first+second≤1000) ∧
    (separate ∧ ¬joint ↔ 100≤min first second ∧ max first second≤1000 ∧ first+second>1000) ∧
    (first=501 ∧ second=500 → separate ∧ ¬joint) := by omega

--@ 10865 10886 10887 19851 | 普通投诉会议可酌邀，拟罚前机会则强制，未授权执业同时除外于前置机会和补课替罚 | 已拟罚后有终局，普通会议邀请另输；非19D者书面选择以终局发出起二十一日内到达，未展期，逾期按放弃，选课未完成仍应全付并自选择计息
theorem remedialOption (unauthorized written successful invited : Bool) (arrival : Nat) :
    let priorMeeting := ¬unauthorized
    let elected := ¬unauthorized ∧ written ∧ arrival≤21
    let interest := elected ∧ ¬successful
    (elected → priorMeeting) ∧
    (invited ∧ ¬priorMeeting ↔ invited ∧ unauthorized) ∧
    (priorMeeting ∧ ¬elected ↔ ¬unauthorized ∧ (¬written ∨ 21<arrival)) ∧
    (interest ↔ priorMeeting ∧ written ∧ arrival≤21 ∧ ¬successful) := by grind

--@ 10885 10887 10888 10889 19840 19851 | 拟罚通知须解释金额因素，其他合理因素也须列出，部门法定电子送达选项并未写入专业委员会三类送达 | 比较16与8.14明列范围，保留19G(1)(b)转准用问题，不裁电子效力；固定仅普通电邮且16项电子方式合法或依法当面，其他要件足
theorem penaltyService (electronic additional explained enumerated : Bool) :
    let contents := explained ∧ (additional → enumerated)
    let departmentList := contents ∧ (electronic ∨ ¬electronic)
    let boardList := contents ∧ ¬electronic
    (departmentList ∧ ¬boardList ↔ electronic ∧ explained ∧ (¬additional ∨ enumerated)) ∧
    (¬contents ∧ explained ↔ explained ∧ additional ∧ ¬enumerated) := by grind

--@ 10839 10890 10891 10892 19840 19851 | 拟罚听证可只争金额，此时无须证明未否认事实；否认事实则由委员会按优势证据证明 | 单项、挂号回执送达，以邮戳为发出，依8.16起二十一日内委员会实收，书面符合801，无改动或延展，末日开门
theorem amountOnly (post delivered response : Nat) (later : post≤delivered)
    (denial excess : Bool) :
    let preserved := response≤post+21 ∧ (denial ∨ excess)
    let proveFact := preserved ∧ denial
    (preserved ∧ ¬proveFact ↔ response≤post+21 ∧ excess ∧ ¬denial) ∧
    (response≤delivered+21 ∧ (denial ∨ excess) ∧ ¬preserved ↔
      (denial ∨ excess) ∧ post+21<response ∧ response≤delivered+21) ∧
    (proveFact → response≤delivered+21) := by grind


--@ 13405 13407 13415 | 水务机关裁决程序的听证机会须有法律依据，职员申诉等除外，修订通常自公布日起用 | 特定个人权义须听证后决定，除外含仅议诉讼、合意劳动仲裁、职员申诉、任命职位分类分配；假定事件决定适用版本，无另定
theorem adjudicatoryScope (law grievance other : Bool) (published event : Nat) :
    let hearing := law ∧ ¬(grievance ∨ other)
    let revised := hearing ∧ published≤event
    (hearing ∧ ¬revised ↔ law ∧ ¬grievance ∧ ¬other ∧ event<published) ∧
    (revised ∧ event≤published ↔ hearing ∧ event=published) := by grind

--@ 13407 13408 13410 13419 | 律师签状视为出庭但可声明例外，法定参与权还须出庭形成当事人，获准介入独立成立 | 非指名者，代理权限和签署日期联系资料已足，除此无出庭，单获参与不等于介入，不影响挑战拒绝介入决定
theorem partyStatus (entitled signed disclaimed intervened : Bool) :
    let appearance := signed ∧ ¬disclaimed
    let party := (entitled ∧ appearance) ∨ intervened
    (party ∧ ¬appearance ↔ intervened ∧ (¬signed ∨ disclaimed)) ∧
    (entitled ∧ signed ∧ ¬party ↔ entitled ∧ signed ∧ disclaimed ∧ ¬intervened) := by grind

--@ 13411 13412 | 偏见回避动议未引起自行回避时，其支持资料须入卷，入卷与全体在场各独立排除单方提交禁令 | 及时充分且附宣誓书，由动议人提交争点材料，不含内部纯行政磋商；回避时须另派主持者
theorem recusalRecord (withdrew recorded allPresent : Bool) :
    let defective := ¬withdrew ∧ ¬recorded
    let exParte := ¬(recorded ∨ allPresent)
    (defective ∧ ¬exParte ↔ ¬withdrew ∧ ¬recorded ∧ allPresent) ∧
    (exParte ∧ ¬defective ↔ withdrew ∧ ¬allPresent ∧ ¬recorded) := by grind

--@ 13413 13414 | 应保密时删名址不消灭办公时间公众查阅权，同求规则与决定汇编副本应分别按主管费率计算 | 无另法，取主管分别规定的整分按页费率、同份一页各一，无加项，非推定两费率相等
theorem publicCopies (decisionFee rulesFee : Nat) (hours privacy : Bool) :
    let redactedAccess := hours ∧ privacy
    let total := decisionFee+rulesFee
    (redactedAccess ∧ total>2*rulesFee ↔ hours ∧ privacy ∧ decisionFee>rulesFee) ∧
    (total=2*rulesFee ↔ decisionFee=rulesFee) := by grind

--@ 13416 | 水务机关答辩例外须原处分时同时披露事实与法源，主持人仍可命答辩；默认两段二十一日不可互借 | 书面请求有权提出且仅适用默认，收通知为零日，答辩不早于提交，不延展；主持人命令另定期限不在算例
theorem answerException (facts law ordered : Bool) (claim answer : Nat) (order : claim≤answer) :
    let required := ordered ∨ ¬(facts ∧ law)
    let both := claim≤21 ∧ (required → answer≤claim+21)
    (required ∧ both → answer≤42) ∧
    (both ∧ answer>42 ↔ claim≤21 ∧ facts ∧ law ∧ ¬ordered ∧ answer>42) ∧
    (required ∧ claim≤21 ∧ answer≤42 ∧ ¬both ↔
      required ∧ claim≤21 ∧ claim+21<answer ∧ answer≤42) ∧
    (both → answer-claim≤answer) := by grind

--@ 13417 13420 | 撤案或简易裁决动议请求听证通常不得跳过，延误不可弥补损害例外；无机会即时异议另有三日期限 | 对书面动议，反对中及时请求，损害以卷证可见并限列举对象，事后异议以获通知时另计，未延展
theorem heardMotion (special harm : Bool) (opposition later : Nat) :
    let hear := special ∧ opposition≤10 ∧ ¬harm
    (hear ∧ later>3 ↔ special ∧ ¬harm ∧ later>3 ∧ opposition≤10) ∧
    (hear ∧ later≤3 ↔ special ∧ ¬harm ∧ max opposition (later+7)≤10) := by grind

--@ 13418 13421 | 取证传唤非当事人需证明合理替代来源不足；即便动议与实际取证两段预告合计十五日也不能互补 | 按1.25转引至1.22(4)(b)，已通知所有必要主体且余项满足，假定获准后才作第二段预告，非自动签发
theorem subpoenaLead (motion deposition : Nat) (alternative : Bool) :
    let gate := 10≤motion ∧ 5≤deposition ∧ ¬alternative
    (gate → 15≤motion+deposition) ∧
    (motion+deposition=15 → (gate ↔ motion=10 ∧ ¬alternative)) ∧
    (motion≥10 ∧ deposition≥5 ∧ ¬gate ↔ motion≥10 ∧ deposition≥5 ∧ alternative) := by grind

--@ 13422 13423 | 未听亦未读者占多数且有请求的拟决定通常强制门，不适用已批和解终局；当事人放弃请求与机关出文可并存 | 全部已提出和解，批准与否按法益审查，未批回普通程序；只算强制门，另有裁量发布、局长签名和七日异议
theorem settlementFinal (unread officials : Nat) (sensible : unread≤officials) (request approved : Bool) :
    let normal := request ∧ officials<2*unread
    let compulsory := normal ∧ ¬approved
    let waiver := approved
    let finalOrder := approved
    (normal ∧ ¬compulsory ↔ request ∧ officials-unread<unread ∧ approved) ∧
    (waiver → finalOrder ∧ ¬compulsory) ∧
    (officials=2*unread → ¬compulsory) := by grind


--@ 13424 13428 13430 13463 | 经市政支管间接排放与直接同受管辖，国家分类标准设施无排放仍可能须持证 | 在区内、工业，专条豁免及已覆盖替代许可均排除；无排放仅测营运持证，非推其他义务
theorem categoricalOperation (direct tributary category : Bool) :
    let discharging := direct ∨ tributary
    let needed := discharging ∨ category
    (needed ∧ ¬discharging ↔ category ∧ ¬direct ∧ ¬tributary) ∧
    (needed ∧ ¬direct ∧ ¬category ↔ tributary ∧ ¬direct ∧ ¬category) := by grind

--@ 13432 13436 13441 | 重大工业用户联邦报告义务独立，事故先双向电话后书面，突发排放与普通书面时限相差十日 | 区内且联邦应报，单次已触发事件，双机关即时电话，获准电子且法定代表电子签名、认证，书面取较晚到达日
theorem incidentReports (federal verified certified : Bool) (authority municipality : Nat) :
    let meets (days : Nat) := federal ∧ verified ∧ certified ∧ authority≤days ∧ municipality≤days
    (meets 15 ∧ ¬meets 5 ↔ federal ∧ verified ∧ certified ∧
      5<max authority municipality ∧ max authority municipality≤15) ∧
    (meets 5 → meets 15) := by grind

--@ 13431 13433 13439 | 要求自费装计量器的持证经营者普通计量记录三年与分离器日志六年起点相同，未决执法或上诉可消除差异 | 同日建档，同涉一执法，整数周年坐标，终结与上诉期均给定，记录保持到较晚门，排除另令
theorem enforcementHold (conclusion appeals : Nat) :
    let hold := max conclusion appeals
    let meter := max 3 hold
    let logbook := max 6 hold
    ((meter=logbook) ↔ 6≤conclusion ∨ 6≤appeals) ∧
    (logbook-meter=3 ↔ conclusion≤3 ∧ appeals≤3) ∧
    (meter≤logbook) := by omega

--@ 13434 13435 | 照片保密请求不消灭提交义务，拒绝保密后十日暂缓公开，拒绝不等于即可公开 | 依法已要求提供，按经过整日计，假定无另项例外或上诉保全，材料支持十五日内提交，受公共查阅请求
theorem photographDelay (filed provided : Bool) (afterDenial : Nat) :
    let held := filed ∧ afterDenial<10
    let openNow := provided ∧ ¬held
    (provided ∧ ¬openNow ↔ provided ∧ filed ∧ afterDenial≤9) ∧
    (filed ∧ openNow ↔ filed ∧ provided ∧ 10≤afterDenial) := by grind

--@ 13442 13443 13446 13447 | 达最严日限不消除另期上限、组合危害与以稀释代替处理禁令 | 固定合法认定处及单位，排除另定点，三数为国家、州地、机关许可同量纲上限，危害等事先独立认定，不涉及技术参数
theorem independentBars (used federal localCap order : Nat) (periodSafe jointHarm dilution : Bool) :
    let daily := used≤min federal (min localCap order)
    let combined := daily ∧ periodSafe ∧ ¬jointHarm ∧ ¬dilution
    (daily ∧ ¬combined ↔ used≤federal ∧ used≤localCap ∧ used≤order ∧
      (¬periodSafe ∨ jointHarm ∨ dilution)) ∧
    (combined → used≤order ∧ ¬dilution) := by grind

--@ 13448 13449 13453 13461 | 商业清运许可与市级许可均合规仍可能违反两服务区的来源隔离，市镇亦须保证合规 | 来源与目的各仅都会区或Clinton之一，经过市镇系统，非早期宽限，不裁实际危害
theorem serviceArea (fromMetro toMetro commercial municipal : Bool) :
    let permits := commercial ∧ municipal
    let compatible := (toMetro → fromMetro) ∧ (¬toMetro → ¬fromMetro)
    (permits ∧ ¬compatible ↔ commercial ∧ municipal ∧ fromMetro≠toMetro) ∧
    ((compatible ∧ toMetro) ↔ toMetro ∧ fromMetro) := by cases fromMetro <;> cases toMetro <;> simp

--@ 13450 13454 13465 13466 | 产生者许可明列运送及地点与承运者记录是两类义务，指定承运商时仅有运输授权不足 | 固定工业混合物经储罐转运，无替代许可，产生者许可另加服务费和指定承运者条款，承运证要求留档，仅比较这些项
theorem namedCarrier (haul site named records fee : Bool) :
    let producer := haul ∧ site ∧ named ∧ fee
    let complete := producer ∧ records
    (haul ∧ site ∧ ¬complete ↔ haul ∧ site ∧ (¬named ∨ ¬records ∨ ¬fee)) ∧
    (producer ∧ ¬complete ↔ producer ∧ ¬records) ∧
    (records ∧ fee ∧ ¬complete ↔ records ∧ fee ∧ ¬(haul ∧ site ∧ named)) := by grind

--@ 13452 13468 | 双证企业共同张贴规章与两证后，车辆副本与指定岗位人员副本仍按不同集合检查 | 已通知雇员承包人及张贴永久责任人告示，每车每名预处理人员各一，按实际有副本的对象去重计数
theorem copyRecipients (vehicles workers carsSupplied personsSupplied : Nat)
    (h : carsSupplied≤vehicles) (j : personsSupplied≤workers) :
    let compliant := carsSupplied=vehicles ∧ personsSupplied=workers
    (compliant ↔ carsSupplied+personsSupplied=vehicles+workers) ∧
    (¬compliant ∧ carsSupplied=vehicles ↔ carsSupplied=vehicles ∧ personsSupplied<workers) := by omega

--@ 13455 13456 13457 | 同一新接入又改条例，拟直排者须识别，施工前修证与改例提前六十日通知各自必要 | 同日施工并改例，按整日且修证须早于施工，已识别与否独立输入，未假定修证就是通知
theorem municipalChange (advance amendmentLead : Nat) (identified : Bool) :
    let complied := identified ∧ amendmentLead>0 ∧ advance≥60
    (complied ↔ identified ∧ 60≤min (amendmentLead+59) advance) ∧
    (advance=60 ∧ ¬complied ↔ advance=60 ∧ (¬identified ∨ amendmentLead=0)) := by grind

--@ 13458 13459 13460 13462 | 市镇有保障无损害义务，受命年公示及持证定期报告独立；弥补额外损失不能仅从违反推出 | 只三类义务，公示含前十二个月严重违规及处置摘要，损害为辖内归因，补偿需实际额外成本且合理，非自动开征
theorem costRecovery (ordered publication reports harm cost : Bool) :
    let failure := (ordered ∧ ¬publication) ∨ ¬reports ∨ harm
    let recovery := failure ∧ cost
    (reports ∧ ¬harm ∧ recovery ↔ reports ∧ ¬harm ∧ cost ∧ ordered ∧ ¬publication) ∧
    (failure ∧ ¬recovery ↔ failure ∧ ¬cost) := by grind

--@ 13429 13464 13467 | 工业用户重大改变须事先通知，持证者加强为至少三十日书面；要求改证还须双投申请并先改证 | 同地营业排放，无替代，实质性改变已认定，未要求重新申请时原证和法规均允许，书面送达整日先期
theorem industrialAmendment (days : Nat) (newForm authority town modified : Bool) :
    let ok := days≥30 ∧ (newForm → authority ∧ town ∧ modified)
    (ok → 0<days) ∧
    (0<days ∧ ¬ok ↔ days>0 ∧ (days<30 ∨ (newForm ∧ ¬(authority ∧ town ∧ modified)))) ∧
    (authority ∧ modified ∧ newForm ∧ 30≤days → (ok ↔ town)) := by grind

--@ 13451 13467 13478 13486 | 清运证资料改变与其他三证数量性质改变的通知范围不同，后三证中一般排放证另以可能重大为门 | 四种独立许可比较同一变化类型，资料改变无其他不符事由，填埋与临建均确定改变，未触发其他门，通知均三十日，排除改证后续
theorem noticeProfile (lead : Nat) (applicationChange substantial : Bool) :
    let septage := applicationChange → 30≤lead
    let regular := substantial → 30≤lead
    let landfill := 30≤lead
    let temporary := 30≤lead
    (septage ∧ regular ∧ ¬(landfill ∧ temporary) ↔
      ¬applicationChange ∧ ¬substantial ∧ lead<30) ∧
    ((¬septage ∨ ¬regular) ↔ lead<30 ∧ (applicationChange ∨ substantial)) := by grind

--@ 13469 | 法定水务区或市镇所有且运营者在被要求分析时，合流或分管能力不足任一即须提出防损安排 | 仅本条特许路径，法定合格所有运营与否、机关已要求与否另输，能力不足按既有峰值，非当然准予
theorem waterPlant (authorized required combined insufficient : Bool) :
    let proposal := authorized ∧ required ∧ (combined ∨ insufficient)
    (authorized ∧ required ∧ ¬proposal ↔ authorized ∧ required ∧ ¬combined ∧ ¬insufficient) ∧
    (proposal ∧ ¬combined ↔ authorized ∧ required ∧ ¬combined ∧ insufficient) := by grind

--@ 13470 13472 13474 | 冲印、食品、牙科三类分别适用日均二万五千或另获重要工业用户通知的排除，单一超限不使其他类别自动排除 | 三个独立不豁免营业点，均依各自工业口径整加仑，牙科不具特别豁免，余门另核，仅计算这项共同排除
theorem groupLimits (photo food dental : Nat) (noticeP noticeF noticeD : Bool) :
    let excluded (flow : Nat) (notice : Bool) := 25000≤flow ∨ notice
    (¬(excluded photo noticeP ∨ excluded food noticeF ∨ excluded dental noticeD) ↔
      max photo (max food dental)≤24999 ∧ ¬noticeP ∧ ¬noticeF ∧ ¬noticeD) ∧
    (photo=25000 ∧ food=24999 ∧ dental=24999 ∧ ¬noticeF ∧ ¬noticeD →
      excluded photo noticeP ∧ ¬excluded food noticeF ∧ ¬excluded dental noticeD) := by grind

--@ 13430 13471 13473 | 附加排放使原组证失格，只有全部附加项目合于一般证时走组合证；获组合证所涵盖部分免单取使用证 | 恰两个附加项目，按10.064逐项适格读法，仅10.062(1)(a)1，均满足物质条件，输入两项目分别审查时的全设施计入流量，不把拆项当减量，其他排除和替代路径均无
theorem combinedPermit (one two : Nat) (received : Bool) :
    let eligible := one<25000 ∧ two<25000
    let covered := eligible ∧ received
    (covered ↔ max one two<25000 ∧ received) ∧
    (one<25000 ∧ ¬eligible ↔ one<25000 ∧ two≥25000) ∧
    (eligible ∧ ¬covered ↔ max one two<25000 ∧ ¬received) := by grind

--@ 13475 13483 13484 | 填埋许可先有环保与地方批准及市镇容量认证，临时施工则须两机关联发且业主与总包均列名 | 对照主体遗漏后果；填埋自费申请合式，临时限合流市镇、无合理另路、无不利、仅施工必要期；机关裁量不论
theorem approvalActors (dep health capacity authority town owner contractor : Bool) :
    let landfill := dep ∧ health ∧ capacity
    let construction := authority ∧ town ∧ owner ∧ contractor
    (landfill ∧ authority ∧ town ∧ ¬construction ↔
      dep ∧ health ∧ capacity ∧ authority ∧ town ∧ (¬owner ∨ ¬contractor)) ∧
    (construction ∧ dep ∧ health ∧ ¬landfill ↔ construction ∧ dep ∧ health ∧ ¬capacity) := by grind

--@ 13479 13480 13481 13482 | 直连须事先取证，业主负担申请及连接费用，首六小时收费下限加发证费使总额五百打底 | 私营业主申请且已依法获证，无豁免、核整小时，合格市镇先审，发证后十日副本另交，其他费用另输
theorem connectionCost (hours other : Nat) :
    let filing := 300+50*(hours-6)
    let total := other+filing+200
    (total=other+500 ↔ hours≤6) ∧
    total=other+200+50*max hours 6 ∧
    (hours=7 → total=other+550) := by omega

--@ 13487 13488 13489 | 2027财年普通一类SIU初证一至六月许可费折半，监测仍按低档全额；十二类两项全年不折 | 指一个初发证，单设施最多三监测点，须监测报告，非追补，独立许可附加服务费不并入，不把申请信息当成附加费，美元
theorem initialCharge (month : Nat) (valid : 1≤month ∧ month≤12) :
    let normal := (if month≤6 then 3276/2 else 3276)+3796
    let special := 4744+3796
    (special-normal=3106 ↔ month≤6) ∧
    (special-normal=1468 ↔ 7≤month) ∧
    (normal=5434 ∨ normal=7072) ∧ (normal=7072 → 7≤month ∧ month≤12) := by
  dsimp; split <;> omega

--@ 13489 13490 | 书面争费须三十日内提交且按期缴自认额，否则驳回；缴费不免除其他独立责任 | 争议对象为年度两费，已决事项须实质情形变化，账单日期起三十日，两费已计算，不裁迟交滞纳金
theorem chargePetition (file paid : Nat) (previous changed independent : Bool) :
    let live := file≤30 ∧ paid≤30 ∧ (previous → changed)
    (live ∧ independent ↔ max file paid≤30 ∧ (¬previous ∨ changed) ∧ independent) ∧
    (file≤30 ∧ (previous → changed) ∧ ¬live ↔
      file≤30 ∧ (¬previous ∨ changed) ∧ paid>30) := by grind


--@ 13437 13465 13477 13485 | 三种许可都可以另载服务费，提供可供定费的信息不代表实际附加费相同 | 普通、填埋、临建各一，计入三个具体许可是否另有收费条款，取机关确用信息定出的同额正数例，非推一般法无别项收费
theorem specialFees (industrial landfill temporary : Bool) (amount : Nat) (positive : amount>0) :
    let assessment (included : Bool) := if included then amount else 0
    let total := assessment industrial+assessment landfill+assessment temporary
    (total=3*amount ↔ industrial ∧ landfill ∧ temporary) ∧
    (total=0 ↔ ¬(industrial ∨ landfill ∨ temporary)) := by
  cases industrial <;> cases landfill <;> cases temporary <;> simp <;> omega

--@ 13475 13476 13479 13480 13481 | 填埋地直接排入受专条禁止，不能用通常直连发证门替代；填埋申请还要市镇接点图 | 两种许可分别看，普通直连计划与工程师签章齐、工程或地形必要、无潜在不利为输入，无独立否决才可能批准
theorem permitSpecialty (direct plan necessary adverse municipalPlan : Bool) :
    let general := plan ∧ necessary ∧ ¬adverse
    let landfill := municipalPlan ∧ ¬direct
    (general ∧ ¬landfill ↔ plan ∧ necessary ∧ ¬adverse ∧ (¬municipalPlan ∨ direct)) ∧
    (direct ∧ general → ¬landfill) := by grind


--@ 13491 13492 13493 13494 13502 | 请求继续购水触发协商义务，不能由此当然废弃可用本地源；资助新源另要通过修约专控 | 既有合同社区，饮用不适及经济上不能恢复均须DEP宣告，资助还须可行且守法，非承诺必给
theorem localSources (requests unfit unrestorable feasible exclusive : Bool) :
    let negotiate := requests
    let substitution := unfit ∧ unrestorable
    let funding := feasible ∧ exclusive
    (negotiate ∧ ¬substitution ∧ funding ↔
      requests ∧ feasible ∧ exclusive ∧ (¬unfit ∨ ¬unrestorable)) ∧
    (substitution ∧ ¬funding ↔ unfit ∧ unrestorable ∧ (¬feasible ∨ ¬exclusive)) := by grind

--@ 13495 13497 13498 13499 | 续约最长十年，需求预测可及后五年；首交即完整时确认完整与审查两个三十日窗口并行 | 已请求十年契约且后五年可估，提交即收，必备报告齐，期限整日，不将九十日外推为必签日期或延长供水期
theorem reportWindows (submitted completeness review years : Nat)
    (order : submitted≤completeness ∧ submitted≤review) :
    let onTime := submitted≤60 ∧ completeness≤submitted+30 ∧ review≤submitted+30
    (onTime → max completeness review≤90 ∧ submitted≤completeness) ∧
    (submitted=60 → (onTime ↔ max completeness review≤90)) ∧
    (onTime ∧ years=10 → years+5>10 ∧ review-submitted≤30) := by omega

--@ 13499 13500 | 缺陷未妥或计划进度不足才需专门协商；期满无协议可经董事会出初临时令，重发不直接沿用首次六月限 | 已决定采用此路径且临时令必备内容齐，重发为前令届满仍无协议，争议归1.00裁决，不推自动续供
theorem interimSupply (unresolved progress approved : Bool) (months : Nat) :
    let basis := unresolved ∨ ¬progress
    let initial := basis ∧ approved ∧ months≤6
    let renewalGate := basis ∧ approved
    (renewalGate ∧ ¬initial ↔ approved ∧ (unresolved ∨ ¬progress) ∧ 6<months) ∧
    (initial → renewalGate ∧ approved) := by grind

--@ 13501 13503 | 新预测用量不足的修约请愿三十日内书面说明，完全成本计价十二月钟另从最后一个所需市镇启动 | 两个尚待实行的法定市镇，已排除11.00各社区，按月计价、按日通知，两轴独立；收件齐，不评价用量
theorem pricingTrigger (first last implementation answerDays : Nat)
    (notEarlier : max first last≤implementation) :
    let pricing := implementation≤max first last+12
    let response := answerDays≤30
    (pricing ∧ ¬response ↔
      (implementation≤first+12 ∨ implementation≤last+12) ∧ 30<answerDays) ∧
    (pricing → implementation-max first last≤12 ∧ last≤implementation) := by omega

--@ 13506 13507 13508 13509 13510 | 接受部分供水的州机关也在社区定义内；两段自有配水网须各自两年一查，施行前仅指引 | 仅§8(d)供水、均为自有饮用水管段，两个独立完整周期按月，无豁免；1991年7月1日含当日开始
theorem leakCoverage (date first second : Nat) (receives : Bool) :
    let applies := receives ∧ 19910701≤date
    let late := applies ∧ ¬(first≤24 ∧ second≤24)
    (late ↔ receives ∧ 19910701≤date ∧ max first second>24) ∧
    (first=24 ∧ second=25 → (late ↔ applies)) := by grind

--@ 13511 13513 13516 13517 | 每疑点单独留档并附季度申报，非普查发现亦须建档；支持资料应请求开放 | 疑点各不重复，报表及附件按已完整覆盖的地点计，季度终了起三十日，其他内容齐，机关标准表，另求资料
theorem siteReports (survey other attached elapsed : Nat) (request supplied : Bool) :
    let quarterly := attached=survey+other ∧ elapsed≤30
    let access := request → supplied
    (attached=survey ∧ quarterly ∧ access ↔
      attached=survey ∧ other=0 ∧ elapsed≤30 ∧ (¬request ∨ supplied)) ∧
    (quarterly ∧ ¬access ↔ quarterly ∧ request ∧ ¬supplied) := by grind

--@ 13512 | 承包人员一整年经验，社区雇员培训前须三年经验者监督，连续两年未参与原资格失效 | 分别检查承包人和社区职员，经验月份已连续折算，未复训，不把失效同还未完成首次培训
theorem surveyStaff (experience supervisor inactivity : Nat) (trained : Bool) :
    let contractor := 12≤experience
    let municipal := (trained ∧ inactivity<24) ∨ (¬trained ∧ supervisor≥36)
    (contractor ∧ ¬municipal ↔ 12≤experience ∧
      ((trained ∧ 24≤inactivity) ∨ (¬trained ∧ supervisor<36))) ∧
    (trained ∧ supervisor≥36 → (municipal ↔ inactivity<24)) := by grind

--@ 13514 13519 | 特定困难修复豁免可裁量，证明替代方法达目的则须准；五和十五的月限换档不同 | 无冬季延后，不含小型消防栓特例，按已认整单位流量，始终须尽速；仅算原期限未被豁免时是否超期
theorem repairWindow (flow elapsed : Nat) (alternative discretionaryGrant : Bool) :
    let limit := if 15≤flow then 1 else if 5<flow then 2 else 6
    let late := ¬alternative ∧ ¬discretionaryGrant ∧ limit<elapsed
    (elapsed=2 → (late ↔ ¬alternative ∧ ¬discretionaryGrant ∧ 15≤flow)) ∧
    (elapsed=6 → (late ↔ ¬alternative ∧ ¬discretionaryGrant ∧ 5<flow)) ∧
    (alternative → ¬late) := by
  dsimp; split <;> grind

--@ 13504 13518 | 供水协议或临时令与漏损章均有行政裁决通路，罚款分需持续且公然、反复且公然的加重事实 | 分别存在同一社区两争议，持续与反复由有权者分别输入，不人为设次数，罚款仅各条所列裁量入口
theorem repeatedBreach (consistent repeated flagrant : Bool) :
    let contract := consistent ∧ flagrant
    let leakage := repeated ∧ flagrant
    ((contract ↔ leakage) ↔ ¬flagrant ∨ (consistent ↔ repeated)) ∧
    (contract ∧ ¬leakage ↔ consistent ∧ flagrant ∧ ¬repeated) := by grind

--@ 13524 13525 13528 13532 | 执法时择程序版本，违规时检查约束；未来要求亦涵盖但不溯及，1987年5月1日前不入本罚款 | 日期整数序，固定迟延违反且人受其约束、同属职权，程序施行日作参数，只论门槛；无需先发不合规通知
theorem enforcementVersion (effective conduct action rule : Nat) (chronology : conduct≤action) :
    let currentProcedure := effective≤action
    let basis := currentProcedure ∧ 19870501≤conduct ∧ rule≤conduct
    (currentProcedure ∧ ¬basis ↔ effective≤action ∧ conduct<max 19870501 rule) ∧
    (basis ∧ conduct<effective ↔
      max 19870501 rule≤conduct ∧ conduct<effective ∧ effective≤action) ∧
    (basis → rule≤action) := by omega

--@ 13529 13530 13531 13539 | 违规通知可含行政令，令及通知均要告知复议；仅准时完成整改不保证进入罚款排除 | 固定通知要求报告并列措施，已查相同违反，通知可含令但不赋继续违反许可，按时项均判，未满足不推出必罚
theorem noticeCure (deadline completion filed byReport : Nat) (included disclosed orderNotice : Bool) :
    let protectedCase := completion≤deadline ∧ filed≤deadline ∧ byReport≤deadline
    let proper := disclosed ∧ (included → orderNotice)
    (proper ∧ completion≤deadline ∧ ¬protectedCase ↔
      disclosed ∧ (¬included ∨ orderNotice) ∧ completion≤deadline ∧ deadline<max filed byReport) ∧
    (protectedCase → completion≤deadline ∧ filed≤deadline) := by grind

--@ 13526 13527 13532 13536 13416 | 罚款通知按寄出邮戳起三十日取代收件起二十一日默认期；运送九天时日期相同 | 挂号回执无退回，书面主张齐，次日起算，先假定末日均办公，再参数化两边末日顺延天数；二十一日仅错用默认的对照
theorem specificLimit (transit penaltyRoll ordinaryRoll : Nat) :
    let special := 30+penaltyRoll
    let ordinary := transit+21+ordinaryRoll
    ((special=ordinary) ↔ transit+ordinaryRoll=9+penaltyRoll) ∧
    (penaltyRoll=0 ∧ ordinaryRoll=0 →
      (special=ordinary ↔ transit=9) ∧ (special<ordinary ↔ 9<transit)) := by omega

--@ 13524 13533 13535 | 许可处分通知承诺及时复议即停，而复议条不推迟生效；仅合并暂缓与延后生效两个谓词才会在及时未结时不可兼得 | 同一依2.15作出的可复议停证，十工作日内详细书面复议，排除执行先决裁决和解、紧急断供和另准暂缓，前句取通知内容为真实的假设
theorem staySemantics (workingDays : Nat) (written pendingAction : Bool) :
    let trigger := written ∧ workingDays≤10 ∧ pendingAction
    let notice (halt : Bool) := trigger → halt=true
    let timing (delay : Bool) := trigger → delay=false
    (¬(∃ b, notice b ∧ timing b) ↔ trigger) ∧
    (∃ halt delay, notice halt ∧ timing delay) ∧
    (trigger → ∀ halt delay, (notice halt ∧ timing delay ↔ halt=true ∧ delay=false)) := by
  dsimp
  constructor
  · by_cases h : written = true ∧ workingDays≤10 ∧ pendingAction = true <;> simp [h]
  constructor
  · exact ⟨true,false,fun _ => rfl,fun _ => rfl⟩
  · intro h halt delay
    simp [h]

--@ 13533 13535 | 复议阶段若只靠另准暂缓，通知承诺与裁量模型的执行差异恰为及时未结又未获准区间，后续裁决程序不自动停止 | 固定可复议许可处分、有效书面事实陈述，两阶段分算；另准须有效申请与同意，第二阶段须另有动议及主持人裁准
theorem stayStages (day : Nat) (pendingAction asked granted motion ordered : Bool) :
    let pendingTimely := day≤10 ∧ pendingAction
    let automatic := pendingTimely ∨ (asked ∧ granted)
    let discretionary := asked ∧ granted
    let hearingStay := motion ∧ ordered
    (automatic ∧ ¬discretionary ↔ day≤10 ∧ pendingAction ∧ (¬asked ∨ ¬granted)) ∧
    ((automatic ↔ discretionary) ↔ ¬pendingTimely ∨ discretionary) ∧
    (automatic ∧ ¬hearingStay ↔ automatic ∧ (¬motion ∨ ¬ordered)) := by grind

--@ 13534 | 即时制止的紧急门不消除停服前非正式告知，危险消除经认定必须恢复 | 机关已认定迫近或合理表见危险、或干扰风险，停服与恢复分时，未论其他措施
theorem emergencyService (danger risk notice suspended removed : Bool) :
    let authority := danger ∨ risk
    let gate := authority ∧ notice
    let restore := suspended ∧ removed
    (authority ∧ ¬gate ↔ (danger ∨ risk) ∧ ¬notice) ∧
    (restore ∧ ¬gate ↔ suspended ∧ removed ∧ (¬notice ∨ (¬danger ∧ ¬risk))) := by grind

--@ 13427 13436 13536 13537 | 主张意外失常抗辩的当事人负举证责任，及时电话后第五日补书与一般十五日书面报告存在差段 | 已即时双通知且初报知悉起24小时内，非突发排放特别类，知悉与事发同日，证据含原因、合规日志等均足；无法控制、非故意暂时且无列明过错
theorem upsetDefense (written : Nat) (outside temporary excluded : Bool) :
    let upset := outside ∧ temporary ∧ ¬excluded
    let defense := upset ∧ written≤5
    let ordinary := written≤15
    (defense → ordinary) ∧
    (ordinary ∧ upset ∧ ¬defense ↔ 6≤written ∧ written≤15 ∧ outside ∧ temporary ∧ ¬excluded) := by grind

--@ 13530 13531 13540 13541 | 迟交一般报告与违规通知或命令报告按工作日处罚，后一档始终两倍并同在第二十日封顶；放弃听证以发出起三十日付款 | 单一文件且无组合或组证另额，未获困难减额，付款无延期，不含从不提交，末日办公，处罚通知已发
theorem documentPenalty (days payment : Nat) :
    let general := min (250*days) 5000
    let ordered := min (500*days) 10000
    (ordered=2*general) ∧
    (ordered=10000 ↔ 20≤days) ∧
    (general<5000 ∧ payment≤30 ↔ days≤19 ∧ payment≤30) := by omega


--@ 13543 13544 13545 | 两个不同公司申请同一剧目即使各自满足175席、估计州内十万及年度七百万限额，也不能同时初证 | 同年两个州内联合制作人，分别自始无他剧获批，均按相同正预算抵免额评估，不预断竞争审批，余项固定
theorem theaterExclusivity (seats estimate prior each : Nat) (distinctProduction : Bool) :
    let single := 175≤seats ∧ 100000≤estimate ∧ prior+each≤7000000
    let pair := single ∧ prior+2*each≤7000000 ∧ distinctProduction
    (single ∧ ¬pair ↔ single ∧ (7000000<prior+2*each ∨ ¬distinctProduction)) ∧
    (prior=6900000 ∧ each=40000 ∧ seats=175 ∧ estimate=200000 →
      single ∧ (pair ↔ distinctProduction)) := by grind

--@ 13543 13546 13549 | 预百老汇档期门与后来实际演出记录不同，末演六月内双报告仍不能凭初证先抵税 | 仅选纽约百老汇，月数按周年月，初证已发，实际演出与排期可异，记录齐与否独立，不推未按期上演后果
theorem theaterEvidence (schedule performance cost impact : Nat) (finalIssued : Bool) :
    let scheduled := schedule≤24
    let timely := cost≤6 ∧ impact≤6
    let record := performance≤24
    (scheduled ∧ timely ∧ ¬record ↔ schedule≤24 ∧ max cost impact≤6 ∧ 24<performance) ∧
    (timely ∧ ¬finalIssued ↔ max cost impact≤6 ∧ ¬finalIssued) := by grind

--@ 13543 23622 | 个人工资上限令合计相同的两份二十万州内工资出现不同35%抵免，差额精确按超出均分的单位数计 | 2026公司，整二十美元单位，两员工同剧同税年，成本项目分别合格，终证额度足、未触及其余上限，零表示此人无计入工资
theorem theaterPayroll (high low : Nat) (sum : high+low=10000) (h : low≤high) :
    let credits := 7*(min high 5000 + min low 5000)
    (70000-credits=7*(high-5000)) ∧
    (credits=70000 ↔ high=low) ∧ (high=6000 → credits=63000) := by omega

--@ 13568 13570 13571 25569 | 加快州许可必须两类指定地全涵盖、无除外地且已取环境审查完成证明，通知和地图不代替资格 | 商工或混用且其他材料足，地图含主管替代认定，环境证明覆盖两文本，早交仍可但不当然适格，排除沉默拟制
theorem expeditedGate (priority growth excluded certificate maps written : Bool) :
    let eligible := priority ∧ growth ∧ ¬excluded ∧ certificate
    let documented := certificate ∧ maps ∧ written
    (eligible ∧ ¬documented ↔ eligible ∧ (¬maps ∨ ¬written)) ∧
    (documented ∧ ¬eligible ↔ documented ∧ (¬priority ∨ ¬growth ∨ excluded)) := by grind

--@ 13569 13572 13573 25569 | 补充件三十工作日与州法未限定单位的三十日若取历日，沉默启动实际审期可错开，原二十工作日则同 | 比较读法非认定效力，机关确认已收，无通知，补件第一天为次日，按已排除休假日数，假定末日无需再顺延
theorem supplementClock (start excluded : Nat) :
    let regulatory := start+30+excluded+1
    let literal := start+30+1
    ((regulatory=literal) ↔ excluded=0) ∧
    (regulatory-literal=excluded) ∧
    (excluded=8 → regulatory=start+39 ∧ literal=start+31) := by omega

--@ 13568 13573 13574 25572 | 有效延期请求未获十工作日内答复按规章自动同意，原本逾期视准的差额段为实际增加日数 | 书面充分理由，无须强制延长，不超60历日且无监察员特准；全程已扣停钟，无较早特别视准，排除虚假、实变、迟补等例外
theorem silentExtension (elapsed extra : Nat) (cap : extra≤60) (comment noReply : Bool) :
    let base := if comment then 210 else 180
    let later := base + (if noReply then extra else 0)
    ((elapsed>base ∧ ¬elapsed>later) ↔ noReply ∧ base<elapsed ∧ elapsed≤base+extra) ∧
    (elapsed>270 → elapsed>later) := by
  cases comment <;> cases noReply <;> simp <;> omega

--@ 13573 13574 13575 | 同日答复拒绝延期与确认可余期内处理的修改，前者当天复钟、后者次日复钟，末日相差一日 | 同余日数为正，分案，延期早于十工作日答复，修改二十工作日内答，无再停钟，无更早特别后果
theorem restartDay (reply remaining decisionDay : Nat) (left : 0<remaining) :
    let refusalDeadline := reply+remaining-1
    let modifiedDeadline := reply+remaining
    modifiedDeadline=refusalDeadline+1 ∧
    (refusalDeadline<decisionDay ∧ decisionDay≤modifiedDeadline ↔ decisionDay=modifiedDeadline) := by omega

--@ 13582 13584 13585 23610 | 公司雇员总数与全职人数两种百人上限对兼职学习中的卫队员有精确分歧区 | 2026新雇，入职满连续六月且居住工作记录及认证均齐，兼职计入全体数且在学，余资格和名额足，非主张发放
theorem guardHeadcount (full part hours : Nat) (included : 1≤part) :
    let employee := hours≥18
    let statutory := employee ∧ full+part≤100
    let regulatory := employee ∧ full≤100
    (regulatory ∧ ¬statutory ↔ hours≥18 ∧ full≤100 ∧ 100-full<part) ∧
    (statutory → regulatory ∧ full<100) ∧
    (full=100 ∧ hours=18 → regulatory ∧ ¬statutory) := by grind

--@ 13584 13585 23610 | 卫队员首次连续六月、次年连续任职再认证，第三次不可再领，两次各两千且超税额仅可向后三税年结转 | 首次六个月届满所在2026自然税年，留存服务日及州内就业住所证明，第二年无中断，两个独立税年额度足，结转只判时间窗
theorem guardClaims (months since : Nat) (proofs renewed : Bool) :
    let initial := proofs ∧ 6≤months
    let second := initial ∧ renewed
    let sum := (if initial then 2000 else 0)+(if second then 2000 else 0)
    let forward := initial ∧ 1≤since ∧ since≤3
    (sum=4000 ↔ proofs ∧ 6≤months ∧ renewed) ∧
    (forward ∧ 3≤since ↔ initial ∧ since=3) ∧ sum≤4000 := by
  dsimp; split <;> split <;> grind

--@ 13588 13589 13592 13595 | 受理前身份门和51%持有门均须核，市镇依另行咨询后发布的征集路径 | 非优先企业，股权为合格个人持有整百分比且委员会认定无异议；市镇按符合上位法的适格接纳市镇，征集文件内容已足，仅比较入口
theorem equityChannels (licensed applicant prospective consultation issued : Bool) (share : Nat) :
    let company := (licensed ∨ applicant ∨ prospective) ∧ 51≤share
    let town := consultation ∧ issued
    (company ∧ ¬licensed ∧ ¬applicant ↔ prospective ∧ 51≤share ∧ ¬licensed ∧ ¬applicant) ∧
    (town ∧ ¬company ↔ consultation ∧ issued ∧
      (share≤50 ∨ (¬licensed ∧ ¬applicant ∧ ¬prospective))) := by grind

--@ 13588 13590 13591 13595 | 滚动受理须事先有经咨询的指引，征集路线按年至少一次，二者均须公布标准并外展 | 固定采取一种路径，咨询早于相应发布，征集次数为已咨询且合规的次数，标准刊登于对应文件，表格等余项足，非获资权
theorem fundOutreach (rolling guide consulted advertised criteria : Bool) (calls : Nat) :
    let channel := if rolling then guide ∧ consulted else calls≥1
    let process := channel ∧ advertised ∧ criteria
    (process ∧ calls=0 ↔ rolling ∧ guide ∧ consulted ∧ advertised ∧ criteria ∧ calls=0) ∧
    (process ∧ ¬guide ↔ ¬rolling ∧ 0<calls ∧ advertised ∧ criteria ∧ ¬guide) := by
  cases rolling <;> simp <;> grind

--@ 13588 13591 13593 31188 | 同一受限资产的转让，营业许可与合同两个三周年起算口径，恰在较早周年届满至较晚周年之前分离 | 社会平等企业，市场价逾五千且已用资购入，受让人非例外；按法定规则制定指令与合同条并读，统一三年，日期为同月同日周年坐标
theorem restrictionClock (authorized contracted sale : Nat) (existsAtSale : max authorized contracted≤sale) :
    let mandate := sale<authorized+3
    let contract := sale<contracted+3
    (¬(mandate ↔ contract) ↔ min authorized contracted+3≤sale ∧ sale<max authorized contracted+3) ∧
    (authorized=2024 ∧ contracted=2026 ∧ sale=2027 → ¬mandate ∧ contract) ∧
    (sale=max authorized contracted → mandate ∨ contract) ∧
    (contract → contracted≤sale ∧ sale-contracted<3) := by omega

--@ 13588 13593 13596 31188 | 法律要求追回全部拨贷与规章按购买该资产的用资追回，给定两窗口均有效时两种金额相同的边界 | 企业受单一笔整元资助，部分用资已购资产，卖给非例外者，所有合同条件另核，归还款入隔离基金，不推规章排除依法另追
theorem recoveryBase (value total invested : Nat) (positive : 0<invested) (budget : invested≤total) :
    let ruleDeposit := if 5000<value then invested else 0
    let target := total
    (target=ruleDeposit ↔ 5000<value ∧ invested=total) ∧
    (5000<value → target-ruleDeposit=total-invested) ∧
    (value=5000 → target>ruleDeposit) := by
  dsimp; split <;> omega

--@ 13597 13606 | 同一EOED受理材料，数据中心申请可列公共记录，平等基金保密资料收集受必要性约束 | 两独立程序；定性公共记录但另有豁免；基金必要性仅为收集必要条件
theorem distinctRecords (submitted exempt confidential necessary : Bool) :
    let inFile := submitted=true
    let potentialDisclosure := ¬exempt
    let collect := confidential → necessary
    (inFile ∧ potentialDisclosure ∧ ¬collect ↔
      submitted ∧ ¬exempt ∧ confidential ∧ ¬necessary) ∧
    (collect ∧ ¬necessary ↔ ¬confidential ∧ ¬necessary) := by grind

--@ 13600 13603 13604 | 数据中心转让经批准仅继受剩余期间；撤证前须书面理由和听证机会，按通知税年首日追溯至先购 | 首栋单楼、税年等于日历年，首次认证与交易在各自年度内先于相应行为；报告和雇佣等证据完备，撤销裁量已行使，标的不含另需建设许可
theorem exemptionTransfer (certified acquired notice purchased : Nat) (assigned process : Bool)
    (order : certified≤acquired ∧ acquired≤purchased ∧ purchased≤notice) :
    let endYear := certified+20
    let successor := assigned ∧ purchased≤endYear
    let reverse := successor ∧ process ∧ purchased=notice
    (reverse ↔ assigned ∧ process ∧ purchased=notice ∧ notice≤certified+20) ∧
    (reverse → acquired≤endYear) ∧
    (successor ∧ process ∧ ¬reverse ↔ successor ∧ process ∧ purchased<notice) := by grind


--@ 13600 13601 13603 13605 | 数据中心初期就业预测、年度实报及保留证据不能用含承包和兼职的全时当量替代，恰在两数夹层误判 | 给定最低要求及合格人数，合格者均在州内直属无预设终期、每周至少35小时、福利相当，其他折算整人；不推撤证
theorem headcountEvidence (employees equivalents required : Nat) (projected annual retained : Bool) :
    let record := projected ∧ annual ∧ retained
    let actual := record ∧ required≤employees
    let substitute := record ∧ required≤employees+equivalents
    (substitute ∧ ¬actual ↔ record ∧ employees<required ∧ required≤employees+equivalents) ∧
    (equivalents=0 → (substitute ↔ actual)) := by grind

--@ 13610 13611 13612 13613 | 制造培训融资联合划区须在目标区内且连片，单市镇与多市镇在连片门分离 | 按2008年6月13日施行文本，既定目标区与制造分类，设施已在当地两年以上，非据旧转引认定今日目标区
theorem jointDistrict (date count : Nat) (target touching : Bool) :
    let single := 20080613≤date ∧ target
    let proposal := single ∧ 0<count ∧ (1<count → touching)
    (single ∧ 0<count ∧ ¬proposal ↔ single ∧ 2≤count ∧ ¬touching) ∧
    (count=1 → (proposal ↔ single)) := by grind

--@ 13612 13615 13616 | 九份计划送审、全部市镇正式采纳与协调委员会批准分层，只有部分采纳不足启动实施 | 两地联合，九份均按封面规定，市长依法批准等纳入各自采纳，认证其余条件足但可裁量，申请数量仅核九份情形
theorem planAdoption (copies : Nat) (a b approved : Bool) :
    let filed := copies=9
    let launch := a ∧ b ∧ approved
    (filed ∧ approved ∧ ¬launch ↔ copies=9 ∧ approved ∧ (¬a ∨ ¬b)) ∧
    (filed ∧ a ∧ b ∧ ¬launch ↔ copies=9 ∧ a ∧ b ∧ ¬approved) := by grind

--@ 13615 13617 | 地方撤区止新保旧，擅自实质偏离且危及利益经正式建议后另有撤销批准消灭指定优惠的可能 | 既有协议早于地方撤区，另案限指定地，偏离构成重大误述，建议程序足，委员会已作决定与否独立输入
theorem revocationKinds (agreement repeal : Nat) (approvedChange substantial danger revoked : Bool) :
    let old := agreement<repeal
    let eliminated := ¬approvedChange ∧ substantial ∧ danger ∧ revoked
    (old ∧ ¬eliminated ↔ agreement<repeal ∧ (approvedChange ∨ ¬substantial ∨ ¬danger ∨ ¬revoked)) ∧
    (old ∧ approvedChange → ¬eliminated) := by grind

--@ 13618 13619 | 单项目完成触发业主请求合规证，市镇完成材料须项目和全部计划均完结，未完项目仍列年报 | 两项目，年报另含最新财年税收，负责机关已指定，未推发证
theorem completionFiles (one two plan reportOne reportTwo tax : Bool) :
    let town := one ∧ two ∧ plan
    let annual := reportOne ∧ reportTwo ∧ tax
    (one ∧ ¬town ↔ one ∧ (¬two ∨ ¬plan)) ∧
    (one ∧ ¬two ∧ reportOne ∧ tax ∧ ¬annual ↔ one ∧ ¬two ∧ reportOne ∧ tax ∧ ¬reportTwo) := by grind

--@ 12623 12625 12627 12629 | 百年无人认领与核值五千任一可入历史沉船定义，旧证不免现行行为合规和其他法要求 | 州内历史沉船，无特殊用途，存在证据已具，固定旧证仍在授权期，非极小例外，行为在施行以后
theorem oldWreckPermit (years value : Nat) (currentRules otherLaw : Bool) :
    let subject := years≥100 ∨ value≥5000
    let ok := currentRules ∧ otherLaw
    (subject ∧ ¬ok ∧ years<100 ↔ value≥5000 ∧ years<100 ∧ (¬currentRules ∨ ¬otherLaw)) ∧
    (¬subject ↔ years≤99 ∧ value≤4999) := by grind

--@ 12626 12629 12630 12632 | 续期提交窗口为到期前三十至六十日，会上审议另须提前十日，主任可展证不自动使本次会议够期 | 年报已同交、申请完整且人出席，会议不晚于原到期日，缺法定人数可延至下次有足数会议，排除独立投票授权
theorem renewalMeeting (lead gap : Nat) (quorum : Bool) :
    let renewal := 30≤lead ∧ lead≤60
    let meeting := quorum ∧ 10+gap≤lead
    (renewal ∧ meeting ↔ quorum ∧ max 30 (10+gap)≤lead ∧ lead≤60) ∧
    (gap>50 → ¬(renewal ∧ meeting)) ∧
    (renewal → 30≤lead) := by grind

--@ 12628 12631 | 申请文件处分前默认保密、处分后一般公开，精确位置例外持续，具证授权检查不因公众保密排除 | 同一兼属许可必存记录的文件，非议程已公布概要，申请人未提前公开，检查依法实施
theorem locationAccess (acted precise credentials : Bool) :
    let general := acted ∧ ¬precise
    let inspect := credentials=true
    (inspect ∧ ¬general ↔ credentials ∧ (¬acted ∨ precise)) ∧
    (acted ∧ ¬general ↔ acted ∧ precise) := by grind

--@ 12633 12635 12636 | 停证可先处分再寻救济，送达即停止；保护区特许例外不允许改成普通发掘证 | 有因停证且受不利的一方，有权请求重审或依法司法审查，不推自动停止；保护区特许限历史科学目的
theorem suspendedPreserve (served rehearing special historical scientific : Bool) :
    let exceptionGate := special ∧ (historical ∨ scientific)
    let canRely := exceptionGate ∧ ¬served
    (rehearing ∧ exceptionGate ∧ ¬canRely ↔ rehearing ∧ exceptionGate ∧ served) ∧
    (canRely ∧ ¬historical ↔ special ∧ scientific ∧ ¬served ∧ ¬historical) := by grind

--@ 12640 12643 | 最新指定图示含水层百以上直接入区，一至不足百需另作必要性认定 | 仅含水层依据，排除其他区域及豁免，官方适用图整值，低于百认定已咨询，未用私人替代图
theorem mappedArea (yieldRate : Nat) (necessary : Bool) :
    let governed := 100≤yieldRate ∨ (1≤yieldRate ∧ yieldRate<100 ∧ necessary)
    (governed ↔ yieldRate≥(if necessary then 1 else 100)) ∧
    (governed ∧ ¬necessary ↔ 100≤yieldRate ∧ ¬necessary) := by
  cases necessary <;> simp <;> omega

--@ 12641 12644 12645 12646 | 1992年既有用途例外只排除11.04，未授权取水仍受一般禁止且可进入处罚，其他更严义务并行 | 仅论当年7月1日前全部所需批准已获路径，排除建筑和化粪许可，日期已合法，固定取水及合法地方规范
theorem grandfatheredUse (lastApproval : Nat) (validGap : lastApproval≤19920630 ∨ 19920701≤lastApproval) (authorized localOK : Bool) :
    let exempt := lastApproval<19920701
    let prohibited := ¬authorized
    (exempt ∧ prohibited ↔ lastApproval≤19920630 ∧ ¬authorized) ∧
    (exempt ∧ ¬prohibited ∧ ¬localOK ↔ lastApproval<19920701 ∧ authorized ∧ ¬localOK) := by grind

--@ 12639 12642 12648 | 咨询裁示从分配编号起三十日，未出可重请或转正式表一及表三，已出不能直接上诉 | 日终观察无裁示，提交当日收到材料但分号可迟，财产权益人，未交正式申请；比较错误从投件计
theorem advisoryRefiling (assigned observed : Nat) (allocated : assigned≤observed) :
    let noRulingRemedy := assigned+30≤observed
    let premature := 30≤observed ∧ ¬noRulingRemedy
    (premature ↔ 30≤observed ∧ observed-assigned<30) ∧
    (assigned=0 → ¬premature) ∧ (noRulingRemedy → 30≤observed) := by omega

--@ 12651 12653 12654 12656 | 跨流域增量还须跨市界；紧急连接按各自然年不超六月且符合主管标准可被排除 | 固定法定紧急连接、超历史有效核准基准的能力变化，另无豁免，两年按整月，非核准使用
theorem transferBoundary (first second : Nat) (municipal basin criteria : Bool) :
    let exceptionGate := first≤6 ∧ second≤6 ∧ criteria
    let increase := municipal ∧ basin ∧ ¬exceptionGate
    (increase ↔ municipal ∧ basin ∧ (6<max first second ∨ ¬criteria)) ∧
    (first=6 ∧ second=6 ∧ criteria → first+second>6 ∧ ¬increase) := by grind

--@ 12655 12656 12657 | 可受理性与不显著两类申请均三十一日公示，补充资料迟到不顺延此通知，不能改成从补齐重算九十日 | 以九十日内或收到全部补件孰晚的字面为末点，MEPA已满足，不显著路径与正式批准分开，申请时为零日
theorem basinRequests (extra notice : Nat) :
    let endDay := max 90 extra
    (endDay=extra+90 ↔ extra=0) ∧
    (notice≤31 → notice<endDay) ∧
    (extra>90 → extra+90-endDay=90) := by omega

--@ 12655 12658 12660 12661 | 双地听证先满足环境程序和二十一日公告，后六十日结案再三十日备案；法定豁免不能仅凭困难 | 审查、环境两时点均给定，双地同日且无增场，听证前已合30A，不假定有豁免，令定最迟值，排除更严格独立法期限
theorem hearingChain (complete environment announced hearing decision : Nat)
    (heard : hearing≤max complete environment+60)
    (met : environment<hearing) (publicNotice : announced+21≤hearing)
    (ruling : hearing≤decision ∧ decision≤hearing+60) :
    announced≤max complete environment+39 ∧
    decision+30≤max complete environment+150 ∧ environment<decision := by omega

--@ 12660 12661 | 公众通知豁免另须保护相当受众，州或联邦法特定要求不可由委员会豁免 | 已认异常困难且严格遵守无环保效用，不含单纯延误，书面裁量仅计可考虑
theorem waiverAudience (mandated equivalent written : Bool) :
    let general := ¬mandated ∧ written
    let notice := general ∧ equivalent
    (general ∧ ¬notice ↔ ¬mandated ∧ written ∧ ¬equivalent) ∧
    (notice → ¬mandated ∧ written) := by grind


--@ 12625 12627 12628 | 单一自然人申请者须满十八，特许签发的存在证明例外不能自动等同删去申请书一般材料 | 仅比较签发条和申请材料普通清单，已列明特许目的，申请完整按无另行解释的字面，不主张实际拒收
theorem proofAtIssue (age : Nat) (special proof : Bool) :
    let issuanceGate := 18≤age ∧ (proof ∨ special)
    let ordinaryFile := 18≤age ∧ proof
    (issuanceGate ∧ ¬ordinaryFile ↔ age≥18 ∧ special ∧ ¬proof) ∧
    (ordinaryFile → issuanceGate) := by grind

--@ 12639 12642 12648 | 已出咨询裁示不生直接上诉，仍可改走表一适用决定或表三变通请求；满期未出还可重交 | 同一有权人，选择0重交、1适用、3变通，按分号起三十日已过，不推受理后结果
theorem alternativeForms (code : Nat) (ruled : Bool) :
    let permitted := code=1 ∨ code=3 ∨ (¬ruled ∧ code=0)
    (permitted ∧ code≠1 ∧ code≠3 ↔ ¬ruled ∧ code=0) ∧
    (ruled → (permitted ↔ code=1 ∨ code=3)) := by grind

--@ 12978 12979 12982 12985 | 十四英尺门与外州编号连续六十天例外独立，持有效联邦船舶文书的游艇在所有权与使用规则下定义不同 | 1990年10月后，均机械推进的私人既有游艇，非展销或政府船，联邦文书不等于外州编号；后者使用规则指90B §5等
theorem vesselScope (feet days : Nat) (document numberedElsewhere : Bool) :
    let title := 14≤feet ∧ ¬document ∧ ¬(numberedElsewhere ∧ days≤60)
    let numberDef := ¬document
    (numberDef ∧ ¬title ↔ ¬document ∧ (feet≤13 ∨ (numberedElsewhere ∧ days≤60))) ∧
    (feet=14 ∧ ¬document ∧ numberedElsewhere → (title ↔ 61≤days)) ∧
    (document → ¬title) := by grind

--@ 12980 12981 12987 | 继承取得占有权三十日报件与买受人产权申请二十日各起算，编号证还须载明十五日变更申报 | 各自零日比较，非交易商、无豁免，仅比文字期限且按编号证须载内容，不把申报日替代产权申请日
theorem vesselTransfer (days : Nat) :
    let ownershipReport := days≤15
    let purchase := days≤20
    let inherited := days≤30
    (inherited ∧ ¬purchase ↔ 21≤days ∧ days≤30) ∧
    (purchase ∧ ¬ownershipReport ↔ 16≤days ∧ days≤20) ∧
    (ownershipReport → purchase ∧ inherited) := by omega

--@ 12985 12986 12987 | 合资格展示号可跨多船先后用，只有并行区间重叠才不得共用，单船亦不得同时有两个有效号 | 合登记交易商、无联邦文书、仅测试展示，两船半开时间段，均正长，排除其他同时用船
theorem concurrentDemos (first second finishA finishB : Nat)
    (a : first<finishA) (b : second<finishB) (order : first≤second) :
    let overlap := max first second<min finishA finishB
    (¬overlap ↔ finishA≤second) ∧
    (finishA=second → ¬overlap) ∧
    (first=second → overlap) := by omega

--@ 12989 12990 12994 | 规章2.07(10)同一救生衣违反被列两条处罚转引，设备条第2款却另指第6条 | 一月普通独木舟无豁免，设备条为另一事件；只是14条目的列举映射，不叠罚、不作现实安全指引
theorem penaltyReferences (january absent muffler : Bool) :
    let violation := january ∧ absent
    let sectionFiveA := violation
    let sectionEightE := violation
    let sectionSix := muffler=true
    (sectionFiveA ∧ sectionEightE ∧ ¬sectionSix ↔ january ∧ absent ∧ ¬muffler) ∧
    (sectionFiveA ↔ sectionEightE) ∧
    (sectionSix ∧ ¬sectionEightE ↔ muffler ∧ (¬january ∨ ¬absent)) := by grind

--@ 12991 28223 28224 | 新法普通未满十二岁者不得领证，旧规成年有能力者随船直接监督条件缺少法定有效证要求 | 2026年9月后普通未成年人，非公务紧急、豁免及其他例外，指定直接监督人成年合格且持有效证时已在船可查；只比较监督门
theorem youngSupervisor (age adultAge : Nat) (competent present valid : Bool) :
    let old := competent ∧ present ∧ adultAge≥18
    let newer := present ∧ adultAge≥18 ∧ valid
    let ineligible := age<12
    (ineligible ∧ old ∧ ¬newer ↔ age≤11 ∧ competent ∧ present ∧ adultAge≥18 ∧ ¬valid) ∧
    (ineligible ∧ old ∧ valid → newer) := by grind

--@ 12992 12994 | 预排且带异常风险的比赛有州或联邦任一许可仍须提前十五日报计划，违者按8(e)转引 | 州水域的适格主办人，计划其余内容齐，非普通非风险活动
theorem regattaNotice (state federal : Bool) (lead : Nat) :
    let breach := ¬(state ∨ federal) ∨ lead<15
    (federal ∧ breach ↔ federal ∧ lead≤14) ∧
    (15≤lead ∧ breach ↔ 15≤lead ∧ ¬state ∧ ¬federal) := by grind

--@ 12993 13001 | 同置他人土地、无同意无人看守，船舶超过七十二小时与雪地车辆满七十二小时的遗弃推定仅界点不同 | 岸边未系船且兼具他人土地，整小时，末任登记人责任推定分别排除已报失窃，不判实际遗弃或拖离义务
theorem abandonment (hours : Nat) (stolen : Bool) :
    let vessel := 72<hours
    let machine := 72≤hours
    (machine ∧ ¬vessel ↔ hours=72) ∧
    ((machine ∧ ¬stolen ↔ vessel ∧ ¬stolen) ↔ stolen ∨ hours≠72) := by grind

--@ 12985 12995 12996 | 河段限速低速定义上限与水域专项全面要求并行，另一湖泊需随船登记且地方规章经核准 | 分水域判断，前者仅Squannacook低速数值上界，不推六以下合规；后者Webster机动船当地法已获授权且无更高豁免
theorem localRestrictions (speed : Nat) (certificate approved localRule : Bool) :
    let riverUpper := speed≤6
    let lake := certificate ∧ (approved → localRule)
    (riverUpper ∧ ¬lake ↔ speed<7 ∧ (¬certificate ∨ (approved ∧ ¬localRule))) ∧
    (lake ∧ ¬localRule ↔ certificate ∧ ¬approved ∧ ¬localRule) := by grind

--@ 12999 13001 13003 | 明列不安全状态另须重大人身风险才过停用裁量门，循停用路径拖车还须已停用并认安全所需 | 只看该路径，固定警员亲见法定头盔缺失，实际停止另输，保留逮捕、违规等独立拖车理由
theorem unsafeUsePath (missing risk ended needed : Bool) :
    let stopGate := missing ∧ risk
    let tow := stopGate ∧ ended ∧ needed
    (stopGate ∧ ¬tow ↔ missing ∧ risk ∧ (¬ended ∨ ¬needed)) ∧
    (missing ∧ ¬stopGate ↔ missing ∧ ¬risk) := by grind

--@ 13000 13006 13007 | 休闲车未成年培训及随身证据门不排除更严地方限制，未满十六另需监护人参与 | 只测课程门，年龄和车型其他法限制另足，无主任另定；3.03违反转26，地方更严条件不当然按此转引
theorem youthTraining (age : Nat) (completed proof guardian localOK : Bool) :
    let gate := age<18 → completed ∧ proof ∧ (age<16 → guardian)
    let all := gate ∧ localOK
    (age<16 ∧ gate ↔ age<16 ∧ completed ∧ proof ∧ guardian) ∧
    (16≤age ∧ age<18 ∧ gate ∧ ¬all ↔ 16≤age ∧ age<18 ∧ completed ∧ proof ∧ ¬localOK) := by grind

--@ 13002 13005 13007 | 新制车辆登记号码展示不合和商家售后逾三十日未通知均转22条，后者另有商证处分可能 | 2011年2月起登记或续期，半英寸单位，清晰及位置另足，商家确有成交且余项均足，非合并违法主体
theorem dealerAndOwner (height width day : Nat) :
    let display := height≥6 ∧ width≥1
    let dealer := day>30
    let mapped := ¬display ∨ dealer
    (mapped ∧ ¬dealer ↔ (height<6 ∨ width=0) ∧ day≤30) ∧
    (display ∧ mapped ↔ height≥6 ∧ width>0 ∧ day≥31) := by omega

--@ 13010 13011 13012 28220 | 个人水艇十六至十七岁承租者须出示一般安全证，操作门另有水艇专项证，租赁与操作违法分别转7与8 | 仅比较规章4.03(1)及4.04(1)，固定同一人，一般证有即出示，年龄法定底线16，90B §§9B、9E等另核
theorem rentalCertificate (age : Nat) (general specialized : Bool) :
    let rental := 16≤age ∧ (age<18 → general)
    let use := rental ∧ (age<18 → specialized)
    (rental ∧ ¬use ↔ 16≤age ∧ age≤17 ∧ general ∧ ¬specialized) ∧
    (use → rental) ∧ (age<16 → ¬use ∧ ¬rental) := by grind

--@ 13013 13014 13015 13017 13019 13020 | 鹿田河商业船与漂流圈均须经营证，船另须安全证；有偿回购安排不能仅因形式为销售排除 | 麻州河段2024以后，旅客、经营者均合定义，缺证构成6.07所列违反，停撤仍须依法定程序，仅计证照门
theorem riverCertificates (tube paid buyback permit safety : Bool) :
    let covered := paid ∨ buyback
    let violation := covered ∧ (¬permit ∨ (¬tube ∧ ¬safety))
    (permit ∧ violation ↔ permit ∧ (paid ∨ buyback) ∧ ¬tube ∧ ¬safety) ∧
    (tube ∧ ¬paid ∧ violation ↔ tube ∧ ¬paid ∧ buyback ∧ ¬permit) := by grind

--@ 13014 13015 | 十五岁以下通常需非向导成人同程监督，五岁以下另有底线，组织儿童课程例外独立 | 商业急流船乘客，非圈，同程成年人已直接监督，合格营队课程由法定经营者举办，未判其他安全规则
theorem excursionAge (age : Nat) (course supervisor guide : Bool) :
    let ordinary := 5≤age ∧ (age<15 → supervisor ∧ ¬guide)
    let pass := course ∨ ordinary
    (pass ∧ age<5 ↔ course ∧ age<5) ∧
    (pass ∧ ¬course ∧ age<15 ↔ ¬course ∧ 5≤age ∧ age≤14 ∧ supervisor ∧ ¬guide) := by grind

--@ 13017 13018 13019 | 候补名录不等于持证当然委员，出现法定空缺时可酌发；已持证者不能借出配额或就别家申请建言 | 非2023过渡，无继受例外，各经营者各一席，固定他家申请及配额出借行为，未裁普通委员意见权
theorem quotaVacancy (licensed waitlisted vacancy comments lends : Bool) :
    let candidate := ¬licensed ∧ waitlisted ∧ vacancy
    let breach := licensed ∧ (comments ∨ lends)
    (candidate → ¬breach ∧ ¬licensed) ∧
    (licensed ∧ ¬breach ↔ licensed ∧ ¬comments ∧ ¬lends) ∧
    (waitlisted ∧ ¬candidate ↔ waitlisted ∧ (licensed ∨ ¬vacancy)) := by grind

--@ 13022 13023 13025 13026 | 河段持有许可须先有淡水证，仅列明公务例外不受本章禁止；定罪后停证一年、两年或五年 | 仅325章麻州管辖水域许可及处分，公务限法定人员与特定目的，序数从一次起，不判当期是否发证、是否可捕
theorem salmonLicense (ordinal : Nat) (positive : ordinal>0) (official fresh basin : Bool) :
    let gate := official ∨ (fresh ∧ basin)
    let years := if ordinal=1 then 1 else if ordinal=2 then 2 else 5
    (gate ∧ ¬fresh ↔ official ∧ ¬fresh) ∧
    (years=5 ↔ ordinal≥3) ∧
    (years=2 ↔ ordinal=2) := by
  dsimp; split <;> grind


--@ 12883 12884 12885 12886 12891 | 利害人规章请愿和咨询请求均会后十日告知，委员书面建议另触发议决但不等同请愿，现场发言可终止 | 合式签名送达，准立法与咨询分开，未主张咨询裁示是规章，初会听众无必然发言权
theorem petitionMeeting (petition recommendation advice audience : Bool) (elapsed : Nat) :
    let agenda := petition ∨ recommendation
    let notices := (petition ∨ advice) ∧ 10<elapsed
    (agenda ∧ ¬petition ∧ notices ↔ recommendation ∧ ¬petition ∧ advice ∧ 10<elapsed) ∧
    (¬audience ∧ petition ∧ elapsed>10 → agenda ∧ notices) := by grind

--@ 12887 12889 12890 | 明示免公告机会不免另法前置批准及备案，生效按备案或指定较晚日判断，生效集不等于全部可查范围 | 仅规章文字的2.05非强制听证路径，适法豁免理由已载，无更高法另期，另法批准已要求，按2.08所载不裁上位法额外公布要件
theorem publicationGate (notice waiver approval : Bool) (file later today : Nat) :
    let adopted := (notice ∨ waiver) ∧ approval
    let compilation := adopted ∧ file≤today ∧ later≤today
    (adopted ∧ ¬compilation ↔ adopted ∧ today<max file later) ∧
    (compilation ∧ ¬notice ↔ waiver ∧ approval ∧ ¬notice ∧ max file later≤today) := by grind

--@ 12853 12854 12855 | 固定渔具弃置含三十日或处于季闭区，商业沉网在闭期无须满三十日 | 州水域，固定实属当时生效的闭期与否，排除已调整日期，非操作建议
theorem seasonalAbandonment (days : Nat) (closed : Bool) :
    let abandoned := days≥30 ∨ closed
    (abandoned ∧ days<30 ↔ closed ∧ days<30) ∧
    ((abandoned ↔ days≥30) ↔ ¬closed ∨ days≥30) := by grind

--@ 12856 12859 | 季节速度条的内港或公务排除不自动排除另一条的鲸类伤害禁令 | 限规章明列湾区指定期间、非科研特许、无临时变更，长度整数英尺，比较规则适用而非判断航行安全
theorem whaleProtection (feet : Nat) (harbor duty harm : Bool) :
    let speedScope := feet<65 ∧ ¬harbor ∧ ¬duty
    (harm ∧ ¬speedScope ↔ harm ∧ (65≤feet ∨ harbor ∨ duty)) ∧
    (feet=64 ∧ harm ∧ ¬harbor → (speedScope ↔ ¬duty)) := by grind

--@ 12952 12954 12957 12959 | 一般禁转与专项豁免并读，近亲可酌免沿海和限额签注经验门，不能据此排除近海同船联邦证一年条件 | 同一近亲受让分别比较，专项裁量已经分别作出，仅余转让经验及同船期限，资产交易、守法、主管批准等另需
theorem transferWaivers (coastal regulated prior : Bool) (vesselMonths : Nat) :
    let coast := prior ∨ coastal
    let limited := prior ∨ regulated
    let offshore := 12≤vesselMonths
    (coast ∧ limited ∧ ¬offshore ↔ (prior ∨ (coastal ∧ regulated)) ∧ vesselMonths<12) ∧
    (coast ∧ ¬limited ↔ ¬prior ∧ coastal ∧ ¬regulated) := by grind

--@ 12952 12955 12957 | 管控日后不保证将来准入与现证通常到年末不同；限额签注一般四年门与三种特列两年门分离 | 只比较两个类型制度及转让经验，过去五年按实际活跃年计，非禁转签注，无豁免，不推新准入权
theorem transferHistory (active : Nat) (postControl currentYear : Bool) :
    let regular := 4≤active
    let specific := 2≤active
    ((specific ∧ ¬regular) ↔ active=2 ∨ active=3) ∧
    (currentYear ∧ postControl ∧ specific ∧ ¬regular ↔
      currentYear ∧ postControl ∧ 2≤active ∧ active≤3) := by grind

--@ 12958 | 养殖购入例外只及三类购买限制，不解无商业证来源禁令和配额物种另书准 | 依法认定来源类别，首次交易，普通经销与初购授权已具，超限或关闭等合为一项，仅核许可范围
theorem primaryPurchase (cultured barred supplier quota written : Bool) :
    let gate := (cultured ∨ ¬barred) ∧ supplier ∧ (quota → written)
    (cultured ∧ ¬gate ↔ cultured ∧ (¬supplier ∨ (quota ∧ ¬written))) ∧
    (gate ∧ barred ↔ cultured ∧ supplier ∧ barred ∧ (¬quota ∨ written)) := by grind

--@ 12961 | 个人休闲海钓年满六十仅免证费，未满十六或法定残障则免申请 | 只看本地普通私人活动，非包船及商业留用，无互惠，年龄同申请时，不推未免者必收费
theorem freeOrExempt (age : Nat) (disability : Bool) :
    let exempt := age<16 ∨ disability
    let free := 60≤age
    (¬exempt ∧ ¬free ↔ 16≤age ∧ age≤59 ∧ ¬disability) ∧
    (free ∧ ¬exempt ↔ 60≤age ∧ ¬disability) ∧
    (free ∧ exempt ↔ 60≤age ∧ disability) := by grind

--@ 12961 | 营业载客按容量六七分档不是实载人数，超六须同时张贴并口头导引 | 载客证有效，基础口头告知已作，容量与载客均指垂钓旅客
theorem passengerNotices (capacity actual : Nat) (bound : actual≤capacity)
    (posted directed : Bool) :
    let rule (n : Nat) := 7≤n → posted ∧ directed
    (rule capacity → rule actual) ∧
    (rule actual ∧ ¬rule capacity ↔ actual≤6 ∧ 7≤capacity ∧ (¬posted ∨ ¬directed)) := by grind

--@ 12959 12962 | 近海或沿海许可与联邦资格叠加的跟踪义务不等同近海续证二月二十八日收件门 | 2023年5月后指定商业船、法规所涉行程，联邦证及两种州证类型按认定，固定及时办结、无有效迟延例外，日期月日坐标
theorem dualLicenses (offshore coastal federal : Bool) (report application : Nat) :
    let tracking := (offshore ∨ coastal) ∧ federal
    let renewal := offshore ∧ report≤228 ∧ application≤228
    (tracking ∧ ¬offshore ↔ coastal ∧ federal ∧ ¬offshore) ∧
    (renewal ∧ ¬tracking ↔ offshore ∧ max report application≤228 ∧ ¬federal) := by grind

--@ 12965 12975 | 州水域作业与州内卸鲱的禁令用登记长及总长不同口径，卸鲱双门按并列严格超过读法 | 仅比较条文指向，前者限州水域，后者包括外海合法取得，马力恰三千文义不裁，非作业建议
theorem jurisdictionLength (registered overall power : Nat) (exclude : power≠3000) :
    let fishingBar := 72<registered
    let landingBar := 165<overall ∧ 3000<power
    (fishingBar ∧ ¬landingBar ↔ 73≤registered ∧ (overall≤165 ∨ power<3000)) ∧
    (landingBar ∧ registered=overall → fishingBar) := by omega


--@ 12952 12955 | 1992年4月2日后移动渔业管控日可能限制将来准入，不能据此把当年现证提前失效 | 固定适用拖曳类非明列排除，当前为1992年获证日后当年，12月31日届满，无延长、撤销等，未裁新制度具体标准
theorem cutoffAndExpiration (issued now : Nat) (ordered : issued≤now)
    (current : now≤19921231) :
    let uncertain := 19920402<issued
    let unexpired := now≤19921231
    (uncertain ∧ unexpired ↔ issued>19920402) ∧
    (now≤19920402 → ¬uncertain) ∧ (issued=19920403 → unexpired ∧ uncertain) := by omega

--@ 13533 13535 | 先前协议或裁判的实施处分不得依通常路径申诉，单纯变更仅能挑战变更项；未按时请求不计入十日程序 | 固定变更许可处分，排除另行救济，复议申请完备，裁定后诉求亦按时提出，仅核限定项
theorem modifiedTerms (days : Nat) (changed implements : Bool) :
    let formal := days≤10 ∧ changed ∧ ¬implements
    (days≤10 ∧ ¬formal ↔ days≤10 ∧ (¬changed ∨ implements)) ∧
    (formal ∧ (implements ∨ ¬changed) → False) := by grind

--@ 13588 13591 13593 31188 | 基金企业转让例外能使不同期限失去影响，只有非例外转让才会受窗口分歧影响 | 同一社会平等企业、已受资助购置的受限资产，受让方限两版都承认的企业或经认可个人，仅比较禁止目的，不比较回收
theorem transferException (lawWindow contractWindow eligibleFirm qualifiedPerson : Bool) :
    let excepted := eligibleFirm ∨ qualifiedPerson
    let law := lawWindow ∧ ¬excepted
    let rule := contractWindow ∧ ¬excepted
    ((law ↔ rule) ↔ excepted ∨ (lawWindow ↔ contractWindow)) ∧
    (law ∧ ¬rule ↔ lawWindow ∧ ¬contractWindow ∧ ¬eligibleFirm ∧ ¬qualifiedPerson) := by grind

end MA.Chapters67.Chapters
#print axioms MA.Chapters67.Chapters.landIdentification
#print axioms MA.Chapters67.Chapters.doneePromises
#print axioms MA.Chapters67.Chapters.conservationChoice
#print axioms MA.Chapters67.Chapters.bogApplicant
#print axioms MA.Chapters67.Chapters.priorDetermination
#print axioms MA.Chapters67.Chapters.lotteryTier
#print axioms MA.Chapters67.Chapters.lotteryClocks
#print axioms MA.Chapters67.Chapters.jointRenovation
#print axioms MA.Chapters67.Chapters.creditElection
#print axioms MA.Chapters67.Chapters.criticalArea
#print axioms MA.Chapters67.Chapters.infrastructureLoan
#print axioms MA.Chapters67.Chapters.agencyStanding
#print axioms MA.Chapters67.Chapters.coastEffects
#print axioms MA.Chapters67.Chapters.channelDepth
#print axioms MA.Chapters67.Chapters.portGrouping
#print axioms MA.Chapters67.Chapters.boundaryProject
#print axioms MA.Chapters67.Chapters.boundaryNotice
#print axioms MA.Chapters67.Chapters.passiveLandlord
#print axioms MA.Chapters67.Chapters.boardDenominators
#print axioms MA.Chapters67.Chapters.confidentialAccess
#print axioms MA.Chapters67.Chapters.reapply
#print axioms MA.Chapters67.Chapters.appealMail
#print axioms MA.Chapters67.Chapters.reopening
#print axioms MA.Chapters67.Chapters.experienceTracks
#print axioms MA.Chapters67.Chapters.renewalCredits
#print axioms MA.Chapters67.Chapters.professionalGrievance
#print axioms MA.Chapters67.Chapters.advisoryCopy
#print axioms MA.Chapters67.Chapters.professionalConflict
#print axioms MA.Chapters67.Chapters.complaintRecord
#print axioms MA.Chapters67.Chapters.decisionRoles
#print axioms MA.Chapters67.Chapters.recommendedRecord
#print axioms MA.Chapters67.Chapters.suspensionLetter
#print axioms MA.Chapters67.Chapters.cureAndSettlement
#print axioms MA.Chapters67.Chapters.inactiveRegister
#print axioms MA.Chapters67.Chapters.withoutPrior
#print axioms MA.Chapters67.Chapters.correctionPlan
#print axioms MA.Chapters67.Chapters.twoClients
#print axioms MA.Chapters67.Chapters.remedialOption
#print axioms MA.Chapters67.Chapters.penaltyService
#print axioms MA.Chapters67.Chapters.amountOnly
#print axioms MA.Chapters67.Chapters.adjudicatoryScope
#print axioms MA.Chapters67.Chapters.partyStatus
#print axioms MA.Chapters67.Chapters.recusalRecord
#print axioms MA.Chapters67.Chapters.publicCopies
#print axioms MA.Chapters67.Chapters.answerException
#print axioms MA.Chapters67.Chapters.heardMotion
#print axioms MA.Chapters67.Chapters.subpoenaLead
#print axioms MA.Chapters67.Chapters.settlementFinal
#print axioms MA.Chapters67.Chapters.categoricalOperation
#print axioms MA.Chapters67.Chapters.incidentReports
#print axioms MA.Chapters67.Chapters.enforcementHold
#print axioms MA.Chapters67.Chapters.photographDelay
#print axioms MA.Chapters67.Chapters.independentBars
#print axioms MA.Chapters67.Chapters.serviceArea
#print axioms MA.Chapters67.Chapters.namedCarrier
#print axioms MA.Chapters67.Chapters.copyRecipients
#print axioms MA.Chapters67.Chapters.municipalChange
#print axioms MA.Chapters67.Chapters.costRecovery
#print axioms MA.Chapters67.Chapters.industrialAmendment
#print axioms MA.Chapters67.Chapters.noticeProfile
#print axioms MA.Chapters67.Chapters.waterPlant
#print axioms MA.Chapters67.Chapters.groupLimits
#print axioms MA.Chapters67.Chapters.combinedPermit
#print axioms MA.Chapters67.Chapters.approvalActors
#print axioms MA.Chapters67.Chapters.connectionCost
#print axioms MA.Chapters67.Chapters.initialCharge
#print axioms MA.Chapters67.Chapters.chargePetition
#print axioms MA.Chapters67.Chapters.specialFees
#print axioms MA.Chapters67.Chapters.permitSpecialty
#print axioms MA.Chapters67.Chapters.localSources
#print axioms MA.Chapters67.Chapters.reportWindows
#print axioms MA.Chapters67.Chapters.interimSupply
#print axioms MA.Chapters67.Chapters.pricingTrigger
#print axioms MA.Chapters67.Chapters.leakCoverage
#print axioms MA.Chapters67.Chapters.siteReports
#print axioms MA.Chapters67.Chapters.surveyStaff
#print axioms MA.Chapters67.Chapters.repairWindow
#print axioms MA.Chapters67.Chapters.repeatedBreach
#print axioms MA.Chapters67.Chapters.enforcementVersion
#print axioms MA.Chapters67.Chapters.noticeCure
#print axioms MA.Chapters67.Chapters.specificLimit
#print axioms MA.Chapters67.Chapters.staySemantics
#print axioms MA.Chapters67.Chapters.stayStages
#print axioms MA.Chapters67.Chapters.emergencyService
#print axioms MA.Chapters67.Chapters.upsetDefense
#print axioms MA.Chapters67.Chapters.documentPenalty
#print axioms MA.Chapters67.Chapters.theaterExclusivity
#print axioms MA.Chapters67.Chapters.theaterEvidence
#print axioms MA.Chapters67.Chapters.theaterPayroll
#print axioms MA.Chapters67.Chapters.expeditedGate
#print axioms MA.Chapters67.Chapters.supplementClock
#print axioms MA.Chapters67.Chapters.silentExtension
#print axioms MA.Chapters67.Chapters.restartDay
#print axioms MA.Chapters67.Chapters.guardHeadcount
#print axioms MA.Chapters67.Chapters.guardClaims
#print axioms MA.Chapters67.Chapters.equityChannels
#print axioms MA.Chapters67.Chapters.fundOutreach
#print axioms MA.Chapters67.Chapters.restrictionClock
#print axioms MA.Chapters67.Chapters.recoveryBase
#print axioms MA.Chapters67.Chapters.distinctRecords
#print axioms MA.Chapters67.Chapters.exemptionTransfer
#print axioms MA.Chapters67.Chapters.headcountEvidence
#print axioms MA.Chapters67.Chapters.jointDistrict
#print axioms MA.Chapters67.Chapters.planAdoption
#print axioms MA.Chapters67.Chapters.revocationKinds
#print axioms MA.Chapters67.Chapters.completionFiles
#print axioms MA.Chapters67.Chapters.oldWreckPermit
#print axioms MA.Chapters67.Chapters.renewalMeeting
#print axioms MA.Chapters67.Chapters.locationAccess
#print axioms MA.Chapters67.Chapters.suspendedPreserve
#print axioms MA.Chapters67.Chapters.mappedArea
#print axioms MA.Chapters67.Chapters.grandfatheredUse
#print axioms MA.Chapters67.Chapters.advisoryRefiling
#print axioms MA.Chapters67.Chapters.transferBoundary
#print axioms MA.Chapters67.Chapters.basinRequests
#print axioms MA.Chapters67.Chapters.hearingChain
#print axioms MA.Chapters67.Chapters.waiverAudience
#print axioms MA.Chapters67.Chapters.proofAtIssue
#print axioms MA.Chapters67.Chapters.alternativeForms
#print axioms MA.Chapters67.Chapters.vesselScope
#print axioms MA.Chapters67.Chapters.vesselTransfer
#print axioms MA.Chapters67.Chapters.concurrentDemos
#print axioms MA.Chapters67.Chapters.penaltyReferences
#print axioms MA.Chapters67.Chapters.youngSupervisor
#print axioms MA.Chapters67.Chapters.regattaNotice
#print axioms MA.Chapters67.Chapters.abandonment
#print axioms MA.Chapters67.Chapters.localRestrictions
#print axioms MA.Chapters67.Chapters.unsafeUsePath
#print axioms MA.Chapters67.Chapters.youthTraining
#print axioms MA.Chapters67.Chapters.dealerAndOwner
#print axioms MA.Chapters67.Chapters.rentalCertificate
#print axioms MA.Chapters67.Chapters.riverCertificates
#print axioms MA.Chapters67.Chapters.excursionAge
#print axioms MA.Chapters67.Chapters.quotaVacancy
#print axioms MA.Chapters67.Chapters.salmonLicense
#print axioms MA.Chapters67.Chapters.petitionMeeting
#print axioms MA.Chapters67.Chapters.publicationGate
#print axioms MA.Chapters67.Chapters.seasonalAbandonment
#print axioms MA.Chapters67.Chapters.whaleProtection
#print axioms MA.Chapters67.Chapters.transferWaivers
#print axioms MA.Chapters67.Chapters.transferHistory
#print axioms MA.Chapters67.Chapters.primaryPurchase
#print axioms MA.Chapters67.Chapters.freeOrExempt
#print axioms MA.Chapters67.Chapters.passengerNotices
#print axioms MA.Chapters67.Chapters.dualLicenses
#print axioms MA.Chapters67.Chapters.jurisdictionLength
#print axioms MA.Chapters67.Chapters.cutoffAndExpiration
#print axioms MA.Chapters67.Chapters.modifiedTerms
#print axioms MA.Chapters67.Chapters.transferException
