import Std
namespace Civic27
/-- Both income standards already expressed for that family. -/
def cleanPriority (income poverty localStandard : Nat) (partnerships pathway : Bool) :=
 decide (income ≤ 3*poverty ∨ income ≤ localStandard) && partnerships && pathway
--@ 20539|脱贫培训资助优先条件中适用本地自足线与三倍贫困线取较高者，仍要求公私及非营利合作和职业路径|固定家庭，地方标准已计家庭规模等；地域多元及最终授资另判
theorem alternativeIncome (i p l : Nat) (partnership career : Bool) :
 cleanPriority i p l partnership career ↔
 i ≤ max (3*p) l ∧ partnership = true ∧ career = true := by
 simp [cleanPriority,and_assoc]
 omega
--@ 20539|两条收入线不同时同时要求达标一定会错失至少一个本可优先的整数收入水平|适格申请人且非收入条件具备
theorem lostPriority (p l : Nat) (h : 3*p ≠ l) :
 ∃ i, cleanPriority i p l true true ∧ ¬(i ≤ 3*p ∧ i ≤ l) := by
 refine ⟨max (3*p) l,?_⟩
 rw [alternativeIncome]
 simp
 omega

/-- Exact percentages scaled by 100. Taxes and horse-fund assessment are separate. -/
def gamingTax (catTwo : Bool) (gross : Nat) := if catTwo then gross*40 else gross*25
def racing (catTwo : Bool) (gross : Nat) := if catTwo then gross*9 else 0
--@ 20606|两类牌照同额日毛收入下总负担相差24个百分点，第二类中9点为专项评估款|分母100，次日汇缴条款只明说税，未自动扩展到评估款
theorem catTwoDelta (gross : Nat) :
 gamingTax true gross + racing true gross = gamingTax false gross + racing false gross + 24*gross := by
 simp [gamingTax,racing];omega
def prizeTriggers (unclaimed : Bool) (months age : Nat) :=
 (unclaimed && decide (months<12),decide (age<21))
--@ 20604 20605|未认领且权利人不足21岁时保留与汇交两条文字触发可并存|按比赛后完整月，未解释优先顺序或何时汇交，非已证冲突
theorem overlappingPrize (u : Bool) (m a : Nat) :
 prizeTriggers u m a = (true,true) ↔ u = true ∧ m < 12 ∧ a < 21 := by
 simp [prizeTriggers,and_assoc]

abbrev sportsShares (gross general workforce localAid youth health : Nat) :=
 1000*general = 450*gross ∧ 1000*workforce = 175*gross ∧ 1000*localAid = 275*gross ∧
 1000*youth = 10*gross ∧ 1000*health = 90*gross
--@ 20648|体育博彩基金五路按法定比例不舍入分配，最小货币单位总额必须且只需为200的倍数|仅分析整数精确分配可行性，未断言实际付款不得舍入
theorem integrality (gross : Nat) :
 (∃ g w l y h, sportsShares gross g w l y h) ↔ 200 ∣ gross := by
 constructor
 · rintro ⟨g,w,l,y,h,amounts⟩
   unfold sportsShares at amounts
   omega
 · rintro ⟨k,rfl⟩
   exact ⟨90*k,35*k,55*k,2*k,18*k,by unfold sportsShares;omega⟩
--@ 20648|五路份额总和守恒且一般基金等于劳动力及地方援助之和|转账金额同精度、无舍入
theorem conservation (n g w l y h : Nat) (x : sportsShares n g w l y h) :
 g+w+l+y+h=n ∧ g=w+l := by unfold sportsShares at x; omega
def rulesCompliant (approved followed accessible copies posted : Bool) :=
 approved && followed && accessible && copies && posted
--@ 20641|获准并按规则经营仍须让顾客取得副本及在指定渠道公示|规则内容及渠道认定外置
theorem accessDuty (a c p : Bool) :
 rulesCompliant true true a c p ↔ a = true ∧ c = true ∧ p = true := by simp [rulesCompliant,and_assoc]

def disposition (unclaimedDays cents : Nat) (cash threeWeeks : Bool) :=
 (decide (unclaimedDays ≥ 120) && !cash && threeWeeks,
  decide (unclaimedDays ≥ 120 ∧ cents ≤ 300) && !cash)
--@ 21413|交通部门持有未认领非现金物满120日且完成公告，三美元以下含整额可同时出现拍卖和慈善捐赠选择|非现金场景，已具场所、占有、当地报纸连续三周条件，选项不可重复实现
theorem lowValueChoice (d v : Nat) :
 disposition d v false true = (true,true) ↔ d ≥ 120 ∧ v ≤ 300 := by
 simp [disposition]
def transitAnalysis (projectedCapital projectedTotal : Nat) :=
 (decide (projectedCapital>15000000), decide (projectedTotal>200000000))
--@ 21427|公交扩建的资本额过1500万触发事前分析场景，不意味着总额还过2亿追加报送线|只测符合第一款资本线的扩建项目，避免首句修饰范围歧义
theorem expansion (c t : Nat) (hc : 15000000 < c) (ht : c ≤ t) (bound : t ≤ 200000000) :
 transitAnalysis c t = (true,false) ∧ c ≤ 200000000 := by
 simp [transitAnalysis,hc,bound];omega

def smallProvider (risk : Bool) (panel representedRevenue : Nat) :=
 !risk && decide (panel ≤ 15000 ∨ representedRevenue < 25000000)
--@ 21484|不受小规模登记例外保护的充要情形为风险承担组织，或患者数超15000且代表收入至少2500万|仅该例外，不反推必负登记义务，不推承保人必须谈判
theorem exactRegistrationException (r : Bool) (n rev : Nat) :
 ¬smallProvider r n rev ↔ r = true ∨ (n > 15000 ∧ rev ≥ 25000000) := by
 cases r <;> simp [smallProvider] <;> omega
def nonpublicRelease (consent evaluativeSummary believesInterest reviewedFactors : Bool) :=
 consent || evaluativeSummary || (believesInterest && reviewedFactors)
--@ 21497|缺少同意且非评估摘要时仅主张公共利益不够，还须纳入隐私、商业秘密及竞争考虑|受保护资料，例外披露不改变公共记录豁免
theorem confidentiality (b c : Bool) : nonpublicRelease false false b c ↔ b=true ∧ c=true := by
 simp [nonpublicRelease]

abbrev rulemaking (date provision : Nat) := 44 ≤ provision ∧ provision ≤ (if date < 20251125 then 58 else 57)
--@ 21729|2025年11月25日修法仅把第58条移出第57条明文实施区间|比较相邻两版本，不能推出58条实体存废
theorem changedRange (s : Nat) :
 rulemaking 20251124 s ∧ ¬rulemaking 20251125 s ↔ s = 58 := by
 simp [rulemaking];omega

def termination (law outstanding provision : Bool) := law && (!outstanding || provision)
--@ 22165|信托尚有未偿债券时仅有终止立法不能生效，充分清偿安排可解除阻碍|仅本条生效门槛，不等于债务已经清偿或消灭
theorem protectsBonds (l p : Bool) : termination l true p ↔ l=true ∧ p=true := by simp [termination]
def governorRemoval (otherMode cause councilAppointment councilNow : Bool) :=
 !otherMode && cause && (!councilAppointment || councilNow)
--@ 22302|任命是否经议政会同意只在无另定方式、有事由、当前未同意时改变本条路径|均为州长任命，其他法路径留空
theorem councilRole (other cause now : Bool) :
 governorRemoval other cause false now ≠ governorRemoval other cause true now ↔
 other=false ∧ cause=true ∧ now=false := by
 cases other <;> cases cause <;> cases now <;> decide

def ageDisqualified (accept veteran : Bool) (age activeYears : Nat) :=
 accept && decide (32 + (if veteran then min activeYears 4 else 0) ≤ age)
--@ 22401|采纳本条的市镇，退役军人抵扣服役年限不能使已满36岁的学徒线路工候选人越过年龄关|任命日整岁，完整现役年，无其他例外
theorem veteranCeiling (age yrs : Nat) (h : age ≥ 36) : ageDisqualified true true age yrs := by
 simp [ageDisqualified];omega
--@ 22401|任命日35岁时恰须至少四整年现役才解除该年龄障碍|退役军人且市镇已采纳，不推出其他资格
theorem veteranLastYear (yrs : Nat) : ¬ageDisqualified true true 35 yrs ↔ yrs ≥ 4 := by
 simp [ageDisqualified];omega
def dutyBar (accepted rescindedSameManner assent : Bool) := accepted && !rescindedSameManner && !assent
--@ 22452|警察消防惩罚值勤的同意义务须结合本地采纳及同方式撤回判断|仅本条障碍，不推撤回后必可安排
theorem localRescission : dutyBar true false false ∧ ¬dutyBar true true false ∧ ¬dutyBar true false true := by decide

def claimsDefect (accepted19 accepted23 written redacted lawfulForm : Bool) (days : Nat) :=
 (accepted19 || accepted23) && written && !(redacted && lawfulForm && decide (days ≤ 45))
--@ 22795|第19或23条采纳的政府单位书面索取理赔数据时，及时提供仍须去标识且形式合法|法定请求方及提供者，隐私法判断外置
theorem privacy (d : Nat) : claimsDefect false true true false true d ∧ claimsDefect true false true true false d := by
 simp [claimsDefect]

def rollBack (base conveyance : Nat) (resourceAcquisition agriculturalRecreation : Bool) :=
 !resourceAcquisition && !agriculturalRecreation && decide (base>conveyance ∧ base ≥ 1000)
--@ 23221|普通森林失格案追补税在未计息金额至少十美元且严格超过转让税时适用；同时过线只取追补路径|美分，已算各年税额；不含公益收购后五年内再转换等特殊分支
theorem threshold (base conveyance : Nat) :
 rollBack base conveyance false false ↔ base ≥ max 1000 (conveyance+1) := by
 simp [rollBack];omega
--@ 23221|未计息恰十美元且高于转让税过线；九点九美元即使一年简单利息后过十仍不满足最低额|仅十美元门槛明确按计息前，示例不依赖税种比较计息争议
theorem beforeInterest :
 rollBack 1000 0 false false ∧ ¬rollBack 990 0 false false ∧ 990*105 > (1000*100:Nat) := by decide
abbrev contiguousFarm (acreHundredthsA acreHundredthsB : Nat) := acreHundredthsA+acreHundredthsB ≥ 500
--@ 23245|同主相连农地跨市时，单独两块都不足五英亩仍可满足面积项；第二块最低面积等于差额|百分之一英亩，只测面积，非全部土地认定
theorem wholeArea (a b : Nat) :
 (contiguousFarm a b ↔ 500-a ≤ b) ∧ contiguousFarm 250 250 := by unfold contiguousFarm;omega
abbrev recreationCap (value fairCash : Nat) := 4*value ≤ fairCash
--@ 23260|休闲地估价即使两宗合计不超过公平现金值四分之一，也不能抵销单宗超限|两宗独立估价，同一货币单位，第三类商业税率另计
theorem noPooling (v : Nat) (h : v>0) : recreationCap ((v+1)+(v-1)) (4*v+4*v) ∧ ¬recreationCap (v+1) (4*v) := by
 unfold recreationCap;omega

def incomePenaltyCap (ordinary collusive : Nat) := 25*ordinary + 500*collusive
--@ 23515|固定漏报人数中一人从普通转为合谋使该支最高总额增加475美元，不能把同一人两档相加|无合理事由，按收款人而非错误字段计，另有第4条请求支路
theorem reclassify (n c : Nat) :
 incomePenaltyCap n (c+1) = incomePenaltyCap (n+1) c + 475 := by unfold incomePenaltyCap;omega
def requestedPenalty (failed reasonable willfulFalse : Bool) := (failed && !reasonable) || willfulFalse
--@ 23515|第4条答复故意虚假独立触发一千美元路径，不要求同时未答复|按两个并列事由解释，不处理与雇主罚则竞合
theorem falseReply (r : Bool) : requestedPenalty false r true ∧ ¬requestedPenalty false r false := by simp [requestedPenalty]

abbrev entityReturn (paidOther owedOther paidExcise owedExcise filed originalDue : Nat) :=
 paidOther ≥ owedOther ∧ paidExcise ≥ owedExcise ∧ filed ≤ originalDue
--@ 23697|穿透实体附加税不能用已付其他州税替代，即使两类付款总额达到应缴合计|2021起适用年度且已选择缴纳，原始申报，税后应付余额已定；不计跨税种依法重新分配
theorem noSubstitution (other excise due : Nat) (h : excise>0) :
 ¬entityReturn (other+excise) other 0 excise due due ∧ entityReturn other other excise excise due due := by
 unfold entityReturn;omega
def filingObligations (partnership : Bool) (partnershipDate corporateDate memberDate : Nat) :=
 (if partnership then partnershipDate else corporateDate,memberDate)
--@ 23697|合格实体按第62C章相应申报类别决定期限，该日期不同于成员本人期限时把成员同步改期必产生偏差|2021起适用年度，日期由第62C章外部给定，假定合格成员原有申报义务
theorem separateReturns (p c m : Nat) (h : p≠m) :
 (filingObligations true p c m).1 ≠ (filingObligations true p c m).2 ∧
 (filingObligations true p c m).2 = (filingObligations false p c m).2 := by
 simp [filingObligations,h]

end Civic27
#print axioms Civic27.alternativeIncome
#print axioms Civic27.lostPriority
#print axioms Civic27.catTwoDelta
#print axioms Civic27.overlappingPrize
#print axioms Civic27.integrality
#print axioms Civic27.conservation
#print axioms Civic27.accessDuty
#print axioms Civic27.lowValueChoice
#print axioms Civic27.expansion
#print axioms Civic27.exactRegistrationException
#print axioms Civic27.confidentiality
#print axioms Civic27.changedRange
#print axioms Civic27.protectsBonds
#print axioms Civic27.councilRole
#print axioms Civic27.veteranCeiling
#print axioms Civic27.veteranLastYear
#print axioms Civic27.localRescission
#print axioms Civic27.privacy
#print axioms Civic27.threshold
#print axioms Civic27.beforeInterest
#print axioms Civic27.wholeArea
#print axioms Civic27.noPooling
#print axioms Civic27.reclassify
#print axioms Civic27.falseReply
#print axioms Civic27.noSubstitution
#print axioms Civic27.separateReturns
