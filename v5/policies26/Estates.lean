import Std
namespace Policies26
def auction (monthsUnpaid noticeDays : Nat) (properDemand statutoryNotice : Bool) :=
 (properDemand || statutoryNotice) && decide (monthsUnpaid ≥ 6 ∧ noticeDays ≥ 30)
abbrev redemptionAtYear (price paid : Nat) := 100*paid = 112*price
--@ 39766 39767|六个月未付不替代拍卖前30日公告；满一年赎回按年息12%算，不能只返原价|按需求或依法公告之一已成立，赎回仅测试金额，假定仍在期限
theorem saleAndRedemption (p : Nat) (h : p>0) :
 ¬auction 6 29 true false ∧ auction 6 30 false true ∧ ¬redemptionAtYear p p := by
 simp [auction,redemptionAtYear]
 omega

def donorChange (post20090630 consentRecorded charitable : Bool) :=
 post20090630 && consentRecorded && charitable
def agAlternative (courtAuthorized underCourtCap otherAllowed : Bool) :=
 courtAuthorized && (underCourtCap || otherAllowed)
--@ 39869 39871|2009年6月30日既存基金从当日起的调整，捐赠人书面同意不允许非慈善用途；小额也不自行授权总检察长代批|记录不只纸本；法院代批路径仅指b与c适格申请，须有最高司法法院规则或命令
theorem limitedModification :
 ¬donorChange true true false ∧ ¬agAlternative false true false ∧ agAlternative true false true := by decide

def forfeitureGate (filedByJune1 noticeGiven : Bool) (elapsed : Nat) (filedWithin30 : Bool) :=
 !filedByJune1 && noticeGiven && decide (elapsed>30) && !filedWithin30
def releaseConditions (paidInterestCosts filed : Bool) := paidInterestCosts && filed
--@ 39877 39879|未在六月一日前含当日提交不立即触发罚没，须查违约通知；禁令条件需清偿含息费且补报|合格邮寄通知，未算罚没起算争议；禁令本身属裁量
theorem defaultAndRelease :
 ¬forfeitureGate false false 45 false ∧ forfeitureGate false true 31 false ∧
 ¬releaseConditions true false ∧ ¬releaseConditions false true := by decide
abbrev forfeitureRange (days dollars : Nat) := 5*days ≤ dollars ∧ dollars ≤ 10*days
--@ 39879|给定应计日数，两个期间均逐日合限则总额满足合并界，反向不成立|金额为美元，期间无重叠
theorem sumRange (n m a b : Nat) (ha : forfeitureRange n a) (hb : forfeitureRange m b) :
 forfeitureRange (n+m) (a+b) ∧ (forfeitureRange 2 (4+11) ∧ ¬forfeitureRange 1 4) := by
 unfold forfeitureRange at *
 omega

/-- Votes in ownership basis points, not head counts. -/
inductive Assessment where
 | unresolved | consentingOnly | commonPermitted
 deriving DecidableEq
def improvements (support : Nat) :=
 if support ≥ 7500 then Assessment.commonPermitted else
 if support ≥ 5000 then .consentingOnly else .unresolved
def purchasePetition (support cost value : Nat) (dissent : Bool) :=
 decide (improvements support = .commonPermitted ∧ 10*cost > value) && dissent
def removeCondo (support bylaw : Nat) (recorded lienConsents : Bool) :=
 decide (support ≥ max 7500 bylaw) && recorded && lienConsents
--@ 39976 39986|四人中三人合计仅60%共有权益时改善费用仍由同意者独负，按人头会错放共同负担|三人各20%，反对者40%；档位取共同权益基点，不授予自动征收
theorem notHeadcount :
 improvements (2000+2000+2000) = .consentingOnly ∧ improvements (3*10000/4) = .commonPermitted := by decide
--@ 39976 39986|恰75%支持时异议业主收购申请仍要求成本严格超过现值十分之一|仅申请资格，法院通知及核准市价另核
theorem strictCost (x : Nat) :
 ¬purchasePetition 7500 x (10*x) true ∧ purchasePetition 7500 (x+1) (10*x) true := by
 simp [purchasePetition,improvements]
--@ 39976 39986 39987|共同改善门槛不保证退出公寓制度合格，章程更高线及受影响留置权人记录同意是独立门槛|登记文件有效，未判退出后组织命运
theorem exitStricter :
 improvements 7500 = .commonPermitted ∧ ¬removeCondo 7500 8000 true true ∧ ¬removeCondo 10000 7500 true false := by decide

def titleCovered (priorLinked institutionalWithin3 federalNamed : Bool) := priorLinked || institutionalWithin3 || federalNamed
def initialEvictionBar (justCause bindingThirdSale : Bool) := !(justCause || bindingThirdSale)
def justCauseReady (groupA postedDelivered hearingDisclosure : Bool) (elapsed : Nat) :=
 postedDelivered && hearingDisclosure && (!groupA || decide (elapsed ≥ 30))
--@ 40333 40334 40335 40336|同为正当理由，欠租组与滋扰组在通知送达后首三十日的等待门槛不同|已属法定主体与租客、各项具体条件满足、无第三人出售，限3和4条等待及书面披露
theorem unequalWait (d : Nat) :
 justCauseReady false true true d ∧ ¬justCauseReady true true true d ↔ d < 30 := by
 simp [justCauseReady]
--@ 40333 40334 40335 40336|先前持押关联路径独立于机构三年条件，正当理由虽过第2条仍不得略去听证权披露|假设持有产权的法定实体；出售路径另计，三年为取得或持有事实
theorem notSufficient (d : Nat) :
 titleCovered true false false ∧ ¬initialEvictionBar true false ∧ ¬justCauseReady false true false d := by
 simp [titleCovered,initialEvictionBar,justCauseReady]
def outcomes (illegalEvictions : Nat) (attemptedUnlawful : Bool) :=
 (5000*illegalEvictions,attemptedUnlawful)
--@ 40333 40338|每起违法驱逐分别计五千最低额，抗辩另看违法企图|数量输入用含推定驱逐的法定广义行为，不假定企图必在其外
theorem additive (n : Nat) (a : Bool) :
 (outcomes (n+1) a).1 = (outcomes n a).1 + 5000 ∧ (outcomes n a).2 = a := by
 simp [outcomes,Nat.mul_add]

abbrev securities (maxIssuer aggregate days : Nat) (demand actualProbateNotice : Bool) :=
 maxIssuer ≤ 750 ∧ aggregate ≤ 2100 ∧ days ≥ 30 ∧ demand = false ∧ actualProbateNotice = false
def parentRoute (issuerSatisfiedNoSpouse issuerSatisfiedNoAdultChild : Bool) :=
 issuerSatisfiedNoSpouse && issuerSatisfiedNoAdultChild
--@ 40759|遗产证券逐发行人750与累计2100双重上限独立；父母路径另需发行人确信无配偶和成年子女|三发行人示例，已满30日无指定人书面要求或实际遗产程序通知，转名属裁量
theorem twoCaps :
 ¬securities 751 (751+600+600) 30 false false ∧
 ¬securities 750 (750+750+750) 30 false false ∧
 securities 750 (750+750+600) 30 false false ∧ ¬parentRoute true false := by decide

def preference (insolvent inWindow largerSameClass : Bool) := insolvent && inWindow && largerSameClass
def voidable (pref beneficiaryCause agentCause : Bool) := pref && (beneficiaryCause || agentCause)
def allowanceBar (canAvoid surrendered : Bool) := canAvoid && !surrendered
--@ 40761 40762 40765|四月内资不抵债时同级优待成立未必可撤销，有代理人合理认知即可改变撤销与未交还时的债权障碍|仅判决路径，同一时点；不推可撤销即当然无效，不推解除障碍即认可
theorem preferWithoutCause :
 preference true true true ∧ ¬voidable (preference true true true) false false ∧
 allowanceBar (voidable true false true) false ∧ ¬allowanceBar (voidable true false true) true := by decide
def afterOffset (recovery unpaid : Nat) (good unsecured estateProperty : Bool) :=
 if good && unsecured && estateProperty then recovery-unpaid else recovery
--@ 40762 40763|后续善意无担保且财产入遗产时，选择全额可抵范围内抵销能消尽追偿当且仅当新授信未偿额至少等于追偿|假定已有可追回金额，取法定允许抵销，不产生倒付
theorem exhaustion (r u : Nat) : afterOffset r u true true true = 0 ↔ r ≤ u := by simp [afterOffset];omega

abbrev citizenShare (localPaid allDebts localDebt worldwide : Nat) :=
 localPaid*allDebts ≥ localDebt*worldwide
abbrev outsiderCap (otherPaid allDebts otherDebt worldwide : Nat) :=
 otherPaid*allDebts ≤ otherDebt*worldwide
--@ 40769 40770 40771|总债一百、全球可分五十、本州及外地债分别四十六十时，本地资产先同比支付仍可能违反本州公民顺位|本州可用30，先尝试12与18，正确局部顺位示例20与10；最终全球平等另核
theorem localProration :
 12*60 = (18*40:Nat) ∧ ¬citizenShare 12 100 40 50 ∧
 citizenShare 20 100 40 50 ∧ outsiderCap 10 100 60 50 := by decide

def absenteeNotice (returnAfter townPosts : Nat) (threeWeeks parcels mailed registered : Bool) :=
 decide (30 ≤ returnAfter ∧ returnAfter ≤ 60 ∧ townPosts ≥ 2) && threeWeeks && parcels && mailed && registered
--@ 40779|失踪人财产公告即使命令在镇内显著处张贴足两处也不替代逐地块张贴|有州内土地，另须连续三周登报、邮寄、涉地登记及30至60日回期
theorem parcel (places : Nat) :
 ¬absenteeNotice 45 places true false true true := by simp [absenteeNotice]

def trustForm (implied signed : Bool) := implied || signed
def notice (actual signed properRecording earlier : Bool) := actual || (signed && properRecording && earlier)
def protectedBuyer (valuable aware : Bool) := valuable && !aware
--@ 40921 40924 40929|法律默示信托免签字条件却不能对抗无通知有偿买受人，明示信托适格先登记可改变通知项|仅列举通知来源，登记含合规证明与属地，不裁判最终权属
theorem recording :
 trustForm true false ∧ protectedBuyer true (notice false false false false) ∧
 ¬protectedBuyer true (notice false true true true) ∧ protectedBuyer true (notice false true true false) := by decide

def jointEntry (permitted consentA consentB : Bool) := permitted && consentA && consentB
def exitRequest (a b : Bool) := a || b
--@ 40940 40942|共同信托基金投资时两名共同受托人都须书面同意，投资后任一人书面请求即要求退出|有资格且合法持有，permitted含设立文件或裁判未禁止
theorem asymmetricConsent : ¬jointEntry true true false ∧ jointEntry true true true ∧ exitRequest true false := by decide
def trustAccount (interestedWritten courtOrder : Bool) := (true,interestedWritten,courtOrder)
--@ 40943|利害关系人书面请求触发免费提供账目及独立审计报告，不自行触发向法院申请认可义务|三项分别为年度独立审计、免费提供、强制申请；自愿申请仍可
theorem noCourtOrder : trustAccount true false = (true,true,false) ∧ trustAccount false true = (true,false,true) := by decide
end Policies26
#print axioms Policies26.saleAndRedemption
#print axioms Policies26.limitedModification
#print axioms Policies26.defaultAndRelease
#print axioms Policies26.sumRange
#print axioms Policies26.notHeadcount
#print axioms Policies26.strictCost
#print axioms Policies26.exitStricter
#print axioms Policies26.unequalWait
#print axioms Policies26.notSufficient
#print axioms Policies26.additive
#print axioms Policies26.twoCaps
#print axioms Policies26.preferWithoutCause
#print axioms Policies26.exhaustion
#print axioms Policies26.localProration
#print axioms Policies26.parcel
#print axioms Policies26.recording
#print axioms Policies26.asymmetricConsent
#print axioms Policies26.noCourtOrder
