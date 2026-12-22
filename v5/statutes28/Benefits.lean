import Std
namespace Statutes28
/-- Threshold scaled by 100 to avoid rounding at the change of bracket. -/
def expenseLine (income : Nat) := 10 * min 100000 income + 15*(income-100000)
abbrev expenseTest (actual fundReceipts uncovered : Nat) := 100*uncovered > expenseLine (actual-fundReceipts)
--@ 32052 32058|未调整基准下，家庭年收入超过十万时不能全额按15%计算；边际法严格少五千美元|收入和费用用美元，线放大百倍；合资格病种和未获补偿费用，主管可按基金余额调整
theorem marginal (i : Nat) (h : i ≥ 100000) : expenseLine i + 500000 = 15*i := by
 unfold expenseLine;omega
--@ 32052 32058|把基金款错误并入家庭收入可把本来过线的儿童排除，恰等于费用门槛也不过线|委员会未调整门槛；不推给付或金额
theorem receipts : expenseTest 110000 10000 11000 ∧ ¬expenseTest 110000 0 11000 ∧
 ¬expenseTest 100000 0 10000 := by unfold expenseTest expenseLine;decide

def religion (sworn noCoverage sincere claimed care : Bool) :=
 (sworn && noCoverage && sincere, claimed && care)
def addedPenaltyHold (seeking reviewDone appealsExhausted : Bool) :=
 seeking && !(reviewDone && appealsExhausted)
--@ 32075 32076|据实宣誓宗教豁免与同年接受医疗导致全额支付及罚则触发可并存；适格复核期间只暂停追加处罚执行|假定同时已主张豁免且有适用性或可负担性争议，不判初始处罚数额
theorem laterCare : religion true true true true true = (true,true) ∧
 addedPenaltyHold true true false ∧ ¬addedPenaltyHold true true true := by decide

def giftLaw (localRule execution residence domicile nationality : Bool) :=
 localRule || execution || residence || domicile || nationality
def presumable (knownInvalid knownRevoked : Bool) := !(knownInvalid || knownRevoked)
--@ 32752|依签署时住所地法有效的捐赠文书可适用本章解释，但已知撤销阻断推定，不因此倒推签署无效|区分签署效力和解释，居所与住所分别输入
theorem revocation : giftLaw false false false true false ∧ ¬presumable false true := by decide
--@ 32752|欠缺各法域有效签署依据与行为人不知道无效或撤销可以同时成立|仅说明许可推定不保证实际效力
theorem apparentValidity : presumable false false ∧ ¬giftLaw false false false false false := by decide

def cremation (suitable casket requestedByCustodian : Bool) :=
 suitable && (!casket || requestedByCustodian)
--@ 32828|有权人要求使用棺木不替代适当容器条件，未用棺木时不必援引请求例外|本条容器条件，未涵盖其他许可
theorem receptacle (s r : Bool) :
 (cremation s true r ↔ s=true ∧ r=true) ∧ (cremation s false r ↔ s=true) := by simp [cremation]

abbrev compliance (identified delivered : Nat) (recipients plan : Bool) :=
 identified ≤ delivered ∧ delivered ≤ identified+30 ∧ recipients=true ∧ plan=true
--@ 32886|州营退伍军人之家两项年度调查缺失若合并报告，发现日期相距超过三十日便不可能同时及时|每项自识别起算，假定合并只能在两项都发现后，收件齐全含整改计划
theorem jointReport (a b : Nat) (h : a ≤ b) :
 (∃ d, compliance a d true true ∧ compliance b d true true) ↔ b ≤ a+30 := by
 constructor
 · rintro ⟨d,x,y⟩;simp [compliance] at x y;omega
 · intro h2;exact ⟨b,by simp [compliance];omega⟩

def provideDisposition (aid noMeans noApplication unknown : Bool) :=
 aid || (noMeans && noApplication) || unknown
def paymentBranch (covered familyUnpaid : Bool) (total proposed : Nat) :=
 covered && familyUnpaid && decide (total ≤ 3500 ∧ proposed ≤ 1100)
--@ 32910|总费用超过3500美元会排除本条向殡仪机构付款分支，但不自动消灭为无名死者妥善安置义务|仅该项支付门槛和1100上限，未计算家属或遗产追偿
theorem separateObligation :
 provideDisposition false false false true ∧ ¬paymentBranch true true 3501 1000 ∧
 paymentBranch true true 3500 1100 ∧ ¬paymentBranch true true 3500 1101 := by decide

abbrev absence (longest summed : Nat) := longest>30 ∨ summed>90
--@ 32914|单次均不超30日仍可触发年度推定，前三次至多合计90日而四次即可达91日|按exceeds统辖两项；现金援助同日历年，推定可反驳
theorem shortestPattern (a b c : Nat) (ha : a≤30) (hb : b≤30) (hc : c≤30) :
 ¬absence (max a (max b c)) (a+b+c) ∧ absence 30 (30+30+30+1) := by
 unfold absence;omega
abbrev workActivity (vocational : Bool) (months weekly other required : Nat) :=
 months ≤ (if vocational then 12 else 24) ∧ weekly+other ≥ required
--@ 32920|教育活动在月数范围内时，其他每周工作时数的最小值为周要求减学习时数的非负部分|限列举教育培训，按实际可计时数，职业教育12月与其他24月分开
theorem workBalance (v : Bool) (m w x r : Nat) (ok : m ≤ if v then 12 else 24) :
 workActivity v m w x r ↔ x ≥ r-w := by unfold workActivity;omega

def mustClose (careOrderCustody dnr withdrawal : Bool) := !(careOrderCustody && (dnr || withdrawal))
def namesForbidden (actuallyClosed beforeCourt : Bool) := actuallyClosed && beforeCourt
--@ 33156|特定照护命令下的生命支持听证虽排除一般闭门要求，实际另行闭门时不得刊登到庭人姓名|限1至38A条，未断言例外必公开或可任意闭门
theorem closureException : ¬mustClose true false true ∧ namesForbidden true true ∧ mustClose false false true := by decide

def modification (reviewed desirable finalDischarge : Bool) := reviewed && desirable && !finalDischarge
def discharge (reviewed publicProtection courtNotice special12 : Bool) :=
 reviewed && publicProtection && courtNotice && !special12
--@ 33279|客观审查后公共保护判断及法院通知可满足通常解除条件，终局解除令不因随后认为宜改变而可依d项改动|已交青少年服务部门，第12条例外不适用，裁量非强制
theorem finality : discharge true true true false ∧ ¬modification true true true ∧
 modification true true false := by decide

abbrev survives (incurred repealEffective : Nat) := incurred ≤ repealEffective
def reinstatedOn (reenact : Nat) (later : Option Nat) := max reenact (later.getD reenact)
--@ 33289|退出日前含当日已承担的义务不因履行推迟至退出后而消灭；重订后委员会可另定较晚恢复日|按废止生效而非提案日，履行和恢复分开
theorem obligations (exit : Nat) :
 survives exit exit ∧ exit+1 > exit ∧ reinstatedOn (exit+2) (some (exit+3)) > exit+2 := by
 simp [survives,reinstatedOn]
--@ 33289|重订日与委员会指定日不同且后者更晚时，按重订日立即恢复会提前|仅第14条恢复时点
theorem deferredReturn (r d : Nat) : reinstatedOn r (some d) > r ↔ d>r := by
 simp [reinstatedOn];omega

def parking (tenant reasonable abandoned unregistered : Bool) :=
 (!tenant && reasonable, abandoned || unregistered)
--@ 33363|住房管理局租户免停车费不妨碍对未登记车辆行使拖车权|受管理停车区域，拖车非强制，未论其他程序
theorem independentPowers (r a : Bool) : parking true r a true = (false,true) := by simp [parking]

abbrev redevelopment (valuation other added years : Nat) :=
 20*(other+added) ≤ valuation ∧ years ≤ 20
--@ 33420|虽不受一般债限，叠加指定121B债后新增借款额度仍受均衡估值5%及20年期限双重限制|other为同一时点已占相关额度，假定原债未越限
theorem residualDebt (v b n y : Nat) (h : 20*b≤v) :
 redevelopment v b n y ↔ n ≤ v/20-b ∧ y≤20 := by unfold redevelopment;omega

def contractSuccession (pending adverseMotion notice : Bool) :=
 (pending, pending && adverseMotion && notice)
--@ 33580|主管职位空缺不终止本章合同诉讼，对方动议且通知后继任者参与由可转为须|仅有效合同待决案，首项存续、次项强制参加
theorem officeVacancy : contractSuccession true true false = (true,false) ∧
 contractSuccession true true true = (true,true) := by decide

def beverageFine (ordinal days : Nat) :=
 (if ordinal=1 then 50 else if ordinal=2 then 100 else if ordinal=3 then 1000 else 5000)*days
def beverageFeeCap (localOverride : Bool) := if localOverride then 25 else 1
--@ 34291 34292 34293|地方已有效实行许可时即使另定许可费达到上限，首次无证开业一日罚款仍是最高许可费两倍|法定饮料及适格零售行为另认定，前科序号从一开始，非许可费替代罚款
theorem feeNotFine : beverageFine 1 1 = 2*beverageFeeCap true ∧ beverageFeeCap false = 1 := by decide
--@ 34293|第四次以后逐日金额稳定于第三次的五倍，不能把每个营业日自行算作新前科|同一案件内持续日数及违法序号另给
theorem dailyRate (n d : Nat) (h : n≥4) : beverageFine n d = 5*beverageFine 3 d := by
 unfold beverageFine
 split
 · omega
 split
 · omega
 split
 · omega
 simp
 omega

abbrev overheadAllowed (ordinary : Bool) (transfers carry gross caseStaff : Nat) :=
 caseStaff≤gross ∧ 10*(gross-caseStaff)≤(if ordinary then transfers else carry)
--@ 32058|无新转入时沿用零转入额会误拒有结余的项目，计入个案管理人员费也会误拒恰好到线的行政开支|仅5(h)无转入年度按结转，普通年度按转入；减额转入择基争议未判
theorem carryForward (units staff : Nat) (positive : units>0) (hs : staff>0) :
 overheadAllowed false 0 (10*units) (units+staff) staff ∧
 ¬overheadAllowed true 0 (10*units) (units+staff) staff ∧
 ¬overheadAllowed false 0 (10*units) (units+staff) 0 := by simp [overheadAllowed];omega

end Statutes28
#print axioms Statutes28.marginal
#print axioms Statutes28.receipts
#print axioms Statutes28.laterCare
#print axioms Statutes28.revocation
#print axioms Statutes28.apparentValidity
#print axioms Statutes28.receptacle
#print axioms Statutes28.jointReport
#print axioms Statutes28.separateObligation
#print axioms Statutes28.shortestPattern
#print axioms Statutes28.workBalance
#print axioms Statutes28.closureException
#print axioms Statutes28.finality
#print axioms Statutes28.obligations
#print axioms Statutes28.deferredReturn
#print axioms Statutes28.independentPowers
#print axioms Statutes28.residualDebt
#print axioms Statutes28.officeVacancy
#print axioms Statutes28.feeNotFine
#print axioms Statutes28.dailyRate
#print axioms Statutes28.carryForward
