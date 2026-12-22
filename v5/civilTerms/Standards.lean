import Std
namespace MA.PublicStandards
def domestic (agency pursuant madeHere : Bool) := !(agency || pursuant) || madeHere
def fly (permits both : Bool) := !permits || both
--@ 18586 | 天气不许可时不触发每日升旗要求，但机关采购的旗帜仍须在美国制造 | 州或美国国旗，仅检产地与天气条件，不评尺寸
theorem flags : fly false false ∧ ¬fly true false ∧ ¬domestic true false false ∧
 ¬domestic false true false := by decide
def prosecutor (full direct indirect : Bool) := full && !direct && !indirect
--@ 18919 | 普通办公时段全职履责仍不能兼容间接私人执业 | 假定已构成条文所称执业，不论报酬
theorem duties : prosecutor true false false ∧ ¬prosecutor true false true ∧
 ¬prosecutor true true false := by decide
def payLimit (salary chief : Nat) := decide (10*salary≤9*chief)
--@ 18999 | 监察长年度薪资按首席大法官的九成封顶，基准为十的倍数时九成以上一个计价单位即越界 | 同期同币种整数计价，未断言实际薪资
theorem salary (u : Nat) : payLimit (9*u) (10*u) ∧ ¬payLimit (9*u+1) (10*u) :=
 by simp [payLimit];omega
def hearing (lawyer placedUnder31 : Bool) := lawyer && !placedUnder31
--@ 19428 | 听证官的律师条件与不受第31章约束是两个条件，单独满足一项不够 | 模拟职位状态，不将法定排除解释为任前资格
theorem officer : hearing true false ∧ ¬hearing false false ∧ ¬hearing true true := by decide
def refuse (items : Nat) (known constructive reuse recycle hazardous segregated : Bool) :=
 decide (0<items) && (known || constructive) && !(reuse || recycle || hazardous || segregated)
--@ 20024 | 存在一件含汞产品且应知时通常须拒绝收运，但回收目的或确保不混入的管理方式会排除此义务 | 合格专门处理方式和应知均为输入，未推断排除后必须收运
theorem mercury : refuse 1 false true false false false false ∧
 ¬refuse 1 false true false true false false ∧ ¬refuse 1 true false false false false true := by decide
def goalDue (planYear month day : Nat) := decide (0 < planYear ∧ planYear % 3 = 0 ∧
 (month < 3 ∨ (month=3 ∧ day≤1)))
--@ 20096 | 计划第三年3月1日为后续计划设定目标仍及时，3月2日超过该时间点 | 已批准计划，序号从一开始，有效日历日期，假定没有特别顺延
theorem carbon : goalDue 3 3 1 ∧ ¬goalDue 3 3 2 ∧ ¬goalDue 2 3 1 := by decide
def database (willful authorized partOrWhole : Bool) :=
 willful && !authorized && partOrWhole
--@ 20242 | 未经授权故意获取数据库中记录的一部分即可进入本款，获得适当授权或欠缺故意会阻断 | 仅法律条件，获取事实外给，未定罪量刑
theorem recordPart : database true false true ∧ ¬database true true true ∧
 ¬database false false true := by decide
def bondLost (comptroller knowing conviction : Bool) :=
 comptroller && knowing && conviction
--@ 21651 | 同为知情违规且已定罪，额外丧失担保只明确指向审计长，普通员工不由此产生该后果 | 已认定相关违规，不讨论员工其他罚则
theorem forfeiture : bondLost true true true ∧ ¬bondLost false true true ∧
 ¬bondLost true true false := by decide
def portrait (servedAfter consent : Bool) (cost appropriation : Nat) :=
 servedAfter && consent && decide (cost ≤ appropriation)
--@ 21779 | 截止日之后任职且获州长委员会同意的肖像采购仍不可超拨款 | 任职界点为1900年5月4日，委员会建议与同意合并为一输入，悬挂另核
theorem picture (n : Nat) : portrait true true n n ∧ ¬portrait true true (n+1) n ∧
 ¬portrait false true n n := by simp [portrait]
def fiscal (specific : Option Nat) (ordinary : Nat) := specific.getD ordinary
--@ 21860 | 州议会拨款默认按财政年度，拨款中明文规定其他期限时改用该期限 | 仅比较月份数，授权有效性外给
theorem special : fiscal none 12 = 12 ∧ fiscal (some 18) 12 = 18 := by decide
def taxCredit (withheld remitted : Bool) (amount : Nat) :=
 if withheld && remitted then amount else 0
--@ 23340 | 雇主扣缴并依法上交的金额抵作所得税付款，单独扣下尚不能由本条推出该结果 | 只算本条路径，不否认其他纳税人救济
theorem paid (x : Nat) : taxCredit true true x=x ∧ taxCredit true false x=0 := by simp [taxCredit]
def rehab (year : Nat) (net certified abandoned : Bool) (cost : Nat) :=
 if decide (2019 < year) && net && certified && abandoned then some cost else none
--@ 23617 | 按自然纳税年，2020年认证项目废弃建筑翻新费1000美元可得100美元可选扣除，2019年元旦开始的期间不属该版本 | 起算日严格晚于2019年1月1日，按十分之一美元输出，需以净所得计征
theorem building : rehab 2020 true true true 1000 = some (10*100) ∧
 rehab 2019 true true true 1000 = none ∧ rehab 2020 true false true 1000 = none := by decide
def grossExcise (gross : Nat) := 57*gross
--@ 23678 | 按毛收入0.57%计算，基数每增加一万美元税额增加57美元 | 税额单位为万分之一美元，纳税人范围和实际舍入外给
theorem receipts (r : Nat) : grossExcise (r+10000) = grossExcise r + 57*10000 :=
 by unfold grossExcise;omega
def fraudStamp (fraud cancelled : Bool) (amount : Nat) :=
 fraud && !cancelled && decide (200 ≤ amount ∧ amount ≤ 500)
--@ 23792 | 欺诈使用且未有效注销时罚款200和500美元均在区间，199与501不在 | 本条规定的印花和依法注销状态均为输入
theorem stamp : fraudStamp true false 200 ∧ fraudStamp true false 500 ∧
 ¬fraudStamp true false 199 ∧ ¬fraudStamp true false 501 ∧ ¬fraudStamp true true 200 := by decide
def vendor (absorb skipCharge refund : Bool) (offenses : Nat) :=
 if absorb || skipCharge || refund then some (100*offenses) else none
--@ 23885 | 向顾客宣称承担税款、免加税或事后退税任一项均可落入禁令，两次已认定违法合计上限200美元 | 不自动把同次宣传多种说法计作数次，次数外给
theorem adverts : vendor true false false 2 = some 200 ∧ vendor false false true 1 = some 100 ∧
 vendor true true true 1 = some 100 := by decide
def licenseNeeded (solicits trustee officer director salaried : Bool) :=
 solicits && !(trustee || officer || director || salaried)
--@ 24925 | 团体自保招募中，符合领薪员工例外者免本项代理牌照门槛，仅无薪且非其他列举身份者不能援用该例外 | 限团体或其管理人的相关身份，未评第175章其他要求
theorem solicitor : licenseNeeded true false false false false ∧
 ¬licenseNeeded true false false false true ∧ ¬licenseNeeded true true false false false := by decide
def indexPrice (printing paper binding price : Nat) := decide (printing+paper+binding≤price)
--@ 24449 | 县费印制的索引副本售价最低为印刷纸张装订三项之和，只覆盖前两项恰在装订费大于零时不足 | 已获授权，按单份同单位计成本
theorem binding (a b c : Nat) : ¬indexPrice a b c (a+b) ↔ 0<c := by simp [indexPrice]
def diligence (shortfall foundationUnmet : Bool) := shortfall && foundationUnmet
--@ 26814 | 教育拨款少于法定额且基础援助未满足时触发优先问题，拨款恰足不触发本款短缺条件 | 数额由第2及3条给定，不推算分配次序以外的结果
theorem schools : diligence (decide (99<100)) true ∧ ¬diligence (decide (100<100)) true := by decide
def highway (towns : Nat) (jointAgreement : Bool) :=
 (decide (2≤towns),decide (2≤towns) && jointAgreement)
--@ 27719 | 公路跨两个镇即可进入共同拨款路径，实际支出仍需约定人员和方式 | 假设用途合格，第二项仅检共同支出安排
theorem twoTowns : highway 2 false = (true,false) ∧ highway 2 true = (true,true) ∧
 highway 1 true = (false,false) := by decide
def bells (horse way : Bool) (attached : Nat) := horse && way && decide (attached < 3)
--@ 27830 | 道路马拉雪橇的三铃门槛只数挽具所附，少一个触发禁止 | 限该条列举雪橇，不评价其他交通规则
theorem sleigh (n : Nat) : (bells true true n ∧ ¬bells true true (n+1)) ↔ n=2 :=
 by simp [bells];omega
def service (inControl alcohol refusal : Bool) :=
 (inControl && alcohol,if inControl && (alcohol || refusal) then 24 else 0)
--@ 28293 | 商用车控制人拒测而未输入体内有酒精时，仍可触发24小时停运而未由第一款证明含酒精操作 | 驾驶或实际控制均纳入，拒测有效性外给
theorem outOfService : service true false true = (false,24) ∧ service true true false = (true,24) ∧
 service true false false = (false,0) := by decide
def amendment (states votes elapsed : Nat) := decide (states>0 ∧ votes=states ∧ 30≤elapsed)
--@ 29079 | 参与州少一票即不满足全体背书；最后一票后第30日才达到生效时间 | 假设提案已依决议形式提交、计票唯一，日数从最后背书起
theorem allStates : amendment 4 4 30 ∧ ¬amendment 4 3 31 ∧ ¬amendment 4 4 29 := by decide
end MA.PublicStandards
#print axioms MA.PublicStandards.flags
#print axioms MA.PublicStandards.duties
#print axioms MA.PublicStandards.salary
#print axioms MA.PublicStandards.officer
#print axioms MA.PublicStandards.mercury
#print axioms MA.PublicStandards.carbon
#print axioms MA.PublicStandards.recordPart
#print axioms MA.PublicStandards.forfeiture
#print axioms MA.PublicStandards.picture
#print axioms MA.PublicStandards.special
#print axioms MA.PublicStandards.paid
#print axioms MA.PublicStandards.building
#print axioms MA.PublicStandards.receipts
#print axioms MA.PublicStandards.stamp
#print axioms MA.PublicStandards.adverts
#print axioms MA.PublicStandards.solicitor
#print axioms MA.PublicStandards.binding
#print axioms MA.PublicStandards.schools
#print axioms MA.PublicStandards.twoTowns
#print axioms MA.PublicStandards.sleigh
#print axioms MA.PublicStandards.outOfService
#print axioms MA.PublicStandards.allStates
