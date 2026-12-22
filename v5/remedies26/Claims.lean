import Std
namespace MA.CourtClaims
abbrev sale (delivery firstPublication : Nat) (threeWeeks postings : Bool) :=
 30≤delivery ∧ 21≤firstPublication ∧ threeWeeks ∧ postings
--@ 42986 | 连续三周刊登并提前21日开始，不能补足书面送达少一天；提前送达也不能替代首次刊登的21日 | 辖区内已找到债务人，地点及相邻镇张贴、公报来源与通知内容合格，无其他顺延
theorem independent : sale 30 21 true true ∧ ¬sale 29 21 true true ∧
 ¬sale 30 20 true true ∧ ¬sale 30 21 false true := by decide
abbrev postpone (days : List Nat) := days.all (fun n => decide (n≤7))
--@ 42987 | 对每次延期设七日上限并不推出累计七日上限，同为14日的两种安排可以不同 | 每次均在原定时地公开宣布且执行官认定有利，逐次延期
theorem serial : postpone [7,7] ∧ ¬postpone [6,8] ∧ [7,7].sum > 7 := by decide
abbrev review (noncommon motion appeal : Bool) (days : Nat) :=
 noncommon ∧ ¬motion ∧ ¬appeal ∧ days≤60
--@ 43387 | 其他复审渠道缺一尚不足，第60日及时也不能消除已有动议或上诉途径 | 争议程序后的计时，无顺延，限纠错令性质的民事诉讼，法院有适格连接
theorem certiorari : review true false false 60 ∧ ¬review true false false 61 ∧
 ¬review true true false 60 ∧ ¬review true false true 60 := by decide
def start (delivered knew constructiveDay : Nat) (fraud : Bool) :=
 if fraud then min knew constructiveDay else delivered
abbrev inTime (s d : Nat) := s≤d ∧ d≤s+30
--@ 43404 43405 | 对裁决欺诈的撤销期限可能晚于通常更正期限，使用实际知悉日而忽略应知日又会错误放宽 | 欺诈属不当取得裁决，日期已查明，取实际或应知较早者；更正理由为另有明显计算错误
theorem twoWindows :
 inTime (start 0 50 40 true) 70 ∧ ¬inTime (start 0 50 40 false) 70 ∧
 ¬inTime (start 0 50 40 true) 71 ∧ inTime 50 71 := by decide
--@ 43404 43405 | 同时备选申请时，若较晚知情，两种期限内仍存在同一申报日当且仅当触发日相差不超过30天 | 假定不得早于各自触发日申请，按闭区间，日期为可用序号
theorem concurrent (del learned : Nat) (h : del≤learned) :
 (∃ f, inTime del f ∧ inTime learned f) ↔ learned≤del+30 := by
 constructor
 · rintro ⟨f,h1,h2⟩; unfold inTime at *; omega
 · intro e; exact ⟨learned,by unfold inTime; omega⟩
abbrev noAgreement (missing adverse attended protested : Bool) :=
 missing && !adverse && !(attended && !protested)
--@ 43404 | 无仲裁协议时，出席而未提出异议使第5项路径失败，未出席与出席并异议可区分 | 只检查(a)(5)，第2条程序中未作不利认定
theorem participation : noAgreement true false false false ∧ noAgreement true false true true ∧
 ¬noAgreement true false true false ∧ ¬noAgreement true true false false := by decide
abbrev immediate (requested timelyVacate timelyModify : Bool) :=
 requested && !timelyVacate && !timelyModify
--@ 43403 43404 43405 | 及时的备选更正请求仍待决时，撤销被拒不足以直接确认原裁决 | 有确认申请，timelyVacate表示尚待处理的及时请求，更正被准时另确认修正裁决
theorem pending : ¬immediate true false true ∧ immediate true false false := by decide
abbrev education (total federal ethics nontraditional : Nat) (stateContent : Bool) :=
 total≥20 ∧ federal≥3 ∧ ethics≥3 ∧ nontraditional≥2 ∧ stateContent
--@ 43737 | 即使按最低时数解释前三项，其他学时超额仍无法填补伦理课不足；州法内容另需覆盖 | 经认可课程，伦理与州法具体教学要求已外给，未推定州法固定小时数
theorem hours : education 20 3 3 2 true ∧ ¬education 22 5 2 3 true ∧
 ¬education 20 3 3 2 false := by decide
abbrev ordinary (present action : Nat) := present≤24 ∧ present+6≤action ∧ action≤36
--@ 43774 | 普通默示拒绝路径若第24个月完成有效提交，第30至36个月仍可满足时间条件，迟交一月则即使早于36也失败 | 起因发生与请求权产生同日，按月届满格点，未有书面拒绝或其他解决；排除未成年人性侵、反诉等另定情形
theorem silent (s : Nat) :
 (ordinary 24 s ↔ 30≤s ∧ s≤36) ∧ ¬ordinary 25 s := by simp [ordinary]
--@ 43774 | 原因发生即起算的三年上限与提交后六个月分别适用，不能在提交后重新获得三年 | 普通案件假设同上，月序号，提交合格
theorem notRestarted : ¬ordinary 24 37 ∧ 37≤24+36 ∧ ordinary 24 36 := by decide
def compensable (credited concurrentDays : List Nat) (custody : List Nat) :=
 custody.filter (fun d => !(credited.contains d || concurrentDays.contains d))
--@ 43810 | 他罪抵刑与同时服刑日重合时只排除一次，不能直接从总天数减两个集合的大小 | 日期无重复且含将来折抵事实，仅余天数未必均能获赔
theorem overlap : compensable [1,2] [2,3] [1,2,3,4] = [4] ∧ 4-2-2=0 := by decide
abbrev venue (superior suffolk convictedHere : Bool) :=
 superior && (suffolk || convictedHere)
--@ 43811 | 定罪所在县和萨福克县是择一地点，两地都不免除高等法院专属管辖 | 仅本章对州请求
theorem exclusive : venue true true false ∧ venue true false true ∧ ¬venue false true true := by decide
abbrev covered (crime petitionU trafficking petitionT : Bool) :=
 (crime && petitionU) || (trafficking && petitionT)
abbrev response (days : Nat) (signed denial exceptional reason plan projected : Bool) :=
 days≤90 ∧ (signed ∨ denial ∨ (exceptional ∧ reason ∧ plan ∧ projected))
--@ 43833 43834 43835 | 两类法定受害人与申请意向逐对匹配，跨组错误组合不因有受害事实和某类申请意向就触发同一路径 | 联邦定义及认证机关资格外给，仅负责政策及回应，不推定签证资格
theorem pairing : covered true true false false ∧ covered false false true true ∧
 ¬covered true false false true := by decide
--@ 43835 | 第90日遭不可控特殊困难时，迟延书面说明中遗漏预计时段仍不够；完整说明可以构成及时回应 | 特殊情况阻止正常回应，reason和plan均含书面说明；签署和无损权利的附理由拒绝为另两路径
theorem delay : response 90 false false true true true true ∧
 ¬response 90 false false true true true false ∧ ¬response 91 true false false false false false := by decide
abbrev signedWriting (writing self authorized : Bool) := writing && (self || authorized)
abbrev evidence (writing self authorized considerationWritten lawfulProof : Bool) :=
 signedWriting writing self authorized && (considerationWritten || lawfulProof)
--@ 43837 43838 | 依法授权代理人签署的备忘录未载对价，可另用合法证据证明对价；有对价证据并不能补掉签署要件 | 限第一节所列且无其他例外的合同，未推定合同有效或一定胜诉
theorem memorandum : evidence true false true false true ∧ ¬evidence true false false false true ∧
 ¬evidence false true false true true := by decide
end MA.CourtClaims
#print axioms MA.CourtClaims.independent
#print axioms MA.CourtClaims.serial
#print axioms MA.CourtClaims.certiorari
#print axioms MA.CourtClaims.twoWindows
#print axioms MA.CourtClaims.concurrent
#print axioms MA.CourtClaims.participation
#print axioms MA.CourtClaims.pending
#print axioms MA.CourtClaims.hours
#print axioms MA.CourtClaims.silent
#print axioms MA.CourtClaims.notRestarted
#print axioms MA.CourtClaims.overlap
#print axioms MA.CourtClaims.exclusive
#print axioms MA.CourtClaims.pairing
#print axioms MA.CourtClaims.delay
#print axioms MA.CourtClaims.memorandum
