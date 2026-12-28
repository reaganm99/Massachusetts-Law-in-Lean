import Std

namespace MA.Tenancy53

-- 760 CMR 47. "Applicant" is the term used in this regulation for
-- financial assistance. It does not mean a family applying for a unit.
abbrev aidLease (discretionary : Bool) (price market : Nat) :=
  discretionary=true ∧ price<market
abbrev leaseRequest (submitted administered discretionary : Bool) (price market : Nat) :=
  submitted=true ∧ administered=true ∧ aidLease discretionary price market
abbrev requiredReview (mcad ag courts informed : Bool) :=
  mcad=true ∧ ag=true ∧ courts=true ∧ informed=true

--@ 15631 15632 15633 | 同一政府不动产的裁量租赁，申请已交且由主管机关管理时，低于市价触发资助审查路径，恰为市价不触发这一项 | 仅租赁一项，无法定必给义务，非普通住户求租，也无其他独立援助
theorem belowMarket (m : Nat) :
    leaseRequest true true true m (m+1) ∧
    ¬leaseRequest true true true m m ∧ ¬leaseRequest true true false m (m+1) ∧
    requiredReview true true true true ∧ ¬requiredReview true false true true := by
  simp [leaseRequest,aidLease,requiredReview]

--@ 15633 | 适用的资助审查须兼顾反歧视委员会、总检察长两路取资与判决检索，告知义务不能替代任一项 | 固定适用并在准备授予资助决定，未将可选因素变成必须拒绝的门槛
theorem twinAuthorities (m a j : Bool) :
    (requiredReview m a j true ↔ m=true ∧ a=true ∧ j=true) ∧
    ¬requiredReview true true true false := by simp [requiredReview]

abbrev finalBarrier (final health safety welfare effort : Bool) :=
  final=true ∧ ¬((health=true ∨ safety=true ∨ welfare=true) ∧ effort=true)
abbrev looseBarrier (final health safety welfare effort : Bool) :=
  final=true ∧ ¬(health=true ∨ safety=true ∨ welfare=true ∨ effort=true)
abbrev conditionalConsideration (apparent consulted assists : Bool) :=
  apparent=true ∧ consulted=true ∧ assists=true

--@ 15633 | 表面违反时可考虑附条件资助，已正式终局确认时，纵有有利条件亦不能替代真诚协商努力 | 假设已咨询，主管认定条件有助于履行；正式认定由有权机关作出，不把解除禁止当作必须授予
theorem apparentVersusFinal :
    conditionalConsideration true true true ∧ ¬conditionalConsideration true true false ∧
    finalBarrier true false true false false ∧ ¬finalBarrier true false true false true ∧
    finalBarrier true false false false true := by decide

--@ 15633 | 把公共必要性与真诚努力错接为任一即可，错放恰发生在终局违规且两项仅一项成立 | 必要性由主管认定，健康、安全、福利内部为择一，努力指与法定执法机关达成协议的真诚且协同努力
theorem exceptionScope (f h s w e : Bool) :
    (finalBarrier f h s w e ∧ ¬looseBarrier f h s w e) ↔
      f=true ∧ ((h=true ∨ s=true ∨ w=true) ↔ e=false) := by
  cases f <;> cases h <;> cases s <;> cases w <;> cases e <;> decide

abbrev residentialConditions (special writtenPlan list data otherMeasures : Bool) :=
  writtenPlan=true ∧ list=true ∧ data=true ∧ (special=false → otherMeasures=true)

--@ 15633 15637 | 第689项目免于另一项积极措施仍须适用的书面方案批准，另满足终局例外不能补缺 | 申请人开发住宅、同时适用(a)各项，书面批准先于提供资助，区分授予与实际提供
theorem narrowExemption :
    ¬finalBarrier true true false false true ∧
    ¬residentialConditions true false true true true ∧
    residentialConditions true true true true false ∧
    ¬residentialConditions false true true true false := by decide

abbrev affirmativeProgram (appropriate consistent : Bool) :=
  appropriate=true ∧ consistent=true
abbrev staffPlan (goals review remediate ongoing officer : Bool) :=
  goals=true ∧ review=true ∧ remediate=true ∧ ongoing=true ∧ officer=true

--@ 15630 15634 | 一般补救方案受适宜性及法律一致性限制，既定用人计划中的持续审查不能由任命多元化官员代替 | 假设已识别不具代表性的人员结构，补救依法适当，未设人口配额或自动录用
theorem personnelPlan :
    affirmativeProgram true true ∧ ¬affirmativeProgram true false ∧
    staffPlan true true true true true ∧ ¬staffPlan true true true false true ∧
    ¬staffPlan true true false true true := by decide

abbrev contractService (publicBody quasiPublic nonprofit contracted : Bool) :=
  (publicBody=true ∨ quasiPublic=true ∨ nonprofit=true) ∧ contracted=true
abbrev serviceConduct (biased facilitiesUsed sanction clause : Bool) :=
  biased=false ∧ facilitiesUsed=false ∧ sanction=false ∧ clause=true

--@ 15630 15635 | 受托非营利机构实际服务无歧视仍须合同载明执行条文，不能用条款掩盖有歧视效果的安排 | 固定此类部门服务，公共援助身份限住房，未将未列举主体视为免除其他法定义务
theorem serviceAndClause :
    contractService false false true true ∧ ¬contractService false false true false ∧
    ¬serviceConduct false false false false ∧ ¬serviceConduct false false true true ∧
    serviceConduct false false false true := by decide

abbrev noticeTargets (unionRelation unionNotice mcad supplierOffice diversityOfficer : Bool) :=
  (unionRelation=true → unionNotice=true) ∧ mcad=true ∧ supplierOffice=true ∧ diversityOfficer=true

--@ 15636 | 获资助项目的承包商没有所列工会协议时仍需书面通知三个机构，若有协议则工会通知另加 | 限成功申请人使用裁量资助的施工合同，工会、团体或兄弟会在例中归为单一关系
theorem noticesWithoutUnion (u notified : Bool) :
    (noticeTargets u notified true true true ↔ (u=false ∨ notified=true)) ∧
    ¬noticeTargets u notified true false true := by cases u <;> cases notified <;> decide

abbrev responseTrigger (notWarranted needInvest appropriateInvest : Bool) :=
  notWarranted=true ∨ needInvest=true ∨ appropriateInvest=true
abbrev answerAndRefer (written referred : Bool) := written=true ∧ referred=true

--@ 15638 | 不宜由本部门行动和执法机关需进一步调查可分别触发，书面告知与适当转介并列 | 已有证据并书面投诉，适当承接机构明确，是否建议强制程序另属裁量
theorem separateComplaintRoutes :
    responseTrigger true false false ∧ responseTrigger false true false ∧
    responseTrigger false false true ∧ ¬responseTrigger false false false ∧
    ¬answerAndRefer true false ∧ ¬answerAndRefer false true ∧ answerAndRefer true true := by decide

end MA.Tenancy53
#print axioms MA.Tenancy53.belowMarket
#print axioms MA.Tenancy53.twinAuthorities
#print axioms MA.Tenancy53.apparentVersusFinal
#print axioms MA.Tenancy53.exceptionScope
#print axioms MA.Tenancy53.narrowExemption
#print axioms MA.Tenancy53.personnelPlan
#print axioms MA.Tenancy53.serviceAndClause
#print axioms MA.Tenancy53.noticesWithoutUnion
#print axioms MA.Tenancy53.separateComplaintRoutes
