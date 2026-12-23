import Std
namespace MA.Disclosure38
-- Massachusetts public records. Eligibility for a discretionary measure is not an award.
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleX/Chapter66/Section10
-- https://www.mass.gov/doc/950-cmr-32-public-records-access/download#page=8
-- Public benefit is normalized to the narrower statutory test for the first comparison.
def statutory (significant noncommercial hardship : Prop) :=
  (significant ∧ noncommercial) ∨ hardship
def listed (benefit noncommercial hardship : Prop) :=
  benefit ∨ noncommercial ∨ hardship
--@ 26622 17341 | 费用减免的成文法第10(d)(v)与规章32.07(2)(k)三项择一路径，恰在有支付能力且显著公益和非主要商业两者只满足一项时分离 | 公益先按同一较窄标准，非商业指不主要服务请求者商业利益；只比明示减费入口，未推定有权免费
theorem waiverDelta (p n h : Prop) :
    (listed p n h ∧ ¬statutory p n h) ↔
    ¬h ∧ ((p ∧ ¬n) ∨ (¬p ∧ n)) := by
  unfold listed statutory
  grind

--@ 26622 17341 | 单纯为个人非商业用途、无显著公益且付得起时仅规章列举理由命中；若无力全付，两者均命中 | 请求有效、费用原本可收，未引入判决或费用裁量事实，不把法条未列原因理解为法定禁止
theorem privateUse :
    listed False True False ∧ ¬statutory False True False ∧
    listed False True True ∧ statutory False True True := by
  simp [listed,statutory]

--@ 26622 17341 | 若把规章公益理解为更宽泛条件，则只有在付得起、商业为主且宽泛公益成立而显著贡献不成立时，才会比统一公益口径多纳入 | 假定显著贡献蕴涵宽泛公益；只测试两种规章读法及相对法条新增的部分
theorem broaderPublic (significant benefit n h : Prop) (sub : significant → benefit) :
    ((listed benefit n h ∧ ¬statutory significant n h) ∧
      ¬(listed significant n h ∧ ¬statutory significant n h)) ↔
    benefit ∧ ¬significant ∧ ¬n ∧ ¬h := by
  unfold listed statutory
  grind

--@ 26622 17341 | 地方机关恰用两小时且人口等于两万时，规章明列前两小时可计费而法条超过两小时这一前件不成立 | 仅汇编工作、有十年普查证明、及时合规回复与估价。把法条前件当必要条件才会产生排除效果，不判断收费是否合法
theorem threshold (minutes population : Nat) (pos : 0 < minutes) :
    (population ≤ 20000 ∧ 0 < min minutes 120 ∧ ¬(120 < minutes)) ↔
      population ≤ 20000 ∧ minutes ≤ 120 := by omega

def smallPaidMinutes (pop minutes : Nat) :=
  if minutes ≤ 120 then 0 else if pop ≤ 20000 then minutes else minutes - 120
--@ 26622 17341 | 按超过两小时才启动的合并解释，120到121分钟时可计分钟增量在两万人及以下为121，超过两万人仅为1 | 官员举证充分、单纯汇编、未减免，按分钟建模不规定实际收费粒度
theorem smallJump (pop : Nat) :
    smallPaidMinutes pop 121 - smallPaidMinutes pop 120 =
      if pop ≤ 20000 then 121 else 1 := by
  simp [smallPaidMinutes]

--@ 26622 17341 | 小地方前两小时授权清单未列检索；若只把汇编等计入前段与全部计入相比，差值恰为前段检索分钟 | 限总工时超两小时、人口不超两万，前两小时由纯检索与汇编组成；不把清单沉默判作排除
theorem searchOmission (search compile later : Nat) (splitTime : search + compile = 120)
    (_long : later > 0) :
    (120+later) - (compile+later) = search := by omega

--@ 17336 17341 26622 | 州机构把制作原记录或纠错时间混入检索及分离时间，使原本无可计工时的一单越过四小时，恰在错误加时超过剩余免费额度时 | 真实工时均合格，分离工作已依法或经批准，错误时间不另属合格工作；只计劳动部分
theorem falseCharge (valid creation correction : Nat) :
    (valid-240 = 0 ∧ 0 < valid+creation+correction-240) ↔
    valid ≤ 240 ∧ 240-valid < creation+correction := by omega

--@ 26622 17341 | 普通黑白复制以每页五分及总实际成本双重封顶，若另取电子方式则复制费为零，但存储介质实费仍可单列 | 已及时回复和估价，无免收、减收或其他上限，复制成本与介质成本分离，单位美分
theorem medium (pages direct storage : Nat) :
    let paper := min (5*pages) direct + storage
    let electronic := storage
    (electronic < paper ↔ pages > 0 ∧ direct > 0) ∧ paper ≤ direct+storage := by
  dsimp
  omega

--@ 26622 17341 | 逾十工作日才作第10(b)回复，即便估价及时也不能满足收费必要条件；反过来及时回复而估价迟也不能通过双重检查 | 仅当依法应回复、应估价且产生可收费成本；书面、分项、履行前及内容要求另核
theorem independentClocks (response estimate : Nat) :
    (min response estimate ≤ 10 ∧ 10 < max response estimate) ↔
      (response ≤ 10 ∧ 10 < estimate) ∨ (estimate ≤ 10 ∧ 10 < response) := by omega

--@ 26622 17341 | 先前欠费之外，规章要求先前估价合规且曾同意付费；两明示门槛不同的情况恰为已欠且本次拒绝书合规、先前至少一项欠缺 | 仅针对过往已制作记录，拒绝书包含分项余额及理由。不排除法条也隐含有效欠款前提
theorem arrears (owed written estimate agreed : Prop) :
    ((owed ∧ written) ∧ ¬(owed ∧ written ∧ estimate ∧ agreed)) ↔
      owed ∧ written ∧ (¬estimate ∨ ¬agreed) := by grind

--@ 26622 | 延期申请一般从初收起20工作日内，机关本身15工作日的延后交付上限先到。地方25日则不存在同一空档 | 仅看未获批前普通延期申请窗口，不计主管认定后另起窗口，自愿同意、尽速义务与正当理由另查；提交不当然停止计时
theorem filingGap (day : Nat) :
    (15 < day ∧ day ≤ 20 ↔ 16 ≤ day ∧ day ≤ 20) ∧
    ¬(25 < day ∧ day ≤ 20) := by omega

--@ 26622 | 若延期请示须在原交付限期内拿到决定，按五工作日决策最迟边界，州机关须最迟第10日提出，地方第20日仍可 | 保守安排分析而非法定申请期限；假设主管即时收件，原限为15或25工作日，无当事人延期
theorem safePetition (filed : Nat) :
    (filed+5 ≤ 15 ↔ filed ≤ 10) ∧ (filed+5 ≤ 25 ↔ filed ≤ 20) := by omega

--@ 17336 17337 26622 | 从收件次日起数，排除意外闭办公日可改变十工作日收费前提；恰在其他合格日不超十而合计超十时分离 | 未计法定节假日与周末，只计额外关闭的平日，回复在开放日；规章定义作为法条实施口径
theorem closure (openDays shut : Nat) :
    (openDays ≤ 10 ∧ openDays + shut > 10) ↔
    openDays ≤ 10 ∧ shut > 10-openDays := by omega

--@ 17342 | 迟复后同时争议迟延与回复内容，按请求日算九十自然日已过但按回复日尚及时的申请日期精确区间 | 请求日零，假设两种异议均可分别提出、书面手续齐全，按事件后第90日含当日，不处理末日顺延
theorem dualAppeal (reply petition : Nat) :
    (90 < petition ∧ reply ≤ petition ∧ petition ≤ reply+90) ↔
      max 91 reply ≤ petition ∧ petition ≤ reply+90 := by omega
--@ 17342 | 迟复与无回复九十日窗口发生分离的可选日期数，若回复日在九十一日以内恰为已过天数，超过后固定为九十一 | 含回复当日，截止含当日，不处理先行救济与假日调整
theorem splitDays (reply : Nat) :
    reply+90+1-max 91 reply = min reply 91 := by omega

--@ 26623 17342 | 主管裁定若经双方同意另延若干工作日，超出法条十工作日却落入规章延长期的天数等于实际准许的延长数 | 非机关的五日请示，假设延期适用于请求人申诉且必要并实际批准，未判定能否修改法定期限
theorem agreedDelay (grant : Nat) :
    (10+grant)-10 = grant ∧
    ((∃ d, 10 < d ∧ d ≤ 10+grant) ↔ grant > 0) := by
  constructor
  · omega
  constructor
  · rintro ⟨d,h,k⟩
    omega
  · intro h
    exact ⟨11, by omega⟩

--@ 26623 17342 17335 | 口头原请求虽有效却不能据以向主管申诉，若把主管途径设为直接民事执行之必要前置，恰会剔除无该途径但另具直接救济资格者 | 仅比较两条救济入口，民事资格外部判断，不推断口头证据充分、必可受理或主管复核等同民事执行
theorem oralRequest (suit written complete : Prop) :
    (suit ∧ ¬(suit ∧ written ∧ complete)) ↔
      suit ∧ (¬written ∨ ¬complete) := by grind

--@ 26623 17342 | 声称律师保密特权、继续扣留且未自愿提交的情形，若只用一般非公开检查条款，会遗漏主管不得实查又须索取详细说明这两道限制 | 假定争议记录上级审查已启动，测试主管一般权限与法条例外叠加；不裁断自愿提交后能否实查，不判特权成立
theorem privilege (claimed voluntary inspect detailed : Prop) :
    let general := inspect ∨ ¬inspect
    let constrained := general ∧ ((claimed ∧ ¬voluntary) → ¬inspect ∧ detailed)
    (general ∧ ¬constrained) ↔ claimed ∧ ¬voluntary ∧ (inspect ∨ ¬detailed) := by
  dsimp
  grind

--@ 26623 17343 | 主管令未获履行时，沿主管转介路径检察长可能未收到通知，但其独立起诉路径不以转介作为明示必要前提 | 假设本章执行对象成立，不对检察长裁量作结果判断
theorem referral (breach notified independent : Prop) :
    (breach ∧ independent ∧ ¬(breach ∧ notified)) ↔
      breach ∧ independent ∧ ¬notified := by grind

--@ 26623 26622 | 假设有第10(d)费用，诉讼费实际获判与检察长介入且命令制作文件分别能触发免收；仅用前者会漏掉后一类 | 聚焦同一批命令制作记录，检察长起诉或介入均算，未获判时法院仍有另行裁量，不等于实际收费
theorem courtWaiver (award ag produced : Prop) :
    ((award ∨ (ag ∧ produced)) ∧ ¬award) ↔
      ag ∧ produced ∧ ¬award := by grind

--@ 26623 | 两案件各自获得法定范围内惩罚性金额时，合计可超过单案最高数，全部归公共记录援助基金而非申请人 | 独立判决并已认定不善意和行使裁量，按美元整数，不就同案多记录叠加
theorem fund (a b : Nat) (ha : 1000 ≤ a ∧ a ≤ 5000) (hb : 1000 ≤ b ∧ b ≤ 5000) :
    2000 ≤ a+b ∧ a+b ≤ 10000 ∧ (a+b > 5000 ↔ b > 5000-a) := by omega

--@ 26649 17339 17342 | 口头请求虽然不能作为主管申诉基础，按每一请求的记录要求仍可有内部台账而不属书面年度上报集合 | 仅州机构，按逐项记录与年度报表义务分开；主管另豁免的书面类别也可形成差额，未判相互抵触
theorem reportGap (oral written exempt : Prop) (separate : ¬(oral ∧ written)) :
    ((oral ∨ written) ∧ ¬(written ∧ ¬exempt)) ↔
       oral ∨ (written ∧ exempt) := by grind

--@ 26649 17339 | 若要求把最终裁判写入次年2月1日前提交的年度表，年末请求的案件可能仍在审理。不存在既等到裁判又按时一次报齐的日期，恰在裁判晚于该截止日时 | 以12月31日为零，2月1日为32；假定请求当年报一次且无后补途径，不排除先填待决再更新
theorem yearEnd (judgment : Nat) :
    (¬∃ report, judgment ≤ report ∧ report ≤ 32) ↔ judgment > 32 := by
  constructor
  · intro h
    apply Nat.lt_of_not_ge
    intro hn
    exact h ⟨32,by omega⟩
  · rintro h ⟨r,m,n⟩
    omega

--@ 26649 17338 17341 | 默认偏好电子可读副本和推定在押人无法使用电子格式可同时成立，前者不足推出强制电子交付 | 未指定偏好、来源电子可用，假定在押推定未被推翻、可行性其他条件成立；不据此拒绝访问
theorem format (electronic alternative detained : Prop) :
    ((electronic ∧ ¬alternative) ∧ ¬(electronic ∧ ¬detained)) ↔
      electronic ∧ ¬alternative ∧ detained := by grind

--@ 26649 17341 | 仅因库内没有预制报表就判作新记录，会误排以请求时已存在且可分离数据形成的响应摘录 | 假定数据与请求相关及非豁免，未讨论新计算、后续录入或技术复杂程度
theorem extract (report existsNow separable : Prop) :
    (¬report ∧ (report ∨ (existsNow ∧ separable))) ↔
    ¬report ∧ existsNow ∧ separable := by grind

--@ 26638 17339 | 对同一类应公开且无保密理由的机关文件，若把2017年时点只用于制作日期，会漏掉此前制作但此后收到的记录 | 规章只测试日期范围，法条本身不在此判溯及，允许符合条件的外链
theorem oldReceipt (made received : Nat) :
    ((made ≥ 2017 ∨ received ≥ 2017) ∧ ¬made ≥ 2017) ↔
    made ≤ 2016 ∧ received ≥ 2017 := by omega

--@ 26631 26638 | 电子存储合同即便没有妨碍公开官提供记录，若限制合法保存或妨碍保管人提供，仍触发一般存储条款禁止 | 三种障碍均指妨碍或不当限制，已含公共记录，未计其他禁止
theorem outsource (officer custodian storage : Prop) :
    ((officer ∨ custodian ∨ storage) ∧ ¬officer) ↔
      ¬officer ∧ (custodian ∨ storage) := by grind

--@ 26631 26622 | 有效外包存储的记录即使机关手边没有原件，仍可因视同保管而通过请求范围门槛 | 假定同一保管主体、没有另行控制根据，仅判占有保管控制之一，未证明须交付全部
theorem offsite (possession storagePermitted : Prop) :
    ((possession ∨ storagePermitted) ∧ ¬possession) ↔
      ¬possession ∧ storagePermitted := by grind

--@ 26632 26622 | 明定为公共记录的救助档案仍有限定查阅者及用途。仅看公共属性和一般申请条件会放行无专门权限的人 | 以专门限制适用为模型前提，仅看一般查阅，不涉及警务、学校数据、本人代理人和其他法定途径
theorem restricted (official connected general : Prop) :
    (general ∧ ¬(general ∧ (official ∨ connected))) ↔
    general ∧ ¬official ∧ ¬connected := by grind

--@ 26634 26623 | 三名选民门槛对应特定维护救济，若把它错误套用于独立民事执行，会排除单一请求人或两人且无公诉机关参与的案件 | 不判过时交叉引用适用，假设请求人另有执行诉权，未要求诉讼当事人必须选民
theorem voterRule (voters : Nat) (ag da suit : Prop) :
    (suit ∧ ¬(3 ≤ voters ∨ ag ∨ da)) ↔
      suit ∧ voters ≤ 2 ∧ ¬ag ∧ ¬da := by grind

--@ 26634 | 法院可在回执日后另定审理日，十日内回执不等于十日内审结，超出天数由另定延后期间决定 | 一般通知路径，假定法院正当安排，紧急无通知命令不在内
theorem returnDay (notice delay : Nat) (h : notice ≤ 10) :
    10 < notice + delay ↔ delay > 10-notice := by omega

-- Compare room for an additional discretionary waiver. A mandatory court
-- waiver or a missing charge eliminates the monetary distinction.
def live (base : Nat) (response : Nat) (award : Prop) :=
  base > 0 ∧ response ≤ 10 ∧ ¬award
--@ 26622 17341 26623 | 将两种减免入口的差异放入收费与后续判决阶段，只有原费为正、及时答复、未判律师费等费用、无困难且公益和非商业恰一成立时，规章多出尚有金额意义的裁量入口 | 假设材料完整、普通民事请求人、无检察长参与、法院未另行裁量免收；测同一费用哪些条件能抹去差异，不暗示事后仍能申请
theorem waiverImpact (base response : Nat) (award p n h : Prop) :
    ((live base response award ∧ listed p n h) ∧
      ¬(live base response award ∧ statutory p n h)) ↔
      0 < base ∧ response ≤ 10 ∧ ¬award ∧ ¬h ∧
      ((p ∧ ¬n) ∨ (¬p ∧ n)) := by
  unfold live listed statutory
  grind

--@ 26622 17341 26623 | 200页普通纸本、实际复制成本十二美元、第五工作日合规回复，私人非商业无显著公益且可付者的十美元收费存在减免理由差异。若法院后来判给律师费及诉讼支出，原费用另有强制免收 | 原文件并非免费公开，已及时合法估价、无人工及介质费。仅问是否有列举理由，不断言机关应收或应免十美元
theorem receiptExample :
    let base := min (5*200) 1200
    base = 1000 ∧ live base 5 False ∧
    listed False True False ∧ ¬statutory False True False ∧
    ¬live base 5 True := by
  simp [live,listed,statutory]
end MA.Disclosure38
#print axioms MA.Disclosure38.waiverDelta
#print axioms MA.Disclosure38.privateUse
#print axioms MA.Disclosure38.broaderPublic
#print axioms MA.Disclosure38.threshold
#print axioms MA.Disclosure38.smallJump
#print axioms MA.Disclosure38.searchOmission
#print axioms MA.Disclosure38.falseCharge
#print axioms MA.Disclosure38.medium
#print axioms MA.Disclosure38.independentClocks
#print axioms MA.Disclosure38.arrears
#print axioms MA.Disclosure38.filingGap
#print axioms MA.Disclosure38.safePetition
#print axioms MA.Disclosure38.closure
#print axioms MA.Disclosure38.dualAppeal
#print axioms MA.Disclosure38.splitDays
#print axioms MA.Disclosure38.agreedDelay
#print axioms MA.Disclosure38.oralRequest
#print axioms MA.Disclosure38.privilege
#print axioms MA.Disclosure38.referral
#print axioms MA.Disclosure38.courtWaiver
#print axioms MA.Disclosure38.fund
#print axioms MA.Disclosure38.reportGap
#print axioms MA.Disclosure38.yearEnd
#print axioms MA.Disclosure38.format
#print axioms MA.Disclosure38.extract
#print axioms MA.Disclosure38.oldReceipt
#print axioms MA.Disclosure38.outsource
#print axioms MA.Disclosure38.offsite
#print axioms MA.Disclosure38.restricted
#print axioms MA.Disclosure38.voterRule
#print axioms MA.Disclosure38.returnDay
#print axioms MA.Disclosure38.waiverImpact
#print axioms MA.Disclosure38.receiptExample
