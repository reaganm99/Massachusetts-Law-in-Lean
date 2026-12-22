import Std
namespace MAOperations
def chargeSearch (minutes : Nat) (costRelated : Bool) := decide (minutes ≥ 60) && costRelated
-- @ 17849|检索不足一小时即使成本合理也不收费，满一小时仍须成本相关|仅检索费，非复制费
theorem shortSearch : ¬chargeSearch 59 true ∧ ¬chargeSearch 60 false ∧ chargeSearch 60 true := by decide
inductive Withdrawal where
 | coordinator | administrator
 deriving DecidableEq
def hardship (cents : Nat) : Option Withdrawal :=
 if cents < 350000 then some .coordinator else if cents > 350000 then some .administrator else none
-- @ 17880|紧急困难提款恰3500美元时两种明文审批路径均未指明|已证明不可预见紧急情况，留空而非禁止
theorem missingAuthority (n : Nat) : hardship n = none ↔ n = 350000 := by
  unfold hardship
  split
  · simp;omega
  · split
    · simp;omega
    · simp;omega
def abandoned (late : Nat) (extended rejected registered : Bool) (business : Nat) :=
 (decide (late>30) && !extended, rejected && !(registered && decide (business ≤ 5)))
-- @ 17885|迟交无延期可被拒不等于已拒，实际拒绝后另须五工作日内挂号通知|前项仅迟交事由，后项为通知缺陷
theorem rejected : abandoned 31 false false false 6 = (true,false) ∧ abandoned 31 false true true 6 = (true,true) ∧ abandoned 31 true false false 0 = (false,false) := by decide
def estate (cents : Nat) (standard acceptedSubstitute : Bool) := standard || (decide (cents < 70000) && acceptedSubstitute)
-- @ 17897|遗产申领恰700美元不能依小额替代文件路径|签署有权，副财长对适当替代材料有裁量
theorem exactDollars : estate 69999 false true ∧ ¬estate 70000 false true ∧ ¬estate 69999 false false := by decide
def employer (nonprofit organizedHere doingBusiness documents governmental : Bool) (atSigning : Nat) :=
 nonprofit && organizedHere && doingBusiness && documents && !governmental && decide (atSigning ≤ 100)
-- @ 17907|非营利参加计划以协议签妥时百人上限为准，政府雇主另排除|非营利标志含501(c)要件，文件含合规承诺
theorem employerCount : employer true true true true false 100 ∧ ¬employer true true true true false 101 ∧ ¬employer true true true true true 50 := by decide
abbrev wwii (domicile start finish : Nat) (honorable : Bool) :=
 domicile ≥ 6 ∧ start ≤ finish ∧ start ≤ 19470725 ∧ finish ≥ 19400916 ∧ honorable = true
-- @ 17912|二战奖励服役与法定期交叠仅最后一日可过时间项，入伍前仍需连续六月州住所|有效年月日编码，单段现役，退役品格和证明另核
theorem oneDay : wwii 6 19470725 19470725 true ∧ ¬wwii 5 19470725 19470725 true ∧ ¬wwii 6 19470726 19470727 true := by decide
def highFrequency (claims : List Nat) := (claims.filter (· ≥ 1000)).length ≥ 20
-- @ 17922|365日内20次申领总额两万不能替代逐笔千元的二十次计数|同一人同一窗口，美元整数
theorem prizeDistribution :
 (999 :: 1001 :: List.replicate 18 1000).sum = (20000 : Nat) ∧
 ¬highFrequency (999 :: 1001 :: List.replicate 18 1000) ∧ highFrequency (List.replicate 20 1000) := by
  unfold highFrequency
  decide
def charityLocation (listed charitySale organizationAddress residential : Bool) :=
 listed || (charitySale && organizationAddress && !residential)
-- @ 17987|非住宅组织地址可另作慈善票销售地，但不能据此扩大Beano场地|仅4a，未考虑另获特别书面准许
theorem offsite : charityLocation false true true false ∧ ¬charityLocation false false true false ∧ ¬charityLocation false true true true := by decide
def memberCharge (months : Nat) (present qualifiedDelegate : Bool) := decide (months ≥ 24) && (present || qualifiedDelegate)
-- @ 17995|合格代理持续在场不替代负责人两年良好会籍|只测两项，不转移监督和财务职责
theorem delegation : ¬memberCharge 23 false true ∧ memberCharge 24 false true := by decide
abbrev artsAdmin (allocation spentFromState : Nat) := 20*spentFromState ≤ allocation
-- @ 18002|州拨款行政开支恰5%时另用利息或当地筹款可令总额超过5%|仅该比例，非成员酬劳
theorem outsideBudget (n x : Nat) (h : x>0) : artsAdmin (20*n) n ∧ 20*(n+x)>20*n := by unfold artsAdmin;omega
abbrev auditHearing (receipt opened closed decided : Nat) :=
 receipt ≤ opened ∧ opened ≤ receipt+30 ∧ opened ≤ closed ∧ closed ≤ decided ∧ decided ≤ closed+30
-- @ 18013|收上诉起30日内开听证且结束后30日内裁定不蕴含收件起60日内裁定|未给听证长度额外上限，仅本款
theorem separateClocks (d : Nat) : auditHearing d (d+30) (d+31) (d+61) ∧ d+61>d+60 := by unfold auditHearing;omega
def goodFaithExclusion (goodFaith lawfulPurpose unauthorizedUse furtherDisclosure : Bool) :=
 goodFaith && lawfulPurpose && !unauthorizedUse && !furtherDisclosure
-- @ 18016|善意合法目的取得资料后又发生未经授权披露，不能再依善意排除|只核例外，其他构成特别是重大风险另审
theorem disclosureException : goodFaithExclusion true true false false ∧ ¬goodFaithExclusion true true false true := by decide
def floorThreshold (old decline : Nat) := max 500000 (old-decline)
-- @ 18021|物价指数下降时民营化门槛至多跌到法定五十万，达到该下限的精确条件|下降额已依主管计算，不自行推舍入
theorem statutoryFloor (prior loss : Nat) : floorThreshold prior loss = 500000 ↔ prior ≤ 500000+loss := by unfold floorThreshold;omega
def filingMinute (date nextBusiness : Nat) (special closed : Bool) :=
 (if closed && !special then nextBusiness else date)*1440+1439
-- @ 18025|周末或法定假日普通电子申报可顺延，18A和18F仍须原日23时59分前提交|向主任电子提交，时间坐标为法定日及分钟
theorem holiday (d next : Nat) (h : next>d) : filingMinute d next true true < filingMinute d next false true := by simp [filingMinute];omega
def people (onlyIndividuals declaration : Bool) (largestAnnual indexedCap months candidates : Nat) :=
 onlyIndividuals && declaration && decide (largestAnnual ≤ indexedCap ∧ months ≥ 6 ∧ candidates ≥ 5)
-- @ 18051|人民委员会即使每人年累计低于调整上限，未向至少五名候选人捐款仍不足|排除候选人、党和公投委员会，上限按年度外置
theorem breadth (cap : Nat) : ¬people true true cap cap 6 4 ∧ people true true cap cap 6 5 := by simp [people]
abbrev modifySummons (issued filed : Nat) (detailed : Bool) :=
 issued ≤ filed ∧ filed ≤ issued+5 ∧ detailed = true
-- @ 18075|申请变更传唤的五自然日从签发而非收件起算，迟收可使收后第五日提交超期|仅明文申请期限，不推裁量结果
theorem issueDate (sent received : Nat) (h : sent < received) : ¬modifySummons sent (received+5) true := by unfold modifySummons;omega
abbrev literalLimit (previous current : Nat) := current ≤ 250 ∨ previous+current ≤ 250
abbrev cumulative (previous current : Nat) := previous+current ≤ 250
-- @ 18084 18086|4.03限额孤立读成析取会放过累计超额；4.05申报还要列同个人本周期累计上限|金额指申报为合格的部分，其他资格与候选人组另计
theorem cumulativeGap (p c : Nat) : literalLimit p c ∧ ¬cumulative p c ↔ c ≤ 250 ∧ p+c>250 := by unfold literalLimit cumulative;omega
def extend (appellant same applicant : Bool) := appellant && (same || applicant)
-- @ 18100|上诉审查超30日延长，申请人与上诉人不同才须另有申请人书面同意|延长仍酌定
theorem identityConsent : extend true true false ∧ ¬extend true false false ∧ extend true false true := by decide
def restoration (signed total firstLead posted : Nat) (successive : Bool) :=
 decide (2*signed ≥ total ∧ firstLead ≥ 14 ∧ posted ≥ 14) && successive
-- @ 18104|地块半数签名及连续两周登报不能补足公告张贴不足十四日|按最新税单地块非人头，首次登报亦须提前14日
theorem noticeChannels : ¬restoration 5 10 14 13 true ∧ restoration 5 10 14 14 true := by decide
abbrev exemptSign (realEstate : Bool) (sqIn : Nat) := sqIn ≤ if realEstate then 432 else 144
-- @ 18107|大于一且不超过三平方英尺时房地产牌与职业牌的免办范围不同|平方英寸，两类型互斥
theorem signs (n : Nat) : exemptSign true n ∧ ¬exemptSign false n ↔ 144 < n ∧ n ≤ 432 := by simp [exemptSign,and_comm]
abbrev dailySentence (dayOne dayTwo : Nat) := 100 ≤ dayOne ∧ dayOne ≤ 500 ∧ 100 ≤ dayTwo ∧ dayTwo ≤ 500
-- @ 18112|连续两日分别判罚时总额在200到1000内不保证每项均合规|假设均判金钱刑，非强制罚款，不涉藐视法庭
theorem separateOffenses : dailySentence 100 500 ∧ ¬dailySentence 99 501 ∧ 100+500 = (99+501:Nat) := by decide
abbrev emergencyLoan (actual reasonable filed : Nat) := filed ≤ min actual reasonable + 20
-- @ 18117|县市申请紧急借款最晚日由实知和应知两者较早者决定|申请不早于知情，不推准予
theorem bothDeadlines (a r f : Nat) : emergencyLoan a r f ↔ f ≤ a+20 ∧ f ≤ r+20 := by unfold emergencyLoan;omega
def limitedReview (guarantee : Nat) (delegatedByRiskOrThreshold : Bool) :=
 delegatedByRiskOrThreshold || decide (guarantee ≤ 1000000)
-- @ 18126|担保额超过百万仍可依符合条件的无须另批授权走2.06审查，否则回2.05|只限合格通道债衍生品，授权基于风险或金额标准
theorem fallback (n : Nat) (h : n>1000000) : limitedReview n true ∧ ¬limitedReview n false ∧ limitedReview 1000000 false := by simp [limitedReview];omega
end MAOperations
#print axioms MAOperations.shortSearch
#print axioms MAOperations.missingAuthority
#print axioms MAOperations.rejected
#print axioms MAOperations.exactDollars
#print axioms MAOperations.employerCount
#print axioms MAOperations.oneDay
#print axioms MAOperations.prizeDistribution
#print axioms MAOperations.offsite
#print axioms MAOperations.delegation
#print axioms MAOperations.outsideBudget
#print axioms MAOperations.separateClocks
#print axioms MAOperations.disclosureException
#print axioms MAOperations.statutoryFloor
#print axioms MAOperations.holiday
#print axioms MAOperations.breadth
#print axioms MAOperations.issueDate
#print axioms MAOperations.cumulativeGap
#print axioms MAOperations.identityConsent
#print axioms MAOperations.noticeChannels
#print axioms MAOperations.signs
#print axioms MAOperations.separateOffenses
#print axioms MAOperations.bothDeadlines
#print axioms MAOperations.fallback
