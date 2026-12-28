import Std
namespace MA.Care51.Care
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section36A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section36C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter123B/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleII/Chapter190B/Section3-1201
-- https://www.mass.gov/regulations/104-CMR-2700-licensing-and-operational-standards-for-mental-health-facilities

/- All examples are abstract statutory tests. Time counts are supplied after
the appropriate rule for each clock. They are not interchangeable raw hours. -/
def eligibilityStandards (inpatient community definition : Bool) :=
  inpatient && community && definition
def isolated (travel transport : Bool) := travel && transport
--@ 33494 | 在拨款与程序等条件满足时，自选分类制定不同程序并不能弥补遗漏法定照护类别或精神疾病类别定义 | 仅核住院、列举社区服务与类别定义三项。排除其他法定要件缺失，按正确分组核community
theorem standardMissing (i c d : Bool) :
    ¬eligibilityStandards i c d ↔ ¬i ∨ ¬c ∨ ¬d := by
  cases i <;> cases c <;> cases d <;> decide
--@ 33506 | 对地理隔离社区服务合同，误将旅程因素和交通因素合并为可互替时，仅漏查其中之一的文本被放行 | 限正在颁布相应合同规章，分列两方面，其他附加因素另核
theorem additionalFactors (travel transport : Bool) :
    ((travel ∨ transport) ∧ ¬isolated travel transport) ↔ travel ≠ transport := by
  cases travel <;> cases transport <;> decide

def noticeReview (guardian objects : Bool) := (guardian, !guardian && !objects)
def assetCare (inpatient guardian conservator : Bool) :=
  inpatient && !guardian && !conservator
def propertyAlert (beyondSix unrepresented grounds : Bool) :=
  beyondSix && unrepresented && grounds
--@ 33518 33501 | 满六个月前已有复查中资产核算要求，另通知最近健在亲属建议指定代理者须超过六个月且有理由认为不能管理财产 | 未有监护或财产管理人，时间为连续部门内住院或居住期间；恰满六个月不算超过
theorem monthsSix :
    assetCare true false false = true ∧ propertyAlert false true true = false ∧
    propertyAlert true true true = true ∧ propertyAlert true false true = false := by decide
--@ 33518 33501 | 患者明知反对可阻却无监护人时的例行复查亲属通知，独立财产通知条款没有同样明文 | 只比较明列要件；限入院后复查，本人仍收通知，未排除其他保密法影响，监护人不同于财产管理人
theorem relativePrivacy :
    noticeReview false true = (false,false) ∧ propertyAlert true true true = true ∧
    noticeReview true true = (true,false) ∧ noticeReview false false = (false,true) := by decide
def furtherCare (ordered chooses discharged petition : Bool) (days : Nat) :=
  ordered || chooses || ((discharged || petition) && days ≤ 14)
--@ 33518 | 经复查仍需继续照护的非法院收治者不选择住院时，通知后十四日内出院或申请，二者择一 | 已告知事实与离开权，days 为相应行动日，不套入无需住院者的出院或社区假规则，不延长其他更短限制
theorem furtherWindow :
    furtherCare false false false true 14 = true ∧ furtherCare false false true false 14 = true ∧
    furtherCare false false false false 10 = false ∧ furtherCare false false true false 15 = false := by decide

def healthApplicant (qualified exam emergency refused impossible grounds : Bool) :=
  qualified && grounds && (exam || (emergency && refused && impossible))
def policeApplication (emergency noClinician grounds : Bool) :=
  emergency && noClinician && grounds
def protectedAct (listed covered lawful : Bool) := listed && covered && lawful
--@ 33485 33497 | 合格人员免先检查申请须紧急且拒绝致不能检查，警方另须紧急与列举专业人员不可用；列名不等于豁免已成立 | §12(a)各支均预设法定精神疾病严重伤害判断，限§22民事损害豁免；不判断实际医疗必要性或程序外责任
theorem unavailable :
    healthApplicant true false true false true true = false ∧
    healthApplicant true false true true true true = true ∧
    policeApplication true false true = false ∧ policeApplication true true true = true ∧
    protectedAct true true false = false := by decide
def threshold12 (opportunity rights period : Bool) := opportunity && rights && period
def path12 (designatedApp examinerQualified immediateExam confirms : Bool) :=
  designatedApp || (examinerQualified && immediateExam && confirms)
def canAdmit12 (route offer rights period : Bool) :=
  route && threshold12 offer rights period
--@ 33485 | 即时接收与到院后检查两支均不能跳过自愿申请机会、权利或三日期限告知 | 限§12(b)(c)人员及检查资格已依法判别，必要条件测试，并非充分授权。排除司法入院
theorem noBypass (offer rights period : Bool) :
    (¬canAdmit12 (path12 true false false false) offer rights period ∧
      ¬canAdmit12 (path12 false true true true) offer rights period) ↔
    ¬offer ∨ ¬rights ∨ ¬period := by
  cases offer <;> cases rights <;> cases period <;> decide

def emergencyHearing (requestedDelay : Bool) (businessDays : Nat) :=
  requestedDelay || businessDays ≤ 1
def releaseAtEnd (petition voluntary : Bool) := !petition && !voluntary
--@ 33485 | 有滥用理由申请紧急听证且未申请延期时最迟下一工作日开庭，三日期末另须审查后续申请或自愿身份 | 限已收治者请求，业务日自向法院提出算，三日依规则6独立计算，petition限所长有效转入§§7和8申请，非重复申请重置
theorem clocks :
    emergencyHearing false 1 = true ∧ emergencyHearing false 2 = false ∧
    releaseAtEnd false false = true ∧ releaseAtEnd true false = false ∧
    releaseAtEnd false true = false := by decide
def bridgeEmergency (male strict violent consent : Bool) (days : Nat) :=
  male && strict && violent && consent && days ≤ 5
def returnRequired (timelyFiled : Bool) := !timelyFiled
def bridgeExit (timelyPetition : Bool) (transferDay : Nat) := timelyPetition || transferDay ≤ 30
--@ 33486 33487 | 紧急转入上限五日，期限内申请可阻却期末送回但不得免听证；解除严格保安且需继续照护的反向转院另有三十日 | 转入限男性住院者、有暴力紧急且法定认定及主管同意；反向自收到移转请求计算，续收申请也须在期内
theorem bridgeClock :
    bridgeEmergency true true true true 5 = true ∧ bridgeEmergency true true true true 6 = false ∧
    returnRequired false = true ∧ returnRequired true = false ∧
    bridgeExit false 31 = false ∧ bridgeExit false 30 = true ∧ bridgeExit true 31 = true := by decide

def criminalExam (complaint indictment doubts : Bool) := (complaint || indictment) && doubts
def witnessExam (asked assigned : Bool) := asked && assigned
--@ 33488 33493 | 一般证人受指派后的检查义务不以起诉为前提，被告能力或责任检查令另取正式指控和疑问 | 法官请求且部门指派合格人员，限§15(a)与§19各自授权，前者不限制后者适用范围
theorem witnessDifferent :
    witnessExam true true = true ∧ witnessExam true false = false ∧
    criminalExam false false true = false ∧ criminalExam true false true = true := by decide
def observed (days : Nat) (timelyWritten granted : Bool) :=
  days ≤ 20 || (timelyWritten && granted && days ≤ 40)
def observationBounds (before later : Nat) :=
  later ≤ 40 ∧ before + later ≤ 50
--@ 33488 33489 | 被告先观察四十日必须具及时书面申请和法院延长；其后§16(a)名义四十日与合计五十日相交最多剩十日 | 限§15(b)普通观察与§16(a)后续观察，排除持续治疗请求，不把上限当必须住满或法院必准缩期
theorem combinedDuration (n : Nat) :
    observed 40 true true = true ∧ observed 21 true false = false ∧
    observed 41 true true = false ∧ (observationBounds 40 n ↔ n ≤ 10) := by
  simp [observed,observationBounds]; omega
--@ 33489 33488 | 后段按整四十日读取时，先期观察不超过十日恰为完整后段能满足合计限制的必要充分条件 | 比较完整时长与合计上界，不把先期超过十日解释成自动批准短期
theorem fortyDays (prior : Nat) : observationBounds prior 40 ↔ prior ≤ 10 := by
  unfold observationBounds; omega
def untried (observing found dismissedAfter : Bool) (daysAfter : Nat) :=
  (observing || (found && daysAfter ≤ 60),found || dismissedAfter)
--@ 33489 33488 | 未审被告尚在涉嫌无受审能力观察中可先申请，但尚无认定且无收治后撤诉时不能据此听取收治申请 | 第一位为§16(b)涉嫌无受审能力时机或认定后窗口，第二位为另列听取门槛，非已判无罪者
theorem fileFirst :
    untried true false false 0 = (true,false) ∧ untried false true false 60 = (true,true) ∧
    untried false true false 61 = (false,true) := by decide
def regained (clinical courtFinds requests agrees : Bool) :=
  (clinical,courtFinds,courtFinds && requests && agrees)
--@ 33490 | 主管认定恢复触发通知，不能替代法院认定，法院确认恢复后原收治须终止而另行住院须申请且获同意 | 限原已认定无受审能力、指控仍待审，列出通知、解除、可裁量另行命令三坐标
theorem trialStatus :
    regained true false true true = (true,false,false) ∧
    regained true true true true = (true,true,true) ∧
    regained true true true false = (true,true,false) := by decide
def ordinaryStay (foundIncompetent currentlyCompetent dismissed : Bool) :=
  foundIncompetent && !currentlyCompetent && !dismissed
def merits (otherDefense granted insufficient : Bool) := otherDefense && granted && insufficient
--@ 33488 33490 | 通常审判暂缓不排除非精神失常抗辩获准的非陪审实体审查；经听取发现证据不足时须解除刑事羁押 | 未撤诉仍无受审能力。假定当事人申请并完成要求的证据程序，暂缓为实体审查前状态，不推民事收治一并解除
theorem meritsWhileStayed (otherDefense granted noEvidence : Bool) :
    (ordinaryStay true false false ∧ merits otherDefense granted noEvidence) ↔
      otherDefense ∧ granted ∧ noEvidence := by
  cases otherDefense <;> cases granted <;> cases noEvidence <;> decide

def watchNotice (hours : Nat) := 48 ≤ hours && (hours-48)%24 == 0
def watchTransfer (hours : Nat) (seriousRisk : Bool) := 72 ≤ hours || seriousRisk
def staffFiling (requested : Bool) (lag : Nat) := !requested || lag ≤ 12
--@ 33491 | 连续观察满四十八小时先告知，立即口头要求代申请则第六十小时可已到期，即使无另项严重风险时转移仍未达七十二小时分支 | 限§18(a½)连续状态且请求即受理，申请不等于获准，机构及议决均独立
theorem watchAtSixty :
    watchNotice 48 = true ∧ watchNotice 60 = false ∧ watchNotice 72 = true ∧
    staffFiling true 12 = true ∧ staffFiling true 13 = false ∧
    watchTransfer 60 false = false ∧ watchTransfer 60 true = true ∧ watchTransfer 72 false = true := by decide
def bridgeTransfer (male bedDelay unsuitable danger : Bool) :=
  (male && bedDelay) || (unsuitable && danger)
--@ 33491 33486 | §18观察转移第二项严格保安条件并未复写第一项男性前提，若跨项扩展则改变筛查 | 仅比较文法局部与全局读法，第13节紧急转入另限男性；机构入所条件与其他法源另核，不据此建议转移
theorem qualifierReach :
    bridgeTransfer false true true true = true ∧ bridgeTransfer false true false true = false ∧
    bridgeEmergency false true true true 1 = false := by decide

/- G.L. c.123, §16(e), read with 104 CMR 27.09(8).
Assume an extant and valid order, the same director and superintendent,
the same committing court and written notices to both proper recipients.
No flag here by itself asserts entitlement to discharge. -/
def dueProcess (necessary tailored noLesser hearing clear concurrentFindings : Bool) :=
  necessary && tailored && noLesser && hearing && clear && concurrentFindings
def subjectE (initiallyIncompetent dismissed : Bool) := !(initiallyIncompetent && dismissed)
--@ 33489 1504 | 无受审能力认定后原收治者撤诉排除(e)，其他案件初设行动限制仍有严格正当程序门槛 | 新限制取F.A.要求的迫切政府利益、严格限缩、无较轻替代、同期理由、清楚且令人信服的证据与适当听审，未仅凭收治授权；豁免不等于原收治消灭
theorem safeguards :
    subjectE true true = false ∧ subjectE false true = true ∧
    dueProcess true true true true true false = false ∧
    dueProcess true true true true false true = false ∧
    dueProcess true true false true true true = false ∧ dueProcess true true true true true true = true := by decide
def silence (courtElapsed prosecutorElapsed : Nat) (courtObject prosecutorObject : Bool) :=
  14 < courtElapsed && 14 < prosecutorElapsed && !courtObject && !prosecutorObject
def statute16 (silenceTrigger express implied removed : Bool) :=
  (removed = true → express = true ∨ (implied = true ∧ silenceTrigger = true)) ∧
  (silenceTrigger = true → removed = true)
def regulation16 (canChange removed modified : Bool) :=
  !removed && !modified || canChange
--@ 33489 1504 | 不同日收件时须等两方各自十四日窗口届满，任一按时书面反对排除无异议自动支路 | 日序14表示第14日尚未结束，15为完整届满后；法规未单列收件起点，按母法读，反对不裁决法院另行批准
theorem lastWindow :
    silence 15 14 false false = false ∧ silence 14 15 false false = false ∧
    silence 15 15 true false = false ∧ silence 15 15 false true = false ∧
    silence 15 15 false false = true := by decide
--@ 33489 | 第二句非经批准不得移除与第四句届满无异议须移除，同一二元选择无解恰在沉默触发且没有明批也不承认默批时 | 在有效限制及有权主体下，测试移除而非修改，输入已满足通知与身份前提，未主张沉默依法绝不能构成批准
theorem approvalGap (s e i : Bool) :
    (¬∃ r, statute16 s e i r) ↔ s = true ∧ e = false ∧ i = false := by
  cases s <;> cases e <;> cases i <;> simp [statute16]
--@ 33489 1504 | 把届满无异议按默示批准处理时移除可满足两句与法规，法规的可移除并不赋予拒绝法定义务的豁免 | 未裁决法源位阶，仅展示许可与积极义务的相容方案，未套用于受审批权争议的修改
theorem silenceCure :
    statute16 true false true true ∧ ¬statute16 true false true false ∧
    regulation16 true true false = true ∧ regulation16 true false false = true := by
  simp [statute16,regulation16]
--@ 33489 1504 | 同一修改提议后只有部分放松时，法规可修改测试通过，而若成文法第四句一律要求完全移除则不满足 | 固定期间均沉默，未决问题为移除是否只及拟删除部分；非正式不反对与书面反对分开
theorem modification :
    regulation16 true false true = true ∧ ¬statute16 true false true false := by
  simp [regulation16,statute16]
def lawHold (inScope periodRunning : Bool) := inScope && periodRunning
def regHold (inScope periodRunning writtenDeclination : Bool) :=
  lawHold inScope periodRunning && !writtenDeclination
--@ 33489 1504 | 续期或出院通知后法条三十日留置与法规留置义务差异恰在本款适用、期间未满且检方书面明示不申请 | 仅查强制留置触发差；法规免此要求不构成必须即放，也未推定不续期书信等于已满三十日
theorem writtenResponse (s p w : Bool) :
    (lawHold s p = true ∧ regHold s p w = false) ↔ s = true ∧ p = true ∧ w = true := by
  cases s <;> cases p <;> cases w <;> decide


def communication (eligible head designated courtWritten daWritten : Bool) :=
  eligible && head && designated && courtWritten && daWritten
def regNotice (director courtWritten daWritten : Bool) :=
  director && courtWritten && daWritten
def timelySilence (eligible head designated cw dw : Bool)
    (courtDays daDays : Nat) (judgeObjection daObjection : Bool) :=
  communication eligible head designated cw dw &&
    silence courtDays daDays judgeObjection daObjection
--@ 33482 1497 33489 1504 | 法规认可的院方代表不当然就是母法的机构负责人，两套通知资格的差域在代理人并非机构首长时出现 | 限已书面通知两方，规章允许被指定的代理人。仅按各自明文测试，未否定另有依法授权或代理效力
theorem delegatedSigner (head designee : Bool) :
    (regNotice designee true true ∧ ¬communication true head designee true true)
      ↔ designee ∧ ¬head := by
  cases head <;> cases designee <;> decide

--@ 33489 1504 | 无异议期间按两个实际收件日分别届满，联动触发从较晚日再过完整十四日后才具备 | 法院和检方均未书面反对，两项通知均已合法送达。第14日结束后视为届满，日序14未过完，排除休假顺延和时刻争议
theorem laterReceipt (today courtReceipt daReceipt : Nat) :
    timelySilence true true true true true (today-courtReceipt) (today-daReceipt)
      false false ↔ max courtReceipt daReceipt + 14 < today := by
  simp [timelySilence, communication, silence]
  omega

--@ 33489 1504 1497 33482 | 法院第0日收件、检方第2日收件，两方沉默时第16日尚可维持，第17日若坚持明示批准才可移除就无解 | 机构首长兼主任，通知已送达，无撤诉豁免，命令本身合法有效。对照按沉默视为批准及检方按时书面反对的结果
theorem concreteSilence :
    let prior := timelySilence true true true true true 16 14 false false
    let after := timelySilence true true true true true 17 15 false false
    let opposed := timelySilence true true true true true 17 15 false true
    statute16 prior false false false ∧
    (¬∃ r, statute16 after false false r) ∧
    statute16 after false true true ∧ regulation16 after true false ∧
    statute16 opposed false false false := by
  simp [timelySilence,communication,silence,statute16,regulation16]

--@ 33489 1504 | 对无异议即认可默示批准的解释，任何沉默状态都有同时满足母法和规章的移除或维持选择 | 假设实际申请完全移除，接受沉默视为批准，没有额外明示批准或其他命令；未反推法院必须采用此解释
theorem consistentConstruction (trigger : Bool) :
    ∃ r, statute16 trigger false true r ∧ regulation16 trigger r false := by
  exact ⟨trigger, by cases trigger <;> simp [statute16,regulation16]⟩

--@ 33489 1504 | 检方在三十日内书面放弃续收时，按母法继续留置并不违反规章对留置义务的豁免 | 单取两项强制留置规范，排除司法命令、另有放人义务或收治授权已失效，留置权限另审
theorem stayCompatible (scope period written : Bool) :
    ∃ retained : Bool, retained = lawHold scope period ∧ (lawHold scope period → retained = true) ∧
      (regHold scope period written → retained = true) := by
  exact ⟨lawHold scope period, rfl, fun h => h, fun h => (Bool.and_eq_true _ _ |>.mp h).1⟩

def coveredFacility (licensed contracted operated exceptionApplies : Bool) :=
  (licensed || contracted || operated) && !exceptionApplies
def separateBasis (onlyExclusion independentDisorder : Bool) :=
  !onlyExclusion && independentDisorder
def specialty (qualifies certified preference : Bool) := qualifies && certified && preference
--@ 1496 1497 1500 33494 | 属部门范围机构仅有列外发育障碍不能作非自愿收治的精神疾病根据，共病并非当然否定独立适格；专类优先另需认证 | 限§27.05(1)(3)且已核医学标准、非§27.18情形、III至VII类，既往身份不必然要求特殊服务，未推断必须接收
theorem coOccurrence :
    coveredFacility false true false false = true ∧ coveredFacility true true true true = false ∧
    separateBasis true false = false ∧ separateBasis false true = true ∧
    specialty true false true = false := by decide
def selfApply (age : Nat) (needs suitable capable desires written : Bool) :=
  16 ≤ age && needs && suitable && capable && desires && written
def bothOffered (age : Nat) (patient representative : Bool) :=
  if age = 16 ∨ age = 17 then patient && representative else patient || representative
--@ 33483 33485 1500 1501 1502 | 十六、十七岁本人可达自愿申请最低年龄；§12入院前仅让代表申请不够，须同时给本人机会 | 有合法代表、其他自愿申请条件和能力已核；成年分支或未满十六岁不得仅据or推断代理资格，律师咨询机会与表格等§10要求已核
theorem adolescent :
    selfApply 15 true true true true true = false ∧ selfApply 16 true true true true true = true ∧
    bothOffered 16 false true = false ∧ bothOffered 17 true false = false ∧
    bothOffered 17 true true = true := by decide

--@ 33483 33485 1502 | 对16和17岁同时有本人及法定代表资格者，两个申请机会若只审其一，差异恰为只告知一方 | 比较§12(c)择一最低读法与规章双重机会，告知仅指给予申请机会，未主张两方必须共同签字
theorem offerDifference (age : Nat) (ha : age = 16 ∨ age = 17) (patient guardian : Bool) :
    ((patient ∨ guardian) ∧ ¬bothOffered age patient guardian) ↔ patient ≠ guardian := by
  simp only [bothOffered, if_pos ha]
  cases patient <;> cases guardian <;> decide

def retraction (written capacity intent : Bool) := written && capacity && intent
def threeDays (conditionalStatus written elapsed timelyPetition : Bool) :=
  if conditionalStatus then written && elapsed && !timelyPetition else true
--@ 33484 1501 1504 | 满十六岁后即使原由代理人申请，退出权随本人入院身份区分，普通自愿不要求三日；条件自愿撤回离开通知须书面且有能力 | 请求者现已16或17岁、实际依规定请求离开，written仅指三日专门书面通知，普通通知和时间要求已遵守，条件自愿限已要求三日通知者；印制专表非撤回必要条件，不评估其他留置理由
theorem attainingSixteen :
    threeDays false false false false = true ∧ threeDays true true false false = false ∧
    threeDays true true true true = false ∧ threeDays true true true false = true ∧
    retraction false true true = false ∧ retraction true false true = false := by decide
def reception (elsewhere asSoon : Bool) (minutes : Nat) :=
  if elsewhere then asSoon else decide (minutes ≤ 120)
def teleReview (protocol visual verbal onsite asap : Bool) (calendarGap : Nat) :=
  protocol && visual && verbal && onsite && asap && calendarGap ≤ 1
--@ 33485 1502 1497 | 无院前指定检查时通常两小时内到院检查，合规远程入院后的复查按次日历日，不能改成下一营业日 | 到院主管另处应急需结束后尽快，远程复查限列举身份；日历日与法院听证营业日分开
theorem weekend :
    reception false true 121 = false ∧ reception false false 120 = true ∧
    reception true true 130 = true ∧ teleReview true true true true true 3 = false ∧
    emergencyHearing false 1 = true ∧ teleReview true true true true true 1 = true := by decide
def timelyChange (applied accepted petition : Bool) := applied && accepted || petition
--@ 33485 1504 | 法定三日期满前只递自愿申请未获接受且无收治申请，不能单凭材料延长住院 | 三个输入均限期满前，限原§12入院，§27.09(7)(a)含条件自愿，未评估诉讼中特殊法院令
theorem pendingApplication :
    timelyChange true false false = false ∧ releaseAtEnd false false = true ∧
    timelyChange true true false = true ∧ timelyChange false false true = true := by decide

def rendition (warrant notified invokes opportunity pending : Bool) :=
  warrant && notified && (!invokes || opportunity) && !pending
def federalRoute (certificate criminalOrInsanity orderAfterHearing : Bool) :=
  certificate && (!criminalOrInsanity || orderAfterHearing)
--@ 33495 | 已依令逮捕且已告知、提供机会，实际人身保护令仍待裁判时，不得仅凭形式通知办理移交 | 正当外州请求，已要求并获得申请机会，其他法定手续及监护条件具备。仅核待决期间阻却
theorem petitionPending (pending : Bool) :
    ¬rendition true true true true pending ↔ pending := by
  cases pending <;> decide

--@ 33512 | 联邦接收床位和资格证明不能替代特定刑事身份下原收治机关的先行命令 | §34(c)限依定罪收押或仅因精神失常无罪者，原机关须有适当申请与听证。转后通知另办
theorem federalException (special order : Bool) :
    ¬federalRoute true special order ↔ special ∧ ¬order := by
  cases special <;> cases order <;> decide

def childExam (mainDelay substituteDelay : Nat) (mainUnavailable : Bool) :=
  (mainDelay ≤ 15 || (mainUnavailable && substituteDelay ≤ 15)) && mainDelay ≤ 60
--@ 33496 | 十五分钟内合格替代人员检查仅能救济首轮，原定人员仍限一小时 | 未成年人紧急约束自命令起分钟，首轮医师或合格高级执业护士不可用，非后续每小时复核
theorem substitute (s m : Nat) (hs : s ≤ 15) :
    childExam m s true = true ↔ m ≤ 60 := by simp [childExam,hs]

def seclusion (age total : Nat) (certified : Bool) :=
  age < 18 && certified && total ≤ 120 && (9 ≤ age || total ≤ 60)
def directorReview (total : Nat) := decide (60 < total)
--@ 33482 33496 1507 | 单一隔离无其他约束，合规时量且超过一小时触发两工作日审查当且仅当年龄9至17岁且61至120分钟 | 检查及特别认证已齐，非夜间回房，依§1隔离计入约束，连续24小时窗口，其他要件另审
theorem twoThresholds (a m : Nat) :
    (seclusion a m true = true ∧ directorReview m = true) ↔
    (9 ≤ a ∧ a < 18 ∧ 60 < m ∧ m ≤ 120) := by
  simp [seclusion,directorReview]
  omega

def notifyBoth (episodeMinutes count12 : Nat) (extendsPastSix : Bool) :=
  (300 < episodeMinutes && extendsPastSix) || 2 ≤ count12
def assessLong (episodeMinutes aggregate48 : Nat) (extendsPastTwelve : Bool) :=
  (660 < episodeMinutes && extendsPastTwelve) || 720 < aggregate48
--@ 1507 | 12小时两次触发双主管通知，48小时累计恰12小时不同于超过 | 仅(8)(g)6和7，机械约束或隔离，本次无预计延长，累计含别次
theorem recurring :
    notifyBoth 20 2 false = true ∧ assessLong 20 720 false = false ∧
    assessLong 20 721 false = true := by decide

def deposit (independent consent : Bool) := !independent || consent
def netTrust (price reimbursement : Nat) := price - reimbursement
--@ 33505 33502 | 获准销售的价款扣经准许的成本返还后，信托余额与返还守恒，已入账利息只增加余额 | 按§26(a)信托，返还不超过售价，金额美分。不推所有价款自动为独立资金
theorem sale (p c i : Nat) (h : c ≤ p) :
    netTrust p c + i + c = p + i := by
  unfold netTrust
  omega

--@ 33502 33482 33518 | 复查确认本人能管理的钱构成独立资金，只有本人同意才可依此由主管存入银行 | 复查和认定已完成，非指该钱须交存，限所列本州银行，其他条件已具
theorem independentMoney (consent : Bool) :
    (¬deposit true consent ∧ deposit false consent) ↔ ¬consent := by
  cases consent <;> decide

def immediateFund (n : Nat) := decide (n ≤ 5000)
def comptroller (n : Nat) := decide (n < 5000)
--@ 33502 | 五十美元恰是可即时上缴而不能走小额审计长申请路线的唯一金额 | 离院无主信托款，无应扣欠费，同额申请，另有遗嘱检验法院路线
theorem centsBoundary (n : Nat) :
    (immediateFund n = true ∧ comptroller n = false) ↔ n = 5000 := by
  simp [immediateFund,comptroller]
  omega

def estateNotice (cents : Nat) := decide (cents ≤ 500000)
def departmentPath (cents : Nat) (noticeExpired petitionFiled : Bool) :=
  estateNotice cents && noticeExpired && !petitionFiled
def urgentDA (controlled suspectedViolence suspectedUnnatural : Bool) :=
  controlled && (suspectedViolence || suspectedUnnatural)
--@ 33503 33504 | 死者既符合小额遗产条件又有可疑死因时，需要近亲与地区检察官两份通知，不能仅按金额发一份 | 限部门控制机构的已收治者，主管怀疑暴力或非自然原因，向检方立即通知并附信息。金额美分
theorem parallelNotice (cents : Nat) (violence unnatural : Bool) :
    (estateNotice cents ∧ urgentDA true violence unnatural) ↔
      cents ≤ 500000 ∧ (violence ∨ unnatural) := by
  simp [estateNotice,urgentDA]

abbrev legacyGates (cents noticeDay today : Nat) (filed : Bool) :=
  departmentPath cents (decide (noticeDay + 30 < today)) filed
abbrev affidavitGates (cents today : Nat) (filed : Bool) :=
  cents ≤ 2500000 ∧ 30 < today ∧ ¬filed
--@ 33503 40471 | 财产均为普通动产时，小额遗产条文明列的金额和时间门槛足以满足现行宣誓书对应门槛，反之不成立 | 死亡日记0，无车辆，州内住所、死亡时接受DMH服务、适格指定人和文书等条件给定。§27旧引第195章已废止，仅比门槛，不替换失效转引或推定有权管理
theorem probateProjection (value notice today : Nat) (filed : Bool) :
    (legacyGates value notice today filed → affidavitGates value today filed) ∧
    ((affidavitGates value today filed ∧ ¬legacyGates value notice today filed) ↔
      value ≤ 2500000 ∧ 30 < today ∧ ¬filed ∧ (500000 < value ∨ today ≤ notice+30)) := by
  cases filed <;> simp [legacyGates,departmentPath,estateNotice,affidavitGates] <;> omega

--@ 33503 40471 | 死后第五日通知近亲，四千美元普通动产在第31日满足死亡起算门槛，通知起算门槛至第36日方满足 | 两种期限均从次日算完整三十日且无在先申请；旧引文仅记必要条件，不作为现行授权
theorem separateEstateClocks :
    affidavitGates 400000 31 false ∧ ¬legacyGates 400000 5 31 false ∧
    legacyGates 400000 5 36 false ∧ ¬legacyGates 600000 5 36 false ∧
    affidavitGates 600000 36 false ∧ ¬affidavitGates 600000 36 true := by decide

def physicianFee (oneWayMiles : Nat) (alternate : Option Nat) :=
  alternate.getD (2500 + 20 * oneWayMiles)
--@ 33511 | 合格检查并出具报告后被要求到庭，两个单程费用分别累计 | 同案同医师，整数英里，美分，主管部门替代费率另计
theorem appearances (i j : Nat) :
    physicianFee i none + physicianFee j none = 5000 + 20*(i+j) ∧
    physicianFee i (some 2000) = 2000 := by
  simp [physicianFee]
  omega

def addictionOrder (hearingExpert disorder harmCaused designatedApproved : Bool) (duration : Nat) :=
  hearingExpert && disorder && harmCaused && designatedApproved && 0 < duration && duration ≤ 90
def secureCare (dphNone specificFinding separates : Bool) :=
  (dphNone || specificFinding) && separates
--@ 33513 | 通常治疗命令通过九十日上限不等于可混同收押，安全设施专门事实认定可替代无床证明 | 具资格书面申请、审查和律师等程序已具，安全设施获许可或批准，分开住宿及治疗
theorem secureException :
    addictionOrder true true true true 90 = true ∧ addictionOrder true true true true 91 = false ∧
    secureCare false true true = true ∧ secureCare true false false = false := by decide

def reviewDay (ongoing : Bool) (d : Nat) :=
  ongoing && (d == 30 || d == 45 || d == 60 || d == 75)
def specialAdmission (age : Nat) (ordered dphApproval fitsPopulation : Bool) :=
  18 ≤ age && ordered && dphApproval && fitsPopulation
--@ 33513 1513 | 成人专门设施的继续收治需逐个登记四个复查节点，终止后不再触发 | 限DMH专营治疗单位，命令有效期间，主管复核和病历记录，其他定期复核未排除
theorem fourReviews (d : Nat) :
    (reviewDay true d = true ↔ ∃ k : Nat, k ≤ 3 ∧ d = 30 + 15*k) ∧
    reviewDay false d = false ∧ specialAdmission 17 true true true = false := by
  refine ⟨?_, rfl,rfl⟩
  simp only [reviewDay, Bool.true_and, Bool.or_eq_true, beq_iff_eq, or_assoc]
  constructor
  · rintro (h|h|h|h)
    · exact ⟨0,by decide,h⟩
    · exact ⟨1,by decide,h⟩
    · exact ⟨2,by decide,h⟩
    · exact ⟨3,by decide,h⟩
  · rintro ⟨k,h,e⟩
    omega


--@ 1513 33513 | 主管部门营办专门单位的年龄若将18岁整与18岁以上混同，误排范围为超过18岁且其余条件齐全者 | 对照§27.18(3)与(6)(a)年龄要件，成年含18按目的条文，须有§35命令、公共卫生批准及匹配人群；这里只算筛查分歧
theorem ageAmbiguity (age : Nat) (ordered approved fits : Bool) :
    (specialAdmission age ordered approved fits ∧ age ≠ 18) ↔
      18 < age ∧ ordered ∧ approved ∧ fits := by
  cases ordered <;> cases approved <;> cases fits <;> simp [specialAdmission] <;> omega

def notifyCommitment (asked consent court petitioner : Bool) :=
  asked && court && (!consent || petitioner)
--@ 33513 | 提前释放或转院无同意仍须请求同意并及时通知法院，有同意再加通知申请人 | 限本段积极义务，非无同意即可披露，释放另须主管书面危险判断
theorem refusal :
    notifyCommitment true false true false = true ∧
    notifyCommitment false false true false = false ∧ notifyCommitment true true true false = false := by decide

def remoteInterpretation (unforeseeable particularFailure competent : Bool) :=
  (unforeseeable || particularFailure) && competent
def childInterpreter (exceptional suggestsFamily : Bool) := exceptional && !suggestsFamily
--@ 1512 1513 | 专门单位明确援引翻译服务，需求可预见仍可因个案无法供应改合格远程，例外不解除不得建议家属 | 住院、非英语、无适当双语人员，另有全天供应和告示义务
theorem interpretation :
    remoteInterpretation false true true = true ∧ remoteInterpretation false false true = false ∧
    childInterpreter true true = false := by decide

def discardRecord (termExpired notified : Bool) := termExpired && notified
def discardMedium (converted confidential : Bool) := converted && confidential
def presumptive (pastFifty facility relative research : Bool) :=
  pastFifty && facility && (relative || research)
--@ 33514 1511 1513 | 二十年保管期内纸本已转存且安全销毁的情形不因原介质销毁许可而可销毁病历 | §36取2025年11月25日起文本，保管起点为出院、死亡或最后服务所致结档，已备份完整，专门单位另受联邦限制
theorem differentClocks (converted confidential notified : Bool) :
    (discardMedium converted confidential ∧ ¬discardRecord false notified) ↔
      converted ∧ confidential := by
  simp [discardMedium,discardRecord]

--@ 33514 | 若将死亡超过五十年后的近亲属或学术研究请求误读成两者兼有，遗漏恰好只满足其一的请求者 | 2025年11月25日起§36限机构病历且仍存在，只比较最佳利益可反驳推定，存活者隐私和必要删节另审，非公开命令
theorem researchOrRelative (aged facility relative research : Bool) :
    (presumptive aged facility relative research ∧
      ¬(aged ∧ facility ∧ relative ∧ research)) ↔
    aged ∧ facility ∧ relative ≠ research := by
  cases aged <;> cases facility <;> cases relative <;> cases research <;> decide

def textualPresumption (revised aged facility relative research : Bool) :=
  revised && presumptive aged facility relative research
--@ 33514 | 保留相同事实对比修法前后本条明列推定，逝者病历仅因恰满五十年尚未进入新推定 | 假定记录仍在，按同一时点回放两个文本。旧法未明列此项推定不等于旧法禁止法院认定最佳利益
theorem presumptionBoundary :
    ¬textualPresumption false true true true false ∧
    ¬textualPresumption true false true true false ∧ textualPresumption true true true true false ∧
    presumptive true true false true ∧ ¬presumptive true false true true ∧
    ¬presumptive true true false false := by decide


-- Internal screening model only. A decision maker independently determines
-- whether the evidence rebuts a presumption and whether discretion is used.
def inInterest (independent presumption rebutted : Bool) :=
  independent || (presumption && !rebutted)
def screened (discretion independent presumption rebutted : Bool) :=
  discretion && inInterest independent presumption rebutted
--@ 33514 | 仅在近亲属或学术研究请求的裁量筛查中，新推定改变输出恰须适格请求、无独立最佳利益认定、未被反驳并选择许可 | 修法前仅移除该条新推定。取死亡时间及机构病历条件已具，隐私程序已另核，法院命令等其他入口排除。并非强制披露
theorem presumptionEffect (relative research prior rebutted allow : Bool) :
    (screened allow prior (textualPresumption true true true relative research) rebutted ≠
     screened allow prior (textualPresumption false true true relative research) rebutted) ↔
      (relative ∨ research) ∧ ¬prior ∧ ¬rebutted ∧ allow := by
  cases relative <;> cases research <;> cases prior <;> cases rebutted <;> cases allow <;> decide

--@ 33514 | 若独立最佳利益已成立、反证已成立或未选择许可，所有请求身份组合的该筛查结论均不变，且反之亦然 | 固定其他适用事实，令近亲属和学术研究两种身份从全部四种组合中取值，仅比较新推定加入与否，不是法条无效或实证结论
theorem noReformDifference (prior rebutted allow : Bool) :
    (∀ relative research,
      screened allow prior (textualPresumption true true true relative research) rebutted =
      screened allow prior (textualPresumption false true true relative research) rebutted) ↔
      prior ∨ rebutted ∨ ¬allow := by
  constructor
  · intro same
    have h := same true false
    cases prior <;> cases rebutted <;> cases allow <;> first | decide | contradiction
  · intro stable relative research
    apply Classical.byContradiction
    intro h
    have change := (presumptionEffect relative research prior rebutted allow).mp h
    rcases stable with h' | h' | h'
    · exact change.2.1 h'
    · exact change.2.2.1 h'
    · exact h' change.2.2.2

def transmit (order35 listed36c : Bool) := order35 || listed36c
def privacyBar (onlyVoluntary onlyEvaluation : Bool) := onlyVoluntary || onlyEvaluation

def transferModel (section35 countsAsOrder onlyAssessment send : Bool) :=
  (transmit section35 countsAsOrder → send = true) ∧
    (privacyBar false onlyAssessment → send = false)
--@ 33515 33517 33488 | §15(b)观察令，只有既分类为§36C所列收治命令又分类为仅因评估时，传或不传的二元模型才无解 | 同一法院、同一非临床身份信息，无其他命令。是否属于收治以及仅因评估的含义为解释参数，未推定许可或执照后果
theorem privacyCollision (countsAsOrder onlyAssessment : Bool) :
    (¬∃ send, transferModel false countsAsOrder onlyAssessment send) ↔
      countsAsOrder ∧ onlyAssessment := by
  cases countsAsOrder <;> cases onlyAssessment <;> simp [transferModel,transmit,privacyBar]

--@ 33515 33517 33513 33488 | 独立§35实体收治与纯评估分开后，前者可履行法定传送义务，后者在狭义收治解释下可不传 | 仅传法院法定非临床身份信息，非公开病历，独立实体收治排除纯评估，未判其他场合的合法传输
theorem differentOrders :
    transferModel true false false true ∧ ¬transferModel true false false false ∧
    transferModel false false true false ∧ ¬transferModel false false true true := by
  simp [transferModel,transmit,privacyBar]


-- Civil calendar day numbers, computed off a non-leap-day anniversary.
-- The relevant action is assumed to be governed by the version in force
-- on that decision date. No assertion of retrospective application.
def revisedAt (today : Nat) := decide (739580 ≤ today)
def interestDMH (today anniversary : Nat) (facility closeRelative academic : Bool) :=
  textualPresumption (revisedAt today) (decide (anniversary < today)) facility closeRelative academic
def interestDDS (today anniversary : Nat) (facility closeRelative academic : Bool) :=
  decide (739580 ≤ today ∧ anniversary < today ∧ facility = true ∧
    (closeRelative = true ∨ academic = true))
--@ 33514 33549 | 两部门现行推定的四个条件等价，死亡满五十周年当日不触发，即使已经到修法生效日 | 真实日序须按公历折算，输入是第五十周年日，假定以决定日选法。各限本部门范围、有存档记录，设施记录与近亲属、学术研究身份另已认定
theorem bothDepartments (today anniversary : Nat) (facility relative academic : Bool) :
    interestDMH today anniversary facility relative academic =
    interestDDS today anniversary facility relative academic := by
  apply Bool.eq_iff_iff.mpr
  simp [interestDMH,interestDDS,textualPresumption,revisedAt,presumptive,and_assoc]

--@ 33514 33549 | 假定1975年11月26日死亡，以单独近亲属或单独学术研究身份申请，2025年11月26日不启动推定，次日均启动 | 按决定日版本且假定旧档适用，卷宗届时确实存在，无其他披露依据；不裁修法过渡适用
theorem anniversaryWitness :
    ¬interestDMH 739581 739581 true true false ∧
    ¬interestDDS 739581 739581 true false true ∧
    interestDMH 739582 739581 true true false ∧
    interestDDS 739582 739581 true false true ∧
    ¬interestDDS 739579 739000 true true true ∧
    interestDMH 739580 739000 true true true := by decide

def expressFloor (dds : Bool) (today : Nat) := !dds || revisedAt today
def destructionBarrier (dds : Bool) (today closingPlusTwenty : Nat) (notified : Bool) :=
  expressFloor dds today && (!(decide (closingPlusTwenty < today)) || !notified)
--@ 33514 33549 | 同为二十年保管并要求销毁预告，精神健康条款早已有此下限，发展服务条款的明列下限从2025年11月25日起加入 | 分别比较两个正式版本。结档二十周年当日尚未过完，已知通知是否满足。旧条未明列不推定允许删档，不排除其他保管义务
theorem retentionVersion (today deadline : Nat) (notice : Bool) :
    (destructionBarrier false today deadline notice ≠
      destructionBarrier true today deadline notice) ↔
      today < 739580 ∧ (today ≤ deadline ∨ ¬notice) := by
  by_cases ver : 739580 ≤ today <;>
    cases notice <;> simp [destructionBarrier,expressFloor,revisedAt,ver] <;> omega

--@ 33514 33549 | 假定两周年均从死亡日算，当新推定已适用且事前通知完成，两条中的二十年下限都不再单独阻止删除 | 仅比较两个时间门槛，依法确认结档日等于死亡日，其他留档理由外置。无销毁命令，不据此推断五十年后必有病历
theorem noRetentionGuarantee (today ann20 ann50 : Nat) (ordered : ann20 < ann50)
    (eligible : interestDMH today ann50 true false true) :
    ¬destructionBarrier false today ann20 true ∧
    ¬destructionBarrier true today ann20 true := by
  simp [interestDMH,textualPresumption,presumptive,revisedAt] at eligible
  have past : ann20 < today := Nat.lt_trans ordered eligible.2
  simp [destructionBarrier,past]

end MA.Care51.Care
#print axioms MA.Care51.Care.standardMissing
#print axioms MA.Care51.Care.additionalFactors
#print axioms MA.Care51.Care.monthsSix
#print axioms MA.Care51.Care.relativePrivacy
#print axioms MA.Care51.Care.furtherWindow
#print axioms MA.Care51.Care.unavailable
#print axioms MA.Care51.Care.noBypass
#print axioms MA.Care51.Care.clocks
#print axioms MA.Care51.Care.bridgeClock
#print axioms MA.Care51.Care.witnessDifferent
#print axioms MA.Care51.Care.combinedDuration
#print axioms MA.Care51.Care.fortyDays
#print axioms MA.Care51.Care.fileFirst
#print axioms MA.Care51.Care.trialStatus
#print axioms MA.Care51.Care.meritsWhileStayed
#print axioms MA.Care51.Care.watchAtSixty
#print axioms MA.Care51.Care.qualifierReach
#print axioms MA.Care51.Care.safeguards
#print axioms MA.Care51.Care.lastWindow
#print axioms MA.Care51.Care.approvalGap
#print axioms MA.Care51.Care.silenceCure
#print axioms MA.Care51.Care.modification
#print axioms MA.Care51.Care.writtenResponse
#print axioms MA.Care51.Care.delegatedSigner
#print axioms MA.Care51.Care.laterReceipt
#print axioms MA.Care51.Care.concreteSilence
#print axioms MA.Care51.Care.consistentConstruction
#print axioms MA.Care51.Care.stayCompatible
#print axioms MA.Care51.Care.coOccurrence
#print axioms MA.Care51.Care.adolescent
#print axioms MA.Care51.Care.offerDifference
#print axioms MA.Care51.Care.attainingSixteen
#print axioms MA.Care51.Care.weekend
#print axioms MA.Care51.Care.pendingApplication
#print axioms MA.Care51.Care.petitionPending
#print axioms MA.Care51.Care.federalException
#print axioms MA.Care51.Care.substitute
#print axioms MA.Care51.Care.twoThresholds
#print axioms MA.Care51.Care.recurring
#print axioms MA.Care51.Care.sale
#print axioms MA.Care51.Care.independentMoney
#print axioms MA.Care51.Care.centsBoundary
#print axioms MA.Care51.Care.parallelNotice
#print axioms MA.Care51.Care.probateProjection
#print axioms MA.Care51.Care.separateEstateClocks
#print axioms MA.Care51.Care.appearances
#print axioms MA.Care51.Care.secureException
#print axioms MA.Care51.Care.fourReviews
#print axioms MA.Care51.Care.ageAmbiguity
#print axioms MA.Care51.Care.refusal
#print axioms MA.Care51.Care.interpretation
#print axioms MA.Care51.Care.differentClocks
#print axioms MA.Care51.Care.researchOrRelative
#print axioms MA.Care51.Care.presumptionBoundary
#print axioms MA.Care51.Care.presumptionEffect
#print axioms MA.Care51.Care.noReformDifference
#print axioms MA.Care51.Care.privacyCollision
#print axioms MA.Care51.Care.differentOrders
#print axioms MA.Care51.Care.bothDepartments
#print axioms MA.Care51.Care.anniversaryWitness
#print axioms MA.Care51.Care.retentionVersion
#print axioms MA.Care51.Care.noRetentionGuarantee
