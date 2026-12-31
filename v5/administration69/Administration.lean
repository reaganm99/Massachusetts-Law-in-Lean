import Std
namespace MA.Administration69.Administration
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter19C/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleII/Chapter6A/Section16R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter115/Section3B
-- https://www.mass.gov/regulations/101-CMR-1600-personal-data-use-and-permitted-disclosures-by-and-among-eohhs-and-its-agencies
-- https://www.mass.gov/regulations/101-CMR-1900-workplace-violence-prevention-and-crisis-response-plan
-- https://www.mass.gov/regulations/101-CMR-2700-interagency-review-of-complex-cases
-- https://www.mass.gov/regulations/101-CMR-3100-administration-and-enforcement-of-the-loan-repayment-assistance-program
-- https://www.mass.gov/regulations/102-CMR-1200-minimum-standards-for-child-care-tuition-assistance-and-on-site-or-near-site-subsidized-child-care-placements
-- https://www.mass.gov/regulations/108-CMR-1100-persian-gulf-war-bonus-under-st1992-c153
-- https://www.mass.gov/regulations/108-CMR-1400-certification-of-veterans-agents
-- https://www.mass.gov/regulations/108-CMR-1700-rules-of-procedure
-- https://www.mass.gov/regulations/112-CMR-100-administrative-review-and-fair-hearing
-- https://www.mass.gov/regulations/118-CMR-100-scope-and-authority
-- https://www.mass.gov/regulations/118-CMR-1000-annual-reports
-- https://www.mass.gov/regulations/118-CMR-500-investigations
-- https://www.mass.gov/regulations/118-CMR-600-formal-commissioners-investigations
-- https://www.mass.gov/regulations/118-CMR-800-petition-for-protective-order
-- https://www.mass.gov/regulations/122-CMR-100-criminal-offender-record-checks
-- https://www.mass.gov/regulations/123-CMR-200-investigations-inspections-audits-and-reviews
-- https://www.mass.gov/regulations/129-CMR-300-disclosure-of-health-care-claims-data
-- https://www.mass.gov/regulations/129-CMR-400-disclosure-of-health-care-claims-data-to-a-provider

--@ 5932 5933 5935 5944 | 个案管理不作为及未决范围争议同时落在两张清单，辅助技术资格单独列入复查清单，是否兼落听证其他事由要另查 | MCDHH现有或申请服务的客户。denial含拒绝再申请，service含停减终止或有关不作为，improper含附不当条件。仅比较列名事由，不由未单列否定法定申诉权
theorem enumeratedGrounds :
    let f := fun (client denial service scope improper equipment : Bool) =>
      let ordinary := client && (denial || service || scope || improper)
      (ordinary || (client && equipment), ordinary)
    f true false false false false true = (true,false) ∧
    f true true false false false true = (true,true) ∧
    f true false true false false false = (true,true) ∧
    f true false false true false false = (true,true) ∧
    f true false false false true false = (true,true) ∧
    f false true true true true true = (false,false) := by decide

--@ 5936 5938 5945 | 写明同时请求复查不能替代签署的听证申诉及地方副本。寻求服务继续者即使按时请求两项，也须委员会同意且不造成不当延误 | 限书面听证申请并明确要求先复查，争议可申诉，抬头、地址、事实摘要、可得电话均已填。期限末日开放，先核三十日普通门，再看附加复查，不等同已保住服务
theorem optionalReview :
    let f := fun (received : Nat) (signed localCopy continuation consent delay : Bool) =>
      let valid := signed && localCopy && decide (received ≤ 30)
      (valid,valid && (!continuation || (consent && !delay)))
    f 30 true true false false false = (true,true) ∧
    f 31 true true false true false = (false,false) ∧
    f 8 true true true true false = (true,true) ∧
    f 8 true true true true true = (true,false) ∧
    f 8 true true true false false = (true,false) ∧
    f 8 false true false true false = (false,false) ∧
    f 8 true false false true false = (false,false) := by decide

--@ 5934 5936 5937 5945 5947 | 书面停减通知后只看邮寄日会误判继续服务的十日门。十日以后、三十日以内可仍过普通申请期限；只看1.06还会漏掉减量的十五日预告 | 限暂停或减少，通知内容、回执挂号与抬头均足。普通期限适用于不主张继续的申请，十日单核继续资格。日期相对收件，中央实收，末日开放，排安全威胁、延展与其他适用规则
theorem continuedServices :
    let f := fun (posted arrived advance : Nat) (reduction : Bool) =>
      (decide (posted ≤ 10), decide (arrived ≤ 10), decide (arrived ≤ 30),
        !reduction && decide (advance < 15),decide (advance < 15))
    f 9 11 14 true = (true,false,true,false,true) ∧
    f 10 10 15 true = (true,true,true,false,false) ∧
    f 10 30 14 false = (true,false,true,true,true) ∧
    f 29 31 15 false = (false,false,false,false,false) := by decide

--@ 5934 5936 5946 | 复查决定寄出与实际收到两种二十日算法，按中央收件判断。对任一候选申请集，判定全不变恰为没有申请处在较早截止日之后、较晚截止日及以前 | 同一复查决定，申请人不服且已启动申诉，争点相同。a、b为各起点加二十日后的顺延天数，顺延至次一工作日，合法日历保证截止日有序。不推何者优先或邮寄迟即法定弃权
theorem hearingWindow (sent received a b : Nat) (requests : Nat → Prop)
    (ordered : sent + 20 + a ≤ received + 20 + b) :
    let mailing := sent + 20 + a
    let receipt := received + 20 + b
    ((∀ t, requests t → (t ≤ mailing ↔ t ≤ receipt)) ↔
      ¬ ∃ t, requests t ∧ mailing < t ∧ t ≤ receipt) ∧
    (∀ t, (t ≤ mailing ∧ t ≤ receipt) ↔ t ≤ mailing) := by
  dsimp
  constructor
  · constructor
    · rintro h ⟨t,ht,hm,hr⟩
      have := (h t ht).mpr hr
      omega
    · intro h t ht
      constructor
      · omega
      · intro hr
        have hm : ¬ (sent + 20 + a < t) := fun hh => h ⟨t,ht,hh,hr⟩
        omega
  · intro t; omega

--@ 5934 5936 5946 | 二月寄出与收件相距三日，二十五日中央收到仅过收件门；七月相距一日却因周日顺延而同截止 | 2026年2月3日寄、6日个人收，7月6日寄、7日个人收。起算日不计，末日无其他闭门。输入为月内日号，适用仅限示例，已用法定方式送达。第三列仅为1.15收件算法的逾时拟弃
theorem sameDeadline :
    let f := fun (sent received a b arrival : Nat) =>
      let m := sent + 20 + a
      let r := received + 20 + b
      ((m,decide (arrival ≤ m)),(r,decide (arrival ≤ r)),decide (r < arrival))
    f 3 6 0 0 25 = ((23,false),(26,true),false) ∧
    f 3 6 0 0 27 = ((23,false),(26,false),true) ∧
    f 6 7 1 0 27 = ((27,true),(27,true),false) ∧
    f 6 7 1 0 28 = ((27,false),(27,false),true) := by decide

--@ 5933 5939 | 复查员须跨服务区且未参与原决定。会前通知可改期，未通知缺席可重排或决定，不合作或不交相关资料另可终止 | 固定正式受派雇员。仅在合格后标示三种权能，按各自阶段分别判断，不声称须同时行使或一方缺席必输
theorem administrativeOfficer :
    let f := fun (inArea involved before notified absent uncooperative irrelevant : Bool) =>
      let proper := !(inArea || involved)
      (proper,proper && before && notified,proper && absent,proper && (uncooperative || irrelevant))
    f false false true true false false false = (true,true,false,false) ∧
    f false false false true true false false = (true,false,true,false) ∧
    f false false true false false true false = (true,false,false,true) ∧
    f false false false false false false true = (true,false,false,true) ∧
    f false true true true true true true = (false,false,false,false) ∧
    f true false true true true true true = (false,false,false,false) := by decide

--@ 5940 5941 | 听证一般通知无须复述管辖规则，并不排除不利复查决定另须说明听证适用规则、期限和联系人 | 比较两种不同文书，其他要素均足，rules限1.09(4)(a)要求的具体说明。一般文书无另列特别要求，第三列仅就特别文书判断
theorem decisionNotice :
    let f := fun (adverse rules deadline coordinator : Bool) =>
      (true,adverse,!adverse || (rules && deadline && coordinator))
    f true false true true = (true,true,false) ∧ f true true false true = (true,true,false) ∧
    f true true true false = (true,true,false) ∧ f true true true true = (true,true,true) ∧
    f false false false false = (true,false,true) := by decide

--@ 5933 5942 5951 | 个案管理听证须适格池随机选任，无前案参与和利益冲突，专员另拟复核时才触发补交证据机会 | 仅普通个案管理，非另列州资助可选分支。资格含服务、规则知识及培训。补交列限专员发出意向，独立于选任。只取1.20(2)，不使用库中误并的1.21正文
theorem independentHearing :
    let f := fun (training prior conflict pool random reviewing : Bool) =>
      (training && !prior && !conflict && pool && random,reviewing)
    f true false false true true false = (true,false) ∧
    f true false false true false true = (false,true) ∧
    f true true false true true true = (false,true) ∧
    f true false true true true false = (false,false) ∧
    f false false false true true false = (false,false) ∧
    f true false false false true true = (false,true) := by decide

--@ 5943 5951 | 申请时须告知可由代理人陪同和援助项目，指定听证另发书面告知。全体同意可免七日时限，不能免代理信息 | 个案管理。第一列为申请阶段两类告知，第二列假设时间地点及主持人等已足，末列为律师收费时由当事人负担。无费用免除安排
theorem counselAtTwoStages :
    let f := fun (requestedNotice hearingNotice allAgree charged : Bool) (days : Nat) =>
      (requestedNotice,hearingNotice && (allAgree || decide (7 ≤ days)),charged)
    f false true false true 7 = (false,true,true) ∧ f true true false false 6 = (true,false,false) ∧
    f true true true false 6 = (true,true,false) ∧ f true false true true 7 = (true,false,true) := by decide

--@ 5946 5951 | 复查后请求排期的十五日排定与四十五日开庭、提前七日通知联立。同日排定并寄件时给定开庭日存在排程恰为第七至第四十五日 | 复查已结，已收一份及时排期请求，按1.15(2)与1.20(1)(3)明文时限并用的假设。合法工作日另足，不主张选择复查已放弃的时限当然恢复。无各方豁免或延期
theorem feasibleHearing (day : Nat) :
    (∃ schedule : Nat, schedule ≤ 15 ∧ schedule + 7 ≤ day ∧ day ≤ 45) ↔
      7 ≤ day ∧ day ≤ 45 := by
  constructor
  · rintro ⟨s,_,h,t⟩; omega
  · intro h; exact ⟨0,by decide,by omega,h.2⟩

--@ 5948 | 准许阅卷但认定本人接触有害且已告知时，摘要须个人接受，交适格代理附建议。选专业人员陪阅时无力付费触发机关提供 | 仅公平听证的卷宗查阅，争议由主持者裁定。三种授权非必给；第三项选择后才谈费用，排其他程序
theorem fileAccess :
    let f := fun (acceptSummary representative advice joint unable : Bool) =>
      (acceptSummary,representative && advice,joint && unable)
    f false true true true false = (false,true,false) ∧
    f true true false true true = (true,false,true) ∧
    f false false true false true = (false,false,false) := by decide

--@ 5949 5950 | 机关应出庭、提交完整依据且卷宗到场，与仅引相关部分的建议有别。主持者对相关性与特权争议的裁断另列 | 限机关人员或其律师已完成调查，第三列为本案提出一项证据异议，未推裁断方向。首列是明文强制项，次列是只引卷内相关材料的建议
theorem hearingRecord :
    let f := fun (present basis file relevant privilegeObjection relevanceObjection : Bool) =>
      (present && basis && file,relevant,privilegeObjection || relevanceObjection)
    f true true true false false false = (true,false,false) ∧
    f true true false true true false = (false,true,true) ∧
    f true false true true false true = (false,true,true) ∧
    f true true true true false false = (true,true,false) := by decide

--@ 5952 | 提议支持申请人部分不得仅凭实质证据撤改，还须清楚且有说服力证成与法抵触的明显错误。有利与不利终局告知内容不同 | 仅固定库1.21(8)至(11)。两决定均须实质证据，其他程序合规，专员已决定复核。终局结果作为外部输入限全有利或全不利，未推允许撤改就必须撤改
theorem standardOfReview :
    let f := fun (evidence supports clear contrary favorable : Bool) =>
      (evidence && (!supports || (clear && contrary)),favorable,!favorable)
    f true true false true false = (false,false,true) ∧ f true true true false true = (false,true,false) ∧
    f true true true true false = (true,false,true) ∧ f false false true true true = (false,true,false) := by decide

--@ 5380 5381 5382 | 海湾战争预备役仅培训日不能凑足三十日；书记证明跨一九九〇或一九九一年元旦均可成为初步住所证据，但与是否已证明州内住所分列 | 只核108 CMR 11历史通道，期间取两端内侧，非海湾地区被征召支援、荣誉条件，排短期特例。按时交规定表格。金额美元，住所事实另给，其他证据未排
theorem gulfGuard :
    let f := fun (service training : Nat) (home jan90 jan91 : Bool) =>
      let actual := service - training
      (jan90 || jan91, if home && decide (30 ≤ actual) then some 300 else none)
    f 35 6 true true false = (true,none) ∧ f 35 5 true false true = (true,some 300) ∧
    f 30 0 false true true = (true,none) ∧ f 30 0 true false false = (false,some 300) := by decide

--@ 5383 | 历史海湾奖金书面申诉取三十日内收到，并非三十日内发出。适格者死亡的奖金给继承人，不列入遗产或让与债权人 | 同一历史制度独立审查申诉、已确认可给付的死者分配。第三列限合法继承人可受，第四列是仅凭债权主张被排除。申诉有不利决定并寄对地址，无其他延期，金额及多人比例另定。仅108 CMR 11.04，不适用现行财政机关流程
theorem legacyBoard :
    let f := fun (sent arrived : Nat) (written deceased creditor : Bool) =>
      (written && decide (sent ≤ 30),written && decide (arrived ≤ 30),
        deceased && !creditor, deceased && creditor)
    f 29 31 true true false = (true,false,true,false) ∧
    f 30 30 true true true = (true,true,false,true) ∧
    f 10 11 false true false = (false,false,true,false) := by decide

--@ 5382 5384 | 初步住所文书不能把故意虚假重大事实的口头陈述移出责任门；非重大或不知为假不触发此门。罚金、监禁可并科 | 限历史申报支持陈述，固定为不实，表格已交，先核书记书面证明可接受性与假述构成。末列为该条文本主刑上限且须已成立假述，排附加项目。罚金美元、期间年，不推自动定罪
theorem materialClaim :
    let f := fun (clerk _oral knowing material : Bool) (fine years : Nat) =>
      let offense := knowing && material
      (clerk,offense,offense && decide (fine ≤ 1000 ∧ years ≤ 3 ∧ 0 < fine + years))
    f true true true true 1000 3 = (true,true,true) ∧ f true false true true 1001 0 = (true,true,false) ∧
    f false false true true 0 3 = (false,true,true) ∧ f true true false true 1000 0 = (true,false,false) ∧
    f true true true false 0 2 = (true,false,false) := by decide

--@ 5393 5398 32865 | 新任代理六个月内交完整清楚申请仍可能错过法定训练和认证期限。豁免另须任命机关申请、详载正当理由及最长六月，合格也须批准 | 2015年9月25日后任命。任期按周年月，申请材料包括任命信及身份。三列为申请、未豁免的通常完成门、拟豁免的条件及裁量。不推临时豁免当然延长法定期限
theorem appointmentClocks :
    let f := fun (submitted trained certified months : Nat) (docs petition cause approved : Bool) =>
      (docs && decide (submitted ≤ 6),decide (trained ≤ 6 ∧ certified ≤ 6),
        petition && cause && approved && decide (1 ≤ months ∧ months ≤ 6))
    f 6 6 7 6 true true true false = (true,false,false) ∧
    f 5 5 6 7 true true true true = (true,true,false) ∧
    f 5 6 8 6 false true true true = (false,false,true) ∧
    f 5 6 9 6 true false true true = (true,false,false) ∧
    f 5 6 9 6 true true false true = (true,false,false) := by decide

--@ 5394 | 两科分别达七成，不能以平均代替。第二科替代路径须TRIP通过和指定机构认证，不能补第一科 | 仅0至100整数分数，无豁免，两证齐时假设采纳替代。第三列是误用平均通过而逐科不通过的区域，不裁换卷
theorem examAverage (first second : Nat) (trip officer : Bool) :
    let regular := 70 ≤ first ∧ 70 ≤ second
    let route := 70 ≤ first ∧ (70 ≤ second ∨ (trip ∧ officer))
    (regular → route) ∧
    ((route ∧ ¬regular) ↔ 70 ≤ first ∧ second < 70 ∧ trip ∧ officer) ∧
    ((140 ≤ first + second ∧ ¬regular) ↔
      (first < 70 ∧ 140 ≤ first + second) ∨ (second < 70 ∧ 140 ≤ first + second)) := by
  dsimp; grind

--@ 5394 5395 | 失利后十五日重约下限与成绩单后三月补过上限并存；复阅及内容申诉各三十日分开。获准复阅也不能由未考代理陪同 | 成绩单与失利同日，假设三个月对应九十二日，预约和重考同日，补考成绩另核。复阅申请为书面、获批且陪同人有代表资格。复阅日与申请日不同，不推申诉中止补考钟
theorem examinationReview :
    let f := fun (resit request review appeal : Nat) (untestedAgent : Bool) =>
      (decide (15 ≤ resit ∧ resit ≤ 92),decide (request ≤ 30 ∧ request ≤ review ∧
          review ≤ appeal ∧ appeal ≤ review + 30),!untestedAgent)
    f 14 30 40 70 true = (false,true,false) ∧ f 15 30 40 71 false = (true,false,true) ∧
    f 92 10 14 40 false = (true,true,true) ∧ f 93 30 42 49 false = (false,true,true) := by decide

--@ 5394 5396 5397 32865 | 三考不合格触发机构不合规，获证也不能排除其他违规认定。获准合规计划可结束该项减付却不使托管款提前返还 | 原75%减为50%，限同一市镇现职代理，主管指定期间未另行终止。首列为当期百分比，次列为先前已存托管款可随下次加回。另案输入是已认定的独立一般违规，不推叠减
theorem reimbursement :
    let f := fun (failures : Nat) (passed plan full otherFinding : Bool) =>
      let reduction := decide (3 ≤ failures) && !passed && !plan && !full
      (if reduction || otherFinding then 50 else 75,full)
    f 3 false false false false = (50,false) ∧ f 3 false true false false = (75,false) ∧
    f 2 true false false true = (50,false) ∧ f 1 true false true false = (75,true) := by decide

--@ 5419 5421 5422 | 退役平等委员会可受电子或书面完整申请，文件齐备不能替代州福利失格与列举理由的因果条件 | 限共同核心，即低于荣誉范围内的其他非荣誉退役且争执原政策针对性取向，提交执行秘书，未另有期限问题。第二列仅为该案复核所问因果命题中的肯定分支，未据此自动判有资格
theorem equalityPetition :
    let f := fun (discharge form docs portal email post causal : Bool) =>
      let complete := discharge && form && docs && (portal || email || post)
      (complete,complete && causal)
    f true true true true false false false = (true,false) ∧
    f true true true false true false true = (true,true) ∧
    f true true true false false true true = (true,true) ∧
    f true true false true true false true = (false,false) ∧
    f false true true false false true true = (false,false) := by decide

--@ 5420 32853 | 五席退伍平等委员会在任三至五人、到会者全可投票时，法规固定三人门与法律在任过半门差别恰为三人在任两人到会 | 仅法定人数，两缺额尚待补，实际到会均属任命并在任。暂不适用一般空缺、留任和回避规则。分别隔离解释，不推规章越权或会议有效
theorem vacantSeats (serving present : Nat) (h₁ : 3 ≤ serving) (h₂ : serving ≤ 5)
    (_h₃ : present ≤ serving) :
    let quorumAct := serving < 2 * present
    let quorumRule := 3 ≤ present
    (quorumRule → quorumAct) ∧
    ((quorumAct ∧ ¬quorumRule) ↔ serving = 3 ∧ present = 2) ∧
    ((quorumAct ↔ quorumRule) ↔ (4 ≤ serving ∨ present ≠ 2)) := by
  dsimp; omega

--@ 5420 32853 | 到会、可投和赞成人数分开。四名到会全能投时二比二不形成多数，规则指向送交专员。三名到会一名不能投时在场数不能直接充作可投数 | 仅五名均在任，按州法孤立计所有在场而规章取可投人数，假定每位可投者投有效赞成或反对票。四列为法律人数、规章人数、两门并用后在场多数赞成、两门均满足的平票路径。回避是否影响法定人数另论
theorem tieReferral :
    let f := fun (present qualified yes : Nat) =>
      let joint := decide (5 < 2 * present ∧ 3 ≤ qualified)
      (decide (5 < 2 * present),decide (3 ≤ qualified),joint && decide (present < 2 * yes),
        joint && decide (qualified = 2 * yes))
    f 4 4 2 = (true,true,false,true) ∧ f 4 4 3 = (true,true,true,false) ∧
    f 3 2 2 = (true,false,false,false) ∧ f 5 5 2 = (true,true,false,false) := by decide

--@ 5423 5424 32853 | 退伍平等复核两段三十日加十日，完成件当日受理且推荐书无在途时，合法排程写出决定的最晚日为第七十日 | 满足法定人数，申请收齐及完成同日，审结与投票同日，书面推荐与专员收件同日；17.05三十日按17.06和州法两段读。允许同日，末日均开放。不定义最低处理日
theorem recommendationClock (day : Nat) :
    (∃ review referral : Nat, review ≤ 30 ∧ review ≤ referral ∧ referral ≤ review+30 ∧
      referral ≤ day ∧ day ≤ referral+10) ↔ day ≤ 70 := by
  constructor
  · rintro ⟨v,r,h⟩; omega
  · intro h; exact ⟨min day 30,min day 60,by omega⟩

--@ 5424 | 专员拒绝后的三十日再议与十日DALA申请并非同一门。DALA后司法复审另从其决定收件起算。通知规定同时电邮及邮寄 | 固定双方均已收到同一书面拒绝，无顺延、重新开启或特别中止，司法例另给适格DALA决定。不判再议对其他法定期限的影响
theorem furtherReview :
    let f := fun (refusal tribunal : Nat) (email post : Bool) =>
      (decide (refusal ≤ 30),decide (refusal ≤ 10),decide (tribunal ≤ 30),email && post)
    f 10 31 true false = (true,true,false,false) ∧ f 11 30 false true = (true,false,true,false) ∧
    f 30 30 true true = (true,false,true,true) ∧ f 31 31 true true = (false,false,false,true) := by decide

--@ 5424 32853 | 专员批准委员会身份表决，新增仅凭该认定足证退役性质的规则。与另索证明的假想审查比较，差异须适用新句、已批准、其他条件全过而未附额外证明 | 限专员采纳委员会有利身份表决且认定书已出示的州内项目门。只以申请材料审查日比较，排跨期未决和溯及。固定库§16(e)未含2026年新句，不认定旧法曾要求第二份证明
theorem soleProof (day : Nat) (approved qualifies extra : Bool) :
    let oldCheck := approved ∧ qualifies ∧ extra
    let changed := approved ∧ qualifies ∧ (extra ∨ 20260612 ≤ day)
    (oldCheck → changed) ∧
      ((changed ∧ ¬oldCheck) ↔ 20260612 ≤ day ∧ approved ∧ qualifies ∧ extra = false) ∧
      (changed ↔ oldCheck ∨ (approved ∧ qualifies ∧ 20260612 ≤ day)) := by
  cases approved <;> cases qualifies <;> cases extra <;> simp

--@ 6497 6498 6500 | 士兵之家经常服务者有无独处接触可能决定必查范围。仅公共走廊偶遇排除，隔离空间不排除。无独处可能的扩张须认证并行使裁量 | 固定历史规则涵盖的资助项目、员工或经常服务的志愿者。alone指没有其他通过审查雇员在场的可能，common为仅偶遇且属列明公共区域。另具扩张对象身份
theorem screeningScope :
    let f := fun (alone incidental common certified extend : Bool) =>
      let required := alone && !(incidental && common)
      (required,required || (certified && extend))
    f true true true false true = (false,false) ∧ f true true true true true = (false,true) ∧
    f true true false false false = (true,true) ∧ f true false true false false = (true,true) ∧
    f false false false true false = (false,false) := by decide

--@ 6501 6502 | 司法社区服务参与者提交合法完整声明后仍须官员书面结论。未定罪拘捕或列名轻罪首次定罪不答，不妨碍表内其他应填项完整 | 只取历史规则明确免答的两类与另有依法应答项的情形。免答输入限本案唯一争议字段，问询阶段合法。证书内容为无不可接受风险或全程监督。不将全部参加者推作雇员
theorem declarationAndCertificate :
    let f := fun (noConviction firstListed answered writing safe supervised : Bool) =>
      let whole := noConviction || firstListed || answered
      (whole,whole && writing && (safe || supervised))
    f true false false true false true = (true,true) ∧
    f false true false true true false = (true,true) ∧
    f false false false true true true = (false,false) ∧
    f false false true false true true = (true,false) ∧
    f false false true true false false = (true,false) := by decide

--@ 6503 6504 6505 | 同意初查不替代受雇中定期复查同意。书面无记录结果在原岗位四十五工作日内可作适格证据，但仍要归档，开工前须已获放行 | 雇用表已含用途告知、补充表已在初选后提交。day依已认工作日序号。只测无记录书面结果这一途径，职责分列；不推其他岗位、逾期自动禁用或当然聘用
theorem consentAndStart :
    let f := fun (initial periodic written recorded cleared : Bool) (day : Nat) =>
      let form := initial && periodic
      let proof := written && decide (day ≤ 45)
      (form,proof,recorded,form && proof && recorded && cleared)
    f true false true true true 10 = (false,true,true,false) ∧
    f true true true false true 10 = (true,true,false,false) ∧
    f true true true true false 45 = (true,true,true,false) ∧
    f true true true true true 45 = (true,true,true,true) ∧
    f true true true true true 46 = (true,false,true,false) := by decide

--@ 6500 6506 6507 | B表与C表分别距最后处分十年或五年可过时间门，最后处分按定罪与完全脱离约束的较晚者。差别仅在已过五未过十且另行适格复核合格 | 同等审查事实下分别一项B或C定罪，无未决事项、豁免及其他书证路径。review含法定考量、让候选人补充、清楚有说服力及书面理由。仅过此门，不限其他拒绝理由
theorem lastDisposition (convicted released : Nat) (review : Bool) :
    let gate := fun (years : Nat) => years ≤ min convicted released ∧ review
    (gate 10 → gate 5) ∧
    ((gate 5 ∧ ¬gate 10) ↔ 5 ≤ convicted ∧ 5 ≤ released ∧
      (convicted < 10 ∨ released < 10) ∧ review) ∧
    ((10 ≤ convicted ∧ review ∧ ¬gate 10) ↔ 10 ≤ convicted ∧ released < 10 ∧ review) := by
  dsimp; cases review <;> simp <;> omega

--@ 6500 6506 6507 | A表终身推定仍有个案书证路径。官员不能评估才可用外部专业报告，千小时与两年均满足也不能消除治疗或任职冲突。最终附加复核独立 | 单一推定事项，有潜在独处接触。外部人员具指定许可，评估工时内容、机构付费和有利书证均足，excluded含曾治疗候选人或属雇用机关雇员。结论仅为该路径必要事项
theorem externalAssessment :
    let f := fun (official unavailable excluded reviewed : Bool) (hours years : Nat) =>
      let external := unavailable && !excluded && decide (1000 ≤ hours ∧ 2 ≤ years)
      (official || external, (official || external) && reviewed)
    f false true false true 1000 2 = (true,true) ∧ f false true false true 999 3 = (false,false) ∧
    f false true false true 1200 1 = (false,false) ∧ f false true true true 1200 2 = (false,false) ∧
    f false false false true 1200 2 = (false,false) ∧ f true false true false 0 0 = (true,false) := by decide

--@ 6506 6507 6508 | 服务对象有一人十六岁以下含本岁或主要为六十五岁以上含本岁，不得项目豁免。即使获准，仅及B、C特别门，不能替代附加复核 | 整体客户非空，最小年龄及主要群体由外部核给。无其他脱离推定路径，A、B、C各一独立同事实对照。授予以已考量法定项目、书面认定为条件
theorem narrowExemption :
    let f := fun (youngest : Nat) (olderMajority approved additional : Bool) =>
      let waiver := decide (16 < youngest) && !olderMajority && approved
      (waiver,false,waiver && additional)
    f 16 false true true = (false,false,false) ∧ f 17 false true true = (true,false,true) ∧
    f 17 true true true = (false,false,false) ∧ f 17 false true false = (true,false,false) ∧
    f 17 false false true = (false,false,false) := by decide

--@ 6513 6506 | 未列名而严重程度看似相同须转问，认定相似才依同表处理。认定不似仅进入考虑修订，仍可考虑一般定罪 | 固定对照表D且争议罪名确实未列，也非已经匹配的外地同类条款。结论由专门单位与总法律顾问咨询后作出。第三列是表D附加复核已足，第四列是转修订考虑。非直接聘用
theorem offenseClassification :
    let f := fun (appears resolved similar reviewed : Bool) =>
      let listed := appears && resolved && similar
      (appears,listed,listed && reviewed,appears && resolved && !similar)
    f true false false true = (true,false,false,false) ∧
    f true true false true = (true,false,false,true) ∧
    f true true true false = (true,true,false,false) ∧
    f true true true true = (true,true,true,false) ∧
    f false false false true = (false,false,false,false) := by decide

--@ 6509 6504 6510 | 为定期统计复核设审计程序与维持认证名单各自必需，统计职责不自动授权向未认证者散发个案记录 | 雇用机关已持有个案及统计。主管定期查统计。只核认证门，认证不当然满足其他用途限制，不估罚则。第三列表示审计准备及名单义务皆足
theorem statisticsAndPrivacy :
    let f := fun (auditable roster certified sharing : Bool) =>
      (auditable,!sharing || certified,auditable && roster)
    f true true false true = (true,false,true) ∧ f true false true true = (true,true,false) ∧
    f false true true true = (false,true,false) ∧ f true true false false = (true,true,true) := by decide

--@ 6507 6511 | 录用时应留的书面理由进入后续事件通报。主管收到有记录雇员损害服务对象的指控即须通报，无须先证实；只有通报而缺任用资料仍不够 | 限CHS或供应方雇员，记录为阳性历史。第三列为已触发时缺任用依据的通报；不从通报推事实成立，不涉及他类报告
theorem incidentFile :
    let f := fun (alleged _proven positive immediate basis : Bool) =>
      let duty := alleged && positive
      (duty,duty && immediate && basis,duty && immediate && !basis)
    f true false true true false = (true,false,true) ∧ f true false true true true = (true,true,false) ∧
    f true true true false true = (true,false,false) ∧ f true true false true true = (false,false,false) ∧
    f false false true true true = (false,false,false) := by decide

--@ 6202 6252 19642 | 雇主登记程序违规可同时罚与建议降照，许可建议本身不构成罚款听证触发。拟罚时收报告后二十一日内要书面提出听证并答辩 | 仅§15所列雇主违反已成立，罚额美元，未入名册上诉。第一列核正数上限，第二列是仅建议降照，第三列核拟罚时双文件齐。逾期可能视为放弃，不推自动放弃或许可自动撤销
theorem registryReview :
    let f := fun (amount notice answer : Nat) (recommend : Bool) =>
      let fine := decide (0 < amount ∧ amount ≤ 5000)
      (fine,recommend && (amount == 0),fine && decide (max notice answer ≤ 21))
    f 0 1 1 true = (false,true,false) ∧ f 5000 21 21 true = (true,false,true) ∧
    f 5000 21 22 false = (true,false,false) ∧ f 1 22 20 true = (true,false,false) ∧
    f 5001 20 20 true = (false,false,false) := by decide

--@ 6204 6251 6252 | 报复及登记调查报告均从指派起六十工作日。按历日会误报逾期，登记延展另有申请文字 | 历日和工作日均取次日起已过日数，业务日期已扣周末假日，示例误算的历日末日开放。延展是假设主管准到当日，报复条未明写须申请，仅比句面，未推无请求一定获准
theorem reportDays :
    let f := fun (calendar work : Nat) (requested allowed : Bool) =>
      let timely := decide (work ≤ 60)
      (decide (calendar ≤ 60),timely || allowed,timely || (requested && allowed))
    f 84 60 false false = (false,true,true) ∧ f 91 61 false true = (false,true,false) ∧
    f 91 61 true true = (false,true,true) ∧ f 91 61 true false = (false,false,false) := by decide

--@ 6251 | 报复案必要报告人证人拒绝配合应记载，州雇员可能自证犯罪时不走本款转报处分门。成年主管陪同还需双方同意且不能参与 | 假设证人属法定报告人，主管为本单位主管且无其他利益或涉案。第二列是报其主管及机关，非判已处分。第三列是拟陪同安排合规
theorem protectedWitness :
    let f := fun (refuses state selfRisk chosen agreed speaks : Bool) (age : Nat) =>
      (refuses,refuses && state && !selfRisk,chosen && agreed && !speaks && decide (18 ≤ age))
    f true true true true true false 18 = (true,false,true) ∧
    f true true false true false false 24 = (true,true,false) ∧
    f true false false true true true 25 = (true,false,false) ∧
    f false true false true true false 17 = (false,false,false) := by decide

--@ 6253 6260 19639 | 同案执法调查可能重复或受妨碍时，保护、无损、可后查与他机关合格公允均须另核，缺法定协商不得单据规章启动延缓。正式调查持续监看至另案结案且出报告 | 同时属于普通及委员调查可考虑的执法情形，固定其他纠正措施均合规。第一列是两程序共同门，第二列为已依法延缓委员调查时继续监看。本案只按刑事调查路径，不推必须延缓
theorem safeDeferral :
    let f := fun (duplicate threatened protectedNow noHarm later impartial consulted : Bool) =>
      (duplicate || threatened) && protectedNow && noHarm && later && impartial && consulted
    let monitor := fun (closed issued : Bool) => !(closed && issued)
    f true false true true true true true = true ∧
    f false true true true true true true = true ∧
    f true true true true true true false = false ∧
    f true true true false true true true = false ∧
    f true false false true true true true = false ∧
    monitor true false = true ∧ monitor true true = false := by decide

--@ 6254 | 收初报或调查报告须分别核内容和时限；被要求补证或补做触发补交，即使原件按期。另用本会人员调查必须通知受转机关 | 仅受转机关调查，补证或补做为本会已认定之必要任务，另查为已作出决定。未推迟报必不完整，重交期间另定
theorem followupTasks :
    let f := fun (late needInfo needWork staff : Bool) =>
      (late,needInfo || needWork,staff)
    f false true false true = (false,true,true) ∧ f false false true false = (false,true,false) ∧
    f true false false false = (true,false,false) ∧ f true true true false = (true,true,false) := by decide

--@ 6256 6257 6259 19649 | 投票授权委员调查、调查并复核后投票免听证、投票批准报告是三件事。已免听证不能替代报告批准和附摘要 | 国家机关为照护人，已完成普通调查且有合理依据并查实，已考虑必要因素。假设三名在任且全票参与，委员调查启动后已完成基础取证并复核。第二列是已启动且须听证，第三列是已完成应有听证或有效豁免后核报告发出前条件
theorem separateVotes :
    let f := fun (launch waive approve : Nat) (held summary : Bool) =>
      let started := decide (2 ≤ launch)
      let required := started && decide (waive < 2)
      (started,required,started && (!required || held) && decide (2 ≤ approve) && summary)
    f 1 2 3 true true = (false,false,false) ∧ f 2 1 3 false true = (true,true,false) ∧
    f 2 1 3 true true = (true,true,true) ∧ f 3 2 1 false true = (true,false,false) ∧
    f 3 2 2 false false = (true,false,false) ∧ f 3 2 2 false true = (true,false,true) := by decide

--@ 6207 6208 6209 | 年度活动报告向州长交原件、向两院领导交副本、存馆且公开。建议内容属可选。登记年度审计另在十月底交摘要，不能以活动年报代替 | 上财年活动及约九月十五日另足。摘要给两院书记、两院筹款委员会及联合委员会。按十月三十一日末日开放的年度取值。audit包括年度入录及通知核查
theorem annualDisclosures :
    let f := fun (governor leaders library publicAccess _recommendations audit recipients : Bool) (day : Nat) =>
      (governor && leaders && library && publicAccess, audit && recipients && decide (day ≤ 1031))
    f true true true true false true true 1031 = (true,true) ∧
    f true true true true true true true 1101 = (true,false) ∧
    f true false true true true true true 1031 = (false,true) ∧
    f true true true true true true false 1031 = (true,false) ∧
    f true true false true false false true 1030 = (false,false) := by decide

--@ 6267 6268 6269 | 一般保护申请、紧急申请、改撤申请的列名主体不同。直系家庭成员可因紧急而申请，单凭亲属身份不进入改撤列名；本人及法院指定代表在改撤列 | 仅列名通路，居住地管辖与文书齐。ordinary含已启动调查及有合理根据相信受害且无同意能力；emergency含紧急与无能力，改撤另有现存命令。非认定绝无其他诉权
theorem petitionStanding :
    let f := fun (agency family personal ordinary emergency order : Bool) =>
      (agency && ordinary,(agency || family) && emergency,(agency || personal) && order)
    f true false false true true true = (true,true,true) ∧
    f false true false true true true = (false,true,false) ∧
    f false true true true true true = (false,true,true) ∧
    f true false false false true false = (false,true,false) ∧
    f false false true true true true = (false,false,true) := by decide

--@ 6514 6515 6517 6526 | OVA法定范围内无投诉仍可自行调查；未列程序另须在管辖内且法律许可。委托还须合格雇员或代理人、必要适当且无禁止 | 退伍军人权益机关，独立比较已列调查权、完成相同职责的未列方式与该方式的委托。给定必要性与裁量成立。无投诉并不排除另有必须报告的事件
theorem authorityToAct :
    let f := fun (scope _complaint permitted staff forbidden : Bool) =>
      (scope,scope && permitted,scope && permitted && staff && !forbidden)
    f true false true true false = (true,true,true) ∧
    f true true true true true = (true,true,false) ∧
    f true true false true false = (true,false,false) ∧
    f false true true true false = (false,false,false) ∧
    f true false true false false = (true,true,false) := by decide

--@ 6516 6517 | 受州照护退伍者遭严重伤害或损害迫近均可独立触发立即报告，其他机关已收到不替代向OVA申报。受理后的是否立案仍有裁量 | 限列明行政机关发现即知，排其他类别，已确认严重伤害或迫近风险。末列为本项能启动且选择启动，不推输入为假时无其他职权
theorem criticalReports :
    let f := fun (severe imminent _other filed selected : Bool) =>
      let critical := severe || imminent
      (critical,critical && !filed,critical && selected)
    f true false true false false = (true,true,false) ∧
    f false true true true false = (true,false,false) ∧
    f false true false false true = (true,true,true) ∧
    f false false false false false = (false,false,false) := by decide

--@ 6516 6517 6522 | 对其他机关作初步通知不当然解除投诉人身份保护。无同意确需披露，普通书面匿名请求可在挂号寄通知时过门，公职人员另需提前七个工作日书面通知 | 初步通知为2.09(3)(b)，排2.09(4)正式移交及总法律顾问特例。普通人地址已知且已提出书面不披露要求，双方均适当通知、无其他法定障碍。日数均按通知后经过日
theorem noticeOnly (work calendar : Nat) (necessary sent : Bool) (_valid : work ≤ calendar) :
    let privateGate := necessary ∧ sent
    let publicGate := necessary ∧ sent ∧ 7 ≤ work
    let mistaken := necessary ∧ sent ∧ 7 ≤ calendar
    (publicGate → privateGate) ∧
    ((privateGate ∧ ¬publicGate) ↔ necessary ∧ sent ∧ work < 7) ∧
    ((mistaken ∧ ¬publicGate) ↔ necessary ∧ sent ∧ work < 7 ∧ 7 ≤ calendar) := by
  dsimp; grind

--@ 6518 6519 | 证言传票须专员或总顾问认可申请。少于四十八小时另须缩期说明和建议时点，缺明文必载事项传票无效。有理由书面改期请求二十四小时另计 | 已确定有相关资料，送达方式合法，缩期必要且已给建议时点时shortReason才真。validFields含所有2.06(2)(f)项目。只核三项合规、明定无效及改期请求时间，不推改期必准
theorem summonsNotice :
    let f := fun (officer counsel validFields shortReason : Bool) (hours request : Nat) =>
      ((officer || counsel) && validFields && (decide (48 ≤ hours) || shortReason),
        !validFields,decide (24 ≤ request))
    f true false true false 48 24 = (true,false,true) ∧
    f false true true false 47 24 = (false,false,true) ∧
    f true true true true 36 23 = (true,false,false) ∧
    f false false true true 48 25 = (false,false,true) ∧
    f true false false true 48 25 = (false,true,true) := by decide

--@ 6516 6519 6520 | 文件传票书面改范围五个历日，与证言后宣誓陈述五个工作日不同。向法院在返还期前申请撤销才触发该款暂停，不与机关修改申请混同 | 独立文书，起算点各自给定。撤销申请在萨福克县高院适式提出，未另有法院令，暂停仅针对该传票。假设机关修改申请以送达次日起算，不判未明起点
theorem modificationOrStay :
    let f := fun (calendar work motion due : Nat) =>
      (decide (calendar ≤ 5),decide (work ≤ 5),decide (motion < due))
    f 7 5 4 4 = (false,true,false) ∧ f 5 3 5 4 = (true,true,false) ∧
    f 8 6 4 5 = (false,false,true) ∧ f 5 5 2 3 = (true,true,true) := by decide

--@ 6518 6522 | 合理根据涉嫌犯罪与相信可为州追偿分别触发转报义务，审计后向其他利害机关转交证据另须批准；仅提供初步通知不能充抵正式移交 | OVA完成一宗审计。犯罪转州总检或适当联邦检察官，民事追偿转州总检。第三列仅为正式移交的前提，第四列为已经作出的此类移交
theorem distinctReferrals :
    let f := fun (criminal recovery interested approved actual _preliminary : Bool) =>
      (criminal,recovery,interested && approved,interested && approved && actual)
    f true true true false false true = (true,true,false,false) ∧
    f true false true true false true = (true,false,true,false) ∧
    f false true true true true false = (false,true,true,true) ∧
    f false false false true false false = (false,false,false,false) := by decide

--@ 6516 6523 6528 | 年报须记载123 CMR修撤建议，另发中报不能代替。对批评结论被要求书面回应时，从报告发出起三十个工作日，不从要求日重算 | 年报已有该规章修订建议且正文其他内容足。回应仅核相关机构收到要求且已书面作答，要求不晚于答复，答复转送另足。工作日已排法定假日
theorem reportResponse (annual included interim : Bool) (demand reply : Nat) (ordered : demand ≤ reply) :
    let filed := annual ∧ included
    let valid := reply ≤ 30
    let reset := reply ≤ demand + 30
    (((annual ∨ interim) ∧ ¬filed) ↔ ((annual ∧ ¬included) ∨ (interim ∧ ¬annual))) ∧
    ((reset ∧ ¬valid) ↔ 30 < reply ∧ reply - demand ≤ 30) ∧
    (demand = 0 → (reset ↔ valid)) := by
  dsimp; grind

--@ 6524 6527 | 与执法机关的协作协议必须写保密条款，实际调查共享又使对方人员受保密规定拘束。对本机关雇员，形成图利或偏袒印象本身亦受禁 | 限2.11协作协议已订，是否共享分开，不推资料可以无授权移交。第三列只测列明的意图或印象，未含全部职业守则
theorem sharedConfidentiality :
    let f := fun (clause shared intent appearance : Bool) =>
      (!clause,shared,intent || appearance)
    f false true false true = (true,true,true) ∧ f true false true false = (false,false,true) ∧
    f false false false false = (true,false,false) ∧ f true true false false = (false,true,false) := by decide

--@ 6517 6525 | 一般公开资料先经记录官书面理由和总顾问认定。复制成本门不等于查阅门。投诉资料按非公开申请另交专员答复 | 固定有复制费且无减免，依费用短语仅修饰复制解读。非公开答复不推出给付。投诉记录排法律外另准公开情形
theorem twoRecordRoutes :
    let f := fun (complaint officer counsel paid : Bool) =>
      let publicFile := !complaint && officer && counsel
      (publicFile,publicFile && paid,complaint)
    f false true true false = (true,false,false) ∧ f false true false true = (false,false,false) ∧
    f false true true true = (true,true,false) ∧ f true true true true = (false,false,true) := by decide

--@ 109 110 113 | 复杂案六十日排除句在给定候选集上不改变结果，恰当且仅当不存在其余门槛全足、已合意含付款人却未解决且排队未满六十日的候选。合意蕴含解决时恒不变 | 固定待处置者有紧迫需要，对跨机关分歧采用缺乏共识或未解决任一足够的读法。base含本人条件、住所、材料与提出者资格、无相关未决程序和无需法定住院等。合意与解决的含义是事实输入，未主张二者实际独立
theorem waitRedundancy (S base agreed resolved : Nat → Prop) (days : Nat → Nat) :
    let core := fun i => base i ∧ (¬agreed i ∨ ¬resolved i)
    let screened := fun i => core i ∧ ¬(agreed i ∧ days i < 60)
    let same := ∀ i, S i → (core i ↔ screened i)
    (same ↔ ¬∃ i, S i ∧ base i ∧ agreed i ∧ ¬resolved i ∧ days i < 60) ∧
    ((∀ i, S i → agreed i → resolved i) → same) := by
  dsimp
  constructor
  · constructor
    · rintro h ⟨i,hs,hb,ha,hr,hd⟩
      exact ((h i hs).mp ⟨hb, Or.inr hr⟩).2 ⟨ha,hd⟩
    · intro h i hs
      refine ⟨fun hc => ⟨hc,?_⟩, fun hc => hc.1⟩
      rintro ⟨ha,hd⟩
      exact h ⟨i,hs,hc.1,ha,hc.2.resolve_left (fun hna => hna ha),hd⟩
  · intro h i hs
    refine ⟨fun hc => ⟨hc,?_⟩, fun hc => hc.1⟩
    rintro ⟨ha,_⟩
    exact (hc.2.resolve_left (fun hna => hna ha)) (h i hs ha)

--@ 110 112 113 | 自荐十六岁门不同于独自同意门及不满二十二岁门。未决程序还须有实质关联才排除。符合条件与共同主席确认日期也各自独立 | 申请人年满十八时自己已同意，未成年人无特殊自决授权，监护同意另列。州内住所，适格特殊需求，可能符合至少一机构服务，无共识且紧迫，其他文件齐。pending限所列程序，related由共同主席认定，confirmed指当日已共同确认全部符合
theorem selfReferral :
    let f := fun (age : Nat) (guardian pending related confirmed : Bool) =>
      let applicant := decide (16 ≤ age ∧ age < 22)
      let ready := applicant && (guardian || decide (18 ≤ age)) && !(pending && related)
      (applicant,ready,ready && confirmed)
    f 15 true false false false = (false,false,false) ∧
    f 16 false false false false = (true,false,false) ∧
    f 17 true true false true = (true,true,true) ∧
    f 18 false true true false = (true,false,false) ∧
    f 21 false false false false = (true,true,false) ∧
    f 22 true false false false = (false,false,false) := by decide

--@ 110 114 21335 | 在家等候案依州法五日门与依规章团队紧急认定门的末审期限，判定差集仅是两触发不同时的第六至三十个工作日。按两项都遵守时，只要任一触发便限五个工作日 | 仅比孤立字面条件，同一合格转案与资料齐备日。等候天数从同一基准日核给，紧迫处置需要与团队特别认定分开。无额外延展与意见不合续行。未断言两项独立适用
theorem homeReview (waiting done : Nat) (urgent : Bool) :
    let statute := done ≤ if waiting ≥ 5 then 5 else 30
    let regulation := done ≤ if urgent then 5 else 30
    (¬(statute ↔ regulation) ↔ (¬(waiting ≥ 5 ↔ urgent = true)) ∧ 6 ≤ done ∧ done ≤ 30) ∧
    ((statute ∧ regulation) ↔ done ≤ if waiting ≥ 5 ∨ urgent = true then 5 else 30) := by
  dsimp; grind

--@ 111 114 | 只邀部分成员时仍需儿童权益代表与会。在家等待五天的初会窗口从五工作日变为一工作日，即使并未另触发紧急末审读法 | 其余应邀者、主席召集和通知均满足。限在家等待合适安置且合格转案日已确定。第三列仅标记按27.07(4)在家条款团队是否另认须紧急行动
theorem initialConference :
    let f := fun (waiting first : Nat) (subset oca expedited : Bool) =>
      let timely := decide (first ≤ if waiting ≥ 5 then 1 else 5)
      (subset,timely && oca,expedited)
    f 4 5 true true true = (true,true,true) ∧
    f 5 2 true true false = (true,false,false) ∧
    f 5 1 true false true = (true,false,true) ∧
    f 5 1 true true false = (true,true,false) ∧
    f 4 6 false true true = (false,false,true) := by decide

--@ 109 110 113 | 有共识含谁付款仍未实际解决时，排队第五十九天与第六十天在假设读法下翻转。缺乏共识不能补足紧迫性，满足指定住院排除时等足六十日也无济于事 | 只比复杂案定义两个读法。其余个人和转案条件齐。第三列将合意视为解决。urgent限当前确有紧迫处置需要。hospital限列明等级和须收治的两项都满足
theorem atSixty :
    let f := fun (agreed resolved urgent hospital : Bool) (wait : Nat) =>
      let base := urgent && !hospital
      let lack := base && !(agreed && resolved)
      (lack,lack && !(agreed && decide (wait < 60)),base && !agreed)
    f true false true false 59 = (true,false,false) ∧
    f true false true false 60 = (true,true,false) ∧
    f true true true false 60 = (false,false,false) ∧
    f false false false false 60 = (false,false,false) ∧
    f false false true true 60 = (false,false,false) ∧
    f false false true false 1 = (true,true,true) := by decide

--@ 114 115 117 | 决定必要的安置尚未确定财政归属时有过渡资金用途。资金不足可阻申请获准，不能用此抹去已授权的服务决定的落实职责 | 限最终安置决定涉及服务，分开必要性与已授权，全部为团队所代表的州机构。仅第三列是应在合理时间努力落实。第二列需已有款、申请齐全、秘书咨询并同意，未主张必给
theorem bridge :
    let f := fun (needed unsettled funds approved authorized : Bool) =>
      let use := needed && unsettled
      (use,use && funds && approved,authorized)
    f true true false false true = (true,false,true) ∧
    f true true true false true = (true,false,true) ∧
    f true true true true true = (true,true,true) ∧
    f true false true false true = (false,false,true) ∧
    f false true true false false = (false,false,false) := by decide

--@ 114 115 116 | 审查团队达成一致的决定与不能一致而由主席作的决定都能成为申诉事由。只争转案资格或储备金开支则不走本项。第三十一日不及 | 本人、父母或监护人已收书面报告，按未另顺延的经过日数。输入依次为有效团队结论、依法转主席且已作决定、单项资格争议、单项基金争议和时距。限所示互斥实例，不含服务机构决定、MassHealth措施或其他排除
theorem dispute :
    let f := fun (team chairs intake funding : Bool) (elapsed : Nat) =>
      ((team || chairs) && decide (elapsed ≤ 30),intake || funding)
    f true false false false 30 = (true,false) ∧
    f false true false false 30 = (true,false) ∧
    f false true false false 31 = (false,false) ∧
    f false false true false 3 = (false,true) ∧
    f false false false true 12 = (false,true) := by decide

--@ 118 119 | 个案审查中的书面同意与书面保密承诺均须具备。程序终局后的销毁须兼有原处同意和法律允许。年度公开报告仍不得识别当事人 | 依次比审查中相关人准入、终审并穷尽期限后材料全部销毁而不退还、次年公开汇总。固定其他保密法遵守，报告各阶段耗时、结论齐，staff为已送OCA和两院书记。日期为最迟公开当年有效月日
theorem reportsAndRecords :
    let f := fun (consent pledge source lawful pii staff : Bool) (md : Nat) =>
      (consent && pledge,source && lawful,!pii && staff && decide (md ≤ 1001))
    f true true false true false true 1001 = (true,false,true) ∧
    f true false true true false false 901 = (false,true,false) ∧
    f false true true false false true 1002 = (false,false,false) ∧
    f true true true true true true 1001 = (true,true,false) ∧
    f false false true false false true 930 = (false,false,true) := by decide

--@ 32 33 34 36 37 | 内部法定机构申请核给付金额资料才走本项强制分享。外部组织无个人书面同意时仍须核其他法律独立授权，口头同意不能充书面 | 限提供福利机构持有申请人个人资料，用于另一方项目，除外部法律特别许可外均无法定独立请求。内部用途合法，申请即明示请求。第二列仅为外部无授权障碍，第三列为外部另法许可，不从书面同意单独推出披露义务
theorem disclosureChannels :
    let f := fun (inside request written outsideLaw : Bool) =>
      (inside && request,!inside && (written || outsideLaw),!inside && outsideLaw)
    f true true false false = (true,false,false) ∧
    f true false true false = (false,false,false) ∧
    f false true false false = (false,false,false) ∧
    f false false true false = (false,true,false) ∧
    f false true false true = (false,true,true) := by decide

--@ 34 35 38 | 署长或已指定人员可接触申请人的个人资料，接触权不足以免除最小必要的合理努力。收件机构向第三人转交仍需另有法律授权 | 固定EOHHS内机构持有申请人资料，主管有权访问。第一二列只核该身份门和合理努力门，第三列另查已合法收取的机构就特定转交有无缺授权，保管使用另符合联邦州法
theorem furtherDisclosure (chief delegated careful transmit power : Bool) :
    let access := chief ∨ delegated
    let limited := access ∧ careful
    let breach := transmit ∧ ¬power
    ((access ∧ ¬limited) ↔ ((chief ∨ delegated) ∧ ¬careful)) ∧
    ((limited ∧ breach) ↔ (chief ∨ delegated) ∧ careful ∧ transmit ∧ ¬power) := by
  dsimp; grind

--@ 39 40 41 44 | 只获资助但由外部经营的直接服务项目也须给提出请求的志愿者现行计划。举报其他违反该规章事项亦有不得报复保障 | 固定被资助或经营者对应EOHHS内部单位，排另有许可认证。工作人员固定志愿者，retaliation输入含项目或被指人员为举报而报复，第二列只核个别索取不免另行公开
theorem volunteer :
    let f := fun (fund operated direct request incident other retaliation : Bool) =>
      let covered := direct && (fund || operated)
      (covered,covered && request,covered && retaliation && (incident || other))
    f true false true true false true true = (true,true,true) ∧
    f false true true false true false true = (true,false,true) ∧
    f true false true false false false true = (true,false,false) ∧
    f true false true true true true false = (true,true,false) ∧
    f true true false true true true true = (false,false,false) ∧
    f false false true true true true true = (false,false,false) := by decide

--@ 41 42 45 | 年度审查、必要时修改与每年更新并列。公开供所有职员取得现行计划并不使事故档案向公众开放。主管机关请求才另触发本项合规报告 | 固定年度已届且已公开足本计划，审查含发生事件和所采措施，必要修改未另假定。事故记录已集中完整，无他法要求公开，EOHHS如要求合规报告本例不另要求个案记录
theorem reviewAndReport :
    let f := fun (exam update need revised postCase inquiry : Bool) =>
      (exam && update && (!need || revised),!postCase,inquiry)
    f true true false false false false = (true,true,false) ∧
    f true true true false false true = (false,true,true) ∧
    f true true true true true true = (true,false,true) ∧
    f false true false false true false = (false,false,false) ∧
    f true false false false false true = (false,true,true) := by decide

--@ 40 43 | 替代培训合乎最低标准仍须项目书面认证。新雇员前三月内参加与以后每两年指标独立，书面记录不能用参加事实代替 | 固定直接服务项目的受薪人员，计算完整历月的同日周年界，单一培训路径，间隔为含末次至核查日在内的最大相邻间隔。首项只核培训选型，第二三项分列时钟，第四项合并书面记录
theorem employeeTraining :
    let f := fun (regular standard certified record : Bool) (first gap : Nat) =>
      let course := regular || (standard && certified)
      let start := decide (first ≤ 3)
      let repeatOk := decide (gap ≤ 24)
      (course,start,repeatOk,record && course && start && repeatOk)
    f false true true true 3 24 = (true,true,true,true) ∧
    f false true false true 2 23 = (false,true,true,false) ∧
    f false false true true 1 24 = (false,true,true,false) ∧
    f true false false true 4 24 = (true,false,true,false) ∧
    f true false false true 3 25 = (true,true,false,false) ∧
    f true false false false 2 23 = (true,true,true,false) := by decide

--@ 181 182 183 184 | 经主管核准并由承办商签订的协议，可加不冲突条件。仅因协议条件超出规章列举而跳过，会在合法附加条件未满足时误放，不能以明确抵触书面指引的条款拒付 | 限31.03其他计划分支，已授权并由EOHHS管理。排MassHealth可获联邦参与项目。教育债符合、申请人已入选，协议中未争条款全足。冲突仅删除一条可分离附加条件，不推出必付
theorem supplementaryTerms :
    let f := fun (masshealth federal conflictRule conflictGuide complies : Bool) =>
      let program := !(masshealth && federal)
      let added := program && !(conflictRule || conflictGuide)
      (program,added,program && (!added || complies))
    f false true false false false = (true,true,false) ∧
    f true false false false true = (true,true,true) ∧
    f true true false false true = (false,false,false) ∧
    f false false true false false = (true,false,true) ∧
    f false false false true false = (true,false,true) := by decide

--@ 182 184 | 仅有学位和入选不足。单笔受监管商业贷款或获授权政府贷款均能进教育债门，证明文件和服务承诺还须分别核对 | 限实际发生且合乎合理费用的本科或研究生教育债，degree为形成适格学位，材料须按承办商要求提交，service为已作协议内服务承诺。单债将两个类别视为并列列举，协议另无未足条件
theorem educationDebt :
    let f := fun (publicLoan supervised degree proof service : Bool) =>
      let debt := (publicLoan || supervised) && degree
      (debt,debt && proof && service)
    f true false true true true = (true,true) ∧
    f false true true true true = (true,true) ∧
    f false false true true true = (false,false) ∧
    f true false false true true = (false,false) ∧
    f false true true false true = (true,false) ∧
    f true false true true false = (true,false) := by decide

--@ 185 186 187 | 死亡消灭义务，暂停仅展期。独立认定续展条款失效不自动波及首次暂停或死亡。已违约且已被追缴者在默认一年期限后至首次批准顺延期内，只因暂停改变按期性 | 固定无其他延期免除、无续期，首期暂停获批准且还款期限等长顺延一年。年为同一有效月日距违约的完整周年序号。仅比本金期限，不推暂停期间利息或真实无效裁判
theorem extendedPayment (death suspension renewalInvalid : Bool) (year : Nat) :
    let active := ¬death
    let early := active ∧ year ≤ 1
    let onTime := active ∧ year ≤ (if suspension then 2 else 1)
    let spread := onTime ∧ ¬renewalInvalid
    ((onTime ∧ ¬early) ↔ ¬death ∧ suspension ∧ year = 2) ∧
    ((onTime ∧ ¬spread) ↔ onTime ∧ renewalInvalid) ∧
    (death → ¬onTime) := by
  dsimp; grind

--@ 185 | 不能履行本身与过度困难且违背公平良知是两条路径。仅用后一路会漏掉独立的不能履行，获准仍须裁量 | 限31.05(2)(b)申请，有书面理由并满足协议程序。不合并(2)(a)其他停期好因
theorem discretion :
    let f := fun (impossible hardship inequity grants : Bool) =>
      let grounds := impossible || (hardship && inequity)
      (grounds,grounds && grants)
    f true false false false = (true,false) ∧ f true false false true = (true,true) ∧
    f false true false false = (false,false) ∧ f false false true false = (false,false) ∧
    f false true true true = (true,true) := by decide

--@ 6554 | 旧制正式申请调取理赔数据，补件重算四十五日取指定与实际两日较晚者。提前补件不缩短窗口，迟交补件则推迟 | 2011年普通申请人正式申请未上网文件，无其他法定路径。普通身份和用途保证均按已足输入。指定和实际均为合法日期序号，通知是合理努力目标，不推届满获准。3.03取标题Data Release Procedures
theorem dataApplication (specified supplied notified : Nat) :
    let target := notified ≤ max specified supplied + 45
    let byActual := notified ≤ supplied + 45
    let byDesign := notified ≤ specified + 45
    (target ↔ byActual ∨ byDesign) ∧
    ((target ∧ ¬byActual) ↔ supplied + 45 < notified ∧ notified ≤ specified + 45) ∧
    ((target ∧ ¬byDesign) ↔ specified + 45 < notified ∧ notified ≤ supplied + 45) := by
  dsimp; omega

--@ 6554 6555 6556 | 公开使用文件也可能尚未登网。普通正式申请须书面用途承诺，符合放行条件而非网站所列者有收费门，困难与实际豁免要分开。不合质量标准和实质不完整各自阻断 | 旧制外部个人正式请求审查，已获必要批准，除用途承诺外材料齐。无其他授权，非州机关或本方核验。只检放行和收费条件，不推有权获得。已上网指同一文件另已贴上，仍测向理事会正式申请
theorem fileFee :
    let f := fun (written complete quality posted hardship waived : Bool) =>
      let release := written && complete && quality
      (posted,release,release && !posted && !(hardship && waived))
    f true true true false false false = (false,true,true) ∧
    f true true true false true false = (false,true,true) ∧
    f true true true false true true = (false,true,false) ∧
    f true true true true false false = (true,true,false) ∧
    f true true false false false false = (false,false,false) ∧
    f true false true false false false = (false,false,false) ∧
    f false true true false false false = (false,false,false) := by decide

--@ 6554 6556 | 旧制州机关取得公共使用文件有免费特则，定制费用另限实际成本，先告估额。后续新用途走简化审查仍须初审已准及已有机构间协议 | 限州机关申请为公众利益，非自定义部分收费一律排除。定制部分仅取收费恰等成本且预告的一条许可路径，未断定必须收费。免费指公共文件本身，第一列为可简化，第二列为能另收定制费
theorem stateRequest :
    let f := fun (approved agreement custom estimate : Bool) (fee cost : Nat) =>
      (approved && agreement,custom && estimate && decide (fee = cost))
    f true false true true 75 75 = (false,true) ∧
    f true true true false 75 75 = (true,false) ∧
    f false true true true 76 75 = (false,false) ∧
    f true true false false 0 0 = (true,false) := by decide

--@ 6554 6557 | 对一申请人与特定情形宣告三十日限无效，不当然扩张到另一申请人或另一事实。理由义务独立，延迟通知与否不改变条文明列的决定日起算 | 旧制普通申请人仅拒绝申诉。假定个案裁判只除时限，不创设替代时限或其他补救。第一列限未受裁判影响的三十日门是否仍适用，第二列为输入理由与剩余时间门合取，第三列为改用实际收件日起算的对照。无顺延
theorem asApplied :
    let f := fun (person facts reasons : Bool) (file notice : Nat) =>
      let clock := !(person && facts)
      (clock,reasons && (!clock || decide (file ≤ 30)),reasons && (!clock || decide (file ≤ notice + 30)))
    f true true true 31 6 = (false,true,true) ∧ f true true false 16 6 = (false,false,false) ∧
    f false true true 31 6 = (true,false,true) ∧ f true false true 31 4 = (true,false,true) ∧
    f false false true 30 8 = (true,true,true) := by decide

--@ 6556 6558 6559 6560 | 本方核准确性渠道可供药房及医疗产品供应者，不因第三方管理机构中转而排除。但资料须来自本方，及时书面意见应于发布前考虑，收到资料后转给他人须另有法律依据 | 旧制双方均已具法定身份、承保人含受管辖且履行约定职能的管理人。药房或供应者限定各为一列。own含数据来源和核验目的。示例通过第一门者均已收档，最后一列测转理事会以外机关的额外授权
theorem accuracyRoute :
    let f := fun (pharmacy vendor own timely written otherLaw : Bool) =>
      let route := (pharmacy || vendor) && own
      (route,route && timely && written,route && otherLaw)
    f true false true true true false = (true,true,false) ∧
    f false true true false true true = (true,false,true) ∧
    f false true true true false false = (true,false,false) ∧
    f true false false true true true = (false,false,false) ∧
    f false false true true true false = (false,false,false) := by decide

--@ 6552 6553 6554 6556 | 在旧制下，即使副本从未离开理事会，让外部直接阅览申报资料也属披露。不能仅凭公开记录申请获准。另一条独立法定授权或正当公布途径要另外查 | 固定为处理人提交或由此直接导出的有关数据，仅比较读或交付副本，非内部流转。lawful包含按当时州法及规章完成授权或合规公布，已满足全部保密与资料品质条件。第二列仅为本门欠缺
theorem externalAccess :
    let f := fun (external inspect copy publicDemand lawful : Bool) =>
      let release := external && (inspect || copy)
      (release,release && !lawful,release && publicDemand && !lawful)
    f true true false true false = (true,true,true) ∧
    f true false true false false = (true,true,false) ∧
    f true true false true true = (true,false,false) ∧
    f false true true true false = (false,false,false) ∧
    f true false false false false = (false,false,false) := by decide

--@ 6554 6556 | 公开使用文件未上网时，一般申请人非困难豁免要付费，州机关仍有免费专门句。州机关改要定制时另计可收的实际成本，不当然收一般费 | 已准予提供。agency为州机关，custom为另订制，exemption含困难已证明且获准，普通费用取已批准正额。首列为忽略专门句的基准金额，第二列是适用专门句并选择全收定制实际成本的情景
theorem specificFee :
    let f := fun (agency posted exemption custom : Bool) (cost : Nat) =>
      let regular := if posted || exemption then 0 else 100
      (regular, if agency then (if custom then cost else 0) else regular)
    f true false false false 0 = (100,0) ∧ f true false false true 55 = (100,55) ∧
    f true true false true 60 = (0,60) ∧ f false false false false 0 = (100,100) ∧
    f false false true false 0 = (0,0) := by decide

--@ 598 599 600 | 采购按通知日，1992年7月1日起五十名全职人员不能以少于五十人的认证过关。旧约续期及指定承包人拨款排除。触发法定例外仍需两方同时认证 | 仅限有偿书面采购，排其他合同排除和独立资格。人数已按每周35小时口径给定。cert是如实证明人数，special限满足其一法定紧急条件，secretary含获授权代表。第二列为有门槛却无例外或豁免
theorem awardingDate :
    let f := fun (date people : Nat) (cert renewal earmark special unit secretary : Bool) =>
      let scope := decide (date ≥ 19920701) && !renewal && !earmark
      let exempt := cert && decide (people < 50)
      (scope,scope && !(exempt || (special && unit && secretary)))
    f 19920630 50 false false false false false false = (false,false) ∧
    f 19920701 50 false false false false false false = (true,true) ∧
    f 19920701 49 true false false false false false = (true,false) ∧
    f 19920701 49 false false false false false false = (true,true) ∧
    f 19920901 51 false true false false false false = (false,false) ∧
    f 19920901 50 false false true false false false = (false,false) ∧
    f 19920901 50 false false false true true false = (true,true) ∧
    f 19920901 50 false false false true true true = (true,false) := by decide

--@ 598 599 600 601 | 学费援助的最低贡献按年工资总额千分之二点五。若将每周十七个半小时以上但不足三十五小时者从工资分母排除，误放恰为原分母已足而扩大分母超额。全职人数门和反歧视门分立 | 已达到五十全职的雇主，选学费资助且经认证，非DCAP路径。依12.04员工定义读分母含上述稳定排班人员而无更短班。现金和认可实物贡献与工资取同币值整数，不取整。favor为已构成所列偏袒，不推自动解约
theorem payrollGap (full part cash kind : Nat) (favor : Bool) :
    let allowance := (cash + kind) * 400
    let status := fun salary => salary ≤ allowance ∧ ¬favor
    ((status full ∧ ¬status (full + part)) ↔
       ¬favor ∧ full ≤ allowance ∧ allowance < full + part) ∧
    (status (full + part) → status full) ∧
    (part = 0 → (status full ↔ status (full + part))) := by
  dsimp; grind

--@ 599 601 | 场外受补贴的保留名额若同时满足三英里和十五分钟限制即过就近一门。把二者读作任一会放过虽近却慢和虽远却快两类；仍须满足出资额 | 采用限较小范围的交集读法，固定合法照护的保留名额、低于原价、适合子女且非场内。距离以十分之一英里计。限个案计算，不排其他方式满足资格
theorem nearSite :
    let f := fun (distance minutes contribution annual : Nat) =>
      let reach := decide (distance ≤ 30 ∧ minutes ≤ 15)
      let budget := decide (400 * contribution ≥ annual)
      (reach && budget,decide (distance ≤ 30 ∨ minutes ≤ 15) && budget)
    f 30 15 2500 1000000 = (true,true) ∧ f 31 14 2500 1000000 = (false,true) ∧
    f 29 16 2500 1000000 = (false,true) ∧ f 30 15 2499 1000000 = (false,false) := by decide
end MA.Administration69.Administration
#print axioms MA.Administration69.Administration.enumeratedGrounds
#print axioms MA.Administration69.Administration.optionalReview
#print axioms MA.Administration69.Administration.continuedServices
#print axioms MA.Administration69.Administration.hearingWindow
#print axioms MA.Administration69.Administration.sameDeadline
#print axioms MA.Administration69.Administration.administrativeOfficer
#print axioms MA.Administration69.Administration.decisionNotice
#print axioms MA.Administration69.Administration.independentHearing
#print axioms MA.Administration69.Administration.counselAtTwoStages
#print axioms MA.Administration69.Administration.feasibleHearing
#print axioms MA.Administration69.Administration.fileAccess
#print axioms MA.Administration69.Administration.hearingRecord
#print axioms MA.Administration69.Administration.standardOfReview
#print axioms MA.Administration69.Administration.gulfGuard
#print axioms MA.Administration69.Administration.legacyBoard
#print axioms MA.Administration69.Administration.materialClaim
#print axioms MA.Administration69.Administration.appointmentClocks
#print axioms MA.Administration69.Administration.examAverage
#print axioms MA.Administration69.Administration.examinationReview
#print axioms MA.Administration69.Administration.reimbursement
#print axioms MA.Administration69.Administration.equalityPetition
#print axioms MA.Administration69.Administration.vacantSeats
#print axioms MA.Administration69.Administration.tieReferral
#print axioms MA.Administration69.Administration.recommendationClock
#print axioms MA.Administration69.Administration.furtherReview
#print axioms MA.Administration69.Administration.soleProof
#print axioms MA.Administration69.Administration.screeningScope
#print axioms MA.Administration69.Administration.declarationAndCertificate
#print axioms MA.Administration69.Administration.consentAndStart
#print axioms MA.Administration69.Administration.lastDisposition
#print axioms MA.Administration69.Administration.externalAssessment
#print axioms MA.Administration69.Administration.narrowExemption
#print axioms MA.Administration69.Administration.offenseClassification
#print axioms MA.Administration69.Administration.statisticsAndPrivacy
#print axioms MA.Administration69.Administration.incidentFile
#print axioms MA.Administration69.Administration.registryReview
#print axioms MA.Administration69.Administration.reportDays
#print axioms MA.Administration69.Administration.protectedWitness
#print axioms MA.Administration69.Administration.safeDeferral
#print axioms MA.Administration69.Administration.followupTasks
#print axioms MA.Administration69.Administration.separateVotes
#print axioms MA.Administration69.Administration.annualDisclosures
#print axioms MA.Administration69.Administration.petitionStanding
#print axioms MA.Administration69.Administration.authorityToAct
#print axioms MA.Administration69.Administration.criticalReports
#print axioms MA.Administration69.Administration.noticeOnly
#print axioms MA.Administration69.Administration.summonsNotice
#print axioms MA.Administration69.Administration.modificationOrStay
#print axioms MA.Administration69.Administration.distinctReferrals
#print axioms MA.Administration69.Administration.reportResponse
#print axioms MA.Administration69.Administration.sharedConfidentiality
#print axioms MA.Administration69.Administration.twoRecordRoutes
#print axioms MA.Administration69.Administration.waitRedundancy
#print axioms MA.Administration69.Administration.selfReferral
#print axioms MA.Administration69.Administration.homeReview
#print axioms MA.Administration69.Administration.initialConference
#print axioms MA.Administration69.Administration.atSixty
#print axioms MA.Administration69.Administration.bridge
#print axioms MA.Administration69.Administration.dispute
#print axioms MA.Administration69.Administration.reportsAndRecords
#print axioms MA.Administration69.Administration.disclosureChannels
#print axioms MA.Administration69.Administration.furtherDisclosure
#print axioms MA.Administration69.Administration.volunteer
#print axioms MA.Administration69.Administration.reviewAndReport
#print axioms MA.Administration69.Administration.employeeTraining
#print axioms MA.Administration69.Administration.supplementaryTerms
#print axioms MA.Administration69.Administration.educationDebt
#print axioms MA.Administration69.Administration.extendedPayment
#print axioms MA.Administration69.Administration.discretion
#print axioms MA.Administration69.Administration.dataApplication
#print axioms MA.Administration69.Administration.fileFee
#print axioms MA.Administration69.Administration.stateRequest
#print axioms MA.Administration69.Administration.asApplied
#print axioms MA.Administration69.Administration.accuracyRoute
#print axioms MA.Administration69.Administration.externalAccess
#print axioms MA.Administration69.Administration.specificFee
#print axioms MA.Administration69.Administration.awardingDate
#print axioms MA.Administration69.Administration.payrollGap
#print axioms MA.Administration69.Administration.nearSite
