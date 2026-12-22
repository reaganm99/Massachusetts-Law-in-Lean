import Std
namespace Governance29

/-- Compare the legal categories themselves over an arbitrary common universe. -/
structure ElectionPlan (V : Type) where
 day : Nat
 electors : V → Prop
 method : Nat
 returnMethod : Nat
 declarationMethod : Nat
def aligned {V : Type} (g l : ElectionPlan V) :=
 g.day=l.day ∧ (∀ v, g.electors v ↔ l.electors v) ∧ g.method=l.method ∧
 g.returnMethod=l.returnMethod ∧ g.declarationMethod=l.declarationMethod
--@ 18491|正副州长选举日和办理程序相同时，只扩充副州长选民集合合规当且仅当新增者原本均合格|仅选民资格同一性，比较两职选民规则；不判断联名单票、实际投票人数
theorem electorExtension {V : Type} (g : ElectionPlan V) (extra : V → Prop) :
 aligned g {g with electors := fun v => g.electors v ∨ extra v} ↔
 (∀ v, extra v → g.electors v) := by
 constructor
 · intro h v hv;exact (h.2.1 v).mpr (.inr hv)
 · intro h;refine ⟨rfl,?_,rfl,rfl,rfl⟩
   intro v;exact ⟨Or.inl,fun z => z.elim id (h v)⟩

def deputyRoles (governorAbsent chairVacant : Bool) := (governorAbsent,!chairVacant)
--@ 18492|若州长缺席会议与州长职位空缺可区分，副州长主持会议不推出失去顾问成员身份；职位空缺才排除此项成员资格|州长缺席且副州长在场，双项为主持与成员；具体缺席是否构成空缺另查
theorem presideAsMember :
 deputyRoles true false = (true,true) ∧ deputyRoles true true = (true,false) := by decide

abbrev actingDuring (fromTime untilTime now : Nat) (deputyInOffice : Bool) :=
 deputyInOffice=true ∧ fromTime≤now ∧ now<untilTime
--@ 18493|两次分离的州长职位空缺不能拼接为连续代理权，夹在两段之间的行为不能借前次或下次空缺获得授权|副州长在任，给定合法空缺区间，右端为复职起点；不判断跨州出行及失能事实
theorem noBridge (i j k l : Nat) (h : i<j) (gap : j<k) (last : k<l) :
 actingDuring i l j true ∧ ¬actingDuring i j j true ∧ ¬actingDuring k l j true := by
 simp [actingDuring];omega

abbrev originalGroup (nine lieutenantCount : Nat) := nine=9 ∧ lieutenantCount=1
--@ 18495|原文九位顾问另加副州长构成十人名单，任取两组各五位且不计副州长必有重叠；把名单总数作普通顾问数则失去保证|旧编制，XVI改八席；仅考察九名中选取，交集与并集按实际去重，未判副州长能否计入
theorem panelIntersection (n l un overlap : Nat) (original : originalGroup n l)
 (draw : un≤n) (inclusion : un+overlap=5+5) :
 n+l=10 ∧ overlap≥1 ∧ n+l=5+5 := by unfold originalGroup at original;omega

def relinquished (fromSenate chosen accepted : Bool) := fromSenate && chosen && accepted
--@ 18497|原联合推举中，从参议院选出者只有接受顾问职位才腾空其议席，外补被选者即使接受也不据此产生参院空席|历史，XIII与XVI改变选举；不处理其他离职事由
theorem senateSeat :
 ¬relinquished true true false ∧ relinquished true true true ∧ ¬relinquished false true true := by decide

/-- Ordinal levels, not individual seats. -/
abbrev nextCivilRank (deputy councillor : Nat) := councillor=deputy+1
--@ 18498|按相邻礼序层级解释，全体顾问在同一层级，无法把两位顾问分别排在副州长紧后又保持两人层级严格不同|文职礼序按连续层级建模，同层内部先后开放，不推继任次序
theorem tiedCivilTier (ltRank first second : Nat)
 (a : nextCivilRank ltRank first) (b : nextCivilRank ltRank second) :
 first=second ∧ ¬∃ other, ltRank<other ∧ other<first := by
 unfold nextCivilRank at *;omega

--@ 18499|原限额下若五个地区合选九名顾问，必为四区各二名且一区一名；四区无法合法容纳九人|历史，按每区零至二人分类，九为假设总额，XVI已取代
theorem districtSaturation (noneChosen one two : Nat)
 (votes : one+2*two=9) (districts : noneChosen+one+two≤5) :
 noneChosen=0 ∧ one=1 ∧ two=4 ∧ noneChosen+one+two>4 := by omega

def councilRegister (written : Bool) (present signed : Nat → Prop) :=
 written=true ∧ ∀ i, present i → signed i
--@ 18500|若签名恰限赞成成员，则只要在场者有一人持反对意见便未达到在场者签名要求，补入异议意见与补签名分开|已记录决议与建议，未认定异议必然公开或未签使决议无效
theorem dissenter (present agrees : Nat → Prop) (i : Nat) (p : present i) (d : ¬agrees i) :
 ¬councilRegister true present agrees ∧ councilRegister true present present :=
 ⟨fun h => d (h.2 i p),rfl,fun _ h => h⟩

abbrev interimPower (governor deputy : Bool) (participants members : Nat) :=
 governor=false ∧ deputy=false ∧ 2*participants>members
--@ 18501|原双缺位条款下，同一时刻任意两组都有权行事的顾问不可能互不重叠；恰半不足|已被LV取代，按同一顾问总体的严格多数，双缺位指两职皆空，人数按实际去重
theorem concurrentPower (g d : Bool) (a b total : Nat)
 (x : interimPower g d a total) (y : interimPower g d b total) : a+b>total := by
 unfold interimPower at *;omega

def oldElection (oneRoom jointBallot treasurer : Bool) (priorConsecutive : Nat) :=
 oneRoom && jointBallot && (!treasurer || decide (priorConsecutive<5))
--@ 18504|旧州务卿选举不受针对财政主管的连续任职限制，但同处一室而分院投票仍不能满足原选举程序|原文历史年度制，二者各自既往连续五年；XVII、LXIV等后续规则不套用
theorem ballotProcedure : oldElection true true false 5 ∧ ¬oldElection true false false 5 ∧
 ¬oldElection true true true 5 := by decide

def accountableFor (appointed : Nat → Prop) (person : Nat) := appointed person
abbrev deputizedAt (appointed attended : Nat → Prop) := ∃ i, appointed i ∧ attended i
--@ 18505|两机关同时要求出席而州务卿均未亲往，若出席人员集合互不相交，经本条副手路径满足两项要求至少留下两名不同副手的问责关系|副手出席方式可接受，假设人员不能同时出席两场，问责非损害赔偿认定
theorem deputyAccount (appointed senate house : Nat → Prop)
 (separate : ∀ i, senate i → ¬house i) (s : deputizedAt appointed senate) (h : deputizedAt appointed house) :
 ∃ i j, i≠j ∧ accountableFor appointed i ∧ accountableFor appointed j := by
 obtain ⟨i,ai,si⟩ := s
 obtain ⟨j,aj,hj⟩ := h
 exact ⟨i,j,fun eq => separate j (eq ▸ si) hj,ai,aj⟩
end Governance29
#print axioms Governance29.electorExtension
#print axioms Governance29.presideAsMember
#print axioms Governance29.noBridge
#print axioms Governance29.panelIntersection
#print axioms Governance29.senateSeat
#print axioms Governance29.tiedCivilTier
#print axioms Governance29.districtSaturation
#print axioms Governance29.dissenter
#print axioms Governance29.concurrentPower
#print axioms Governance29.ballotProcedure
#print axioms Governance29.deputyAccount
