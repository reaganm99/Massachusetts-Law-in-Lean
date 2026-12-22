import Std
namespace Statutes28

def annualCourse (hours : Nat) (review interpretation : Bool) :=
 decide (hours≥12) && review && interpretation
--@ 34496|两年累计24小时且第二年补齐不能满足逐年培训；达到小时数也不替代规范解释内容|水管或燃气检查员，课程覆盖所列全部规范，实施细则另审
theorem hoursAlone : 11+13=2*12 ∧ ¬annualCourse 11 true true ∧ annualCourse 13 true true ∧
 ¬annualCourse 12 true false := by decide

def contractor (unregistered exempt knowing willful negligent revokedWork suspendedWork nonRenewal : Bool) :=
 (unregistered && !exempt && (knowing || willful || negligent)) || revokedWork || suspendedWork || nonRenewal
def residualPenalty (knowing willful greater : Bool) := knowing && willful && !greater
--@ 34531|应注册者仅过失无证可落入特则，不能据此满足一般故意处罚；即使明知故意，更重特则存在也排除一般项|承包或分包经营，另无豁免，特则5000美元或两年或并科，一般2000或一年或并科；不排行政罚
theorem negligentOperation :
 contractor true false false false true false false false ∧ ¬residualPenalty false false false ∧
 ¬residualPenalty true true true ∧ ¬contractor true true false false true false false false := by decide

abbrev postmaster (issued : Bool) (residential : Nat) := issued=true ∧ residential ≥ 10
--@ 34585|同日分发两张各不足十户的建筑许可与合并成一张十户许可在邮政通知上有区别|城市镇建筑检查员，按每张许可证内住宅单位数，无合并义务推断
theorem permits (a b : Nat) (ha : a<10) (hb : b<10) (hc : a+b≥10) :
 postmaster true (a+b) ∧ ¬postmaster true a ∧ ¬postmaster true b := by simp [postmaster];omega

abbrev eventViolation (portion tickets attended : Nat) := tickets>portion ∨ attended>portion
--@ 34847|实际使用部分的授权容量小于全楼时，售票与实际到场各自可独立越限，即使两项都未超全楼|第33条持牌人，同一赛事，不合并票数和入场数
theorem excess (part whole : Nat) (h : whole>part) :
 part+1≤whole ∧ eventViolation part (part+1) part ∧ eventViolation part part (part+1) := by
 unfold eventViolation;omega

def forbiddenSiding (installed conductor grounded electrician equivalent : Bool) :=
 installed && conductor && !(grounded && (electrician || equivalent))
--@ 34966|同职责官员批准可代替市镇电工批准，不能替代接地|仅导电外墙安装禁令，未论其他建筑标准
theorem grounding (electrician grounded : Bool) :
 forbiddenSiding true true grounded electrician true ↔ grounded=false := by simp [forbiddenSiding]

inductive Flow where | city | state deriving DecidableEq
def proceeds (stateOfficer : Bool) := if stateOfficer then Flow.state else Flow.city
--@ 34980|州执法所得不计作本地专项款；本地余额低于年度津贴底线时，单靠余额无法支付一人最低津贴|市镇听证员，以美元计，未断言可免付或州款可挪用
theorem earmark (balance : Nat) (h : balance<2500) :
 proceeds true ≠ proceeds false ∧ ¬∃ paid : Nat, paid≤balance ∧ paid≥2500 := by
 constructor
 · decide
 · omega

def laborBar (railwayProtected exclusivelyFederal declined conceded : Bool) :=
 (railwayProtected || exclusivelyFederal) && !(declined || conceded)
--@ 35361|普通联邦专属管辖不正当劳动行为在机关让与委员会管辖时，即便未明示拒绝管辖，排除条件也解除|非铁路雇员，只检验本项排除的消失，不判最终管辖
theorem concession : laborBar false true false false ∧ ¬laborBar false true false true := by decide

def bargain (employmentTerm teacherClassSize electedRight : Bool) :=
 (employmentTerm || teacherClassSize) && !electedRight
--@ 35417|任教班额即使未另归入一般劳动条件也属谈判范围，笼统劳动条件不得吞并竞选权排除|校委会教师，善意谈判不要求让步，非将竞选权本身认定为劳动条件
theorem officeExclusion (general : Bool) : bargain false true false ∧ ¬bargain general false true := by
 simp [bargain]

abbrev floorPreserved (minimumPay pay maxHours hours : Nat) := pay≥minimumPay ∧ hours≤maxHours
--@ 35431|若同时适用最低报酬及最高工时两个独立底线，提高报酬不能抵销超时对另一底线的侵蚀|假设该驾驶员已有两项外部可适用标准，本条不创设具体时数或工资
theorem noSetoff (pay extra limit : Nat) : ¬floorPreserved pay (pay+extra) limit (limit+1) := by
 unfold floorPreserved;omega

abbrev wageBar (accrual thirdAnniversary complaint releaseDate filed : Nat) :=
 accrual≤complaint ∧ complaint≤thirdAnniversary ∧ complaint≤releaseDate ∧ releaseDate≤filed ∧
 filed-accrual-(releaseDate-complaint)>thirdAnniversary-accrual
--@ 35448|及时向检察长投诉且中止已结束时，经过三周年仍可恰好不超限，再迟一天便超限|本人或相似员工合格投诉；单区间，授权信或执法终局择适用日，三周年依历法给出
theorem tolling (a y c r : Nat) (ac : a≤c) (cy : c≤y) (cr : c≤r) (delay : y<y+(r-c)) :
 y<y+(r-c) ∧ ¬wageBar a y c r (y+(r-c)) ∧ wageBar a y c r (y+(r-c)+1) := by unfold wageBar;omega

def obstruction (willful interference finalBreach reviewAlone : Bool) :=
 willful && (interference || finalBreach) && !reviewAlone
--@ 35605|将单纯复审误标为干预也不能据之处罚，另有故意违反终局命令则无需另证妨碍|reviewAlone专指复审程序本身；每罪至多一年或500美元或并科
theorem protectedReview : ¬obstruction true true false true ∧ obstruction true false true false := by decide

def burial (reasonable weekly : Nat) := min reasonable (8*weekly)
--@ 35714|合理殡葬费用已达原封顶时，州周均工资每提高一单位，保险人付款增加八单位或涨至实际费用，以先到为准|同一货币单位，周均工资取151A第29条a项
theorem increment (cost w : Nat) (h : cost≥8*w) :
 burial cost (w+1) - burial cost w = min 8 (cost-8*w) := by unfold burial;omega

end Statutes28
#print axioms Statutes28.hoursAlone
#print axioms Statutes28.negligentOperation
#print axioms Statutes28.permits
#print axioms Statutes28.excess
#print axioms Statutes28.grounding
#print axioms Statutes28.earmark
#print axioms Statutes28.concession
#print axioms Statutes28.officeExclusion
#print axioms Statutes28.noSetoff
#print axioms Statutes28.tolling
#print axioms Statutes28.protectedReview
#print axioms Statutes28.increment
