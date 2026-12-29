import Std
namespace MA.Benefits54.Benefits
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10M
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10N
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10O
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10P
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10Q
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10R
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10S
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10T
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10U
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10V
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10W
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10X
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10Y
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section10Z
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section12A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13B
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13D%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13E%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13F
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13G
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13H
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13I
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13J
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13K
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section13L
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section16
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section16A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section16A%201~2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section16C
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section16D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section21A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section23A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section25A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section2A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section38A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section43
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section45
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section46A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section47A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section50
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section51
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section51A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section52
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section53
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section54
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section56
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section61
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section62
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section63
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section64
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section65
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section66
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section67
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section67A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section68
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section69
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section76
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section77
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section79
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section80
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section81
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section82
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section83
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section84
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section85
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section86
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section87
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section8A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9A
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9D
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9E
-- https://malegislature.gov/Laws/GeneralLaws/PartI/TitleXVII/Chapter118E/Section9F
-- https://www.mass.gov/regulations/130-CMR-450000-administrative-and-billing-regulations
-- https://www.mass.gov/regulations/130-CMR-501000-masshealth-general-policies
-- https://www.mass.gov/regulations/130-CMR-502000-masshealth-the-eligibility-process
-- https://www.mass.gov/regulations/130-CMR-503000-masshealth-universal-eligibility-requirements
-- https://www.mass.gov/regulations/130-CMR-504000-masshealth-citizenship-and-immigration
-- https://www.mass.gov/regulations/130-CMR-505000-masshealth-coverage-types
-- https://www.mass.gov/regulations/130-CMR-506000-masshealth-financial-requirements
-- https://www.mass.gov/regulations/130-CMR-508000-masshealth-managed-care-requirements
-- https://www.mass.gov/regulations/130-CMR-515000-masshealth-general-policies
-- https://www.mass.gov/regulations/130-CMR-516000-masshealth-the-eligibility-process
-- https://www.mass.gov/regulations/130-CMR-517000-masshealth-universal-eligibility-requirements
-- https://www.mass.gov/regulations/130-CMR-518000-masshealth-citizenship-and-immigration
-- https://www.mass.gov/regulations/130-CMR-519000-masshealth-coverage-types
-- https://www.mass.gov/regulations/130-CMR-520000-masshealth-financial-eligibility
-- https://www.mass.gov/regulations/130-CMR-522000-masshealth-other-division-programs

/- 501/515 routing, access and civil rights. Flags denote applicable, verified predicates.
   Either route here is a local rule. Positive results do not establish complete eligibility. -/
def route515 (age : Nat) (institution withoutSupport : Bool) : Prop :=
  age ≥ 65 ∨ institution ∨ withoutSupport

--@ 7724 7798 | 仅按65岁与实际入住筛选会遗漏无社区支持即须入住的年轻人，精确刻画漏集 | 两套适用条款的515指向，不据此排斥其他途径
theorem missedWaiver (age : Nat) (placed needs : Bool) :
    route515 age placed needs ∧ ¬(age ≥ 65 ∨ placed) ↔
    age < 65 ∧ placed = false ∧ needs = true := by
  cases placed <;> cases needs <;> simp [route515] <;> omega

def autoSSI (age : Nat) (paid : Bool) :=
  if age < 65 then paid else paid && decide (65 ≤ age)

--@ 7726 7800 | 社区SSI领取者仅因跨过65岁改用另一套明文仍获自动Standard路径 | 固定非机构无其他冲突条件，未领SSI也可能依其他标准获保
theorem ssiAgeInvariant (age : Nat) (paid : Bool) :
    autoSSI age paid = paid := by
  unfold autoSSI
  split
  · rfl
  · next h => simp [Nat.le_of_not_lt h]

def interim97 (resident placed birthday deceased category : Bool) :=
  resident && !placed && !birthday && !deceased && category
def protected98 (pct : Nat) (cooperate eligible : Bool) :=
  decide (pct ≤ 200) && cooperate && eligible

--@ 7727 | 1997年6月30日受助且超标的无自付额个人一年过渡保障会因年满65提前失去，即使仍居麻州 | 501.005(A)历史过渡，仍存活且类别合格，未入住
theorem birthdayCut :
    interim97 true false false false true = true ∧ interim97 true false true false true = false := by decide

--@ 7728 | 已取得CMSP历史保护的儿童在收入恰200%时仍可能因不配合复核失去保护 | 1998年8月3日群体及兄弟姐妹，按时申请且继续符合其他条件，整百分点
theorem reviewCut (cooperate : Bool) :
    protected98 200 cooperate true = cooperate ∧ protected98 201 cooperate true = false := by decide +revert

def hearingRight (act inaction autoOnly : Bool) := (act || inaction, (act || inaction) && autoOnly)
def language515 (own limited sensory asks agency : Bool) :=
  !own && (((limited || sensory) && asks) || agency)

--@ 7730 7802 | 两轨均允许因不利不作为申请听证，唯一争点是法律要求的自动不利变动时仍有不准请求条款 | 数对分别为请求权和排除事由，排除事由不成立不保证胜诉
theorem filingVsGrant (automatic : Bool) :
    hearingRight false true automatic = (true, automatic) := by decide +revert

--@ 7802 | 即使未提出口译请求，机关认定有必要时仍须提供，除非当事人自选口译 | 515.007(I)另有告知义务
theorem agencyInterpreter (own limited sensory : Bool) :
    language515 own limited sensory false true = !own := by simp [language515]

def intake (self empowered provider allowed outState : Bool) :=
  ((self || empowered) && (!provider || allowed), outState)

--@ 33017 7730 7802 7729 7801 | 领取他州公共援助排除获保但不消灭本人及时申请机会，授权机构代办仍须规章准许 | 数对为申请途径通过与他州排除，机构不是本人且仅在授权范围内
theorem rightToApplyDespiteBar (allowed : Bool) :
    intake true false false false true = (true,true) ∧
    intake false true true allowed true = (allowed,true) := by decide +revert

def withdraw (applicant representative voluntary : Bool) := (applicant || representative) && voluntary

--@ 7745 7819 | 两轨自愿撤回均可经授权代理，若仅允许本人则漏掉的恰是自愿且仅由授权代理作出的情形 | 代理权限成立，限定撤回申请
theorem proxyWithdrawal (s r v : Bool) :
    (withdraw s r v && !(s && v)) = (!s && r && v) := by decide +revert

def newCards (track515 buyIn immediate : Bool) :=
  (!(track515 && buyIn), immediate)

--@ 33026 7746 7820 | 普通新成员须发卡且法定卡须编号注明签发日，515的Buy-in发卡例外不抹去即时需要临时卡许可 | 新成员，数对仅示正常发卡触发及临时卡许可，不据此裁定Buy-in是否属法条受助人
theorem cardException (track buy need numbered dated : Bool) :
    ((newCards track buy need).1 && !(numbered && dated)) =
      ((!track || !buy) && (!numbered || !dated)) ∧
    (newCards true true need).2 = need := by decide +revert

def sampled (picked interview supplied : Bool) := picked && !(interview && supplied)
def changeTime (days : Nat) (asap : Bool) := decide (days ≤ 10) || asap

--@ 7731 7803 | 两轨被抽查者只参加面谈却不交所求材料仍有可终止事由，变动第11天报告须另核是否已尽快 | 仅已要求面谈和提供资料，终止裁量，变动可能影响资格
theorem reviewConsequences (asap : Bool) :
    sampled true true false = true ∧ changeTime 10 false = true ∧ changeTime 11 asap = asap := by decide +revert

def fraudReferral (suspect bureau appropriate : Bool) := !suspect || bureau || appropriate

--@ 7732 7804 | 两轨涉嫌欺诈即需移送，未向特别调查局移送时须送其他适格机关 | 不推定成立犯罪或处罚
theorem alternateReferral (s b a : Bool) :
    (s && !b && fraudReferral s b a) = (s && !b && a) := by decide +revert

def registration (citizen : Bool) (age electionAge : Nat) :=
  citizen && decide (18 ≤ age ∨ 18 ≤ electionAge)
def voterSteps (apply review moved refused complete : Bool) (days : Nat) :=
  (apply || review || moved, !refused, complete && decide (5 < days))

--@ 7734 7807 | 两轨仅按当下年龄发选民登记表的漏集恰为下次选举日成年而当前未成年的公民 | 申请人或成员，年龄单位整岁，非最终投票资格
theorem firstElection (age later : Nat) (citizen : Bool) :
    (registration citizen age later && !(citizen && decide (18 ≤ age))) =
    (citizen && decide (age < 18 ∧ 18 ≤ later)) := by
  cases citizen <;> simp [registration]
  by_cases h : 18 ≤ age <;> by_cases g : 18 ≤ later <;> simp [h,g] <;> omega

--@ 7734 7807 | 搬家需再次告知，拒绝协助不免除转送已收完整表格的五日时限 | 三项分别为告知、提供协助及转送已超期，排除恰逢节假日争点
theorem moveAndRefuse (days : Nat) :
    voterSteps false false true true true days = (true,false,decide (6 ≤ days)) := by
  simp [voterSteps]; omega

def reversedBill (track515 standard ssi mh tafdc proof paidWindow : Bool) :=
  (!track515 || standard) && (ssi || mh || (!track515 && tafdc)) && proof && paidWindow

--@ 7735 7809 | 仅TAFDC拒绝被推翻的有据实付合格账单可走501列举路径，515标准成员列举路径不含这一独立事由 | 固定承保开始后、误拒与通知之间、合格付款人及授权证据，分支均含申请误拒和合规撤销
theorem reversalGap (ssi mh tafdc : Bool) :
    (reversedBill false true ssi mh tafdc true true &&
     !reversedBill true true ssi mh tafdc true true) = (tafdc && !ssi && !mh) := by decide +revert

def post99 (daily expense days waiting : Nat) : Prop :=
  min 125 expense ≤ daily ∧ 730 ≤ days ∧ waiting ≤ 365

--@ 7808 | 1999年3月15日起签发的长期险等待期路径，即使实际日费低于125美元，729天保障仍不足 | 固定覆盖及其他最低标准，等待期仅一次，不计免赔替代路径
theorem lowCost (expense : Nat) (h : expense < 125) :
    post99 expense expense 730 365 ∧ ¬post99 expense expense 729 0 := by
  simp [post99]; omega

/- Filing, clocks and notices -/
def filing (track515 paper priorSSI : Bool) (sent received ssi : Nat) :=
  if track515 && priorSSI then ssi else if track515 || paper then received else sent
def reactivation (late denied withinYear : Bool) (received : Nat) : Option Nat :=
  if (late || denied) && withinYear then some received else none

--@ 7737 7811 | 寄件按收件日，但516适格者在此前30日内SSI被拒回溯至申请SSI日 | 固定519.002(A)(1)且SSI事实已核，纸件齐备，非起保日
theorem mailingClock (sent received ssi : Nat) (h : ssi < received) :
    filing false true true sent received ssi = received ∧
    filing true true true sent received ssi < received := by simp [filing,h]

--@ 7737 7738 | 逾502补证期后在原申请一年内补齐重启，视同递交日移到收齐日，过年限须新申请 | 原90日请求期届满且不属D(1)至(4)例外，日期按收齐资料
theorem refile (request info : Nat) (h : request + 90 < info) :
    reactivation (decide (request + 90 < info)) false true info = some info ∧
    reactivation true true false info = none := by simp [reactivation,h]

def matchingDuty (track515 filingNow renewal periodic : Bool) :=
  ((!track515 && (filingNow || renewal || periodic)) || (track515 && filingNow),
    track515 && filingNow)

--@ 7740 7814 | 502收到申请可以启动资料匹配，516收到申请则明文启动，502年度复审亦列明 | 数对示条文列举时点、肯定启动表述。不要求匹配所有外部机构
theorem matchingVerbs (senior : Bool) :
    matchingDuty senior true false false = (true,senior) ∧
    matchingDuty false false true false = (true,false) := by decide +revert

def determinationDays (under516 disability family : Bool) : Nat :=
  if disability then 90 else if !under516 && family then 60 else 45

--@ 7741 7815 | 一户有65岁以上且不适用501至508者时整户转516，非残障Family Assistance潜在申请的两个期限产生15天差 | 完整申请，无补证延期和异常情形，跨轨比较同一耗时
theorem householdClock (elapsed : Nat) :
    determinationDays true false true < elapsed ∧ elapsed ≤ determinationDays false false true ↔
    46 ≤ elapsed ∧ elapsed ≤ 60 := by simp [determinationDays]; omega

--@ 7741 7815 | 残障申请两轨均以90日为起算上限，误套普通45日会把46至90日误判为超期 | 申请和必要补充表完整，无适用延长
theorem disabilityDays (e : Nat) (senior family : Bool) :
    determinationDays senior false false < e ∧ e ≤ determinationDays senior true family ↔
    46 ≤ e ∧ e ≤ 90 := by simp [determinationDays]; omega

def needsHearingInfo (track515 hospital assessment automatic : Bool) :=
  !automatic && !(if track515 then assessment else hospital)

--@ 7744 7818 | 两轨均将法定自动不利变更通知排除在一般听证告知要求之外，另分别排除医院推定资格及资产评估 | 仅规章告知条款，不等于裁定听证权或免除其他法定通知
theorem separateExceptions (automatic : Bool) :
    needsHearingInfo false true false automatic = false ∧
    needsHearingInfo true false true automatic = false ∧
    needsHearingInfo true false false automatic = !automatic := by decide +revert

def spouseNotice (decision requestedByHome : Bool) :=
  (decision || !requestedByHome, decision || requestedByHome)

--@ 33019 7818 | 机构配偶资格决定要通知双方，非随申请的资产评估依§21A(b)通知请求方且要写明将来听证权，516一般告知的资产评估例外不能机械覆盖法条 | 固定由社区配偶请求，数对是法条明确受通知者，未裁判额外收件人
theorem noticeFloor :
    spouseNotice true true = (true,true) ∧ spouseNotice false true = (false,true) ∧
    needsHearingInfo true false true false = false := by decide

def earlyLoss (days : Nat) (timely continueRequest : Bool) :=
  !(timely && continueRequest) && decide (days < 14)
def ptcEndMonth (month day : Nat) := if day ≤ 15 then month else month+1

--@ 7742 7816 | 两轨普通降保在通知后第13日过早，仅及时申诉而未请求维持不触发组合例外 | 非医院推定资格且无复保等特别请求，未断言第14日必终止
theorem downgradeFloor (timely : Bool) :
    earlyLoss 13 timely false = true ∧ earlyLoss 14 timely false = false := by decide +revert

--@ 7742 | 502终保并取得税收抵免资格时15日与16日生效分别延到当月末和次月末 | 月份为连续序号，合格的PTC衔接而非一般降保
theorem creditCliff (month : Nat) :
    ptcEndMonth month 16 = ptcEndMonth month 15 + 1 := by simp [ptcEndMonth]

def reviewLate (annualDone materialReport : Bool) (elapsed : Nat) :=
  !annualDone || (materialReport && decide (30 < elapsed))

--@ 33027 7743 7817 | 两轨十二月周期复核不能取代收到可能改变金额或资格报告后30日内另行重审的要求 | 假定年度任务已完成，此后收到报告且未再处理，不含另须立即重核的资产分支
theorem extraReview (elapsed : Nat) :
    reviewLate true true elapsed = true ↔ 31 ≤ elapsed := by simp [reviewLate]; omega

/- Conditions operating across the eligibility tracks -/
def missingSSN (number application religious nonwork ineligible : Bool) :=
  !(number || application || religious || nonwork || ineligible)
def verificationInterim (days : Nat) (pending other : Bool) :=
  decide (days ≤ 90) && pending && !other

--@ 7748 7750 7822 7826 | 两轨资格条件中仅能获非工作号码即在该项豁免，未匹配且处于合理核验期者无其他待核项目可先受益 | 户内申请人，90日从收到资料请求起，已满足其他资格要求
theorem ssnGate (other : Bool) :
    missingSSN false false false true false = false ∧
    verificationInterim 89 true other = !other := by decide +revert

def refusalLoss (capable refusal pregnant court licensed : Bool) (months : Nat) :=
  capable && refusal && !pregnant && !(court || (licensed && decide (months ≤ 3)))

--@ 7751 7752 7828 7829 | 两轨不配合的收养协商正当理由限三个月，已在法院待决则不受这一协商时限约束 | 有能力让与的拒绝配合成员，合资格机构协助，无孕期或其他正当理由
theorem adoptionRoutes (months : Nat) :
    refusalLoss true true false false true months = true ↔
    3 < months ∧ refusalLoss true true false true true months = false := by
  simp [refusalLoss]

--@ 7751 7828 | 两轨不得仅因有权代未成年人让与权利者拒绝配合而剥夺无独立让与能力者资格 | 本人其余条件均满足，拒绝为代理人行为
theorem protectedMinor (court licensed : Bool) (months : Nat) :
    refusalLoss false true false court licensed months = false := by simp [refusalLoss]

def refusalProtection (refused missing assigned medical hardship : Bool) :=
  (refused || missing) && (assigned || medical || hardship)

--@ 7830 | 社区配偶下落不明致无法提供财产资料，未转让扶养权时经书面证明无能力或机关认定重大困难即可获本项保护 | 限住院配偶无法提供资料的B分支，证明主体及损害已核
theorem lostSpouse (medical hardship : Bool) :
    refusalProtection false true false medical hardship = (medical || hardship) := by decide +revert

def paymentBlocked (otherInsurance free federalOverride : Bool) :=
  (otherInsurance || free) && !federalOverride
def insuranceExcuse (standard common pregnant : Bool) (age : Nat) :=
  (standard || common) && (decide (age < 21) || pregnant)

--@ 7754 7827 | 两轨均保留最后付款人限制，503的未满21岁Standard成员即使免于不投保的资格后果，也不当然取得已有免费来源的服务付款 | 固定无联邦相反要求，仅推阻却
theorem noCost :
    insuranceExcuse true false false 20 = true ∧
    insuranceExcuse true false false 21 = false ∧ paymentBlocked false true false = true := by decide

def incidentScope (eligibleBefore : Bool) (related other : Nat) :=
  if eligibleBefore then related else related+other
def noticeValid (written : Bool) (delay : Nat) := written && decide (delay ≤ 10)

--@ 7753 7831 | 两轨在入保后事故仅追及事故相关给付，索赔提起后十日内另须书面通知 | 均为事故日后给付，未推断受偿优先次序或实际可追回金额
theorem laterIncident (related other : Nat) (h : 0 < other) :
    incidentScope true related other < incidentScope false related other ∧
    noticeValid true 10 = true ∧ noticeValid false 9 = false := by simp [incidentScope,noticeValid,h]

def resident (inMA intent job unable publicPlacement placedByMA : Bool) :=
  if publicPlacement then placedByMA else inMA && (intent || job || unable)

--@ 7823 7824 | 外州公机关安置入麻州机构不能仅凭人在州内和居住意向判为本州居民，反向安置亦然 | 21岁以上仍在机构，非安置分支只示通常积极条件，不处理离院
theorem placementControls :
    resident true true false false true false = false ∧
    resident false false false false true true = true ∧
    resident true true false false false false = true := by decide

/- c.118E health services. These predicates only test explicit requirements.
   Failure does not negate payment via other benefits or coverage routes. -/
def pregnancyGap (otherEligible uninsured incomplete : Bool) :=
  !otherEligible && (uninsured || incomplete)
def floor10 (threshold : Nat) : Prop := 185 ≤ threshold
def ceiling10E (threshold : Nat) : Prop := threshold ≤ 200

--@ 32955 32961 | 其他途径不适格且私保不足者也在补缺对象内。若两个项目共用收入门槛，185%至200%有共同解 | 仅测孕妇婴儿项目下界和Healthy Start上界，整百分点，不主张两项在法律上共用门槛
theorem compatibleBounds :
    pregnancyGap false false true = true ∧
    floor10 190 ∧ ceiling10E 190 ∧ ¬floor10 184 ∧ ¬ceiling10E 201 := by
  simp [pregnancyGap,floor10,ceiling10E]

def discharge (caesarean attending consulted rules : Bool) (hours : Nat) :=
  decide ((if caesarean then 96 else 48) ≤ hours) || (attending && consulted && rules)

--@ 32956 | 若无合规提前出院决定，两种分娩最低住院保障的判断仅在48至95小时不同 | 母亲及新生儿，按整数小时，主治者含法条列明助产者，保障不等于强迫住院
theorem modeGap (hours : Nat) :
    discharge false true false true hours = true ∧ discharge true true false true hours = false ↔
    48 ≤ hours ∧ hours < 96 := by simp [discharge]

def postpartumEnd (pregnancyMonth : Nat) := pregnancyMonth + 12
def cutTooSoon (pregnancy stop : Nat) (monthEnd : Bool) :=
  decide (stop < postpartumEnd pregnancy ∨ (stop = postpartumEnd pregnancy ∧ monthEnd = false))

--@ 32957 | 妊娠结束后满十二个月当日若尚非月底即终保，仍短于标准保障延长期 | 符合联邦项目或豁免资格的本州居民，月份连续计，收入变动及联邦分担缺失不缩期
theorem throughMonthEnd (m : Nat) (last : Bool) :
    cutTooSoon m (m+12) last = !last := by cases last <;> simp [cutTooSoon,postpartumEnd]

def screening (testInstant handoffInstant : Nat) (dph : Bool) :=
  decide (testInstant < handoffInstant) || dph

--@ 32958 | 新生儿听筛在交给家长出院时才做不属出院前，另有卫生部门规章路径需独立检查 | 固定医院或分娩中心，不排除其他担保
theorem sameInstant (instant : Nat) (dph : Bool) :
    screening instant instant dph = dph := by simp [screening]

def shoes (category necessary severe certified prescribed properSupplier : Bool) :=
  category && necessary && severe && certified && prescribed && properSupplier

--@ 32959 | 严重糖尿病足的治疗鞋需治疗医师认证、合格处方和规定供应者，处方不替代另外两项 | 处方医师适格，必要且已有给付类别
theorem shoeSupply (certified supplied : Bool) :
    shoes true true true certified true supplied = (certified && supplied) := by decide +revert

def cancerCare (funds certification federal costTerms breast cervical : Bool) :=
  funds && certification && federal && costTerms && (breast || cervical)

--@ 32960 | 乳癌或宫颈癌治疗路径在联邦条件和分担条件具备时仍受拨款及批准书面认证约束 | 项目启动和经费条件作事实输入，不推当前经费
theorem certificationGate (funds certification : Bool) :
    cancerCare funds certification true true false true = (funds && certification) ∧
    cancerCare funds certification true true true false = (funds && certification) := by decide +revert

def youthMental (visits : Nat) (approved replacesEducation : Bool) :=
  !replacesEducation && decide (visits ≤ if approved then 13+7 else 13)
def cleft (age : Nat) (ordered certified related : Bool) :=
  decide (age < 18) && ordered && certified && related

--@ 32962 | 儿童项目选择提供门诊精神服务后合规加批可容纳第20次，不能替代71B应供服务 | 资金及参保、医疗必要性俱备，批准含指引要求，按年计
theorem schoolBoundary (visits : Nat) :
    youthMental visits true false = true ∧ youthMental visits false false = false ↔
    14 ≤ visits ∧ visits ≤ 20 ∧ youthMental visits true true = false := by simp [youthMental]; omega

--@ 32962 32963 | 儿童初级预防服务年龄含18岁，唇腭裂正畸专门保障年龄上限不含18岁 | 仅比年龄，前者无保险且不获其他给付等要件另核，后者自2013年1月1日起交付签发或续保
theorem cleftAge (age : Nat) :
    age ≤ 18 ∧ cleft age true true true = false ↔ age = 18 := by simp [cleft]; omega

def noticeOnTime (mental : Bool) (admissionNotice initialPlan : Nat) : Prop :=
  max admissionNotice initialPlan ≤ if mental then 72 else 48

--@ 32964 32973 | 必要精神急性治疗与成瘾临床稳定治疗都不得要求事先授权，但两份入院材料最晚一份于49至72小时到达时仅前者按时 | 分别为10O与2014 c.258 §19增订10H，非同号自闭症条，不推定迟报即丧失承保
theorem distinctAdmissionWindows (admission plan : Nat) :
    noticeOnTime true admission plan ∧ ¬noticeOnTime false admission plan ↔
      49 ≤ max admission plan ∧ max admission plan ≤ 72 := by simp [noticeOnTime]; omega

def communicationAid (age cost stateShare : Nat) (eligible : Bool) : Prop :=
  age < 21 ∧ (eligible ∨ cost ≤ stateShare)

--@ 32964 | 不得联邦分担的沟通设备与可分担的同类设备本州份额等额时仍入列，多一单位不入这一补充路径 | 2014 c.226 §25增订10H，固定已诊断、在保、必要及联邦项目资助前提
theorem deviceParity (share : Nat) :
    communicationAid 20 share share false ∧ ¬communicationAid 20 (share+1) share false := by
  simp [communicationAid]

def collaboration (pcp manager regular mental substance : Bool) :=
  pcp && manager && regular && (mental || substance)
def stabilizationRx (approved opioid alcohol licensed : Bool) :=
  (approved && (opioid || alcohol),approved && (opioid || alcohol) && licensed)

--@ 32967 | 经批准的酒精依赖用药给药费用涵盖与持证稳定服务提供者计费编码义务可以分开 | FDA批准适应项及治疗需要成立，数对第二项仅为特定编码费率路径
theorem billingCodeScope (licensed : Bool) :
    stabilizationRx true false true licensed = (true,licensed) := by decide +revert

--@ 32974 | 物质使用障碍单独足以满足疾病类别，若缺护理经理则本协作模式构成不全 | 固定初级保健方、结构化管理、精神科顾问定期商议
theorem collaborativeTeam (manager : Bool) :
    collaboration true manager true false true = manager := by decide +revert

def hivParity (statement : Bool) (charge other : Nat) := statement && decide (charge ≤ other)

--@ 32968 | HIV脂肪营养不良治疗在有提供者必要性说明时，单项共付与其他给付相同可过比较，多收一单位不行 | 假设其他所有比较给付该项相同，其余限制均合规，未把同等待遇转成零费用
theorem equalIsNotZero (fee : Nat) :
    hivParity true (fee+1) (fee+1) = true ∧ hivParity true (fee+2) (fee+1) = false := by
  simp [hivParity]

def supply (first secondAnnualFull : Bool) (months : Nat) :=
  decide (months ≤ if first then 3 else 12) && !(secondAnnualFull && decide (months = 12))

--@ 32969 | 同一避孕处方首次与后续发放的时长差落在4至12个月，同一计划年度不得再次一次取足12个月 | 固定适格非试验用药，首次发放时是否参保不重置计数
theorem refillRange (months : Nat) :
    supply false false months = true ∧ supply true false months = false ↔
    4 ≤ months ∧ months ≤ 12 ∧ supply false true 12 = false := by simp [supply]; omega

def twiceBilled (eligible lesser balance : Bool) (additional : Nat) :=
  eligible && lesser && balance && decide (additional > 0)

--@ 32970 | 已分担费用的表二管制药品按法定较少量发放再补余量，即使另加费用不是共付也不得加收 | 同一适格处方，满足94C §18，非新处方
theorem noExtraCharge (extra : Nat) :
    twiceBilled true true true extra = false ↔ extra = 0 := by simp [twiceBilled]

def tobaccoAccess (genericCharged firstPrior secondPrior : Bool) :=
  !genericCharged && (!firstPrior || !secondPrior)

--@ 32971 | 两项可选戒烟产品均免分担但均要求预授权仍违反至少一项免预授权条件 | 2020年起本州交付签发或续保，处方FDA批准仿制产品，合理管理另核
theorem twoProducts :
    tobaccoAccess false true true = false ∧ tobaccoAccess false true false = true := by decide

def urgent (referral roster serviceNotice hasPCP absentNotice guidance : Bool) :=
  !referral && roster && serviceNotice && (hasPCP || (absentNotice && guidance))

--@ 32972 | 急诊以外的合格即时诊所不能要求转诊。若无指定基层医生，仅报就诊及交名单还缺专门通报和选医指引 | 名单含居住地或邻市签约者，通知由诊所发，指引由机关发
theorem missingPCP (report guidance : Bool) :
    urgent false true true false report guidance = (report && guidance) ∧
    urgent true true true true report guidance = false := by decide +revert

def costRequired (taxCode losesExemption : Bool) := taxCode && losesExemption

--@ 32975 32980 | 年度精神健康检查与普遍产后家访的费用分担均有双条件反转，单受税法约束不够 | 分别固定合格执业者及111 §248标准，税收损失须由禁止分担引起
theorem taxException (irc loses : Bool) :
    (irc && !costRequired irc loses) = (irc && !loses) ∧ costRequired true true = true := by decide +revert

def prenatalRestriction (age risk standard : Bool) := (age || risk) && !standard

--@ 32976 | 只核年龄限制会漏掉仅因其他风险因素限制非侵入性筛查且不属专业标准例外的情形 | 固定法定筛查及承保实体，例外按ACOG建议的通行标准
theorem screeningGap (age risk standard : Bool) :
    (prenatalRestriction age risk standard && !(age && !standard)) =
    (!age && risk && !standard) := by decide +revert

def depression (postpartum major conforms : Bool) := (postpartum || major) && conforms

--@ 32977 | 满足111 §247的重性抑郁筛查不因缺少产后抑郁标签而被排除 | 按两项列举服务分别建模，转引条件外给
theorem noDualDiagnosis (fits : Bool) :
    depression false true fits = fits ∧ depression true false fits = fits := by decide +revert

def donor (months : Nat) (bank order inpatient infant motherAfterSupport : Bool) :=
  decide (months < 6) && bank && order && inpatient && (infant || motherAfterSupport)

--@ 32978 | 已有适格奶库、书面医嘱和住院病情时，婴儿自身障碍与母亲获支持后仍不足为替代条件，满6个月不再满足 | 必要巴氏杀菌供乳，病情及医学不能均按法定标准，月龄取已满月
theorem donorAlternatives (infant mother : Bool) :
    donor 5 true true true infant mother = (infant || mother) ∧
    donor 6 true true true infant mother = false := by decide +revert

def doulaDefect (infantMonths coveredVisits : Nat) : Prop := infantMonths < 12 ∧ coveredVisits < 6

--@ 32979 | 收养父母在婴儿满一岁前只覆盖五次支持服务低于六次下限，年龄依出生而非收养计 | coveredVisits指方案最多可供次数，非实际使用，不作为医疗治疗
theorem adoptedChild :
    doulaDefect 11 5 ∧ ¬doulaDefect 11 6 ∧ ¬doulaDefect 12 5 := by simp [doulaDefect]

def hsaRelief (qualified necessary preventiveGuidance : Bool) :=
  qualified && necessary && !preventiveGuidance

--@ 32981 | 保持HSA资格所必需的免除分担禁令例外不及有效指引下的预防性保障 | 2026年1月1日起订立续订或修改合同，预防性项目须符合26 USC 223等时点条件，不将禁止增加混为一律免费
theorem preventiveOverride (necessary : Bool) :
    hsaRelief true necessary true = false ∧ hsaRelief true necessary false = necessary := by decide +revert

def reversalDrug (script ordered dispensed prior charge : Bool) :=
  (script || ordered || dispensed) && !prior && !charge
def peer (licensed authorized scope prior charge : Bool) :=
  (licensed || authorized) && scope && !prior && !charge

--@ 32982 32983 | 逆转药已调配即使无处方及另行医嘱亦可触发，康复辅导有其他合法授权且范围内亦可，均不得设前置许可或列举分担 | 固定法定药物和用途及111J执业资格，不推给药或报销费率
theorem alternateAuthority (prior charge : Bool) :
    reversalDrug false false true prior charge = (!prior && !charge) ∧
    peer false true true prior charge = (!prior && !charge) ∧
    peer true false false prior charge = false := by decide +revert

def drugSubject (contract sco onlyMH : Bool) (age : Nat) :=
  contract && !(sco && onlyMH && decide (65 ≤ age))
def copayLimit (brand : Bool) (amount : Nat) := decide (amount ≤ if brand then 25 else 0)

--@ 32984 | 选定药30日量仿制与品牌的整美元共付合规差恰为1至25，满65岁仅MassHealth的SCO计划另行排除 | 2025年7月1日起订立续订或修改，固定药物已识别且无免赔和共同保险，非全药目录
theorem brandCopay (amount : Nat) :
    copayLimit true amount = true ∧ copayLimit false amount = false ↔
    1 ≤ amount ∧ amount ≤ 25 ∧ drugSubject true true true 65 = false ∧
    drugSubject true true false 65 = true := by simp [copayLimit,drugSubject]; omega

/- Administration and ratemaking -/
def roles (secretary appropriateChannel treasurer : Bool) :=
  (secretary && appropriateChannel, treasurer)

--@ 32954 33016 32985 | 执行办公室单一机构职责由秘书经适当部门行使，获拨联邦款的保管另由州财长承担 | 分别检查履职主体及资金保管主体，未计拨款数
theorem splitRoles :
    roles true true false = (true,false) ∧ roles false false true = (false,true) := by decide

def dentalDirector (full licensed publicHealth : Bool) := full && licensed && publicHealth

--@ 33030 | 麻州牙科执照及公卫经历均有仍不能用兼职替代专职牙科主管 | 仅职位和任职资格，协作另计
theorem fullDirector (licensed experience : Bool) :
    dentalDirector false licensed experience = false ∧
    dentalDirector true licensed experience = (licensed && experience) := by decide +revert

def paymentHold (amount reasons federal : Bool) := (amount && reasons) || federal

--@ 32986 | 预留提供者付款仅通知金额未给理由，须有独立联邦要求或许可才能通过此项门槛 | 为确保清偿而预留，条文授权并不当然命令扣留
theorem reasonsOrFederal (federal : Bool) :
    paymentHold true false federal = federal ∧ paymentHold true true false = true := by decide +revert

def rebate (approval maximize costConsidered discountConsidered : Bool) :=
  approval && maximize && costConsidered && discountConsidered

--@ 32987 | 补充返利谈判即使考虑实际成本，仍须考虑相对折扣并满足联邦批准等条件 | 覆盖药制造商主动请求不使谈判成为义务
theorem negotiationChecks (approval discounts : Bool) :
    rebate approval true true discounts = (approval && discounts) := by decide +revert

def increase (approved quality disparity other : Bool) := approved && quality && disparity && other
def fundingOnlyBar (sole written house senate : Bool) := sole && written && house && senate

--@ 32988 32990 | 具备联邦书面材料且提交两院时不得仅据资金否决，但批准本身不替代包括减少种族族裔差距在内的绩效门槛 | 适用两条的医院Title XIX调增，排除1988 c.23及另行豁免，文件内容符合§13
theorem fundingAndEquity (equity : Bool) :
    fundingOnlyBar true true true true = true ∧
    increase true true equity true = equity ∧ increase false true true true = false := by decide +revert

def ventilatorGate (miles : Nat) (certified available safeCare : Bool) :=
  certified && available && safeCare && decide (miles ≤ 25)

--@ 32989 | 呼吸机依赖患者在非急性医院的行政必要日归类例外，认证及安全实际可用条件俱足时25英里与26英里分开 | 2003年10月1日起院财年，公共支付依赖医院，仅测试分类必要条件，不改变末句全额费率
theorem distanceNotPrice :
    ventilatorGate 25 true true true = true ∧ ventilatorGate 26 true true true = false ∧
    ventilatorGate 24 false true true = false := by decide

def resourceBase (ordinary gifts returns : Nat) :=
  ordinary + gifts + returns - (gifts + returns)

--@ 32991 32997 | §13C将§13G的捐赠与投资收益排除引入社会服务定价，两项增加均不应改变其余资源基数 | 急性非急性医院及社会服务费率审核，限定非负列举资源，未推费率公式
theorem giftInvariance (ordinary gifts income : Nat) :
    resourceBase ordinary gifts income = resourceBase ordinary 0 0 := by unfold resourceBase; omega

def rateCycle (institution social : Bool) : Nat := if institution && !social then 1 else 2

--@ 32992 | 社会服务在听证后确定支付率的最低频率按非机构计算，按机构标记逐年强制会多加一次 | 单位年，最长通常复核间隔，不限制更频繁处理
theorem socialCycle (institution : Bool) :
    rateCycle institution true = 2 ∧ rateCycle true false = 1 := by decide +revert

def rateGap (minimum contracted : Nat) := (contracted - minimum,minimum - contracted)

--@ 32993 | 社区行为健康服务实际协议价较最低价低时差额不能用单向自然数减法报告 | 适用管理实体含ACO，年度报告最迟1月1日，差额按超出与短缺拆开
theorem underMinimum (floorPrice agreed : Nat) :
    (rateGap floorPrice agreed).2 > 0 ↔ agreed < floorPrice := by simp [rateGap]; omega

def appealRate (rate13F omission certificate : Bool) (days : Nat) :=
  !rate13F && certificate && (omission || decide (days ≤ 30))

--@ 32994 32996 32997 | 医院对不作为可随时走13E，普通费率备案后第31天不行，13F费率另排除 | 固定受影响、有非拖延认证，13F指按该条确定的医院Title XIX费率，不断言无其他救济
theorem omittedRate :
    appealRate false true true 31 = true ∧ appealRate false false true 31 = false ∧
    appealRate true false true 10 = false ∧ appealRate false true false 1 = false := by decide

def comparable (publicApproval uniform : Bool) := !publicApproval && uniform

--@ 32995 33000 | 176G组织直接议价免行政预批不豁免可比服务统一收费 | 同属13E半普通交易，排除工伤及境外居民特例，区分合同支付率和医院标价
theorem noPriorApproval (uniform : Bool) :
    comparable false uniform = uniform ∧ comparable true true = false := by decide +revert

def accessDenied (acute ordinary chapter117A healthyStart refusal : Bool) :=
  acute && refusal && ((ordinary && chapter117A) || healthyStart)

--@ 32998 32961 | 急性医院面对117A受益人通常提供的服务及Healthy Start受益人的独立准入保护不能要求身份同时成立 | 限各自法条适用服务，不推住院费用支付
theorem accessByEither (a b : Bool) :
    accessDenied true true a b true = (a || b) := by decide +revert

def patientRevenue (regular surcharge : Nat) := regular + surcharge - surcharge

--@ 32999 | 境外居民附加费计入账单但不计入患者服务总收入，全部剔除会漏报正常收费 | 以居住国为准，正的通常收费，未剔除出院统计
theorem keepBase (base extra : Nat) (h : 0 < base) :
    patientRevenue base extra = base ∧ 0 < patientRevenue base extra := by simp [patientRevenue,h]

def receiverRate (petition needed bankruptcy : Bool) := petition && needed && !bankruptcy

--@ 33001 | 72N接管人必要调价申请遇持证人受联邦破产法院管辖时不得生效 | 为接管报酬与保证金，规章要求已满足
theorem bankruptcySuspends (court : Bool) :
    receiverRate true true court = !court ∧ receiverRate true false false = false := by decide +revert

def advance340 (notice report : Nat) : Prop := 180 ≤ notice ∧ 180 ≤ report

--@ 33002 | 340B限制的医院通知和完整立法报告均要提前至少180日，一早一晚不可以平均天数替代 | 适格医院，按拟生效日前的提前量计算
theorem leadTimes (early late : Nat) :
    advance340 early late ↔ 180 ≤ min early late := by simp [advance340]; omega

def ownerConditions (publicPct occupancy reviews : Nat) : Prop :=
  85 ≤ publicPct ∧ 80 ≤ occupancy ∧ 2 ≤ reviews

--@ 33003 | 养老院收购变更特殊定价途径的三项并列门槛，85%与80%达标仍不能只交一份独立估价 | 1987年起所有权变更，仅(a)(iii)(v)(xii)，其余条件固定不裁判其他路径
theorem appraisals (reviews : Nat) :
    ownerConditions 85 80 reviews ↔ 2 ≤ reviews := by simp [ownerConditions]

def bedDays (age used requested : Nat) := if age ≤ 22 then min requested (10-used) else 0

--@ 33004 | 非医疗离院留床与支付年度十个日历日额度，22岁居民已用8天再请三天仅余两天 | 医疗援助养老院居民，23岁不走此条，非住院离开
theorem bedRemainder :
    bedDays 22 8 3 = 2 ∧ bedDays 23 8 3 = 0 ∧ bedDays 22 10 1 = 0 := by decide

def needsMoney (income : Nat) := min 60 income + (60 - income)

--@ 33005 | 符合条件机构居民月收入保留与预付差额之和始终60美元，洗衣费不得冲减 | 不另维持自宅，按整美元仅计该款的个人需要部分
theorem personalAllowance (income : Nat) : needsMoney income = 60 := by unfold needsMoney; omega

def adultDisability (employer incentive counterfactualSSI : Bool) :=
  !employer && !incentive && counterfactualSSI
def childDisability (federal ssiDisability : Bool) := !federal && ssiDisability

--@ 33006 33007 | 儿童项目只引SSI残障条件，移植成人项目的假设停止工作后全部SSI条件会错误挡住只欠财务条件的儿童 | 初次申请，本州残障，无适用联邦参与，成人路径已排除Title XIX与两类替代保障
theorem childSSI :
    childDisability false true = true ∧ adultDisability false false false = false := by decide

def fiscalLate (current prior : Bool) (businessDays : Nat) :=
  (current || prior) && decide (businessDays > 5)

--@ 33008 | 既往年度授权预计不足也触发五个工作日通知，不限本年拨款超支 | 仅§9A、16、16A，经委员认定之日计，五项附件另核
theorem oldBudget (days : Nat) :
    fiscalLate false true days = true ↔ 6 ≤ days := by simp [fiscalLate]; omega

def chip (age pct : Nat) : Prop := age ≤ 18 ∧ pct ≤ 300
def enhanced (age pct : Nat) : Prop := chip age pct ∧ 133 < pct

--@ 33010 | 儿童保险年龄收入门槛包含18岁及300%，其中§16C(3)专门给付标准不含133% | 只测数字条件，另核9A与Title XXI，未推可执行权
theorem childBand :
    chip 18 133 ∧ ¬enhanced 18 133 ∧ enhanced 18 300 ∧ ¬chip 19 300 := by simp [enhanced,chip]

def familyAssistance (age : Nat) (disability status documented federalProof : Bool) :=
  status && (documented || federalProof) &&
  decide (65 ≤ age ∨ (19 ≤ age ∧ age ≤ 64 ∧ disability = true))

--@ 33011 33054 | 非公民家庭援助§16D(7)与成人文件必要条件交集，64岁未残障不能走此径，65岁无需残障 | 限适格非公民或PRUCOL、类别及财务合格，不推其他途径、国籍限制合宪性或Sponsor收入归算
theorem elderRoute (doc federal : Bool) :
    familyAssistance 64 false true doc federal = false ∧
    familyAssistance 65 false true doc federal = (doc || federal) ∧
    familyAssistance 64 true true doc federal = (doc || federal) := by decide +revert

def nonGeneric (written prior handwritten : Bool) := written && prior && handwritten

--@ 33012 | 列表多源药偏离最高允许成本，已有书面必要性证明及事先批准仍需医师按规定手写 | 限该条处方正面文字及位置条件，无其他特别法
theorem handwriting (prior handwritten : Bool) :
    nonGeneric true prior handwritten = (prior && handwritten) := by decide +revert

def postStabilization (callAfterStable responseAfterCall : Nat) :=
  (decide (callAfterStable ≤ 30),decide (30 < responseAfterCall))

--@ 33013 | 稳定后第20分钟联络，联络后第20分钟答复，不应因总耗时40分钟即视为获准，答复耗时31分钟则触发 | 主要付款人为该部门，已要求授权，有效联系且无医师意见冲突，按完整分钟
theorem twoClocks :
    postStabilization 20 20 = (true,false) ∧ postStabilization 20 31 = (true,true) ∧
    20 + 20 > 30 := by decide

def purchase (member division memberBase divisionBase : Nat) : Prop :=
  member ≤ memberBase ∧ division ≤ divisionBase

--@ 33014 | 代购保险总成本下降仍可能使参保人负担上升而不获本条许可 | 所列险别，含补充保障后服务可比，两方费用分别比较
theorem noNetting (a b : Nat) :
    a+1 + b < a + (b+2) ∧ ¬purchase (a+1) b a (b+2) := by unfold purchase; omega

def nursing (age : Nat) (team certified : Bool) := decide (age ≤ 20) && team && certified

--@ 33015 | 20岁护理服务即使提供者预先获认证，也仍需法定医疗审查组批准 | 此处仅检验20岁及以下的特别必要条件
theorem nursingGate (approved : Bool) :
    nursing 20 approved true = approved ∧ nursing 20 true false = false := by decide +revert

/- Countable resources, transfers and estate recovery -/
def forfeits (refusal falseReply : Bool) : Nat := if refusal || falseReply then 50 else 0

--@ 33022 | 合法签署查询前五年存取款，逾期无理拒绝或故意虚假答复各自触发50美元缴付 | 合格机构财务主管，单项行为，不就竞合累加
theorem bankReply :
    forfeits true false = 50 ∧ forfeits false true = 50 ∧ forfeits false false = 0 := by decide

def buyInIgnore (approved : Bool) : Nat := if approved then 90 else 30

--@ 33025 | 65岁以上三类医保储蓄计划在联邦批准前后忽略的FPL收入份额相差60个百分点 | 对照两项法定状态，实施还需规章，非最终收入线或声称尚未批准
theorem disregards : buyInIgnore true = buyInIgnore false + 60 := by decide

def familyClaim (spouse : Bool) (childAge : Nat) (blind disabled : Bool) :=
  spouse || decide (childAge < 21) || blind || disabled
def siblingHome (equity : Bool) (years : Nat) := equity && decide (1 ≤ years)
def siblingDeferral (years : Nat) := decide (1 ≤ years)

--@ 33024 33033 7806 | 同住兄弟姐妹有满一年居住却无权益，单此不阻却住宅计入或无令留置，但出售后生前清偿可暂缓 | 固定入院紧邻一年且仍合法居住，其他保护亲属及困难不存在，已过至少三个月保护，非死后追偿
theorem siblingDifference (years : Nat) :
    siblingHome false years = false ∧ siblingDeferral years = true ↔ 1 ≤ years := by simp [siblingHome,siblingDeferral]

--@ 33024 | 住宅保护中同住子女满21岁后仍可依失明或永久残障分支，不能仅按年龄判断 | 无同住配偶，未讨论另行两年照护分支
theorem adultChild (blind permanent : Bool) :
    familyClaim false 21 blind permanent = (blind || permanent) ∧ familyClaim false 20 false false = true := by decide +revert

def spouseFlags (sameFacility onlyOneLong : Bool) :=
  (!sameFacility && !onlyOneLong, !sameFacility && onlyOneLong)

--@ 7852 7853 7867 | 一方预计连续入住至少30天，社区配偶收入不并入，但资产仍合并评估。同住一长期机构不得类推 | 仅比较这两种配偶情境，数对为收入并入、双方合并资产评估
theorem separateBases :
    spouseFlags false true = (false,true) ∧ spouseFlags true false = (false,false) := by decide

def assessment (expected : Nat) (applied approved denied : Bool) :=
  (decide (30 ≤ expected), applied && (approved || denied))

--@ 7867 7868 33019 | 一方预计连续入住30天即可请求资产评估，调整配偶额度上诉则需Standard申请与批准或拒绝通知 | 评估并非听证裁决，非申请评估通知见§21A(b)，批准拒绝分别指已收到通知
theorem appealAfterNotice :
    assessment 30 false false false = (true,false) ∧
    assessment 30 true false true = (true,true) := by decide

def billForExcess (days amount excess : Nat) (duplicate : Bool) :=
  decide (days ≤ 30 ∧ excess ≤ amount) && !duplicate

--@ 7855 7882 | 超额资产以医疗账单确定日期须在通知后三十天内降至限额，不能同一账单份额再抵收入免赔 | 固定期限内可用且核实账单，申请人其余条件合格，未排除另一直接降额路径
theorem noDoubleUse (excess : Nat) :
    billForExcess 30 excess excess false = true ∧ billForExcess 30 excess excess true = false ∧
    billForExcess 31 excess excess false = false := by simp [billForExcess]

def jointAsset (bank verified : Bool) (half : Nat) :=
  if bank && !verified then 2 * half else half

--@ 7856 7858 | 等额二人共有资产未举证时联名存款按全部计，普通共有财产默认一半，证实各半后差异消失 | 偶数价值、共同存款属520.007(B)，非520.016评估
theorem jointAccount (half : Nat) (h : 0 < half) :
    jointAsset true false half > jointAsset false false half ∧
    jointAsset true true half = jointAsset false false half := by simp [jointAsset]; omega

def accessMonth (application acquired : Nat) (missingTrustee goodFaith : Bool) :=
  max application acquired + (if missingTrustee && goodFaith then 6 else 0)

--@ 7857 | 资格信托唯一受托人失联且尽善意寻找，资产视为可得的推迟期从申请与取得孰晚算六个月 | 仅520.006(C)(2)(b)，整月同日比较，排除其他延迟条件
theorem laterAcquisition (application acquired : Nat) (h : application < acquired) :
    accessMonth application acquired true true = acquired + 6 ∧
    accessMonth application acquired true false = acquired := by simp [accessMonth,Nat.max_eq_right (Nat.le_of_lt h)]

def inTrust (nursing principal pre93 revocable qualifying : Bool) :=
  if nursing then revocable || (pre93 && qualifying) else !principal

--@ 7859 7871 7872 7873 7874 | 可撤销信托持有的主要住所不能统一算入。社区个人排除，护理机构居民在1993年8月11日两侧均按相应信托条款计入 | 附旧制Medicaid qualifying trust个案，固定无联邦冲突，未处理新制不可撤销信托
theorem residenceContext (pre93 : Bool) :
    inTrust true true pre93 true false = true ∧ inTrust false true pre93 true false = false ∧
    inTrust false false pre93 true false = true ∧ inTrust true true true false true = true := by decide +revert

def reportTransfer (recipient real personal : Bool) := recipient && (real || personal)

def rehabTransfer (institution residentTransfer spouseTransfer below inPeriod : Bool) :=
  institution && (residentTransfer || spouseTransfer) && below && inPeriod

--@ 33028 33029 7869 7870 | 受助人转让财产权须通知，不等于总须拒付。配偶在回溯期内低价转让也可能触发护理机构支付限制 | 机构居民可计资产，排除合价视同、法定例外、补救及困难，联邦法优先，其他给付不因此失格
theorem transferNotPenalty :
    reportTransfer true false true = true ∧ rehabTransfer true true false false true = false ∧
    rehabTransfer true false true true true = true ∧
    rehabTransfer true true false true false = false := by decide

def recovery (newRule institution aged55 requiredServices : Bool) :=
  institution || (aged55 && (!newRule || requiredServices))

--@ 33033 7733 7805 | 若沿用两轨旧式55岁全服务筛选，2024年8月1日起死亡的误入集恰是非机构路径、受助时满55且服务不属联邦必追范围 | 对比§31(b)与(b½)服务范围，均为1993年10月起正确给付，固定无§31(e)等排除，未断言实际错误追偿
theorem narrowedEstate (institution aged55 requiredServices : Bool) :
    (recovery false institution aged55 requiredServices && !recovery true institution aged55 requiredServices)
      = (!institution && aged55 && !requiredServices) := by decide +revert

/-
  Dates are valid YYYYMMDD order keys. The service was supplied in 2023.
  institution is the full statutory institutional branch, fixed to cases satisfying
  both §31(b)(1) and §31(b½)(i), or satisfying neither. This is a restriction
  on the facts, not a general equivalence of those branches. The latter refers
  to 42 USC 1396p(a)(1)(B)(i). For these post-1993 services, (b)(2) is subsumed
  by (b)(3). Section 31(a) (deaths before 1995-04-01) is outside this comparison.
  It is not a test of mere physical presence. requiredServices includes the federal
  recovery mandate. age is measured when assistance was received.
-/
def byDeath (death age : Nat) (institution requiredServices : Bool) :=
  recovery (decide (20240801 ≤ death)) institution (decide (55 ≤ age)) requiredServices

--@ 33033 | 固定受助时57岁社区普通门诊账单，无入住或长期支持关联，死亡日由2024年7月31日移至次日即脱离§31年龄分支 | 2023年按服务付费，非Medicare分担，无遗属、困难或其他排除，非实际个案
theorem augustBoundary :
    byDeath 20240731 57 false false = true ∧
    byDeath 20240801 57 false false = false := by decide

--@ 33033 7733 7805 | 对适用死亡日逐一比较旧规章的全服务年龄筛选与修法，误入当且仅当死亡日在20240801当日或之后且不在机构分支、受助满55、服务不属联邦必追项目 | 2023年已正确给付，死亡日有效且晚于当年，机构标记含两版全部法定条件，无独立豁免、暂停、减免及§31(e)排除
theorem staleRuleExact (death age : Nat) (institution requiredServices : Bool)
    :
    (20240101 ≤ death ∧ recovery false institution (decide (55 ≤ age)) requiredServices = true ∧
      byDeath death age institution requiredServices = false) ↔
    (20240801 ≤ death ∧ institution = false ∧ 55 ≤ age ∧ requiredServices = false) := by
  cases institution <;> cases requiredServices <;> simp [byDeath,recovery] <;> omega

def distributionCap (copiesOmitted authorized : Bool) (distribution claim : Nat) :=
  if copiesOmitted && authorized then min distribution claim else 0

--@ 33033 33034 | 未寄送遗嘱认证文件时受分配人责任仍以可追偿为前提，且受分配额限制。新制排除账单不能仅因缺件恢复 | 单一收款者与单一请求，计算最高暴露金额，不推实付
theorem omittedCopies (received due : Nat) :
    distributionCap true (recovery true false true false) received due = 0 ∧
    distributionCap true true received due ≤ received := by simp [distributionCap,recovery]; omega

def insuranceBar (permanent notice onAdmission qualifiedEver : Bool) :=
  permanent && notice && onAdmission && qualifiedEver

--@ 33036 7806 7808 | 永久入住及告知不返家者，入院当日有保与购入或后来达标须并存，入院后才买不满足 | 分别检验§33对§§31至32及515.012、515.014对出售追偿的共同充分事实，限护理费用
theorem insuredAtAdmission (ever : Bool) :
    insuranceBar true true true ever = ever ∧ insuranceBar true true false ever = false := by decide +revert

def lifetimeBar (permitted judgment incorrect : Bool) := !(permitted || (judgment && incorrect))

--@ 33037 | 生前就Medicaid设负担，若无秘书许可，仅有错误给付事实而无法院判决仍不够 | 限§34例外门槛，不能反推例外成立即必须留置
theorem noJudgment (incorrect : Bool) :
    lifetimeBar false false incorrect = true ∧ lifetimeBar false true incorrect = !incorrect := by decide +revert

def deductible (countable standard : Nat) := 6 * (countable - standard)
def weeklyScaled (weekly : Nat) := weekly * 4333
def rooms (meals : Bool) (quarters actual : Nat) (proof : Bool) :=
  let standard := if meals then quarters*3 else quarters
  if proof && decide (standard < actual) then actual else standard

--@ 7860 | 平均周收入换算月收入用4.333，误用4倍少算恰为周收入的333千分之一 | 非按月领取，统一放大千倍，不含取整
theorem weeks (weekly : Nat) :
    weeklyScaled weekly - 4000*weekly = 333*weekly := by unfold weeklyScaled; omega

--@ 7861 | 月房租400美元在实际开支250美元有据时，纯出租可按250扣，含膳宿仍按300标准 | 毛额为四倍quarters，仅商费
theorem documentedRoom :
    rooms false 100 250 true = 250 ∧ rooms true 100 250 true = 300 ∧ rooms false 100 250 false = 100 := by decide

def communityDouble (earned unearned : Nat) :=
  2*(unearned-20) + (earned - (20-unearned) - 65)

--@ 7862 7863 7864 | 社区普通20美元扣减先作用于非劳动所得，余量转劳动所得再扣65及半数，双扣20的错误改变结果 | 结果为可计收入两倍，不属社区配偶或特殊PCA扣减，不考虑其他扣减
theorem oneDisregard (earned : Nat) (h : 85 ≤ earned) :
    communityDouble earned 20 = communityDouble earned 0 + 20 := by unfold communityDouble; omega

def earningsLTC (gross work : Nat) := gross - 11 - work
def colaExempt (community verified adjusted : Bool) := community && verified && !adjusted

--@ 7865 7862 | 长期机构工资可用11美元标准及列举工资代扣费用，不能改套普通社区65美元扣减 | 选择使用两项允许扣减，单位美元
theorem institutionalDeduction (work : Nat) :
    earningsLTC (work+65) work = 54 := by unfold earningsLTC; omega

--@ 7866 | 社区居民可验证的社保生活费增额只在下一次FPL调整之前享受本项排除 | 仅增加部分，非排除全部社保
theorem colaWindow (adjusted : Bool) :
    colaExempt true true adjusted = !adjusted ∧ colaExempt true false adjusted = false := by decide +revert

def overRate (countable rate : Nat) : Prop := rate < countable - 7280

--@ 7875 7876 7877 7878 7880 | 长期机构扣除72.80美元后超过公共费率方走六个月免赔，恰好多一分时金额为费率加一分的六倍 | 全部以分为单位，除个人需要额外无其他一般扣减，按可计收入计算，不从已扣额重复扣
theorem oneCentOver (rate : Nat) :
    ¬overRate (rate+7280) rate ∧ overRate (rate+7281) rate ∧
    deductible (rate+7281) 7280 = 6*(rate+1) := by unfold overRate deductible; omega

def period (monthsBack : Nat) (expenses otherwiseOK : Bool) :=
  decide (monthsBack ≤ 3) && (decide (monthsBack = 0) || (expenses && otherwiseOK))
def reportChange (beforeMet during incomeDelta : Bool) := (beforeMet || during) && incomeDelta
def stillIn (start now : Nat) := decide (start ≤ now ∧ now < start + 6)

--@ 7879 7881 7884 | 免赔期回溯三个月需承保费用和其他资格，六个月期内即使已达标仍须报告变动，期末不自动延续 | 月序12为申请月，9至14为选定期间，变动为收入变化
theorem backPeriod :
    period 3 true true = true ∧ period 3 false true = false ∧ period 4 true true = false ∧
    reportChange false (stillIn 9 14) true = true ∧ stillIn 9 15 = false := by decide

def admissibleBill (thirdParty coveredType priorUsed otc receipt ordinaryProof : Bool) :=
  !thirdParty && coveredType && !priorUsed && (if otc then receipt else ordinaryProof)

--@ 7882 7883 7885 33038 | 非处方药只交一般证明仍不够，另有保险负担也不能用于达标。已用于达标部分不得支付 | 其他账单条件齐备、无待付余额争议，保险实际负有付款责任，限定非处方药收据路径
theorem receiptRequired (liable receipt : Bool) :
    admissibleBill liable true false true receipt true = (!liable && receipt) ∧
    admissibleBill false true true true true true = false := by decide +revert

def costScreen (copay : Nat) (common : Bool) (lowest premium : Nat) :=
  decide (copay = 0) && (common || decide (100 * premium ≤ 3 * lowest))

def aboveCap (common : Bool) (lowest premium : Nat) :=
  !common && decide (3 * lowest < 100 * premium)

--@ 33024 7780 7886 7781 7887 | 法条许可设共付不表示已征。两轨明文无共付，保费另有一般3%上限且排除CommonHealth | 无共付与正保费可并存，最低适用月收入1000，规章保费转引差异另列
theorem premiumNotCopay :
    costScreen 0 false 1000 30 = true ∧ costScreen 1 false 1000 30 = false ∧ aboveCap false 1000 31 = true ∧
    aboveCap true 1000 31 = false ∧ 0 < (30 : Nat) := by decide

/- Claims, remedies, nondiscrimination and delivery -/
def futurePart (benefits past future : Nat) := min (benefits-past) future

--@ 33020 | 既往医疗分配不足时可向未来医疗分配主张的缺口，足额即无该缺口 | 已明确分配，单一按服务付款，无分配争议，不计费用分摊及其他求偿
theorem futureReach (benefits past future : Nat) :
    0 < futurePart benefits past future ↔ past < benefits ∧ 0 < future := by unfold futurePart; omega

def subrogationDefect (providerPaid reimbursed elapsed : Nat) (insists : Bool) :=
  decide (providerPaid < reimbursed ∨ 60 < elapsed) || insists

--@ 33021 | 代位请求即使60日内答复且报销部分不超部门实付，也不能要求受助人书面授权 | 固定可代位的保险人，仅检验部门付款对应部分和查询时限
theorem noExtraAuthorization (paid : Nat) (requiresConsent : Bool) :
    subrogationDefect paid paid 60 requiresConsent = requiresConsent := by simp [subrogationDefect]

def aidDate (linked : Bool) (aid medical : Nat) :=
  if linked then aid else medical
def retro (monthsBefore : Nat) (consistent eligibleThen : Bool) :=
  decide (0 < monthsBefore ∧ monthsBefore ≤ 3) && consistent && eligibleThen

--@ 33032 | 指定经济援助被拒仍依其申请日计算，前三个月给付还要服务当时具备资格 | 仅118A或6章131对应申请及Title XIX一致，按申请月非90天倒推
theorem deniedAid (aid med : Nat) (eligible : Bool) :
    aidDate true aid med = aid ∧ retro 3 true eligible = eligible ∧ retro 4 true true = false := by
  simp [aidDate,retro]

def proprietor (own directIndirectCount : Nat) := decide (0 < own ∧ 1 < directIndirectCount)
def protectedBilling (sole proof : Bool) := sole && proof

--@ 33039 | 持有一家机构权益已有比例责任，跨机构抵销权限还要持有一家以上，间接权益也计 | 机构提供者和正份额，负债已确定，仅测跨机构抵销门槛
theorem offsetOwners (owned : Nat) (h : 0 < owned) :
    proprietor owned 1 = false ∧ proprietor owned 2 = true := by simp [proprietor,h]

--@ 33039 33052 | 仅因行政或笔误且充分证明才获参与资格判断中的账单保护，该保护不能取代同意承担前手超付义务 | §46A限§36及39至46违例认定，不推民刑普遍免责
theorem soleMistake (proof assumePast : Bool) :
    (protectedBilling true proof && assumePast) = (proof && assumePast) ∧
    protectedBilling false true = false := by decide +revert

def oversight (standards maintained copies violation society board : Bool) :=
  standards && maintained && copies && (!violation || (society && board))

--@ 33040 33060 | 既建且维持参与标准并分发规范后，发现违例仍须通知职业团体及许可机关双方 | 限§37和§52这些管理职责，未评价制裁强度
theorem bothRegulators (society board : Bool) :
    oversight true true true true society board = (society && board) := by decide +revert

def sampling (bills verified : Nat) : Prop := bills ≤ 10 * verified

--@ 33041 | 向受助人核实账单的最低份数为十分之一向上取整，不能截尾 | 限数量下界，仍须统计抽样核查准确性
theorem roundUp (bills verified : Nat) :
    sampling bills verified ↔ (bills+9)/10 ≤ verified := by unfold sampling; omega

def lateDenial (months lead : Nat) (otherPayer fraud : Bool) :=
  decide (12 < months) && (fraud || (otherPayer && decide (15 ≤ lead)))

--@ 33042 | 行为健康已付账单第13个月仅因预期第三方付款追溯拒付，提前14日与15日不同 | 仅(c)(ii)及(d)，排除其他事由，不解释恰满十二个月
theorem payerNotice (lead : Nat) :
    lateDenial 13 lead true false = true ↔ 15 ≤ lead := by simp [lateDenial]

def knowingOmission (duty known material affected purpose : Bool) :=
  duty && known && material && affected && purpose

--@ 33043 | 仅沉默的遗漏分支须有披露义务与援助或付款目的，即使知情且对资格重大亦然 | 不含积极虚假陈述，不依据规章推并罚
theorem nondisclosure (duty purpose : Bool) :
    knowingOmission duty true true true purpose = (duty && purpose) := by decide +revert

def fineWithin (provider : Bool) (fine : Nat) : Prop := fine ≤ if provider then 10000 else 5000

--@ 33044 | 满足同一§40行为要件时罚金上限差额对应5001至10000美元 | 提供可付款物品或服务者对其他人，仅整美元上限，非最低刑或并罚判断
theorem distinctCeilings (fine : Nat) :
    fineWithin true fine ∧ ¬fineWithin false fine ↔ 5001 ≤ fine ∧ fine ≤ 10000 := by
  simp [fineWithin]; omega

def remunerationOut (discount disclosed reflected bonaFide : Bool) :=
  (discount && disclosed && reflected) || bonaFide

--@ 33045 | 价款减让仅披露而未适当反映于申报成本或收费不足适用明文除外 | 排除真正雇用例外，未判断是否具备回扣犯罪要件
theorem disclosedDiscount (shown : Bool) :
    remunerationOut true true shown false = shown := by decide +revert

def concern (knowinglyWillfully : Bool) (rate charge : Nat) (extraGift admission : Bool) :=
  (knowinglyWillfully && decide (rate < charge),knowinglyWillfully && extraGift && admission)

--@ 33047 33048 | 即使正式收费不高于法定费率，另索捐赠作为入院条件仍可触发独立禁令 | 明知故意，限适格医院或养老机构，第一项仅核不含礼物的服务账单，不推排斥竞合
theorem extraDonation (rate : Nat) :
    concern true rate rate true true = (false,true) := by simp [concern]

def filedSuffolk (district superior : Bool) := district || superior

--@ 33050 | 本章诉讼在Suffolk县地区法院或高等法院任一即可满足本项场所授权 | 分别假定其他管辖条件具备，非排他管辖
theorem forumChoice :
    filedSuffolk true false = true ∧ filedSuffolk false true = true ∧ filedSuffolk false false = false := by decide

def adminContract (feasible federal authorizedCorp : Bool) :=
  (feasible && (federal || authorizedCorp), authorizedCorp)

--@ 33057 | 可行时行政职能可交联邦机关，承保合同明文授权另指获准营业公司 | 只比较这两句明示的对象，不否定其他权限
theorem underwriter :
    adminContract true true false = (true,false) ∧ adminContract true false true = (true,true) := by decide

def duplicateControl (paidTwice : Bool) (amount limit : Nat) :=
  !paidTwice && decide (amount ≤ limit)
def recognize (format codes : Bool) := format && codes

--@ 33058 33068 | 合规格式及编码应予受理，与禁止同项重复付款并存，未超过费表也不能免重复检查 | 电子申报符合全国标准，独立支付政策仍适用
theorem acceptNotPay (fee : Nat) :
    recognize true true = true ∧ duplicateControl true fee fee = false ∧
    duplicateControl false (fee+1) fee = false := by simp [recognize,duplicateControl]

def stepException (contra ineffective priorTrial stopped stable likelyHarm : Bool) :=
  contra || ineffective || (priorTrial && stopped) || (stable && likelyHarm)
def deemed (urgent : Bool) (hours businessDays : Nat) :=
  if urgent then decide (24 < hours) else decide (3 < businessDays)

--@ 33059 | 已稳定且换药可能伤害是独立阶梯治疗例外，不能强求既往失败试用 | §51A(c)法定证据齐备，既往试用含同药理类别或机制
theorem stableRoute (harm : Bool) :
    stepException false false false false true harm = harm ∧
    stepException false false true true false harm = true := by decide +revert

--@ 33059 | 补齐必要性资料后25小时仅过一个工作日仍未获答复，显著风险者已触发视为准许，普通请求尚未 | §51A(d)无实际答复，按完整小时及工作日分别给值
theorem stepSilence :
    deemed true 25 1 = true ∧ deemed false 25 1 = false ∧ deemed false 96 4 = true := by decide

def optional2002 (optional plan demo : Bool) := optional && (plan || demo)

--@ 33061 | 2002年1月1日仅列于示范项目的联邦可选成人服务也在历史基准内 | 仅§53首句，不据此声称旧项目仍独立运营
theorem demonstrationOnly (opt : Bool) :
    optional2002 opt false true = opt ∧ optional2002 opt false false = false := by decide +revert

def metGoal (a b : Bool) := if a || b then 1 else 0

--@ 33062 | 年报至少达成一项目标的人数按人计，同人两项达标与分属两人结果不同 | 假设仅两项目标，不意味着激励必须发放
theorem countPeople :
    metGoal true true + metGoal false false = 1 ∧ metGoal true false + metGoal false true = 2 := by decide

def pharmacyUse (enrolled designated : Bool) := !enrolled || designated

--@ 33064 33086 | 可通知更换初级医生不等于在受限项目中更换指定药房 | 固定过量用药管理项目已适用，药房尚未依规变更，检查两个条件
theorem primaryDistinction (notified designated : Bool) :
    (notified && pharmacyUse true designated) = (notified && designated) := by decide +revert

def omitName (advisory opts : Bool) := advisory && opts

--@ 33066 | 2025年修订后年报名单可依成员咨询委员会成员选择省略姓名，不能自动省略所有成员 | 2025年8月5日以后文本，仅是否可省姓名，不推其他栏目
theorem optOut (opts : Bool) :
    omitName true opts = opts ∧ omitName false opts = false := by decide +revert

def recognitionBar (stateSpouse otherwise federalDenial : Bool) :=
  stateSpouse && otherwise && federalDenial

--@ 33067 | 州法认可配偶且原本可得给付，不得以联邦不承认同性婚姻为由拒发 | 反事实阻却，1 USC 7已修订，不预设现行联邦法拒认
theorem spouseRecognition :
    recognitionBar true true true = true ∧ recognitionBar true false true = false := by decide

def nonMedicareDay (partA fee hmo : Bool) := !(partA && (fee || hmo))

--@ 33069 | 养老院按非Medicare人日计费，Part A经HMO支付同样排除，只剔除按服务计费会高估 | 单个已核病人日，支付模式互斥
theorem medicareHMO :
    nonMedicareDay true false true = false ∧ nonMedicareDay true true false = false ∧
    nonMedicareDay false false true = true := by decide

def acute (teaching licensed : Bool) (named total : Nat) :=
  teaching || (licensed && decide (total < 2*named))
def hsn (hospital submitted approved resident : Bool) := hospital && submitted && approved && resident

--@ 33070 33098 33076 | 普通持证医院列举床位恰半不达多数，过半仍不得以外州居民服务向安全网基金申领 | 排除特别教学医院，按真实已核无保或保障不足账单，仅医院渠道
theorem bedsAndResidency :
    acute false true 50 100 = false ∧ acute false true 51 100 = true ∧
    hsn (acute false true 51 100) true true false = false := by decide

def actingDirector (absent vacant disabled qualified named : Bool) :=
  (absent || vacant || disabled) && qualified && named

--@ 33071 33072 | 基金由安全网办公室管理，主任缺席时合格且获指定的代理主任可行使同等职责，无需职位空缺 | 正任缺席未终结，指定为秘书裁量，机构资格须满足
theorem officeContinues (qualified : Bool) :
    actingDirector true false false qualified true = qualified ∧
    actingDirector false false false true true = false := by decide +revert

def legislation (approvalDate effective : Nat) : Prop := max approvalDate 20251001 ≤ effective

--@ 33073 | 医院分摊中间文本的起点是全部必要联邦批准与2025年10月1日孰晚 | 仅过渡起点，限2027年10月1日前，日期编码YYYYMMDD，不断言批准实日
theorem laterApproval (approval day : Nat) :
    legislation approval day ↔ approval ≤ day ∧ 20251001 ≤ day := by unfold legislation; omega

def ambulanceNet (gross badDebt charity discounts : Nat) := gross - badDebt - charity - discounts

--@ 33074 | 非公共急救车分摊按急救扣减净额占比，两个服务商毛额相同仍可产生不同份额 | 仅两家，州总净额为正，三项扣减不重叠，交叉乘法核1比2
theorem ambulanceShares :
    2 * ambulanceNet 100 10 20 30 = ambulanceNet 100 0 0 20 ∧
    0 < ambulanceNet 100 10 20 30 := by decide

def assessmentFund (allApproved : Bool) (annual total : Nat) :=
  allApproved && decide (annual = total)

--@ 33075 | 管理组织按月支付不表示年度合计仅需达到总额下界，超过一单位亦不等于法定总额 | 联邦批准具备，annual为所有适用组织年度合计
theorem exactAssessment (total : Nat) :
    assessmentFund true total total = true ∧ assessmentFund true (total+1) total = false := by simp [assessmentFund]

def preReview (before delivery license eligibility : Bool) :=
  before && (delivery || license || eligibility)

--@ 33078 | 实施前审查权也涵盖仅识别合格者的政策，不要求同时涉及给付或许可 | 行政办公室内机关，限本款事前授权
theorem eligibilityPolicy (prior : Bool) :
    preReview prior false false true = prior := by decide +revert

def delegateOrdinary (sectionNo : Nat) : Prop := 64 ≤ sectionNo ∧ sectionNo ≤ 75

--@ 33085 | §76所列第二段授权含75不含76本身，不能凭此递归转授指定权 | 仅整数节号的64至75区间，不推其他授权来源
theorem delegationBoundary :
    delegateOrdinary 64 ∧ delegateOrdinary 75 ∧ ¬delegateOrdinary 76 := by simp [delegateOrdinary]

def video (contracted inPerson fitting timely : Bool) :=
  (contracted && inPerson && fitting, !timely)

--@ 33088 | 远程服务适宜且线下本已涵盖，仍可同时发生请求后无法及时线下就医的网络不足 | 定义含纯音频，固定两义务均适用的签约计划，第二位仅示明确不足
theorem telehealthNetwork :
    video true true true false = (true,true) ∧ video true false true true = (false,false) := by decide

def timelySickle (dueYear : Bool) (monthDay : Nat) (priorYears : Nat) :=
  dueYear && decide (monthDay ≤ 1115 ∧ priorYears = 2)

--@ 33090 | 两年一次的镰状细胞病审查报告即使11月15日提交，仅审查前一年也不足 | 2022 c.126 §67所增§80，非同号另一条，固定报告年
theorem biennialData :
    timelySickle true 1115 2 = true ∧ timelySickle true 1115 1 = false ∧
    timelySickle true 1116 2 = false := by decide

def behavioral (dsm icd necessary : Bool) := (dsm || icd) && necessary
def parity (age : Nat) (ordinary epsdt : Bool) := ordinary || (decide (age < 21) && epsdt)

--@ 33091 33092 | 现版ICD单独收录足以过医学必要治疗的病种门槛，EPSDT满足平价的特别途径在21岁截止 | 非歧视义务仍在，EPSDT指满足列举联邦要求，不推豁免批准状态
theorem parityNotCatalog :
    behavioral false true true = true ∧ parity 20 false true = true ∧ parity 21 false true = false := by decide

def standingOrder (vitamin practitioner physician registered designated : Bool) :=
  (if vitamin then physician else practitioner) && registered && designated
def immunity (goodFaith gross willful : Bool) := goodFaith && !gross && !willful

--@ 33093 33094 | 非处方口服避孕药与产前维生素常备医嘱开具者分别要求执业人员和医师，均另需登记及指定 | 仅§83(b)与§84(b)权限，依法登记且获指定的非医师假设，不处理其他开具途径
theorem ordersDiffer (reg designated : Bool) :
    standingOrder false true false reg designated = (reg && designated) ∧
    standingOrder true true false reg designated = false := by decide +revert

--@ 33093 33094 | 两类常备医嘱下善意调配药师仅在无重大过失且无故意不当时享该保护 | 固定适格药师、服务对象、药品和一致执行医嘱，仍须向适格项目申报
theorem immunityScreen (gross willful : Bool) :
    immunity true gross willful = true ↔ gross = false ∧ willful = false := by simp [immunity]

def baseCost (base rate : Nat) : Prop := base < rate ∧ rate ≤ base + 2
def requiredSupport (risk24 ideation aggressive exit registered : Bool) :=
  risk24 && (ideation || aggressive || exit || registered)

--@ 33095 | 2026定价年度按已过去日历年，2024成本满足两年限制，2023太早 | 2025年10月1日生效后持证专业护理机构，不裁判当年尚未报告成本
theorem rateYear :
    baseCost 2024 2026 ∧ ¬baseCost 2023 2026 := by simp [baseCost]

--@ 33096 | 需全天一对一看护的离院寻行者仅此项即可入列，不能要求同时具备攻击行为 | 只证法定最低列举，其他风险群体仍可纳入
theorem listedRisk (aggressive : Bool) :
    requiredSupport true false aggressive true false = true := by decide +revert

def directAgency (eligibleProgram stateAgency participation : Bool) :=
  eligibleProgram && stateAgency && participation

--@ 33097 | 2025年8月5日起对本州其他机关直接付款授权仍取决于机关认定满足项目参与条件 | 含适用的惩教设施，非自动付款命令
theorem correctionalClaim (conditions : Bool) :
    directAgency true true conditions = conditions ∧ directAgency true false true = false := by decide +revert

/- Program-specific conditions. Immigration examples are snapshots only.
   For federal changes affecting coverage from October 2026 see EOM 26-10. -/
def nationalClass (naturalized outlying parentNational : Bool) :=
  naturalized || (outlying && parentNational)
def exemptDocuments (citizenOrNational entitledMedicare newbornEligibleMother : Bool) :=
  (citizenOrNational && entitledMedicare) || newbornEligibleMother

--@ 7756 7757 7833 7834 | 两轨将符合定义的非公民国民纳入该规章分类，享有Medicare资格即可免递交身份核实材料，不必已领取 | 限出生在指定外岛且父母一方为非公民国民路径，非一般国籍判断
theorem verificationCategory (eligible : Bool) :
    exemptDocuments (nationalClass false true true) eligible false = eligible ∧
    exemptDocuments false false true = true := by decide +revert

def immigrantClass (qualified barred lawfulOther : Bool) := qualified || barred || lawfulOther
def standardListed (age : Nat) (pregnant : Bool) := decide (age < 21) || pregnant

--@ 7758 7835 7761 7838 | 两轨受限合格非公民仍列合法在场，Standard所列未满21与妊娠两项不能合取 | 仅固定库2022分类及年龄孕期文本，分别固定相应类别和财务条件，不判2026年10月联邦变更后最终资格
theorem distinctStatus (pregnant : Bool) :
    immigrantClass false true false = true ∧ standardListed 20 pregnant = true ∧
    standardListed 21 pregnant = pregnant := by decide +revert

def proofFallback (days : Nat) (noProof cmsP pregnancy : Bool) :=
  decide (90 < days) && noProof && (cmsP || pregnancy)

--@ 7759 | 非豁免申请人逾90天未交公民身份证明仍须测试儿童计划或妊娠Standard的替代项 | 504.004(A)(2)请求后，固定匹配未果且各替代项其他条件均纳入输入
theorem fallbackAfterRequest (child preg : Bool) :
    proofFallback 91 true child preg = (child || preg) ∧
    proofFallback 90 true child preg = false := by decide +revert

def passport (unlimited expired : Bool) := (unlimited,expired && unlimited)

--@ 7837 | 过期本身不排除未受限制签发的美国护照或护照卡作双重证明 | 数对为通过此路径与虽过期仍通过，不评受限证件其他路径
theorem passportExpiry :
    passport true true = (true,true) ∧ passport false true = (false,false) := by decide

def adultCommon (age pct : Nat) (disabled hiv standard : Bool) :=
  decide (21 ≤ age ∧ age ≤ 64) && !standard && (disabled || (hiv && decide (pct ≤ 200)))
def carePlus (age pct : Nat) (standard medicare : Bool) :=
  decide (21 ≤ age ∧ age ≤ 64 ∧ pct ≤ 133) && !standard && !medicare

--@ 7762 7764 7768 7771 | 在普通MAGI为134%、残障成人家庭口径200%的同一21岁HIV阳性人，CommonHealth可过收入分支，CarePlus不能 | 按506.002两种户定义已算好比例，适格公民，非Standard，非Medicare，其他条件固定，未推两户必然不同
theorem coverageBases :
    adultCommon 21 200 false true false = true ∧ adultCommon 21 201 false true false = false ∧
    carePlus 21 134 false false = false ∧ carePlus 21 133 false true = false := by decide

def familyBand (income : Nat) : Prop := 150 < income ∧ income ≤ 300
def limitedChild (age income : Nat) : Prop := age ≤ 18 ∧ income ≤ if age = 0 then 200 else 150

--@ 7765 | 公民儿童Family Assistance概述所列高收入段含300%而不含150% | 仅505.005(A)(1)的MAGI比较，未裁决其他类别或低收入段
theorem upperChildBand :
    ¬familyBand 150 ∧ familyBand 300 ∧ ¬familyBand 301 := by simp [familyBand]

--@ 7766 | 其他非公民儿童Limited文本中满一岁当年收入界限从200%降至150%，漏区恰为151至200整百分点 | 固定库(B)(1)(a)，仅分类后的家庭MAGI年龄比较
theorem infantThreshold (pct : Nat) :
    limitedChild 0 pct ∧ ¬limitedChild 1 pct ↔ 151 ≤ pct ∧ pct ≤ 200 := by simp [limitedChild]; omega

def qmb (pct : Nat) : Prop := pct ≤ 190
def slmb (pct : Nat) : Prop := 190 < pct ∧ pct ≤ 210
def qi (pct : Nat) : Prop := 210 < pct ∧ pct ≤ 225

--@ 7767 7770 7847 7848 | Medicare储蓄计划交叉引用后的三个收入区间在225%以内无缝且互斥 | 固定有Part A待遇、适用通用条件与配偶收入，未计QI资金封顶或其他排除，不重复加法定忽略额
theorem savingsPartition (pct : Nat) :
    ((qmb pct ∨ slmb pct ∨ qi pct) ↔ pct ≤ 225) ∧
    ¬(qmb pct ∧ slmb pct) ∧ ¬(slmb pct ∧ qi pct) ∧ ¬(qmb pct ∧ qi pct) := by
  unfold qmb slmb qi; omega

def qiRetro (months : Nat) (capReached medicaid : Bool) :=
  decide (1 ≤ months ∧ months ≤ 3) && !capReached && !medicaid

--@ 7848 | QI三个月追溯窗口仍排除到达支出上限年度及回溯期已享州计划Medicaid者 | 仅(B)(3)(a)，合格不表示必然追溯
theorem priorYearCap (priorPlan : Bool) :
    qiRetro 3 true priorPlan = false ∧ qiRetro 3 false priorPlan = !priorPlan := by decide +revert

def incomeWithTransfer (wages pretax shifted : Nat) (aimsForEligibility : Bool) :=
  wages - pretax + if aimsForEligibility then shifted else 0

--@ 7772 7773 7775 7776 | 家庭工资扣税前项后加回以取得资格为主要目的而转移的收入，不能再加入收到的子女抚养费 | 两种家庭口径的共同计算，工资足额、转移额已知、仅这些收入，无其他扣减
theorem incomeCorrection (gross pretax shift support : Nat) (h : 0 < support) :
    incomeWithTransfer gross pretax shift true = gross - pretax + shift ∧
    incomeWithTransfer gross pretax shift true < gross - pretax + shift + support := by simp [incomeWithTransfer,h]

def januaryBase (previous updated : Nat) (verified fplAdjusted : Bool) :=
  if verified && !fplAdjusted then previous else updated

--@ 7777 | 可核验的一月社保调整在后续FPL调整前沿用调整前数，提前使用新数多计增额 | 仅由COLA引起上涨，未处理其他变化
theorem colaAmount (base delta : Nat) :
    (base+delta) - januaryBase base (base+delta) true false = delta := by simp [januaryBase]

def cmsChargeOption (pct : Nat) (exempt : Bool) := decide (300 < pct) && !exempt
def assistStandard (standard excluded kaileigh : Bool) := (standard && !excluded) || kaileigh

--@ 7778 | CMSP家庭收入恰达300%不得收月保费，超过后才可能提供滑动缴费选项 | 尚须核具体豁免，允许并非必收，不套用其他计划150%一般线
theorem cmsPremium (exempt : Bool) :
    cmsChargeOption 300 exempt = false ∧ cmsChargeOption 301 exempt = !exempt := by decide +revert

--@ 7779 | 保费补助范围不能将Standard一概纳入，505.002(F)(1)(d)另排除而Kaileigh项目单列 | 限506.012(A)覆盖类型初筛，未计保险与支付标准
theorem premiumAssistance :
    assistStandard true true false = false ∧ assistStandard true false false = true ∧
    assistStandard false false true = true := by decide

def scopeChoice (mspOnly : Bool) := (!mspOnly,true)
def retroEligible (startBack : Nat) (care qualified : Bool) :=
  decide (1 ≤ startBack ∧ startBack ≤ 3) && care && qualified

--@ 7839 7840 | 仅选MSP评估不能默认同时审Standard，通常全面审查下曾有合格医护才可用追溯途径 | 数对为普通范围和储蓄评估，519.002(A)(3)(a)按月且可追溯非当然
theorem scopeBeforeDate :
    scopeChoice true = (false,true) ∧ scopeChoice false = (true,true) ∧
    retroEligible 3 true true = true ∧ retroEligible 3 true false = false := by decide

def disabledChildSSI (age onset : Nat) (caused otherwise : Bool) :=
  decide (18 ≤ age ∧ onset < 22) && caused && otherwise

--@ 7842 | 成年残障子女因子女保险给付失去SSI，失明或残障须在22岁前发生且无该给付本仍合格 | 1987年7月1日后法定待遇增加等条件成立，仅(A)
theorem onsetCut (otherwise : Bool) :
    disabledChildSSI 26 21 true otherwise = otherwise ∧ disabledChildSSI 26 22 true otherwise = false := by decide +revert

def communityThreshold (couple : Bool) (income assets : Nat) : Prop :=
  income ≤ 100 ∧ assets ≤ if couple then 3000 else 2000

--@ 7843 7846 7850 | 65岁以上社区Standard一般财务线、Limited转引与Family Assistance列举路径均需区分单人与同居夫妇，收入100%时资产差集为2001至3000美元 | 分别固定适格身份，仅所列初筛，排除照护者特例、降资与免赔额补救
theorem communityAssets (value : Nat) :
    communityThreshold true 100 value ∧ ¬communityThreshold false 100 value ↔
    2001 ≤ value ∧ value ≤ 3000 := by simp [communityThreshold]; omega

def institutionalCategory (age : Nat) (disabled pregnancy : Bool) :=
  decide (age < 21 ∨ 65 ≤ age) || disabled || pregnancy

--@ 7844 | 机构居民21至64岁未满足Title XVI残障标准仍可由妊娠通过类别项 | 仅(A)(1)，医疗必要性、缴付、资产及转让另核
theorem midlifeResident (pregnant : Bool) :
    institutionalCategory 21 false pregnant = pregnant ∧
    institutionalCategory 64 false pregnant = pregnant ∧
    institutionalCategory 65 false false = true := by decide +revert

def homeChild (age assets income : Nat) (deductibleMet : Bool) :=
  decide (age < 18 ∧ assets ≤ 2000) && (decide (income ≤ 7280) || deductibleMet)

--@ 7845 | Kaileigh居家儿童项目不计父母资产，儿童自身资产2000美元且收入72.81美元须再看是否达免赔 | 资产美元、收入美分，医疗层级、残障、居家适宜及费用条件固定
theorem kaileighDeductible (met : Bool) :
    homeChild 17 2000 7281 met = met ∧ homeChild 17 2001 7280 met = false := by decide +revert

def employedSenior (monthly six : Nat) : Prop := 40 ≤ monthly ∨ (monthly < 40 ∧ 240 ≤ six)

--@ 7849 | 65岁以上仍受雇的CommonHealth申请人当月39小时可由紧邻前六个月累计240小时满足工时要求 | 仅519.012(A)(1)(a)，不涉及未就业者旧保障年限
theorem alternativeHours (previous : Nat) :
    employedSenior 39 previous ↔ previous ≥ 240 := by simp [employedSenior]

def mic (existing : Bool) (gap : Nat) := existing && decide (gap < 6)
def refugee (pct : Nat) (deductibleMet ordinary : Bool) :=
  (decide (pct < 200) || deductibleMet) && !ordinary

--@ 7888 | MIC自2020年不接新申请，2019年底旧成员中断六个月即失连续性 | 仅原有资格及连续参保条件，其余保单条件另核
theorem micClosure :
    mic true 5 = true ∧ mic true 6 = false ∧ mic false 0 = false := by decide

--@ 7889 | 难民医疗援助文本要求低于200%或达到免赔额，恰达200%不能直接通过，仍须不符合四项通常保障 | 522.002(C)固定合格证件、申请、居住事实，不处理(D)援助期限及后续联邦变化
theorem strictPovertyLine (met : Bool) :
    refugee 200 met false = met ∧ refugee 199 false true = false := by decide +revert

def childResidence (ivE adoption originCompact residentCompact : Bool) :=
  ivE || (adoption && originCompact && residentCompact)

--@ 7890 | IV-E寄养与州资助寄养付款州不同，州资助收养的居住州路径另需两州均入约 | 固定跨州儿童，布尔只示明文居住州路径，未补写来源州入约而居住州未入约情形
theorem fosterMix :
    childResidence true false false false = true ∧ childResidence false false true true = false ∧
    childResidence false true true true = true := by decide

def managed (age : Nat) (medicare optional otherExclusion : Bool) :=
  decide (age < 65) && !medicare && !optional && !otherExclusion
def planChoice (contract serves selected available : Bool) := (contract && serves, selected && available)

--@ 7783 7784 7845 | 17岁Kaileigh参加者与有Medicare者均不受一般强制管理参保，但前者为自愿而后者属排除 | 排除其他条件与特殊计划，分别按508.001(B)及508.002(A)
theorem nonMandatory :
    managed 17 false true false = false ∧ managed 50 true false false = false ∧
    managed 50 false false false = true := by decide

--@ 7786 7787 7788 | MCO及伙伴计划名单均需签约覆盖类别及服务区域符合，PCC路径还需选择可用临床医生 | 数对为前两类名单必要组合及PCC本人选择组合，不处理未选自动分派
theorem areaAndClinician (withinArea available : Bool) :
    planChoice true withinArea true available = (withinArea,available) ∧
    planChoice false true true false = (false,false) := by decide +revert

def sco (age : Nat) (partA partB eligibleD other : Bool) :=
  decide (65 ≤ age) && partA && partB && eligibleD && !other

--@ 7790 | 65岁以上Standard自愿SCO要求已入A及B、具备D资格且无达基本水平其他险 | 服务区域与排除清单已核，D为资格非要求已投保
theorem scoParts (partB other : Bool) :
    sco 65 true partB true other = (partB && !other) ∧ sco 64 true true true false = false := by decide +revert

def network (emergency participating contract : Bool) := contract || (emergency && participating)

--@ 7791 | 行为健康急诊可由合格MassHealth参加者提供，即使无行为健康承包商协议 | 非PCC及Primary Care ACO且受承包商服务，普通服务在合同范围内
theorem additionalProvider (participant agreement : Bool) :
    (network true participant agreement && !network false participant agreement) =
      (participant && !agreement) := by decide +revert

def initialDecision (day extension : Nat) (asked info interest : Bool) : Prop :=
  day ≤ 7 ∨ (extension ≤ 14 ∧ day ≤ 7+extension ∧ (asked = true ∨ (info = true ∧ interest = true)))
def expeditedNotice (hours : Nat) (written oralEffort : Bool) :=
  decide (hours ≤ 72) && written && oralEffort

--@ 7793 | 标准拒付或限授权通知欲用足额14天延期，仅缺资料而无成员利益说明不足 | 无成员或提供者延期请求，从收到服务请求算，适用列举计划
theorem noticeExtension (beneficial : Bool) :
    initialDecision 21 14 false true beneficial ↔ beneficial = true := by simp [initialDecision]

--@ 7794 7795 | 加急内部申诉未延期须在72小时内作决定并通知，口头合理努力不能取代书面通知 | 固定已获加急，计收到申诉起，另有延期至17天途径
theorem expeditedWritten (written : Bool) :
    expeditedNotice 72 written true = written ∧ expeditedNotice 73 true true = false ∧
    expeditedNotice 72 true false = false := by decide +revert

/- Provider duties and procedural safeguards -/
def selectiveEnd (written : Bool) (lead : Nat) := written && decide (30 ≤ lead)

--@ 7459 | 选择合同生效后终止原提供者合同，提前30日但仅口头仍不合通知要求 | 部分或全部终止，原服务付款保留
theorem contractualNotice :
    selectiveEnd true 30 = true ∧ selectiveEnd false 30 = false ∧ selectiveEnd true 29 = false := by decide

def otherState (outsideUS emergency unsafeTravel usual easier : Bool) :=
  !outsideUS && (emergency || unsafeTravel || usual || easier)

--@ 7460 | 外州就医并非必须急症，惯常跨州亦列举，但美国及属地以外不适用 | 覆盖、预授权和提供者入网等其他限制固定
theorem geographyGate (emergency : Bool) :
    otherState false false false true false = true ∧ otherState true emergency true true true = false := by decide +revert

def presumptiveEnd (applicationEarly : Bool) (hospitalMonth decidedMonth : Nat) :=
  if applicationEarly then decidedMonth else hospitalMonth+1

--@ 7461 7737 | 合格医院推定给付未交完整申请到次月末，按时提前交齐则看实际资格裁决月 | 仅已确定推定资格，申请在次月结束前或完全未交，月份连续
theorem presumptiveClock (m : Nat) :
    presumptiveEnd true m (m+2) = presumptiveEnd false m (m+2) + 1 := by simp [presumptiveEnd]

def rightsOutdated (age days : Nat) := decide (18 ≤ age ∧ 90 < days)

--@ 7462 | 18岁患者书面医疗决定和拒绝治疗权说明在州法生效后第91天仍未更新已超过最长期限 | 适用列举提供者，仍有尽快更新义务
theorem directiveNotice :
    rightsOutdated 18 91 = true ∧ rightsOutdated 18 90 = false ∧ rightsOutdated 17 91 = false := by decide

def screens (age : Nat) (standard common family limited : Bool) :=
  (decide (age < 21) && (standard || common),decide (age < 21) && family,decide (age < 21) && !limited)

--@ 7723 7469 7471 7478 | 19与20岁年轻成人仍可处于儿科筛查范围，Family Assistance走PPHSD，Standard走EPSDT，Limited不在所列基层提供者一般筛查义务内 | 数组三位为两项目及450.142(A)服务要约，固定各档已参保
theorem youngAdults (age : Nat) (young : age = 19 ∨ age = 20) :
    screens age true false false false = (true,false,true) ∧
    screens age false false true false = (false,true,true) ∧
    screens age false false false true = (false,false,false) := by
  have h : age < 21 := by omega
  simp [screens,h]

def periodicBill (full results previous : Bool) := full && results && !previous

--@ 7470 7472 7474 7477 | 表外年龄补做的全套筛查拟按定期访视申报，外转检查未收齐记录或同年龄层已报均不行 | 同一提供者，全部检查已做，非定期必要访视本身无次数上限
theorem referralRecords (results prior : Bool) :
    periodicBill true results prior = (results && !prior) ∧ periodicBill false results false = false := by decide +revert

def childTreatment (listed necessary ameliorates omitted : Bool) :=
  (listed && necessary && ameliorates, listed && necessary && ameliorates && omitted)

--@ 7469 7473 | EPSDT筛查检出病情的必要治疗满足联邦列项时，未列于普通保障清单不消灭特别路径但另需事前授权请求 | Standard或CommonHealth未满21，必要性由机关认定，omitted含规章代码及合同均未列
theorem epsdtPriority :
    childTreatment true true true true = (true,true) ∧ childTreatment true false true true = (false,false) := by decide

def separateService (done interpreted manualBlock : Bool) := done && interpreted && !manualBlock

--@ 7475 | 同一提供者诊所完成并解读的附录Z项目仍受该类提供者手册禁止附加付款的限制 | 列举提供者，项目同时列于医疗时间表
theorem manualException (block : Bool) :
    separateService true true block = !block ∧ separateService true false false = false ∧
    separateService false true false = false := by decide +revert

def transport (asked needs referred : Bool) := asked && (!needs || referred)

--@ 7476 | EPSDT交通协助须先询问，有需求还要转介，转介本身不代表准予交通给付 | 提供者转介MassHealth客户服务
theorem askFirst (needs : Bool) :
    transport true needs false = !needs ∧ transport false needs true = false := by decide +revert

def contractControls (inScope conflict preserves : Bool) := inScope && conflict && !preserves

--@ 7479 | 仅付款方法或参与条件范围内的合同冲突触发合同优先，合同明示相反即不走该途径 | 不扩展到上位法或反歧视义务
theorem scopeOfPriority (otherwise : Bool) :
    contractControls true true otherwise = !otherwise ∧ contractControls false true otherwise = false := by decide +revert

def comparativeRefusal (protectedEligible denied memberOnlySetting parallelDenial authorized : Bool) :=
  protectedEligible && ((denied && !parallelDenial && !authorized) || memberOnlySetting)

--@ 7481 | 同时同情形拒绝非会员可排除差别拒诊这一项，却不能为只对会员指定地点开脱 | 450.202(A)固定适格会员，授权例外仅指拒诊，其他法律救济另核
theorem settingSurvives (setting : Bool) :
    comparativeRefusal true true setting true false = setting ∧
    comparativeRefusal true true false false true = false := by decide +revert

--@ 7481 | 假设只比较是否拒诊，漏掉的恰是仅会员受地点限制且拒诊差别条件未触发的事实 | 同时同情形、无特别法例外，比较一对患者，不把任一差异推为法院已判违法
theorem missedSetting (denied restricted wouldDeny : Bool) :
    (comparativeRefusal true denied restricted wouldDeny false && !(denied && !wouldDeny)) =
    (restricted && (!denied || wouldDeny)) := by decide +revert

def memberCharge (covered permitted deposit extra : Bool) :=
  covered && !permitted && (deposit || extra)

--@ 7468 7482 33039 | 一般无需共付且接受全额支付，不能把合格已覆盖服务额外收费改称押金来规避 | 仅未获具体分担或补充授权的收费
theorem noDeposit (deposit extra : Bool) :
    memberCharge true false deposit extra = (deposit || extra) ∧
    memberCharge true true deposit false = false := by decide +revert

def ordinaryNecessary (purpose equivalent available suitable conservative cheaper : Bool) :=
  purpose && !(equivalent && available && suitable && (conservative || cheaper))
def payGate (providerEligible necessary documented : Bool) := providerEligible && necessary && documented

--@ 7480 7483 7484 | 选择提供者的自由不能补足其不适格或凭证不足。可比适用可获的更保守替代即使不更便宜亦影响必要性 | 450.204(A)通常服务，无专门替代规则，过门槛不等于核准付款
theorem preferenceNotPayment :
    ordinaryNecessary true true true true true false = false ∧
    ordinaryNecessary true true false true true false = true ∧
    payGate false true true = false ∧ payGate true true false = false := by decide

def peerProcedure (recommendation sanction recover : Bool) :=
  recommendation && (sanction || recover)

--@ 7485 | 同行评议后机关决定仅追回超付也适用后续程序，建议本身不等于决定追责 | 仅评议建议导致的追偿或制裁
theorem chosenRecovery (recover : Bool) :
    peerProcedure true false recover = recover ∧ peerProcedure true true false = true := by decide +revert

def meritsHere (soleMass otherAgency hhs : Bool) := soleMass && !otherAgency && !hhs
def protectPatients (imminent notice necessary : Bool) := imminent && notice && necessary

--@ 7491 7492 7494 7511 | 仅MassHealth判断失格可走本机关异议程序，外部资格决定及HHS命令的正确性不在此审查，紧急保护可于通知后立即采取 | 固定终止或暂停临近、有防损必要，保留对外部机关另行复审
theorem challengeObject :
    meritsHere true false false = true ∧ meritsHere false true false = false ∧
    meritsHere false false true = false ∧ protectPatients true true true = true := by decide

def reportLicense (received sent notify : Nat) : Prop :=
  received ≤ notify ∧ sent ≤ notify ∧ notify ≤ received+14 ∧ notify ≤ sent+14

--@ 7493 | 先收到撤证意向后送出交回执照意向，单一书面通知若仅按送出日晚14天则可能漏掉前一时钟 | 两种通信各满足法定内容，均以日历日计
theorem parallelNotices (d : Nat) :
    reportLicense d (d+3) (d+14) ∧ ¬reportLicense d (d+3) (d+17) := by unfold reportLicense; omega

def resumeProvider (ended filed reviewed approved effective : Bool) :=
  ended && filed && reviewed && approved && effective

--@ 7495 | 暂停期满并重新审批准入，合同尚未生效仍不通过恢复条件 | 排除超付返还安排与其他裁量否决
theorem newContract (effective : Bool) :
    resumeProvider true true true true effective = effective ∧ resumeProvider true false false false true = false := by decide +revert

def completeChallenge (toBoard toAgency limit : Nat) (issues evidence position reasons : Bool) :=
  decide (max toBoard toAgency ≤ limit) && issues && evidence && position && reasons

--@ 7511 7513 | 申诉同时向两处递交且须列明争点事实立场理由。末日机关关闭顺延可救第31日收件，不能补缺理由 | 假设原30日次日开门，按真实收件日，非邮戳
theorem alternateReceipt :
    completeChallenge 30 31 30 true true true true = false ∧
    completeChallenge 30 31 31 true true true true = true ∧
    completeChallenge 30 31 31 true true true false = false := by decide

def stayed (timely risk integrity withholding : Bool) := timely && !risk && !integrity && !withholding

--@ 7512 | 及时申诉通常暂缓终止，但支付扣留不随之暂停，风险或项目完整性例外任一足够 | 危险由机关依法认定，终局行动前
theorem stayLimits (risk integrity : Bool) :
    stayed true risk integrity false = (!risk && !integrity) ∧ stayed true risk integrity true = false := by decide +revert

def challengeMerits (compliance rightToFunds legalObjection : Bool) :=
  (compliance || rightToFunds,legalObjection)

--@ 7514 7515 | 提供者仅质疑依据合法性不代替优势证据证明合规或款项权利，听证官应说明无权裁定合法性 | 数对为满足本项举证及触发说明，司法复核另行
theorem legalityNotProof :
    challengeMerits false false true = (false,true) ∧ challengeMerits false true true = (true,true) := by decide

def objectToProposal (priorWritten : Bool) (days : Nat) := priorWritten && decide (days ≤ 7)
def finalAgency (adopt modify : Bool) := adopt || modify

--@ 7517 7518 | 发布前书面索取者收到建议决定后七个日历日可书面异议，发回重议本身不构成主任采纳或修改的终局决定 | 不从签发日算，限本程序
theorem proposedOnly :
    objectToProposal true 7 = true ∧ objectToProposal true 8 = false ∧
    objectToProposal false 1 = false ∧ finalAgency false false = false ∧ finalAgency false true = true := by decide

def waiverCut (enact approved application amount : Nat) (hardship : Bool) :=
  decide (max enact approved ≤ application ∧ 300000 < amount) && !hardship

--@ 33104 | 住宅转让恰三十万美元或发生困难不能径用获准新办法，申请日还须不早于两个生效日中较晚者 | 仅新申请及主要住所，假定已获豁免并依规实施，不推断实际批准
theorem transferProtection (start : Nat) :
    waiverCut start (start+1) start 300001 false = false ∧
    waiverCut start (start+1) (start+1) 300000 false = false ∧
    waiverCut start (start+1) (start+1) 300001 true = false := by simp [waiverCut]

def complexCare (activities : Nat) (continuous : Bool) := decide (2 ≤ activities) || continuous

--@ 33103 | 老年统筹计划复杂照护定义另含日常生活功能维持所必需的持续行为健康或社会服务 | 活动计入无法独立完成而需人助或提示者，非最终入组资格
theorem complexSupport (continuous : Bool) :
    complexCare 1 continuous = continuous ∧ complexCare 2 false = true := by decide +revert

def dualEntry (age : Nat) (dual comprehensive : Bool) :=
  decide (21 ≤ age ∧ age ≤ 64) && dual && !comprehensive

--@ 33105 | 双重资格示范入组的年龄测试在64岁通过，另有全面保险则不行 | 2012 c.118 §25所增9F，非同号另文，授权须拨款批准协议及联邦参与，不推现行开放
theorem dualAge (extra : Bool) :
    dualEntry 64 true extra = !extra ∧ dualEntry 65 true false = false := by decide +revert

def assistance (ssi requiredByFederal allowedAdditional : Bool) :=
  (ssi || requiredByFederal,allowedAdditional)

--@ 33099 7726 | 仅具联邦许可的附加对象与基于年龄残障或失明有SSI资格者的强制途径不同 | 第一位为明确必须提供分支，实际已领SSI另触发自动Standard
theorem mandateVsPermission :
    assistance false false true = (false,true) ∧ assistance true false false = (true,false) := by decide

def demonstration (waiver approved reimbursable similar filed : Bool) :=
  waiver || (approved && reimbursable && similar && filed)

--@ 33100 | Title XIX后继项目路径即使已批准、可报销、符合类似性，仍须依提前六十日呈交的计划实施 | 仅§9A(1)定义的第二径，filing含委员会及时点
theorem successorProject (filed : Bool) :
    demonstration false true true true filed = filed ∧ demonstration true false false false false = true := by decide +revert

def fiduciaryFailure (entrusted representative trustee omitted : Bool) :=
  entrusted && (representative || trustee) && omitted

--@ 33089 33005 | 正式受托的个人代表虽非信托受托人，仍能因未提供法定个人需要额而承担损失责任 | 限§8定义列举人物，固定有义务且导致财务损失
theorem representativeLiability (omitted : Bool) :
    fiduciaryFailure true true false omitted = omitted ∧ fiduciaryFailure false false true omitted = false := by decide +revert

def residentCare (physical equivalent awaiting frailWaiver : Bool) :=
  physical || equivalent || awaiting || frailWaiver

--@ 7797 7869 7870 | 仅核是否身处养老院会遗漏在急性医院等待安置和适格体弱老人居家豁免等回溯对象 | 固定申请法定服务，其他资格齐备，清单布尔均含完整定义，不推发生违规转让
theorem pendingPlacement :
    residentCare false false true false = true ∧ residentCare false false false true = true ∧
    residentCare false false false false = false := by decide

/- Coordinate-wise testing cannot recover the one-way comparison in 450.202(A).
   These are potential responses for a matched pair, not simultaneous patient events.
   "Allowed" below means passing only the first comparison, not overall legality. -/
def refusalCheck (memberDenied nonmemberWouldBeDenied : Bool) :=
  !comparativeRefusal true memberDenied false nonmemberWouldBeDenied false

--@ 7481 | 仅拒诊这一项的双人合规矩阵为00、01、11，排除10。逐人分别查看两种结果各自仍都可达 | 两位依次为会员被拒及同情形非会员会被拒，其他法律和地点项固定，不主张法律允许反向歧视
theorem refusalProjections (decision : Bool) :
    (∃ other, refusalCheck decision other = true) ∧
    (∃ other, refusalCheck other decision = true) ∧
    refusalCheck false true = true ∧ refusalCheck true false = false := by
  refine ⟨⟨decision, ?_⟩,⟨decision, ?_⟩,?_,?_⟩ <;> cases decision <;> decide

--@ 7481 | 逐人只核从双人规则投影得到的可达性，新增且仅新增会员被拒而同情形非会员不会被拒这一组合 | 比较假想逐人检查与450.202(A)第一项，非认定实务系统存在误码
theorem projectionGap (member other : Bool) :
    ((∃ b, refusalCheck member b = true) ∧ (∃ a, refusalCheck a other = true) ∧
      refusalCheck member other = false) ↔ member = true ∧ other = false := by
  have h₁ := (refusalProjections member).1
  have h₂ := (refusalProjections other).2.1
  simp only [h₁,h₂,true_and]
  simp [refusalCheck,comparativeRefusal]
end MA.Benefits54.Benefits
#print axioms MA.Benefits54.Benefits.missedWaiver
#print axioms MA.Benefits54.Benefits.ssiAgeInvariant
#print axioms MA.Benefits54.Benefits.birthdayCut
#print axioms MA.Benefits54.Benefits.reviewCut
#print axioms MA.Benefits54.Benefits.filingVsGrant
#print axioms MA.Benefits54.Benefits.agencyInterpreter
#print axioms MA.Benefits54.Benefits.rightToApplyDespiteBar
#print axioms MA.Benefits54.Benefits.proxyWithdrawal
#print axioms MA.Benefits54.Benefits.cardException
#print axioms MA.Benefits54.Benefits.reviewConsequences
#print axioms MA.Benefits54.Benefits.alternateReferral
#print axioms MA.Benefits54.Benefits.firstElection
#print axioms MA.Benefits54.Benefits.moveAndRefuse
#print axioms MA.Benefits54.Benefits.reversalGap
#print axioms MA.Benefits54.Benefits.lowCost
#print axioms MA.Benefits54.Benefits.mailingClock
#print axioms MA.Benefits54.Benefits.refile
#print axioms MA.Benefits54.Benefits.matchingVerbs
#print axioms MA.Benefits54.Benefits.householdClock
#print axioms MA.Benefits54.Benefits.disabilityDays
#print axioms MA.Benefits54.Benefits.separateExceptions
#print axioms MA.Benefits54.Benefits.noticeFloor
#print axioms MA.Benefits54.Benefits.downgradeFloor
#print axioms MA.Benefits54.Benefits.creditCliff
#print axioms MA.Benefits54.Benefits.extraReview
#print axioms MA.Benefits54.Benefits.ssnGate
#print axioms MA.Benefits54.Benefits.adoptionRoutes
#print axioms MA.Benefits54.Benefits.protectedMinor
#print axioms MA.Benefits54.Benefits.lostSpouse
#print axioms MA.Benefits54.Benefits.noCost
#print axioms MA.Benefits54.Benefits.laterIncident
#print axioms MA.Benefits54.Benefits.placementControls
#print axioms MA.Benefits54.Benefits.compatibleBounds
#print axioms MA.Benefits54.Benefits.modeGap
#print axioms MA.Benefits54.Benefits.throughMonthEnd
#print axioms MA.Benefits54.Benefits.sameInstant
#print axioms MA.Benefits54.Benefits.shoeSupply
#print axioms MA.Benefits54.Benefits.certificationGate
#print axioms MA.Benefits54.Benefits.schoolBoundary
#print axioms MA.Benefits54.Benefits.cleftAge
#print axioms MA.Benefits54.Benefits.distinctAdmissionWindows
#print axioms MA.Benefits54.Benefits.deviceParity
#print axioms MA.Benefits54.Benefits.billingCodeScope
#print axioms MA.Benefits54.Benefits.collaborativeTeam
#print axioms MA.Benefits54.Benefits.equalIsNotZero
#print axioms MA.Benefits54.Benefits.refillRange
#print axioms MA.Benefits54.Benefits.noExtraCharge
#print axioms MA.Benefits54.Benefits.twoProducts
#print axioms MA.Benefits54.Benefits.missingPCP
#print axioms MA.Benefits54.Benefits.taxException
#print axioms MA.Benefits54.Benefits.screeningGap
#print axioms MA.Benefits54.Benefits.noDualDiagnosis
#print axioms MA.Benefits54.Benefits.donorAlternatives
#print axioms MA.Benefits54.Benefits.adoptedChild
#print axioms MA.Benefits54.Benefits.preventiveOverride
#print axioms MA.Benefits54.Benefits.alternateAuthority
#print axioms MA.Benefits54.Benefits.brandCopay
#print axioms MA.Benefits54.Benefits.splitRoles
#print axioms MA.Benefits54.Benefits.fullDirector
#print axioms MA.Benefits54.Benefits.reasonsOrFederal
#print axioms MA.Benefits54.Benefits.negotiationChecks
#print axioms MA.Benefits54.Benefits.fundingAndEquity
#print axioms MA.Benefits54.Benefits.distanceNotPrice
#print axioms MA.Benefits54.Benefits.giftInvariance
#print axioms MA.Benefits54.Benefits.socialCycle
#print axioms MA.Benefits54.Benefits.underMinimum
#print axioms MA.Benefits54.Benefits.omittedRate
#print axioms MA.Benefits54.Benefits.noPriorApproval
#print axioms MA.Benefits54.Benefits.accessByEither
#print axioms MA.Benefits54.Benefits.keepBase
#print axioms MA.Benefits54.Benefits.bankruptcySuspends
#print axioms MA.Benefits54.Benefits.leadTimes
#print axioms MA.Benefits54.Benefits.appraisals
#print axioms MA.Benefits54.Benefits.bedRemainder
#print axioms MA.Benefits54.Benefits.personalAllowance
#print axioms MA.Benefits54.Benefits.childSSI
#print axioms MA.Benefits54.Benefits.oldBudget
#print axioms MA.Benefits54.Benefits.childBand
#print axioms MA.Benefits54.Benefits.elderRoute
#print axioms MA.Benefits54.Benefits.handwriting
#print axioms MA.Benefits54.Benefits.twoClocks
#print axioms MA.Benefits54.Benefits.noNetting
#print axioms MA.Benefits54.Benefits.nursingGate
#print axioms MA.Benefits54.Benefits.bankReply
#print axioms MA.Benefits54.Benefits.disregards
#print axioms MA.Benefits54.Benefits.siblingDifference
#print axioms MA.Benefits54.Benefits.adultChild
#print axioms MA.Benefits54.Benefits.separateBases
#print axioms MA.Benefits54.Benefits.appealAfterNotice
#print axioms MA.Benefits54.Benefits.noDoubleUse
#print axioms MA.Benefits54.Benefits.jointAccount
#print axioms MA.Benefits54.Benefits.laterAcquisition
#print axioms MA.Benefits54.Benefits.residenceContext
#print axioms MA.Benefits54.Benefits.transferNotPenalty
#print axioms MA.Benefits54.Benefits.narrowedEstate
#print axioms MA.Benefits54.Benefits.augustBoundary
#print axioms MA.Benefits54.Benefits.staleRuleExact
#print axioms MA.Benefits54.Benefits.omittedCopies
#print axioms MA.Benefits54.Benefits.insuredAtAdmission
#print axioms MA.Benefits54.Benefits.noJudgment
#print axioms MA.Benefits54.Benefits.weeks
#print axioms MA.Benefits54.Benefits.documentedRoom
#print axioms MA.Benefits54.Benefits.oneDisregard
#print axioms MA.Benefits54.Benefits.institutionalDeduction
#print axioms MA.Benefits54.Benefits.colaWindow
#print axioms MA.Benefits54.Benefits.oneCentOver
#print axioms MA.Benefits54.Benefits.backPeriod
#print axioms MA.Benefits54.Benefits.receiptRequired
#print axioms MA.Benefits54.Benefits.premiumNotCopay
#print axioms MA.Benefits54.Benefits.futureReach
#print axioms MA.Benefits54.Benefits.noExtraAuthorization
#print axioms MA.Benefits54.Benefits.deniedAid
#print axioms MA.Benefits54.Benefits.offsetOwners
#print axioms MA.Benefits54.Benefits.soleMistake
#print axioms MA.Benefits54.Benefits.bothRegulators
#print axioms MA.Benefits54.Benefits.roundUp
#print axioms MA.Benefits54.Benefits.payerNotice
#print axioms MA.Benefits54.Benefits.nondisclosure
#print axioms MA.Benefits54.Benefits.distinctCeilings
#print axioms MA.Benefits54.Benefits.disclosedDiscount
#print axioms MA.Benefits54.Benefits.extraDonation
#print axioms MA.Benefits54.Benefits.forumChoice
#print axioms MA.Benefits54.Benefits.underwriter
#print axioms MA.Benefits54.Benefits.acceptNotPay
#print axioms MA.Benefits54.Benefits.stableRoute
#print axioms MA.Benefits54.Benefits.stepSilence
#print axioms MA.Benefits54.Benefits.demonstrationOnly
#print axioms MA.Benefits54.Benefits.countPeople
#print axioms MA.Benefits54.Benefits.primaryDistinction
#print axioms MA.Benefits54.Benefits.optOut
#print axioms MA.Benefits54.Benefits.spouseRecognition
#print axioms MA.Benefits54.Benefits.medicareHMO
#print axioms MA.Benefits54.Benefits.bedsAndResidency
#print axioms MA.Benefits54.Benefits.officeContinues
#print axioms MA.Benefits54.Benefits.laterApproval
#print axioms MA.Benefits54.Benefits.ambulanceShares
#print axioms MA.Benefits54.Benefits.exactAssessment
#print axioms MA.Benefits54.Benefits.eligibilityPolicy
#print axioms MA.Benefits54.Benefits.delegationBoundary
#print axioms MA.Benefits54.Benefits.telehealthNetwork
#print axioms MA.Benefits54.Benefits.biennialData
#print axioms MA.Benefits54.Benefits.parityNotCatalog
#print axioms MA.Benefits54.Benefits.ordersDiffer
#print axioms MA.Benefits54.Benefits.immunityScreen
#print axioms MA.Benefits54.Benefits.rateYear
#print axioms MA.Benefits54.Benefits.listedRisk
#print axioms MA.Benefits54.Benefits.correctionalClaim
#print axioms MA.Benefits54.Benefits.verificationCategory
#print axioms MA.Benefits54.Benefits.distinctStatus
#print axioms MA.Benefits54.Benefits.fallbackAfterRequest
#print axioms MA.Benefits54.Benefits.passportExpiry
#print axioms MA.Benefits54.Benefits.coverageBases
#print axioms MA.Benefits54.Benefits.upperChildBand
#print axioms MA.Benefits54.Benefits.infantThreshold
#print axioms MA.Benefits54.Benefits.savingsPartition
#print axioms MA.Benefits54.Benefits.priorYearCap
#print axioms MA.Benefits54.Benefits.incomeCorrection
#print axioms MA.Benefits54.Benefits.colaAmount
#print axioms MA.Benefits54.Benefits.cmsPremium
#print axioms MA.Benefits54.Benefits.premiumAssistance
#print axioms MA.Benefits54.Benefits.scopeBeforeDate
#print axioms MA.Benefits54.Benefits.onsetCut
#print axioms MA.Benefits54.Benefits.communityAssets
#print axioms MA.Benefits54.Benefits.midlifeResident
#print axioms MA.Benefits54.Benefits.kaileighDeductible
#print axioms MA.Benefits54.Benefits.alternativeHours
#print axioms MA.Benefits54.Benefits.micClosure
#print axioms MA.Benefits54.Benefits.strictPovertyLine
#print axioms MA.Benefits54.Benefits.fosterMix
#print axioms MA.Benefits54.Benefits.nonMandatory
#print axioms MA.Benefits54.Benefits.areaAndClinician
#print axioms MA.Benefits54.Benefits.scoParts
#print axioms MA.Benefits54.Benefits.additionalProvider
#print axioms MA.Benefits54.Benefits.noticeExtension
#print axioms MA.Benefits54.Benefits.expeditedWritten
#print axioms MA.Benefits54.Benefits.contractualNotice
#print axioms MA.Benefits54.Benefits.geographyGate
#print axioms MA.Benefits54.Benefits.presumptiveClock
#print axioms MA.Benefits54.Benefits.directiveNotice
#print axioms MA.Benefits54.Benefits.youngAdults
#print axioms MA.Benefits54.Benefits.referralRecords
#print axioms MA.Benefits54.Benefits.epsdtPriority
#print axioms MA.Benefits54.Benefits.manualException
#print axioms MA.Benefits54.Benefits.askFirst
#print axioms MA.Benefits54.Benefits.scopeOfPriority
#print axioms MA.Benefits54.Benefits.settingSurvives
#print axioms MA.Benefits54.Benefits.missedSetting
#print axioms MA.Benefits54.Benefits.noDeposit
#print axioms MA.Benefits54.Benefits.preferenceNotPayment
#print axioms MA.Benefits54.Benefits.chosenRecovery
#print axioms MA.Benefits54.Benefits.challengeObject
#print axioms MA.Benefits54.Benefits.parallelNotices
#print axioms MA.Benefits54.Benefits.newContract
#print axioms MA.Benefits54.Benefits.alternateReceipt
#print axioms MA.Benefits54.Benefits.stayLimits
#print axioms MA.Benefits54.Benefits.legalityNotProof
#print axioms MA.Benefits54.Benefits.proposedOnly
#print axioms MA.Benefits54.Benefits.transferProtection
#print axioms MA.Benefits54.Benefits.complexSupport
#print axioms MA.Benefits54.Benefits.dualAge
#print axioms MA.Benefits54.Benefits.mandateVsPermission
#print axioms MA.Benefits54.Benefits.successorProject
#print axioms MA.Benefits54.Benefits.representativeLiability
#print axioms MA.Benefits54.Benefits.pendingPlacement
#print axioms MA.Benefits54.Benefits.refusalProjections
#print axioms MA.Benefits54.Benefits.projectionGap
