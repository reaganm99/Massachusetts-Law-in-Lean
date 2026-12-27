import Std

namespace MA.Equality50

-- Private business, no other exclusion. Domestic employment entails at least one worker.
def hireCopy (n : Nat) (domestic newHire : Bool) : Prop :=
  (6 ≤ n ∨ domestic = true) ∧ newHire = true

--@ 35595 35599 | 门槛不足六人，家务雇主仍负新入职书面政策交付义务 | 限普通私人雇主及家务雇主，排除社团、公职等其他分支，未给资料本身不推出赔偿责任
theorem domesticException (n : Nat) (_h : 0 < n) (k : n < 6) (dom : Bool) :
    (hireCopy n dom true ↔ dom = true) ∧ ¬ hireCopy n false true := by
  have hn : ¬ 6 ≤ n := by omega
  simp [hireCopy, hn]

abbrev commissionCompliant (policy advised : Bool) : Prop :=
  policy = true ∧ (advised = true ∨ advised = false)

--@ 35597 | 制订政策是义务，单独不向有关机关建议不构成该义务违反 | 限两种职能，建议若有须在法定目的和对象内
theorem adviceNotSubstitute :
    commissionCompliant true false ∧ ¬ commissionCompliant false true := by
  decide

def assistance (covered status requirement : Bool) : Bool := covered && (status || requirement)
def mistakenBoth (covered status requirement : Bool) : Bool := covered && status && requirement

--@ 35600 | 第十项把受助身份与项目要求两条因果路径误作合取时，漏检恰为主体与行为合格且仅一路成立 | 现文本，给定受助人、提供者和差别行为，不推定因果，不声称实际系统误码
theorem missedAssistance (c x y : Bool) :
    (assistance c x y = true ∧ mistakenBoth c x y = false) ↔
    c = true ∧ x ≠ y := by
  cases c <;> cases x <;> cases y <;> decide

abbrev deedPenalty (convey knownVoid : Bool) (fine : Bool) (amount : Nat) : Prop :=
  convey = true ∧ knownVoid = true ∧ 0 < amount ∧
    ((fine = true ∧ amount ≤ 500) ∨ (fine = false ∧ amount ≤ 12))

--@ 35601 | 明知文据含第184章第23B条无效约款仍转让，罚金五百美元或监禁一年两个上界分别可达 | 给定约款效力及认识，正整数美元或整月，未处理量刑裁量
theorem distinctPenaltyCaps :
    deedPenalty true true true 500 ∧ ¬ deedPenalty true true true 501 ∧
    deedPenalty true true false 12 ∧ ¬ deedPenalty true true false 13 ∧
    ¬ deedPenalty true false true 500 := by decide

abbrev complaintWindow (days : Nat) : Prop := days ≤ 300
abbrev directHousing (housing filed : Bool) (days anniversary : Nat) : Prop :=
  housing = true ∧ filed = false ∧ days ≤ anniversary

--@ 35600 35602 35606 | 住房受助歧视仅因项目要求，未投诉时直诉仍及时而普通投诉逾时恰为第300日之后至周年日 | §4(10)其他前提已满足，单次行为，无时效停止、顺延或其他障碍，周年日外部计算
theorem housingGap (days ann : Nat) :
    (assistance true false true = true ∧ directHousing true false days ann ∧
      ¬ complaintWindow days) ↔ 300 < days ∧ days ≤ ann := by
  simp [assistance, directHousing, complaintWindow, and_comm]

--@ 35602 35606 | 已投诉后不得借未投诉的住房直诉分支重置期间，未投诉第301日两种期限可分离 | 未触及已投诉后另行起诉的程序，示例周年日第365日
theorem routeSplit :
    ¬ directHousing true true 301 365 ∧ directHousing true false 301 365 ∧
    ¬ complaintWindow 301 := by decide

def chapterBVenue (incident residence business : Bool) : Bool :=
  incident || residence || business
def chapterCVenue (respondentLocated : Bool) : Bool := respondentLocated

--@ 35603 35612 | 都是委员会命令复审，仅有行为发生地而无被申请人所在地时，两章郡域文字测试可分离 | 分别给定151B命令所指义务人与151C最终命令的被申请人，不判定实际竞合
theorem distinctVenue (resident business located : Bool) :
    (chapterBVenue true resident business = true ∧ chapterCVenue located = false) ↔
      located = false := by simp [chapterBVenue, chapterCVenue]

def enhanced (priorSame : Bool) (days : Nat) : Prop := priorSame = true ∧ 60 < days
def refusalFine (priorSame : Bool) (days dollars : Nat) : Prop :=
  (enhanced priorSame days ∧ 100 ≤ dollars ∧ dollars ≤ 1000) ∨
  (¬ enhanced priorSame days ∧ 10 ≤ dollars ∧ dollars ≤ 100)

--@ 35604 | 同一主体拒贴告示，前次定罪后第60与61日两档罚金唯一交集是一百美元 | 仅一次前科，非加重档适用普通拒绝条款，以整日计
theorem onlySharedFine (x : Nat) :
    (refusalFine true 60 x ∧ refusalFine true 61 x) ↔ x = 100 := by
  simp [refusalFine, enhanced]
  omega

def afterInvalid (before : Bool) (target other : Nat) : Bool :=
  before && !(target == other)

--@ 35596 | 限于特定适用的无效裁定保留其他适用单元此前的效力 | 已准确划定裁定范围，以不同单元编号表示未被裁定覆盖
theorem otherApplications (before : Bool) (target other : Nat) (h : target ≠ other) :
    afterInvalid before target other = before := by
  simp [afterInvalid, h]

-- Focus on single-topic questions. A certified affiliate asking age does not ask religion.
def inquiryBanned (publicApplications distinctlyPrivate vocational certified age : Bool) : Bool :=
  publicApplications && !distinctlyPrivate && (if age then vocational else !certified)

--@ 35607 35608 35609 | 同一受规制学校的年龄询问与宗教归属询问分离，职业教育扩列年龄，认证宗教例外不及年龄 | 仅按§2(c)及§2A(d)列举，二择一询问，不据此肯定其他法许可
theorem ageInquiry (v c : Bool) :
    (inquiryBanned true false v c true = true ∧ inquiryBanned true false v c false = false)
      ↔ v = true ∧ c = true := by
  cases v <;> cases c <;> decide

def shield (noConvictionOrVacated firstListed olderFive prison recent : Bool) : Bool :=
  noConvictionOrVacated || firstListed || (olderFive && !prison && !recent)

--@ 35608 | 仅对五年以上轻罪第三支套用监禁与近期再犯例外，误向外扩张会误删前两支 | 限§2(f)各类信息，严格超过五周年由日期事实输入，非一般前科清除规则
theorem exceptionsLocal (x y old prison recent : Bool) :
    (shield x y old prison recent = true ∧
       ((x || y || old) && !prison && !recent) = false) ↔
      (x = true ∨ y = true) ∧ (prison = true ∨ recent = true) := by
  cases x <;> cases y <;> cases old <;> cases prison <;> cases recent <;> decide

def studentHarassment (student sexual condition hostilePurpose hostileEffect : Bool) : Bool :=
  student && sexual && (condition || hostilePurpose || hostileEffect)

--@ 35607 35608 | 学生遭性性质行为，在无交换条件和敌意目的时，法定不合理妨碍效果仍足以落入禁止 | 环境、程度和行为性质为外部法律事实，限§1(e)与§2(g)
theorem effectAlone (effect : Bool) :
    studentHarassment true true false false effect = effect := by
  cases effect <;> decide

def petition (applicant enrolled vocational verified : Bool) : Bool :=
  (applicant || (enrolled && vocational)) && verified

--@ 35607 35609 35611 | 已不在申请阶段的在读学生，就职业培训服务歧视提出经核实申请可触发调查 | §3(a)申诉人范围，给定适格机构、受侵害主张和签署等要件，未排除其他程序
theorem petitionStanding (v signed : Bool) :
    petition false true v signed = true ↔ v = true ∧ signed = true := by
  simp [petition]

def rulePower (procedural hearing consistent : Bool) : Bool :=
  procedural && hearing && consistent

--@ 35611 35613 | 公开听证不能使一项准许跳过法定申请调查的程序规则满足不抵触要求 | 法定申请已经完备，豁免全部调查与该义务不相容，限本章授权
theorem noWaiver (hearing : Bool) :
    petition true false false true = true ∧ rulePower true hearing false = false := by
  cases hearing <;> decide

def actionable (secured tic actual attempted : Bool) : Bool :=
  secured && tic && (actual || attempted)
def privateFees (eligible prevailed : Bool) : Bool := eligible && prevailed

--@ 18905 18906 | 受保护权利仅受威胁、恐吓或强制手段的未遂干涉，仍可满足本人诉权要素，但费用须另有胜诉 | 给定独立构成手段及权利归属，仅§11H(a)转入§11I，排除警务推定、豁免和程序抗辩
theorem attemptedAndFees (tic won : Bool) :
    privateFees (actionable true tic false true) won = true ↔
      tic = true ∧ won = true := by simp [actionable, privateFees]

def penalty (ag won constitutional : Bool) (violations amount : Nat) : Prop :=
  ag = true ∧ won = true ∧ constitutional = true ∧ 0 < amount ∧ amount ≤ 5000 * violations

--@ 18905 | 总检察长胜诉不等于当然的民事罚金，纯制定法权利与宪法权利的两次违反上限不同 | 同一被告，§11H(a)(2)最后一句授权范围，区别补偿损害与酌科
theorem constitutionalOnly (c : Bool) :
    (penalty true true c 2 10000 ↔ c = true) ∧ ¬ penalty true true c 2 10001 := by
  simp [penalty]

def orderSanction (served breached injury : Bool) (dollars months : Nat) : Prop :=
  served = true ∧ breached = true ∧ (0 < dollars ∨ 0 < months) ∧
    dollars ≤ (if injury then 10000 else 5000) ∧ months ≤ (if injury then 120 else 30)

def orderSource (agAction privateAction prohibitory : Bool) : Bool :=
  (agAction || privateAction) && prohibitory

--@ 18905 18906 18910 | 两种民权诉讼禁令均须送达，违反致伤后仅加重档可容纳的组合处罚恰有一项超过普通上限或两项均超过 | 已有§11H(a)或§11I合格禁止令、送达和违反，伤害由违反所致，整月整美元，仅法定幅度
theorem injuryDifference (ag privateSuit : Bool) (d m : Nat) :
    (orderSource ag privateSuit true = true ∧ orderSanction true true true d m ∧
       ¬ orderSanction true true false d m)
      ↔ (ag = true ∨ privateSuit = true) ∧ d ≤ 10000 ∧ m ≤ 120 ∧
        (5000 < d ∨ 30 < m) := by
  simp [orderSource, orderSanction]
  intro _
  omega

--@ 18910 | 未送达时仅签发命令及违反不满足本条刑罚分支 | 限该条处罚门槛，未断言其他救济或拘捕权
theorem serviceRequired (i : Bool) (d m : Nat) :
    ¬ orderSanction false true i d m := by simp [orderSanction]

def barredUse (outsideBasis tortOrContract similar patientSide : Bool) : Bool :=
  outsideBasis && !(tortOrContract && similar && patientSide)
def localChoice (heardHere related federalOverride : Bool) : Bool :=
  heardHere && related && !federalOverride

--@ 18907 18909 | 州内审理且受州法选择规则支配，不保证可凭患者在州外作不当行为证明，证据例外还须三条件齐备 | §11I1/2(h)采用2025修订文本，给定受保护活动及相关服务，不推定例外即证据可采
theorem choiceNotAdmissibility (civil similar patient : Bool) :
    (localChoice true true false = true ∧ barredUse true civil similar patient = false)
      ↔ civil = true ∧ similar = true ∧ patient = true := by
  cases civil <;> cases similar <;> cases patient <;> decide

def rightsVenue (conduct residence principal : Bool) : Bool :=
  conduct || residence || principal

--@ 30289 30290 35603 | 平等权两条普通诉讼的主要营业地与委员会命令复审的开展业务地标准有差别 | 仅对照地点，给定业务在该郡但非主要营业地、无其他连接因素；未决定救济排他或可诉性
theorem principalBusiness (principal : Bool) :
    (chapterBVenue false false true = true ∧ rightsVenue false false principal = false)
      ↔ principal = false := by simp [rightsVenue, chapterBVenue]

def expressAge (elapsed fortieth : Nat) : Prop := fortieth < elapsed

--@ 35595 30290 | 平等权年龄转引按超过四十周年的明文纳入范围，换成含等号仅在恰等周年的时点改变结果 | 仅文字充分条件，时间同标尺、无上下文另义，不把包含式定义反推未受保护
theorem exactBirthday (elapsed fortieth : Nat) :
    (fortieth ≤ elapsed ∧ ¬ expressAge elapsed fortieth) ↔ elapsed = fortieth := by
  unfold expressAge
  omega

def publicVenue (openToAll accepts solicits : Bool) : Bool :=
  openToAll && (accepts || solicits)
def adBranch (venue intent effect : Bool) : Bool := venue && (intent || effect)
def treatment (venue direct aids incites : Bool) : Bool := venue && (direct || aids || incites)

--@ 44809 44816 | 面向公众招徕的商店在尚未接客时已可满足场所定义，歧视广告目的与实际待遇分开测试 | 固定种族事由和适格经营者，给定无直接差别、帮助或煽动，广告本身是否构成限制另审
theorem solicitingBeforeAdmission (intent effect : Bool) :
    let place := publicVenue true false true
    (adBranch place intent effect = true ∧ treatment place false false false = false)
      ↔ intent = true ∨ effect = true := by
  cases intent <;> cases effect <;> decide

def recovery98 (liable persons dollars : Nat) : Prop :=
  0 < persons ∧ persons ≤ liable ∧ persons ≤ 1 ∧ 300 ≤ dollars
def recovery98A (dollars : Nat) : Prop := 100 ≤ dollars

--@ 44816 44817 | 一次行为即使两人负责也不能向两人分别获偿，导盲犬条款单独的最低额检验与一般条款差在100至299美元 | 对照两项法定民事最低额，给定受害人，不推断可叠加、法条竞合或实际损害
theorem distinctMinimum (d : Nat) :
    ¬ recovery98 2 2 d ∧ ((recovery98A d ∧ ¬ recovery98 2 1 d) ↔ 100 ≤ d ∧ d < 300) := by
  unfold recovery98 recovery98A
  omega

def fareBreach (eligible dog : Bool) (lawful charged : Nat) : Prop :=
  eligible = true ∧ dog = true ∧ lawful < charged

def complaintAfter98A (days : Nat) (priorJudgment : Bool) : Prop :=
  (priorJudgment = true ∧ complaintWindow days) ∨
  (priorJudgment = false ∧ complaintWindow days)

--@ 44817 35602 | 合资格携导盲犬乘车加收一单位触发差额测试，另走§98A程序本身不阻却三百日内委员会投诉 | 唯一差额因携犬，假定有受害资格和完备投诉，无其他障碍，未判定重复赔偿
theorem surcharge (base days : Nat) (prior : Bool) :
    (fareBreach true true base (base + 1) ∧ ¬ fareBreach true true base base ∧
      complaintAfter98A days prior) ↔ days ≤ 300 := by
  cases prior <;> simp [fareBreach, complaintAfter98A, complaintWindow]

def worksFine (knowing wilful publicWork relief : Bool) : Bool :=
  knowing && wilful && (publicWork || relief)

--@ 44818 | 公共工程用工与公共救济两途径任一均可，明知和故意不得随之改为任选 | 固定列举事由的歧视行为，仅适用一百美元上限罚则的构成条件
theorem mentalElements (k w job aid : Bool) :
    (((k || w) && (job || aid)) = true ∧ worksFine k w job aid = false) ↔
      k ≠ w ∧ (job = true ∨ aid = true) := by
  cases k <;> cases w <;> cases job <;> cases aid <;> decide

def prosecutor (ag da publishedInDistrict : Bool) : Bool :=
  ag || (da && publishedInDistrict)

--@ 44819 | 公诉主体条款将出版地区限制置于地方检察官支路，错误扩至总检察长时差集可定位 | 限固定文本的主体句法，不论实体可执行性、宪法抗辩或定罪
theorem publicationDistrict (ag da district : Bool) :
    (prosecutor ag da district = true ∧ ((ag || da) && district) = false)
      ↔ ag = true ∧ district = false := by
  cases ag <;> cases da <;> cases district <;> decide

end MA.Equality50

#print axioms MA.Equality50.domesticException
#print axioms MA.Equality50.adviceNotSubstitute
#print axioms MA.Equality50.missedAssistance
#print axioms MA.Equality50.distinctPenaltyCaps
#print axioms MA.Equality50.housingGap
#print axioms MA.Equality50.routeSplit
#print axioms MA.Equality50.distinctVenue
#print axioms MA.Equality50.onlySharedFine
#print axioms MA.Equality50.otherApplications
#print axioms MA.Equality50.ageInquiry
#print axioms MA.Equality50.exceptionsLocal
#print axioms MA.Equality50.effectAlone
#print axioms MA.Equality50.petitionStanding
#print axioms MA.Equality50.noWaiver
#print axioms MA.Equality50.attemptedAndFees
#print axioms MA.Equality50.constitutionalOnly
#print axioms MA.Equality50.injuryDifference
#print axioms MA.Equality50.serviceRequired
#print axioms MA.Equality50.choiceNotAdmissibility
#print axioms MA.Equality50.principalBusiness
#print axioms MA.Equality50.exactBirthday
#print axioms MA.Equality50.solicitingBeforeAdmission
#print axioms MA.Equality50.distinctMinimum
#print axioms MA.Equality50.surcharge
#print axioms MA.Equality50.mentalElements
#print axioms MA.Equality50.publicationDistrict
