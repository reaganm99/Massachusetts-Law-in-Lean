import Std
namespace Governance29

def protectedTenure (appointed commissioned sworn goodBehavior distinctProvision : Bool) :=
 appointed && commissioned && sworn && goodBehavior && !distinctProvision
def addressRoute (senate house consent : Bool) := senate && house && consent
--@ 18506|旧文良好行为任职保障可与两院呈请移除权同时成立，单院呈请即使获顾问同意仍不足|原条经LVIII而由XCVIII重写；仅具资格普通司法人员的任职及呈请路径，实际免职另须州长行动
theorem addressException :
 protectedTenure true true true true false ∧ addressRoute true true true ∧
 ¬addressRoute true false true ∧ ¬protectedTenure true true false true false := by decide

def requestByHouse (fromHouse important law solemn : Bool) :=
 fromHouse && important && law && solemn
--@ 18508|就议院请求而言，单院无需另一院同意；即使场合庄重且议题重要，只有事实问题也未达到法律问题条件|旧条后由LXXXV改写，限任一整院正式提出，不认定个别议员有权或法官必须实答
theorem factQuestion : requestByHouse true true true true ∧ ¬requestByHouse true true false true ∧
 ¬requestByHouse false true true true := by decide

abbrev commissionActive (issue now : Nat) := issue≤now ∧ now<issue+7
--@ 18509|初份治安法官委任到期后即使后来确已续任，迟发新委任在两期之间留下无委任覆盖的时点；恰在到期时续任则无此间隔|同月同日周年，按新委任日独立起算，无溯及和提前免职；必要性及是否续任另给
theorem renewalGap (issued renewed : Nat) (h : issued+7≤renewed) :
 (∃ t, issued≤t ∧ t<renewed ∧ ¬commissionActive issued t ∧ ¬commissionActive renewed t) ↔ issued+7<renewed := by
 unfold commissionActive
 constructor
 · rintro ⟨t,h1,h2,h3,h4⟩;omega
 · intro h2;exact ⟨issued+7,by omega⟩

def sittings (fixedDays convenient multipleSites : Bool) (sites : Nat) :=
 fixedDays && convenient && decide (if multipleSites then sites≥2 else sites=1)
--@ 18510|遗嘱认证法院可以多地点开庭，多设便利地点仍无法替代固定开庭日，便利的单地点配固定日也可满足本项|假定安排者有权；便民判断另给，地点数指实际地点
theorem fixedCalendar (n : Nat) (h : n≥2) :
 sittings true true true n ∧ ¬sittings false true true n ∧ sittings true true false 1 := by
 simp [sittings,h]

inductive Cause where | marriage | divorce | alimony | probateFirst | probateAppeal deriving DecidableEq
def originalForum (otherProvision : Cause → Bool) (cause : Cause) :=
 cause != .probateFirst && !otherProvision cause
--@ 18511|历史管辖区分遗嘱认证初审和上诉；若法律只另定离婚事项，不必据此把赡养事项同步移走|假设逐事项取代且分别立案，无现实管辖意见；只在所列五种案件内比较
theorem partialTransfer :
 let change := fun c : Cause => c == .divorce
 ¬originalForum change .divorce ∧ originalForum change .alimony ∧
 originalForum change .probateAppeal ∧ ¬originalForum change .probateFirst := by decide

def confirmed (withinCapacity possessed entitled : Bool) :=
 withinCapacity && (possessed || entitled)
--@ 18514|只收录已实际持有权利将遗漏制宪时已有权取得但尚未实际持有的权利，恰在合格身份加未持有且有资格时出现遗漏|限法人的特定继受身份和对应权利；当时权源外给，不推未来新权或不可修改
theorem unexercised (capacity held entitled : Bool) :
 (confirmed capacity held entitled ≠ (capacity && held)) ↔
 (capacity=true ∧ held=false ∧ entitled=true) := by
 cases capacity <;> cases held <;> cases entitled <;> decide

end Governance29
#print axioms Governance29.addressException
#print axioms Governance29.factQuestion
#print axioms Governance29.renewalGap
#print axioms Governance29.fixedCalendar
#print axioms Governance29.partialTransfer
#print axioms Governance29.unexercised
