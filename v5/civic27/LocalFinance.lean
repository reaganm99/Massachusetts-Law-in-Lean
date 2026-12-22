import Std
namespace Civic27
def distributorSale (sellerMA buyerMA buyerOther wholeImmediate exporter : Bool) :=
 sellerMA && (buyerMA || (buyerOther && wholeImmediate && exporter))
--@ 23723|州外持照分销商若无本州分销证，免税销售须全量在使用或转售前立即出口且有未分类出口商许可|仅本条许可路径，卖方为本州持证分销商
theorem interstateRoute (other full licensed : Bool) :
 distributorSale true false other full licensed ↔ other=true ∧ full=true ∧ licensed=true := by
 simp [distributorSale,and_assoc]
--@ 23723|本州分销证足以改变无出口商许可时的许可结果，但不能替代卖方持证|双重身份按有效独立资格
theorem distributorExceptions :
 distributorSale true true true false false ∧ ¬distributorSale true false true true false ∧
 ¬distributorSale false true true true true := by decide

def fuelEvidence (purchaseLag : Nat) (provenBulkLag : Option Nat) :=
 decide (purchaseLag ≤ 3) || provenBulkLag.any (· ≤ 3)
def gallons15 (otherTruckOrBus : Bool) (miles : Nat) :=
 if otherTruckOrBus then 3*miles else miles
--@ 23804|适用收费公路特例时购油日早于行驶三天以上，仍可凭同日或前三日散装转罐证据通过时间项|假定尚未纳入州路网，仅证明规则，票据、半年申请、时效等另核
theorem bulkTransfer (purchase transfer : Nat) (h : purchase > 3) :
 fuelEvidence purchase (some transfer) ↔ transfer ≤ 3 := by
 simp [fuelEvidence, Nat.not_le.mpr h]
--@ 23804|按有效行驶票据公路里程相同，其他卡车或公交的证明油量是轻卡的三倍|数值为十五分之一加仑，无取整
theorem gallonRatio (m : Nat) : gallons15 true m = 3 * gallons15 false m := by rfl

def buyerLiability (notice : Bool) (accrued value : Nat) :=
 if notice then 0 else min accrued value
--@ 23813|承运商业务转让未通知时，受让人本条责任低于累计税罚息的部分恰为超过所获财产价值的差额|仅受让人派生责任；转让人的同时申报缴纳及交证另计
theorem acquiredValue (tax penalty interest value : Nat) :
 tax+penalty+interest - buyerLiability false (tax+penalty+interest) value =
 tax+penalty+interest - value ∧ buyerLiability true (tax+penalty+interest) value = 0 := by
 simp [buyerLiability];omega
--@ 23813|将所获财产上限分别用于税和罚金再相加会高估的准确条件|同一转让，利息为零，未通知
theorem separateCaps (tax penalty value : Nat) :
 buyerLiability false tax value + buyerLiability false penalty value >
 buyerLiability false (tax+penalty) value ↔
 tax>0 ∧ penalty>0 ∧ value>0 ∧ tax+penalty>value := by
 unfold buyerLiability;simp;omega

def roomBase (days dailyCents : Nat) (registered declaration : Bool) :=
 if dailyCents < 1500 ∨ (days ≤ 14 ∧ registered=true ∧ declaration=true)
 then 0 else days*dailyCents
--@ 23832|短租事先合格登记声明且日租达15美元时，第15日使全年前十五天都入课税基数，不仅当日|同一日历年同额日租，本条生效后，其他豁免不适用，只计第3条基数
theorem fifteenth (rent : Nat) (hr : rent ≥ 1500) :
 roomBase 14 rent true true = 0 ∧ roomBase 15 rent true true = 15*rent ∧ roomBase 15 rent true true > rent := by
 simp [roomBase,Nat.not_lt.mpr hr];omega
--@ 23832|第15日越线不消灭每日不足15美元的独立不征规定|仅州本条消费税，不推免其他费
theorem dailyFloor (n rent : Nat) (hr : rent < 1500) (r d : Bool) : roomBase n rent r d = 0 := by simp [roomBase,hr]

def holiday (priceCents : Nat) (qualifyingRetail designated possession originalPaid earlyCommit priorSale layaway : Bool) :=
 decide (priceCents ≤ 250000) && qualifyingRetail && designated && (possession || originalPaid) &&
 !(earlyCommit || priorSale || layaway)
--@ 23874|免税周末两件独立商品分别不超2500美元仍可各自合格，总价不作单件过滤|非商业合格零售，独立商品不含法定排除项，不推拆单有效
theorem itemNotCart (p q : Nat) (a : p≤250000) (b : q≤250000) (h : p+q>250000) :
 holiday p true true true false false false false ∧ holiday q true true false true false false false ∧
 ¬holiday (p+q) true true true true false false false := by
 simp [holiday,a,b,Nat.not_le.mpr h]
--@ 23874|指定日交付并全付也不能补救先前订金、预付或约束性付款承诺|只测交易资格；误收仍须上缴，常规申报继续
theorem priorCommit (p : Nat) : ¬holiday p true true true true true false false := by simp [holiday]

def reserveGate (acceptedEffective : Bool) (population : Nat) :=
 acceptedEffective && decide (population>150000)
def nextReserve200 (levy priorRequirement : Nat) (spent deficit : Bool) :=
 if spent && deficit then min (300*priorRequirement) (10*levy) else 200*priorRequirement
--@ 23909 23910|航空燃料税储备义务的本节人口门槛不由接受本章自动满足；人口恰十五万仍在门外|人口限定仅适用于第14条；假定机场资格、接受、季度起效和撤回均已核实
theorem acceptedTown : ¬reserveGate true 150000 ∧ reserveGate true 150001 ∧ ¬reserveGate false 200000 := by decide
--@ 23910|合格城市储备用尽且出现赤字时，提高50%的金额被5%上限严格截减当且仅当原要求额三十倍大于基准税额|1987年7月起的适用年度，固定当前年度征税额，分母200，未扣结余
theorem reserveCap (levy prior : Nat) :
 nextReserve200 levy prior true true < 300*prior ↔ levy < 30*prior := by
 simp [nextReserve200];omega

def sheriffSequence (bond oath firstAct nextBond : Nat) :=
 bond < oath ∧ oath < firstAct ∧ bond ≤ nextBond ∧ nextBond ≤ bond+12
def deputyBreach (appointed extantDeparture wrongdoing : Bool) :=
 appointed && extantDeparture && wrongdoing
--@ 24480|郡警长任内按期补具担保不排除其离任后原任命副手失职构成本人的担保违约|分清行为先后和一年间隔，示例用不同整月，离任限死亡、免职或辞职
theorem formerSheriff :
 sheriffSequence 0 1 2 12 ∧ deputyBreach true true true := by
 unfold sheriffSequence;decide

def estateDestination (evidence claimant : Bool) (days : Nat) : Option Bool :=
 if evidence then none else if claimant then some true else if days ≥ 60 then some false else none
def propertyOffense (converted fraudulent : Bool) (demandDays : Nat) :=
 converted || (fraudulent && decide (demandDays>10))
--@ 24501|死者财物未认领满60日交公共管理人须非证据，侵占支路不依赖欺诈拒交的十日条件|目的地真为有权者，假为公共管理人，空为本路径未指示；仅测构成分支
theorem twoPropertyClocks :
 estateDestination true false 61 = none ∧ estateDestination false false 61 = some false ∧
 propertyOffense true false 0 ∧ ¬propertyOffense false true 9 := by decide

def additionalBonds (proceeds required : Nat) := required-proceeds
def sinking (proceeds required : Nat) := proceeds-required
--@ 24819|项目原债券款不足时可补发差额，盈余须入偿债基金；二者不能同时为正，若补足则两侧净额相同|仅金额分支，补发可选且无原债优先
theorem capitalBalance (p r : Nat) :
 (additionalBonds p r = 0 ∨ sinking p r = 0) ∧
 p + additionalBonds p r = r + sinking p r := by
 unfold additionalBonds sinking;omega

def privateDiscussion (covered purposeMinuted unrelated vote : Bool) :=
 covered && purposeMinuted && !unrelated && !vote
--@ 24841|非公开商业资料可闭门讨论仍不能表决，即使所议与记录目的完全相关|限本条资料及会议规则，不推其他公开义务
theorem executiveSession (topic minute unrelated : Bool) :
 ¬privateDiscussion topic minute unrelated true ∧ privateDiscussion true true false false := by
 simp [privateDiscussion]

def recertification (gap : Nat) (representationAssessment allFactors : Bool) :=
 decide (gap ≤ 48) && representationAssessment && allFactors
--@ 24858|社区发展组织按四年周期复核不替代实质代表性判断与考察列举因素，两者不能仅以居民席位比例代替|整月周年，只测程序完整，不假定代表比例硬门槛
theorem communityVoice (months : Nat) :
 ¬recertification months false true ∧ ¬recertification months true false ∧ recertification 48 true true := by
 simp [recertification]

def eHealthSpend (consulted approved matching allocatedForPurpose noOther : Bool) :=
 consulted && approved && (!matching || (allocatedForPurpose && noOther))
--@ 24889|电子健康资金用于联邦配套时，已有咨询和批准仍须专项联邦拨款及别无可用资金|行政主任合理认定，基础支出用途已合格
theorem stricterMatch (p noOther : Bool) :
 eHealthSpend true true false p noOther ∧
 (eHealthSpend true true true p noOther ↔ p=true ∧ noOther=true) := by simp [eHealthSpend]

abbrev localPlan (received hearing action : Nat) := received+30 < hearing ∧ hearing ≤ received+90 ∧
 hearing ≤ action ∧ action ≤ hearing+30
def resubmit (failed anotherHearing considered : Bool) := failed && anotherHearing && considered
--@ 24903|农业激励区地方评议同步收件后，听证与采纳或拒绝决定最迟合计120日，且可取到|首30日评议，随后60日听证，未把报送到达、认证或最终批准包含在内
theorem localBound (r h a : Nat) (timely : localPlan r h a) : a ≤ r+120 ∧
 (a=r+120 → h=r+90) ∧ localPlan r (r+90) (r+120) := by unfold localPlan at *;omega
--@ 24903|认证未果后再次听证仍须考虑所提修改方可重报|已有修改提议，重报非强制
theorem newHearing : ¬resubmit true true false ∧ resubmit true true true := by decide

def annualInstead (outside taxedOnEffectiveDate : Bool) := outside && taxedOnEffectiveDate
--@ 24936|供排水委员会财产免税与可订年度代税付款协议并存，市外财产还须采纳生效日正在缴本地房产税|只看第19条协议授权，今天正在缴税不能替代历史条件
theorem pilot : annualInstead true true ∧ ¬annualInstead true false ∧ ¬annualInstead false true := by decide
end Civic27
#print axioms Civic27.interstateRoute
#print axioms Civic27.distributorExceptions
#print axioms Civic27.bulkTransfer
#print axioms Civic27.gallonRatio
#print axioms Civic27.acquiredValue
#print axioms Civic27.separateCaps
#print axioms Civic27.fifteenth
#print axioms Civic27.dailyFloor
#print axioms Civic27.itemNotCart
#print axioms Civic27.priorCommit
#print axioms Civic27.acceptedTown
#print axioms Civic27.reserveCap
#print axioms Civic27.formerSheriff
#print axioms Civic27.twoPropertyClocks
#print axioms Civic27.capitalBalance
#print axioms Civic27.executiveSession
#print axioms Civic27.communityVoice
#print axioms Civic27.stricterMatch
#print axioms Civic27.localBound
#print axioms Civic27.newHearing
#print axioms Civic27.pilot
