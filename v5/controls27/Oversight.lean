import Std
namespace MA.Controls27
def inspector (filed posted : Bool) := filed && posted
--@ 13042|conspicuous place|动物检查员向市镇书记备案不能替代显著位置张贴|仅本章副本公示义务|+A(a,N(b),N(A(a,b)))
theorem conspicuous : inspector true true ∧ ¬ inspector true false ∧ ¬ inspector false true := by decide
def annual (novemberDay lead : Nat) (correctForm : Bool) :=
  correctForm && (decide (novemberDay ≤ 1) || decide (60 ≤ lead))
--@ 13093|November 1st|警卫犬经营许可十一月一日截止，迟件须提前开业60天|限十一月有效日期，迟件按至少60天，表格已核，不保证发证|+A(x==2,y==59,N(O(x<=1,y>=60)))
theorem lateApplication : annual 1 59 true ∧ ¬ annual 2 59 true ∧ annual 2 60 true := by decide
def coupon (days : Nat) (description area product before after cost : Bool) :=
  decide (30 ≤ days) && description && area && product && before && after && cost
--@ 13099|price analysis|牛奶券活动至少提前30天通知，价格分析须含活动前后价格及活动成本|描述含类别与提供方式|+A(x==30,a,b,c,d,e,N(f),N(A(a,b,c,d,e,f)))
theorem prices : coupon 30 true true true true true true ∧
    ¬ coupon 30 true true true true true false ∧ ¬ coupon 29 true true true true true true := by decide
def cattle (showOnly immediate waybill identified : Bool) :=
  let broad := immediate && waybill && identified
  (showOnly || broad,broad)
--@ 13221|exhibition purposes only|仅展览情形免事前通知但不当然免证书核验，另一路径须符合法定用途及凭据|限第7款两类例外，识别凭据外判|-A(a,N(b),c,d,A(b,c,d))
theorem scope : cattle true false true true = (true,false) ∧ cattle false true true true = (true,true) ∧
    cattle false true false true = (false,false) := by decide

def releaseGate (days : Nat) (identified searchKin identifyEfforts documentation : Bool) :=
  decide (14 ≤ days) && (if identified then searchKin else identifyEfforts && documentation)
--@ 14309|two weeks from the date|法医署收到后两周，已识别无人认领与未识别分支分别要求寻亲通知努力和身份查证记录|原PDF 2.04并入2.03节点，假定署保管且状态持续，转交DTA属裁量|+A(x==14,a,N(b),c,d,N(z.If(a,b,A(c,d))))
theorem alternativePrerequisites : releaseGate 14 false false true true ∧
    ¬ releaseGate 14 true false true true ∧ ¬ releaseGate 13 false true true true := by decide
def compensation (completedDocumented : Nat) := 50*completedDocumented
--@ 14322|each completed examination|已完成检查的地区法医或法医调查员提交材料满意后每增加一件补偿50美元|按法医署已收到满意材料的检查计，不含家属付款|-(50*(x+1)!=50*x+50)
theorem documented (done : Nat) : compensation (done+1) = compensation done + 50 := by
  simp [compensation,Nat.mul_add]
def captain (special relevant active : Bool) (presented : Nat) :=
  (if special then relevant else decide (3 ≤ presented)) && !active
--@ 14337|Specialized Position|州警上尉普通岗位至少报三人，专岗相关性取代人数，但仍排除严重违纪在查人选|限定初审候选人，未处理后续恢复|+A(x==2,a,b,N(c),z.If(a,b,x>=3))
theorem specialty : captain true true false 2 ∧ ¬ captain false true false 2 ∧
    ¬ captain true true true 3 := by decide
def retro (unfounded exonerated promoted : Bool) := (unfounded || exonerated) && promoted
--@ 14343|pay grade will be retroactive|州警中尉或警长调查无根据或免责且随后晋升才触发职级薪级追溯|追溯至无指控本应晋升日，反事实日期外判|-A(O(a,b),N(c),A(O(a,b),c))
theorem subsequent : retro false true true ∧ ¬ retro false true false ∧ ¬ retro false false true := by decide
def citation (general buildingInspector accessDelegate accessCase : Bool) :=
  general || ((buildingInspector || accessDelegate) && accessCase)
--@ 14397|Public Warehouses|建筑部门检查员仅凭该身份可签无障碍事项通知，不能签公共仓库事项通知|仅比较2a及2b，general为专员或其受托人|+A(N(a),b,N(c),O(a,b,c),N(a))
theorem subjectMatter : citation false true false true ∧ ¬ citation false true false false ∧
    citation true false false false := by decide
def vendor (renewal initialForm renewalForm prints : Bool) (current : Nat) :=
  (if renewal then renewalForm else initialForm) && prints && decide (current = 2)
--@ 14421|two current photographs|冰品车初次申请与续证均须指纹及两张近照，表格分别指定|仅检验正好提交两张的法定清单，不判断多交后果|+A(a,b,N(c),d,x==2,N(z.If(a,c,b)))
theorem forms : vendor false true false true 2 ∧ ¬ vendor true true false true 2 ∧
    ¬ vendor true false true false 2 := by decide
def gross (expired received outOfService : Nat) :=
  100 * (min received outOfService - expired)
--@ 14424|whichever comes first|无有效证书电梯按日100美元，书面申请收件和合规停用取早，推迟后者不影响已先收件情形|不含停止日，持续视为运行，未施加143章65条总上限或减免|-A(x>=0,x<=y,y<=w,u>=0,100*(mn(y,w+u)-x)!=100*(y-x))
theorem stopped (start r o n : Nat) (h : r ≤ o) : gross start r (o+n) = gross start r o := by
  unfold gross;omega
-- Incorporation of a specific external edition only.
def materials (inScope : Bool) (year : Nat) (a b c d : Bool) :=
  inScope && decide (year = 2021) && a && b && c && d
--@ 14450|Parts A B C and D|适用制造建造项目核材料引用清单，缺D部分或以新版替代不等于本条明列版本|仅核对所引II卷2021版四部分完整性，不声称逐项适用|+A(x==2021,a,b,c,N(d),N(A(a,b,c,d)))
theorem parts : materials true 2021 true true true true ∧ ¬ materials true 2021 true true true false ∧
    ¬ materials true 2023 true true true true := by decide
def qualifications (covered : Bool) (sectionId year : Nat) :=
  covered && decide (sectionId = 9 ∧ year = 2021)
--@ 14451|2021 ASME|资格标准援引必须同时匹配第IX卷与2021年版，单独年份或卷次不能识别本条版本|仅146章范围内的法源识别，未核外部标准内容|-A(x!=9,y==2021,A(x==9,y==2021))
theorem incorporation : qualifications true 9 2021 ∧ ¬ qualifications true 2 2021 ∧
    ¬ qualifications true 9 2023 := by decide
def records (materials credentials permanent : Bool) := materials && credentials && permanent
--@ 14476|Permanent records|受规管设施永久追溯材料档案不能替代法定人员资格记录|仅第2款，假定存在适用III卷事项，现场保存另审|+A(a,N(b),c,N(A(a,b,c)))
theorem traceability : ¬ records true false true ∧ records true true true ∧ ¬ records true true false := by decide
end MA.Controls27
#print axioms MA.Controls27.conspicuous
#print axioms MA.Controls27.lateApplication
#print axioms MA.Controls27.prices
#print axioms MA.Controls27.scope
#print axioms MA.Controls27.alternativePrerequisites
#print axioms MA.Controls27.documented
#print axioms MA.Controls27.specialty
#print axioms MA.Controls27.subsequent
#print axioms MA.Controls27.subjectMatter
#print axioms MA.Controls27.forms
#print axioms MA.Controls27.stopped
#print axioms MA.Controls27.parts
#print axioms MA.Controls27.incorporation
#print axioms MA.Controls27.traceability
