import Std
namespace MA.Company48

def start (receipt approval : Nat) (qualifiedNoRejection delayed : Bool) (specified : Nat) :=
  if delayed then specified else if qualifiedNoRejection then receipt else approval
def refusal (annual : Bool) := if annual then 90 else 5
--@ 36177 36274 36275 | 合法延迟生效的设立文件即使已批准，到指定日前仍有明知未成立而以公司名义行动的风险窗口 | 日期有序，限定在成立前明知且以公司名义行动者的连带责任时间要件
theorem gap (r a e : Nat) (ha : r ≤ a) (he : e ≤ r+90) :
    (∃ t : Nat, a ≤ t ∧ t < start r a false true e) ↔ a<e ∧ a-r<90 := by
  simp [start];constructor
  · rintro ⟨t,ht,ht2⟩;omega
  · intro h;exact ⟨a,by omega,by omega⟩

--@ 36177 36178 | 预定生效前合法更正可提前的最大天数受收件日而非批准日控制 | 排除弃案，已授权，提前日不得早于更正日
theorem accelerate (r c e newDay : Nat) (h : r ≤ c) (hc : c ≤ newDay)
    (hn : newDay < e) (he : e ≤ r+90) : e-newDay ≤ 90-(c-r) := by omega

def corrected (effective filed : Nat) (relied harmed : Bool) :=
  if relied && harmed then filed else effective
--@ 36178 36274 | 同一次成立文件更正可对两人产生不同的更正效力起点 | 原生效日后更正，仅一人同时信赖未更正文件且受不利影响，不改变公司成立日
theorem asymmetric (e f : Nat) (h : e<f) :
    corrected e f false true < corrected e f true true := by simp [corrected,h]

--@ 36179 36180 36267 | 年报和普通文件在及时发出拒绝通知且当日退件时，最迟申诉日距送达至多180天和95天 | 送达秘书起算，退件后90天内提交法定申请，未把年报财政年度截止日当送达日
theorem appeal (annual : Bool) (d r p : Nat) (hr : r ≤ d+refusal annual)
    (hp : p ≤ r+90) : p ≤ d+(if annual then 180 else 95) := by
  cases annual <;> simp [refusal] at * <;> omega

--@ 36179 36180 | 普通文件第5天通知拒绝第8天退件时，第98天仍可落入申诉期间 | 只作两时点分离的算例，不评价退件延迟是否合法
theorem returnGap : 5 ≤ refusal false ∧ 98 ≤ 8+90 ∧ 98 > refusal false+90 := by decide

--@ 36283 36284 36177 | 同日保留名称并收件时，最长延迟生效日落在初始保留期外而在续期期限内 | 独立比较两个时钟，假定初期内有效书面续期，不推断提交后保留状态
theorem reservation (r : Nat) : r+60 < r+90 ∧ r+90 < r+60+60 ∧ r+60+60 < r+180 := by omega

--@ 36283 36177 | 名称异议与撤回批准生效的两道上限相隔90日，延迟生效不顺延 | 假定收件与备案同日、合格异议，180日是撤回生效上限
theorem protest (f e p : Nat) (he : e ≤ f+90) (hp : p ≤ f+90) :
    max p e + 90 ≤ f+180 := by omega

def canDissolve (issued operating : Bool) (yes total : Nat) :=
  (issued=false ∨ operating=false) ∧ 2*yes>total
--@ 36222 36276 36277 | 三名发起人中的两名可达到早期解散多数，但不能替代全体书面组织行动 | 已发股未营业，清债及分配要件另满足，发起人书面无会行动含初始章程
theorem organizer : canDissolve true false 2 3 ∧ 2 < 3 ∧ ¬canDissolve true true 3 3 := by
  unfold canDissolve;decide

def approved (yes eligible : Nat) := 3*yes ≥ 2*eligible
--@ 36223 36224 | 两组票数合计达标并不能推出分别达标，解散文件逐组记录有实质意义 | 假定已要求分组且各组均适用三分之二门槛，无其他条件
theorem groups : approved (60+20) (60+60) ∧ approved 60 60 ∧ ¬ approved 20 60 := by
  unfold approved;decide

--@ 36223 | 即便出席者全赞成，缺席票超过三分之一就不达默认门槛 | 单独表决组，未设置其他门槛
theorem absent (y n : Nat) (hy : y ≤ n) : approved y n ↔ 3*(n-y) ≤ n := by
  unfold approved;omega

--@ 36177 36224 36225 36226 | 延迟解散与撤销窗口叠加最长210天，清算期间公司仍存续 | 收件至解散生效最多90日，撤销行动限120日，撤销生效后才溯及
theorem revocation (r e a : Nat) (he : e ≤ r+90) (ha : a ≤ e+120) :
    a ≤ r+210 ∧ (a=r+210 → e=r+90) := by omega

def due (third notice : Nat) := max third (notice+120)
def missed (deadline rejection intent suit : Nat) :=
  max deadline (rejection+90)<intent ∧ max deadline (rejection+270)<suit
--@ 36227 36228 | 同一争议声明期限下，起诉末日与意向通知末日最多相差180天，可完全合并 | 已及时声明且书面拒绝，已知与公告后申报的原未知非或有债权
theorem fusion (d r : Nat) :
    max d (r+270) - max d (r+90) ≤ 180 ∧
    (max d (r+270) = max d (r+90) ↔ r+270 ≤ d) := by omega

--@ 36227 | 第三周年前不足120天才通知时不能固定用第三周年截止 | 以解散第三周年的日序为输入，采用容许的最早期限
theorem lateNotice (third n : Nat) : due third n > third ↔ n+120 > third := by
  unfold due;omega

--@ 36227 36228 36230 | 仅意向迟延而及时起诉不满足双迟延条件，同时迟一天则满足 | 已及时声明，拒绝日1000，声明截止1100，排除独立时效及其他限制
theorem conjunction : ¬missed 1100 1000 1101 1270 ∧ missed 1100 1000 1101 1271 := by
  unfold missed;decide

--@ 36227 36228 | 公告第三周年若晚于解散第三周年及已知债权通知生效加120天，两个申报窗口必分离 | 不同债权，同次解散，已知采用最早合法期限，未知按公告第三周年
theorem publication (d p n : Nat) (hp : d<p) (hn : n+120<p) :
    ∃ day, due d n < day ∧ day ≤ p := by
  exact ⟨p, by unfold due;omega, Nat.le_refl _⟩

def exposure (barred : Bool) (claim undistributed reserve insurance : Nat) :=
  if barred then 0 else min claim (undistributed+reserve+insurance)
--@ 36229 36230 | 足额专项准备金允许在普通资产耗尽时仍以公司财产覆盖未过时效债权，不能复活已过时效债权 | 仅计算可执行上界，资产互不重复，准备金可用，无第三方承接，不推定债权成立
theorem reserved (c r : Nat) (h : c ≤ r) :
    exposure false c 0 r 0 = c ∧ exposure true c 0 r 0 = 0 := by
  simp [exposure,h]


def distribution (able waive : Bool) (assets debt priority amount : Nat) :=
  able=true ∧ assets ≥ debt+amount+(if waive then 0 else priority)
--@ 36303 | 能清偿到期债务时，公司章程放宽优先权准备改变结论的金额区间恰为优先权造成的缺口 | 持续经营，现金分配等额减少资产，负债不变，无其他限制
theorem preference (a d p x : Nat) :
    (distribution true true a d p x ∧ ¬distribution true false a d p x) ↔
    d+x ≤ a ∧ a<d+x+p := by simp [distribution]

--@ 36303 | 同样账面净资产通过优先权测试，仍可因支付能力不足被禁止分配 | ability已涵盖可合理预见及或有债务，非清算
theorem liquidity : distribution true false 100 50 20 30 ∧
    ¬distribution false false 100 50 20 30 := by unfold distribution;decide

def measure (auth pay : Nat) := if pay ≤ auth+120 then auth else pay
--@ 36303 36304 | 普通现金支付日从第120天推至第121天使公司请求权两年期间的计算基日跳移121天 | 持续经营，非回购非债务，未把两年折算天数
theorem jump (a : Nat) : measure a (a+121)-measure a (a+120)=121 := by
  unfold measure;split <;> split <;> omega

--@ 36303 | 普通现金、回购与附条件债务实付日三种测试可以全不同 | 同日授权，回购先失去股东资格，未更早负债或转移，附条件债务为分配发行
theorem clocks (a p lost : Nat) (h : a<lost) (hl : lost<p) (ht : p ≤ a+120) :
    measure a p < min lost p ∧ min lost p < p := by
  unfold measure;split <;> omega

def excess (paid cap : Nat) := paid-cap
--@ 36303 36304 36273 | 仅资产测试限制时董事超额责任等于分配后资产缺口，不可由设立章程一般免责条款豁免 | 赞成且未尽§8.30义务，无抗辩，分配前足额，按默认优先权
theorem deficit (a d p x : Nat) (h : a ≥ d+p) :
    excess x (a-(d+p)) = d+p+x-a := by unfold excess;omega

--@ 36304 36230 | 善意股东按超额分摊的多项清算责任合计仍受实际分得财产封顶，遵守债权程序时受保护 | 各份额已给出，只算同一受保护范围内的责任上限
theorem ceiling (x y received : Nat) (compliance : Bool) :
    (if compliance then 0 else min (x+y) received) ≤ received ∧
    (compliance=true → (if compliance then 0 else min (x+y) received) = 0) := by
  cases compliance <;> simp <;> omega

--@ 36304 | 解散清算两年与三周年加六月两期限的切换点是解散后18月 | 用同日整月坐标，无月底调整，测算日已给定
theorem liquidation (d m : Nat) :
    (max (m+24) (d+42) = d+42 ↔ m ≤ d+18) ∧
    (max (m+24) (d+42) > m+36 ↔ m < d+6) := by omega

--@ 36304 36303 | 董事付款晚于测算后18个月时，分担或偿还请求晚于普通公司起诉截止 | 普通分配，按同日整月，假定董事已经付款且满足分担或偿还条件
theorem contribution (m p : Nat) :
    max (m+24) (p+6) > m+24 ↔ p>m+18 := by omega

def domestic (failed : Nat) (inactive publicGood : Bool) :=
  2 ≤ failed ∨ (inactive=true ∧ publicGood=true)
--@ 36231 36256 36257 | 连续失责不足两年时，本州行政解散启动与外州撤权明文启动条件的差异恰为停业且解散符合公共利益 | 仅比较§14.20和§15.30，§15.31(a)另引§14.20，保留疑问
theorem differentGround (n : Nat) (i p : Bool) :
    domestic n i p ∧ ¬(2 ≤ n) ↔ n<2 ∧ i=true ∧ p=true := by
  unfold domestic;cases i <;> cases p <;> simp <;> omega

def conforms (localCorp unremedied ordered : Bool) (days : Nat) :=
  localCorp=true → unremedied=true → 90<days → ordered=true
--@ 36232 36257 | 通知后期限满且仍有原因未补正或排除时，仅外州撤权条款容许不作决定 | 两者通知均有效，限定同一持续违法与是否须作处分，不推定处分自动生效
theorem discretion (days : Nat) :
    (conforms false true false days ∧ ¬conforms true true false days) ↔ 90<days := by
  simp [conforms]

--@ 36232 36257 36287 36249 36226 | 两类行政处分均不立即终止代理权，辞任备案与处分同日仍有31日差 | 原代理有效，无其他终止，含本州清算
theorem interim (f t : Nat) (ht : f ≤ t) :
    t<f+31 ↔ t-f ≤ 30 := by omega

--@ 36234 36288 36180 | 恢复登记被拒的申请期限与文件拒绝备案的申请期限可相差60日 | 本州公司，§5.04送达完成与另一文件退件同日，分别依法申请
theorem review (d t : Nat) :
    t ≤ d+90 ∧ ¬t ≤ d+30 ↔ d+31 ≤ t ∧ t ≤ d+90 := by omega

def retro (allPurposes explicitOrder exception : Bool) :=
  (allPurposes || explicitOrder) && !exception
--@ 36233 36258 36225 | 自愿解散撤销有120日限制，行政恢复申请可在其后，且限定目的恢复不当然溯及 | 恢复已另具税务证明等要件，例外仅指就该事项排除溯及
theorem restored (age : Nat) (h : 120<age) :
    ¬age ≤ 120 ∧ retro false false false=false ∧ retro false true false=true ∧
      retro true false true=false := by simp [retro,h]

def required (realEstate usual otherBusiness : Bool) :=
  realEstate || usual || otherBusiness
--@ 36241 36243 | 仅维持银行账户且无通常营业地未触发本条，持有州内不动产则触发，通常营业地另为独立原因 | otherBusiness是已认定的其他经营行为，十日时钟仅自开始经营
theorem certificate : required false false false=false ∧ required true false false=true ∧
    required false true false=true := by decide

--@ 36242 36243 36245 36179 | 第十天补交且尚未同时完成批准与付款时，可有经营授权但尚未解除既有诉讼限制 | 此前已无证经营，合格证书，未撤权，限维持诉讼，答辩与合同效力不受此限制
theorem delivery (first approval payment : Nat) (h : first+10 < max approval payment) :
    ∃ t : Nat, t ≤ first+10 ∧ first+10 ≤ t ∧ ¬(approval ≤ t ∧ payment ≤ t) := by
  exact ⟨first+10,by omega,by omega,by omega⟩

--@ 36242 36243 | 最终提交后若无证经营持续11日，月罚覆盖期只剩一天而提交已逾期 | 连续经营，按日差计，不推算月数、滞纳金或月罚金额
theorem penalty (n : Nat) :
    (n-10=1 ↔ n=11) ∧ (n-10=0 ↔ n ≤ 10) := by omega

def amend (rename jurisdiction fiscal otherTrigger : Bool) :=
  (rename || jurisdiction || fiscal || otherTrigger, rename || jurisdiction)
--@ 36244 36243 | 变更会计年度触发强制修订但不单独要求变更证明，伴随名称或注册地变更则需 | 原证已交，其他强制原因另作合并输入，第二项只指变更事实认证
theorem amendment (n j o : Bool) :
    amend n j true o = (true,false) ↔ n=false ∧ j=false := by
  cases n <;> cases j <;> simp [amend]


def individual (outOfState matching resident written : Bool) :=
  matching && written && (!outOfState || resident)
--@ 36285 36247 36286 36248 | 更换个人代理时，仅在办公地址一致且书面同意但非本州居民时，两清单产生差异 | 比较本章明确列出的个人条件，已有州内注册地址，未评价其他法规
theorem agent (m r w : Bool) :
    individual false m r w ≠ individual true m r w ↔ m=true ∧ w=true ∧ r=false := by
  cases m <;> cases r <;> cases w <;> decide

def resignation (outOfState waived copyOffice copyCorp : Bool) :=
  (outOfState || waived || copyOffice) && copyCorp
--@ 36174 36287 36249 | 外州代理辞任免秘书处附本仍须送公司，本州代理辞任无豁免时两份都需要 | 纸件，原件已交，逐项区分秘书处与公司
theorem copies (state waiver : Bool) : resignation state waiver false false=false ∧
    (resignation state waiver false true=true ↔ state=true ∨ waiver=true) := by
  simp [resignation]

def entitled (info form paid : Bool) := info && form && paid
def canRelax (info paid : Bool) := info && paid
--@ 36174 36175 36176 36179 | 必填表不合格式时资料和费用齐备可裁量收件，但无当然备案请求权 | 其他条件均满足，费用按规章输入，仅考虑格式豁免
theorem waivedForm (i f p : Bool) :
    (canRelax i p=true ∧ entitled i f p=false) ↔ i=true ∧ p=true ∧ f=false := by
  cases i <;> cases f <;> cases p <;> decide

def authenticated (official translation english : Bool) :=
  official && (english || translation)
--@ 36174 36243 | 非英语存续证书须同时满足官署认证和英文译本合理认证，单项认证均不足 | 外州初次提交，专指非英语证书，不套用公司名称例外
theorem language (o t : Bool) :
    authenticated o t false=true ↔ o=true ∧ t=true := by simp [authenticated]

def signedFalse (signed knownMaterial intent : Bool) := signed && knownMaterial && intent
--@ 36183 36181 36179 | 同一明知重大虚假且有备案意图的签署可与已备案或未备案并存 | 仅考察签署违法构成，认证副本只确证原件在档，未推断该副本是否取得或内容真实
theorem sign : ∀ filed : Bool, ∃ approved paid : Bool,
    signedFalse true true true=true ∧ (approved && paid)=filed := by
  intro f;exact ⟨true,f,by simp [signedFalse]⟩

def good (reports paid pending dissolved recordOK : Bool) :=
  reports && paid && !pending && !dissolved && recordOK
--@ 36182 36267 36231 36232 | 连续欠交一次年报即可阻却良好状态证明的年报陈述，但尚不够连续两年启动门槛 | 本州仍营业，已过财年终了两个半月期限，除此无欠报欠税
theorem singleDefault : good false true false false true=false ∧
    ¬domestic 1 false false := by unfold domestic good;decide

--@ 36182 36232 | 行政解散程序在审期间，单纯补齐报告费用不满足全部良好状态陈述 | 至取证时程序仍在审，未就程序能否继续作判断
theorem openCase (r p : Bool) : good r p true false true=false := by simp [good]

--@ 36186 36227 | 合格普通邮件未早于第5天收到时，已知债权声明的最早截止至少在投邮后125日 | 正确预付邮资，排除其他送达、特别规定及章程例外，债权人非股东
theorem postal (third sent received : Nat) (h : sent+5 ≤ received) :
    due third (min received (sent+5)) = max third (sent+125) := by unfold due;omega

--@ 36186 36223 | 股东网络公告加独立邮件比直接邮件生效更迟，当且仅当网页张贴迟于邮件 | 两种方式各自内容可理解，指定邮箱，无优先适用的特殊规则，含需获解散通知的无表决权股东
theorem webNotice (posted emailed : Nat) : max posted emailed > emailed ↔ posted > emailed := by omega

def unknownRoute (unasserted believeUnaware described : Bool) :=
  unasserted && believeUnaware && !described
--@ 36227 36228 | 公司虽知债权，合理相信未主张者不知情时，是否合理描述该债权改变公告程序归类 | 比较§14.06(d)的转轨条件，非或有债权，其他书面通知条件满足
theorem switchRoute (u b : Bool) :
    unknownRoute u b true ≠ unknownRoute u b false ↔ u=true ∧ b=true := by
  cases u <;> cases b <;> decide


def provision (after productPublished reasonable separate sharedExpanded eachNotified : Bool) :=
  (after && productPublished && reasonable, after && (separate || sharedExpanded) && eachNotified)
--@ 36229 36228 36226 36303 | 公告满三年后产品责任准备金并公告仍不足以替代向已知或有债权人逐一书面通知 | 仅计算§14.08充分安排路径，专户或增加共用金额均已符合董事行为标准且适用于该类债权
theorem reserveScope (s e : Bool) :
    provision true true true s e false = (true,false) ∧
    (provision true true true s e true = (true,true) ↔ s=true ∨ e=true) := by
  cases s <;> cases e <;> decide

--@ 36228 36229 | 有网站企业的两阶段公告各须独立核算，第二次公告后不到30日停站可缩短第二次上网时长 | 两次公告相隔超过三年，期间网站持续至第二次后才终止，报纸公告等另行满足
theorem webDuration (first second stop : Nat) (h : first+30 < second)
    (hs : second ≤ stop) (ht : stop < second+30) :
    min 30 (stop-first) + min 30 (stop-second) = 30+(stop-second) ∧
      min 30 (stop-second) < 30 := by omega

def nameApproval (applied consenting undertaking exception : Bool) :=
  applied && ((consenting && undertaking) || exception)
--@ 36283 36284 | 近似名称与保留名称冲突时，若需更名承诺，只有书面同意仍不足以走同意路径 | applied表示已申请，consenting表对方书面同意，undertaking表已交要求的承诺，exception仅表已交确立使用权的终局判决认证本，排除继受情形
theorem consent (j : Bool) :
    nameApproval true true false j=true ↔ j=true := by simp [nameApproval]



def inWindow (day meeting : Nat) := day+7 ≤ meeting ∧ meeting ≤ day+60
--@ 36309 36223 36186 36310 | 非投票股东也要接到解散会议通知，提前七天发独立邮件再晚一天贴网页将错过最低提前期 | 首次召开，邮件仅提醒发帖，另对照完整直接邮件，无书面放弃和出席放弃
theorem latePosting (d : Nat) :
    inWindow d (d+7) ∧ ¬inWindow (max (d+1) d) (d+7) := by
  unfold inWindow;omega

def retains (attends objectsEarly objectsMatter : Bool) :=
  (!attends || objectsEarly, !attends || objectsMatter)
--@ 36310 36223 36309 | 出席者仅在未列明的解散议题提出时反对，可以保留议题异议而失去通知瑕疵异议 | 未在开场反对开会或处理事务，未另行书面放弃，限两种异议，不判断决议效力
theorem objections (early matter : Bool) :
    retains true early matter = (false,true) ↔ early=false ∧ matter=true := by
  cases early <;> cases matter <;> decide


end MA.Company48
#print axioms MA.Company48.gap
#print axioms MA.Company48.accelerate
#print axioms MA.Company48.asymmetric
#print axioms MA.Company48.appeal
#print axioms MA.Company48.returnGap
#print axioms MA.Company48.reservation
#print axioms MA.Company48.protest
#print axioms MA.Company48.organizer
#print axioms MA.Company48.groups
#print axioms MA.Company48.absent
#print axioms MA.Company48.revocation
#print axioms MA.Company48.fusion
#print axioms MA.Company48.lateNotice
#print axioms MA.Company48.conjunction
#print axioms MA.Company48.publication
#print axioms MA.Company48.reserved
#print axioms MA.Company48.preference
#print axioms MA.Company48.liquidity
#print axioms MA.Company48.jump
#print axioms MA.Company48.clocks
#print axioms MA.Company48.deficit
#print axioms MA.Company48.ceiling
#print axioms MA.Company48.liquidation
#print axioms MA.Company48.contribution
#print axioms MA.Company48.differentGround
#print axioms MA.Company48.discretion
#print axioms MA.Company48.interim
#print axioms MA.Company48.review
#print axioms MA.Company48.restored
#print axioms MA.Company48.certificate
#print axioms MA.Company48.delivery
#print axioms MA.Company48.penalty
#print axioms MA.Company48.amendment
#print axioms MA.Company48.agent
#print axioms MA.Company48.copies
#print axioms MA.Company48.waivedForm
#print axioms MA.Company48.language
#print axioms MA.Company48.sign
#print axioms MA.Company48.singleDefault
#print axioms MA.Company48.openCase
#print axioms MA.Company48.postal
#print axioms MA.Company48.webNotice
#print axioms MA.Company48.switchRoute
#print axioms MA.Company48.reserveScope
#print axioms MA.Company48.webDuration
#print axioms MA.Company48.consent
#print axioms MA.Company48.latePosting
#print axioms MA.Company48.objections
