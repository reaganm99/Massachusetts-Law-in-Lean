import Std
namespace MA.MassHealth45
-- Dates are integer offsets. Rolls are supplied by a separate calendar.
def window (start span roll received : Nat) :=
  start ≤ received ∧ received ≤ start + span + roll

--@ 33018 33053 33055 7911 | 残障申请无决定时，第48节四十五日门槛已过而第21节期限仍未过的整数日恰为46至90日 | 申请与接收同日，仅对照第47节转引及610.032(A)(2)未及时通知路径，不裁定效力
theorem disabilitySplit (start now : Nat) :
    (start+45 < now ∧ ¬start+90 < now) ↔
    start+46 ≤ now ∧ now ≤ start+90 := by omega

--@ 33018 7911 7901 | 对未处理残障申请，从第21节九十日届满后到普通无作为申请上限之间恰有三十个整数日期 | 同日申请接收，未豁免无顺延，仅测超时与时限
theorem inactionTime (s t : Nat) :
    (s+90 < t ∧ window s 120 0 t) ↔
      ∃ k : Nat, k < 30 ∧ t = s+91+k := by
  unfold window
  constructor
  · intro a; exact ⟨t-(s+91),by omega⟩
  · rintro ⟨k,h,e⟩; omega

--@ 33053 7901 7913 7914 | 收到同一正式书面通知后，规章普通六十日内而超过第47节三十日文字的窗口为31至60日加规章顺延 | 限重合事项且两机构同日收到申请，州法末日开放，未断言规章无效
theorem appealGap (n r d : Nat) :
    (window n 60 r d ∧ ¬window n 30 0 d) ↔ n+31 ≤ d ∧ d ≤ n+60+r := by
  unfold window; omega

--@ 33053 7901 | 邮寄与通知日期相同且无反证时，寄出后第36日申请满足规章却超过三十日读法 | 以同一推定收到日对照，末日开放，双方同日收件
theorem dayThirtySix : window (0+5) 60 0 36 ∧ ¬window (0+5) 30 0 36 := by
  exact (appealGap 5 0 36).mpr (by decide)

--@ 7901 | 通知落款早于寄出时，按寄出后第五日和按落款后第五日推定会产生分歧 | 对照(B)(1)与(C)(2)，无反证，无顺延，申请在两推定日之后
theorem receiptOrigin (date mail request : Nat) (a : date < mail) (b : mail+5 ≤ request) :
    (window (mail+5) 60 0 request ∧ ¬window (date+5) 60 0 request) ↔
    date+66 ≤ request ∧ request ≤ mail+65 := by unfold window; omega

--@ 7901 | 第五日闭门不将推定收件日移至开门日，错误挪后三天会多给三日 | 同日落款邮寄，无反证，两种假设期限末日开放
theorem closedReceipt (n d : Nat) :
    (window (n+8) 60 0 d ∧ n+5 ≤ d ∧ ¬window (n+5) 60 0 d) ↔
    n+66 ≤ d ∧ d ≤ n+68 := by unfold window; omega

--@ 7901 7913 | 末日实际闭门时，顺延新增的可收件日期恰至下个开门日 | 已知顺延长度，按实际收件而非寄件，未推断闭门期间如何收件
theorem closedEnd (n span roll d : Nat) :
    (window n span roll d ∧ ¬window n span 0 d) ↔
    n+span < d ∧ d ≤ n+span+roll := by unfold window; omega

--@ 33053 33055 7901 | 第47节一般九十日内仍可能已超过第48节及规章拒绝申请的四十五日特别时限 | 无延期且同日起算，限拒绝申请，不认定一般时限优先
theorem decisionSpecial (s d : Nat) :
    (window s 90 0 d ∧ ¬window s 45 0 d) ↔ s+46 ≤ d ∧ d ≤ s+90 := by
  unfold window; omega

--@ 33055 7901 | 单独未提供紧急援助一项若落入规章其他事项，第46日决定满足规章一般限期但逾州法特别期限 | 条件比较，排除拒绝申请、未处理申请及其他特别类型，未断言实际分类
theorem emergencyResidual (s : Nat) : window s 90 0 (s+46) ∧ ¬window s 45 0 (s+46) := by
  exact (decisionSpecial s (s+46)).mpr (by omega)

--@ 7901 | 四十五日案件中获准排除申请人延误天数超过四十五时才可能跨过原九十日界线 | 限(D)(1)与(D)(4)，仅计获准且已通知记录的实际延误，无闭门顺延
theorem delayThreshold (s delay : Nat) :
    (∃ d, window s 45 delay d ∧ s+90 < d) ↔ 45 < delay := by
  unfold window
  constructor
  · rintro ⟨d,h⟩; omega
  · intro h; exact ⟨s+91,by omega⟩

--@ 33053 7893 7911 | 未全额满足构成拒绝，即使已有非零给付，仍可能有个别数额争议 | 用整数单位表示同项请求，行政机关个别决定，申请人另具资格
theorem partialBenefit (wanted given : Nat) (a : 0 < given) (b : given < wanted) :
    given ≠ wanted ∧ given ≠ 0 ∧ 1 ≤ wanted-given := by omega

--@ 33053 7910 7913 | 表示异议可取得表格但不当然构成书面申请，电子渠道亦须实际提出审查请求 | 仅以请求内容与书面性区分，电子载体可书面，时效另审
theorem disagreement (disagrees writing asks timely : Prop) (h : disagrees) :
    (disagrees ∧ ¬(writing ∧ asks ∧ timely)) ↔ ¬writing ∨ ¬asks ∨ ¬timely := by grind

def ordinaryNotice (written action reasons rules hearing aid : Prop) :=
  written ∧ action ∧ reasons ∧ rules ∧ hearing ∧ aid

--@ 7896 7905 7906 | 事前授权例外可以免提前期，但同日告知若缺继续待遇情形仍不过通常充分性要求 | 无成批法律变更例外，其他内容齐备
theorem sameDayNotice (d : Nat) (aid : Prop) :
    (d ≤ d ∧ ¬d+10 ≤ d ∧ ¬ordinaryNotice True True True True True aid) ↔ ¬aid := by
  simp [ordinaryNotice]

--@ 7905 7914 | 类别性法律变更可有特别通知，但仅在自动变更为唯一争点时触发该驳回理由 | 已具体说明强制自动变更，其他驳回理由排除
theorem soleIssue (extra : Nat) (specific : Prop) (h : specific) :
    (specific ∧ ¬(1+extra = 1)) ↔ 0 < extra := by simp [h]; omega

--@ 7901 7906 7915 | 常规提前十日邮寄且实施日严格早于申请时，不可能仍在邮寄十日内申请恢复 | 限普通提前通知、无顺延且按日严格有先后，非免提前通知分支
theorem ordinaryReinstatement (m e f : Nat) (lead : m+10 ≤ e) (after : e < f) :
    ¬window m 10 0 f := by unfold window; omega

--@ 7906 7915 | 同日实施的免提前通知情形允许实施后第十日仍满足恢复时间门槛 | 假定确有适用例外及可恢复的减少，排除推定资格和授权到期例外
theorem sameDayRecovery : 0 < (10:Nat) ∧ window 0 10 0 10 ∧ ¬10 ≤ (0:Nat) := by
  unfold window; decide

--@ 33055 7915 7901 | 事实争议终止待遇后及时申请仍可超过规章邮寄十日恢复窗口 | 第五日收到，第十日实施，次日申请，双重及时，仅提示恢复条件差异
theorem reinstatementGap :
    window 5 30 0 11 ∧ window 5 60 0 11 ∧ 10 < (11:Nat) ∧ ¬window 0 10 0 11 := by
  unfold window; decide

--@ 33055 7915 7938 | 州法月末延续与规章不利决定即时执行之间的严格日期差存在当且仅当决定早于月底 | 终止或减少且个案事实争议，实施前及时申请，无复听暂停、其他变动及特例
theorem monthTail (decision monthEnd : Nat) :
    (∃ day, decision < day ∧ day ≤ monthEnd) ↔ decision < monthEnd := by
  constructor
  · rintro ⟨d,h⟩; omega
  · intro h; exact ⟨decision+1,by omega⟩

-- Nursing facilities, managed care, PASRR
def expedited (request hearing decision : Nat) :=
  window request 7 0 hearing ∧ window hearing 7 0 decision

--@ 7896 7907 7908 | 院内同认证床位移动被排除，入住不足三十日并不单独创设转院事由 | 仅有该移动，无出院或其他独立事由
theorem bedExclusion (days : Nat) (same : Prop) (h : same) (k : days < 30) :
    days < 30 ∧ ¬(¬same ∧ days < 30) := by simp [h,k]

--@ 7907 7908 | 本人手交且字号达标，已知指定代表未获邮寄时，提前三十日也不能补正送达 | 普通机构发起通知，语言和必备项目齐备
theorem familyNotice (days font : Nat) (known mailed : Prop) (a : 30 ≤ days) (b : 12 ≤ font) :
    ¬(30 ≤ days ∧ 12 ≤ font ∧ (known → mailed)) ↔ known ∧ ¬mailed := by
  simp [a,b]

--@ 7901 7908 7909 | 紧急书面通知的十四日和未通知的三十日若同日起算，申请分歧为15至30日 | 仅作反事实对照，610.030(B)(C)转引(B)(4)，不擅改编号
theorem dischargeReference (n d : Nat) :
    (window n 30 0 d ∧ ¬window n 14 0 d) ↔ n+15 ≤ d ∧ d ≤ n+30 := by
  unfold window; omega

--@ 7907 7908 7901 7909 | 医疗休假后拒绝重新接收和紧急转移的两类书面通知虽分属(B)(6)与(B)(5)，同日收到时均排除第十五日 | 无顺延，.030(D)转引不等于修正，未决定复入义务
theorem readmitNotice (n : Nat) : ¬window n 14 0 (n+15) ∧ window n 30 0 (n+15) := by
  exact (and_comm.mp ((dischargeReference n (n+15)).mpr (by omega)))

--@ 7909 | 五日与三十日两类暂停期的终点相差二十五日 | 假设各自条件满足且同一天作出决定，分别比较，不混用
theorem stays (d short long : Nat) (a : short = d+5) (b : long = d+30) :
    long = short+25 ∧ short < long := by omega

--@ 7901 7908 7917 | 紧急转院加速七日开庭和正常十日预告不能在收件后同时完成 | 按(F)把排期开庭理解为实际开庭，无延期或预先通知，法规自动免除通常提前要求
theorem waiverEssential (f notice h d : Nat) (a : f ≤ notice) (b : expedited f h d) :
    ¬notice+10 ≤ h := by unfold expedited window at b; omega

--@ 7901 7937 | 择期入院预授权拒绝加速听证至执行最迟共二十一日 | 各段均按七日外限，排除延期、闭门及复听，尽快要求独立审
theorem admissionClock (f h d done : Nat) (a : expedited f h d) (b : window d 7 0 done) :
    done ≤ f+21 ∧ done+23 ≤ d+30 := by
  unfold expedited at a; unfold window at a b; omega

--@ 7901 | 择期入院加速程序下，四十八小时联系与七日排期并用时最迟联系点为第120小时 | 按每昼夜24小时换算，无延期且按实际开庭读
theorem contactCutoff (start contact hearing : Nat)
    (a : contact+48 ≤ hearing) (b : hearing ≤ start+7*24) : contact ≤ start+120 := by omega

--@ 7893 7916 7901 7911 | PASRR决定当天寄发且推定第五日收到，及时申请并按普通期限决定最迟为寄出后第八十日 | DMH或DDS已合规书面通知，无反证、延期或顺延
theorem pasrrTotal (m f d : Nat) (a : window (m+5) 30 0 f) (b : window f 45 0 d) :
    d ≤ m+80 := by unfold window at a b; omega

def claimReview (exhaust waived procedural disputed : Prop) :=
  (exhaust ∨ waived) ∧ (¬procedural ∨ disputed)

--@ 7911 | 程序性拒付存在事实争议时仍须穷尽内部救济或获通知免除 | 限保障范围争议且承包机构拒付，不推广至其他决定
theorem proceduralDispute (done waived dispute : Prop) :
    claimReview done waived True dispute ↔ dispute ∧ (done ∨ waived) := by
  unfold claimReview; grind

--@ 7894 7898 7904 7936 | ICO案件双轨均裁决时，请求位于两种给付之间且更接近较高量，较高量距离严格较小的条件等价于请求超过中点 | 覆盖项目且两轨均有权，单一数量绝对距离为示例，无平局决策
theorem closestAward (low high ask : Nat) (a : low ≤ ask) (b : ask ≤ high) :
    high-ask < ask-low ↔ low+high < 2*ask := by omega

--@ 7904 7894 | 非Medicare按项目付费覆盖的服务不能仅凭内部部分拒绝即走IRE分支 | Duals项目，内部未完全支持，区分BOH与自动转送
theorem dualLimit (denied covered : Prop) (h : denied) :
    (denied ∧ ¬(denied ∧ covered) ∧ (¬covered → denied)) ↔ ¬covered := by grind

--@ 7904 | 任一有利裁决已收即触发七十二小时外限，等待较晚一份再计足七十二小时会迟 | 两份均有利且分别通知，同一服务，按小时计，另须尽快
theorem firstRuling (first later done : Nat) (a : first < later) (b : done = later+72) :
    first+72 < done := by omega

--@ 7895 7897 | 机构选择由BOH处理提供者程序不改变该程序走450系列的归属 | 提供者发起案件，未审具体450申诉要件
theorem sameBoard (provider assigned claims : Prop) (a : provider) :
    ((¬provider ∨ assigned) ∧ ((provider ∧ claims) ∨ (provider ∧ ¬claims))) ↔
    assigned := by grind

-- Participation, scheduling and review of dismissals.
--@ 7899 7918 | 出庭障碍足以请求电话庭审却不自动满足实际电话参加的同意和事先通知 | 只比较电话路径，另可视频或换址
theorem phoneProcess (barrier agrees notified : Prop) (h : barrier) :
    (barrier ∧ ¬(agrees ∧ notified)) ↔ ¬agrees ∨ ¬notified := by grind

--@ 7899 7930 | 法律相同且事实共通，即使事实有争议也可达集体审理的事项条件，但不自动满足同申请合并的一致同意 | 分别比较两款，不认为一款可绕开另一款，裁量单列
theorem commonFacts (uncontested shared agreed : Prop) (h : shared) :
    ((uncontested ∨ shared) ∧ ¬(shared ∧ agreed)) ↔ ¬agreed := by grind

--@ 7902 7903 7927 | 自带口译可免BOH提供口译，但代理人兼任仍须记录同意且口译须宣誓或确认 | 英语能力有限，未签放弃，限兼任代理人
theorem interpreterChecks (own consent sworn : Prop) (a : own) :
    (¬(¬own ∧ ¬False) ∧ ¬(consent ∧ sworn)) ↔ ¬consent ∨ ¬sworn := by grind

--@ 7902 7914 | 遗产代理获任后十日期限比BOH另行催告的十日期限晚时，满足前者未必满足后者 | 仅比较假设两钟同时运行，无顺延，未裁定未决申请是否已属全面合规
theorem estateClocks (request appointed filed : Nat) (a : request < appointed)
    (b : appointed ≤ filed) :
    (window appointed 10 0 filed ∧ ¬window request 10 0 filed) ↔
    request+11 ≤ filed ∧ filed ≤ appointed+10 := by unfold window; omega

--@ 7902 | 普通非本人申请当日提交授权，排期同日仍可满足首条路径，严格排期前解释会漏此例 | 仅比较提交日，不含死亡后申请
theorem representativeTiming (f schedule docs : Nat) (a : f = schedule) :
    ((docs = f ∨ docs < schedule) ∧ ¬docs < schedule) ↔ docs = f := by omega

def wrongdoing (knowing compelled harmful otherwiseNot reckless unreasonable obstruct : Prop) :=
  (knowing ∧ compelled ∧ harmful ∧ otherwiseNot) ∨ (reckless ∧ unreasonable ∧ obstruct)

--@ 7912 7911 33055 | 缺少明知强迫仍可能落入不当行为路径，须同时具备鲁莽、不合理滥权及妨碍权利 | 直接参与案件的社工，事实要素外给
theorem alternativeWrong (forced harm counter reckless abuse blocks : Prop) :
    wrongdoing False forced harm counter reckless abuse blocks ↔ reckless ∧ abuse ∧ blocks := by
  simp [wrongdoing]

--@ 7913 7912 | 事实足以提出不当行为争点并不替代补交员工姓名地点日期性质的十日要求 | BOH已通知补正，四项中末项才补齐且无顺延
theorem missingDetail (n last : Nat) (late : n+10 < last) (facts : Prop) (est : facts) :
    facts ∧ ¬window n 10 0 last := by unfold window; exact ⟨est,by omega⟩

--@ 7918 7926 7912 | 直接涉案员工在指控阶段已有通知和自辩地位，认定后只换人或只做人事处理仍不足 | 已登记且员工被指控，无其他人事依据
theorem allegationStage (charged found assigned personnel : Prop) (c : charged) :
    (charged ∧ ¬(found → assigned ∧ personnel)) ↔
      found ∧ (¬assigned ∨ ¬personnel) := by grind

--@ 7914 7919 | 缺席驳回后按期签名书面申请撤销仍须说明缺席与未预告两方面正当理由 | 限(C)(2)，不判断裁量另排听证
theorem vacateAbsence (n request : Nat) (a : window n 10 0 request)
    (absent warn : Prop) :
    ¬(window n 10 0 request ∧ absent ∧ warn) ↔ ¬absent ∨ ¬warn := by grind

--@ 7919 | 缺席理由通知与驳回通知若相隔十日，第二个十日届满时已越过首期十日 | 比较(B)与(C)的独立日期，不主张法定连排
theorem missedFollowup (first dismiss file : Nat) (d : dismiss = first+10)
    (f : file = dismiss+10) :
    window dismiss 10 0 file ∧ ¬window first 10 0 file ∧ file = first+20 := by
  unfold window; omega

--@ 7920 7918 | 已定期仍不足使听证官取得怠于推进说明理由的裁定职责，尚需指定听证官 | 已发说明理由令，仅讨论作出判断的人
theorem causeRouting (scheduled assigned : Prop) (h : scheduled) :
    ¬(scheduled ∧ assigned) ↔ ¬assigned := by grind

--@ 7921 7925 7924 | 获准庭前预约查阅不覆盖听证时仍须可查阅的独立条件 | MassHealth为行为主体，庭前查阅已实现
theorem fileAccess (before during present : Prop) (h : before) :
    ¬(present ∧ before ∧ during) ↔ ¬present ∨ ¬during := by grind

--@ 7922 7914 7934 | 调整有利于部分争点时，可以处理已解决部分，但不能仅凭此满足全部驳回或简式决定条件 | 已协商且按争点计数，原争点非空，未判断实际裁量
theorem partialResolution (resolved total : Nat) (b : resolved ≤ total) :
    (0 < resolved ∧ ¬(resolved = total)) ↔ 1 ≤ resolved ∧ resolved < total := by omega

--@ 7922 | 申请人退出调解且未同意或请求延期时，行政方同意不能维持调解或为可能调整推迟听证 | 将申请人同意调解与同意调整延期分别审查，假定未另行同意延期
theorem leaveMediation (claimant agency delayRequest : Prop) (q : agency) :
    (¬(claimant ∧ agency) ∧ ¬(False ∨ delayRequest)) ↔
    ¬claimant ∧ ¬delayRequest := by grind

-- Subpoenas, evidence and integrity of the record.
--@ 7923 7927 33055 | 批准签发传票后按收到请求起算的三个工作日不能整体移至批准后 | 工作日整数索引，延后获批且恰按误算末日签发
theorem subpoenaOrigin (file grant issue : Nat) (a : file < grant) (b : issue = grant + 3) :
    file+3 < issue := by omega

--@ 7923 | 直接关联且负担合理时，只有提前量不合理才保留撤改传票的列明理由 | 已有适格申请，保留理由非必准
theorem petitionGround (related burden late : Prop) (h : related) (b : ¬burden) :
    ¬(¬related ∨ burden ∨ late) ↔ ¬late := by grind

--@ 7924 7925 7926 33055 | 两方可交叉询问不自动覆盖单独被控员工的交叉询问权 | 员工自辩并有不利证人，三方权利分别核验
theorem witnessAccess (applicant entity employee : Prop) (a : applicant) (b : entity) :
    ¬(applicant ∧ entity ∧ employee) ↔ ¬employee := by grind

--@ 7927 7928 | 先前未交不单独构成排除理由，但仍有特权与合理依赖门槛 | 新证据，未考察重复无关及其他裁量
theorem newEvidence (prior privilege reliable : Prop) (a : ¬prior) :
    ((¬privilege ∧ reliable) ∧ ¬(prior ∧ ¬privilege ∧ reliable)) ↔
    ¬privilege ∧ reliable := by grind

--@ 7928 | 初次法律备忘录和答复建议篇幅差异恰为十一至二十页 | 无超页请求或其他指示，非证物，建议值不等于拒收线
theorem briefPages (pages : Nat) :
    (pages ≤ 20 ∧ ¬pages ≤ 10) ↔ 11 ≤ pages ∧ pages ≤ 20 := by omega

--@ 7929 7932 33055 7917 | 重开庭至少七日与通常初次庭十日提前量之间有三日差异窗口 | 重开为续庭，初次庭未缩期，末日开放，另需理由和时间地点等
theorem resumedNotice (sent h : Nat) :
    (sent+7 ≤ h ∧ ¬sent+10 ≤ h) ↔ sent+7 ≤ h ∧ h ≤ sent+9 := by omega

--@ 7932 33055 7901 | 无延期的拒绝申请案件中，重开庭通知须在申请后第三十八日以内才可能兼顾七日预告和四十五日决定 | 允许同日先开庭后决定，闭门顺延为零，重开理由另审
theorem lastReopening (f n : Nat) (a : f ≤ n) :
    (∃ h d, n+7 ≤ h ∧ h ≤ d ∧ window f 45 0 d) ↔ n ≤ f+38 := by
  unfold window
  constructor
  · rintro ⟨h,d,p⟩; omega
  · intro b; exact ⟨n+7,n+7,by omega⟩

--@ 7898 7932 7933 | 结案后无重开但双方约定答复程序或放弃时，字面排除例外多于仅允许开放案卷的简化模型 | 比较排除条件，未认定应采纳，法定听证材料范围另审
theorem recordException (reopened stip waiver : Prop) :
    ((reopened ∨ stip ∨ waiver) ∧ ¬reopened) ↔ ¬reopened ∧ (stip ∨ waiver) := by grind

--@ 7931 7940 | 已提司法复审可安排听取录音，未要求制作或获豁免时不触发复审制作费用自负 | 录音存在且可供查阅，限(A)司法复审费用，不处理(D)单独副本
theorem playback (existsTape requested waiver : Prop) (tape : existsTape) :
    (existsTape ∧ ¬(existsTape ∧ requested ∧ ¬waiver)) ↔ ¬requested ∨ waiver := by grind

--@ 7900 33056 | 仅删姓名仍留地址即使已预约也不满足公开决定的去个人资料条件 | 只取姓名地址两个必要项，限公开决定，非当事人阅卷
theorem privacyFloor (nameGone addressGone booked : Prop) (a : nameGone) (b : booked) :
    ¬(booked ∧ nameGone ∧ addressGone) ↔ ¬addressGone := by grind

-- Rehearing, decision and implementation.
--@ 7935 7939 7898 | 特定争议中护理机构有终局复审地位，放弃决定副本不直接消除该地位 | 假定是适用副本接收主体，仅放弃副本，不推断另行书面告知可豁免
theorem facilityReview (specified finalOrder waiver : Prop) (f : finalOrder) :
    (specified ∧ finalOrder ∧ ¬(specified ∧ ¬waiver)) ↔ specified ∧ waiver := by grind

--@ 7935 7902 | 只应请求向口译发送决定副本，兼任上诉代理人时仍有代理人路径 | 无放弃，代理权限尚在，区分角色
theorem dualRoleCopy (rep interpreter requested : Prop) :
    ((rep ∨ (interpreter ∧ requested)) ∧ ¬requested) ↔ rep ∧ ¬requested := by grind

--@ 7936 | 一年内已预约但未接受服务不落入两项均无的失效条件 | 支付或授权令，指定周年日为参数，按两者择一解释
theorem timelyBooking (booked received anniversary : Nat) (b : anniversary < received) :
    ¬(anniversary < booked ∧ anniversary < received) ↔ booked ≤ anniversary := by omega

--@ 7937 7939 | 普通执行从决定日起，通常复审从收到日起，迟收将错开两个三十日外限 | MassHealth为行为主体，无复听、特殊加速或顺延
theorem executionVsCourt (decision receipt day : Nat) (h : decision ≤ receipt)
    (a : receipt ≤ day) :
    (window receipt 30 0 day ∧ ¬window decision 30 0 day) ↔
    decision+31 ≤ day ∧ day ≤ receipt+30 := by unfold window; omega

--@ 7938 7939 | 及时申请复听后改按后续最终行为计时，会出现越过原收到日三十日仍及时的诉期 | 以较晚驳回日为最终行为，比较未重置算法，无顺延
theorem reviewReset (receipt denied sued : Nat) (a : receipt < denied)
    (b : sued = denied+30) :
    window denied 30 0 sued ∧ ¬window receipt 30 0 sued := by unfold window; omega

--@ 7938 33053 | 复听通知不晚于复听令后第23日才有可能在七日预告后于令后30日内作出替代决定 | 允许同日先听后决，命令与送知按自然日，决定可选
theorem rehearingSchedule (order notice : Nat) (h : order ≤ notice) :
    (∃ d, window order 30 0 d ∧ notice+7 ≤ d) ↔ notice ≤ order+23 := by
  unfold window
  constructor
  · rintro ⟨d,a⟩; omega
  · intro a; exact ⟨notice+7,by omega⟩

--@ 7938 33053 | 复听主持人因利益冲突可另派，不使下令权也可代理 | 比较两个不同职权，未将两处首长称谓直接等同
theorem rehearingRoles (conflict delegate : Prop) (a : conflict) (b : delegate) :
    (conflict ∧ delegate) ∧ ¬(¬delegate ∧ conflict) := by grind

def deemed (request now objection : Nat) :=
  request+45 ≤ now ∧ request+45 ≤ objection

--@ 7938 | 长护资格复听书面反对推定驳回须早于四十五日届满，当日提出与前一日不同 | 及时提出复听，主管未行动，按整数日严格早于解释，无顺延
theorem optOutDay (request : Nat) :
    deemed request (request+45) (request+45) ∧ ¬deemed request (request+45) (request+44) := by
  unfold deemed; omega

--@ 7938 7939 | 长护资格末日请求复听，静默届满视为驳回后，诉期最远可到原决定后第89日 | 第14日收件，无提前退出、主动决定或顺延，以第45日届满为最终行为
theorem longTermReview (d f denied sued : Nat)
    (a : f = d+14) (b : denied = f+45) (c : window denied 30 0 sued) :
    sued ≤ d+89 ∧ d+59 ≤ sued := by unfold window at c; omega

--@ 7938 7937 | 及时请求复听到驳回的暂停期间可能跨越普通执行三十日节点 | 长护资格第14日申请后静默至第59日，无提前处理或退出，仅说明暂停，不预测恢复执行日
theorem stayIntersects (d f denied : Nat) (a : f = d+14) (b : denied = f+45) :
    f < d+30 ∧ d+30 < denied := by omega

--@ 7936 7938 | 既往裁决在他案不具当然拘束力仍可用作长护一致性复听的支持资料 | 同一信托条款或法律、主管认可直接不一致且材料完整，非自动改判
theorem consistencyReview (sameCase inconsistent complete : Prop)
    (a : ¬sameCase) (b : inconsistent) :
    ((inconsistent ∧ complete) ∧ ¬sameCase) ↔ complete := by grind

-- Cross-checks with explicit exceptions, using the same origins.
def pendingAid (presumed finite lapse : Prop) (mail effect request : Nat) :=
  ¬presumed ∧ ¬(finite ∧ lapse) ∧
    (request < effect ∨ (effect < request ∧ window mail 10 0 request))

--@ 7915 | 即使实施前收到请求，推定资格后认定不合格或有限期授权届满且未及时续请都能挡住通常持续待遇路径 | 减停限缩等适用事项，推定资格争议正是本案对象，有限期标志含因期满而终止
theorem aidExceptions (m e f : Nat) (early : f < e) (presumed finite late : Prop) :
    ¬pendingAid presumed finite late m e f ↔ presumed ∨ (finite ∧ late) := by
  unfold pendingAid; grind

--@ 7915 7901 | 通常提前通知下，排除两项例外且实施与申请严格不同日时，继续或恢复的两分支只剩实施前申请 | 已及时，未顺延，实施日同日先后未建模
theorem pendingSimplifies (m e f : Nat) (lead : m+10 ≤ e) (separate : e ≠ f) :
    pendingAid False False False m e f ↔ f < e := by
  unfold pendingAid window
  grind

--@ 7901 | 内部申诉处理逾期改变承包机构申诉的一百二十日起点 | 仅对照逾期情形错误从后发不利决定收到日起算与正确从内部期满起算，无顺延
theorem managedOverrun (expired adverse filed : Nat) (late : expired < adverse)
    (a : adverse ≤ filed) :
    (window adverse 120 0 filed ∧ ¬window expired 120 0 filed) ↔
    expired+121 ≤ filed ∧ filed ≤ adverse+120 := by unfold window; omega

--@ 7901 | 承包机构加速分支按收齐档案资料起三个工作日，若收齐比申请晚四个工作日则两种起算窗口不交 | 适用(G)或(H)，以工作日为序，尽快要求另审
theorem contractorFile (request complete decision : Nat)
    (lag : request+4 ≤ complete) (a : window complete 3 0 decision) :
    ¬window request 3 0 decision := by unfold window at *; omega

--@ 7901 7912 7913 | 不当行为首次请求于第一百二十一日，满足一年特别分支仍可能缺十日内补正 | 已有合格宣誓及庭审证成，无主任豁免，周年日由外部给定，不把补正作新申请
theorem cureIndependent (anniversary missing cure : Nat) (year : 121 ≤ anniversary)
    (failure : missing+10 < cure) :
    (¬window 0 120 0 121 ∧ 121 ≤ anniversary) ∧ ¬window missing 10 0 cure := by
  unfold window; omega

--@ 7938 7939 | 长护资格书面退出推定驳回机制后不能机械沿用第八十九日届满的算法 | 已及时复听，主管迟至请求后第四十六日才明示驳回，按最终行为计时，无顺延
theorem writtenOptOut (d request denial : Nat) (a : request = d+14) (b : denial = request+46) :
    ¬deemed request (request+45) (request+44) ∧
    window denial 30 0 (d+90) ∧ ¬window (request+45) 30 0 (d+90) := by
  unfold deemed window; omega
end MA.MassHealth45
#print axioms MA.MassHealth45.disabilitySplit
#print axioms MA.MassHealth45.inactionTime
#print axioms MA.MassHealth45.appealGap
#print axioms MA.MassHealth45.dayThirtySix
#print axioms MA.MassHealth45.receiptOrigin
#print axioms MA.MassHealth45.closedReceipt
#print axioms MA.MassHealth45.closedEnd
#print axioms MA.MassHealth45.decisionSpecial
#print axioms MA.MassHealth45.emergencyResidual
#print axioms MA.MassHealth45.delayThreshold
#print axioms MA.MassHealth45.partialBenefit
#print axioms MA.MassHealth45.disagreement
#print axioms MA.MassHealth45.sameDayNotice
#print axioms MA.MassHealth45.soleIssue
#print axioms MA.MassHealth45.ordinaryReinstatement
#print axioms MA.MassHealth45.sameDayRecovery
#print axioms MA.MassHealth45.reinstatementGap
#print axioms MA.MassHealth45.monthTail
#print axioms MA.MassHealth45.bedExclusion
#print axioms MA.MassHealth45.familyNotice
#print axioms MA.MassHealth45.dischargeReference
#print axioms MA.MassHealth45.readmitNotice
#print axioms MA.MassHealth45.stays
#print axioms MA.MassHealth45.waiverEssential
#print axioms MA.MassHealth45.admissionClock
#print axioms MA.MassHealth45.contactCutoff
#print axioms MA.MassHealth45.pasrrTotal
#print axioms MA.MassHealth45.proceduralDispute
#print axioms MA.MassHealth45.closestAward
#print axioms MA.MassHealth45.dualLimit
#print axioms MA.MassHealth45.firstRuling
#print axioms MA.MassHealth45.sameBoard
#print axioms MA.MassHealth45.phoneProcess
#print axioms MA.MassHealth45.commonFacts
#print axioms MA.MassHealth45.interpreterChecks
#print axioms MA.MassHealth45.estateClocks
#print axioms MA.MassHealth45.representativeTiming
#print axioms MA.MassHealth45.alternativeWrong
#print axioms MA.MassHealth45.missingDetail
#print axioms MA.MassHealth45.allegationStage
#print axioms MA.MassHealth45.vacateAbsence
#print axioms MA.MassHealth45.missedFollowup
#print axioms MA.MassHealth45.causeRouting
#print axioms MA.MassHealth45.fileAccess
#print axioms MA.MassHealth45.partialResolution
#print axioms MA.MassHealth45.leaveMediation
#print axioms MA.MassHealth45.subpoenaOrigin
#print axioms MA.MassHealth45.petitionGround
#print axioms MA.MassHealth45.witnessAccess
#print axioms MA.MassHealth45.newEvidence
#print axioms MA.MassHealth45.briefPages
#print axioms MA.MassHealth45.resumedNotice
#print axioms MA.MassHealth45.lastReopening
#print axioms MA.MassHealth45.recordException
#print axioms MA.MassHealth45.playback
#print axioms MA.MassHealth45.privacyFloor
#print axioms MA.MassHealth45.facilityReview
#print axioms MA.MassHealth45.dualRoleCopy
#print axioms MA.MassHealth45.timelyBooking
#print axioms MA.MassHealth45.executionVsCourt
#print axioms MA.MassHealth45.reviewReset
#print axioms MA.MassHealth45.rehearingSchedule
#print axioms MA.MassHealth45.rehearingRoles
#print axioms MA.MassHealth45.optOutDay
#print axioms MA.MassHealth45.longTermReview
#print axioms MA.MassHealth45.stayIntersects
#print axioms MA.MassHealth45.consistencyReview
#print axioms MA.MassHealth45.aidExceptions
#print axioms MA.MassHealth45.pendingSimplifies
#print axioms MA.MassHealth45.managedOverrun
#print axioms MA.MassHealth45.contractorFile
#print axioms MA.MassHealth45.cureIndependent
#print axioms MA.MassHealth45.writtenOptOut
