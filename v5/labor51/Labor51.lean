import Std
namespace MA.Labor51
/- Bounded statutory consequences. A false trigger never implies blanket permission.
   Calendar windows and actor classifications are supplied separately where noted. -/

-- Equal pay. Only a proved §105A(b) differential. Separate penalties from liability.
def amount (shortfall : Nat) (timelyGoodFaith progress reasonable : Bool) :=
  if timelyGoodFaith && progress then (if reasonable then 0 else shortfall)
  else 2 * shortfall
--@ 34990 | 同工差额为正时只付一倍的充要条件是及时善意自评、有合理进展、未证细节及范围合理 | 已证第b款违法且未调减，前三年内诉前完成，标准表格视法律审查结果，单算欠薪及等额赔偿不算法费
theorem halfwayDefense (d : Nat) (hd : 0 < d) (g p r : Bool) :
    amount d g p r = d ↔ g ∧ p ∧ ¬ r := by
  cases g <;> cases p <;> cases r <;> simp [amount] <;> omega

def net (state fed : Nat) := state + fed - min state fed
--@ 34990 | 同一违法两地均获赔时返还较小数后净得两额较大者 | 州欠薪成功且联邦206(d)另获给付，已划分同一损失，不推不同原因抵扣
theorem sameViolation (state fed : Nat) : net state fed = max state fed := by
  unfold net
  omega

def maySeek (negotiated offeredPay : Bool) := negotiated && offeredPay
def mayConfirm (voluntary negotiated offeredPay : Bool) := voluntary || maySeek negotiated offeredPay
--@ 34990 | 可以确认而不能主动索要的差域是应聘者自愿披露且含薪报价尚未谈妥并作出 | 仅薪资历史查询，不推原薪资可以设为用工条件或作为工资差额的抗辩
theorem differentRequests (s n o : Bool) :
    (mayConfirm s n o ∧ ¬ maySeek n o) ↔ s ∧ (¬ n ∨ ¬ o) := by
  cases s <;> cases n <;> cases o <;> decide

def restriction (authorized written publicRecord : Bool) := authorized && !written && !publicRecord
def enterPaySite (agent purpose homeDomestic : Bool) := agent && purpose && !homeDomestic
def fine105B (dischargeForComplaint convicted : Bool) (dollars : Nat) :=
  dischargeForComplaint && convicted && decide (dollars ≤ 100)
--@ 34990 34991 34992 | 雇主家中家政场所不授予该进入权，并不解消因投诉解雇的定罪罚金上限或允许禁止员工披露本人报酬 | 专看执法授权代表、反报复和薪酬披露例外。普通家政员工不因接触自己薪资成有权获取他人薪资的人员
theorem privacyAndComplaint :
    ¬ enterPaySite true true true ∧ enterPaySite true true false ∧
    ¬ restriction false false false ∧ restriction true false false ∧
    ¬ restriction true false true ∧
    fine105B true true 100 ∧ ¬ fine105B true true 101 ∧ ¬ fine105B true false 30 := by decide

-- Report peak versus the AG's recommended payroll average for range disclosure.
abbrev report (peak : Nat) (federal : Bool) := 100 ≤ peak ∧ federal
abbrev publishRange (sum periods ymd : Nat) (specificPosting : Bool) :=
  20251029 ≤ ymd ∧ 0 < periods ∧ 25 * periods ≤ sum ∧ specificPosting
--@ 34994 34995 | 以前一日历年曾达百人与申报资格判报告义务，以全年工资期平均数判特定招聘披露，两者互不推出 | 2025年10月29日后，两例全年26期，州内主工作地，全年一期100其余零或每期25；后者用总检察长问答建议，非把峰值改成均值
theorem neitherHeadCount :
    report 100 true ∧ ¬ publishRange 100 26 20251029 true ∧
    ¬ report 25 true ∧ publishRange 650 26 20251029 true ∧
    ¬ publishRange 650 26 20251028 true ∧ ¬ report 100 false := by decide

--@ 34995 | 零人期少算一期恰在总人数期次合计距门槛一到二十五时产生虚假覆盖 | 特定岗位生效后，至少二期，只漏一期，依州总检察长平均数意见，不决定按何年取值
theorem idlePayroll (sum n date : Nat) (hn : 2 ≤ n) (hd : 20251029 ≤ date) :
    (publishRange sum (n-1) date true ∧ ¬publishRange sum n date true) ↔
    25*n ≤ sum+25 ∧ sum < 25*n := by
  simp [publishRange,hd]
  omega

def febDue (year kind : Nat) :=
  kind == 1 || ((kind == 3 || kind == 5) && year%2 == 1) || (kind == 4 && year%2 == 0)
def ordinaryCap (n : Nat) : Option Nat :=
  match n with
  | 1 => some 0
  | 2 => some 500
  | 3 => some 1000
  | _ => none
def postingCount (sameEmployer : Bool) (gapHours : Nat) :=
  if sameEmployer && decide (gapHours < 48) then 1 else 2
--@ 34994 34995 | 奇偶年轮转不改变EEO1年报，单一雇主仅两条违规招聘、相距47小时作一次时第二次上限500而非第三次1000 | 申报主体分别合格，2月1日名义界，报告前一年或最近期。已过补正阶段或已失败，窗口内无边界争议，不将同批合并法用于报表，第四次转引27C
theorem separateSanctions :
    febDue 2026 1 ∧ febDue 2027 1 ∧ febDue 2026 4 ∧ ¬ febDue 2026 3 ∧
    febDue 2027 3 ∧ febDue 2027 5 ∧ ¬febDue 2027 4 ∧
    ordinaryCap (1+postingCount true 47) = some 500 ∧ ordinaryCap (1+postingCount true 49) = some 1000 ∧
    ordinaryCap 4 = none := by decide

def complaint105 (head qualifiedApplicantOrWorker complaintAG causal : Bool) :=
  head && qualifiedApplicantOrWorker && complaintAG && causal
def complaint148 (worker complaintPerson causal : Bool) := worker && complaintPerson && causal
--@ 34995 35066 | 同一报复事实，尚非雇员的应聘者可走披露投诉禁报复而不走雇员分支，雇员向其他人投诉的受理人则可能更宽 | 限明确列出的投诉路径，其他人非雇主代表或总检察长，不推广到105F的权利行使路径或断定私诉资格
theorem applicantBoundary :
    complaint105 true true true true ∧ ¬ complaint148 false true true ∧
    ¬ complaint105 true true false true ∧ complaint148 true true true ∧
    ¬ complaint148 true true false := by decide

def wageWarrant (returned heard workerComplaint justice : Bool) :=
  returned && heard && workerComplaint && justice
--@ 35070 | 发传票权限未自动授予发令状权限，听证和返还传票不可省 | 限148工资投诉，初始传票可由地区法院书记员签，令状仅法官可裁量，不预测行使
theorem twoSteps :
    wageWarrant true true true true ∧ ¬ wageWarrant true true true false ∧
    ¬ wageWarrant false true true true ∧ ¬ wageWarrant true false true true := by decide

-- With only two notices, focus on 47h vs 49h. The boundary itself is reserved.
--@ 34995 | 恰有一次既往违规时，同一雇主两次违规招聘的合并决定是否触及第三档 | 仅本次两条，无桥接帖子，严格避开恰好48小时；按可共同放入任意一个48小时窗解释，尚未判补正或实际罚额
theorem groupedPostings (gap : Nat) (hne : gap ≠ 48) :
    ordinaryCap (1 + postingCount true gap) = some 1000 ↔ gap > 48 := by
  by_cases h : gap < 48
  · simp [postingCount,h,ordinaryCap]
    omega
  · simp [postingCount,h,ordinaryCap]
    omega

-- §52C versus §52E. Compare two rules only for retaining THE SAME submitted
-- document in THE EMPLOYEE'S EMPLOYMENT FILE. Not a ban on every other file.
abbrev keep52C (head : Nat) (properRecord retentionOpen : Bool) :=
  20 ≤ head ∧ properRecord ∧ retentionOpen
abbrev remove52E (head : Nat) (submitted stillNeeded : Bool) :=
  50 ≤ head ∧ submitted ∧ ¬stillNeeded
abbrev feasible (head : Nat) (record active submitted needed : Bool) :=
  ∃ keep : Bool, (keep52C head record active → keep = true) ∧
      (remove52E head submitted needed → keep = false)
--@ 35260 35262 | 同一在职档案材料的保留与删除均无法满足，当且仅当人数达五十、属于应留人事记录且期限未满、属于提交的受虐假证据且资格判断已不需要 | 固定同一文档同一雇佣档案，按并行字面规则。未断言两类必然相交，不判断特别法优先、诉讼冻结或替代存放
theorem impossibleFile (h : Nat) (r a s n : Bool) :
    ¬feasible h r a s n ↔ 50 ≤ h ∧ r ∧ a ∧ s ∧ ¬ n := by
  have z : keep52C h r a ∧ remove52E h s n ↔ 50 ≤ h ∧ r ∧ a ∧ s ∧ ¬ n := by
    unfold keep52C remove52E
    constructor
    · rintro ⟨⟨_,hr,ha⟩,hh,hs,hn⟩
      exact ⟨hh,hr,ha,hs,hn⟩
    · rintro ⟨hh,hr,ha,hs,hn⟩
      exact ⟨⟨by omega,hr,ha⟩,hh,hs,hn⟩
  rw [← z]
  constructor
  · intro bad
    constructor
    · apply Classical.byContradiction
      intro hno
      exact bad ⟨false,fun k => False.elim (hno k),fun _ => rfl⟩
    · apply Classical.byContradiction
      intro hno
      exact bad ⟨true,fun _ => rfl,fun k => False.elim (hno k)⟩
  · rintro ⟨k,x⟩ ⟨_,hk,hx⟩
    have e := (hk k).symm.trans (hx x)
    contradiction

--@ 35260 35262 | 若保留的只是处分决定，原始说明材料排除于一般记录而单独销毁，则上述两门槛分别有解 | 仅作分类敏感性试验，未断言处分合法或拆分可取代必须保留的原件
theorem splitFile :
    ¬ feasible 50 true true true false ∧
    feasible 50 true true false false ∧ feasible 50 false true true false ∧
    feasible 50 true true true true := by
  exact ⟨(impossibleFile ..).mpr (by decide),⟨true,by decide⟩,
    ⟨false,by decide⟩,⟨true,by decide⟩⟩

def review (written negative : Bool) (prior : Nat) :=
  written && (negative || decide (prior < 2))
def attach (disagreed unresolved given retained transmitted : Bool) :=
  disagreed && unresolved && given && retained && transmitted
--@ 35260 | 本年已两次普通查阅后，负面信息引发的查阅仍须提供，未解决争议所附陈述随保留原信息转给第三人 | 在职或离职且非私立高教终身职位等排除，负面触发通知十日、书面查阅五个工作日，不把副本请求计入两次
theorem thirdReview :
    review true false 1 ∧ ¬review true false 2 ∧ review true true 2 ∧
    attach true true true true true ∧ ¬attach true true true false true := by decide

def applicationRules (experience prepared coveredEmployee : Bool) (head : Nat) :=
  (experience,prepared && coveredEmployee && decide (20 ≤ head))
--@ 35259 35260 | 要求写经历的申请表须提示可列经核实的志愿劳动，与二十人以上雇主将员工申请表列入记录的要求独立 | 第一项在申请时，第二项假定员工已录用且表为雇主准备，未达人数不排除广义记录
theorem applicationStages :
    applicationRules true true false 25 = (true,false) ∧
    applicationRules false true true 20 = (false,true) ∧
    applicationRules true true true 19 = (true,false) := by decide

-- Pleading proxy with other pleaded facts held constant in Osborne-Trussell.
def earlyPleading (broader signedAcceptance started notice retaliation : Bool) :=
  (started || (broader && signedAcceptance)) && notice && retaliation
--@ 35262 | 已录用仍未上班时，两种雇员标准仅在录用、足够通知与报复关联均达诉状门槛时相异 | Osborne-Trussell型。书面确认录用、报案并可能需假、报复因果仅取诉状合理推断，非事实终判或泛指应聘者
theorem prospectiveClaim (accepted started notice reprisal : Bool) :
    earlyPleading true accepted started notice reprisal ≠
      earlyPleading false accepted started notice reprisal ↔
      accepted ∧ ¬ started ∧ notice ∧ reprisal := by
  cases accepted <;> cases started <;> cases notice <;> cases reprisal <;> decide

abbrev leaveAbuse (head used asked : Nat) (victim relatedPurpose perpetrator exhausted waived : Bool) :=
  50 ≤ head ∧ used + asked ≤ 15 ∧ victim ∧ relatedPurpose ∧ ¬perpetrator ∧ (exhausted ∨ waived)
--@ 35262 | 第十五日可受保护，未先用尽其他假时豁免可补足条件但不能扩大十五日或覆盖施害者 | 同一十二个月，受害者本人或合格家人，限定事项、通知及证明另核，给薪裁量
theorem exhaustionOnly :
    leaveAbuse 50 14 1 true true false false true ∧
    ¬leaveAbuse 50 14 1 true true false false false ∧
    ¬leaveAbuse 50 15 1 true true false true true ∧
    ¬leaveAbuse 50 14 1 true true true true true ∧
    ¬leaveAbuse 49 14 1 true true false true true := by decide

abbrev absenceRules (advance danger allowedMessenger validProof : Bool) (workDays lastDays : Nat) :=
  ((if danger then allowedMessenger ∧ workDays ≤ 3 else advance = true),
    validProof = true ∧ lastDays ≤ 30)
--@ 35262 | 紧急情形第三个工作日通知与连续未经批准缺勤最后一日起三十日交证明产生不同测试，二者互不推出 | 独立算第d款通知与不得不利处分条件，证明可由受害员工具结，无需警方文件；不裁逾期是否另有抗辩
theorem twoNotices :
    (absenceRules false true true true 3 31).1 ∧ ¬(absenceRules false true true true 3 31).2 ∧
    ¬(absenceRules false true true true 4 30).1 ∧ (absenceRules false true true true 4 30).2 := by
  unfold absenceRules
  simp

abbrev elderHours (age hours add notice : Nat) (kin foreseeable feasibleNotice : Bool) :=
  60 ≤ age ∧ kin ∧ hours + add ≤ 24 ∧
  (if foreseeable then 7 ≤ notice else feasibleNotice = true)
--@ 35261 | 六十岁血亲常规就医用满二十四小时，可预见事项提前六天不足，不可预见则看切实可行 | 资格及其他词依联邦FMLA，十二个月内额外小时，允许间断，证明确认另核，不推出雇主新增带薪义务
theorem elderClock :
    elderHours 60 22 2 7 true true false ∧ ¬elderHours 59 22 2 7 true true true ∧
    ¬elderHours 60 22 3 7 true true true ∧ ¬elderHours 60 22 2 6 true true true ∧
    elderHours 60 22 2 6 true false true := by decide

def observance (veteran listed criticalPublic employerEssential localEvent : Bool) :=
  let common := (veteran || listed) && !(criticalPublic && employerEssential)
  (common && localEvent,common)
--@ 35257 | 非住所社区活动不触发阵亡将士纪念日路径，退伍军人节仍触发；仅公共安全关键不足以排除 | 复合排除按并且解释，另须雇主安全财产重要认定，是否付薪裁量
theorem holidayPair :
    observance true false true false false = (false,true) ∧
    observance false true true true true = (false,false) ∧
    observance true false false true true = (true,true) := by decide

abbrev responseDuty (priorHours : Nat) (listed offShift goodFaith lateStart : Bool) :=
  priorHours ≤ 975 ∧ listed ∧ offShift ∧ goodFaith ∧ lateStart
--@ 35101 | 前六个月有偿服务975小时仍有志愿身份，976小时或常班内发生的紧急事故不走该保护分支 | 已列举身份及事件、善意防紧迫损失且因响应未准时出勤，须说明及应要求交首长证明，保护不等于缺勤给薪，违法处分补发另算
theorem responder :
    responseDuty 975 true true true true ∧ ¬responseDuty 976 true true true true ∧
    ¬responseDuty 975 true false true true := by decide

def employerExemptionBar (special onJob negligence existingLiability : Bool) :=
  special && onJob && negligence && existingLiability
def broadcastingVoid (broadcast geo period fired mutualEnd expiry : Bool) :=
  broadcast && geo && period && (fired || mutualEnd || expiry)
--@ 35100 35122 | 工伤过失特别免责与广播业限域限期再就业限制分别触发，合同届满可单独使后者失效 | 前者须已有雇主或其雇员过失致伤责任；后者只及限制条款。主动单方辞职不据此推有效
theorem contractClauses :
    employerExemptionBar true true true true ∧ ¬employerExemptionBar true true false true ∧
    broadcastingVoid true true true false false true ∧
    ¬broadcastingVoid true true true false false false ∧
    ¬broadcastingVoid true false true true true true := by decide

-- Reporter eligible under both statutes, same recipient included by BOTH
-- definitions. No inference that a court is necessarily a §187 public body.
def commonNotice (written opportunity knownEmergency fear : Bool) :=
  (written && opportunity) || knownEmergency || fear
def publicNotice (satisfied crime lawEnforcement : Bool) :=
  satisfied || (crime && lawEnforcement)
def clinicNotice (satisfied crime : Bool) := satisfied || crime
--@ 35121 35123 | 双资格人员向两法均承认的非司法公共机构实际披露，医疗法通过而公共雇员法不通过的充要条件是犯罪举证、非执法机关且一般通知替代均无 | 限b(1)共同风险事实，向主管和经理书面告知且合理补正机会、合理确信知情加紧急、合理人身恐惧三者同值，排除调查作证和独立拒绝
theorem crimeRecipient (w o k f crime police : Bool) :
    (clinicNotice (commonNotice w o k f) crime ∧
      ¬publicNotice (commonNotice w o k f) crime police) ↔
    crime ∧ ¬police ∧ (¬w ∨ ¬o) ∧ ¬k ∧ ¬f := by
  cases crime <;> cases police <;> cases w <;> cases o <;> cases k <;> cases f <;> decide

def publicRecovery (allowed : Bool) (loss : Nat) := if allowed then 3 * loss else 0
def clinicalRecovery (allowed : Bool) (loss : Nat) := if allowed then loss else 0
--@ 35121 35123 | 两种披露门槛对应的明列失薪救济基数中，公共三倍高于医疗单倍恰在正损失且公共门槛通过 | 同一合格人、接收人和已证报复，假设行使列举补偿裁量，限比较路径不叠加。185(f)私诉放弃其他州法救济仍须单独判断
theorem recoveryRank (clear crime police : Bool) (loss : Nat) :
    publicRecovery (publicNotice clear crime police) loss >
      clinicalRecovery (clinicNotice clear crime) loss ↔
      loss > 0 ∧ publicNotice clear crime police := by
  cases clear <;> cases crime <;> cases police <;>
    simp [publicRecovery,clinicalRecovery,publicNotice,clinicNotice] <;> omega

def feePossible (baseless diligent moved filed timely : Bool) :=
  baseless && !(diligent && (moved || filed) && timely)
--@ 35121 35123 | 两法均以无依据触发被告律师费裁量，诉后勤勉且及时自愿撤案可排除，不当然排除费用以外的诉讼成本 | 已查明无损害赔偿责任，限定合理时间内法院撤诉动议或同意自愿撤案通知，非败诉即赔
theorem noFee :
    ¬ feePossible true true false true true ∧ ¬feePossible true true true false true ∧
    feePossible true false true true true ∧ ¬feePossible false false false false false := by decide

-- Domestic service. Distinguish the worker axis from employer and remedy.
abbrev incidentalCare (scheduled actual household : Nat) (irregularExcess vocation : Bool) :=
  ¬vocation ∧ ((scheduled < 16 ∧ actual < 16) ∨ (16 ≤ actual ∧ irregularExcess = true)) ∧
    household * 5 ≤ actual
--@ 35137 16674 16675 | 实做十五小时其中三小时附带家务可落偶发照护排除，四小时则超过五分之一，职业照护不适用 | 限带薪、家庭内以照护儿童为主。超十六的额外时间确为间歇，非规律暑假服务；不处理排定超十六却少做
theorem careThreshold :
    incidentalCare 15 15 3 false false ∧ ¬incidentalCare 15 15 4 false false ∧
    ¬incidentalCare 15 15 3 false true ∧ incidentalCare 15 16 3 true false ∧
    ¬incidentalCare 16 16 3 false false := by decide

def workerScope (paidHousehold pca occasional : Bool) := paidHousehold && !pca && !occasional
def firstClause (ordinary pca unwelcome condition decision environment : Bool) :=
  (ordinary || pca) && unwelcome && (condition || decision || environment)
--@ 35137 35138 | MassHealth个人照护员通常不在一般家政定义内，但191(a)(i)明确扩至其人；明示条件可独立于工作环境路径 | 严限不受欢迎的性相关行为及劳动者一轴，不把扩张推至(ii)(iii)，服务接受者的雇主排除及其他雇主身份另核，非认定责任
theorem pcaReentry :
    ¬ workerScope true true false ∧
    firstClause (workerScope true true false) true true true false false ∧
    ¬ firstClause (workerScope true true false) true true false false false := by decide

abbrev allSign (coordinated : Bool) (x y : Nat) := coordinated ∧ 16 ≤ x+y
abbrev individualOnly (x y : Nat) := 16 ≤ x ∨ 16 ≤ y
--@ 35137 16675 16677 16678 | 双雇主均未到十六小时却须共同签订完整书面协议的差域恰为有意协调、两人各不足且总和至少十六 | 同一已覆盖家政工，两个不重叠的固定周工时，签字义务与表内信息及连带责任有别，不能推出单独工时表也当然合计
theorem nannyShare (co : Bool) (x y : Nat) :
    (allSign co x y ∧ ¬individualOnly x y) ↔
    co ∧ x < 16 ∧ y < 16 ∧ 16 ≤ x+y := by
  cases co <;> simp [allSign,individualOnly] <;> omega

abbrev fullTerms (h : Nat) (covered preService signed legible : Bool) :=
  (covered = true ∧ 16 ≤ h) → (preService ∧ signed ∧ legible)
def overtimeRest (voluntary written overtimeAll : Bool) := voluntary && written && overtimeAll
abbrev restMinimum (h week month : Nat) :=
  40 ≤ h → (24 ≤ week ∧ 48 ≤ month)
--@ 35137 16677 | 每周16小时已触发工作前书面协议，但每周40小时才引发每周连休24及每月连休48小时的双重最低线 | 已有全部适用项目、双方签字并注明日期和双方易懂语言，低工时仍须工作前权利通知。休息日工作须自愿书面且全日加班率
theorem restVsWriting :
    ¬fullTerms 16 true false true true ∧ fullTerms 16 true true true true ∧
    restMinimum 39 0 0 ∧ ¬restMinimum 40 24 47 ∧ ¬restMinimum 40 23 48 ∧
    restMinimum 40 24 48 ∧ ¬overtimeRest true true false ∧ overtimeRest true true true := by decide

abbrev excludedSleep (shift sleep : Nat) (priorWritten regular quarters clear : Bool) :=
  24 ≤ shift ∧ sleep ≤ 8 ∧ priorWritten ∧ regular ∧ quarters ∧ clear
--@ 35137 16675 | 非住家人员不足连续二十四小时不得按跨日睡眠排除；恰二十四时，八小时上限及事前书面约定不可缺 | 每24小时核一次，合格寝室、定时且不受打扰，其余151章和32.03均满足，排除中断及特殊个案，不得据此扣整个九小时
theorem sleepBoundary :
    ¬excludedSleep 23 8 true true true true ∧ excludedSleep 24 8 true true true true ∧
    ¬excludedSleep 24 9 true true true true ∧ ¬excludedSleep 24 8 false true true true := by decide

def hoursClaim (due recorded : Nat) (signed : Bool) :=
  (if signed then recorded else 0,due)
def seekDomestic (isDomestic exercised adverse causal : Bool) :=
  isDomestic && exercised && adverse && causal
--@ 16677 16678 35066 | 对实际应付九小时，工时表只写八小时，签或拒签均不消灭余款，因主张权益受罚另有禁止 | 适用家政工工时已认定，工人可并记分歧。首坐标只表示签认表内小时，拒签时无签认不等于没记录
theorem disputedTime :
    hoursClaim 9 8 true = (8,9) ∧ hoursClaim 9 8 false = (0,9) ∧
    seekDomestic true true true true ∧ ¬seekDomestic true true true false := by decide

abbrev privateAction (elapsed : Nat) (filed assent withinLimit : Bool) :=
  filed ∧ withinLimit ∧ (90 ≤ elapsed ∨ assent = true)
--@ 16678 | 书面同意仅提前私诉起点，不自动免除三年期限核定 | 已向总检察长申诉后经过日，按已完成90日处理；主法150的暂停等计入外部期限认定，不断定无申诉时结论
theorem earlyAssent (n : Nat) (inTime : Bool) :
    (privateAction n true true inTime ∧ ¬privateAction n true false inTime) ↔
    inTime ∧ n < 90 := by
  cases inTime <;> simp [privateAction]

def workerFloor (law benefit : Nat) := max law benefit
def intact (otherwiseValid sameRuling : Bool) := otherwiseValid && !sameRuling
--@ 16674 16679 35137 | 失效仅针对另一情形时，有效家政工最低待遇及更优惠政策仍并存 | 同一可比待遇层级按较优值建模，排除判决另有范围及政策本身无效，不将法定待遇与额外待遇机械相加
theorem strongerBenefit (floor practice : Nat) :
    intact true false ∧ workerFloor floor practice ≥ practice ∧ workerFloor floor practice ≥ floor := by
  simp [intact,workerFloor]
  omega

def roomLimit (persons : Nat) := if persons == 1 then 3500 else if persons == 2 then 3000 else 2500
abbrev roomOK (persons cents : Nat) (freeUsed safe advance consent waiver : Bool) :=
  0 < persons ∧ cents ≤ roomLimit persons ∧ freeUsed ∧ safe ∧ advance ∧ consent ∧ ¬waiver
--@ 35137 13855 13859 | 双人房每周三千美分在一般门槛内，第三位入住降至二千五，法定豁免下已付低于普通底薪或缺书面接受均不行 | 适用151章职业、非学生，家政工非强制居住、确系自愿所需及使用、合规住宿，事先告知细目和自愿书面接受
theorem roomBoundary :
    roomOK 2 3000 true true true true false ∧ ¬roomOK 3 3000 true true true true false ∧
    roomOK 3 2500 true true true true false ∧ ¬roomOK 1 3500 true true true true true ∧
    ¬roomOK 1 3500 true true true false false := by decide

abbrev lunch (minutes cost charged : Nat) (common easy : Bool) :=
  180 ≤ minutes ∧ charged ≤ cost ∧ charged ≤ 225 ∧ common ∧ easy
--@ 35137 13859 | 家政单份午餐的实际成本与225分双重限额外，三小时和易自备仍独立 | common含自愿实际取得、事前书面双向手续及无低薪豁免，限直接从普通最低工资扣减，不得另开发票规避
theorem bringFood :
    lunch 180 225 225 true true ∧ ¬lunch 180 225 225 true false ∧
    ¬lunch 179 225 225 true true ∧ ¬lunch 180 224 225 true true ∧
    ¬lunch 180 226 226 true true := by decide

abbrev studentExchange (hours : Nat) (student single inHome : Bool) :=
  student ∧ single ∧ inHome ∧ hours ≤ 16
--@ 35137 13859 16677 | 正规全日制学生以等额周服务换单间膳宿的十六小时上界与家政协议下界只在十六相交 | 假设另具家政工身份及规律周工时，服务全用于换宿。不将27.05(7)覆盖其他法源保护
theorem studentMeeting (h : Nat) :
    (studentExchange h true true true ∧ ¬fullTerms h true false false false) ↔ h = 16 := by
  simp [studentExchange,fullTerms]
  omega

def uniformCharge (requiresDeposit permission : Bool) := requiresDeposit && !permission
def penaltyPath (occupation live violated : Bool) := occupation && live && violated
--@ 13855 13859 13862 13863 | 未经许可强收制服押金落入151章处罚转引，另款因违宪或抵触而失效不当然阻断 | 明确适用职业，押金规则本身仍有效，仅判转引，不推具体罚额和受罚结论
theorem uniformPath :
    penaltyPath true (intact true false) (uniformCharge true false) ∧
    ¬penaltyPath true (intact true false) (uniformCharge true true) ∧
    ¬penaltyPath false true (uniformCharge true false) := by decide

-- Sick leave and the small necessities / abuse leave interaction
abbrev requestingExtra (available employerWaives : Bool) := ¬available ∨ employerWaives = true
def chooseTogether (eligible samePurpose otherwiseUnpaid otherAllows : Bool) :=
  eligible && samePurpose && otherwiseUnpaid && otherAllows
--@ 16680 35261 35262 | 同目的可用有薪病假时，照护就诊可并用；受虐假仍需另看事前用尽或雇主免除，不能单凭并用规则略过前置条件 | 33.01(3)仅取有薪替代分支。受虐假其余假已尽，仅余病假，不裁同日起算是否本身构成用尽
theorem sickOverlap :
    chooseTogether true true true true ∧ ¬chooseTogether true false true true ∧
    ¬requestingExtra true false ∧ requestingExtra true true := by decide

def sickCommission (base minimum : Nat) := max base minimum
def overtimeExemptHours (normal : Nat) := min normal 40
--@ 16681 | 无基础工资的提成员工病假取适用最低标准，固定薪资加班豁免者正常工作周短于40按较短者 | 只取33.02 Same Hourly Rate的(c)(e)，工资率用整数美分，2015例值不当作现值，周工时系单周情形
theorem differentBases (floor : Nat) :
    sickCommission 0 floor = floor ∧ overtimeExemptHours 37 = 37 ∧
    overtimeExemptHours 45 = 40 := by simp [sickCommission,overtimeExemptHours]

def outreach (english otherLanguage schools shelters hospitals : Bool) :=
  english && otherLanguage && schools && shelters && hospitals
def sickEnforcement (law ruleViol ruleLive : Bool) := law || (ruleViol && ruleLive)
--@ 35069 16689 16690 | 仅外展计划少发学校资料不由33.10明列入口推出制裁；另一款裁判失效时148C直接违反仍在 | 单看卫健行政机关外展最低子集、其余对象和会商已满足。33.10指148C或本规章，33.11只保留余额，未裁其他执行权
theorem outreachDistinct :
    ¬outreach true true false true true ∧ ¬sickEnforcement false false true ∧
    sickEnforcement true false false ∧ sickEnforcement false true (intact true false) := by decide

-- Agency and staffing classifications. Fixed 2016 PDF ch.24, 2021 ch.29,
-- General Laws c.140 §§46A–R and c.149 §§6F½,159C.
def employmentAgent (fee applicantPays domestic directHelp electronicOnly : Bool) :=
  fee && (applicantPays || domestic) && !directHelp && !electronicOnly
def staffing (tempOrPart siteControls : Bool) := tempOrPart && siteControls
--@ 34340 34341 35090 | 直接雇用临时工派到客户指挥下可属派遣却被职业介绍定义排除，向求职人收费介绍长期岗位则可反向 | 限普通营利机构，后者收合法服务费。被排除企业仍有邮告名称地址义务，46Q检查例外、安置登记与18岁以下家政另核
theorem agencySplit :
    staffing true true ∧ ¬employmentAgent true false false true false ∧
    ¬staffing false true ∧ employmentAgent true true false false false ∧
    employmentAgent true false true false false := by decide

def licenseGates (theatrical valid180 model currentExtra : Bool) :=
  (theatrical && valid180, !model || currentExtra)
--@ 34340 34341 13812 | 持180C演出经纪证同时安置模特，单凭该证可过46B特别证文字但未过规章附加门槛 | 同一兼业机构，规章额外要求依分类持职业介绍许可或安置登记，保留法规与法典身份、适用范围及授权解释
theorem modelAgency :
    licenseGates true true true false = (true,false) ∧
    licenseGates true true true true = (true,true) ∧
    licenseGates true true false false = (true,true) := by decide

abbrev initialForms (president treasurer actualStreet samplesApproved : Bool) (affidavits : Nat) :=
  president ∧ treasurer ∧ actualStreet ∧ samplesApproved ∧ 2 ≤ affidavits
--@ 34342 13813 | 公司申请职业介绍执照，以邮政信箱作公开地址不取代实际街址。总裁及司库申请、表样批准与两份本州可信居民宣誓书各独立 | 分别核申请与发证前手续，其余均满足，不替代完整材料及许可决定
theorem postBox :
    initialForms true true true true 2 ∧ ¬initialForms true true false true 2 ∧
    ¬initialForms true false true true 2 ∧ ¬initialForms true true true true 1 ∧
    ¬initialForms true true true false 2 := by decide

abbrev decisionOk (days months : Nat) (alternative good suitable knows : Bool) :=
  days ≤ 40 ∧ (24 ≤ months ∨ alternative = true) ∧ good ∧ suitable ∧ knows
--@ 34343 13814 | 四十日内完成决定与满两年经验是独立维度，等同经历可满足后者 | 限申请人本人唯一负责安置且其余申请完备，以满月计任期，alternative指已满足足够年限和能力的等同经历。逾时不直接使决定无效
theorem directorExperience :
    decisionOk 40 24 false true true true ∧ ¬decisionOk 40 23 false true true true ∧
    decisionOk 40 23 true true true true ∧ ¬decisionOk 41 24 false true true true := by decide

def locations (secondOffice secondLicense isMove priorWritten endorsed : Bool) :=
  (!secondOffice || secondLicense) && (!isMove || (priorWritten && endorsed))
--@ 34344 13812 13814 | 增设地点需另证，迁址另需事前书面同意及证上批注，旧证不能跨用 | 同名普通介绍机构，迁址另须寄原证及迁址说明，假定已满足，非转让
theorem newOffice :
    ¬locations true false false true true ∧ locations true true false false false ∧
    ¬locations false false true true false ∧ locations false false true true true := by decide

abbrev renewal (days bond persons : Nat) (company approved complete fee : Bool) :=
  30 ≤ days ∧ bond = 3000 ∧ (2 ≤ persons ∨ company = true) ∧ approved ∧ complete ∧ fee
--@ 34343 34345 13815 | 年证续办提前三十日与三千美元担保额分立，合格担保公司可替代两位保证人 | 以到期前余日计，完整申请、法定保证条件获准及年费，逾期提交不等于尚未到期的执照立刻失效
theorem annualRenewal :
    renewal 30 3000 2 false true true true ∧ ¬renewal 29 3000 2 false true true true ∧
    ¬renewal 30 3000 1 false true true true ∧ renewal 30 3000 0 true true true true := by decide

def bondService (evaded missing surety lastAddress agencyAddress : Bool) :=
  (evaded || missing) && surety && lastAddress && agencyAddress
--@ 34345 34346 | 持证人经合理勤勉仍无法在州内找到时，送保证人并分别寄最后地址及登记营业地；单寄其一不足 | 限执照经营中受担保的损害，特殊送达触发与完成合并测试，最后地址与营业地不同，非一般诉讼要件
theorem absentLicensee :
    bondService false true true true true ∧ ¬bondService false true true false true ∧
    ¬bondService true false true true false ∧ ¬bondService true false false true true := by decide

abbrev maintainTo (threeYears appealEnd : Nat) := max threeYears appealEnd
--@ 34347 13823 | 三年最低保存期按上诉最终处理延长时，较单用三年多出的长度恰为终结超期部分 | 取同为经营必需的家政介绍登记及推荐核查，假设三年起算点对齐，若最后登记与核查时间不同分别计算。按原PDF第18页24.17与24.18
theorem appealExtension (base stop : Nat) :
    maintainTo base stop - base = stop - base ∧
    (base < maintainTo base stop ↔ base < stop) := by
  unfold maintainTo
  omega

abbrev phoneConfirm (sent : Nat) := sent ≤ 1
abbrev introduce (sent : Nat) := sent ≤ 2
abbrev staffConfirm (sent cutoff : Nat) := sent < cutoff
--@ 34348 13816 35090 13817 | 同日电话派岗，若首薪期终点晚于第二日，则符合两天与首薪期而不符一日寄出者恰在第二日 | 设介绍和派遣双身份、美国居民普通岗位非日付，书面件同日寄达且两套内容皆全；按离散日、截止瞬间键，原电话内容也合规
theorem phoneFork (sent cutoff : Nat) (hk : 2 < cutoff) :
    (introduce sent ∧ staffConfirm sent cutoff ∧ ¬phoneConfirm sent) ↔ sent = 2 := by
  unfold introduce staffConfirm phoneConfirm
  omega

def jobChange (recurrent safetyOrSkill fee immediate ack : Bool) :=
  (recurrent || safetyOrSkill || fee,immediate && ack)
--@ 13817 35090 | 一次性普通分工变动无须新工单仍须立即告知并确认，新增费用或装备时不再享有一次性例外 | 合格派遣工，限确改初始条件、非24.08(5)(c)所列变化，首坐标为免除不适用，非断言所有时限一致
theorem noNewForm :
    jobChange false false false false true = (false,false) ∧
    jobChange false false false true true = (false,true) ∧
    jobChange false true false true true = (true,true) ∧
    jobChange false false true true false = (true,false) := by decide

def placement (order standingQualifiedConfirmed preDisclosed : Bool) :=
  order || standingQualifiedConfirmed || preDisclosed
abbrev travelClaim (bad noPlacement : Bool) (elapsed : Nat) :=
  bad ∧ noPlacement ∧ elapsed ≤ 24
--@ 34350 | 无订单且无例外而介绍未果，可触发请求后二十四小时差旅报销；事前明示无订单消去此入口，不当然排除岗位根本未开放的退款规则 | 确属推销求职者服务且事先告知，另一路指之前要求固定面试并已确认及人选合格。仅算及时履行通常必要费用，不推逾时免除义务
theorem referralNoOrder :
    travelClaim (!placement false false false) true 24 ∧
    ¬travelClaim (!placement false false true) true 24 ∧
    ¬travelClaim (!placement false true false) true 24 ∧
    ¬travelClaim (!placement false false false) true 25 := by decide

def lodgingDue (notPlacedArrival placed returned returnOffered : Bool) :=
  notPlacedArrival && !(placed || returned || returnOffered)
abbrev fareDue (neverPlaced jobless wantsBack : Bool) (endedAfter : Nat) :=
  wantsBack ∧ (neverPlaced = true ∨ (endedAfter ≤ 30 ∧ jobless))
--@ 34349 13820 | 外州家政工抵达未安置，给回程选择可结束食宿而不免其愿返时回程费；安置后三十日内失业另有返程分支 | 美国境内来麻州且到州日即报到日，机构负责，另含一日合理膳食。仅取确已终止且仍失业或从未安置者
theorem homeward :
    ¬lodgingDue true false false true ∧ lodgingDue true false false false ∧
    fareDue true true true 50 ∧ fareDue false true true 30 ∧
    ¬fareDue false true true 31 ∧ ¬fareDue false true false 30 := by decide

def earnsException (annual : Nat) (otherLawful : Bool) := decide (40000 < annual) && otherLawful
def notifyClientFee (employer chargesApplicant : Bool) := !employer && chargesApplicant
--@ 34351 13818 | 年薪四万整不落高薪排除，超过时即使费用限制排除仍保留规章客户费书面告知 | 非雇主职业介绍机构向申请人收费且其他法律均合规；24.09(2)只指(4)(5)，法46L的整节排除与规章(3)是否授权另审
theorem clientFee :
    ¬earnsException 40000 true ∧ earnsException 40001 true ∧
    ¬earnsException 40001 false ∧ notifyClientFee false true ∧
    ¬notifyClientFee false false := by decide

abbrev percent10 (gross fee : Nat) := 10 * fee ≤ gross
abbrev effectiveLimit (gross permanent floorTotal fee : Nat) :=
  percent10 gross fee ∧ fee ≤ permanent ∧ floorTotal + fee ≤ gross
--@ 34351 34353 34354 | 非专业熟练工短于十周的介绍费，同时受实收一成、长期同岗上限、适用工资底线约束，工资接近底线时可比一成更低 | 非派遣非家政，年薪不过四万，全体订约即知短期，雇主无另付费。金额用美分，最低工资或集体协议从高择取，期间口径对齐
theorem feeHeadroom (gross perm floor fee : Nat) (paid : floor ≤ gross) :
    effectiveLimit gross perm floor fee ↔
      fee ≤ min (gross / 10) (min perm (gross - floor)) := by
  unfold effectiveLimit percent10
  omega

abbrev strictNoStart (maximum fee : Nat) := 4 * fee ≤ maximum
abbrev fullNoStart (explicit excused : Bool) (maximum fee : Nat) :=
  explicit ∧ ¬excused ∧ fee = maximum
--@ 34351 34353 | 接受后未报到的四分之一上限与明确全额约款的字面并行，正上限时无法同时要求全额且不超限 | 非家政、年薪不超四万、换雇主且非留任、无特殊理由，前条以同一全额为分母。后条只提供主张，不是必须收取，不裁条款有效
theorem noStart (m : Nat) :
    (∃ fee, strictNoStart m fee ∧ fullNoStart true false m fee) ↔ m = 0 := by
  simp [strictNoStart,fullNoStart]
  omega

abbrev excessReturned (actual cap sent days : Nat) :=
  days ≤ 7 ∧ actual - cap ≤ sent
--@ 34351 34352 | 已收申请人费用加雇主费用超限时，仅退表面单方超额可能不足；收请求后第七天仍在窗内 | 已确认同一岗位费上限100，雇主已付30，工人付90，要求退超额20。违约合同无效与应否另全退保留，非认可收费
theorem combinedExcess :
    ¬excessReturned 90 (100-30) 0 6 ∧ excessReturned 90 (100-30) 20 7 ∧
    ¬excessReturned 90 (100-30) 20 8 := by decide

abbrev rideOK (gross floor cost fee : Nat) (required : Bool) :=
  fee ≤ cost ∧ 100 * fee ≤ 3 * gross ∧ floor + fee ≤ gross ∧ (required = true → fee = 0)
--@ 35090 13824 | 非强制通勤单人日交通收费上界为实费、日薪百分之三向下取整和最低工资余额三者最低，强制时为零 | 美分整数，只刻画运输数额，日薪已不低于底线；费用合同及工资扣除另核
theorem transportCap (gross floor cost fee : Nat) (required : Bool) (paid : floor ≤ gross) :
    rideOK gross floor cost fee required ↔
    fee ≤ (if required then 0 else min cost (min ((3*gross)/100) (gross-floor))) := by
  cases required <;> simp [rideOK] <;> omega

def deduction (permitted signed copy : Bool) := permitted && signed && copy
--@ 13819 35090 13824 | 通勤费通过上界仍须明示书面授权及可读副本，授权不能使犯罪记录查询扣款合法 | 只核同时满足扣款及提供副本，既有自愿无利润合同，CORI费用本身禁止
theorem signatureNotEnough :
    rideOK 12000 11800 300 200 false ∧ ¬rideOK 12000 11800 300 201 false ∧
    ¬deduction true true false ∧ deduction true true true ∧ ¬deduction false true true := by decide

def emptySiteRefund (noWork : Bool) (roundTrip : Nat) := if noWork then roundTrip else 0
def agencyRefund (noneOpen : Bool) (charge outlay : Nat) := if noneOpen then charge+outlay else 0
def changedRefund (different stopped matching : Bool) := different && stopped && !matching
--@ 34354 35090 13824 13817 | 到岗无工的合理往返费用七日退款与职业介绍无岗退还费用及往返费区分，开工后改派停止工作另须无匹配岗位 | 前者派遣费用无求职费，后者独立非派遣介绍。法条全额与规章合理成本差异保留，例中费用全部合理，不双赔
theorem noPosition :
    emptySiteRefund true 1200 = 1200 ∧ agencyRefund true 500 1200 = 1700 ∧
    changedRefund true true false ∧ ¬changedRefund true true true := by decide

abbrev bySeven (sent demand returned : Nat) := (returned ≤ sent + 7,returned ≤ demand + 7)
--@ 13824 34352 | 空岗交通费从派遣日起七日，超额申请费从收到请求日起七日，分别比较时点差域可精确表示 | 两个不同给付，日期按相同日历且退还晚于事件，不将后一日限移植到前一请求
theorem differentOrigins (sent demand returned : Nat) :
    (¬(bySeven sent demand returned).1 ∧ (bySeven sent demand returned).2) ↔
      sent + 7 < returned ∧ returned ≤ demand + 7 := by
  simp

def poster (posted accessible largeClear : Bool) := (posted && largeClear,posted || accessible)
--@ 34355 13816 | 只方便索取未张贴，按规章第一句可及性文本能通过，不能据此满足法定显著大字张贴 | 内容含机关负责者及地址，已满足通用语言；规章下一句也用应张贴，不把方便取得当作全规章豁免
theorem availableNotPosted :
    poster false true true = (false,true) ∧ poster true false true = (true,true) := by decide

def deskInspection (initialDone moved unresolved pending : Bool) :=
  initialDone && !moved && !unresolved && !pending
def reissueBar (revoked sameParty beforeThird : Bool) := revoked && sameParty && beforeThird
--@ 34356 13825 13827 | 首次检查后地址未改并无悬案方可选文审，六个月检查频率仍在。吊销后三年禁重新发证不同于暂停 | 先后独立事实。吊销已依法作出，含原人之代表，保留30A司法审查，暂停不产生该项三年禁令
theorem deskAndBar :
    deskInspection true false false false ∧ ¬deskInspection true false false true ∧
    ¬deskInspection false false false false ∧ reissueBar true true true ∧
    ¬reissueBar false true true ∧ ¬reissueBar true true false := by decide

def listAccess (mandatoryList requiredFields authorized : Bool) :=
  (mandatoryList && requiredFields,authorized)
--@ 34357 13830 | 已登记名单必须公开法定字段不等于可公开监管获取的全部个人材料；另有授权才解除该披露限制 | 首坐标仅名单最低字段，另有依法允许、要求或负责人授权。程序行动可披露与名单应提供分开
theorem directoryNotFiles :
    listAccess true true false = (true,false) ∧ listAccess true true true = (true,true) := by decide

-- Citation procedure. Distinguish referral, actual choice to cite and time bars.
def agencyPath (employmentStatute tempOnly : Bool) :=
  (employmentStatute,tempOnly && !employmentStatute)
def scope29 (lead agency listed149 : Bool) := lead || agency || listed149
--@ 13810 13828 13829 13884 35090 | 单纯临时工知情权违规进入149章制裁而未列29.01三组范围，职业介绍法违规有29章通路 | 24.01限适用句，24.19与24.20分别援引；只考察明示路径，不排兼有两类违法或独立授权
theorem notAllAgency :
    agencyPath false true = (false,true) ∧ ¬scope29 false false false ∧
    agencyPath true false = (true,false) ∧ scope29 false true false := by decide

def violation29 (licenseMissing forbidden late : Bool) := licenseMissing || forbidden || late
def warningEscalation (violation warned ordered overdue : Bool) :=
  violation && warned && ordered && overdue
--@ 13885 13886 13887 | 逾期不履行已是违规，书面警告附改正期限届满未改可再发罚单；29.04(1)一般入口不要求先警告 | 仅列主管机关可为非必须，警告须列明被违反要求。罚单另需写明行为、依据、上诉及适用的金额和支付等内容
theorem warningOptional :
    violation29 false false true ∧
    ¬warningEscalation (violation29 false false true) false false false ∧
    warningEscalation (violation29 false false true) true true true ∧
    ¬warningEscalation true true true false := by decide

-- Civil citation issued for §46B, with §46R incorporation, under both procedures.
abbrev statuteAppeal (common : Bool) (days : Nat) := common ∧ days ≤ 10
abbrev requestHearing (common : Bool) (business : Nat) := common ∧ business ≤ 15
abbrev opposite (x y : Prop) := (x ∧ ¬y) ∨ (y ∧ ¬x)
--@ 34357 35290 13884 13887 | 46R引入6F½(g)与29.04(6)同案双轨，仅规章及时的差域恰为共同门槛成立且已过十日但未过十五工作日，无反向差异 | 同一46B民事罚单，适格不服者书件同日送两个指定机关，普通日取日历，工作日不多于日历日，无顺延延误；是否同一程序及优先性另核
theorem competingAppeals (common : Bool) (days business : Nat) (mono : business ≤ days) :
    opposite (statuteAppeal common days) (requestHearing common business) ↔
      common ∧ 10 < days ∧ business ≤ 15 := by
  cases common <;> simp [opposite,statuteAppeal,requestHearing] <;> omega

abbrev flatWeeks (days : Nat) := days / 7 * 5 + min (days%7) 4
-- Monday receipt, no holidays. The residue is 0..6: Tue–Fri then Sat, Sun.
--@ 34357 35290 13887 13889 | 周一电邮收件无假日时，限工作日提交的差域恰为第11、14至18、21日 | 周一为零，余数0至4代表周一至五，收到与发出同日。含第21日周一，书面双送，非认定法规优先或额外期限
theorem weekdayFork (d : Nat) (work : d%7 ≤ 4) :
    opposite (statuteAppeal true d) (requestHearing true (flatWeeks d)) ↔
      d = 11 ∨ (14 ≤ d ∧ d ≤ 18) ∨ d = 21 := by
  rw [competingAppeals]
  · unfold flatWeeks
    simp
    omega
  · unfold flatWeeks
    omega

def appealBoth (common : Bool) (days business : Nat) :=
  decide (statuteAppeal common days) && decide (requestHearing common business)
--@ 34357 35290 13887 | 若两道时限同时约束，则十五工作日门槛在十日内冗余；仅取规章则同一第十四日见证反向 | 不把程序差异直接称逻辑矛盾，不把不满足十日等同必然驳回。受理机关和程序同一性尚未确认
theorem combinedLimit (ok : Bool) (d b : Nat) (h : b ≤ d) :
    (appealBoth ok d b ↔ statuteAppeal ok d) ∧
    requestHearing true (flatWeeks 14) ∧ ¬appealBoth true 14 (flatWeeks 14) := by
  refine ⟨?_,by decide⟩
  cases ok <;> simp [appealBoth,statuteAppeal,requestHearing] <;> omega

abbrev paymentDue (issued : Nat) := issued + 21
abbrev reviewDue (receivedBusiness : Nat) := receivedBusiness + 15
--@ 13887 13889 | 认证邮件按邮戳发出、授权签收才收到，未上诉付款钟与听证钟不同时起算 | 周一寄，下一周一授权签收，四周均无假日。21日付款界时自收件只过十工作日，若正式上诉须另从和解或终局裁决较晚日算付款，不假定获准延期
theorem certifiedLag :
    paymentDue 0 = 21 ∧ reviewDue 5 = 20 ∧ flatWeeks 21 = 15 ∧
    flatWeeks (21-7) = 10 ∧ requestHearing true (flatWeeks (21-7)) := by decide

def literalSmall (conv cited intent : Bool) := (!conv || !cited) && !intent
def eitherPrior (conv cited : Bool) := conv || cited
def cleanSmall (conv cited intent : Bool) := !(conv || cited) && !intent
--@ 13887 35290 | 规章低档逐字两个否定以或连接，与既往档重叠恰在一项既往且无特定故意；法条未曾有二者之一的低档无此重叠 | 两份前科与罚单口径已对齐，限定明确认定无故意或有故意两值；不裁撤销罚单或不同章史的效果
theorem twoHistories (conv cited intent : Bool) :
    ((literalSmall conv cited intent ∧ eitherPrior conv cited) ↔
    (conv ≠ cited ∧ ¬intent)) ∧
    ¬(cleanSmall conv cited intent ∧ eitherPrior conv cited) := by
  cases conv <;> cases cited <;> cases intent <;> decide

def ordinaryCeiling (conv cited intent : Bool) :=
  if eitherPrior conv cited then 5000 else if intent then 2500 else 1000
def bothCeiling (conv cited intent : Bool) :=
  if literalSmall conv cited intent then min 1000 (ordinaryCeiling conv cited intent)
  else ordinaryCeiling conv cited intent
--@ 13887 35290 | 同时适用低档和再犯上限与优先采用再犯上限的许可金额差域为恰一历史、无故意、金额1001到5000美元 | 单项违规、假设相同历史且1美元粒度，1000和5000均为上限，不认定实际罚额
theorem penaltyFork (c f i : Bool) (amt : Nat) :
    (amt ≤ ordinaryCeiling c f i ∧ bothCeiling c f i < amt) ↔
    c ≠ f ∧ ¬i ∧ 1000 < amt ∧ amt ≤ 5000 := by
  cases c <;> cases f <;> cases i <;>
    simp [ordinaryCeiling,bothCeiling,literalSmall,eitherPrior] <;> omega

def survives (validHere otherHeldInvalid : Bool) :=
  if otherHeldInvalid then intact validHere false else validHere
--@ 13831 13890 13828 13887 | 24章及29章另款分别失效时，两章未被裁无效的职业介绍转引与明列一般罚额仍相接 | 均只失效不相干条款，包括各自范围及裁判条件已满足，不把可分性当成有争议条文本身的有效性证明
theorem independentRemainders (x y : Bool) :
    (survives true x && survives true y) ∧
      (if survives true x && survives true y then ordinaryCeiling false false true else 0) = 2500 := by
  cases x <;> cases y <;> decide

-- Lift the comparison through a concrete §46B licensing event. Agreement on
-- nominal dates is required. Later review under c.30A is a separate step.
def liveCitation (ordinaryAdvertising compensatoryFee domestic firmDirect
    regularLicense validSpecial actuallyCited : Bool) :=
  ordinaryAdvertising && employmentAgent compensatoryFee false domestic firmDirect false &&
    !regularLicense && !validSpecial && actuallyCited
def twoResults (active acceptedBoth : Bool) (afterReceipt : Nat) :=
  let g := active && acceptedBoth
  (decide (statuteAppeal g afterReceipt),decide (requestHearing g (flatWeeks afterReceipt)))
--@ 34340 34341 34357 35290 13884 13885 13887 13889 | 仅雇主付费介绍家政的企业无证刊广告，确收民事罚单后第十四日双送，一条时限失败一条通过；若去掉家政或未发罚单，两入口同时消失 | 报酬由客户付、非直接雇工或纯电子信息业务，无演出证，无其他独立违法，周一电子送达，周一至周五工作且无假日。未发及无依据均指本路径不启动
theorem actualRoute :
    twoResults (liveCitation true true true false false false true) true 14 = (false,true) ∧
    twoResults (liveCitation true true false false false false true) true 14 = (false,false) ∧
    twoResults (liveCitation true true true false false false false) true 14 = (false,false) ∧
    twoResults (liveCitation true true true false false false true) true 10 = (true,true) := by decide

-- Distinguish the effect of deeming an appeal to be a separate remedy.
def sharedChallenge (sameStep : Bool) (d : Nat) :=
  if sameStep then appealBoth true d (flatWeeks d)
  else decide (requestHearing true (flatWeeks d))
--@ 34357 35290 13887 | 只有在两程序须并行满足而非独立保留听证入口时，才会因十日线改变单一听证请求判定，差域为第十一日至第十五工作日内 | 比较解释选择。周一电邮收件，营业日提交，合格双送；不把差异自动认作剥夺上诉权
theorem procedureSensitivity (d : Nat) (work : d%7 ≤ 4) :
    sharedChallenge true d ≠ sharedChallenge false d ↔
      10 < d ∧ flatWeeks d ≤ 15 := by
  simp [sharedChallenge,appealBoth,statuteAppeal,requestHearing,flatWeeks]
  omega

-- Wage notices, pay, work interruptions and loss of employment.
def slip (covered newEmployee firstPay newDeduction : Bool) :=
  (covered,covered && ((newEmployee && firstPay) || newDeduction))
def unionFeeBar (union condition memberSchedule : Bool) := union && condition && !memberSchedule
--@ 35073 35074 | 工会代扣列明每次数额，既有职工首次新增时另须写明性质。通知完整也不能使规定外就业条件收费合法 | 限列明的按期工资扣缴与工会要求，按章程可向会员收费只排除该禁令，未判强制缴费一般合法性
theorem newDeduction :
    slip true false false false = (true,false) ∧ slip true false false true = (true,true) ∧
    slip true true true false = (true,true) ∧ unionFeeBar true true false ∧
    ¬unionFeeBar true true true := by decide

abbrev lostCover (withheld purchased maintained : Bool) :=
  withheld ∧ (¬purchased ∨ ¬maintained)
abbrev groupExit (terminated insured : Bool) (delay : Nat) :=
  terminated ∧ insured ∧ 10 < delay
--@ 35075 35109 | 已买后失效仍触发代扣保险分支；解雇时仍投保却逾十个工作日未通知终止日则独立触发 | 分别假定175章110团体保单及适格团保，理赔成本与扣款返还可组合非当然均给，保险终止日不必就是解雇日
theorem groupPolicy :
    lostCover true true false ∧ ¬groupExit false true 11 ∧
    ¬lostCover true true true ∧ groupExit true true 11 ∧ ¬groupExit true true 10 := by decide

def reserved (d1 d2 costs1 costs2 : Nat) := d1+d2-(costs1+costs2)
--@ 35107 | 同一保单持有人两保单合算后专归投保人群的盈余小于逐份截断相加，当且仅当正负余额分居两份 | 股息或降价已发生，支出为合格雇主等来源金额含管理开支，计算用途金额不推单人现金分配
theorem aggregatePlans (a b x y : Nat) :
    reserved a b x y < (a-x)+(b-y) ↔ (x < a ∧ b < y) ∨ (a < x ∧ y < b) := by
  unfold reserved
  omega

abbrev payLate (head paidAt close : Nat) (working : Bool) :=
  100 ≤ head ∧ working ∧ close ≤ paidAt
abbrev lateCut (minutes hourly cents : Nat) := minutes * hourly < 60 * cents
--@ 35076 35077 | 在岗百人制造业到常规收工一刻才发薪已非收工前；迟到扣款独立比较所失比例 | 到期工资当天支付，时薪美分，迟到以分钟计。只测比例上限不许推出扣款授权，限法条明列行业
theorem paydayBoundary :
    payLate 100 1020 1020 true ∧ ¬payLate 99 1020 1020 true ∧
    ¬payLate 100 1019 1020 true ∧ ¬lateCut 15 2000 500 ∧ lateCut 15 2000 501 := by decide

def processFine (own shown agreed during : Bool) :=
  (own && shown && agreed,during)
--@ 35079 35080 | 织造瑕疵罚款的前条必要门槛即便全部通过，后条在且仅在瑕疵发生于织造过程时仍禁止 | 首条仅必要条件，非明示授权。相同织造雇员与同一瑕疵，未推质量分级均属罚款
theorem weavingNecessary (own shown agreed during : Bool) :
    (processFine own shown agreed during = (true,true)) ↔ own ∧ shown ∧ agreed ∧ during := by
  cases own <;> cases shown <;> cases agreed <;> cases during <;> decide

abbrev ticketViolation (cotton paidByPiece ticket : Bool) := cotton ∧ paidByPiece ∧ ¬ticket
abbrev possibleFine (prior : Bool) (fine : Nat) :=
  if prior then 50 ≤ fine ∧ fine ≤ 100 else 25 ≤ fine ∧ fine ≤ 50
--@ 35081 35083 | 棉纺按件织工每轴票据遗漏的初再犯罚额交集只有五十美元 | 限155首句和157，假定同轴未供票、无其他处罚，后段三日票期限不移到每轴要求
theorem overlapFine (f : Nat) :
    ticketViolation true true false ∧
    ((possibleFine true f ∧ possibleFine false f) ↔ f=50) := by
  refine ⟨by decide,?_⟩
  simp [possibleFine]
  omega

abbrev lengthOver (target upper : Nat) := 103*target < 100*upper
abbrev noDefense (target upper : Nat) (causedByWeaver : Bool) :=
  lengthOver target upper ∧ ¬causedByWeaver
abbrev pickClock (pieceRate gang listedWeave : Bool) := pieceRate ∧ ¬gang ∧ ¬listedWeave
--@ 35082 35083 | 规定长度超百分之三与参与造成的抗辩分离，纺织间并机免计数器仍不免干扰检查责任 | 同单位非零，包括织工部分致差的充分抗辩，按件织机，列举造物例外。157在此限干扰156检查，非把157罚额移给156本身
theorem loomInspection :
    ¬lengthOver 100 103 ∧ lengthOver 100 104 ∧ noDefense 100 104 false ∧ ¬noDefense 100 104 true ∧
    pickClock true false false ∧ ¬pickClock true true false ∧
    possibleFine true 100 ∧ ¬possibleFine false 100 := by decide

abbrev piecePay (ticket finish payroll postDelay : Nat) (approved : Bool) :=
  (ticket < finish ∧ ticket < payroll) ∨ postDelay ≤ 48 ∨ approved = true
--@ 35084 35081 | 一般计件事后48小时张榜分支可通过，不能凭此满足棉纺织工逐轴票据 | 同为按件，票在开工后且指定作业有正时长，payroll为下次核算日始点，张榜载全金额，另有核准方法独立
theorem pieceRoutes :
    piecePay 20 18 21 48 false ∧ ¬piecePay 20 18 21 49 false ∧
    ¬piecePay 16 18 16 49 false ∧ ticketViolation true true false := by decide

def millTime (noExit heldRoom regularPay : Bool) := (noExit,heldRoom && !regularPay)
--@ 35085 35077 | 拒绝离厂的修机停工时段不属迟到扣薪分钟，已按正常率给补班费也不消去原时段禁扣 | 计日或计时制造机械工，第二坐标仅指强制补时限制。例中另迟到六分、时薪十美元
theorem brokenMachine :
    millTime true true true = (true,false) ∧ millTime true true false = (true,true) ∧
    ¬lateCut 6 1000 100 ∧ lateCut 6 1000 101 := by decide

def trialBar (listed condition unpaid : Bool) := listed && condition && unpaid
def medicalRefund (requiredOrRequested designated condition : Bool) :=
  requiredOrRequested && designated && condition
--@ 35086 35089 | 就业前被允许无偿试工与应雇主要求由指定医师体检分开判断，已给试工报酬不免体检报销 | 试工为列明场所且获职条件；体检亦可为留任条件，报销仅相应要求发生的医疗费用
theorem candidateCosts :
    trialBar true true true ∧ ¬trialBar true true false ∧
    medicalRefund true true true ∧ ¬medicalRefund true false true := by decide

def mirrorLoss (manufacturing wageForfeit similarNotice : Bool) (amount : Nat) :=
  if manufacturing && wageForfeit && !similarNotice then amount else 0
--@ 35087 | 离职通知附工资没收时，制造雇主未同等预告解雇触发相同没收，已通知则不触发 | 确为解雇，金额指同等损失，不评价原工资没收条款可执行性
theorem reciprocalNotice (n : Nat) :
    mirrorLoss true true false n = n ∧ mirrorLoss true true true n = 0 ∧
    mirrorLoss true false false n = 0 := by simp [mirrorLoss]

abbrev pollHours (listed entitled request : Bool) (opened nowAt : Nat) :=
  listed ∧ entitled ∧ request ∧ opened ≤ nowAt ∧ nowAt < opened+120
--@ 35102 | 投票开放后首两小时的禁用工条件在第一百二十分钟边界停止，缺申请不走该款 | 本人有投票权的选区、工业机械或商贸场所，按开门瞬间含、终点不含解释；不推给薪
theorem earlyVote :
    pollHours true true true 420 539 ∧ ¬pollHours true true true 420 540 ∧
    ¬pollHours true true false 420 450 ∧ ¬pollHours false true true 420 450 := by decide

abbrev privateEstate (govt intestate cleared firstKin parentNoPrior : Bool) (days dollars : Nat) :=
  ¬govt ∧ intestate ∧ cleared ∧ (firstKin ∨ parentNoPrior) ∧ 30 ≤ days ∧ dollars ≤ 100
abbrev specialEstate (limitedUnit cleared monthPassed kin : Bool) (aggregate : Nat) :=
  limitedUnit ∧ cleared ∧ monthPassed ∧ kin ∧ aggregate ≤ 500
--@ 35103 35105 | 二月后已过一个月但不足三十日，两项小额遗产支付许可不同，公职排除和金额上限也不可合并 | 假定合格小型政治分区非县市镇、另一例非公职无遗嘱；配偶、无管理人书面要求及遗嘱认证实际通知，月界由历法给定
theorem shortMonth :
    specialEstate true true true true 500 ∧ ¬specialEstate true true true true 501 ∧
    ¬privateEstate false true true true false 29 100 ∧
    privateEstate false true true true false 30 100 ∧
    ¬privateEstate true true true true false 30 100 := by decide

abbrev revokeCredit (written filedCopy : Bool) (delay : Nat) := written ∧ filedCopy ∧ 30 ≤ delay
abbrev teachersRemit (localTreasurer teachersUnion : Bool) (delay : Nat) :=
  localTreasurer ∧ teachersUnion ∧ 14 < delay
--@ 35104 | 信用社扣缴授权提前三十日撤回且送副本与教师协会信用社十四日汇款为两条钟 | 合格地方财务官、扣款及担保均满足，前者为生效前通知，后者为已扣款汇缴，非普通银行或退休人员
theorem treasuryDays :
    revokeCredit true true 30 ∧ ¬revokeCredit true false 30 ∧
    ¬revokeCredit true true 29 ∧ ¬teachersRemit true true 14 ∧
    teachersRemit true true 15 := by decide

def posters (issued departmentRequires : Bool) := issued && departmentRequires
abbrev locationNotice (employees : Nat) (startsOrMoves : Bool) := 12 ≤ employees ∧ startsOrMoves
--@ 35110 35112 | 十二人企业迁址主动通知与部门要求张贴告示互不推出 | 限麻州合格场所，通知送职业服务部门并按劳工标准负责人规定格式；故意违反的处罚另核
theorem noticesSeparate :
    locationNotice 12 true ∧ ¬posters true false ∧
    ¬locationNotice 11 true ∧ posters true true := by decide

def preference (allCitizens : Bool) (proposal cheapest : Nat) :=
  allCitizens && decide (proposal ≤ cheapest)
--@ 35111 | 全体合伙人均为公民的公共工程优待不使更高报价必须获选 | 限同质可比且最低报价已知，谓词为优待不受高价保留影响，非中标判定，宪法联邦限制另审
theorem tenderNotAward :
    preference true 100 100 ∧ ¬preference false 100 100 ∧
    ¬preference true 101 100 := by decide

abbrev boundSuccessor (same excluded clause : Bool) (nowAt expires third : Nat) :=
  same ∧ ¬excluded ∧ clause ∧ nowAt < min expires third
--@ 35113 | 继受条款不越合同届满或原生效第三周年较早者，易主不重新起算 | 连续相同业务及设施，剔除接管破产、公营、NLRA或铁路劳工法等，时刻以界限后首个不受约束点给定，转让前披露另核
theorem successorEnd (t x y : Nat) :
    boundSuccessor true false true t x y ↔ t < x ∧ t < y := by
  simp [boundSuccessor]
  omega

abbrev fundCrime (missed willful : Bool) (daysClosed amount : Nat) :=
  missed ∧ willful ∧ 60 < daysClosed ∧ 100 ≤ amount ∧ amount ≤ 500
--@ 35117 | 集体协议列明基金欠缴一般违法与故意逾六十天的特别处罚分开 | 使用已过足六十日后的第61日见证，未裁具体到期瞬间及未到60日是否适用一般罚，联邦ERISA等另审
theorem fundDelay :
    fundCrime true true 61 100 ∧ ¬fundCrime true false 61 100 ∧
    ¬fundCrime true true 59 100 ∧ ¬fundCrime true true 61 99 ∧ ¬fundCrime true true 61 501 := by decide

def expectedClosing (possible equivalent : Bool) (notice : Nat) :=
  !possible || equivalent || decide (90 ≤ notice)
--@ 35118 | 有条件履行时不足九十天通知仍可能以等值给付满足政府期望，不应生成无条件九十日最低要求 | 获法定准公共融资且发生法定全或部分关厂，接受准则与善意尽力义务另存；只测期望分支
theorem noNoticeFloor :
    expectedClosing true true 30 ∧ ¬expectedClosing true false 89 ∧
    expectedClosing true false 90 ∧ expectedClosing false false 0 := by decide

abbrev control (owned voting underlying : Nat) (planOnly : Bool) :=
  ¬planOnly ∧ voting + underlying ≤ 2 * owned
abbrev transferGate (years weekly contract : Nat) (related enforcement : Bool) :=
  3 ≤ years ∧ contract ≤ 2 * weekly * years ∧ ¬related ∧ ¬enforcement
--@ 35119 | 股权分母计可转换证券对应投票股后50%界可能消失，员工福利计划单独取得排除 | 已查明合格转让主体及人数、受益持股份子给定不变，分母为正，非所有企业交易
theorem convertibleShare :
    control 50 100 0 false ∧ ¬control 50 100 1 false ∧
    control 51 100 2 false ∧ ¬control 51 100 2 true := by decide

--@ 35119 35120 | 满三年时，明示补偿恰等于法定额未落超过例外，多一元则落入；亲属或特定执行取得另挡 | 假定双方路径均适格、各自评估时点下周薪及完整工龄一致，其他要件均满足，不断言184未定义词必同183
theorem equalSeverance :
    transferGate 3 500 3000 false false ∧ ¬transferGate 3 500 3001 false false ∧
    ¬transferGate 2 500 0 false false ∧ ¬transferGate 3 500 0 true false ∧
    ¬transferGate 3 500 0 false true := by decide

abbrev preTransfer (termination transfer backYear fiveStake : Nat) :=
  max backYear fiveStake < termination ∧ termination < transfer
abbrev postContest (termination transfer contest forwardYear : Nat) :=
  contest < termination ∧ termination < min transfer forwardYear
--@ 35119 35120 | 争议会议后与控制转移前两窗口共同命中，恰在两个起点及百分之五取得日较晚者之后、转移和会后周年较早者之前 | 限排除各端点的时刻，转移前一年、会后一年用实际历法独立给定，不把会议当作控制转移
theorem sharedWindow (termination transfer back five contest forward : Nat) :
    (preTransfer termination transfer back five ∧ postContest termination transfer contest forward) ↔
      max contest (max back five) < termination ∧ termination < min transfer forward := by
  unfold preTransfer postContest
  omega

def totalSeverance (already due : Nat) := already + (due - already)
--@ 35119 35120 | 184已付冲抵183应付时总额为两者较大，超额不由本式推出返还 | 同一员工，原方已实付，受让方在冲抵前本应给付；分别评估各自基数与日期，未付的承诺不计作已付
theorem paidCredit (already due : Nat) :
    totalSeverance already due = max already due ∧
    (due - already = 0 ↔ due ≤ already) := by
  unfold totalSeverance
  omega

-- Labor standards, scope and procedure. No operational safety guidance.
def projectReview (building coveredWork material : Bool) := building && coveredWork && material
def permitViolation (reviewed commercialRemoval licensed : Bool) :=
  reviewed && commercialRemoval && !licensed
def potentialClosure (licensingFailure safetyFailure : Bool) := licensingFailure || safetyFailure
--@ 35283 35284 35288 | 公共建筑亦受监督，已触发监督但非所列业务不凭该款推无照，确有许可违规可独立进入停工裁量 | 工程及职业类别已定，限6B许可，不判其他许可；主管已认定时才有6E权限，不推自动关停
theorem inspectionScope :
    projectReview true true true ∧ ¬permitViolation true false false ∧
    permitViolation true true false ∧ potentialClosure true false ∧
    ¬potentialClosure false false := by decide

def trainingMandate (covered contractors instruction training : Bool) :=
  !(covered && contractors) || (instruction && training)
def safetyReport (department relevant adverse because : Bool) :=
  department && relevant && adverse && because
def medicalReport (recipient ownCare refund adverse because : Bool) :=
  recipient && ownCare && refund && adverse && because
--@ 35285 35286 35287 | 法规须涵盖培训，雇员就同事职业安全通知部门而受罚可触发6D，无需满足本人医疗导致雇主偿还基金 | 仅法定培训要求与两项反报复触发；6D半限向行政部门或医疗提供者通知路径，不涉基金直接申请的修饰语范围
theorem distinctComplaints :
    ¬trainingMandate true true true false ∧ safetyReport true true true true ∧
    ¬medicalReport true false false true true ∧ medicalReport true true true true true ∧
    ¬safetyReport false true true true := by decide

def generalFine (specific : Bool) (dollars : Nat) := !specific && decide (dollars ≤ 500)
abbrev standardsFine (dollars : Nat) := 500 ≤ dollars ∧ dollars ≤ 1500
--@ 35289 35115 35284 | 六B执照违规适用六F特别罚则时，五百元虽同时是一般上界和特别下界，一般补缺路径不能叠加 | 同一违反6B的单项行为，6F的牌照后果另由主管决定，非六F半民事罚单
theorem specificWins :
    standardsFine 500 ∧ ¬generalFine true 500 ∧ generalFine false 500 ∧
    standardsFine 1500 ∧ ¬standardsFine 499 := by decide

-- A necessary condition alone does not give permission.
abbrev fineCandidate (own shown agreed during : Bool) :=
  (processFine own shown agreed during).1 ∧ ¬ (processFine own shown agreed during).2
--@ 35079 35080 | 只有同一劳动者本人缺陷、先出示、约定数额且过程内瑕疵时，把153必要条件误读成充分条件才改变两款并用结果 | 同一罚款；不判断其他工资法是否对过程外瑕疵仍有禁止。区分资料错误的算法和真正规范冲突
theorem notPermission (own shown agreed during : Bool) :
    ((processFine own shown agreed during).1 ∧ ¬fineCandidate own shown agreed during) ↔
      own ∧ shown ∧ agreed ∧ during := by
  cases own <;> cases shown <;> cases agreed <;> cases during <;> decide

end MA.Labor51
#print axioms MA.Labor51.halfwayDefense
#print axioms MA.Labor51.sameViolation
#print axioms MA.Labor51.differentRequests
#print axioms MA.Labor51.privacyAndComplaint
#print axioms MA.Labor51.neitherHeadCount
#print axioms MA.Labor51.idlePayroll
#print axioms MA.Labor51.separateSanctions
#print axioms MA.Labor51.applicantBoundary
#print axioms MA.Labor51.twoSteps
#print axioms MA.Labor51.groupedPostings
#print axioms MA.Labor51.impossibleFile
#print axioms MA.Labor51.splitFile
#print axioms MA.Labor51.thirdReview
#print axioms MA.Labor51.applicationStages
#print axioms MA.Labor51.prospectiveClaim
#print axioms MA.Labor51.exhaustionOnly
#print axioms MA.Labor51.twoNotices
#print axioms MA.Labor51.elderClock
#print axioms MA.Labor51.holidayPair
#print axioms MA.Labor51.responder
#print axioms MA.Labor51.contractClauses
#print axioms MA.Labor51.crimeRecipient
#print axioms MA.Labor51.recoveryRank
#print axioms MA.Labor51.noFee
#print axioms MA.Labor51.careThreshold
#print axioms MA.Labor51.pcaReentry
#print axioms MA.Labor51.nannyShare
#print axioms MA.Labor51.restVsWriting
#print axioms MA.Labor51.sleepBoundary
#print axioms MA.Labor51.disputedTime
#print axioms MA.Labor51.earlyAssent
#print axioms MA.Labor51.strongerBenefit
#print axioms MA.Labor51.roomBoundary
#print axioms MA.Labor51.bringFood
#print axioms MA.Labor51.studentMeeting
#print axioms MA.Labor51.uniformPath
#print axioms MA.Labor51.sickOverlap
#print axioms MA.Labor51.differentBases
#print axioms MA.Labor51.outreachDistinct
#print axioms MA.Labor51.agencySplit
#print axioms MA.Labor51.modelAgency
#print axioms MA.Labor51.postBox
#print axioms MA.Labor51.directorExperience
#print axioms MA.Labor51.newOffice
#print axioms MA.Labor51.annualRenewal
#print axioms MA.Labor51.absentLicensee
#print axioms MA.Labor51.appealExtension
#print axioms MA.Labor51.phoneFork
#print axioms MA.Labor51.noNewForm
#print axioms MA.Labor51.referralNoOrder
#print axioms MA.Labor51.homeward
#print axioms MA.Labor51.clientFee
#print axioms MA.Labor51.feeHeadroom
#print axioms MA.Labor51.noStart
#print axioms MA.Labor51.combinedExcess
#print axioms MA.Labor51.transportCap
#print axioms MA.Labor51.signatureNotEnough
#print axioms MA.Labor51.noPosition
#print axioms MA.Labor51.differentOrigins
#print axioms MA.Labor51.availableNotPosted
#print axioms MA.Labor51.deskAndBar
#print axioms MA.Labor51.directoryNotFiles
#print axioms MA.Labor51.notAllAgency
#print axioms MA.Labor51.warningOptional
#print axioms MA.Labor51.competingAppeals
#print axioms MA.Labor51.weekdayFork
#print axioms MA.Labor51.combinedLimit
#print axioms MA.Labor51.certifiedLag
#print axioms MA.Labor51.twoHistories
#print axioms MA.Labor51.penaltyFork
#print axioms MA.Labor51.independentRemainders
#print axioms MA.Labor51.actualRoute
#print axioms MA.Labor51.procedureSensitivity
#print axioms MA.Labor51.newDeduction
#print axioms MA.Labor51.groupPolicy
#print axioms MA.Labor51.aggregatePlans
#print axioms MA.Labor51.paydayBoundary
#print axioms MA.Labor51.weavingNecessary
#print axioms MA.Labor51.overlapFine
#print axioms MA.Labor51.loomInspection
#print axioms MA.Labor51.pieceRoutes
#print axioms MA.Labor51.brokenMachine
#print axioms MA.Labor51.candidateCosts
#print axioms MA.Labor51.reciprocalNotice
#print axioms MA.Labor51.earlyVote
#print axioms MA.Labor51.shortMonth
#print axioms MA.Labor51.treasuryDays
#print axioms MA.Labor51.noticesSeparate
#print axioms MA.Labor51.tenderNotAward
#print axioms MA.Labor51.successorEnd
#print axioms MA.Labor51.fundDelay
#print axioms MA.Labor51.noNoticeFloor
#print axioms MA.Labor51.convertibleShare
#print axioms MA.Labor51.equalSeverance
#print axioms MA.Labor51.sharedWindow
#print axioms MA.Labor51.paidCredit
#print axioms MA.Labor51.inspectionScope
#print axioms MA.Labor51.distinctComplaints
#print axioms MA.Labor51.specificWins
#print axioms MA.Labor51.notPermission
