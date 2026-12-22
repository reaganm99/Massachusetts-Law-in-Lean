import Std
namespace MA.District35

-- In isolation the "always" language. The scope assumption is exposed below.
def generalProcess (separate merged : Bool) := separate || merged
-- https://devensec.com/rules-regs/decregs602.html
--% m974-52 | 974 CMR 6.02 Administration | 仅按一般办理方式，未单办一级并不推出没有许可程序，已纳入二级统一申请时仍有路径 | 忽略页眉误号4.00。仅办理路径，不推定申请获准，另看6.03及6.04豁免
theorem unified (separate merged : Bool) :
    (¬separate ∧ generalProcess separate merged) ↔ ¬separate ∧ merged := by
  cases separate <;> cases merged <;> decide

def lateRemoval (inactive finding sinceNotice : Nat) (found : Bool) :=
  inactive ≥ 60 ∧ finding ≥ 60 ∧ found ∧ sinceNotice > 10
-- https://devensec.com/rules-regs/decregs602.html
--% m974-52 | 974 CMR 6.02 Abandonment, Enforcement | 停业逾70日也不自动构成弃置招牌逾期，须有认定且通知后超过十天，第十日仍在窗内 | 假定停业第60日后合法认定并随即通知，按连续停业日计，排除未经许可应立即拆除等情形
theorem delayedFinding : ¬lateRemoval 75 65 10 true ∧ lateRemoval 76 65 11 true ∧
    ¬lateRemoval 76 65 11 false := by unfold lateRemoval; decide

def deadline (closing : Nat) := min closing 1380
-- https://devensec.com/rules-regs/decregs603.html
--% m974-53 | 974 CMR 6.03 General Regulations (f) | 只在23点熄灯会违反先停用先关闭规则，恰在设施当日23点前停用时 | 同一日连续运营至停用，午夜起分钟，非定位公共安全设施所必需
theorem curfew (closing : Nat) : 1380 > deadline closing ↔ closing < 1380 := by
  unfold deadline; omega

def directionalSize (squareFeet height : Nat) := squareFeet ≤ 4 ∧ height ≤ 5
-- https://devensec.com/rules-regs/decregs603.html
--% m974-53 | 974 CMR 6.03 Type 3 On-premises directional sign | 面积恰四平方英尺仍可因高度不符，第六英尺即触发一般尺寸限制 | 英尺整数，其他条件已满足，未获特殊场地放宽；豁免申请与尺寸分别判断
theorem height (h : Nat) :
    directionalSize 4 h ∧ ¬directionalSize 4 (h+1) ↔ h=5 := by
  simp [directionalSize]; omega

-- 6.02 Administration is the general premise, with the assumption of an unrestricted reading varied.
-- https://devensec.com/rules-regs/decregs602.html
def exemptTypeThree (area : Nat) (visibility : Bool) := area ≤ 4 ∧ visibility
def mustFile (literal : Bool) (area : Nat) (visibility : Bool) :=
  literal ∨ ¬exemptTypeThree area visibility
-- https://devensec.com/rules-regs/decregs604.html
--% m974-54 | 974 CMR 6.04(2)(a) 对照 6.02 Administration | 把一般许可一律适用与按具体豁免限缩两种读法恰在合格场内指示牌上分离；面积4且不挡视线可作见证 | 限合格Type 3且无别的豁免，高度等另已满足。命题比较是否必办，不是豁免与允许自愿申请矛盾
theorem exceptionBoundary (area : Nat) (visibility : Bool) :
    (mustFile true area visibility ∧ ¬mustFile false area visibility) ↔
    area ≤ 4 ∧ visibility := by simp [mustFile,exemptTypeThree]

def literalArea (facade signArea : Nat) :=
  20 ≤ signArea ∧ signArea ≤ 100 ∧ 100*signArea ≤ 3*facade
def minimumAllowance (facade signArea : Nat) :=
  signArea ≤ 100 ∧ 100*signArea ≤ max 2000 (3*facade)
-- https://devensec.com/rules-regs/decregs604.html
--% m974-54 | 974 CMR 6.04(4)(b) Type 4 Building signs | 若20平方英尺是强制面积下限且3%是硬上限，有可行整数面积当且仅当该户立面至少667平方英尺；若20是保底额度，666也容许20 | 多租户零售服务中心，有独立外门、普通第一立面，以整数平方英尺测算，整栋总面积限制另满足，不裁定词义
theorem smallFacade (facade : Nat) :
    ((∃ s, literalArea facade s) ↔ facade ≥ 667) ∧
    minimumAllowance 666 20 ∧ ¬literalArea 666 20 := by
  refine ⟨?_,by unfold minimumAllowance; decide,by unfold literalArea; decide⟩
  constructor
  · rintro ⟨s,h,k,l⟩; omega
  · intro h; exact ⟨20,by unfold literalArea; omega⟩

-- Coordinate values encode unaffected independent legal status, not validity adjudicated by this model.
inductive Component | permit | placement | lighting deriving DecidableEq
def sever (pre : Component → Bool) (invalid i : Component) :=
  if i = invalid then false else pre i
-- https://devensec.com/rules-regs/decregs605.html
--% m974-55 | 974 CMR 6.05 Severability | 只对无效条款本身置失效，先后两次独立失效不因次序改变其余条款状态；未受影响条款也不会因此被治愈 | 以许可、布置、照明为三独立坐标，失效已外部判定，非裁判。授权页尾写4.00待核
theorem commute (v : Component → Bool) (a b i : Component) :
    sever (sever v a) b i = sever (sever v b) a i ∧
    (i ≠ a → i ≠ b → sever (sever v a) b i = v i) := by
  unfold sever; split <;> split <;> simp_all

def certificate (listed agencyAction issued : Bool) := issued || (listed && agencyAction)
-- https://devensec.com/rules-regs/decregs702.html
--% m974-57 | 974 CMR 7.02 Applicability | 无DEC直接证书时，协议列名本身不充当证书，须另有协议下的SPO/MHC行动才可据拟制路径满足 | 限区内需适当性证书的指定工程，行动资格外部认定，不判其他证书替代
theorem deemed (listed action : Bool) :
    (listed ∧ ¬certificate listed action false) ↔ listed ∧ ¬action := by
  cases listed <;> cases action <;> decide

def visibleFeature (street way park water : Bool) := street || way || park || water
-- https://devensec.com/rules-regs/decregs703.html
--% m974-58 | 974 CMR 7.03 Exterior Architectural Feature | 仅检查公共街路会漏判，恰在街路均看不见而从公共公园或公共水体可见时 | 仅第7章建筑或构筑物外部特征，例如外墙漆色；不推定实际许可结果
theorem visibilityGap (s w p h : Bool) :
    (visibleFeature s w p h ∧ ¬(s ∨ w)) ↔ ¬s ∧ ¬w ∧ (p ∨ h) := by
  cases s <;> cases w <;> cases p <;> cases h <;> decide

def documents (painting roof paintSamples roofSamples literature : Bool) :=
  (painting → paintSamples) ∧ (roof → (roofSamples ∨ literature))
-- https://devensec.com/rules-regs/decregs704.html
--% m974-59 | 974 CMR 7.04(e)–(g) | 同时重新涂装与屋面施工时，厂商资料可代替屋面样本却不能代替漆色样本 | 其余通用图费和可见专用材料资料齐全，非拆除个案
theorem samples (color : Bool) :
    documents true true color false true ↔ color := by simp [documents]

end MA.District35
#print axioms MA.District35.unified
#print axioms MA.District35.delayedFinding
#print axioms MA.District35.curfew
#print axioms MA.District35.height
#print axioms MA.District35.exceptionBoundary
#print axioms MA.District35.smallFacade
#print axioms MA.District35.commute
#print axioms MA.District35.deemed
#print axioms MA.District35.visibilityGap
#print axioms MA.District35.samples
