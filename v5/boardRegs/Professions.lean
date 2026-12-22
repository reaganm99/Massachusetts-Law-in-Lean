import Std
namespace MABoards
abbrev meetingQuota (regular special : Nat) := regular + special ≥ 2 ∧ regular ≥ 2
-- @ 10073|特别会议再多也不补足两次例会|仅年频次
theorem regularDuty (s : Nat) : ¬ meetingQuota 1 s := by unfold meetingQuota; omega
def engineer (total familiarPE : Nat) (currentSupervisor : Bool) := decide (total ≥ 5 ∧ familiarPE ≥ 3) && currentSupervisor
-- @ 10081|五封推荐三封来自熟悉工作工程师仍需现任主管|不强定主管与三人互斥
theorem reference : ¬ engineer 5 3 false ∧ engineer 5 3 true := by decide
def dualPay (parties : Nat) (concurrent sameProject writtenToAll : Bool) := decide (parties > 1) && concurrent && sameProject && !writtenToAll
-- @ 10091|同项目并行服务多方报酬禁令有向全体利害关系人充分书面披露例外|不排除其他利益冲突禁令
theorem disclosure (p : Nat) : dualPay p true true false ↔ p > 1 ∧ ¬ dualPay p true true true := by simp [dualPay]
def monument (years : Nat) (stable detectable identifiable : Bool) := decide (years ≥ 25) && stable && detectable && identifiable
-- @ 10100|通常寿命达25年但无法按常规测量技术发现仍不满足|仅四项必要条件
theorem marker (n : Nat) : ¬ monument n true false true := by simp [monument]
def unregistered (offer work registered validTemporary : Bool) := (offer || work) && !(registered || validTemporary)
-- @ 10109|州内仅提出工程服务也触发无证规则，有效临时许可排除此项|假设无另定豁免
theorem temporary : unregistered true false false false ∧ ¬ unregistered true false false true := by decide
def restored (elapsed : Nat) (hearing : Option Nat) := decide (elapsed > 7) && !(hearing.any fun d => decide (d ≤ 7))
-- @ 10117|紧急停牌后第八日才听证与根本未听证都触发视为恢复|只看必要性听证期限
theorem deemed : restored 8 none ∧ restored 8 (some 8) ∧ ¬ restored 8 (some 7) := by decide
def denyMissing (elapsed : Nat) (received : Option Nat) := elapsed > 6 ∧ ∀ m, received = some m → m > 6
-- @ 10122|书面补正通知满六个月仍未收件，逾期收件不消除拒绝条件|仅本项，不推及时必准
theorem deficiency (n : Nat) (h : n > 6) : denyMissing n (some n) := by
  refine ⟨h,?_⟩
  intro m eq
  cases eq
  exact h
def psychCredits (ordinary publications : Nat) := ordinary + min publications 10
-- @ 10134|出版物最多抵十小时，满足二十小时要求至少另有十小时|每两年，合资格出版物，无减免
theorem publicationFloor (x y : Nat) (h : psychCredits x y ≥ 20) : x ≥ 10 := by unfold psychCredits at h; omega
abbrev sectionCredit (release now : Nat) := release ≤ now ∧ now < release+30
-- @ 10142|不同科目以各自放分为起点，可能一科过期另一科仍有效|无过渡规则，避开届满当日
theorem staggered (d : Nat) : ¬ sectionCredit d (d+31) ∧ sectionCredit (d+2) (d+31) := by unfold sectionCredit; omega
abbrev associates (owners licensedFullTime : Nat) := owners ≥ 2 ∨ (owners = 1 ∧ licensedFullTime ≥ 1)
-- @ 10158|单人事务所用合伙暗示名称须有持证全职雇员才过人数门槛|仍须书面报批
theorem singleCPA (staff : Nat) : associates 1 staff ↔ staff ≥ 1 := by unfold associates; omega
abbrev cpaCover (persons licensed perClaim annual : Nat) :=
 (perClaim ≥ 100000*persons ∧ annual ≥ 300000*licensed) ∨ (perClaim ≥ 600000 ∧ annual ≥ 2000000)
-- @ 10160|七人均持证LLP可用固定保额满足要求而低于逐人标准|只核金额，不涉保单除外
theorem fixedRoute (n : Nat) (h : n ≥ 7) : cpaCover n n 600000 2000000 ∧ 600000 < 100000*n ∧ 2000000 < 300000*n := by unfold cpaCover;omega
def examGate (maAttorney goodStanding : Bool) (months : Nat) := (maAttorney && goodStanding, decide (months > 24))
-- @ 10161|本州合格律师考试豁免与教育证明逾期可以并存|不推免除其他资格
theorem attorney : examGate true true 25 = (true,true) ∧ examGate false true 25 = (false,true) := by decide
def lateReport (maOrUS equivalentOther : Bool) (days : Nat) := (maOrUS || equivalentOther) && decide (days > 30)
-- @ 10162|其他辖区定罪按本州犯罪等价性区分30日迟报|等价性为输入，轻罪也可触发
theorem outside : lateReport false true 31 ∧ ¬ lateReport false false 31 := by decide
abbrev locations (active : Nat) (licensed : Nat → Prop) := ∀ i, i < active → licensed i
-- @ 10163|学校多址经营任一地址未单独授权即不足|假定各授权在两年有效期内
theorem secondSite (ok : Nat → Prop) (h : ¬ ok 1) : ¬ locations 2 ok := fun all => h (all 1 (by decide))
abbrev course (hours years : Nat) := (hours ≥ 12, years ≥ 3)
-- @ 10164|完成12小时不消灭学校三年保存义务|前项按持证人后项按学校，通常续期
theorem distinctDuties (n : Nat) (h : n ≥ 12) : (course n 2).1 ∧ ¬ (course n 2).2 := ⟨h,by simp⟩
def outState (owner developer written : Bool) (days : Nat) := (owner || developer) && !(written && decide (days ≤ 7))
-- @ 10165|代理州外项目开发商在第七日仅口头通知仍欠缺|自接受客户起算
theorem clientNotice : outState false true false 7 ∧ ¬ outState false true true 7 := by decide
def rental (charges firstMeeting written feeTerms noLeaseTerms : Bool) := !charges || (firstMeeting && written && feeTerms && noLeaseTerms)
-- @ 10166|收租房服务费时首次面谈书面告知仍须涵盖租赁不成立时的费用安排|仅本规则通知项目，不推收费合法
theorem noLease : ¬ rental true true true true false ∧ rental true true true true true := by decide
def school (specifiedDegree accredited approvedAlternative : Bool) := specifiedDegree && accredited || approvedAlternative
-- @ 10169|认可院校定义有委员会另行批准路径|合格学位含法列专业
theorem alternateSchool (d a : Bool) : school d a true := by simp [school]
abbrev scienceRoute (basicCredits fullMonths : Nat) := basicCredits ≥ 30 ∧ fullMonths ≥ 12
-- @ 10171|基础科学学分超过30不能代替一年全职等效经验|限学士路径c，无酌情折算
theorem notFungible (credits : Nat) : ¬ scienceRoute credits 11 := by unfold scienceRoute;omega
abbrev remedy (decisionToCompletionMonths verificationDays : Nat) := decisionToCompletionMonths ≤ 12 ∧ verificationDays ≤ 60
-- @ 10178|善意培训被否后一年内补完仍可能逾60日证明期限|从完成日另计，月份为周年
theorem twoClocks : ¬ remedy 11 61 ∧ remedy 11 60 := by decide
abbrev vetLLC (n occurrence aggregate : Nat) := occurrence ≥ 50000*n ∨ aggregate ≥ 150000*n
-- @ 10181|兽医LLC按持证雇员或高管人数算，累计保额达标可单独过关|人数去重，金额条件
theorem aggregateAlternative (n x : Nat) : vetLLC n x (150000*n) := Or.inr (Nat.le_refl _)
def fullFacility (hospital medicalCenter suggestsFull : Bool) := hospital || medicalCenter || suggestsFull
-- @ 10182|未用医院或医疗中心字样，其他公告暗示全套常规服务也触发全服务机构定义|称谓按公告含义，非服务事实
theorem fullByNotice : fullFacility false false true ∧ ¬ fullFacility false false false := by decide
abbrev vetRoute (cycles : Nat) := cycles < 3 ∨ cycles > 3
-- @ 10187|停用恰好三周期未落入复活条两个明文分支|文字空档，不推无法复活
theorem gap (c : Nat) : ¬ vetRoute c ↔ c = 3 := by unfold vetRoute; omega
abbrev permitMonths (prior ext : Nat) := ext ≤ 6 ∧ prior + ext ≤ 12
-- @ 10191|临时许可已超六个月即不能再完整延六个月|假定通过认可考试，续期酌定
theorem vetExtension (prior : Nat) : permitMonths prior 6 ↔ prior ≤ 6 := by unfold permitMonths;omega
def hoursInfo (oral written posted telephone : Bool) := (oral || written || posted) && telephone
-- @ 10197|诊所服务时段信息可用张贴渠道但仍须电话提供|按并列连接词读法
theorem telephoneRequired (o w p : Bool) : ¬ hoursInfo o w p false := by simp [hoursInfo]
def vetPrescription (professional relationship : Bool) := professional && relationship
-- @ 10198|在执业范围内也不得跳过真实兽医客户患者关系条件|仅管制物品必要条件
theorem relationship : ¬ vetPrescription true false := by decide
abbrev veterinaryCE (units noninteractiveHours : Nat) := units ≥ 15 ∧ noninteractiveHours ≤ 6
-- @ 10199|兽医前一年单位总数再高也不能超过非互动六小时上限|不把50分钟单位等同钟点
theorem modeCap (u : Nat) : ¬ veterinaryCE u 7 := by unfold veterinaryCE; omega
def shiftCoverage (certified gradeFits : Nat → Prop) := ∀ i, i < 2 → certified i ∧ gradeFits i
-- @ 10204|双班污水处理厂仅有持证人员但第二班等级不适任仍缺覆盖|适任由委员会确定
theorem secondShift (c g : Nat → Prop) (h : ¬ g 1) : ¬ shiftCoverage c g := fun all => h (all 1 (by decide)).2
def lcsw (licensed eligible faceIndividual independent : Bool) (minutes : Nat) := (licensed || eligible) && faceIndividual && decide (minutes ≥ 60) && !independent
-- @ 10219|符合资格的督导人可满足身份项，受督导LCSW仍不得独立提供临床服务|全职每周，其他条件外置
theorem supervision : lcsw false true true false 60 ∧ ¬ lcsw true true true true 60 := by decide
def parentNeeded (everMarried minorParent military otherException : Bool) := !(everMarried || minorParent || military || otherException)
-- @ 10223|未成年人本人已有子女可排除父母或监护人同意要求|其余例外外置，不推无需本人同意
theorem minorParent : ¬ parentNeeded false true false false ∧ parentNeeded false false false false := by decide
def minorEnd (last majority : Nat) := max (last+7) (majority+3)
-- @ 10238|成年距末次接触超过四年时未成年人记录须比通常七年更久|同一周年坐标，无其他法
theorem records (l m : Nat) : minorEnd l m > l+7 ↔ m > l+4 := by unfold minorEnd;omega
def discipline (gross : Bool) (ordinary : Nat) := gross || decide (ordinary > 1)
-- @ 10245|单次重大过失与重复一般过失均可触发纪律事由|不预测处分
theorem fault : discipline true 0 ∧ ¬ discipline false 1 ∧ discipline false 2 := by decide
def initialPct : Fin 4 → Nat := fun i => 75 - 25*i.val
-- @ 10248|初领证每晚一个季度应修比例少25个百分点|按通常总额比例，不舍入
theorem quarters (i : Fin 3) : initialPct i.castSucc = initialPct i.succ + 25 := by
  revert i
  decide
abbrev elections (meetings monthDay : Nat) := meetings ≥ 2 ∧ monthDay ≤ 1031
-- @ 10256|社工委员会满足年会次数仍可能错过十月底选举时限|选举日使用有效月日编码
theorem lateElection (n : Nat) : ¬ elections n 1101 := by unfold elections;omega
abbrev socialHours (hours months : Nat) := hours ≥ 3500 ∧ months ≥ 24
-- @ 10260|临床服务达到3500小时仍须跨至少两年|假定持证或依法豁免且记录有效
theorem licSW : ¬ socialHours 4000 23 ∧ socialHours 3500 24 := by decide
end MABoards
#print axioms MABoards.regularDuty
#print axioms MABoards.reference
#print axioms MABoards.disclosure
#print axioms MABoards.marker
#print axioms MABoards.temporary
#print axioms MABoards.deemed
#print axioms MABoards.deficiency
#print axioms MABoards.publicationFloor
#print axioms MABoards.staggered
#print axioms MABoards.singleCPA
#print axioms MABoards.fixedRoute
#print axioms MABoards.attorney
#print axioms MABoards.outside
#print axioms MABoards.secondSite
#print axioms MABoards.distinctDuties
#print axioms MABoards.clientNotice
#print axioms MABoards.noLease
#print axioms MABoards.alternateSchool
#print axioms MABoards.notFungible
#print axioms MABoards.twoClocks
#print axioms MABoards.aggregateAlternative
#print axioms MABoards.fullByNotice
#print axioms MABoards.gap
#print axioms MABoards.vetExtension
#print axioms MABoards.telephoneRequired
#print axioms MABoards.relationship
#print axioms MABoards.modeCap
#print axioms MABoards.secondShift
#print axioms MABoards.supervision
#print axioms MABoards.minorParent
#print axioms MABoards.records
#print axioms MABoards.fault
#print axioms MABoards.quarters
#print axioms MABoards.lateElection
#print axioms MABoards.licSW
