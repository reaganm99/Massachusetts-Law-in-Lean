import Std
namespace MA.Housing50

def transferBasis (oneLHA sizeChanged compellingMedical crossType sizeInType : Bool) :=
  oneLHA && (sizeChanged || compellingMedical) && (!crossType || !sizeInType)
def documents (mitigating complete current cleanTwoYears eviction bound : Bool) :=
  mitigating || (complete && current && cleanTwoYears && !eviction && !bound)
--@ 15654 15660 | 正当理由调房列在第六顺位，但在原类有合适大小住房时，不能仅靠自己愿意换类别通过跨类门槛 | 仅同一房管局，两类之间，身体原因按有证且迁居可显著改善输入，未审其他资格
theorem crossType :
 transferBasis true true false true true = false ∧
 transferBasis true false true true false = true ∧
 transferBasis false true false false false = false := by decide
--@ 15654 15661 | 申请齐全且无欠费或严重违约，不消除进行中的驱逐程序门槛；减免成立仍不替代调房理由 | 只测正当理由调房前提，减轻情节由房管局认定足够
theorem pending :
 documents false true true true true false = false ∧
 documents true true true true true false = true ∧
 transferBasis true false false false true = false := by decide
def timely (offer accept : Nat) := offer ≤ accept ∧ accept ≤ offer + 10
def removalTest (offer accept : Nat) := offer + 7 < accept
--@ 15654 15661 | 同一起点十日内首次接受，却未在七日内接受，两个条件同时为真恰在第八至第十日 | 正当理由调房，一份适合大小及医疗需求的书面要约，已过第七日，无延期，未认定移出清单会撤销要约
theorem clockGap (s n : Nat) :
 (timely s n ∧ removalTest s n) ↔ n=s+8 ∨ n=s+9 ∨ n=s+10 := by
 unfold timely removalTest; omega
--@ 15661 | 若两条款的计时起点不同，能在十日内接受而越过七日的必要充分条件为移除计时延后不足三天 | 假设七日起点晚于或等于要约日，比较不同起算解释，不认定法定送达起点
theorem shifted (s delay : Nat) :
 (∃ n, timely s n ∧ removalTest (s+delay) n) ↔ delay < 3 := by
 unfold timely removalTest
 constructor
 · rintro ⟨n, h, h'⟩; omega
 · intro h; exact ⟨s+10, by omega⟩
--@ 15661 | 第七日接受不触发该移除文字，第八日接受却同时通过十日并触发移除，第十一日两者不再并存 | 经过天数零为要约日，不含初次申请的十个工作日
theorem offerEdge :
 ¬removalTest 0 7 ∧ timely 0 8 ∧ removalTest 0 8 ∧ ¬ timely 0 11 ∧ removalTest 0 11 := by
 unfold timely removalTest; decide
def retainedClaim (removedWaiting reapplied mitigating : Bool) (years : Nat) :=
 removedWaiting && reapplied && !mitigating && decide (years < 3)
--@ 15661 15660 | 三年原顺位待遇限制明用等待名单，不能从调房名单删除直接推定重申时丧失原待遇 | 仅同一房管局重新申请，函数输出原顺位受限，按完整年，未定两个名单同一
theorem lists :
 retainedClaim false true false 1 = false ∧ retainedClaim true true false 1 = true ∧
 retainedClaim true true true 1 = false ∧ retainedClaim true true false 3 = false := by decide

def rank (supplyNow verifiedLater : Bool) (claimed updated : Nat) : Nat × Nat :=
 if supplyNow || verifiedLater then (4, claimed) else (7, updated)
--@ 15660 15661 15662 | 原因材料漏交先排第七，补交获核后回到第四并按原主张时点，可超越中间获核同级人 | 只申报一项住房处境优先且原主张和初始申请同刻，同偏好、适配、无特别配额，补证已核
theorem backdate (x y z : Nat) (a : x < y) (b : y < z) :
 (rank false false x z).1 > (rank true false y y).1 ∧
 (rank false true x z).1 = (rank true false y y).1 ∧
 (rank false true x z).2 < (rank true false y y).2 ∧ y < z := by
 simp [rank,a,b]
def before (priority pref stamp other otherPref otherStamp : Nat) :=
 priority < other ∨ (priority = other ∧ (pref < otherPref ∨ (pref = otherPref ∧ stamp < otherStamp)))
--@ 15660 15661 33385 | 按规章在同一优先级内给退伍军人优待，不会因老兵偏好直接越过较高优先级 | 相同项目及类型的普通合适单元，不适用特别分配，无其他优待，低数在前
theorem withinOnly (older newer : Nat) :
 before 1 2 newer 7 1 older ∧ before 1 1 newer 1 2 older ∧
 ¬before 7 1 older 1 2 newer := by unfold before;omega
--@ 15662 15664 | 住房处境证明不成立的申诉通知，第二十日寄出仍可及时，收件后三十日的会议上限不从投邮日算 | 普通书面会议请求由相应机构收件，无正当理由另排，按日输入，期限端点计入
theorem conference (n post receipt : Nat) (h : post=n+20) (r : receipt ≥ post) :
 post ≤ n+20 ∧ (receipt+30 > n+50 ↔ post < receipt) := by omega
--@ 15664 | 会议若在收到请求后三十日内，且遵循提前七天通知的建议，则申请人收到通知不能晚于第二十三日 | 未同意缩短，非另行排期，建议不作绝对义务
theorem advance (r notice hearing : Nat) (a : notice+7 ≤ hearing) (b : hearing ≤ r+30) :
 notice ≤ r+23 := by omega
--@ 15664 | 不利决定的复议以提供日起十四日，直接复核邮戳以寄出日起二十一日，两截止日期翻转恰在送达间隔超过一周 | 比较两个备选途径，不同时请求，按提供等于实际收到且无宽限假设
theorem reviewOrder (sent delivered : Nat) :
 sent+21 < delivered+14 ↔ sent+7 < delivered := by omega
--@ 15667 33412 | 委员即使与具体项目无个人利害，也不能参与房管局申请决定 | 只合并两条禁令，个人利害限任职租户自己项目，不判其他资格
theorem abstain (application conflict : Bool) :
 ((application || conflict)=true ∧ conflict=false) ↔ application=true ∧ conflict=false := by
 cases application <;> cases conflict <;> decide


def strictBelow (selected population : Nat) := 200*selected < 27*population
def transitionSite (rules : Bool) (people total : Nat) :=
 rules = true ∧ strictBelow people total
def splitSite (households allUnits : Nat) := strictBelow households allUnits
--@ 33382 15654 15661 | 拆分比例时，按居民人数与按全部667住房单元计恰因两个分母隔着同一阈值而异判 | 一名合格非老年残障居民组成唯一该类户，其余居民均为老年人，项目仅含667，已颁规章，无特殊单元
theorem denominator (units residents : Nat) :
 (splitSite 1 units ∧ ¬transitionSite true 1 residents) ↔
 8 ≤ units ∧ residents ≤ 7 := by
 simp only [splitSite,transitionSite,strictBelow,true_and] <;> omega
--@ 33382 15661 | 反向异判也恰跨七和八的整数边界 | 同一居民为唯一残障户成员，项目只有667单元，不推定空置单元与人员数相等
theorem reverseDenominator (units residents : Nat) :
 (¬splitSite 1 units ∧ transitionSite true 1 residents) ↔
 units ≤ 7 ∧ 8 ≤ residents := by
 simp only [splitSite,transitionSite,strictBelow,true_and] <;> omega
--@ 33382 15654 15661 | 一套空置即可令单元不足13.5%而人数达到；多名老年人同住可取反例 | 八套住七个单人户，七套住六户其中两户为双人老年户，每例均有一套空房，未裁定规章无效
theorem vacancy :
 splitSite 1 (7+1) ∧ ¬transitionSite true 1 7 ∧
 ¬splitSite 1 (6+1) ∧ transitionSite true 1 (4+2*2) := by
 unfold splitSite transitionSite strictBelow; decide
--@ 33382 15661 | 分子相同且人数等于单元数时两测试一致，27比200的等号两者都不进入低占比支 | 规章生效，同一覆盖范围，未将达到政策目标作为个人住房权
theorem equality (d n : Nat) :
 (splitSite d n ↔ transitionSite true d n) ∧
 ¬splitSite 27 200 ∧ ¬transitionSite true 27 200 := by
 simp [splitSite,strictBelow,transitionSite]
--@ 33382 15661 | 低占比适用时一比一的每个完整轮次满足老年人不少于非老年残障人的下界，反命题不成立 | 假设比例已获设定、目标尚未实质实现且两个低占比条件同真，整轮未跨阈值
theorem pairs (e d : Nat) (h : e = d) :
 d ≤ e ∧ (1:Nat) ≤ 2 ∧ (2:Nat) ≠ 1 := by omega
def fallback (elder middle young : Nat) :=
 if elder>0 then 0 else if middle>0 then 1 else if young>0 then 2 else 3
def band (n : Nat) := 50 ≤ n ∧ n < 60
--@ 33332 33382 15654 15661 | 非老年候补中，五十岁含而六十岁不含，适格老人重新申请会关掉中间组入口 | 当前单元占比至少13.5%，各人均为合格单人户且能配房，无特别优待
theorem queue :
 ¬band 49 ∧ band 50 ∧ band 59 ∧ ¬band 60 ∧
 fallback 0 1 1=1 ∧ fallback 1 1 1=0 ∧ fallback 0 0 1=2 ∧ fallback 0 0 0=3 := by
 unfold band fallback; decide
def joint (elderOnly needOnly : Bool) (toElder toOther : Nat) :=
 toElder+toOther=1 ∧ (elderOnly=true → toElder=1) ∧ (needOnly=true → toOther=1)
--@ 33382 33385 15661 | 一套适配房同时绝对执行只给老人和只给需特殊设施者，面对两户分别仅一人满足一种条件时无整数可行分配 | 假设超过目标且有老人，一位老人无需该设施，一位年轻残障者确有需要，等候名单仅此两户，允许专门条款协调
theorem lastUnit :
 ¬∃ e d, joint true true e d := by
 rintro ⟨e,d,_,h,k⟩
 have := h rfl
 have := k rfl
 omega
--@ 33382 33385 15661 | 对专门适配单元优先适用设施条件可以消解单套冲突，普通单元仍可按年龄组 | 特别规则优先只作一种协调读法，两人均可接受普通单元，无增设权利
theorem separateOffers : joint false true 0 1 ∧ joint true false 1 0 := by
 unfold joint; simp
--@ 33382 33385 | 两百个单位中十个无障碍优先单元若由合格非老年残障者占用，应计入二十七而非另加 | 1977年元旦后授权，适用至少百分之五，假定仅十个重叠，测政策目标的整数算例
theorem nested :
 20*10 = 200 ∧ 200*(10+17)=27*200 ∧ 200*(10+27)>27*200 ∧ 27+173=200 := by decide

def quota (used total : Nat) := 20*total ≤ 100*used ∧ 10000*used ≤ 3333*total
--@ 15661 | 平权优待上限写为33.33%，不能把三分之一当成精确允许比率 | 只测适用项目核准年度比率的精确算术，无整数舍入；只算因优待而安排的住房
theorem notThird (k : Nat) (h : 0 < k) :
 ¬quota k (3*k) ∧ quota k (4*k) ∧ quota k (5*k) := by unfold quota;omega
--@ 15661 15660 | 优待所占比例不等于少数群体实际安置比例，原本轮到的下一户不因使用优待名额被排除 | 四次中一次优待，另有一次按一般顺位，资格适配均成立，不以总人数重算优待率
theorem noCeiling : quota 1 4 ∧ ¬quota (1+1) 4 := by unfold quota;decide
def medical (longIndefinite impedes improves certified : Bool) (months : Nat) :=
 longIndefinite && impedes && improves && certified && decide (months>6)
--@ 33332 33385 15658 | 超过六个月的医证时间要求本身不替代长期无定期与可改善独立生活等要求 | 非老年申请人，预估下界按月，其他住房市场及低收入要件另审，不由反歧视保障推出住房资格
theorem duration :
 medical true true true true 6 = false ∧ medical false true true true 7 = false ∧
 medical true true true true 7 = true := by decide
def bar40 (treatment current recent convincing : Bool) :=
 !treatment && (current || (recent && !convincing))
--@ 33332 33385 | 近期使用推定可由令人信服的永久停止证明推翻，治疗项目走独立例外，既往史本身不使住房资格当然成立 | 第四十条h，近期为前十二个月内的非法使用，当前使用另有证据独立核实，联邦要求保留
theorem presumption :
 bar40 false false true false = true ∧ bar40 false false true true = false ∧
 bar40 true true true false = false := by decide


def over (found compositionExtra authorized : Bool) := found && compositionExtra && !authorized
def statutoryTrigger (overhoused offered available refused : Bool) :=
 overhoused && offered && available && refused
def regulatoryTrigger (overhoused offered failed refused : Bool) :=
 overhoused && offered && (failed || refused)
--@ 15736 15737 33362 | 房间多但法律允许继续占用的住户，不能仅凭房间数启用拒迁加租 | 房管局确定的合适卧室数为给定，模拟适用定义下是否属于过度占用空间
theorem authorized :
 over true true true=false ∧ statutoryTrigger (over true true true) true true true=false ∧
 regulatoryTrigger (over true true false) true false true=true := by decide
--@ 15736 15737 33362 15661 | 已提供可用适配单元时，两项加租触发文字只在未迁而不算拒迁之处有分歧 | 限确属超配且其他门槛通过，不把七日未回应直接认作未迁或拒迁
theorem refusal (f r : Bool) :
 regulatoryTrigger true true f r ≠ statutoryTrigger true true true r ↔
 f=true ∧ r=false := by cases f <;> cases r <;> decide

def standard (net : Nat) (ownUtilities : Bool) := if ownUtilities then 25*net else 30*net
def compatible (base cap : Nat) := ∃ rent : Nat, 3*base ≤ 2*rent ∧ rent ≤ cap
--@ 33362 33385 15737 | 拒绝合适调房的150%下限和老年及残障住房一般上限若同时对同笔租金生效，则有解当且仅当原租金最多为上限的三分之二 | 金额按百分之一美元，基准解释为否则应收租金，最小值与上限并读只是语义检验
theorem compatibleIff (base cap : Nat) :
 compatible base cap ↔ 3*base ≤ 2*cap := by
 constructor
 · rintro ⟨rent,h,k⟩; omega
 · intro h; exact ⟨cap,h,by omega⟩
--@ 33362 33385 15737 15738 | 一人户常规租金已在特别上限时，只要净收入为正，150%最低额与原上限的同额交集为空 | 约定相同收入基数，无舍入、专项救助、最低额或豁免，适用于同一期间，未决定何条优先
theorem capCollision (net : Nat) (payer : Bool) (h : 0 < net) :
 ¬compatible (standard net payer) (standard net payer) := by
 rw [compatibleIff]; cases payer <;> simp [standard] <;> omega
--@ 33362 33385 15736 15737 15738 | 月净收入一千、租户不另付公用费，原租三百，拒迁读法要求至少四百五十；关掉任一冲突条件则可取相应租额 | 一名符合条件老人，依法不得继续超配，已明确拒绝，并非从未回复推断拒绝，数额以美分计
theorem concreteRent :
 standard 1000 false = 30000 ∧ 3*standard 1000 false = 2*45000 ∧
 ¬compatible 30000 30000 ∧ compatible 30000 45000 ∧ 30000 ≤ standard 1000 false := by
 rw [compatibleIff,compatibleIff]; decide
--@ 33385 15737 | 即使没有拒迁，选择按整美元四舍五入也可能略高于百分比原值 | 月净一千零三元、无另付公用费，假设舍入许可有效；未认定与强制上限的竞合结果
theorem rounded :
 (standard 1003 false + 50)/100=301 ∧ 100*301 > standard 1003 false := by decide
--@ 33362 15737 | 暂时困难的90日窗口首日计入，期间暂不给最低租金豁免但不能因未付租金驱逐 | 假设已提出请求且获合理暂时认定，之后证明长期困难可追溯豁免，此处不测试其他驱逐理由
theorem minimumWindow (request n : Nat) (h : request ≤ n) :
 n < request+90 ↔ n-request ≤ 89 := by omega
--@ 33414 33385 15737 15738 | 租户委员报酬用于定租却不计入继续居住收入，按30%无公用费外付档额外产生三成租额 | 适当加租政策生效，净增等于报酬，未触及扣除、最低额、舍入、加租调房或其他限制
theorem boardIncome (n pay : Nat) :
 standard (n+pay) false - standard n false = 30*pay ∧
 (n+pay>n ↔ pay>0) := by simp [standard]; omega
def absence (continuous annual : Nat) := continuous > 30 ∨ annual > 90
--@ 33369 15739 | 一次三十一日离州可触发放弃居住推定，即使滚动十二个月在屋内住满十一个月；多次短离亦可另行触发 | 仅州资助住户，连续三十一日为单个完整月份，其余时间均居住，按各自日历分别测试，推定可反证
theorem absences :
 absence 31 31 ∧ 11 ≥ 9 ∧ ¬absence 30 90 ∧ absence 30 91 := by unfold absence; decide

def eligibleSite (publicAuthority multi hud8 held : Bool) :=
 publicAuthority || (multi && (hud8 || held))
def intimidation (act : Bool) (threats : Nat) (ground : Bool) :=
 (act || decide (2 ≤ threats)) && ground
def outsideCase (site near member conduct reasonAgainst : Bool) :=
 site && near && !member && conduct && !reasonAgainst
def witnessCase (site resident harmOrThreat knownWitness : Bool) :=
 site && resident && harmOrThreat && knownWitness
--@ 33364 33365 | 报告在册同住成员不能按外人路径排除，但若威胁驱逐案证人仍可另诉保护 | 已确认同住和报告，已知对方为针对该租户的驱逐案证人，非任意租房即属受涵盖住宅
theorem residentPath :
 eligibleSite false true false false = false ∧ eligibleSite false true true false = true ∧
 outsideCase true true true true false = false ∧ witnessCase true true true true = true := by decide
--@ 33364 33365 | 仅威胁实施殴打，选取种族恐吓这一法定事由时，按反复至少两次读，单次威胁不能通过外人路径 | 已核地点与地主资格，排除其他行为、相反理由；不裁断反复含义或其他救济
theorem repetition (n : Nat) :
 outsideCase true true false (intimidation false n true) false = true ↔ 2 ≤ n := by
 simp [outsideCase,intimidation]
def ownAction (serious continued actual constructive : Bool) :=
 serious && continued && (actual || constructive)
--@ 33365 33366 | 住户受严重威胁且有合理依据认为威胁持续，实际通知非唯一入口；地主自己可诉不能省去住户另诉的通知条件 | 地主已有对应救济入口，租户代其他家庭成员尚须其愿意，未增加赔偿责任
theorem distinctActions :
 outsideCase true true false true false = true ∧ ownAction true true false false = false ∧
 ownAction true true false true = true ∧ ownAction true false true true = false := by decide
def forum (caseC caseD localOK housing superior : Bool) :=
 (caseC || caseD) && localOK && (housing || superior)
--@ 33365 33366 33367 33368 | 两条民事路径法院集合重叠，但只基于第三十二D的命令并不自动满足第三十二F明列的C命令入口 | 同一住所管辖地，区分命令依据与初诉法院，未论其他强制权
theorem forumChoice :
 forum true false true true false=true ∧ forum false true true false true=true ∧
 forum false true false true true=false ∧ forum false false true false true=false := by decide
def leaseGround (tenantKnows allSteps : Bool) := tenantKnows && !allSteps
def operative (served violation endExclusive : Nat) (stayed vacated : Bool) :=
 served < violation ∧ violation < endExclusive ∧ stayed=false ∧ vacated=false
--@ 33365 33368 | 有限期临时令的刑罚时点与执行状态同时通过，须送达后且命令尚未失效，暂停或撤销均阻断执行 | 时点为事件序，临时令十日上限、有效送达及实际违反另作前提；暂停仅在此处作执行阻却
theorem limitedOrder (s n e : Nat) :
 operative s n e false false ↔ s < n ∧ n < e := by simp [operative]
--@ 33365 33368 15739 | 租户知道禁止特定人进入住所而未采取必要排除步骤，与被禁人自身是否已获送达是两项判断 | 适用有效租约列明的解约事由入口，不推定实际解约或刑罚；令由C作出，租户非被禁人
theorem separatePeople :
 leaseGround true false = true ∧ ¬operative 9 8 11 false false ∧ operative 7 8 11 false false ∧
 ¬operative 7 8 11 true false := by
 unfold operative; decide
def timelyService (copies issue service endDay : Nat) :=
  copies=2 ∧ issue ≤ service ∧ service < endDay ∧ endDay ≤ issue+10
--@ 33368 | 若在第十日终点才送达，无法在十天期限届满前留出任何执行时间；两份认证副本不能补救 | 临时令按签发时点后第十日同一时刻为排他上界，送达与届满同点，非断言无效送达
theorem copiesAndLimit (issue service : Nat) :
 (∃ endDay, timelyService 2 issue service endDay) ↔ issue ≤ service ∧ service < issue+10 := by
 unfold timelyService
 constructor
 · rintro ⟨e,h⟩;omega
 · intro h;exact ⟨issue+10,by omega⟩


def baseUnits (n : Nat) : Nat :=
 if n ≤ 12 then n else if n ≤ 30 then max 12 (n/2) else (2*n+4)/5
def maxUnits (n extra : Nat) (approved affordable room : Bool) :=
 if room || (affordable && decide (n<100)) then n
 else if approved && decide (20<n ∧ n<100) then min n (baseUnits n+extra)
 else baseUnits n
--@ 33389 | 楼内多一套反而减少常规可租总量，恰在三十增至三十一时发生 | 仅非例外，十三至三十的半数按不可超越的整数上界，三十一及以上取四成上整
theorem falling (n : Nat) :
 baseUnits (n+1) < baseUnits n ↔ n=30 := by
 unfold baseUnits; repeat' first | omega | split
--@ 33389 | 三十一套至三十五套仍达不到三十套楼的常规可租数 | 无例外，比较整数容量
theorem recovery (n : Nat) (h : 31 ≤ n) :
 baseUnits n < baseUnits 30 ↔ n ≤ 35 := by
 unfold baseUnits;repeat' first | omega | split
--@ 33389 | 即使不对十三至三十档余数向下取整，30和31之间仍有两套差距，增加一套的批准不够 | 主管机关已核改善唯一用途、需要与使用且批准指定增加数，无其他放宽
theorem extraApproval (extra : Nat) :
 15 ≤ min 31 (baseUnits 31+extra) ↔ extra ≥ 2 := by
 have k : baseUnits 31=13 := by decide
 rw [k];omega
--@ 33389 | 负担得起住房的认定仅在不足百套时解除上限，全为单间入住的楼则可在一百套继续解除 | 同一楼，所有例外均需相应主管机关认定，改善许可按批准数计算
theorem century :
 maxUnits 99 0 false true false=99 ∧ maxUnits 100 60 true true false=40 ∧
 maxUnits 100 0 false false true=100 ∧ maxUnits 20 1 true false false=12 ∧
 maxUnits 21 1 true false false=13 := by decide
def requestedLease (days years : Nat) := days ≤ 30 ∧ years ≤ 5
--@ 33389 33390 | 一般十年授权不等于居民自寻合格住房后申请的五年上限；不把该时钟套给瑕疵房搬迁的迅速要求 | 两个明文期限仅比较居民自寻路径，合理租金、属地、房主意愿、程序前提独立满足
theorem leaseYears (years : Nat) :
 (years ≤ 10 ∧ ¬requestedLease 30 years) ↔ 6 ≤ years ∧ years ≤ 10 := by
 unfold requestedLease;omega
def replacement (substandard caused terminated approved : Bool) :=
 substandard && !caused && terminated && approved
def alternative (withdrawn meets : Bool) := withdrawn && meets
--@ 33390 33389 | 租户造成不合适条件会阻断第一路径，却不在项目退出的独立搬迁条件内 | 第一项approved含替代房已合格或承诺、依第四十三条可接受租金及业主愿签；第二项退出系主管机关认定
theorem parallel :
 replacement true true true true=false ∧ replacement true false true true=true ∧
 alternative true true=true ∧ alternative true false=false := by decide
--@ 33392 33389 | 特别替代住房四十年自项目完成起算，可留期限小于一般十年的充要边界 | 满足MHFA替代或搬迁目的，完成后起租，整年计，只比较上限不认定二者叠加
theorem forty (lag : Nat) (h : lag≤40) : 40-lag < 10 ↔ 30 < lag := by omega
def displacedRank (evictedByProject : Bool) : Nat := if evictedByProject then 1 else 2
def rank44 (children : Nat) (displaced elder disabled : Bool) :=
 if 4≤children then 1 else if displaced then 2 else if elder then 3 else if disabled then 4 else 5
--@ 33391 33392 | 四名受扶养未成年人的家庭与被迁离原住户的优先关系随租赁计划改变 | 同时申请的本州适格户，无联邦特别顺位，两条分别比较，前者不是被迁户，后者亦由公权行动迁离
theorem preferenceChange :
 rank44 4 false false false < rank44 3 true false false ∧
 rank44 3 false false false > rank44 3 true false false ∧
 displacedRank true < displacedRank false := by decide
--@ 33391 | 资金同在一个账池且全数已分配时，小市镇获总池十分之一不表示可将该笔全用作非住宅单元 | 其他市镇均未用于此项，无追加，限定总额为二十的正倍数
theorem funds (k : Nat) (h : k>0) :
 10*(2*k) ≤ 20*k ∧ 20*(2*k) > 20*k ∧ 20*(2*k-k) ≤ 20*k := by omega

def namedElderly (elder family other : Nat) :=
 elder > family + other ∧ family ≤ 100
--@ 33361 33382 | 专为老人项目认定人数用单元计算，严格过半仍不能弥补低收入家庭单元超过百套 | 新建项目判定，三类互斥，未将认证直接等同免除听证或镇表决
theorem design :
 namedElderly 101 100 0 ∧ ¬namedElderly 100 100 0 ∧ ¬namedElderly 102 101 0 := by
 unfold namedElderly;decide
--@ 33361 33382 33386 | 符合老年设计比例不替代已有老年或退伍军人住房的镇所需表决，镇表决亦涉及专项资助 | 只核增建老年项目，课予限制的是镇，特别会议须为此召开，专项资助指第四十一条
theorem localVote (existing vote : Bool) :
 (namedElderly 101 100 0 ∧ ¬(existing=false ∨ vote=true)) ↔
 existing=true ∧ vote=false := by
 cases existing <;> cases vote <;> unfold namedElderly <;> decide
--@ 33386 33387 | 同属老年项目且依第四十一条资助的合格障碍单元若重复计入特别总额会误超上限 | 1983年九月一日前授权债券的历史赠款，排除利息与其他资金，以百万美元计，分年未触及年度限制
theorem excludedFunds (book cross : Nat) (h : book≤25) :
 book+cross>25 ↔ cross>25-book := by omega
--@ 33386 33387 | 每个项目担保不得超过本项目赠款，即使两项目合计相等也可能违反 | 两个独立项目，无跨项目额度移转，分别依法获准，未断言总额合计为法定核算方式
theorem pooling :
 7+3 = 5+5 ∧ ¬(7≤5 ∧ 3≤5) := by decide
--@ 33370 33361 | 同址消除一套两户合住的不安全单元可计两户，按原单元数直接比较会遗漏一户 | 新建低租项目，不属乡村非农或三十四条，非延期，其他均单户，检相等算例不定义实质相等
theorem dwellingCount (single : Nat) :
 single+2 = (single+1)+1 ∧ single+1 < single+2 := by omega

def federalShield (department localOK leased safetyVote : Bool) :=
 department && localOK && leased && safetyVote
--@ 33356 33360 | 已获双书面同意而购买的联邦项目，不满足联邦租赁加安全表决的免改条件 | 地方同意由相应市长或镇行政委员会出具，表决含全部卫生安全保护认定，限指定改造要求
theorem purchaseNotLease :
 federalShield true true false true=false ∧ federalShield true true true false=false ∧
 federalShield true true true true=true := by decide
def singleExit (floors far : Nat) (sprinklers : Bool) :=
 floors>3 ∧ (floors≤6 ∨ sprinklers=true) ∧ far≤40
--@ 33356 | 七层高楼喷淋可以补高度条件但不能覆盖距出口四十英尺以外的房间 | 限高楼单元单出口例外，主管双批准、防火结构及独立双楼梯等已给定，不判断建筑安全
theorem egressThreshold :
 singleExit 6 40 false ∧ ¬singleExit 7 40 false ∧
 singleExit 7 40 true ∧ ¬singleExit 7 41 true := by unfold singleExit;decide


def dissolve (housing noNeed debtClear property : Bool) (yes : Nat) :=
 noNeed && debtClear && (!housing || !property) && decide (3 ≤ yes)
--@ 33359 33384 | 仍有资产需管理时，三票且已清偿债务的重建机构可过提请门槛，住房机构多一项明文阻碍 | 各五席，均认定无进一步需要，区别提请、投票和正式解散，不判断章外限制
theorem property :
 dissolve false true true true 3=true ∧ dissolve true true true true 3=false ∧
 dissolve true true true false 2=false ∧ dissolve true true true false 3=true := by decide
def renewal (organized earlier sec51 need : Bool) :=
 if organized then earlier && sec51 else need
--@ 33417 33416 33359 33384 | 住房机构通常住房权限与更新权限分开，已有重建机构时只有早期项目且过五十一条门槛才入 | 已取得所需证书，按同一地区时间判断，未核具体转交结果
theorem oldProject :
 renewal false false false true=true ∧ renewal true false true true=false ∧
 renewal true true true true=true ∧ renewal true true false true=false := by decide
def hostProgram (units : Nat) (waiver : Bool) :=
 (decide (units ≤ 500) && !waiver, decide (units ≤ 500))
--@ 33352 33353 | 获豁免的小机构虽可不参加资本援助，仍属基本服务免收费规模；一般绩效监测并未改为可选 | 豁免已由主管部门按绩效认定并批准，排除额外服务，免收费只在实际接受服务时
theorem smallAgency :
 hostProgram 500 false=(true,true) ∧ hostProgram 500 true=(false,true) ∧
 hostProgram 501 false=(false,false) := by decide
--@ 33353 | 五个各五百套的小机构可恰好用尽一名常设人员的监管名额，第六个整批加入会超限 | 一人同时全管且无重复单元，不含临时监管，未假设机构须由同一人管理
theorem workload (k : Nat) :
 500*k ≤ 2500 ↔ k ≤ 5 := by omega
--@ 33353 | 每个援助组派两名且部门派一名组成七人顾问会，部门人选管理五年与二百套须同时达标 | 三组成员均满足本区参与机构成员身份，部门人选所管房源为私有
theorem boardSeat (units : Nat) :
 3*2+1=7 ∧ ((5≥5 ∧ units≥200) ∧ ¬(4≥5 ∧ units≥200) ↔ 200≤units) := by omega
def plan (budget capital performance : Bool) (lead : Nat) :=
 budget && capital && performance && decide (lead ≥ 45)
--@ 33352 33353 33357 | 资本援助计划涉及年度计划，但只公布资本和预算仍漏绩效改进事项，且提前四十四天不够 | 依据二十八A实际年报条款，二十六C称二十六B的年度计划为转引疑点，测试列举要件
theorem hearingAgenda :
 plan true true false 45=false ∧ plan true true true 44=false ∧
 plan true true true 45=true := by decide
--@ 33380 33352 33357 | 调查书面回应期和年报听证公告提前期同日起算时，最早听证比回应截止早十五天 | 调查用于绩效评估，假设传送、公布同日且公告足额，不认定听证须等回应
theorem independentDeadlines (d : Nat) :
 d+60 - (d+45)=15 ∧ d+45 < d+60 := by omega
def preview (requested opened identifying : Bool) := !requested || (opened && !identifying)
def contact (communities walls : Nat) (website : Bool) := communities = walls ∧ website=true
--@ 33354 15667 | 公开人员联系方式与隐去申请人身份可以并行，网上齐全不弥补一个社区中心漏贴 | 仅两个社区、墙面按不同已完整张贴社区计，公开申请系统和空缺账须应要求删除全部可识别信息
theorem distinctDisclosure :
 ¬contact 2 1 true ∧ contact 2 2 true ∧
 preview true true false = true ∧ preview true true true = false := by unfold contact;decide
def requestWaiver (notice available : Bool) := notice && !available
def waiverRecord (written reviewed metAll : Bool) := written && reviewed && metAll
--@ 33410 | 无愿意且适格人选并获通知认定只能开启豁免申请，漏见一组织仍欠发放条件 | 不推断替代任命，假定确有租客组织
theorem waiver :
 requestWaiver true false=true ∧ requestWaiver false false=false ∧
 waiverRecord true true false=false ∧ waiverRecord true true true=true := by decide
def procedural (assumption training notice hearing : Nat) :=
 training>assumption+90 ∧ notice+14≤hearing
--@ 33411 33412 | 首次履职后第九十一日才培训可能构成失职，同日发指控及通知则最早满足十四日提前期为第一百零五日 | 履职日为零，书面指控与时间地点均于第九十一日送交；正当程序与失职裁量仍独立
theorem removalHearing (h : Nat) : procedural 0 91 91 h ↔ 105 ≤ h := by
 unfold procedural;omega
def autoEnd (moved tenantSeat noLongerTenant : Bool) := moved || (tenantSeat && noLongerTenant)
--@ 33411 33412 | 换居住地自动离任不取决于培训合格或先行指控听证 | 地方任职者当日失去本地居民身份，仅检法律自动终止情形
theorem automaticRemoval :
 autoEnd true false false=true ∧ autoEnd false true true=true ∧ autoEnd false false true=false ∧ ¬procedural 0 60 91 104 := by unfold procedural;decide
def officerReview (inOffice proposed : Bool) := inOffice && proposed
def financialReview (annual : Nat) := annual > 100000
--@ 33415 33352 | 年薪十万元整不触发超过门槛的强制审查，但慢性绩效不佳机构的行政财务主管任内仍须审查拟议合同 | 仅按年报酬金额一项，假设已经任命并在任，不否定部门可选审查或对全部合约另读
theorem contractReviews :
 ¬ financialReview 100000 ∧ financialReview 100001 ∧ officerReview true true=true ∧ officerReview false true=false := by
 unfold financialReview;decide
--@ 33352 | 行政财务主管任期即使取上限，四年财务和五年资本计划的跨度仍都更长 | 比较期间而非必然届满日期，计划每年三月三十日前或当天提交
theorem planTerm (years : Nat) (h : years≤3) : years<4 ∧ years<5 := by omega
--@ 33414 | 项目适格主席按每日上限计，个人年度上限最迟到第二百五十天用完，月收入限制仍可先行约束 | 仅合格早期项目，不含报销；全年仅付主席，检指定月份与全年，收入以美元计
theorem chair (monthDays yearDays monthIncome yearIncome : Nat) :
 (50*yearDays≤12500 ∧ 100*(50*monthDays)≤2*monthIncome ∧ 100*(50*yearDays)≤2*yearIncome) ↔
 yearDays≤250 ∧ 2500*monthDays≤monthIncome ∧ 2500*yearDays≤yearIncome := by omega


def mustTake (ordered signed outstanding : Nat) :=
  ordered=1 ∧ signed=outstanding
def transferred (ordered signed outstanding : Nat) (executed : Bool) :=
 mustTake ordered signed outstanding ∧ executed=true
--@ 33400 33417 | 先项目后重建机构时，市镇已命接管且所需债权人均书面同意，未执行协议仍不能混同接管义务和原权力消灭时点 | 仅早期发起项目的强制交接分支，有两位未偿债券持有人；同意按人去重
theorem handoff :
 ¬mustTake 1 1 2 ∧ mustTake 1 2 2 ∧ ¬transferred 1 2 2 false ∧
 transferred 1 2 2 true := by unfold transferred mustTake;decide

def activation (cover rate rent : Nat) := rate * cover ≥ 100 * rent
--@ 15657 15737 15738 | 老年残障项目自行负担公用费的住户实际按25%计租，继续居住六个月起算门槛却按30%比较 | 同一月净收入和适配单元当地公平市场租金，不含最低额、舍入、超配费，六个月后另核
theorem incomeTrigger (income market : Nat) :
 (activation income 30 market ∧ standard income true < 100*market) ↔
   25*income < 100*market ∧ 100*market ≤ 30*income := by
 simp [activation,standard];omega
--@ 15657 15737 15738 | 月净收入二千元且市场月租六百元，自付公用费时实收五百并不阻止达到继续居住的观察线 | 不推断立即终止，不涉及家庭住房或代金券
theorem eligibleStill :
 standard 2000 true=50000 ∧ activation 2000 30 600 ∧ ¬activation 2000 25 600 := by
 unfold activation;decide
--@ 15657 33414 | 租户委员服务报酬若错误计入继续居住的收入，会在原收入尚缺的区间提前触发观察线 | 假设每月固定且为唯一差项，针对老年残障项目，不将定租收入直接沿用
theorem noAcceleration (base extra market : Nat) :
 (¬activation base 30 market ∧ activation (base+extra) 30 market) ↔
 30*base < 100*market ∧ 100*market-30*base ≤ 30*extra := by
 unfold activation;omega
def stale (dated checked : Nat) := dated+90 < checked
def missingIncome (absent goodCause : Bool) := absent && !goodCause
--@ 15663 15664 | 收入资料第九十日可过新鲜度门槛，其后不能使用，不自动等同未提供且无正当理由 | 未供充足资料的不利认定另触发个别会议告知义务，此处不判断已作决定
theorem freshness :
 ¬stale 4 94 ∧ stale 4 95 ∧ missingIncome false false=false ∧
 missingIncome true true=false ∧ missingIncome true false=true := by unfold stale;decide
def modification (consulted reasons cause reasonable consistent : Bool) :=
 consulted && reasons && cause && reasonable && consistent
def occupancyWaiver (consulted detailed cause benefit publicPurpose : Bool) :=
 consulted && detailed && cause && benefit && publicPurpose
--@ 15666 15743 | 筛选标准修改与居住豁免都需事前征询和正当理由，但后者还核显著效益与公益目的 | 只核明文门槛，书面件和应送副本分别假设齐备，未推断必须批准
theorem twoWaivers :
 modification true true true true true=true ∧
 occupancyWaiver true true true true false=false ∧
 modification true true true true false=false ∧
 occupancyWaiver true true true true true=true := by decide
def inGap (approvedChange : Bool) (s n : Nat) :=
 timely s n ∧ (if approvedChange then s+10<n else removalTest s n)
--@ 15666 15661 | 仅假设存在获准将移除也统一为十日的具体修改，可消除原先第九日重合 | 非已发现修改，仍需事先征询、合规审查及主管机关实际批准，不能据此修改固定底本
theorem distinctWaiver (s n : Nat) (h : n=s+9) :
 inGap false s n ∧ ¬inGap true s n := by
 simp [inGap,timely,removalTest];omega

end MA.Housing50
#print axioms MA.Housing50.crossType
#print axioms MA.Housing50.pending
#print axioms MA.Housing50.clockGap
#print axioms MA.Housing50.shifted
#print axioms MA.Housing50.offerEdge
#print axioms MA.Housing50.lists
#print axioms MA.Housing50.backdate
#print axioms MA.Housing50.withinOnly
#print axioms MA.Housing50.conference
#print axioms MA.Housing50.advance
#print axioms MA.Housing50.reviewOrder
#print axioms MA.Housing50.abstain
#print axioms MA.Housing50.denominator
#print axioms MA.Housing50.reverseDenominator
#print axioms MA.Housing50.vacancy
#print axioms MA.Housing50.equality
#print axioms MA.Housing50.pairs
#print axioms MA.Housing50.queue
#print axioms MA.Housing50.lastUnit
#print axioms MA.Housing50.separateOffers
#print axioms MA.Housing50.nested
#print axioms MA.Housing50.notThird
#print axioms MA.Housing50.noCeiling
#print axioms MA.Housing50.duration
#print axioms MA.Housing50.presumption
#print axioms MA.Housing50.authorized
#print axioms MA.Housing50.refusal
#print axioms MA.Housing50.compatibleIff
#print axioms MA.Housing50.capCollision
#print axioms MA.Housing50.concreteRent
#print axioms MA.Housing50.rounded
#print axioms MA.Housing50.minimumWindow
#print axioms MA.Housing50.boardIncome
#print axioms MA.Housing50.absences
#print axioms MA.Housing50.residentPath
#print axioms MA.Housing50.repetition
#print axioms MA.Housing50.distinctActions
#print axioms MA.Housing50.forumChoice
#print axioms MA.Housing50.limitedOrder
#print axioms MA.Housing50.separatePeople
#print axioms MA.Housing50.copiesAndLimit
#print axioms MA.Housing50.falling
#print axioms MA.Housing50.recovery
#print axioms MA.Housing50.extraApproval
#print axioms MA.Housing50.century
#print axioms MA.Housing50.leaseYears
#print axioms MA.Housing50.parallel
#print axioms MA.Housing50.forty
#print axioms MA.Housing50.preferenceChange
#print axioms MA.Housing50.funds
#print axioms MA.Housing50.design
#print axioms MA.Housing50.localVote
#print axioms MA.Housing50.excludedFunds
#print axioms MA.Housing50.pooling
#print axioms MA.Housing50.dwellingCount
#print axioms MA.Housing50.purchaseNotLease
#print axioms MA.Housing50.egressThreshold
#print axioms MA.Housing50.property
#print axioms MA.Housing50.oldProject
#print axioms MA.Housing50.smallAgency
#print axioms MA.Housing50.workload
#print axioms MA.Housing50.boardSeat
#print axioms MA.Housing50.hearingAgenda
#print axioms MA.Housing50.independentDeadlines
#print axioms MA.Housing50.distinctDisclosure
#print axioms MA.Housing50.waiver
#print axioms MA.Housing50.removalHearing
#print axioms MA.Housing50.automaticRemoval
#print axioms MA.Housing50.contractReviews
#print axioms MA.Housing50.planTerm
#print axioms MA.Housing50.chair
#print axioms MA.Housing50.handoff
#print axioms MA.Housing50.incomeTrigger
#print axioms MA.Housing50.eligibleStill
#print axioms MA.Housing50.noAcceleration
#print axioms MA.Housing50.freshness
#print axioms MA.Housing50.twoWaivers
#print axioms MA.Housing50.distinctWaiver
