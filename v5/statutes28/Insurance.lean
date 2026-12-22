import Std
namespace Statutes28

abbrev compelAddition (eligible heard rejectedAddition unreasonable : Bool) (appellant rating : Nat) :=
 eligible=true ∧ heard=true ∧ rejectedAddition=true ∧ unreasonable=true ∧ min appellant rating ≥ 10
--@ 38206|拒绝增列不合理时，两方书面通知合计二十日不保证可直接命令增列；两方都十日也不能将该救济扩及单纯变更|会员或订户上诉，听证已开，增列为裁量性，其他复议令另处
theorem doubleNotice : 9+11=20 ∧ ¬compelAddition true true true true 9 11 ∧
 compelAddition true true true true 10 10 ∧ ¬compelAddition true true false true 10 10 := by decide

def suspension (missedExtendedDeadline expired appealed affirmed hearing findingsOrder : Bool) (days : Nat) :=
 missedExtendedDeadline && (if appealed then affirmed else expired) && hearing && findingsOrder && decide (days≥10)
--@ 38923|评级组织未遵命且上诉后，仅原上诉期届满与十日听证程序齐备仍不足以停牌，命令获维持才能通过该门槛|有效期限含展期，特定指控书面通知及附认定书面令，裁量非必然；未建后续撤销
theorem appealStay (days : Nat) (h : days≥10) :
 ¬suspension true true true false true true days ∧ suspension true true true true true true days ∧
 suspension true true false false true true days := by simp [suspension,h]

def associationDefense (solelyByOffice goodFaith withinDuty causedWillful causedWanton : Bool) :=
 solelyByOffice && goodFaith && withinDuty && !(causedWillful || causedWanton)
--@ 38950|即使未认定故意，若损害由恣意不当行为造成即不得据本条主张仅因任职而免责|受列举身份限制，免责失败不推出责任成立
theorem wanton (faith duty : Bool) : ¬associationDefense true faith duty false true := by
 simp [associationDefense]

abbrev availableAsset (acquisition years : Nat) (fully : Bool) := acquisition≥100000 ∧ years≤10 ∧ fully=true
--@ 39141|设备成本恰达十万而摊销恰十年可计，成本增加不弥补摊销期限超标，满足期限也不能弥补未全额摊销安排|非营利医院服务法人购置电子数据处理设备，计入为可选
theorem amortization (extra : Nat) :
 availableAsset 100000 10 true ∧ ¬availableAsset (100000+extra) 11 true ∧ ¬availableAsset 100000 9 false := by
 simp [availableAsset]

def noExtra (delivered issued renewed coveredII costShared statutoryPartial remainder : Bool) :=
 (delivered || issued || renewed) && coveredII && costShared && statutoryPartial && remainder
--@ 39289|只在州内续保的证书也受剩余处方追加收费禁令约束，即便原证书在州外签发交付；未取余量不触发该分支|合格医疗服务协议及受保II类麻醉药，依94C第18条取得部分，不免首次费用
theorem renewal (filled : Bool) : noExtra false false true true true true filled ↔ filled=true := by
 simp [noExtra]

def hospice (group alive terminal appropriate primary treating equivalent : Bool) (months : Nat) :=
 group && alive && terminal && appropriate && (primary || treating) && equivalent && decide (months≤6)
--@ 39462|团体合同下主治医生可独立授权，恰六个月仍在寿命界线内；任一授权都不能代替同等服务条件|病人生存期间，法定临终服务，医学预估与适宜判断外给
theorem attending (equivalent : Bool) :
 (hospice true true true true false true equivalent 6 ↔ equivalent=true) ∧
 ¬hospice true true true true true true equivalent 7 := by simp [hospice]

abbrev funeralAllowance (bylaw : Bool) (benefit applied net : Nat) :=
 bylaw=true ∧ applied≤300 ∧ applied≤benefit ∧ net=benefit-applied
--@ 39639|章程授权且按规定扣除时，丧葬支出与净死亡给付守恒，净额最低为原额减三百美元的非负部分|适格已发生丧葬费，以整美元为单位，仅证明下界
theorem netBenefit (b a n : Nat) (h : funeralAllowance true b a n) :
 n+a=b ∧ n≥b-300 := by unfold funeralAllowance at h;omega

def feeRules (sameClassUniform connectorOps additionalSubOps : Bool) :=
 (sameClassUniform && connectorOps, additionalSubOps)
--@ 39691|同类计划附加费即使用于管理也不得差别适用，分平台为自身额外运营成本收费不补正主平台差别收费|本项并列用途及统一要求，子平台单独收费；不比较不同产品类别
theorem additionalFees : feeRules false true true = (false,true) ∧
 feeRules true true false = (true,false) := by decide


abbrev effectiveSuspension (start limitTime now : Nat) (suspensionChanged underlyingChanged : Bool) :=
 start≤now ∧ now<limitTime ∧ suspensionChanged=false ∧ underlyingChanged=false
--@ 38923|已经生效的停牌即使固定期间尚未届满，作为基础的命令被撤销也会终止原停牌|已合法作成且主管未另改停牌，limitTime为期间外首时点，不排除另发新令
theorem extinguished (s t u : Nat) (h : s≤t) (l : t<u) :
 effectiveSuspension s u t false false ∧ ¬effectiveSuspension s u t false true := by
 simp [effectiveSuspension,h,l]

end Statutes28
#print axioms Statutes28.doubleNotice
#print axioms Statutes28.appealStay
#print axioms Statutes28.wanton
#print axioms Statutes28.amortization
#print axioms Statutes28.renewal
#print axioms Statutes28.attending
#print axioms Statutes28.netBenefit
#print axioms Statutes28.additionalFees
#print axioms Statutes28.extinguished
