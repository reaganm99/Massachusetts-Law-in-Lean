import Std
namespace MABoards
def perfusion (listed physicianOrder physicianSupervision : Bool) := listed && physicianOrder && physicianSupervision
-- @ 10492|列举活动即使受医师监督仍有医师医嘱条件|仅定义内两项要求
theorem orderRequired : ¬ perfusion true false true ∧ perfusion true true true := by decide
def temporaryPerfusion (responsibleFull : Bool) (days : Nat) := responsibleFull && decide (days ≤ 14)
-- @ 10495|临时灌注服务全年十四日以内仍要求承担责任的全证合作者|假定符合其他临时执业条件
theorem annualLimit : ¬ temporaryPerfusion false 14 ∧ ¬ temporaryPerfusion true 15 ∧ temporaryPerfusion true 14 := by decide
def student (assigned onDuty sameRoom immediate : Bool) := assigned && onDuty && sameRoom && immediate
-- @ 10503|被指派督导者即使在岗可立即到场也不能省去同室要求|仅学生督导位置，其他培训要件外置
theorem room : ¬ student true true false true := by decide
def continuance (written notice granted : Bool) (business : Nat) := decide (business ≤ 7) || (written && notice && granted)
-- @ 10509|停牌后第八工作日听证不能仅凭已书面申请并通知检方解释延期|只测通常期限或已准许且合法延期
theorem delay : ¬ continuance true true false 8 ∧ continuance true true true 8 := by decide
abbrev contact (longest : Nat) := longest ≥ 50
-- @ 10511|两段分开的25分钟相加不能满足连续学习单位|时间输入为最长连续段
theorem continuity : ¬ contact (max 25 25) ∧ contact (25+25) := by decide
def nutritionDegree (school program recognized : Bool) := (school || program) && recognized
-- @ 10512|认可认证机构认证学位课程可走学位接受路径|只看该认证路径，不排除酌定抵扣
theorem accredited : nutritionDegree false true true ∧ ¬ nutritionDegree false true false := by decide
abbrev standardUnits (n minutes : Nat) := n ≥ 30 ∧ minutes ≥ n*50
-- @ 10519|普通营养继续教育两年三十单位至少需1500分钟|不重叠且无替代批准，主题合格
theorem dietTime (n t : Nat) (h : standardUnits n t) : t ≥ 1500 := by unfold standardUnits at h; omega
def dietRecord (first last : Nat) := max first last + 5
-- @ 10526|专业接触再发生会推迟营养记录最早五年终点|周年坐标，不推自动销毁
theorem renewal (a b : Nat) (h : b > a) : dietRecord a b > a+5 := by unfold dietRecord;omega
abbrev serviceCap (first second : Nat) := first ≤ 100 ∧ second ≤ 100
-- @ 10530|两违章服务时数合计未过二百仍可能单项超限|处分由委员会裁量
theorem individualCap : serviceCap 100 100 ∧ ¬ serviceCap 101 99 := by decide
def chairMassage (clothed seated reclining prone : Bool) := clothed && seated && !(reclining || prone)
-- @ 10531|穿衣但躺靠姿势不属椅式按摩定义|仅法定姿势条件
theorem upright : ¬ chairMassage true true true false ∧ chairMassage true true false false := by decide
abbrev massageStudy (total theory massage : Nat) := total ≥ 650 ∧ theory ≥ 300 ∧ massage ≥ 150
-- @ 10532|理论技术三百课时内部仍有一百五十按摩子项|单纯课堂路径，其他科目外置
theorem nested : ¬ massageStudy 650 300 149 ∧ massageStudy 650 300 150 := by decide
def massageCE (newFirst reciprocal : Bool) (lastYear : Nat) := (newFirst && !reciprocal) || decide (lastYear ≥ 3)
-- @ 10540|新领非互认证首续期享延后，互认证不能借此免三小时|近十二个月，其他豁免另计
theorem reciprocity : massageCE true false 0 ∧ ¬ massageCE true true 0 := by decide
def publicSession (age : Nat) (writtenParent guardian : Bool) := (decide (age ≥ 18),decide (age < 18) && !(writtenParent || guardian))
-- @ 10547|公共活动未成年客户无免记录待遇，监护人书面许可只解决许可项|二元分别为免记录与欠许可
theorem publicMinor : publicSession 17 false true = (false,false) ∧ publicSession 17 false false = (false,true) ∧ publicSession 18 false false = (true,false) := by decide
def partnerReport (general : Bool) (basisPoints : Nat) := general || decide (basisPoints ≥ 500)
-- @ 10551|有限合伙一般合伙人不适用有限合伙人百分之五起点|份额基点
theorem partner : partnerReport true 100 ∧ ¬ partnerReport false 499 ∧ partnerReport false 500 := by decide
def genetics (fullCounselor physician certified assesses : Bool) := (fullCounselor || physician && certified) && assesses
-- @ 10558|遗传咨询一般督导由医师担任时需当前ABMG认证，全证咨询师另有路径|评估责任须满足，不要求在场
theorem abmg : genetics true false false true ∧ ¬ genetics false true false true := by decide
def supervisorSwitch (written approved : Bool) (days : Nat) := (written && decide (days ≤ 15), !approved)
-- @ 10562|临时遗传咨询师更换督导及时书面通知仍须暂停至继任文件获批|原关系已结束，二元为及时和暂停
theorem gapPractice : supervisorSwitch true false 10 = (true,true) := by decide
def closeInvestigation (docketed listedReason : Bool) := !docketed && listedReason
-- @ 10570|已有正式立案投诉不能再据未立案调查分支结案|交叉事由4.04外置，结案酌定
theorem preComplaint : ¬ closeInvestigation true true ∧ closeInvestigation false true := by decide
def residential (dwelling accessory : Bool) (principalStories : Nat) := (dwelling || accessory) && decide (principalStories ≤ 3)
-- @ 10575|三层住宅附属构筑物可纳入住宅定义，四层住宅本体不属|层数取主体住宅
theorem accessory : residential false true 3 ∧ ¬ residential true false 4 := by decide
def master (journey : Bool) (work : Nat) (approvedCourse : Bool) := journey && (decide (work ≥ 2000) || approvedCourse)
-- @ 10576|认可四十小时课程可替代二千工时但不替代技工资格|两年内有效凭证，申请其他项外置
theorem masterCourse : master true 0 true ∧ ¬ master false 2000 true := by decide
def educationStatus (separatelyPromulgated : Bool) : Option Bool := if separatelyPromulgated then none else some false
-- @ 10584|仅有未来教育计划不足以产生本版强制继续教育要求|若另有修法则返回未知
theorem futureRule : educationStatus false = some false ∧ educationStatus true = none := by decide
def distinctSupervision (assign : Nat → Nat) := ∀ i j, i ≠ j → assign i ≠ assign j
-- @ 10586|同一师傅雇多名学徒须分别配督导，单一共享不满足|仅核分别指派，不解释比例方向
theorem shared (id : Nat) : ¬ distinctSupervision (fun _ => id) := fun h => h 0 1 (by decide) rfl
def additionalCode (withinScope otherRequirement conflict : Bool) := withinScope && otherRequirement && !conflict
-- @ 10589|执照范围内补充建筑规范仅在不冲突时按此项纳入|冲突事实外置，不判上位法
theorem codes : additionalCode true true false ∧ ¬ additionalCode true true true := by decide
def entity (recognized : Bool) (character : Nat → Prop) := recognized = true ∧ ∀ i, i < 2 → character i
-- @ 10590|已获认可的双负责人实体仍需两人品行达标|只核组织及品行
theorem principals (good : Nat → Prop) (h : ¬good 1) : ¬entity true good := fun ok => h (ok.2 1 (by decide))
def schoolPremises (plan occupancy equivalent : Bool) := plan && (occupancy || equivalent)
-- @ 10595|市政替代表格可替代占用证但不替代平面图|任一教学地点
theorem equivalentForm : schoolPremises true false true ∧ ¬ schoolPremises false false true := by decide
abbrev emergencyWork (days buildings permits : Nat) := days ≤ 2 ∧ permits ≥ buildings
-- @ 10597|紧急施工两工作日内取得一证不足覆盖两栋建筑|仅需许可工程，每栋独立许可为必要条件
theorem buildings : ¬ emergencyWork 2 2 1 ∧ emergencyWork 2 2 2 := by decide
end MABoards
#print axioms MABoards.orderRequired
#print axioms MABoards.annualLimit
#print axioms MABoards.room
#print axioms MABoards.delay
#print axioms MABoards.continuity
#print axioms MABoards.accredited
#print axioms MABoards.dietTime
#print axioms MABoards.renewal
#print axioms MABoards.individualCap
#print axioms MABoards.upright
#print axioms MABoards.nested
#print axioms MABoards.reciprocity
#print axioms MABoards.publicMinor
#print axioms MABoards.partner
#print axioms MABoards.abmg
#print axioms MABoards.gapPractice
#print axioms MABoards.preComplaint
#print axioms MABoards.accessory
#print axioms MABoards.masterCourse
#print axioms MABoards.futureRule
#print axioms MABoards.shared
#print axioms MABoards.codes
#print axioms MABoards.principals
#print axioms MABoards.equivalentForm
#print axioms MABoards.buildings
