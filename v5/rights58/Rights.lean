import Std
namespace MA.Rights58

/- Fixed, otherwise lawful, optional mode of advisor participation.
   The bits concern institutional permissions, never whether an advisor actually acts. -/
def advisor (state ix clery other left right : Bool) : Prop :=
  (state = true ∨ ix = true ∨ clery = true ∨ other = true) → left = right

--@ 21129 | 在顾问一项可选发言权限的同等限制模型中，两方各自的许可和不许可两值都保持可扩充 | §168E(b)(vii)(E)只取对称性，暂不加入固定某值的学校规则、具体程序或强制发言权
theorem advisorProjections (state ix clery other bit : Bool) :
    (∃ r, advisor state ix clery other bit r) ∧
    (∃ l, advisor state ix clery other l bit) :=
  ⟨⟨bit, fun _ => rfl⟩, ⟨bit, fun _ => rfl⟩⟩

--@ 21129 | 增加州对等约束恰剔除原无其他对等门槛且两边权限不同的组合 | §168E(b)(vii)(E)比较同一听证、同类参与方式，联邦及其他适用性外给，非真实政策前后估计
theorem advisorDelta (ix clery other l r : Bool) :
    (advisor false ix clery other l r ∧ ¬ advisor true ix clery other l r) ↔
    ix = false ∧ clery = false ∧ other = false ∧ l ≠ r := by
  unfold advisor
  grind

--@ 21129 | 任意学校背景关系下，加对等条款完全不变当且仅当两种单边允许的组合都已排除 | §168E(b)(vii)(E)比较许可关系，适用联邦或校规可使该项冗余，不推其他条款冗余
theorem advisorInert (base : Bool → Bool → Prop) :
    (∀ l r, (base l r ∧ l = r) ↔ base l r) ↔ ¬base false true ∧ ¬base true false := by
  constructor
  · intro h
    exact ⟨fun b => Bool.false_ne_true ((h false true).mpr b).2,
      fun b => Bool.false_ne_true ((h true false).mpr b).2.symm⟩
  · intro h l r
    cases l <;> cases r <;> simp [h.1,h.2]

def stateNotice (days : Nat) (extra written : Bool) : Prop :=
  written = true ∧ (days ≤ 7 ∨ extra = true)

--@ 21129 | 两份书面结果各在七工作日内仍可能不同时，若要求同一瞬间发出则两份有效日序必相等 | §168E(b)(vii)(J)排除上诉时间，无延时正当理由，联邦同步条件另给，同日不充分
theorem pairedNotice (businessDay : Nat → Nat) (m n : Nat) (hm : businessDay m = 1)
    (hn : businessDay n = 7) :
    stateNotice (businessDay m) false true ∧ stateNotice (businessDay n) false true ∧ m ≠ n ∧
    (∀ r, stateNotice (businessDay r) false true →
      ∃ s, stateNotice (businessDay s) false true ∧ r = s) := by
  refine ⟨by rw [hm]; exact ⟨rfl, Or.inl (by decide)⟩,
          by rw [hn]; exact ⟨rfl, Or.inl (by decide)⟩, ?_, fun r h => ⟨r,h,rfl⟩⟩
  exact fun e => by subst n; omega

def ownSurvey (policy quality subset : Bool) : Prop :=
  policy = true ∧ quality = true ∧ subset = true

--@ 21127 21128 | 同一授位机构每四年调查一次并按期发布匿名汇总，不能推出犯罪年报副本保留年限达标，定制问卷仍须保留指定题组 | §168C(a)副本持有人按条文board，§168D(b)(d)(e)(f)假定全体调查、完成并分析后计日
theorem distinctCampusDuties (retained gap days : Nat) (h : retained = 4)
    (g : gap = 4) (d : days = 120) (sub : Bool) :
    (gap ≤ 4 ∧ days ≤ 120) ∧ ¬ 5 ≤ retained ∧ (ownSurvey true true sub ↔ sub = true) := by
  simp [h,g,d,ownSurvey]

def providerGate (student coordinator mandatory : Bool) :=
  student = false ∧ coordinator = false ∧ mandatory = false

--@ 21129 | 九百九十九人在校可选校际合作，但不解除保密服务人身份排除和兼任咨询师的双门槛 | §168E(l)合作方适格，mandatory仅指Title IX强制报协调员雇员，咨询需适格执照及当事人聘用
theorem providerRoles (mandatory lic engaged : Bool) :
    999 < 1000 ∧ ¬ 1000 < (1000:Nat) ∧
    (providerGate false false mandatory ∧ lic = true ∧ engaged = true ↔
      mandatory = false ∧ lic = true ∧ engaged = true) ∧
    ¬providerGate true false false := by
  simp [providerGate]


def fieldBan (identifies victim service relative nameOnly : Bool) : Prop :=
  identifies = true ∧ (victim = true ∨ service = true) ∧
    (nameOnly = false ∨ relative = true)

--@ 26624 | 两版第二段末句对同一字段的禁披露状态不同，恰在识别保管、无共同受害者身份、字段在列且服务身份分类不同 | §10B截至2025年11月5日修订前后，仅比较姓名或家庭住址，仅末句，不假定两组服务外延单调
theorem revisedPrivacy (ident victim oldSvc newSvc kin name : Bool) :
    (¬ (fieldBan ident victim oldSvc kin name ↔ fieldBan ident victim newSvc kin name)) ↔
     (ident = true ∧ victim = false ∧ (name = false ∨ kin = true) ∧ oldSvc ≠ newSvc) := by
  unfold fieldBan
  grind

def newerServices (engaged trained reproductive listedNature dysphoria : Bool) :=
  (engaged || trained) && (reproductive || (listedNature && dysphoria))

--@ 26624 18907 | 已受训练以协助指定治疗服务者，无旧类及受害者身份时，修法新增亲属姓名保护但本人姓名单项不进入末句 | 现§10B第二段和§11I½(a)，指定服务属诊疗且与治疗性别焦虑相关，排除其他保护路径
theorem relativeName (related : Bool) :
    let covered := newerServices false true false true related
    (fieldBan true false covered true true ↔ related = true) ∧
    ¬fieldBan true false covered false true ∧ ¬fieldBan true false false true true := by
  cases related <;> simp [newerServices,fieldBan]

def compGuide (central warehouse payrollRequest : Bool) :=
  (central = true ∨ warehouse = true) ∧ payrollRequest = true

--@ 26624 26641 | 集中工资系统或其仓库内识别雇员的手机数据，请求触发指南并不解除普通公众披露限制 | §§20、10B末段，限定州雇员工资记录，排除法定代表组织、刑事司法机关及法律另有要求
theorem payrollGuide (central warehouse labour retired cja mandated : Bool)
    (h : central = true ∨ warehouse = true) :
    compGuide central warehouse true ∧
    (¬(labour = true ∨ retired = true ∨ cja = true ∨ mandated = true) ↔
     labour = false ∧ retired = false ∧ cja = false ∧ mandated = false) := by
  exact ⟨⟨h,rfl⟩, by grind⟩

def pensionSecret (invest impaired harm : Bool) :=
  invest = true ∧ (impaired = true ∨ harm = true)

--@ 26642 22529 | 另一个私营实体接受MBTA雇员养老金管理资金时，投资资料虽进公共记录范围仍受未来取证或竞争损害二择一禁披露 | §21与c.32 §23(6)，固定转引适用的退休基金商业资料、无既往披露，只测该例外
theorem pensionFiles (funded impaired harm : Bool) :
    let inScope := (false = true ∨ funded = true)
    (inScope ∧ pensionSecret true impaired harm ↔
      funded = true ∧ (impaired = true ∨ harm = true)) := by
  simp [pensionSecret]

def custodianSupport (regular request feasible : Bool) :=
  (regular, request && feasible)

--@ 26639 17344 | 工作时间有人值守提供非正式信息与应请求且可行才协助机关最佳实践可不同，均不强制出具咨询意见 | §1A与950 CMR 32.10，咨询意见已申请可裁量，网站资料仍免费
theorem supportLimits (request feasible : Bool) :
    (custodianSupport true request feasible = (true,false) ↔
      request = false ∨ feasible = false) ∧
    (∃ formal : Bool, formal = false ∧ (formal = true ∨ formal = false)) := by
  exact ⟨by cases request <;> cases feasible <;> decide, ⟨false,rfl,Or.inr rfl⟩⟩

def landCopy (localLand localEasement : Bool) := localLand || localEasement

--@ 26646 | 同一外州存放的本地地役权记录仍能安排复制，保管人交付复制的州内路径不随之成立 | §5限定市议会、地役权关联本地土地，区分可安排、可移交，另地授权不论
theorem landCustody (inMA : Bool) :
    landCopy false true = true ∧ (landCopy false true && inMA = true ↔ inMA = true) := by
  simp [landCopy]

def homelessGates (high day30 mailed appeared device comparable administered : Bool) :=
  (day30 && (if high then appeared else mailed), (device || comparable) && administered)

--@ 21164 21165 21166 | 无家可归者核验方式随最终二三级分类变化，三十日核验与由缓刑专员管理的定位或可比设备是独立文字门槛 | 已须登记、非收押，满足签誓等其他形式，不据文字判定位合宪、执行或对所有被告适用
theorem homelessTracks (high gps alt admin : Bool) :
    (homelessGates high true true false gps alt admin = (true,true) ↔
       high = false ∧ (gps = true ∨ alt = true) ∧ admin = true) ∧
    homelessGates true true false true false false true = (true,false) := by
  simp [homelessGates]


/- A required item, a bar to issuance, and a subsequent cure are distinct. -/
def missingRef (felony arrested included issued : Bool) :=
  let missing := felony && arrested && !included
  (missing, false, missing && issued)

--@ 41940 14155 | 被捕重罪的警方申请漏追踪号时，初次提交欠缺但不得仅因漏号阻止签发，实际签发才触发检方补交 | c.218 §32A、501 CMR 18.04(b)成年人地方法院且申请其余有效，非必签发，不把补交当初次合规
theorem complaintCure (hasNum issued : Bool) :
    missingRef true true hasNum issued = (!hasNum,false,!hasNum && issued) ∧
    (missingRef true true hasNum issued = (true,false,true) ↔
       hasNum = false ∧ issued = true) := by
  cases hasNum <;> cases issued <;> decide

def indictmentOK (arrested tracking sid : Bool) :=
  arrested = true → tracking = true ∧ sid = true
def dispositionOK (assigned received sent : Bool) :=
  assigned = true ∧ received = true → sent = true

--@ 41705 41613 14155 | 因逮捕形成的重罪起诉缺SID不合双号要求，但未提供给法院的同一号不触发结案随送条件 | c.212 §7、c.211B §22、501 CMR 18.04(b)(c)，其余信息仍须电子送交，固定已分配且追踪号齐备
theorem assignmentVsReceipt (received : Bool) :
    ¬indictmentOK true true false ∧ (dispositionOK true received false ↔ received = false) := by
  cases received <;> simp [indictmentOK,dispositionOK]

def submittablePrint (mandatory voluntarilyGiven obtn : Bool) :=
  (!mandatory || voluntarilyGiven) && (!voluntarilyGiven || obtn)

--@ 44009 16196 14155 | 固定重罪逮捕并被控须取送指纹，单纯轻罪逮捕可送而一旦送亦需追踪号 | c.263 §1A、803 CMR 7.08、501 CMR 18.04，排除羁押等另触发，已固定照片描述与传送时点
theorem numberOnSubmission (submitted num : Bool) :
    (submittablePrint true submitted num = true ↔ submitted = true ∧ num = true) ∧
    (submittablePrint false submitted num = true ↔ submitted = false ∨ num = true) := by
  cases submitted <;> cases num <;> decide

--@ 31158 44009 16196 | 同为受控物质重罪逮捕并被控，一般强制取送规则已满足后，定罪另触发双份和留档，特别法may不能当禁止 | §45假定照片指纹均已取得，只比较定罪分支与普遍初送，不裁决未捕仅被控、权限或法律冲突
theorem controlledCopies (convicted kept : Bool) (copies : Nat) :
    let initial := submittablePrint true true true
    let further := convicted = true → kept = true ∧ copies = 2
    initial = true ∧ (¬further ↔ convicted = true ∧ (kept = false ∨ copies ≠ 2)) := by
  simp [submittablePrint]
  grind

def storeSID (available logged : Bool) := available = true → logged = true

--@ 33621 14155 14156 | 监所入所SID缺失时，县警长有则记录和机构已收才入库两项可通过，不能据此取消规章取得SID要求 | c.126 §40及501 CMR 18.04(c)、18.05(a)，记录、入库与取得是不同节点，不裁决不可能履行
theorem sidStages (available logged sent : Bool) :
    (storeSID available logged ∧ storeSID logged sent ↔
      (available = true ∧ logged = true ∧ sent = true) ∨
      (available = false ∧ (logged = false ∨ sent = true))) ∧
    (storeSID false false ∧ storeSID false false ∧ ¬(false = true)) := by
  unfold storeSID
  grind

def warehouse (agency court mou fromAgency : Bool) :=
  (agency || (court && mou)) && fromAgency

--@ 14152 14153 14159 | 仅收集其他刑事司法机关数据也可进入入库范围，法院端受备忘录条款约束，实施文件还须共享协议 | 501 CMR 18.01–02、18.08，受规机关与审判法院分别计算，mou为该数据落入约定，假定仅一类数据
theorem courtAgreement (mou sharing : Bool) :
    warehouse true false mou true = true ∧
    (warehouse false true mou true = true ∧ ¬(mou = true ∧ sharing = true) ↔
      mou = true ∧ sharing = false) := by
  cases mou <;> cases sharing <;> decide

def reinCustody (doc house intake reviewed recorded reported standards : Bool) :=
  ((doc || house) && intake) = true →
    reviewed = true ∧ recorded = true ∧ reported = true ∧ standards = true

--@ 14157 14158 21351 | 入所再监禁核查和入库还受数据小组标准约束，单次填报不满足再犯率三个观察跨度和季度发布 | 501 CMR 18.06–07及c.6A §18¾(13)，固定县矫正所、其他分类齐备，年度报送与季度发布区分
theorem recidivismSeries (standard : Bool) (years releases : Nat)
    (h : years = 1 ∧ releases = 1) :
    (reinCustody false true true true true true standard ↔ standard = true) ∧
    ¬(years ≥ 3 ∧ releases ≥ 4) := by
  simp [reinCustody,h.1]

--@ 33621 14156 21351 | 入库已收的性别认同、出生指定性别两字段不能相互替代，实名内部数据不能直接作季度报告或已匿名公开数据 | 501 CMR 18.05(k)(l)，c.126 §40去标识，c.6A §18¾(12)跨机构公开，固定两字段均已收
theorem identityChannels (idField sexField containsName : Bool) :
    ((idField && sexField) = true ∧ ¬(containsName = false) ↔
      idField = true ∧ sexField = true ∧ containsName = true) ∧
    (true && false) ≠ true := by
  simp [and_assoc]

def lawfulAgency (national principal judicial statute substantial : Bool) :=
  principal && (!national || judicial || (statute && substantial))

--@ 16190 16191 | 固定非法院政府部门，以犯罪预防为主要职能足过本地定义筛查，国家系统另须依据和实质预算 | 803 CMR 7.02、7.03，非特设主体，联邦定义按规章所引文字，不推出实际访问权或标识符
theorem nationalDefinition (mandate budget : Bool) :
    lawfulAgency false true false mandate budget = true ∧
    (lawfulAgency true true false mandate budget = true ↔
       mandate = true ∧ budget = true) := by
  cases mandate <;> cases budget <;> decide

def backCheck (alone direct dispatcher it : Bool) := alone || direct || dispatcher || it

--@ 16192 16193 | 市属机构信息技术外包人员即使无直接接触也在背景核查范围，所辖网络是否适用最新标准则另看连接或使用 | 803 CMR 7.04–05，核三类指纹背景检查，人员确为该机关服务，网络限市或区域
theorem serviceChecks (connected used : Bool) :
    backCheck false false false true = true ∧
    ((connected || used) ≠ true ↔ connected = false ∧ used = false) := by
  cases connected <;> cases used <;> decide

--@ 16189 16194 16195 | 直接取得系统信息的机关仍在范围，年度协议已签也不排除备任代表变化须重签，六个月初训与两年复训另计 | 803 CMR 7.01(2)、7.06、7.07，固定机关有在训用户，无其他变更，整月
theorem secondaryAgreement (backup : Bool) (first gap : Nat) (h : first = 6 ∧ gap = 25) :
    let inScope := false || true
    let renewal := inScope && (false || backup)
    renewal = backup ∧ first ≤ 6 ∧ ¬gap ≤ 2*12 := by
  simp [h.1,h.2]

def trainingUse (authorized testRecord realPerson : Bool) :=
  authorized && testRecord && !realPerson

--@ 16189 16197 16196 | 系统输出的真实指纹用于训练，即使本人且目标正当也未过指定测试记录门槛 | 803 CMR 7.01、7.08(6)、7.09(1)，假定真实记录非指定测试数据，脱敏合规问题另判
theorem fingerprintExercise (proper : Bool) :
    trainingUse proper false true = false ∧
    (trainingUse proper true false = true ↔ proper = true) := by
  cases proper <;> decide

def towLog (direct six reg st vin : Bool) := direct && six && ((reg && st) || vin)

--@ 16199 | 拖车公司仅持市镇合同不符，持机关直接合同时日志的登记号与州组合可由识别号替代 | 803 CMR 7.11(2)，仅车主姓名地址、每次六项均齐，排除其他禁止，非授权结论
theorem towingException (reg st vin : Bool) :
    towLog false true reg st vin = false ∧
    (towLog true true reg st vin = true ↔ (reg = true ∧ st = true) ∨ vin = true) := by
  simp [towLog]

--@ 16200 | 非刑事司法机关安全负责人发现事件的四十八小时与批准员工后续记录五工作日报告各有时钟 | 803 CMR 7.12(3)，固定两事件均发生，排除个人向负责人五日另报
theorem ncjaClocks (hours business : Nat) :
    (hours ≤ 48 ∧ ¬business ≤ 5) ↔ hours < 49 ∧ business ≥ 6 := by omega

def complaintSteps (signed rest confirmed requested substantiated : Bool) :=
  (signed && rest, confirmed && requested, confirmed && requested && substantiated)

--@ 16201 | 合格投诉强制审计，证实访问后是否请求调查仍有裁量，机关被请求并查实才须在摘要附纠正与制裁详情 | 803 CMR 7.13(1)(a)–(c)，限此顺序，其他五项齐，制裁如有
theorem misuseInquiry (asked substantiated : Bool) :
    complaintSteps true true true asked substantiated = (true,asked,asked && substantiated) ∧
    complaintSteps true true true false true = (true,false,false) := by
  simp [complaintSteps]

--@ 16202 16203 | 疑似违规可先停用待调查，与发现违规才进入本节处罚可能性不同 | 803 CMR 7.14–15，两个裁量入口，不推罚款、停用实际发生或其他权限
theorem interimAction (possible breach found : Bool) :
    ((possible || breach) = true ∧ found ≠ true ↔
      (possible = true ∨ breach = true) ∧ found = false) := by simp

--@ 16204 21127 | 授位院校年度犯罪报告与月度电子逮捕数据提交并存，单份年报不能充当各月提交 | 803 CMR 7.16及c.6 §168C，全年每月有逮捕数据，按涵盖月份数计，季度去标识公开属EOPSS
theorem campusCalendar (annual months quarters : Nat) (h : annual = 1 ∧ months = 1 ∧ quarters = 4) :
    annual ≥ 1 ∧ ¬ months ≥ 12 ∧ quarters ≥ 4 := by omega


def seriousInjury (permanent prolonged substantial : Bool) :=
  permanent || prolonged || substantial
def nationalReport (death injury dischargedAtPerson : Bool) :=
  death || injury || (!(death || injury) && dischargedAtPerson)

--@ 14951 14955 14934 | 发生持续身体机能损害足触发全国数据库报告，未死亡未重伤也可因对人射击进入同一义务，12.04转引不增加触发组合 | 555 CMR 6.03、6.07(2)、12.04(3)(a)，固定执法因果，排除演练、动物处置等
theorem injuryReturn (perm prolonged risk fired : Bool) :
    let direct := nationalReport false (seriousInjury perm prolonged risk) fired
    (direct && direct) = direct ∧
      (direct = true ↔ perm = true ∨ prolonged = true ∨ risk = true ∨ fired = true) := by
  simp [nationalReport,seriousInjury]
  grind

def actionReview (covered excessive attempted actual harms : Bool) :=
  (covered && excessive && (attempted || actual) && !harms,
   covered && excessive && actual)

--@ 14949 14954 14955 | 仅目睹过度用力企图与已用力两情形，干预和当班报告两项明确触发集合互不包含 | 555 CMR 6.01(2)、6.06、6.07(4)，在场且属法定人员，限该款，其他报告义务保留
theorem interventionSquare :
    actionReview true true true false false = (true,false) ∧
    actionReview true true false true true = (false,true) ∧
    actionReview true true false true false = (true,true) ∧
    actionReview false true false true false = (false,false) := by decide

def medDuty (deadly signs complains safe feasible : Bool) :=
  (deadly || signs || complains) && safe && feasible

--@ 14952 14953 | 同样的安全可行环境中，致命与非致命用力后的医疗响应触发差恰在无症状也无主诉 | 555 CMR 6.04(4)及6.05(7)，限已发生用力，致命按预期严重性非实际死亡，其他规范另查
theorem responseGap (symptoms complaints safe feasible : Bool) :
    (medDuty true symptoms complaints safe feasible ≠ medDuty false symptoms complaints safe feasible) ↔
    safe = true ∧ feasible = true ∧ symptoms = false ∧ complaints = false := by
  unfold medDuty
  grind

def crowdPlan (advance contact logistics lead : Bool) :=
  lead = true ∧ (advance = true → contact = true ∧ logistics = true)

--@ 14956 14958 | 集会响应等培训内容已经齐备，也不代替辖内预知示威的预先沟通与后勤努力及指定负责人 | 555 CMR 6.08(1)–(2)、6.10(1)，固定其他五项课程，沟通和计划均为勤勉善意尝试
theorem crowdPreparation (advance taught : Bool) :
    (taught = true ∧ ¬ crowdPlan advance false true true ↔
      taught = true ∧ advance = true) ∧ ¬crowdPlan false false false false := by
  simp [crowdPlan]

def petition (adopt amend repeal advise : Bool) := adopt || amend || repeal || advise

--@ 14923 14924 14930 | 撤销规章请求也是请愿，可由代理律师代办，未书面放行时沟通宜经律师，请愿本身不与委员会建立保密关系 | 555 CMR 11.01–02、11.08，固定合法代理，should按建议，未排除外部特权
theorem counselChannel (represented released : Bool) :
    let useCounsel := petition false false true false && represented && !released
    (useCounsel = true ↔ represented = true ∧ released = false) ∧
    petition false false false false = false := by simp [petition]

def noticeTargets (somePetitioner listedAll impractical : Bool) :=
  somePetitioner && (listedAll || impractical)

--@ 14927 14928 | 多人规章请愿进入公开评论只需通知请愿者中一人但证书列名另计；咨询意见则须投票通过实质内容并书面说明理由 | 555 CMR 11.05(3)、11.06(2)–(3)，假定有列名者，咨询意见亦须批准发布且以委员会名义
theorem twoOutputs (impractical approval written reasons : Bool) :
    let notice := noticeTargets true false impractical
    let form := approval && written && reasons
    (notice = true ∧ form ≠ true ↔
     impractical = true ∧ (approval = false ∨ written = false ∨ reasons = false)) := by
  simp [noticeTargets]
  grind

def reliance (same accurate informed live : Bool) :=
  same && accurate && informed && live

--@ 14925 14929 | 律师知道事实变化而未即时告知，虽变化不实质且原材料准确仍影响委员会程序咨询意见抗辩 | 555 CMR 11.03(5)–(6)、11.07(1)(3)，警员已依意见行事，通知指符合(5)，有拘束力相反裁判使意见失效
theorem adviceDefense (knew notified bindingContrary : Bool) :
    let conforms := !knew || notified
    (reliance true true conforms (!bindingContrary) = true ↔
      (knew = false ∨ notified = true) ∧ bindingContrary = false) ∧
    reliance true true false true = false := by
  simp [reliance]

def leaveChange (before after : Nat) := decide (before ≥ 4) != decide (after ≥ 4)

--@ 14933 14934 | 所有休假均记录日期性质，无请求上报则看四周以上状态改变，增加一整周仅从三至四改变 | 555 CMR 12.03(1)(a)3与12.04(1)(i)4，前后均整周，排除其他触发及特别流程
theorem leaveExtension (weeks : Nat) :
    (leaveChange weeks (weeks+1) = true ↔ weeks = 3) ∧
    (0 < weeks ∧ weeks < 4 → 0 < weeks ∧ leaveChange 0 weeks = false) := by
  simp [leaveChange]
  omega

def postAuthority (prosecutor court neutral deciding : Bool) :=
  prosecutor || court || (neutral && deciding)

--@ 14932 14933 | 离职时机关已知检方调查警员违规须反映，第三方中立者只有在具决定权时才按该项进入 | 555 CMR 12.02、12.03(1)(a)2.e，固定非任命机关、无其他调查，未知不等于没有
theorem leavingDuringInquiry (known deciding : Bool) :
    let a := known && postAuthority true false false false
    let b := known && postAuthority false false true deciding
    (a ≠ b ↔ known = true ∧ deciding = false) := by
  cases known <;> cases deciding <;> decide

--@ 14935 14936 | 至少一名机关联络员并定期看邮箱不能替代警员本人看邮箱义务，无雇用机关时个人联系方式转交委员会 | 555 CMR 12.05–06，固定邮箱已提供，联络员与普通警员分人，机关联络员仅对该机关
theorem liaison (count : Nat) (liaisonReads officerReads employed : Bool) :
    let viaCommission := !employed
    ((count ≥ 1 ∧ liaisonReads = true) ∧ ¬(officerReads = true ∧ viaCommission = true) ↔
       count ≠ 0 ∧ liaisonReads = true ∧ (officerReads = false ∨ employed = true)) := by
  grind

def auditExclusion (privilege violation cites : Bool) := privilege && violation && cites

--@ 14931 14937 14938 14939 | 委员会无需外部申请即可把报告留档列入审计，询问副本真确性遇本机关披露特权且告知援引则排除该项服从要求 | 555 CMR 12.01(2)(a)1、12.07–09，排除其他禁止及宪制分支，欠告知不等于特权丧失或必须披露
theorem privilegeVsInquiry (initiated reporting privilege violation cites : Bool) :
    let scope := initiated && reporting
    let screened := scope && !(auditExclusion privilege violation cites)
    (scope ≠ screened ↔ initiated = true ∧ reporting = true ∧ privilege = true ∧
      violation = true ∧ cites = true) := by
  unfold auditExclusion
  grind

def postReview (final : Bool) (delay : Nat) (signed : Bool) :=
  signed = true ∧ delay ≤ (if final then 30 else 7)

--@ 14941 14942 | 启动审计与最终报告的首次复审书面请求只在收件后第八至三十日对相同时差给出不同期限判断 | 555 CMR 12.11与12.12，固定负责人签名和特定救济，分别从各自收件时钟计算，排除延期
theorem auditWindows (delay : Nat) :
    (postReview true delay true ∧ ¬postReview false delay true) ↔
      8 ≤ delay ∧ delay ≤ 30 := by
  simp [postReview]
  omega

def orderHearing (first follow : Nat) (order : Bool) :=
  postReview true first true ∧ follow ≤ 30 ∧ order = true

--@ 14942 | 进一步请求针对指定作为或不作为的命令才触发全委听证路径，第二个三十日起于收到主任决定 | 555 CMR 12.12(3)–(5)，程序要件齐，主任已作决定，可由主持官先审，非命令请求仍有书面处理
theorem successiveReview (gap : Nat) (order : Bool) :
    (orderHearing 30 30 order ↔ order = true) ∧ 30 + gap + 30 > 30 := by
  simp [orderHearing,postReview]
  omega

--@ 14943 | 因配合审计遭干扰可落禁止，即使没有虚假陈述，行政停证程序以实际下令为界 | 555 CMR 12.13(1)(c)(2)，固定干扰法定必做步骤的警员，不推自动停证
theorem obstructAudit (interfered suspended : Bool) :
    let violates := false || false || interfered
    (violates = true ∧ (suspended = true → False) ↔ interfered = true ∧ suspended = false) := by
  simp


def recert9 (initial endorsed : Bool) := initial || !endorsed
def continues (file ref byDate : Nat) (procedure substantial accepted final : Bool) :=
  file < ref ∧ file < byDate ∧ procedure = true ∧
    (substantial = true ∨ accepted = true) ∧ final = false

--@ 14980 14981 14982 | 无背书者续证以先前两项适用终日较晚者作参考，不计继续期，申请严格早于参考日及另定期限才走本延续分支 | 555 CMR 9.01–03，提交时持证、程序符合、本非实质充分但委员会认定充分，无最终决定，背书续证另规
theorem continuation (old prior deadline day : Nat) :
    recert9 false false = true ∧ recert9 false true = false ∧
    (continues day (max old prior) deadline true false true false ↔
      day < min (max old prior) deadline) := by
  simp [recert9,continues]
  omega

def independentInterview (eligible agrees complies : Bool) :=
  eligible && agrees && complies

--@ 14984 14985 14986 | 独立申请的背景调查负面判断须先给十四日历日回应机会，口试时间合意且合规时已有的口试与调查资料均须纳入品行考量 | 555 CMR 9.05(3)–07，固定合格考官、合规调查，非判定通过，Division未自查时已缴费退还
theorem backgroundHearing (days : Nat) (agreed ran : Bool) :
    let considerBoth := true && independentInterview true agreed true
    let refund := true && !ran
    (14 ≤ days ∧ considerBoth = true ∧ refund = true ↔
     days ≥ 14 ∧ agreed = true ∧ ran = false) := by
  simp [independentInterview]

def conditionalPath (allMet soleExternal attributable appropriate otherwiseWarranted : Bool) :=
  if allMet then otherwiseWarranted else soleExternal && attributable && appropriate

--@ 14987 14988 | 首次未持证申请即使满二十一且其他标准全过仍可附条件；若有欠缺，情势适当不能代替唯一不可控且可归因门槛 | 555 CMR 9.08(2)(d)、9.09(1)–(2)，年龄本身不作归责实例，欠缺另指信息项，均非必给证
theorem discretionaryCertification (age : Nat) (h : 21 ≤ age) (attributable : Bool) :
    conditionalPath (decide (21 ≤ age)) false false false true = true ∧
    (conditionalPath false true attributable true true = true ↔ attributable = true) := by
  simp [conditionalPath,h]

--@ 14989 14990 | 只给条件证亦须告知复审及听证，背书双方谁先请求均须同时送对方副本，二十一日自电邮送达 | 555 CMR 9.10–11，固定书面、仅一方申请，不把拒绝无条件认证当撤销
theorem reciprocalCopy (agency applicantCopy agencyCopy : Bool) (delay : Nat) :
    let additionalNotice := !false
    let other := if agency then applicantCopy else agencyCopy
    (additionalNotice = true ∧ delay ≤ 21 ∧ other = true ↔
      delay < 22 ∧ ((agency = true ∧ applicantCopy = true) ∨
        (agency = false ∧ agencyCopy = true))) := by
  cases agency <;> simp <;> omega

def issueYear (already serving : Bool) (ref grant start : Nat) :=
  if already && serving then ref else max grant start

--@ 14988 14991 | 及时达成全部条件且无其他限制时，转正到期按附条件证视为签发时起三年，非转正日起 | 555 CMR 9.09(5)–(7)、9.12(2)，两类同月日整年，满足延后时钟，无撤销，非许可执勤
theorem convertedTerm (ref grant start converted : Nat) (h : ref < converted) :
    issueYear true true ref grant start + 3 < converted + 3 ∧
    issueYear false true ref grant start + 3 = max (grant + 3) (start + 3) := by
  simp [issueYear]
  omega

def supplementalSRO (sroCert equivalentProcess : Bool) := sroCert && equivalentProcess

--@ 14921 14991 | 已有校园警员认证并履行实质等同程序仅打开增项入口，不排除一般认证已受限无法从事对应警务 | 555 CMR 10.12与9.12(8)，固定受9.00规制的基础证，限定另有限制情形
theorem specialNotActive (sro procedure restricted : Bool) :
    let mayAdd := supplementalSRO sro procedure
    (mayAdd = true ∧ ¬(restricted = false) ↔
      sro = true ∧ procedure = true ∧ restricted = true) := by
  simp [supplementalSRO,and_assoc]

def cadetExam (age : Nat) := 19 ≤ age ∧ age < 26

--@ 20153 20154 20155 | 学员考试年龄可早于首次正式入伍，完成后愿任命仍受同梯次三分之一限制 | §§10、10A、11，年龄分别按报名末日与首次入伍日；他项资格外给，学员考试资格不等同实际录取
theorem cadetShare (age troop already : Nat) :
    ((cadetExam age ∧ ¬21 ≤ age) ↔ age = 19 ∨ age = 20) ∧
    (3 * (already + 1) ≤ troop ↔ already < troop / 3) := by
  unfold cadetExam
  omega

--@ 20153 20154 | 学员入班后十二月体能门槛不能当作现职复检时钟，现职首复检六十日、二复检九十日分别起算 | §§10、10A，现职达到适用条件、连续初检与首复检失败，二复检失败遇临时伤病仍保留调整职责路径
theorem fitnessTimelines (first second : Nat) (temp : Bool)
    (h : first ≤ 60 ∧ first ≤ second ∧ second ≤ first + 90) :
    second ≤ 150 ∧ (second = 150 → first = 60) ∧
    let cadetMet := (12:Nat) ≤ 12
    let deny := true && !temp
    (cadetMet ∧ deny = false ↔ temp = true) := by
  simp
  omega

def adverseMisdemeanour (confined civilian substantial certified : Bool) :=
  confined && !(civilian && substantial && certified)

--@ 20154 20158 | 普通轻罪因该罪实际入监触发任用障碍，文职实质贡献且获核准例外不自动惠及学员适任审查 | §§10A、14，排除重罪及94C、其他不适任，学员按制服任用适合性筛查
theorem civilianException (confined useful certified : Bool) :
    (adverseMisdemeanour confined false useful certified ≠
     adverseMisdemeanour confined true useful certified) ↔
       confined = true ∧ useful = true ∧ certified = true := by
  cases confined <;> cases useful <;> cases certified <;> decide

def priorService (general special proven trainingOnly : Bool) :=
  !trainingOnly && (general || special || proven)
def basePoints (result : Nat) (veteran : Bool) :=
  if veteran then result + 2 else result

--@ 20152 20155 | 仅指定徽章获奖资格有合格证明可进入退伍路径；仅列明训练现役排除，两分仅改变与原分差至多两分的弱排序 | §1、11，固定两名均过入伍考试、另一非退伍者原领先，名单排序不保证录取
theorem entryPoints (mine other : Nat) (h : mine < other) :
    let vet := priorService false false true false
    priorService false false false true = false ∧
    (other ≤ basePoints mine vet ↔ other - mine ≤ 2) := by
  simp [priorService,basePoints]
  omega

/- Raw inputs are tenths of percentage points, scores below in units of
   1/100000 of a point after the 85% written score weight. L is a common
   longevity contribution in the same units. No cap or rounding inferred. -/
def relativeBonus (raw L : Nat) := 85 * (102 * raw) + L
def pointBonus (raw L : Nat) := 85 * (100 * (raw + 20)) + L
def ordinary (raw L : Nat) := 85 * (100 * raw) + L

--@ 20172 14341 | 若把州法增百分之二读作相对比例，和规章加两个百分点仅在原分一百分完全相等；同资历八十分与八十一点八分可反转顺序 | §26(b)(1)与515 CMR 11.04(1)，退伍者与普通者均过纯笔试，十倍整数输入、无封顶舍入，非实务认定
theorem promotionReads (raw L : Nat) :
    (relativeBonus raw L = pointBonus raw L ↔ raw = 1000) ∧
    relativeBonus 800 L < ordinary 818 L ∧ ordinary 818 L < pointBonus 800 L := by
  unfold relativeBonus pointBonus ordinary
  omega

--@ 20172 14341 | 仅当非退伍者分处于两种加分后的严格开区间，才出现从落后到领先的翻转，分差带外不出现这一翻转 | §26与11.04，同等资历贡献，比较原始排序，选拔分组及平分另论，非假定两套同时约束
theorem reversalBand (raw peer L : Nat) :
    (relativeBonus raw L < ordinary peer L ∧ ordinary peer L < pointBonus raw L) ↔
      (102 * raw < 100 * peer ∧ peer < raw + 20) := by
  unfold relativeBonus pointBonus ordinary
  omega

def lieutenantAccrual (months : Nat) := 156 * (min 192 months - 96)

--@ 14339 14341 | 晋升中尉全部过关后，按第九十七至第一百九十二月逐月字面累计，规定示例对两位小数吻合，但未经舍入累计在十六年即停止 | 515 CMR 11.02及11.04，千分之一百分点为单位，另列十八年与百分之十五说明，不推实际适用舍入
theorem accrualText (months : Nat) (h : 192 ≤ months) :
    (lieutenantAccrual 162 + 5) / 10 = 1030 ∧
    lieutenantAccrual months = 14976 ∧ 192 = 16*12 ∧
    192 < 18*12 ∧ lieutenantAccrual (18*12) < 15000 := by
  unfold lieutenantAccrual
  omega

def promoDates (notice filing exam : Nat) := notice + 30 ≤ filing ∧ filing + 30 ≤ exam

--@ 20171 14334 14340 | 两类晋升公告与考试分处截止日前后至少三十日，合并六十日只有存在可选截止日时等价 | §25及515 CMR 10.03、11.03，固定连续法定日序，未加周末例外，另有公告内容和报名材料
theorem promotionDateChoice (notice exam : Nat) :
    (∃ filing, promoDates notice filing exam) ↔ notice + 60 ≤ exam := by
  constructor
  · rintro ⟨f,h⟩
    unfold promoDates at h
    omega
  · intro h
    exact ⟨notice+30, Nat.le_refl _, by omega⟩

def examModes (captain written assessment : Bool) :=
  written || (captain && assessment)

--@ 14332 14334 14336 14338 14340 14342 | 警督晋升与中尉或警长晋升的公告和申诉考试类型范围，相差恰为单独评估考试 | 515 CMR 10与11范围各固定合格报考者，前者Captain，固定已依程序报名，申诉成败另核
theorem appealModes (written assessment : Bool) :
    (examModes true written assessment ≠ examModes false written assessment) ↔
     written = false ∧ assessment = true := by
  cases written <;> cases assessment <;> decide

def hybrid (passWritten passAssess : Bool) := (passWritten,passWritten && passAssess)

--@ 20173 14335 | Captain混合晋升先过笔试方能参加评估，评估通过也不代替累计两年指定职级和十五年制服服务 | §26A(a)、515 CMR 10.04(3)，固定原职和考试资格，额外遴选门槛保留
theorem captainTrack (rankYears total : Nat) (assessed : Bool) :
    (hybrid true assessed = (true,true) ∧ rankYears ≥ 2 ∧ total ≥ 15 ↔
      assessed = true ∧ 1 < rankYears ∧ 14 < total) ∧
    hybrid false true = (false,false) := by
  simp [hybrid]
  omega

--@ 20174 14395 | 晋升Major来源限定Captain，若组遴选委员会则单一空缺仅两名该职级再加一名中尉不足三名合格候选 | §27及515 CMR 9.03，按合格者计，未组委员会不套三人下限，无任命推论
theorem majorPool (captains : Nat) (committee : Bool) :
    (3 ≤ captains + 1 ∧ ¬(committee = true → 3 ≤ captains)) ↔
      captains = 2 ∧ committee = true := by
  cases committee <;> simp <;> omega

--@ 20152 20176 | 给定相同下一级常规工资的参照值，Lieutenant与Captain分别加百分之十五点五和九，基数正则两者差额为基数千分之六十五 | §§1、28A，按可整除千单位基数比较比例，非实际两职薪资排序
theorem commissionedRate (k : Nat) (h : 0 < k) :
    let lieutenant := 1155 * k
    let captain := 1090 * k
    lieutenant - captain = 65*k ∧ captain < lieutenant := by
  omega


def workplaceProceeding (eligible violent written : Bool) := eligible && violent && written

--@ 20153 20208 | 罢工等劳资争议中仅口头征调不能越过实际暴力及州长书面令双门槛 | §§10、54，假定州警在辖区内被召属一般协助范围，先审特别限制，不推拒绝即受罚
theorem labourCall (violence written : Bool) :
    (workplaceProceeding true violence written = false ↔
      violence = false ∨ written = false) ∧ workplaceProceeding true true false = false := by
  cases violence <;> cases written <;> decide

def swornRole (month : Nat) (before firstAssigned completed : Bool) :=
  month ≤ 3 ∧ before = true ∧ firstAssigned = true ∧ completed = true

--@ 20156 20159 20165 | 就职三个月内宣誓且履职前完成不等于已有制服警察执法资格，首次入伍还须获派并完成训练 | §§12、15、20，限定在勤亲见州占建筑内轻罪这一特定权能，其他资格及合法性外定
theorem initialExercise (month : Nat) (assigned done inBuilding adjacent : Bool) :
    (swornRole month true assigned done ∧ (inBuilding = true ∨ adjacent = true) ↔
      month < 4 ∧ assigned = true ∧ done = true ∧ (inBuilding = true ∨ adjacent = true)) ∧
    ¬swornRole 3 true true false := by
  simp [swornRole,and_assoc]
  omega

def suspendRoute (complaint referral trust : Bool) (years : Nat) :=
  1 ≤ years ∧ (complaint = true ∨ referral = true ∨ trust = true)

--@ 20157 20196 | 满一年且转检可进无薪行政停职裁量；原令走§43的最低十日申诉期，与出现重大变化可提前的年度复查分开 | §§13(b)、43，固定事前通知事实基础、听取答复及合理根据；原令非c.31路径，复查后另论
theorem suspensionReview (years days : Nat) (change : Bool) :
    (suspendRoute false true false years ∧ days ≤ 10 ∧ change = false ↔
      0 < years ∧ days < 11 ∧ change = false) ∧
    (days ≤ 10 → ∀ period : Nat, 10 ≤ period → days ≤ period) := by
  constructor
  · cases change <;> simp [suspendRoute] <;> omega
  · intro h period hp
    omega

def travelStatus (travelling publicWay policeService : Bool) :=
  travelling && publicWay && policeService

--@ 20160 | 从住所赴岗位的公共道路警务通勤可作工伤补偿在勤认定，若另有严重且故意不当行为则不满足本条酌付医疗费门槛 | §16，适格人员及伤残外定，第二句限补偿，未从视同在勤推出医疗付款
theorem commute (road serious wilful : Bool) :
    (travelStatus true road true = true ∧ (serious && wilful) = true ↔
      road = true ∧ serious = true ∧ wilful = true) := by simp [travelStatus]

--@ 20162 35203 | 非紧急但异常需求也可要求加班；按两周平均且两天不等长的总工时合计恰八十，当日超额仍可独立触发一点五倍工资 | §18、c.149 §30C，合格部门请求，常规八小时，两周各五工作日，首日十、次日六、余八日各八，无重计
theorem compressedOvertime (rate : Nat) :
    (false || true || false) = true ∧ 10+6+8*8 = 40*2 ∧
    ((10-8) * (3*rate)) / 2 = 3*rate := by
  refine ⟨rfl, by decide, ?_⟩
  omega

--@ 20163 25322 | 州、市警员证件均有秘书制规裁量，市镇仍须给全职警员发证，合法核身请求触发出示 | §19及c.41 §98D，授予制规权不等同强制制规，固定在职市镇警员，无其他要求
theorem identificationCard (regulation issued fullTime lawful shown : Bool) :
    let municipal := (fullTime = true → issued = true) ∧ (lawful = true → shown = true)
    let mayRegulate := regulation = true ∨ regulation = false
    (municipal ∧ mayRegulate ↔ municipal) ∧
      (fullTime = true → issued = false → ¬municipal) := by
  grind

--@ 20165 20166 | 首次州警的完成训练前限制与市镇自愿参加不同，市镇一旦自愿参加即须偿还必要费用 | §§20–21，后者限本条项目、费用全属必要，未推出市镇培训整体任意
theorem outsideTraining (joined finished : Bool) (fee : Nat) (h : 0 < fee) :
    let reimbursement := if joined then fee else 0
    (0 < reimbursement ∧ finished = false ↔ joined = true ∧ finished = false) := by
  cases joined <;> simp [h]

def reviewBefore (cba transfer practicable : Bool) := !cba && transfer && practicable

--@ 20167 | 调任导致主管变更且可行时在变更前考评，与集体协议另定的年度提交例外分离 | §22，限定无其他变动、协议明确另定整项提交安排，未消灭年度归档义务
theorem reviewTransfer (cba transfer possible : Bool) :
    (reviewBefore cba transfer possible ≠ (!cba && transfer) ↔
      cba = false ∧ transfer = true ∧ possible = false) := by
  cases cba <;> cases transfer <;> cases possible <;> decide

def qualifyingReport (day firstWednesday : Nat) (enlist promotion house senate : Bool) :=
  day ≤ firstWednesday ∧ enlist = true ∧ promotion = true ∧ house = true ∧ senate = true

--@ 20168 | 平权办公室上年度报告两种努力、两院送达缺一不齐，十二月首个星期三当日可交 | §23，给定实际首周三日序，考虑候选人属may，不推配额或录用
theorem affirmativeReport (wed : Nat) (enlist promotion : Bool) :
    (qualifyingReport wed wed enlist promotion true true ↔ enlist = true ∧ promotion = true) ∧
    ¬qualifyingReport wed wed true true true false ∧
    ¬qualifyingReport (wed+1) wed true true true true := by simp [qualifyingReport]

--@ 20169 | 同级因裁撤离任的复职权至少持续两年，法定优先在外部新任前，不能用部门总工龄逆转同级工龄顺序 | §§24、10，固定在权利期内、规则合格的两位无同分者，排除其他优先身份
theorem rankSeniority (months guarantee r₁ r₂ prior₁ prior₂ : Nat)
    (h : months < 24 ∧ guarantee ≥ 24 ∧ r₁ > r₂ ∧
      prior₂ + r₂ > prior₁ + r₁) :
    months < guarantee ∧ r₂ < r₁ ∧ ¬ prior₂+r₂ ≤ prior₁+r₁ := by omega

def courtReview (received filed : Nat) :=
  (received ≤ filed ∧ filed ≤ received+45) ∨ (40 ≤ filed ∧ filed ≤ 40+45)

--@ 20170 20158 | 有重罪任职障碍必须拒绝残障复职认证；拒绝收件后45日与法定答复期满后45日的联合审查窗不总相同 | §§24A(a)(b)、14，自书面申请受领起日序，拒绝已收，住所地高院，窗口按either两路直读不定诉期争议
theorem disabilityReturn (received filed : Nat) (h : received ≤ filed ∧ 40 ≤ filed) :
    let mustDeny := true || adverseMisdemeanour false false false false
    mustDeny = true ∧ (courtReview received filed ↔ filed ≤ max received 40 + 45) ∧
    courtReview 20 84 ∧ ¬(84 ≤ 20 + 45) := by
  simp [courtReview]
  omega

def transferBar (anotherForce colonelAppointment : Bool) :=
  anotherForce && !colonelAppointment

--@ 20178 20153 | 非本部门警员一般转任禁止对§3首长任命有保留，但十年全职执法和五年高管经历仍须分别满 | §§3、10，仅相加两类经验计数，任职时间可重叠，秘书推荐等另核，仅比较经验条件
theorem seniorOffice (sworn senior : Nat) :
    transferBar true false = true ∧ transferBar true true = false ∧
    (sworn ≥ 10 ∧ senior ≥ 5 → sworn + senior ≥ 15) ∧
    ¬(9 ≥ 10 ∧ 6 ≥ 5) ∧ 9+6 ≥ 15 := by
  simp [transferBar]
  omega

--@ 20192 20203 20214 20225 20230 | 本章四分部各有二、二、三、二局，总数九仍不足以验证特别警务分部配置 | §§4–8，限原列结构、排除§3批准的另行改组，不把特别单位作局，不主张独立自然人人数下限
theorem branchAllocation (field intelligence special support : Nat) :
    (field = 2 ∧ intelligence = 2 ∧ special = 3 ∧ support = 2 →
      field + intelligence + special + support = 9) ∧
      2+3+2+2 = 9 ∧ ¬(3=2 ∧ 2=3) := by omega

--@ 20231 20158 | 专家与办事员任免免于普通公务员章，不使重罪录用禁令失效 | §§9、14，固定目标岗位及任命必要性，仅审c.31豁免、c.30 §§45、46、46C适用项符合及§14障碍，无文职特批
theorem exemptClerks (felony controlled confined civilService class45 class46 class46C : Bool) :
    let barred := felony || controlled || adverseMisdemeanour confined true false false
    let permitted := (true || civilService) && class45 && class46 && class46C && !barred
    (permitted = true ↔ class45 = true ∧ class46 = true ∧ class46C = true ∧
      felony = false ∧ controlled = false ∧ confined = false) := by
  simp [adverseMisdemeanour,and_assoc]

def assignmentFunds (retirement benefits oversight proper paid : Bool) :=
  retirement && benefits && oversight && (!proper || paid)

--@ 20177 20179 20180 | 道路、机场和水资源三份警务协议均须雇员福利与监督拨付约款，任一合同缺项不能用其余合同弥补 | §§29–31，仅比较每份合同指定条款，正确请领时须含随支应付，紧急指挥保留不作财务豁免
theorem separateContracts (road airport water : Bool) :
    let a := assignmentFunds true true road true true
    let b := assignmentFunds true airport true true true
    let c := assignmentFunds water true true true true
    ((a && b && c) = true ↔ road = true ∧ airport = true ∧ water = true) := by
  simp [assignmentFunds,and_assoc]

--@ 20185 41613 | 法院电子送结案资料与州警向联邦索引随送封存命令并非同一触发，既传指纹且涉封存才进该随附分支 | §36、c.211B §22，固定成人刑事案及资料目的，排除未成年人特别封存和删除
theorem indexedDispositions (indexed sealingOrder : Bool) :
    let courtSends := sealingOrder
    let accompany := indexed && sealingOrder
    (courtSends ≠ accompany ↔ indexed = false ∧ sealingOrder = true) := by
  cases indexed <;> cases sealingOrder <;> decide

def warrantRequest (issued subject sole identity : Bool) :=
  issued && subject && sole && identity

--@ 20186 | 令状目标的识别资料请求要求唯一定位目的，不可扩及同住人；同为身份字段并不足够 | §36A，固定州或地方警方向州机构请求，其他权限及上位法未判
theorem limitedTarget (sole identity : Bool) :
    (warrantRequest true true sole identity ≠ warrantRequest true false sole identity ↔
      sole = true ∧ identity = true) := by simp [warrantRequest]

--@ 20187 | 列举罪名释放前七日通知不可行时改为尽快通知，不是只要少于七日就豁免 | §37，限定在押受刑人和书面通知，尽快性及能否遵守外判
theorem releaseClock (lead : Nat) (possible prompt : Bool) (h : lead < 7) :
    ((if possible then 7 ≤ lead else prompt = true) ↔
      possible = false ∧ prompt = true) := by
  cases possible <;> simp <;> omega

--@ 20188 20193 | 毒品违法调查与定罪后书记员立即报告时点不同，逮捕可先进入情报资料，不能仅凭逮捕推出定罪报告 | §§38(a)(d)、40，固定所列违法、无其他案件，限职责，不裁报告公开
theorem arrestAndConviction (arrest conviction : Bool) :
    let information := true && arrest
    let clerk := true && conviction
    (information = true ∧ clerk = false ↔ arrest = true ∧ conviction = false) := by simp

def labCert (signed sworn designated : Bool) := signed && sworn && designated

--@ 20189 20194 | 两类部门证明均有签署宣誓文字条件，指定非化学师分析员仅在§39(b)角色列内；即使达标仍不能绕开刑事对质权 | §§39(b)、41角色比较，固定各自材料及提交人；对质为独立外加条件，非对所有报告裁定证言性质
theorem swornEvidence (signed sworn chemist confrontation : Bool) :
    let drug := labCert signed sworn true
    let separate := labCert signed sworn chemist
    (drug ≠ separate ↔ signed = true ∧ sworn = true ∧ chemist = false) ∧
    (drug = true → (drug && confrontation) = confrontation) := by
  unfold labCert
  grind

--@ 20189 20190 20191 | 警方提交的两类样本均须确认执法用途，另有独立药物检验质量制度要求，不因单次用途成立而满足 | §§39(a)、39A、39B，固定各自合格送交，限用途与分析员和实验室能力标准，不涉及实验操作
theorem independentOversight (purpose lab analysts : Bool) :
    let requests := (true && purpose, true && purpose)
    (requests = (true,true) ∧ ¬(lab = true ∧ analysts = true) ↔
      purpose = true ∧ (lab = false ∨ analysts = false)) := by
  simp
  grind

--@ 20195 | 外州权属记录须相应保管人认证，抗辩推翻初证后方进入合理延期传唤车主的裁量分支 | §42限列举程序、异州登记且无本州替代材料，抗辩外判，非自动延期或入罪
theorem titleRebuttal (keeper rebutted : Bool) :
    let proof := true && keeper
    let postponement := proof && rebutted
    (proof ≠ postponement ↔ keeper = true ∧ rebutted = false) := by
  cases keeper <;> cases rebutted <;> decide

def earlySale (perish decline costly : Bool) := perish || decline || costly

--@ 20198 20199 | 六个月内不适用无人证明的一般延后拍卖时，易腐、严重贬值或预期保管费更高任一仍可打开提前拍卖 | §§45–46，非现金、无权属主张，固定合理先行通知，非自动出售
theorem earlyAuction (month : Nat) (perish decline : Bool) (value expense : Nat) (h : month < 6) :
    ¬(6 ≤ month) ∧ (earlySale perish decline (decide (value < expense)) = true ↔
      perish = true ∨ decline = true ∨ value < expense) := by
  simp [earlySale,or_assoc]
  omega

--@ 20198 20200 20201 | 扣费后上缴不消灭物主请求，现金取得后三十个月与拍卖后二十四个月两个截止点只在第六月售出时相同 | §§45、47–48，从占有起同日整月，售出可有特别路径，权属证明充分，费用不超过价款
theorem propertyClocks (sale gross fees : Nat) (h : fees ≤ gross) :
    (sale + 24 = 30 ↔ sale = 6) ∧ gross - fees + fees = gross ∧
    (sale > 6 → sale + 24 > 30) := by omega

--@ 20197 20198 | 列举申请文书的两年后处置许可与无主遗失财物的六月拍卖时钟不能混用 | §§44、45，固定十三整月、非易腐普通动产、通知齐备、无人举证，文书限本条
theorem agencyDisposal (age : Nat) (h : age = 13) :
    age > 6 ∧ ¬ age > 24 := by omega


def alertEntry (age : Nat) (abduction danger useful runaway custody : Bool) :=
  (decide (age < 18) && abduction && danger && useful) &&
    (!(runaway || custody) || (abduction && danger))

--@ 20227 | 失踪警报离家或监护争执排除所带例外，在已满足一般启动三要件时不再减少组合 | §71(a)(d)(i)，限定未满十八周岁且两款危险认定同值，may启动，其他人群和判断标准另查
theorem alertRedundancy (age : Nat) (abduction danger useful runaway custody : Bool) :
    alertEntry age abduction danger useful runaway custody =
      (decide (age < 18) && abduction && danger && useful) := by
  unfold alertEntry
  grind

--@ 20228 20229 | 认证全年中断时，向秘书四个季度报告与内部审计年度报告并存，年报还须在四月三十日前送委员会并在线保存历年 | §§72(e)、73，固定全年无认证或认可，日期为同年四月日序，年度送达为监察长职责
theorem accreditationLapse (quarters day : Nat) (archive : Bool) :
    (day ≤ 30 ∧ archive = true ∧ quarters < 4 ↔
      day < 31 ∧ archive = true ∧ ¬quarters ≥ 4) := by
  cases archive <;> simp <;> omega

--@ 20226 | 博彩执法组在持牌场所的非公务下注明禁，公务例外也不解除道德准则 | §70，固定单位警员、适格场所，不推出公务下注当然合法
theorem gamingEthics (official wager observes : Bool) :
    let barred := wager && !official
    (barred = false ∧ observes = true ↔
      (wager = false ∨ official = true) ∧ observes = true) := by
  cases official <;> cases wager <;> cases observes <;> decide

def regionalAssignment (requested borders includes : Bool) :=
  requested && (borders || includes)

--@ 20204 25327 | 联邦保留地征调的市镇分支有邻接或包含要求，普通市际支援依适格请求而无此地理要件 | c.22C §50与c.41 §99，限市镇长官、分别收到适格请求的两类事务，非当然派员，市际民事送达除外
theorem assignmentBoundary (requested borders includes : Bool) :
    (regionalAssignment requested borders includes ≠ requested ↔
      requested = true ∧ borders = false ∧ includes = false) := by
  cases requested <;> cases borders <;> cases includes <;> decide

--@ 20205 20206 20207 | 铁路公司申请指定公民并获任后即有任命登记公开义务，执照还要收到宣誓回执；撤回有终止效果 | §§51–53，固定资格与合法任命，撤回指不再需要并已备案，不将执照等同于任命本身
theorem railRecord (citizen chosen returned revoked withdrawal : Bool) :
    let appointed := citizen && chosen
    let recording := appointed
    let issue := appointed && returned
    let remains := appointed && !(revoked || withdrawal)
    (recording ≠ issue ↔ citizen = true ∧ chosen = true ∧ returned = false) ∧
    (remains = true → recording = true ∧ revoked = false ∧ withdrawal = false) := by
  grind

def trainingAccept (since1994 : Bool) (hours : Nat) (annual : Bool) :=
  (since1994 = true → 300 ≤ hours) ∧ annual = true

--@ 14363 14365 14366 14368 | 1994年7月1日起特别州警新训含等效程序至少三百小时，旧任也须年度在职培训，欠缺可进入不续执照等裁量 | 515 CMR 5.03、5.05–06、5.08，仅§§56–68雇员任命，培训批准外定，不推失效自动发生
theorem specialTraining (hours : Nat) (annual : Bool) :
    (trainingAccept false hours annual ∧ ¬trainingAccept true hours annual ↔
      annual = true ∧ hours < 300) ∧ ¬trainingAccept false hours false := by
  simp [trainingAccept]
  grind

--@ 14363 14367 | 被指定为特别州警主管者按月报告机关凭宣誓书或宣誓陈述申请的已发令状，另报上月辖区重罪 | 515 CMR 5.03、5.07(1)(c)(2)，固定有权法院，仅比较所列内容是否须纳入月报
theorem dualMonthly (chief affidavit sworn issued felony : Bool) :
    let detail := chief && issued && (affidavit || sworn)
    let crime := chief && felony
    (detail = true ∧ crime = false ↔
      chief = true ∧ issued = true ∧ (affidavit = true ∨ sworn = true) ∧ felony = false) := by
  grind

--@ 20210 20223 | 两种特别州警均无无令状逮捕权限，但儿童保护协会任命至少二人三年，特别调查局另需批准与认证、任期一年 | §§56、68，固定合格雇员、机关请求，POST及其他要求保留，限本条权限
theorem appointmentsDiffer (n months : Nat) (approved trained : Bool) :
    (n ≥ 2 ∧ months = 36 → ¬(approved = true ∧ trained = true ∧ months = 12)) ∧
    ((approved = true ∧ trained = true ∧ months = 12) →
       ¬(n ≥ 2 ∧ months = 36)) := by omega

def serviceBasis (oneYear legit subject : Bool) := oneYear && legit && subject

--@ 20211 20221 20222 | 一年特别任命的实体事由随申请机关变化，动物保护、失业法指定违法、彩票活动关联三者不可互代 | §§57、66、67，机关请求及认证已具，彩票限列名职务，固定一年内，非一般逮捕权判断
theorem specificOffices (accredited title cruelty fraud lottery : Bool) :
    let a := serviceBasis true accredited cruelty
    let e := serviceBasis true true fraud
    let l := serviceBasis true title lottery
    ((a,e,l) = (true,false,true) ↔
      accredited = true ∧ cruelty = true ∧ fraud = false ∧ title = true ∧ lottery = true) := by
  simp [serviceBasis,and_assoc]

def terrain (controlled framingham : Bool) := controlled && framingham

--@ 20212 20219 | 港务雇员任命的管领地要件与民防主任管领且须在Framingham的双限制相异 | §§58、64，各自机构内合格且未被免任、年度任期内，民防已获指定认证，历史机构存续未判
theorem civilDefence (charged location : Bool) :
    (charged ≠ terrain charged location ↔ charged = true ∧ location = false) := by
  cases charged <;> cases location <;> decide

def birthdayRenewal (months : Nat) (birthday : Bool) :=
  12 ≤ months ∧ months ≤ 24 ∧ birthday = true

--@ 20213 20215 20217 | 精神健康或发育服务、公共卫生与州营退伍军人之家可选签发后一至二年生日到期；前两项明列届满终职，后一项另明不需服务通知 | §§59、60、62，只比较明文触发，生日同日整月；不由§62未并列推持过期执照仍可履职
theorem licenseVsOffice (expiry noNeed revoked : Bool) (month : Nat) :
    let health := expiry || revoked || noNeed
    let homeNotice := noNeed
    (health ≠ homeNotice ↔ noNeed = false ∧ (expiry = true ∨ revoked = true)) ∧
    (birthdayRenewal month true ↔ month ∈ [12,13,14,15,16,17,18,19,20,21,22,23,24]) := by
  constructor
  · grind
  · simp [birthdayRenewal]
    omega

--@ 20220 20213 | Middlesex疗养院任命覆盖使用或占用场地，与卫生机构法条要求管领不等价 | §§65、59，按两类机构分别设置同类事实，只比较文字地域条件，现有机构与管辖另核
theorem occupancyOnly (owned used occupied managed : Bool) :
    ((owned || used || occupied) = true ∧ managed = false ↔
     (owned = true ∨ used = true ∨ occupied = true) ∧ managed = false) := by
  simp [or_assoc]

def privateLog (disabled sensitive domesticArrest : Bool) (age : Nat) :=
  disabled || sensitive || domesticArrest || decide (age < 18)

--@ 20218 25324 | 已有依§63任命特别州警的高校须建日志；不涉另三项例外时同类逮捕在十八周岁改变分册保密触发 | §98F(iv)，任命已成且任期有效，非只有申请，排除其他法定不公开，成人不推普遍披露
theorem campusLog (appointed disabled sensitive family : Bool) :
    (appointed && privateLog disabled sensitive family 17) ≠
      (appointed && privateLog disabled sensitive family 18) ↔
      appointed = true ∧ disabled = false ∧ sensitive = false ∧ family = false := by
  simp [privateLog]
  grind

--@ 20202 25325 25324 | 侦查表须设家暴栏与实际家暴响应信息须另册保密是两个步骤，不因表格预留栏位本身触发另册 | c.22C §49、c.41 §§98G、98F(ii)，固定部门要求使用制式表，成人非其他保护情形
theorem abuseField (response : Bool) :
    let stateSpace := true
    let localSpace := true && true
    let separate := privateLog false response false 25
    (stateSpace = localSpace ∧ (localSpace ≠ separate ↔ response = false)) := by simp [privateLog]

--@ 25326 | 警员失当投诉和解中即使条款只限贬损，缺投诉人书面请求也在禁令中 | §98H，固定适格机关和投诉人，无相似其他条款，书面请求仅去掉此项禁令
theorem settlementTerms (secret criticism complainant written : Bool) :
    let prohibited := (secret || criticism) && !(complainant && written)
    (secret = false → (prohibited = true ↔
      criticism = true ∧ (complainant = false ∨ written = false))) := by
  grind

def victimPortal (anonymous updates continuous : Bool) := anonymous && updates && continuous

--@ 25313 21377 | 尚未报案的非调查类证据包不受七工作日转交要求，仍须纳入追踪并允许匿名连续查询和更新 | §97B½与§18X(b)，限法定证据包和信息权，不涉及采集或检验方法，通知及接收义务保留
theorem anonymousTracking (reported anonymous updates continuous : Bool) :
    let mustTransmit := !(true && !reported)
    let right := victimPortal anonymous updates continuous
    (mustTransmit = false ∧ right = true ↔
      reported = false ∧ anonymous = true ∧ updates = true ∧ continuous = true) := by
  simp [victimPortal,and_assoc]

--@ 25314 | 强奸报案专线既须全天可用又须在市镇广泛公布号码和单位活动，白天可用不能补夜间 | §97C，仅专线可及及宣传条件，其他服务外给
theorem allHours (night publicNumber publicActivities : Bool) :
    (true && night && publicNumber && publicActivities) = true ↔
      night = true ∧ publicNumber = true ∧ publicActivities = true := by simp [and_assoc]

--@ 25316 | 接纳条文的市镇警长可无损薪资和假期参加列名年会，保薪但扣假仍缺一项 | §97E仅列明协会年会，许可而非强制参会
theorem chiefsConvention (accept pay vacation : Bool) :
    ((accept && pay && vacation) ≠ (accept && pay) ↔
      accept = true ∧ pay = true ∧ vacation = false) := by
  cases accept <;> cases pay <;> cases vacation <;> decide

def otherDuty (labour fire ordinary required : Bool) :=
  (required && fire) || (labour && (fire || !ordinary))

--@ 25317 | 志愿消防在普通情形不受强令条款限制，劳资争议中的消防或非常规任务另有禁止 | §97F，市镇警员在班，区分强制和执行行为，其他权限保留
theorem prohibitedSubstitution (labour ordinary : Bool) :
    (otherDuty labour true ordinary false = labour) ∧
    (otherDuty true false ordinary false = !ordinary) ∧
    otherDuty false true ordinary true = true := by simp [otherDuty]

--@ 25318 44009 | 示威中被捕被控的指纹照相文字为可，若又是被捕且被控重罪则另有强制规则，不能由前者推出免除 | §98与c.263 §1A，限定合法逮捕，未判集会、拦查或其他刑事权限
theorem demonstrationRule (felony took : Bool) :
    let permissive := took = true ∨ took = false
    (permissive ∧ ¬(felony = true → took = true) ↔ felony = true ∧ took = false) := by grind

--@ 25319 | 依法可无令状逮捕且辖内亲见仍须新鲜并连续追赶才走本项跨市路径 | §98A，仅本法明示路径，普通法及其他授权另论
theorem continuedPursuit (fresh continuous warrantless : Bool) :
    (fresh && continuous && true && warrantless) ≠ (fresh && warrantless) ↔
    fresh = true ∧ warrantless = true ∧ continuous = false := by grind

def patrolMin (population : Nat) := population / 10000 + if 5000 < population % 10000 then 1 else 0

--@ 25320 | 已接纳且四万人以上的市镇，余数不足一半与超过一半之间最低步巡人数增加一名 | §98B按major portion严格过半读，证明排除恰半争点，按时点非日均
theorem footPatrol (k : Nat) (h : k ≥ 4) :
    40000 ≤ k*10000 + 4999 ∧ patrolMin (k*10000+4999) = k ∧
    patrolMin (k*10000+5001) = k+1 := by
  unfold patrolMin
  split <;> split <;> omega

--@ 25321 25322 | 已接纳的市镇可用编号代替姓名标牌，但全职警员仍须携带并按合法核身请求出示证件 | §§98C–D，固定未戴名牌、制服全职警员和合法请求
theorem badgeAndCard (number carrying shown : Bool) :
    let badgeOK := false || number
    let compliant := badgeOK && carrying && shown
    (badgeOK ≠ compliant ↔ number = true ∧ (carrying = false ∨ shown = false)) := by grind

--@ 25323 | 公募使用警察或消防员相关字样须列主办市镇组织名，任一种单独出现亦触发 | §98E，派生词归同类，固定公开募捐，限该条
theorem solicitation (police fire named : Bool) :
    let missing := (police || fire) && !named
    (missing ≠ (police && fire && !named) ↔ police ≠ fire ∧ named = false) := by
  cases police <;> cases fire <;> cases named <;> decide

def residency (distance : Nat) (localRule later home : Bool) :=
  if localRule && later then home else decide (distance ≤ 15)

--@ 25328 | 从边界量距符合十五英里但不住本市的警员，地方居住规则在其采纳前后任命有差别 | §99A限1978年8月1日后任命的正式市警，地方条例或协议满足法定条件，不涉及同日界点
theorem townResidence (miles : Nat) (localRule : Bool) :
    (residency miles localRule true false ≠ residency miles localRule false false ↔
      localRule = true ∧ miles ≤ 15) := by
  cases localRule <;> simp [residency]


def governorChain (office listed lawEnforcement colonel : Bool) :=
  office && listed && lawEnforcement && colonel

--@ 21381 21349 21350 20164 | 州长下设公共安全行政办公室、州警列入其内、执法副秘书督管与指挥官具体管领是可并存的层次 | c.6A §§2、18、18½与c.22C §2，仅核给定层级要素，非撤销或个案命令优先关系
theorem sharedSupervision (office listed deputy chief : Bool) :
    let lineManagement := office && listed && deputy
    let checks := governorChain office listed deputy chief
    governorChain true true true true = true ∧
      (checks ≠ lineManagement ↔
       office = true ∧ listed = true ∧ deputy = true ∧ chief = false) := by
  unfold governorChain
  grind

def commonPortal (consent needed relevant : Bool) := (true,consent && needed && relevant)

--@ 21353 | MassHealth与营养补助同时申请的选项不因拒绝共享而消失，相关申请材料互通则须同意、相关、需要 | §18AA，限共同门户、已请求的福利及相应资格机关，不判能否获批
theorem combinedBenefits (consent needed relevant : Bool) :
    commonPortal consent needed relevant = (true,false) ↔
      consent = false ∨ needed = false ∨ relevant = false := by
  cases consent <;> cases needed <;> cases relevant <;> decide

def accessiblePSAP (ani ali disabled behavioural : Bool) := ani && ali && disabled && behavioural

--@ 21352 21355 21356 | 主接警点已具号码与位置自动显示仍可缺残障或心理与物质使用请求处理功能，全天值守也不补足 | §§18A、C、D，固定本市首次接收、24小时每周七日；两个获批功能不假定两套实体设备
theorem equalResponse (disabled behavioural : Bool) :
    (24*7 = 168 ∧ accessiblePSAP true true disabled behavioural = false ↔
      disabled = false ∨ behavioural = false) := by
  cases disabled <;> cases behavioural <;> decide

def mlsGate (newSystem substantial : Bool) (date : Nat) :=
  20090701 ≤ date ∧ (newSystem = true ∨ substantial = true)

--@ 21363 15003 15004 | 多线电话扩容以首次行动时容量累计，先后各不超过原基数一半仍可合计触发；刚好一半不触发 | §18J、560 CMR 4.02–03，2009年7月1日后、无整体更换等其他路径，正基数同一指标
theorem capacityComposition (base a b : Nat) (ha : 2*a ≤ base) (hb : 2*b ≤ base) :
    ¬mlsGate false (decide (base < 2*a)) 20260101 ∧
    ¬mlsGate false (decide (base+a < 2*b)) 20260101 ∧
    (mlsGate false (decide (base < 2*(a+b))) 20260101 ↔ base < 2*(a+b)) ∧
    mlsGate false (decide (100 < 2*(30+21))) 20260101 := by
  simp [mlsGate]
  omega

def waivable (infeasible excessive benefit : Bool) :=
  infeasible || (excessive && !benefit)

--@ 21363 15005 | 无障碍豁免只凭高成本但仍有残障群体利益且技术可行不足；直拨未合规的提示贴须双语和至少十二号粗体 | §18J、560 CMR 4.04，技术或高费无益按两支读，豁免未获，贴纸不治愈不可直拨
theorem accessNotice (cost english spanish : Bool) (size : Nat) :
    waivable false cost true = false ∧
    ((english = true ∧ spanish = true ∧ size ≥ 12) ↔
      ¬(english = false ∨ spanish = false ∨ size < 12)) := by
  simp [waivable]

--@ 15007 15008 | 场内非固定电话自动定位技术不可行仍须手动更新或合格替代信息，未被要求测试不消灭备查记录 | 560 CMR 4.06、4.07，2020年2月16日后新装且已过2022年2月16日，限规章列举的替代条件
theorem dispatchable (manual alternative records : Bool) :
    let location := if false then false else manual || alternative
    let testRequired := false
    (location = true ∧ records = false ∧ testRequired = false ↔
      records = false ∧ (manual = true ∨ alternative = true)) := by
  grind

--@ 21359 21362 | 保留一年录音不等于可以公开广播，消防监听还须安全场所、受训限制及不降低系统性能 | §§18G、I，增强服务点、合规集体协商、监听固定全天，月份按整月
theorem monitoredPrivacy (months : Nat) (secure trained broadcast degrades : Bool) :
    let ok := secure && trained && !broadcast && !degrades
    (months ≥ 12 ∧ ok = false ↔
      months ≥ 12 ∧ (secure = false ∨ trained = false ∨ broadcast = true ∨ degrades = true)) := by
  grind

--@ 21360 21364 | 增强服务附加费重核调查九十日未决定触发视为批准，但不由此扩张至普通互联语音费率监管 | §§18H及18K，固定合格调查且期限已满，决定日自启动计，普通费率非附加费或增强服务
theorem impliedApproval (issued enhanced surcharge : Bool) (day : Nat) :
    let timely := issued = true ∧ day ≤ 90
    let reserved := !(enhanced || surcharge)
    (¬timely ↔ issued = false ∨ 91 ≤ day) ∧
    (reserved = true ↔ enhanced = false ∧ surcharge = false) ∧
    ((¬timely ∧ reserved = true) → enhanced = false) := by grind

def prepaid (advance finite enhanced : Bool) (date : Nat) :=
  advance = true ∧ finite = true ∧ enhanced = true ∧ 20090701 ≤ date

--@ 14994 14995 14997 | 预付有限用量且可用增强服务的无线业务，自门槛日起月末三十日内汇缴，整分管理扣费上限为月费收入百分之一向下取整 | 560 CMR 3.02–03、3.05，仅测完整业务期间，收入与扣费整分、其他定义要件齐，不推现行具体费率
theorem prepaidFee (date revenue fee lag : Nat) (h : date ≥ 20090701) :
    prepaid true true true date ∧
    ((lag ≤ 30 ∧ 100*fee ≤ revenue) ↔ lag < 31 ∧ fee ≤ revenue / 100) := by
  simp [prepaid,h]
  omega

--@ 14998 14999 | 每月收入报告与年度联系资料更新不替代可用时向增强接警点传递号码位置的独立要求 | 560 CMR 3.06–07，假定整年且全部业务，限定两项资料均可用的呼叫，非面向公众
theorem reportingDistinct (months years : Nat) (number location : Bool)
    (h : months = 12 ∧ years = 1) :
    (months ≥ 12 ∧ years ≥ 1 ∧ (number && location) = false ↔
      number = false ∨ location = false) := by
  cases number <;> cases location <;> simp [h.1,h.2]

--@ 21357 15000 15021 | 预付通信商或接警点民事执行可由部门请求或总检察长主动进入，接警点拨款扣留另看不合规 | §18E、560 CMR 3.08、5.12，固定法定主体及义务，执行和扣款均为可选
theorem grantEnforcement (request initiative failed : Bool) :
    let prepaidSuit := request || initiative
    let psapSuit := request || initiative
    let withholding := failed
    (prepaidSuit = psapSuit ∧
     (psapSuit = true ∧ withholding = false ↔
      (request = true ∨ initiative = true) ∧ failed = false)) := by simp

--@ 15013 15016 | 已有话务认证者保持急救调度员资格，通常年度十六小时中至少两小时行为健康，心肺复苏和调度证书均还须维持 | 560 CMR 5.04、5.07，排除等效培训，适用继续教育年度，专业课含于总量
theorem dispatchRenewal (allHours behavioural : Nat) (cpr dispatch : Bool)
    (h : allHours = 16 ∧ behavioural ≤ allHours) :
    let renew := 16 ≤ allHours ∧ 2 ≤ behavioural ∧ cpr = true ∧ dispatch = true
    (¬renew ↔ behavioural < 2 ∨ cpr = false ∨ dispatch = false) := by
  grind

--@ 15012 15015 15017 | 两市获批区域接警点拟作认证调度资源须申请；实际提供时随机复审、书面医务批准与反馈不能由申请替代 | 560 CMR 5.03、5.06、5.08，固定获批区域安排、已提供认证调度，复审文件已备，其他条件另核
theorem dispatchQuality (towns : Nat) (filed random signed feedback : Bool) :
    let regional := 2 ≤ towns
    let quality := random && signed && feedback
    (regional ∧ filed = true ∧ quality = false ↔
      towns > 1 ∧ filed = true ∧ (random = false ∨ signed = false ∨ feedback = false)) := by
  grind

--@ 15018 15020 | 应急调度协议系统认可所需课程考试文件齐备，不能代替接警点年度声明中的当地急救方收悉确认 | 560 CMR 5.09、5.11，固定使用已认可程序且通知送出，不以材料齐全推自动认可
theorem programVsAnnual (curriculum exam acknowledged : Bool) :
    let docs := curriculum && exam
    let annual := true && acknowledged
    (docs = true ∧ annual = false ↔
      curriculum = true ∧ exam = true ∧ acknowledged = false) := by simp [and_assoc]

--@ 15019 21355 | 无障碍系统获批不能排除TTY测试失败内部调查；人为失误补训、设备问题立即报告分别触发 | §18C(b)、560 CMR 5.10，固定主接警点获批且测试失败，不预判损害
theorem ttyFollowup (user equipment : Bool) :
    let approved := true
    let duties := (true,user,equipment)
    approved = true ∧ (duties = (true,false,true) ↔ user = false ∧ equipment = true) := by simp

--@ 21365 20227 | 严重记忆障碍成年人失踪适当时可进入银色预警，十八岁分界不等同未成年人自动取得绑架警报 | §18L及c.22C §71，成年按十八，固定已报警、有经费、无绑架信息
theorem missingAdult (age : Nat) :
    let silver := decide (18 ≤ age) && true
    (silver = false ↔ age < 18) ∧
      alertEntry age false true true false false = false := by
  simp [alertEntry]


def eligibleReviews (approved done : Bool) := approved && done

--@ 21367 | 家暴致死复查至少随机分三件与每件多数通过且刑事上诉完结并存，在互异且不重复分派读法下至少要三件适格 | §18N，含未遂家暴致非家庭成员死亡，固定当年候选池，不判候选不足的真实频率、救济或个案可重复性
theorem fatalityPool (selected eligible : Nat) (h : selected ≤ eligible) :
    eligibleReviews true false = false ∧
    (eligible < 3 → ¬ selected ≥ 3) ∧
    (selected ≥ 3 → eligible ≥ 3) := by
  simp [eligibleReviews]
  omega

--@ 21366 21351 | 三月底前的再犯比较报告应含统一比较标准，有既往资料才加跨年；年度再犯率报秘书和季度网站公布仍分开 | §§18M(e)、18¾(13)，限定三月日序、完整年度，其他统计要求外定
theorem recidivismComparison (march quarters : Nat) (standard available compared : Bool) :
    let report := march ≤ 31 ∧ standard = true ∧ (available = true → compared = true)
    (report ∧ quarters < 4 ↔
      march ≤ 31 ∧ standard = true ∧ (available = false ∨ compared = true) ∧ quarters < 4) := by
  grind

--@ 21376 | 发现信息共享法律障碍即增立法建议要求，即使年度活动报告在十二月三十一日前完成也不能替代 | §18W，限定该委员会法定组织间障碍，非一般授权分享个人数据
theorem reportingImpediment (obstacle recommendation : Bool) (dec : Nat) :
    (dec ≤ 31 ∧ ¬(obstacle = true → recommendation = true)) ↔
    dec ≤ 31 ∧ obstacle = true ∧ recommendation = false := by simp

--@ 21378 21377 | 追踪状态能实时查询不免每年九月一日前独立报告，保管超过三十日才触发本项全部原因 | §§18X、Y，固定上财年在手记录、适格报送者，不把三十日当作销毁或失权期限
theorem annualInventory (days : Nat) (portal reasons : Bool) :
    let explained := days > 30 → reasons = true
    (portal = true ∧ ¬explained ↔ portal = true ∧ days ≥ 31 ∧ reasons = false) := by
  simp
  omega

def taxCheck (possible core exercised : Bool) := possible || (core && exercised)

--@ 21379 | 即使仅可能间接偶然接触受保护联邦税务资料也入检查；核心机关扩展到全员的裁量只增加原无可能接触者 | §18Z(a)–(c)，核心认定与实际选择分别输入，税务部门法定视为核心
theorem taxScope (possible core exercised : Bool) :
    (taxCheck possible core exercised ≠ possible ↔
      possible = false ∧ core = true ∧ exercised = true) := by
  cases possible <;> cases core <;> cases exercised <;> decide

--@ 21379 | 在职拒查导致特定岗位不适合，不等于必解雇；无处置或资料不全可请求补充，调岗另看可用及业务需要 | §18Z(j)–(l)，分别对拒查且可能接触者与已收不全结果者，不把请求或调岗当成义务
theorem unsuitableRole (vacant needs noDisposition incomplete : Bool) :
    let canMove := vacant && needs
    let canAsk := noDisposition || incomplete
    ((canMove,canAsk) = (true,false) ↔
      vacant = true ∧ needs = true ∧ noDisposition = false ∧ incomplete = false) := by
  simp [and_assoc]

def twoVotes (yes₁ cast₁ yes₂ cast₂ : Nat) := 2*yes₁ > cast₁ ∧ 2*yes₂ > cast₂

--@ 21368 21370 | 两市镇区域接警区规划各委派三名不领薪者，成立须各议会或委员会投票分别过半，合计多数不足 | §§18O(b)、18Q，固定两成员均获准规划、建议成立、各投三票，排除额外参与，不混同两类机构
theorem regional911 (cities towns : Nat) (h : cities + towns = 2) :
    cities*3 + towns*3 = 6 ∧ twoVotes 2 3 2 3 ∧
    ¬twoVotes 3 3 1 3 ∧ 2+2 = 3+1 := by
  unfold twoVotes
  omega

def boardSeat (finance other : Bool) := !(finance && other)

--@ 21369 21371 | 区域911财务小组成员不能兼任另设委员会，年度预算仍要小组批准，分人本身不替代批准 | §§18P(c)、18R(e)，other限本节另设董事会或小组，不扩大至其他机关
theorem budgetIndependence (other approved : Bool) :
    (boardSeat true other && approved) = true ↔ other = false ∧ approved = true := by
  simp [boardSeat]

def debtWindow (term voteDay noticeDay elapsed : Nat) (majority veto : Bool) :=
  term ≤ 25 ∧ voteDay ≤ 14 ∧ majority = true ∧ noticeDay ≤ 7 ∧
    60 ≤ elapsed ∧ veto = false

--@ 21371 21374 | 区域911债务不受c.44 §10一般总额上限仍有二十五年、财政表决十四日、成员通知七日、六十日等待和单方否决 | §§18R(g)、18U，限适格建设债、财政组书面受通知和董事会授权分别起算，已完整经过天数，其他c.44要件保留
theorem excludedDebtCap (overLimit veto : Bool) (days : Nat) :
    let allowed := debtWindow 25 14 7 days true veto
    (allowed ∧ ¬(allowed ∧ overLimit = false) ↔
      days ≥ 60 ∧ veto = false ∧ overLimit = true) := by
  simp [debtWindow]
  grind

--@ 21372 21373 | 二月一日前认证的区域911分摊额未入拨款仍要在当年税捐筹集；季度报表不能少报年度分摊额 | §§18S–T，固定已按时认证、成员市镇、应在年报列示的金额
theorem apportionedLevy (amount included shown quarters : Nat) (due : 0 < amount)
    (omitted : included = 0) (yearComplete : quarters = 4) :
    let taxRemedy := amount - included
    let statement := quarters = 4 ∧ shown = amount
    taxRemedy = amount ∧ taxRemedy > 0 ∧
    (statement ↔ shown = amount) ∧ (shown = 0 → ¬statement) := by
  omega

--@ 21375 | 成员设施买卖付款不得超过二十五年，租用或许可由董事会选择再延一次时分段可达五十年 | §18V，约定已含期限、时点及分摊，延长期另给非自动
theorem facilityTerms (initial extra : Nat) (h : initial ≤ 25 ∧ extra ≤ 25) :
    initial+extra ≤ 50 ∧ (initial+extra = 50 ↔ initial = 25 ∧ extra = 25) ∧
      ¬ 25+25 ≤ 25 := by omega

def constable (city accepted : Bool) (years signatures : Nat) (attorney fit : Bool) :=
  (city = true → accepted = true) ∧ years ≤ 3 ∧ signatures ≥ 5 ∧ attorney = true ∧ fit = true

--@ 25298 25299 25300 | 市镇治安员任期同限三年，市另须接纳；五名合格品行签署者仍须至少一名律师及调查适任 | §§91–91B，限书面申请市长或镇选任，签署人来自住所地，排除其他任用制
theorem characterLetter (city accepted attorney fit : Bool) :
    (constable city accepted 3 5 attorney fit ↔
      (city = false ∨ accepted = true) ∧ attorney = true ∧ fit = true) ∧
    ¬constable city accepted 3 4 true true := by
  unfold constable
  grind

def writGate (bond amount : Nat) :=
  (1000 ≤ bond ∧ amount ≤ 200) ∨ (5000 ≤ bond ∧ amount ≤ 7000)

--@ 25301 25303 | 本镇作为利害方不排除指定民事送达，千元至五千元担保升级恰增加二百美元以上至七千美元案值 | §§92、94，担保人批准并已备案，限普通人身诉讼请求额，不涉c.239
theorem civilProcess (amount : Nat) (townInterested : Bool) :
    let blocked := townInterested = true ∧ False
    let service := writGate 5000 amount ∧ ¬blocked
    (service ∧ ¬writGate 1000 amount ↔
      200 < amount ∧ amount ≤ 7000) ∧
    (service ∧ ¬(service ∧ townInterested = false) ↔
      amount ≤ 7000 ∧ townInterested = true) := by
  cases townInterested <;> simp [writGate] <;> omega

--@ 25302 | 担保违约受害人以镇名义自费起诉，本人背书以外非本州居民还须负责的本州居民背书 | §93，固定损害及有权起诉者，不推胜诉或费用数额
theorem bondEndorsement (selfEndorsed resident second : Bool) :
    (selfEndorsed = true ∧ (resident = false → second = true) ↔
     selfEndorsed = true ∧ (resident = true ∨ second = true)) := by grind

--@ 25304 25303 | 镇内涉嫌犯罪且令状指向本镇治安员，执行可跨镇；押送出镇目的地仅取签发法官或本县羁押机构 | §§94–95，限该款明文，镇有利害关系不单独阻断，其他宪制条件另核
theorem beyondTown (directed crimeHere judge county : Bool) :
    let statewide := directed && crimeHere
    let delivery := statewide && (judge || county)
    (statewide ≠ delivery ↔ directed = true ∧ crimeHere = true ∧ judge = false ∧ county = false) := by grind

--@ 25305 25306 | 四月十五日年度费用账不受汇款暂存影响；四分之一分成不足五百在非十月节点暂留，十月仍须缴 | §§95A–B，固定无往期余额且新收金额可整除四，比较四月与十月十五日，提前达到门槛另核
theorem constableFees (share : Nat) :
    let total := 4 * share
    let aprilFile := true
    let aprilPay := decide (500 ≤ total / 4)
    let octoberPay := true
    aprilFile = true ∧ (aprilPay ≠ octoberPay ↔ total < 2000) := by
  simp
  omega

--@ 25307 25310 25311 | 非公务员制镇的任期三年及听证有因免职门槛共通，采纳强警长条款则排除§97且三十日不行动时警长规则自行生效 | §§96、97、97A，限采纳有效、无明确否决，按三十日届满后日序
theorem strongChief (years days : Nat) (hearing cause recourse : Bool) :
    let employment := years ≤ 3 ∧ hearing = true ∧ cause = true
    let selectmen := !recourse
    let bySilence := recourse && decide (days > 30)
    (employment ∧ selectmen = false ∧ bySilence = true ↔
      years < 4 ∧ hearing = true ∧ cause = true ∧ recourse = true ∧ 31 ≤ days) := by grind

--@ 25308 14934 | 去认证全国索引已列名即使无重罪仍阻断市镇或地区警员任命，名录状态变化还另须报告 | §96A、555 CMR 12.04(1)(b)，固定现任由原机关上报，另作新申请，不由报告推已经列名
theorem separateIndex (felony national state change : Bool) :
    let barred := felony || national || state
    (barred = true ∧ change = false ∧ felony = false ↔
     felony = false ∧ change = false ∧ (national = true ∨ state = true)) := by grind

def districtOpen (n : Nat) (adjacent civil approved : Bool) :=
  2 ≤ n ∧ adjacent = true ∧ civil = false ∧ approved = true

--@ 25329 25330 25331 | 区域警务建立需相邻至少两镇、排除既有警员或警长公务员制，并由各镇选民分别通过A问 | §§99B–D，固定两镇依法投票，两镇合计多数不能替代各镇分别多数，B/C治理另判
theorem districtQuestion (adjacent civil : Bool) :
    (districtOpen 2 adjacent civil (decide (2*3 > 5 ∧ 2*4 > 6)) ↔
      adjacent = true ∧ civil = false) ∧
    ¬twoVotes 3 5 3 6 ∧ 2*(3+3)>5+6 := by
  simp [districtOpen,twoVotes]

--@ 25330 25338 | 一镇有效撤出致剩余两镇不再毗邻，剩余区继续存在，不能重套创设时毗邻门槛 | §§99C、99K，固定多数撤销且一年届满，既有债务份额仍在，不涵盖只剩一镇
theorem continuity (months : Nat) :
    let departed := decide (months ≥ 12)
    let persists := true
    let adjacent := !departed
    (persists ≠ adjacent ↔ months ≥ 12) := by simp

--@ 25332 21371 | 设施建设债同一七日通知、无否决时，区域警务区三十日与911区六十日等待差仅在第30至59完整日 | §§99E(d)、18R(g)，均拟二十年建设债，各自财政批准条件已满足，非同一区适用两法
theorem districtBorrowing (elapsed : Nat) :
    let police := 20 ≤ 20 ∧ 7 ≤ 7 ∧ 30 ≤ elapsed
    (police ∧ ¬debtWindow 20 14 7 elapsed true false ↔ 30 ≤ elapsed ∧ elapsed < 60) := by
  simp [debtWindow]

--@ 25333 25334 | 各镇任命两人而初设垫付上限按镇三千，不按委员人数；平时拨款前预付另限三分之一 | §§99F–G，固定首次组织期间、允许的财政批准与可用资金，普通预付独立年度
theorem districtAdvance (towns annual paid : Nat) (h : 2 ≤ towns) :
    towns*3000 < (2*towns)*3000 ∧ (paid ≤ annual/3 ↔ 3*paid ≤ annual) := by omega

def weightedShare (valuation people roads : Nat) := 2*valuation + people + roads

--@ 25334 25335 25336 | 区域警务预算与审计成本均依半估值、四分之一人口、四分之一路里程；两镇互补份额加总后恰为全部成本 | §§99G–I，两镇各指标以百分数给定且和为100，总额乘份额后除400，不推舍入
theorem auditShare (v p r : Nat) (h : v ≤ 100 ∧ p ≤ 100 ∧ r ≤ 100) :
    weightedShare v p r + weightedShare (100-v) (100-p) (100-r) = 400 ∧
    weightedShare 50 20 80 = weightedShare 50 50 50 := by
  unfold weightedShare
  omega

--@ 25337 25338 | 后来由多数成员镇接受公务员制与个别已投接受票镇退出时保留公务员保障并非同一认定 | §§99J–K，固定三镇依法年度选举、退出已生效，不由未投票推权利消失
theorem statusOnExit (selfVoted : Bool) (others : Nat) (h : others ≤ 2) :
    let towns := others + if selfVoted then 1 else 0
    (2*towns > 3 ∧ selfVoted = false ↔ others = 2 ∧ selfVoted = false) := by
  cases selfVoted <;> simp <;> omega


/- St. 2026, c.65, §§1–2,62. Full boards, no recusals or abstentions.
   Vote positions are coordinates, not continuing appointments or actual votes. -/
def oldAction (a b c d e : Bool) :=
  decide (3 ≤ a.toNat + b.toNat + c.toNat + d.toNat + e.toNat)
def newAction (a b c : Bool) :=
  decide (2 ≤ a.toNat + b.toNat + c.toNat)

--@ 18875 21233 | 五人三票改三人两票，观察指定第一席表决和通过结果，四种组合在两版均可实现 | c.10 §76与c.6 §223(a)(e)，2026年4月19日换制，满编全员投是非票，抽象席位不指同一人
theorem singleBallot (a outcome : Bool) :
    (∃ b c d e, oldAction a b c d e = outcome) ∧
    (∃ b c, newAction a b c = outcome) := by
  refine ⟨⟨outcome,outcome,outcome,outcome,?_⟩, ⟨outcome,outcome,?_⟩⟩ <;>
    cases a <;> cases outcome <;> decide

--@ 18875 21233 | 两席位表决与通过结果合看，旧制八组合全可，新制恰排除两席同票却结果相反的两组 | 两版(a)(e)门槛投影，固定其余表决自由，仅为提案通过票数条件，非真实投票或合法任用证明
theorem pairedBallots (a b outcome : Bool) :
    (∃ c d e, oldAction a b c d e = outcome) ∧
    ((∃ c, newAction a b c = outcome) ↔ (a ≠ b ∨ a = outcome)) := by
  constructor
  · exact ⟨outcome,outcome,outcome, by cases a <;> cases b <;> cases outcome <;> decide⟩
  · simp only [Bool.exists_bool]
    cases a <;> cases b <;> cases outcome <;> decide

--@ 18875 21233 | 固定旧制的另两票，改制对其余任意三票均不改变结果当且仅当所固定两票一赞一反 | 令两版前三位置输入相同；§62终止原任期，非实证前后比较，不推概率
theorem splitExtras (d e : Bool) :
    (∀ a b c, oldAction a b c d e = newAction a b c) ↔ d ≠ e := by
  constructor
  · intro h
    have one := h true false false
    have two := h true true false
    cases d <;> cases e <;> simp_all [oldAction,newAction]
  · intro h a b c
    cases d <;> cases e <;> cases a <;> cases b <;> cases c <;> first | decide | contradiction

--@ 18875 21233 | 新旧州委员会同党人数上限从三减到二，旧受规制行业法律背景席不能直接等同新制至少一名社会正义背景 | 两版(a)(b)，固定任命权人及其余背景符合，政党仅测一个最大党；旧席另有政策或社会正义路径
theorem representationChange (largest : Nat) (justice : Bool) :
    let old := largest ≤ 3 ∧ (true = true ∨ justice = true)
    let current := largest ≤ 2 ∧ justice = true
    (old ∧ ¬current ↔ largest = 3 ∨ (largest ≤ 2 ∧ justice = false)) := by
  cases justice <;> simp <;> omega

/- Legal disclosure triggers only. No personal information. -/
def statuteDemand (request order investigating arrested charged : Bool) :=
  (request || order) && (investigating || arrested || charged)
def boardDemand (request order investigating charged : Bool) :=
  (request || order) && (investigating || charged)
def residualRestriction (requested mandatory order : Bool) (votes : Nat) :=
  requested && !mandatory && !order && decide (votes < 3)

--@ 44025 14096 | 固定服务中且已知的执法请求，法条与规章明列必须披露触发差恰为曾重罪被捕但不在查且未被控 | §13(a)与501 CMR 10.14(2)，仅比较共同字段，假设逮捕可单独成立，不以规则沉默推禁止
theorem arrestBranch (investigating arrested charged : Bool) :
    (statuteDemand true false investigating arrested charged ≠
      boardDemand true false investigating charged) ↔
      arrested = true ∧ investigating = false ∧ charged = false := by
  cases investigating <;> cases arrested <;> cases charged <;> decide

--@ 44025 14096 | 若把规章其余情形机械读作未列强制分支，赞成少于三票且无法院令时，曾重罪被捕单支可同时触发法定要求与候选禁止 | §13(a)、10.14(2)–(3)、10.15，固定合格请求、未获三票豁免，votes指赞成数小于三，非认定司法冲突
theorem literalCollision (i a c order : Bool) (votes : Nat) :
    let required := statuteDemand true order i a c
    let listed := boardDemand true order i c
    (required = true ∧ residualRestriction true listed order votes = true ↔
      a = true ∧ i = false ∧ c = false ∧ order = false ∧ votes < 3) := by
  simp [statuteDemand,boardDemand,residualRestriction]
  grind

--@ 44025 14096 | 若先从其余情形扣除全部法定强制披露，两个相反信号不再同时触发；无逮捕差支时两种筛法相同 | 以法定优先为解释模型，未解决一般权衡、记录字段、司法披露和安全例外
theorem narrowedResidual (req order i a c : Bool) (votes : Nat) :
    let required := statuteDemand req order i a c
    let listed := boardDemand req order i c
    let strict := residualRestriction req listed order votes
    let harmonized := residualRestriction req (listed || required) order votes
    ¬(required = true ∧ harmonized = true) ∧ (a = false → strict = harmonized) := by
  unfold statuteDemand boardDemand residualRestriction
  grind

def ordinarySignature (minor witnessed guardian represented lawyer : Bool) :=
  witnessed && (!minor || guardian) && (!represented || lawyer)
def substituteReading (minor witnessed guardian represented lawyer : Bool) :=
  (if minor then guardian else witnessed) && (!represented || lawyer)

--@ 44030 14088 14093 | 未成年人由监护人代签是否取代本人签名会在监护人已签、本人未签、律师条件已齐时改变审核 | §6、10.06(5)、10.11(1)，非紧急，检方已签；代签是备选解释，10.11仍写证人签，不断言规章排斥本人签署
theorem witnessSignature (minor witnessed guardian represented lawyer : Bool) :
    (ordinarySignature minor witnessed guardian represented lawyer ≠
     substituteReading minor witnessed guardian represented lawyer) ↔
      minor = true ∧ witnessed = false ∧ guardian = true ∧
      (represented = false ∨ lawyer = true) := by
  unfold ordinarySignature substituteReading
  grind

--@ 44031 14093 | 证人拒绝服务且拒写时，三工作日内告知并不逻辑保证法定立即通知，二者仍可同时满足 | §7与10.11(3)，已请求书面确认并记录拒绝，立即性另给，不把具体日数当法院解释
theorem refusalClock (lag : Nat) (forthwith : Bool) :
    let both := lag ≤ 3 ∧ forthwith = true
    (lag ≤ 3 ∧ ¬both ↔ lag ≤ 3 ∧ forthwith = false) ∧
      (lag = 0 → forthwith = true → both) := by grind

--@ 44028 44030 | 紧迫威胁下临时服务可先行，四十八小时内仍须通报行动费用，书面约定另按尽快可行 | §§4、6，固定检方判断及措施适当，未把费用报销视为必然
theorem emergencyPetition (hours : Nat) (prompt preSigned : Bool) :
    let temporary := hours ≤ 48 ∧ prompt = true
    let ordinary := preSigned = true
    (temporary ∧ ¬ordinary ↔ hours < 49 ∧ prompt = true ∧ preSigned = false) := by grind

def witnessKind (active past expected necessary threat : Bool) :=
  (active || past || expected) && necessary && threat

--@ 44021 14085 14087 44027 | 已参与但不再参与、未受传且不预计作证者可进法定定义的过去时分支，按规章现在时简化的筛法会漏 | §1、§3及10.03、10.05，固定本人、刑事调查及检方必要性、权限，两种文字测试均叠加危险认证和委员会认可，非确定拒绝
theorem priorParticipation (active past riskCertified boardAccepts : Bool) :
    let law := witnessKind active past false true true && riskCertified && boardAccepts
    let narrow := (active || false || false) && true && riskCertified && boardAccepts
    (law ≠ narrow ↔ active = false ∧ past = true ∧ riskCertified = true ∧
      boardAccepts = true) := by
  unfold witnessKind
  grind

--@ 44026 44027 14090 14097 | 五人证人保护委员会批准合规申请至少三票，同数量可豁免仅规章要求而非成文法 | §§2–3、10.08、10.15，成员可由代表取代，固定五席、三票是绝对数，非仅出席多数
theorem witnessVotes (votes : Nat) (statutory : Bool) (h : votes ≤ 5) :
    let waiverGate := 3 ≤ votes ∧ statutory = false
    (2*votes > 5 ↔ votes ≥ 3) ∧
      (votes ≥ 3 ∧ ¬waiverGate ↔ votes ≥ 3 ∧ statutory = true) ∧ votes < 6 := by
  cases statutory <;> simp <;> omega

--@ 14089 14088 44027 | 请求权授予指定代理不免法定费用、方法、期限计划和规章风险评估 | §3、10.06–07，固定有权检方已签风险认证、代理获授权，其他申请材料齐
theorem delegatedPlan (cost method duration assessment : Bool) :
    let plan := cost && method && duration
    let delegated := true && plan && assessment
    (delegated ≠ plan ↔ cost = true ∧ method = true ∧ duration = true ∧ assessment = false) := by grind

--@ 44027 14090 14092 14094 | 已批准且拨款充足仍须符合金额期间与监察证明，约定已遵守或违约已报为替代项 | §3及10.08(3)、10.10(1)(3)、10.12(2)，限常规费用，适格账务与董事会时点已满足
theorem reimbursement (cost cap : Nat) (withinPeriod monitored complied reported : Bool) :
    let certified := monitored && (complied || reported)
    let eligible := cost ≤ cap ∧ withinPeriod = true ∧ certified = true
    (eligible ∧ complied = false ↔
      cost ≤ cap ∧ withinPeriod = true ∧ monitored = true ∧ reported = true ∧ complied = false) := by
  grind

--@ 44024 14096 44029 14095 | 保护计划申请非公共记录不排除向辩方说明已给服务，合法法院令下说明仍不得暴露居住线索 | §§5、12及10.13–14，告知与取得特定材料分开，限已提供服务、申请已归档、检方所生
theorem discoveryScreen (court residential filed provided : Bool) :
    let notPublic := filed || provided
    let informCounsel := provided
    let filtered := court && !residential
    (filed = true ∧ notPublic = true ∧ informCounsel = true ∧ filtered = true ↔
      filed = true ∧ provided = true ∧ court = true ∧ residential = false) := by grind

--@ 44022 14098 14086 | 已接受服务者进入规范范围，若规章事项都是本章事项，合并针对雇员的两条免诉文字不扩大法条范围 | §10、10.04、10.16，固定该规章行为属于本章、逆向不预设，其他上位法及独立救济未判
theorem programImmunity (accepting employee chapterRelated ruleRelated : Bool)
    (inc : ruleRelated = true → chapterRelated = true) :
    let subjectToRules := accepting
    let chapterBar := employee && chapterRelated
    let ruleBar := employee && ruleRelated
    (chapterBar || ruleBar) = chapterBar ∧
    (subjectToRules = true ∧ chapterBar ≠ ruleBar ↔
      accepting = true ∧ employee = true ∧ chapterRelated = true ∧ ruleRelated = false) := by
  grind

--@ 44023 44026 | 联邦援助请求由法警联络线统筹、资金来源另有司法部联络，最大化资金程序仍须与行政预算和立法机关协作 | §§2、11，固定证保项目，按职能而非联络人员个数
theorem federalRoles (marshal doj fiscal chambers : Bool) :
    let liaison := marshal && doj
    let funding := fiscal && chambers
    (liaison = true ∧ funding = false ↔
      marshal = true ∧ doj = true ∧ (fiscal = false ∨ chambers = false)) := by
  simp [and_assoc]
  grind


/- MCAD and adjacent public bodies. Distinguish line authority from appointment. -/
def mcadStructure (newVersion : Bool) :=
  (if newVersion then 5 else 3, 3, if newVersion then 2 else 0, !newVersion)
def mcadResidence (western added : Nat) (newVersion : Bool) :=
  if newVersion then 2 ≤ western + added else 1 ≤ western

--@ 21131 21260 | 2026年1月1日起反歧视委员会从州长监督清单移除、扩成五席，州长仍任三人但不再覆盖全部席位 | §§17、56按同步两版，后三项依次为州长任命、检察长任命及在§17清单内；不由此推任何其他宪法权力
theorem oversightShift :
    mcadStructure false = (3,3,0,true) ∧ mcadStructure true = (5,3,2,false) ∧
    (3:Nat) = 3 ∧ 3 < 5 := by decide

--@ 21260 21131 | 同次改制中，旧五县恰一席且无新增三县者不够新两席要求，新三县两席而旧县无人又不足旧要求 | 仅比较§56两版地域人数最低门槛，§17清单状态依日期切换，固定额满且例示人员无双重居所，非真实委员
theorem changedResidency (oldCount added : Nat) :
    (mcadResidence oldCount added false ∧ ¬mcadResidence oldCount added true ↔
      oldCount = 1 ∧ added = 0) ∧
    (mcadResidence oldCount added true ∧ ¬mcadResidence oldCount added false ↔
      oldCount = 0 ∧ 2 ≤ added) ∧
    (mcadStructure false).2.2.2 ≠ (mcadStructure true).2.2.2 := by
  simp [mcadResidence,mcadStructure]
  omega

--@ 21215 | 雇员所有权咨询会十九席满编时十票即全体多数；缺一席仍十票，缺两席则仅过半可不达十票 | §204(a)–(c)八当然席、七公司及四合作组织席，固定达到法定出席，无因空缺减票
theorem ownershipBoard (yes : Nat) :
    (2*yes > 8+7+4 ↔ 10 ≤ yes) ∧ (2*yes > 18 ↔ 10 ≤ yes) ∧
    (2*yes > 17 ∧ yes < 10 ↔ yes = 9) := by omega

--@ 21230 | 人脸识别搜索材料原则非公共记录，但(d)年度公开为明示例外；每季提交不能取代次年九月一日前分类公布 | §220(c)–(d)，只核公开与报送，按上年、四个季度、分别列法院令及紧急类别，其他隐私限制另查
theorem facialRecord (quarters : Nat) (ordered emergency annual : Bool) :
    let submitted := decide (quarters = 4)
    let published := annual && ordered && emergency
    (submitted = true ∧ published = false ↔ quarters = 4 ∧
      (annual = false ∨ ordered = false ∨ emergency = false)) := by grind

--@ 21226 21228 | 自闭症服务及行为健康促进两份三月一日报告均送医保筹资联委，另外收件人不能互代 | §§217、219(e)，固定报告内容合格，比较州长、儿童家庭残障联委与心理健康物质使用联委送达
theorem marchRecipients (financing governor family mental : Bool) :
    let autism := financing && governor && family
    let behavioural := financing && mental
    (autism ≠ behavioural ↔ financing = true ∧ (governor && family) ≠ mental) := by
  cases financing <;> simp

--@ 21113 21114 | 奇数年官员薪酬报告至十二月首个周三，管理工程组十月三十日提交后秘书至十二月第四个周三仍有二十一日之差 | §§162、163，同月日序，固定管理组十月三十日已交，限同年十二月两道时限非同一报告
theorem managementReport (year first day : Nat) (h : 1 ≤ first ∧ first ≤ 7) :
    let officials := year % 2 = 1 ∧ day ≤ first
    let management := day ≤ first+21
    (¬officials ∧ management ↔
      day ≤ first+21 ∧ (year%2 = 0 ∨ first < day)) ∧ first+21 ≤ 28 := by omega

--@ 21115 21116 | 消防培训委员会可获准省略七八月例会，缺席空位只算其余例会，年度课程复核批准仍另须完成 | §§164、165(6)，给定常规年度十次非暑月例会，缺席三次即触发，不以夏月缺席替代
theorem summerSessions (regular summer : Nat) (reviewed approved : Bool) (h : summer ≤ 2) :
    let curricular := reviewed && approved
    (regular + summer ≥ 3 ∧ regular < 3 → 0 < regular ∧ summer ≥ 1) ∧
    (regular < 3 ∧ curricular = false ↔ regular < 3 ∧
      (reviewed = false ∨ approved = false)) := by grind

--@ 21117 | 消防学院获委员会允许收取金钱赠款后，须由州财长分账保管并依理事会指示支用 | §165A，固定用途符合且接受，限定赠款，非一般捐物或服务收费
theorem fireTrust (approval separate directed : Bool) :
    (approval = true ∧ ¬(separate = true ∧ directed = true) ↔
      approval = true ∧ (separate = false ∨ directed = false)) := by grind

def appealsPay (days : Nat) := min 6000 (50*days)

--@ 21119 | 医疗设施申诉委员会每日五十美元达财政年六千封顶的首日为第一百二十日，实需费用另报 | §166，按同一成员履职整日累计，排除报销
theorem appealsStipend (days : Nat) :
    (appealsPay days = 6000 ↔ 120 ≤ days) ∧
    (appealsPay (days+1) = appealsPay days ↔ 120 ≤ days) := by
  unfold appealsPay
  omega

--@ 21180 | 军械委员会五人中主席和书记无额外薪给，三助理仅未在全时军职日计一日薪津 | §18，三助理军种条件满足、同日全到，按有支付资格人次而非金额
theorem armoryPay (activeAssistants : Nat) (h : activeAssistants ≤ 3) :
    3 - activeAssistants + activeAssistants + 2 = 5 ∧
    (3 - activeAssistants = 0 ↔ activeAssistants = 3) := by omega

--@ 21189 | 法医调查委员会非指定负责人四人能召集，不能以四人替代九人议事门槛 | §184，出席人数等于召集普通成员人数，未计其他召集路径
theorem medicolegal (members : Nat) :
    (4 ≤ members ∧ ¬ 9 ≤ members) ↔ members ∈ [4,5,6,7,8] := by
  simp
  omega

--@ 21184 21185 21186 | 船舶另地停泊需学院决定并听取咨询，三年滚动九十日不等于逐年达标；旅游收费不解除商业捕鱼禁令 | §§182A–C，学院请求引发开会、另地泊位须听取建议、新贝德福德港免费，按三完整年窗口，非实际航行
theorem homeBerth (requested met elsewhere advice fishing : Bool) :
    let meeting := !requested || met
    let operationOK := (!elsewhere || advice) && !fishing
    ((meeting && operationOK) = true ↔ (requested = false ∨ met = true) ∧
       (elsewhere = false ∨ advice = true) ∧ fishing = false) ∧
    60+90+120 ≥ 3*90 ∧ ¬ (60 ≥ 90) := by
  simp

--@ 21297 21298 | 州本身不受特定治理指引扩展却仍属衍生交易事前复核对象，利率互换入列、纯债券保险除外 | §§97(a)、98(b)(c)，限定纯类别交易，复核非批准，未判断其他法规
theorem publicDerivatives (commonwealth swap insuranceOnly : Bool) (h : swap = true → insuranceOnly = false) :
    let review := swap && !insuranceOnly
    let guide := !commonwealth
    (review = true ∧ guide = false ↔ swap = true ∧ commonwealth = true) := by grind

--@ 20944 20945 | 刑事司法委员会以在任过半为法定人数，提案审查会另明五人，不能套用前者规则 | §§156、156A，取全委在任至少十人，五人到场的各自会议，避免主席与检察长是否重叠的推断
theorem proposalQuorum (serving : Nat) (h : 10 ≤ serving) :
    (5:Nat) ≥ 5 ∧ ¬(2*5 > serving) := by omega

--@ 20946 | 刑事司法执行主任须来自委员会推荐人选并有训练经验，专项规划经验为择优，设置职位还须州长批准 | §156B，限规定明列的必要条件，不推自动任命
theorem executiveChoice (recommended trained planning approve : Bool) :
    let meets := recommended && trained
    let preferred := meets && planning
    let staff := meets && approve
    (preferred = true ∧ staff = false ↔
      recommended = true ∧ trained = true ∧ planning = true ∧ approve = false) := by grind

--@ 20949 21111 21112 | 少年行为委员会书记十年经验门槛不及于可聘文员；研究和年度逐法院统计报告另有不同时间要求 | §§159–161，固定文员有需要且无外来限制；年报以四月首周三加二十一日，不把不定期审查当同一期限
theorem juvenileSurvey (years april first : Nat) (allCourts : Bool) :
    let clerk := true
    let secretary := decide (10 ≤ years)
    let report := decide (april ≤ first+21) && allCourts
    (clerk ≠ secretary ∧ report = true ↔
      years < 10 ∧ april ≤ first+21 ∧ allCourts = true) := by
  simp

--@ 21234 21235 21236 | 统一州法委员三人五年，三十日内组织；需统一且国会权限外项目的工作不带薪，必要实支须经审计 | §§26–28，限定职务及实际必要费用，州际立法不因此生效
theorem uniformLawBoard (count term day : Nat) (desirable federal audited : Bool) :
    let formation := count = 3 ∧ term = 5 ∧ day ≤ 30
    let study := desirable && !federal
    let reimbursable := study && audited
    (formation ∧ study ≠ reimbursable ↔
      count = 3 ∧ term = 5 ∧ day < 31 ∧ desirable = true ∧ federal = false ∧ audited = false) := by grind

--@ 21241 21246 | 州图书馆工作日对获准者的开放要求不被一般使用规则权消除，重复卷册可另存州内市镇或高校图书馆 | §§34、38，工作日不含周末法定假日，固定理事会所定存放条件已满足
theorem readingRoom (weekday holiday allowed duplicate qualifying : Bool) :
    let openDuty := weekday && !holiday && allowed
    let deposit := duplicate && qualifying
    (openDuty = true ∧ deposit = false ↔
      weekday = true ∧ holiday = false ∧ allowed = true ∧
      (duplicate = false ∨ qualifying = false)) := by grind

--@ 21242 21243 | 馆长经州长和议事会任命不当然取得账单审批权，另需理事本身批准或表决指定，责任仍归理事 | §§35、36，固定馆长非理事，选任和指定分别外给，排除其他授权
theorem designatedApprover (governor council voted : Bool) :
    let appointed := governor && council
    let delegated := appointed && voted
    (appointed ≠ delegated ↔ governor = true ∧ council = true ∧ voted = false) := by grind

--@ 21244 21245 | 捐赠图书须列入年度取得清单并说明来源，信托金钱或证券须立即转交财长，不能都按年报处理 | §§37、37A，固定已受领且图书在上财年取得，排除其他物品
theorem giftsAndBooks (book money securities : Bool) :
    let reporting := book
    let transfer := money || securities
    ((reporting,transfer) = (true,false) ↔
      book = true ∧ money = false ∧ securities = false) := by simp

def statePub (publicRecord correspondence blank press generalCourt : Bool) :=
  publicRecord && !(correspondence || blank || press || generalCourt)

--@ 21247 21248 21249 | 临时州机构外包数字报告仍可入存缴范围；完整保存和区域分发不免原格式一份五工作日义务 | §§39–39B，固定州机关合同制作签发、属公共记录且非通信或议会，排空白表和大学出版社
theorem permanentDeposit (blank press original regional congress : Bool) (days : Nat) :
    let covered := statePub true false blank press false
    let deposit := original = true ∧ days ≤ 5
    let distribution := regional && congress
    (covered = true ∧ distribution = true ∧ ¬deposit ↔
      blank = false ∧ press = false ∧ regional = true ∧ congress = true ∧
        (original = false ∨ 5 < days)) := by
  unfold statePub
  grind

--@ 20806 21209 | 州长与副州长明列薪金基数差两万，另列州长住房六万五；两人外部劳动收入限制同样不含被动收入 | §§1、2，只算基数和州长单列住房，季度调整另给且不推实际到手
theorem officeIncome (g l : Nat) (outsideEarned passive : Bool) :
    let incomeOK := !outsideEarned
    (185000+65000+g = 165000+l ↔ l = g+85000) ∧
    (g=l → 185000+g = 165000+l+20000) ∧
    (incomeOK ≠ (!outsideEarned && !passive) ↔
      outsideEarned = false ∧ passive = true) := by
  cases outsideEarned <;> cases passive <;> simp <;> omega

--@ 21239 21250 | 议事会成员九年内连续四届工资及费用限制重合，副州长十一年内连续两届为费用限制 | §§3–4，依快照文字，计入若未辞职应任、1995起算规则已处理，不对执行或合宪性下结论
theorem councilLimits (council lieutenant : Nat) :
    let salary := if council ≥ 4 then 0 else 36025
    let travel := decide (council < 4)
    (salary = 0 ↔ travel = false) ∧
    (travel ≠ decide (lieutenant < 2) ↔
      (council ≥ 4 ∧ lieutenant < 2) ∨ (council < 4 ∧ lieutenant ≥ 2)) := by
  split <;> simp_all <;> omega


--@ 18875 21233 | 固定前三席一赞二反，额外两票全赞时旧制通过、新制不通过 | 各制满员投票，无回避，结果为计票门槛；非同批人员实投
theorem additionalTwo :
    oldAction true false false true true = true ∧
      newAction true false false = false := by decide

--@ 44025 14096 | 在仅逮捕假设、在保、有效执法请求、两票同意、无法院令下，照搬规章的其余情形与法定要求交叠，扣除强制项后交叠消失 | §13(a)、10.14，抽象分支可满足，不判个案必可独立实现、机关违法或规章无效
theorem requestWitness :
    let must := statuteDemand true false false true false
    let named := boardDemand true false false false
    must = true ∧ residualRestriction true named false 2 = true ∧
      residualRestriction true (named || must) false 2 = false := by decide

--@ 14339 14341 | 两种职级各累计九十六月，百分之零点一五六按精确小数与十五除九十六在第六十六月给不同的两位小数 | 仅比较满项合格后的年资原始值，千分之一百分点与分数分别四舍五入，不推强制舍入规则
theorem longevityExamples :
    let sergeant := 156 * (min 156 126 - 60)
    192-96 = 156-60 ∧ sergeant = lieutenantAccrual 162 ∧
      (sergeant + 5) / 10 = 1030 ∧
      (1500 * 66 + 48) / 96 = 1031 := by decide

--@ 21129 | 仅同等顾问参与条款的独立作用，其他同等性门槛开启时，单边发言已被挡住；全部关闭时新限制剔除该组合 | 同一听证的一个可选方式，未碰法定陪同或询问本身，适用门另给
theorem advisorExample :
    advisor false false false false true false ∧
    ¬ advisor true false false false true false ∧
    ¬ advisor false true false false true false := by
  simp [advisor]

end MA.Rights58
#print axioms MA.Rights58.advisorProjections
#print axioms MA.Rights58.advisorDelta
#print axioms MA.Rights58.advisorInert
#print axioms MA.Rights58.pairedNotice
#print axioms MA.Rights58.distinctCampusDuties
#print axioms MA.Rights58.providerRoles
#print axioms MA.Rights58.revisedPrivacy
#print axioms MA.Rights58.relativeName
#print axioms MA.Rights58.payrollGuide
#print axioms MA.Rights58.pensionFiles
#print axioms MA.Rights58.supportLimits
#print axioms MA.Rights58.landCustody
#print axioms MA.Rights58.homelessTracks
#print axioms MA.Rights58.complaintCure
#print axioms MA.Rights58.assignmentVsReceipt
#print axioms MA.Rights58.numberOnSubmission
#print axioms MA.Rights58.controlledCopies
#print axioms MA.Rights58.sidStages
#print axioms MA.Rights58.courtAgreement
#print axioms MA.Rights58.recidivismSeries
#print axioms MA.Rights58.identityChannels
#print axioms MA.Rights58.nationalDefinition
#print axioms MA.Rights58.serviceChecks
#print axioms MA.Rights58.secondaryAgreement
#print axioms MA.Rights58.fingerprintExercise
#print axioms MA.Rights58.towingException
#print axioms MA.Rights58.ncjaClocks
#print axioms MA.Rights58.misuseInquiry
#print axioms MA.Rights58.interimAction
#print axioms MA.Rights58.campusCalendar
#print axioms MA.Rights58.injuryReturn
#print axioms MA.Rights58.interventionSquare
#print axioms MA.Rights58.responseGap
#print axioms MA.Rights58.crowdPreparation
#print axioms MA.Rights58.counselChannel
#print axioms MA.Rights58.twoOutputs
#print axioms MA.Rights58.adviceDefense
#print axioms MA.Rights58.leaveExtension
#print axioms MA.Rights58.leavingDuringInquiry
#print axioms MA.Rights58.liaison
#print axioms MA.Rights58.privilegeVsInquiry
#print axioms MA.Rights58.auditWindows
#print axioms MA.Rights58.successiveReview
#print axioms MA.Rights58.obstructAudit
#print axioms MA.Rights58.continuation
#print axioms MA.Rights58.backgroundHearing
#print axioms MA.Rights58.discretionaryCertification
#print axioms MA.Rights58.reciprocalCopy
#print axioms MA.Rights58.convertedTerm
#print axioms MA.Rights58.specialNotActive
#print axioms MA.Rights58.cadetShare
#print axioms MA.Rights58.fitnessTimelines
#print axioms MA.Rights58.civilianException
#print axioms MA.Rights58.entryPoints
#print axioms MA.Rights58.promotionReads
#print axioms MA.Rights58.reversalBand
#print axioms MA.Rights58.accrualText
#print axioms MA.Rights58.promotionDateChoice
#print axioms MA.Rights58.appealModes
#print axioms MA.Rights58.captainTrack
#print axioms MA.Rights58.majorPool
#print axioms MA.Rights58.commissionedRate
#print axioms MA.Rights58.labourCall
#print axioms MA.Rights58.initialExercise
#print axioms MA.Rights58.suspensionReview
#print axioms MA.Rights58.commute
#print axioms MA.Rights58.compressedOvertime
#print axioms MA.Rights58.identificationCard
#print axioms MA.Rights58.outsideTraining
#print axioms MA.Rights58.reviewTransfer
#print axioms MA.Rights58.affirmativeReport
#print axioms MA.Rights58.rankSeniority
#print axioms MA.Rights58.disabilityReturn
#print axioms MA.Rights58.seniorOffice
#print axioms MA.Rights58.branchAllocation
#print axioms MA.Rights58.exemptClerks
#print axioms MA.Rights58.separateContracts
#print axioms MA.Rights58.indexedDispositions
#print axioms MA.Rights58.limitedTarget
#print axioms MA.Rights58.releaseClock
#print axioms MA.Rights58.arrestAndConviction
#print axioms MA.Rights58.swornEvidence
#print axioms MA.Rights58.independentOversight
#print axioms MA.Rights58.titleRebuttal
#print axioms MA.Rights58.earlyAuction
#print axioms MA.Rights58.propertyClocks
#print axioms MA.Rights58.agencyDisposal
#print axioms MA.Rights58.alertRedundancy
#print axioms MA.Rights58.accreditationLapse
#print axioms MA.Rights58.gamingEthics
#print axioms MA.Rights58.assignmentBoundary
#print axioms MA.Rights58.railRecord
#print axioms MA.Rights58.specialTraining
#print axioms MA.Rights58.dualMonthly
#print axioms MA.Rights58.appointmentsDiffer
#print axioms MA.Rights58.specificOffices
#print axioms MA.Rights58.civilDefence
#print axioms MA.Rights58.licenseVsOffice
#print axioms MA.Rights58.occupancyOnly
#print axioms MA.Rights58.campusLog
#print axioms MA.Rights58.abuseField
#print axioms MA.Rights58.settlementTerms
#print axioms MA.Rights58.anonymousTracking
#print axioms MA.Rights58.allHours
#print axioms MA.Rights58.chiefsConvention
#print axioms MA.Rights58.prohibitedSubstitution
#print axioms MA.Rights58.demonstrationRule
#print axioms MA.Rights58.continuedPursuit
#print axioms MA.Rights58.footPatrol
#print axioms MA.Rights58.badgeAndCard
#print axioms MA.Rights58.solicitation
#print axioms MA.Rights58.townResidence
#print axioms MA.Rights58.sharedSupervision
#print axioms MA.Rights58.combinedBenefits
#print axioms MA.Rights58.equalResponse
#print axioms MA.Rights58.capacityComposition
#print axioms MA.Rights58.accessNotice
#print axioms MA.Rights58.dispatchable
#print axioms MA.Rights58.monitoredPrivacy
#print axioms MA.Rights58.impliedApproval
#print axioms MA.Rights58.prepaidFee
#print axioms MA.Rights58.reportingDistinct
#print axioms MA.Rights58.grantEnforcement
#print axioms MA.Rights58.dispatchRenewal
#print axioms MA.Rights58.dispatchQuality
#print axioms MA.Rights58.programVsAnnual
#print axioms MA.Rights58.ttyFollowup
#print axioms MA.Rights58.missingAdult
#print axioms MA.Rights58.fatalityPool
#print axioms MA.Rights58.recidivismComparison
#print axioms MA.Rights58.reportingImpediment
#print axioms MA.Rights58.annualInventory
#print axioms MA.Rights58.taxScope
#print axioms MA.Rights58.unsuitableRole
#print axioms MA.Rights58.regional911
#print axioms MA.Rights58.budgetIndependence
#print axioms MA.Rights58.excludedDebtCap
#print axioms MA.Rights58.apportionedLevy
#print axioms MA.Rights58.facilityTerms
#print axioms MA.Rights58.characterLetter
#print axioms MA.Rights58.civilProcess
#print axioms MA.Rights58.bondEndorsement
#print axioms MA.Rights58.beyondTown
#print axioms MA.Rights58.constableFees
#print axioms MA.Rights58.strongChief
#print axioms MA.Rights58.separateIndex
#print axioms MA.Rights58.districtQuestion
#print axioms MA.Rights58.continuity
#print axioms MA.Rights58.districtBorrowing
#print axioms MA.Rights58.districtAdvance
#print axioms MA.Rights58.auditShare
#print axioms MA.Rights58.statusOnExit
#print axioms MA.Rights58.singleBallot
#print axioms MA.Rights58.pairedBallots
#print axioms MA.Rights58.splitExtras
#print axioms MA.Rights58.representationChange
#print axioms MA.Rights58.arrestBranch
#print axioms MA.Rights58.literalCollision
#print axioms MA.Rights58.narrowedResidual
#print axioms MA.Rights58.witnessSignature
#print axioms MA.Rights58.refusalClock
#print axioms MA.Rights58.emergencyPetition
#print axioms MA.Rights58.priorParticipation
#print axioms MA.Rights58.witnessVotes
#print axioms MA.Rights58.delegatedPlan
#print axioms MA.Rights58.reimbursement
#print axioms MA.Rights58.discoveryScreen
#print axioms MA.Rights58.programImmunity
#print axioms MA.Rights58.federalRoles
#print axioms MA.Rights58.oversightShift
#print axioms MA.Rights58.changedResidency
#print axioms MA.Rights58.ownershipBoard
#print axioms MA.Rights58.facialRecord
#print axioms MA.Rights58.marchRecipients
#print axioms MA.Rights58.managementReport
#print axioms MA.Rights58.summerSessions
#print axioms MA.Rights58.fireTrust
#print axioms MA.Rights58.appealsStipend
#print axioms MA.Rights58.armoryPay
#print axioms MA.Rights58.medicolegal
#print axioms MA.Rights58.homeBerth
#print axioms MA.Rights58.publicDerivatives
#print axioms MA.Rights58.proposalQuorum
#print axioms MA.Rights58.executiveChoice
#print axioms MA.Rights58.juvenileSurvey
#print axioms MA.Rights58.uniformLawBoard
#print axioms MA.Rights58.readingRoom
#print axioms MA.Rights58.designatedApprover
#print axioms MA.Rights58.giftsAndBooks
#print axioms MA.Rights58.permanentDeposit
#print axioms MA.Rights58.officeIncome
#print axioms MA.Rights58.councilLimits
#print axioms MA.Rights58.additionalTwo
#print axioms MA.Rights58.requestWitness
#print axioms MA.Rights58.longevityExamples
#print axioms MA.Rights58.advisorExample
