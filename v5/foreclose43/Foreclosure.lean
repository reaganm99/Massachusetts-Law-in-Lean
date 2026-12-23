import Std
namespace MA.Foreclose43.Foreclosure
-- https://www.mass.gov/regulations/940-CMR-2500-foreclosure-rescue-transactions-and-foreclosure-related-services
-- https://www.mass.gov/regulations/940-CMR-2500-foreclosure-rescue-transactions-and-foreclosure-related-services
-- https://www.mass.gov/regulations/940-CMR-2500-foreclosure-rescue-transactions-and-foreclosure-related-services
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section25
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter183/Section59
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186A/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186A/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186A/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186A/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartII/TitleI/Chapter186A/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section1
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section10
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section11
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section12
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section13
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section14
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section14A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section15
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section15A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section17
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section17A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section17B
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section17C
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section18
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section19
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section2
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section20
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section21
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section22
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section23
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section24
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section26
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section27
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section28
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section29
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section3
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section30
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section31
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section32
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section33
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section34
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section35
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section35A
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section35B
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section35C
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section36
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section37
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section38
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section39
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section4
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section40
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section41
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section42
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section5
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section6
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section7
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section8
-- https://malegislature.gov/Laws/GeneralLaws/PartIII/TitleIII/Chapter244/Section9

/- Elapsed months model anniversary-aligned years. Day and year variables
   in separate examples are never added to a calendar-month clock. -/
def entryProof (signedMemo oath : Prop) (witnesses : Nat) :=
  signedMemo ∨ (oath ∧ 2 ≤ witnesses)
def possessionBar (recorded : Prop) (record nowMonth : Nat) :=
  recorded ∧ record+36 ≤ nowMonth

--@ 43173 43189 | 无判决进入时两名适格证人宣誓可代替签字备忘录，但持续占有再久也不能替代登记 | §§1、2 违约、公开和平无反对且持续，排除c.185 §70
theorem unrecordedEntry (nowMonth : Nat) :
    entryProof False True 2 ∧ ¬entryProof False True 1 ∧
    ¬possessionBar False 0 nowMonth := by
  simp [entryProof, possessionBar]

--@ 43173 43189 43187 | 进入后延迟登记时，满进入三年仍不能由§1推出登记起三年届满 | §§1、2、18 普通无判决进入，无出售，比较起算点，不裁定独立§18抗辩
theorem recordingDelay (enter record : Nat) (h : enter<record) :
    ¬possessionBar True record (enter+36) ∧
    possessionBar True record (record+36) := by
  simp [possessionBar]
  omega

def priorNotice (given filed : Nat) := given ≤ filed ∧ filed ≤ given+30

--@ 43173 43174 43222 | 违约前已合法占有者改发书面通知并及时登记，三年从通知起算，与一般进入按登记起算相差登记延迟 | §§9、10、1 登记晚一至三十日，比较同一周年对应日期序差，排除跨闰日偏移
theorem earlierAnchor (notice filed yearSpan : Nat)
    (h : priorNotice notice filed) (late : notice<filed) :
    notice+yearSpan < filed+yearSpan ∧
    filed+yearSpan-(notice+yearSpan) ≤ 30 := by
  unfold priorNotice at h
  omega

def conditional (entitled motion underMortgagor consent : Prop) :=
  entitled ∧ motion ∧ (underMortgagor ∨ consent)
def saleOrder (judgment power asked whole summoned : Prop) :=
  judgment ∧ power ∧ asked ∧ (whole ∨ summoned)

--@ 43200 43214 | 占有判决原告有权且有动议，但被告不属抵押人权利链时仍要原告同意方走附条件判决 | §§3、4 被告亦非受让人
theorem outsiderConsent (c : Prop) :
    conditional True True False c ↔ c := by simp [conditional]

--@ 43175 43177 43200 | 附条件判决及出售权俱备、原告已请，若被告不占有全部完全赎回权益，仍须传唤全体受影响权益人 | §§3、11、13 未推定实际拍卖有效
theorem saleNeedsSummons (allCalled : Prop) :
    saleOrder (conditional True True True False) True True False allCalled ↔ allCalled := by
  simp [saleOrder, conditional]

def moneyJudgment (m paid principal interest costs : Nat) :=
  m≤2 ∧ principal+interest+costs ≤ paid
def otherJudgment (m : Nat) (performed : Prop) := m≤2 ∧ performed

--@ 43218 43219 | 判决两个月内只付本金和利息而漏正额费用不足，非金钱条件依变更判决履行仍有同样时间门槛 | §§5、6 区分全额到期和非金钱条件，按周年月
theorem interestNotCosts (p i c : Nat) (h : 0<c) :
    ¬moneyJudgment 2 (p+i) p i c ∧ otherJudgment 2 True ∧ ¬otherJudgment 3 True := by
  simp only [moneyJudgment, otherJudgment, and_true]
  omega

def satisfaction (full margin deed recorded crossRef : Prop) :=
  full ∧ (margin ∨ (deed ∧ recorded ∧ crossRef))

--@ 43218 43220 | 两个月内未履行而已执行后再完全清偿，另走解除契据路径仍须登记并注明执行记录 | §§5、7 含费用、无边注清偿证明，晚期清偿不倒推按期
theorem afterLevy (p : Nat) :
    ¬moneyJudgment 3 p p 0 0 ∧ ¬satisfaction True False True True False ∧
    satisfaction True False True True True := by simp [moneyJudgment, satisfaction]

def costShield (estate defense : Prop) := ¬estate ∧ ¬defense
def saleAuthority (granted : Prop) (_transferred : Bool) := granted

--@ 43221 43183 | 抵押人让出全部权益后仍可被列为被告，无抗辩时有费用保护，转让不消灭已授出售代理权 | §§8、17 受让抵押权人提占有诉，未判其他费用
theorem formerOwner (defends : Prop) :
    saleAuthority True true ∧ (costShield False defends ↔ ¬defends) := by
  simp [saleAuthority, costShield]

def powerNotice (first owner junior sale : Nat) (successive waived : Prop) :=
  first+21≤sale ∧ successive ∧ owner+14≤sale ∧ (junior+14≤sale ∨ waived)
def deficiencySteps (mail sale affidavit : Nat) :=
  mail+21≤sale ∧ sale≤affidavit ∧ affidavit≤sale+30

--@ 43178 43185 | 同一人兼在册业主与拟追差额债务人，提前十四至二十日寄信可满足业主时限却不够差额预警 | §§14、17B 现代出售，两份内容独立合格，同日挂号，其他送达另核
theorem mailingGap (lead : Nat) :
    (14≤lead ∧ ¬deficiencySteps 0 lead (lead+30)) ↔ 14≤lead ∧ lead≤20 := by
  unfold deficiencySteps
  omega

--@ 43178 | 在册后顺位人可事后放弃邮寄，仍不能替代在册业主自己的十四日邮寄 | §14 买卖日前三十日在册人已查，连续三周登报，业主与后顺位人不同
theorem limitedWaiver :
    powerNotice 0 7 20 21 True True ∧ ¬powerNotice 0 8 20 21 True True ∧
    ¬powerNotice 0 7 20 21 True False := by
  simp [powerNotice]

--@ 43178 | 首次公告在最低提前量时，同一出售的业主邮件最迟可在首次公告后第七日寄出 | §14 单看时间，三周连续性由独立事实给出
theorem latestOwnerMail (first owner : Nat) :
    powerNotice first owner owner (first+21) True False ↔ owner≤first+7 := by
  simp [powerNotice]

def assigned (record mail : Nat) (citations : Prop) := record≤mail ∧ citations
def noteBar (knowledge holder agent : Prop) := knowledge ∧ ¬holder ∧ ¬agent

--@ 43178 39905 43209 | 受让链已在寄信前登记且全部引用，仍可能因明知抵押权人既非票据持有人也非授权代理而被禁止公告 | §14末段、c.183 §21及§35C(b) 住宅消费贷款，主体和知情事实外给
theorem chainNotNote :
    assigned 4 5 True ∧ noteBar True False False ∧ ¬noteBar True False True := by
  simp [assigned, noteBar]

--@ 43178 | 寄出后出售前补登记不能满足寄出时已登记要求 | §14 仅这一份通知，无另寄
theorem postMailRecording (m r s : Nat) (late : m<r) (prior : r<s) :
    ¬assigned r m True ∧ assigned r s True := by
  simp [assigned]
  omega

--@ 43176 43185 | 受命出售十日内宣誓报告期限比追差额邮寄宣誓书期限早二十天 | §§12、17B 两类文件独立，均适用且同一出售日，不据此互相替代
theorem reportGap (s : Nat) :
    s+30-(s+10)=20 ∧ deficiencySteps s (s+21) (s+32) ∧ s+21+10<s+32 := by
  unfold deficiencySteps
  omega

def deficiencyLimit (sale principal other : Nat) :=
  min (max sale principal + 24) other
def deficiencyNecessary (timely steps : Prop) (_advanceWaiver : Bool) :=
  timely ∧ steps

--@ 43184 | 本金诉因在出售后才发生时，两年界点可相应后移，但不得越过另一更早时效 | §17A 现代拍卖，假定本金到期与诉因发生一致，按月，其他时效外给
theorem independentLimit (s p other : Nat) (h : s<p) (e : other<p+24) :
    deficiencyLimit s p other=other := by
  unfold deficiencyLimit
  omega

--@ 43184 43185 43186 | 两年内起诉和诉前放弃约定均不能补救仅提前二十日的预警 | §§17A至C 现代抵押权人自行出售追差额，宣誓及时
theorem nonWaivable :
    ¬deficiencyNecessary (12 ≤ deficiencyLimit 0 0 36) (deficiencySteps 0 20 50) true := by
  simp [deficiencyNecessary, deficiencyLimit, deficiencySteps]

def purchaser (value independent related investor : Prop) :=
  value ∧ independent ∧ ¬related ∧ ¬investor
def buyerMayBid (contrary : Prop) := ¬contrary

--@ 39909 43180 | 抵押权人可依默认规则买入，仍不属宣誓书终局保护的独立第三人 | c.183 §25、§15(a)(c) 该人自己止赎，不评价其他证据
theorem holderNotStranger :
    buyerMayBid False ∧ ¬purchaser True False True False := by
  simp [buyerMayBid, purchaser]

def challengeWindow (deadline challenge copy : Nat) (occupyingDefense : Prop) :=
  copy<deadline ∨ (occupyingDefense ∧ copy≤challenge+60)

--@ 43178 43180 | 通常截止日后仍住主宅的通知权人以抗辩提出挑战，登记可落在提出后六十日内；主动诉讼不能仅靠该延长 | §§14、15(d) 截止是宣誓书登记三周年，适格法院、当事人和真实副本已确认
theorem lateDefense (d c r : Nat) (h : d<c) (k : c≤r) :
    (challengeWindow d c r True ↔ r≤c+60) ∧ ¬challengeWindow d c r False := by
  simp [challengeWindow]
  omega

--@ 43180 | 主宅抗辩提前六十日以上提出，副本在普通截止前登记仍可越过单独六十日期间 | §15(d) 仅算时间，假定其他条件齐全
theorem ordinaryLonger (c : Nat) :
    challengeWindow (c+90) c (c+80) True ∧ c+60<c+80 := by
  simp [challengeWindow]

def tenantDisclosure (posted mailed slipped hearing : Prop) :=
  posted ∧ mailed ∧ slipped ∧ hearing

--@ 43181 40335 | 预先占有后三十日通知与止赎后楼内通知不能用同一截止日替代，租户听证权披露独立 | §15A及c.186A §3 不同触发日，假定两种主体条件齐备，采用三种送达方式
theorem distinctTenantClocks (entry sale : Nat) (h : entry<sale) :
    entry+30<sale+30 ∧ ¬tenantDisclosure True True True False := by
  simp [tenantDisclosure, h]

def rentPresumed (lease receipt : Prop) := lease ∨ receipt
def nonpayment (missed amount payee : Prop) := missed ∧ amount ∧ payee

--@ 40333 40334 40336 40337 | 旧租金付款证明可支持合理推定，单凭争议不能填补未告知收款人的欠租事由 | c.186A §§1、2、4(a)、5 适格租户、无第三人买卖协议及其他事由，假定已书面告知金额
theorem rentEvidence :
    rentPresumed False True ∧ ¬nonpayment True True False := by
  simp [rentPresumed, nonpayment]

def mayRedeem (barred sold : Prop) := ¬barred ∧ ¬sold
def tenderTotal (debt expenses profits unpaidCosts : Nat) :=
  (debt+expenses-profits)+unpaidCosts
def excess (debt expenses profits : Nat) := profits-(debt+expenses)

--@ 43187 43188 43190 | 未届占有期也未拍卖时，一切其他条件满足且净收益不足以清偿，赎回付款应含未付占有诉费 | §§18至20 费用均合格，收益不超债务及费用，不讨论超收抵销顺序
theorem tenderBalance (debt exp income costs : Nat) (h : income≤debt+exp) :
    mayRedeem False False ∧ tenderTotal debt exp income costs+income=debt+exp+costs := by
  simp only [mayRedeem, not_false_eq_true, true_and, tenderTotal]
  omega

--@ 43190 43201 | 收益结算不可能同时出现正的剩余债务和应返超收款，原债加支出与收入之差守恒 | §§20、30 单一被告、无额外诉费，已形成法院认定
theorem accountConservation (d e i : Nat) :
    (tenderTotal d e i 0=0 ∨ excess d e i=0) ∧
    tenderTotal d e i 0+i=d+e+excess d e i := by
  unfold tenderTotal excess
  omega

def civilExcess (suit : Prop) (amount : Nat) := ¬suit ∧ 0<amount

--@ 43201 43210 | 租金超过可扣总额时，即使未提赎回诉也有独立民事追还路径，已有赎回诉则转看诉内裁判 | §§30、36 只有租金收入，未判断时效或实际可回收额
theorem excessRoutes (suit : Prop) (d e i : Nat) (h : d+e<i) :
    civilExcess suit (excess d e i) ↔ ¬suit := by
  have pos : 0 < excess d e i := by unfold excess; omega
  simp [civilExcess, pos]

def tenderPreserved (tender suit offered deposited : Nat) :=
  tender≤suit ∧ suit≤tender+12 ∧ deposited=offered
def saleCanContinue (published deposited enjoined : Prop) :=
  published ∧ ¬deposited ∧ ¬enjoined

--@ 43191 43192 | 拒绝受领后在一年内起诉而立案只存部分不能满足原提存条件，先公告情况下另走无事先提出路径也无当然停卖 | §§21、22 两个独立案例，均在出售与三年届满前，无禁令
theorem partialDeposit (t d : Nat) (h : 0<d) :
    ¬tenderPreserved t (t+11) d (d-1) ∧ saleCanContinue True False False := by
  simp only [tenderPreserved, saleCanContinue, not_false_eq_true, and_true]
  omega

--@ 43192 43193 | 无事先提出的赎回诉，法院可先令支付无争议部分，但未足额存入且无禁令时不当然停止已公告出售 | §§22、23 假设无争议部分低于到期总额，无其他暂停依据
theorem interimPartial (ordered due : Nat) (h : ordered<due) :
    saleCanContinue True (due≤ordered) False := by
  simp [saleCanContinue, h]

def plaintiffCosts (noTender unperformed badAccount prevented : Prop) :=
  noTender ∧ unperformed ∧ ¬badAccount ∧ ¬prevented

--@ 43194 | 不合理拒绝依请求提供真实账目可排除原告必担诉费分支 | §§24、28 同一租金账目不合理拒绝事实，费用裁量另存
theorem unreasonableRefusal :
    ¬plaintiffCosts True True True False ∧
    plaintiffCosts True True False False := by simp [plaintiffCosts]

--@ 43198 | 判决在进入三年后，按十二个百分点年率上限以整年简单计息的利息比例最大为超出三年的年数乘十二 | §28 仅年度比例模型，假设准予计息、账目无不合理拒绝，未推定复利或必给
theorem interestBound (years rate : Nat) (h : rate≤12) :
    rate*(years-3) ≤ 12*(years-3) := by
  exact Nat.mul_le_mul_right _ h

def judgmentPerformance (timely accepted order clerk : Prop) :=
  timely ∧ (accepted ∨ (order ∧ clerk))

--@ 43197 43199 | 获准赎回后被告拒收，按命令及时交书记员可走执行路径；缺该命令时不能仅以存款满足本路径 | §§27、29 金钱判决，其他行为均已履行
theorem refusedPayment (order : Prop) :
    judgmentPerformance True False order True ↔ order := by
  simp [judgmentPerformance]

--@ 43202 | 法院命令从被告应收扣除原告收益或费用后，足额存款的返还增量恰为扣减额 | §31 已准抵扣，原告额不超被告额，提存不低于原被告额
theorem residueGrowth (paid owed credit : Nat) (h : credit≤owed) (k : owed≤paid) :
    paid-(owed-credit) = paid-owed+credit := by omega

def intervene (outside interested leave : Prop) := outside ∧ interested ∧ leave
def inheritedTender (successor originalRight : Prop) := successor ∧ originalRight
def guardianRelease (guardian satisfied : Prop) := guardian ∧ satisfied

--@ 43203 43204 43205 | 原权利人死亡后继承人可承继其尚存提出权；向监护人提出不等于已经清偿，其他利害人参加须获准 | §§32至34 假设继承资格，未获准者仅有案外利害关系
theorem independentActors :
    inheritedTender True True ∧ ¬guardianRelease True False ∧
    ¬intervene True True False ∧ ¬inheritedTender True False := by
  simp [inheritedTender, guardianRelease, intervene]

def reopen (power shortfallJudgment : Prop) (judgment suit : Nat) :=
  ¬power ∧ shortfallJudgment ∧ judgment≤suit ∧ suit≤judgment+12

--@ 43187 43206 | 无出售权止赎后取得基于止赎时土地低值的不足判决，可在一年内重开，即使通常三年已满 | §§18、35 诉权人合格，三年届满已查，按月
theorem judgmentReopens (j : Nat) :
    ¬mayRedeem True False ∧ reopen False True j (j+12) ∧
    ¬reopen False True j (j+13) ∧ ¬reopen True True j (j+12) := by
  simp [mayRedeem, reopen]

def specialVenue (state disputed suffolk correctCourt : Prop) :=
  state ∧ disputed ∧ suffolk ∧ correctCourt
def dischargeState (treasurer payment orderedPerformance : Prop) :=
  treasurer ∧ (payment ∨ orderedPerformance)

--@ 43196 43215 | 州持押且金额争议时，外县土地可走萨福克县指定法院路径，不必落在通常土地县 | §§26、40 指定最高司法或高等法院，送达州财长，非普通案件
theorem suffolkException (landInSuffolk : Prop) :
    (specialVenue True True True True ∧ ¬landInSuffolk) ↔ ¬landInSuffolk := by
  simp [specialVenue]

--@ 43211 43212 43213 43215 | 州取占与私人取占适用相同期限，通常付款或法院命令其他履行均有州财长解除路径 | §§37至40 州名义合法取得占有，登记已办，分别比较付款和裁令履行
theorem stateRoute (m : Nat) :
    ¬possessionBar True m (m+35) ∧ dischargeState True True False ∧
    dischargeState True False True ∧ ¬dischargeState False True False := by
  simp [possessionBar, dischargeState]

def animalDeadline (knew constructive : Nat) := min knew constructive+3
def civilCap (previous : Nat) := if previous=0 then 500 else 1000

--@ 43216 | 业主应知早于实际知道时，按较早起点的三日检查界点提前相同天数 | §41 确为止赎腾空，应知日已认定，发现动物还须立即报告
theorem earlierKnowledge (a c : Nat) (h : c<a) :
    a+3-animalDeadline a c=a-c := by unfold animalDeadline; omega

--@ 43216 | 首次及后两次违反检查义务的罚款上限合计二千五，第三次不再加倍 | §41 业主或控制人，独立认定三次，不据此断言实际罚款
theorem penaltyPlateau :
    civilCap 0+civilCap 1+civilCap 2=2500 ∧ civilCap 1=civilCap 2 := by decide

def homeA (units : Nat) (principal occupied commercial : Prop) :=
  units≤4 ∧ principal ∧ occupied ∧ ¬commercial
def homeB (base condemnation receiver : Prop) := base ∧ ¬condemnation ∧ ¬receiver
def pause42 (earlier home occupied affected documented : Prop) :=
  earlier ∧ home ∧ occupied ∧ affected ∧ documented

--@ 43207 43208 43209 43217 | 被接管的四户自住住宅即使满足§35A和35C基础条件，也会在§35B额外排除进而阻断§42引用路径 | 州内主宅、非投资非商业、其他前提齐备，§42自2025年11月25日起且限有效窗口
theorem receivership :
    homeA 4 True True False ∧
    ¬pause42 True (homeB (homeA 4 True True False) False True) True True True := by
  simp [homeA, homeB, pause42]

def cureContents (given due attempt : Nat) := given+90≤due ∧ given+90≤attempt
def delivered (hand first certified equivalent : Prop) :=
  hand ∨ (first ∧ certified) ∨ equivalent

--@ 43207 | 有效双邮送达后等待九十日才执行不能补正通知所列期限仅八十九日的数字瑕疵 | §35A(b)(c) 合格住宅付款违约，适用本次补救权，以寄出为准，未判断其他执行障碍
theorem shortCureNotice (n : Nat) :
    delivered False True True False ∧ ¬delivered False True False False ∧
    ¬cureContents n (n+89) (n+90) := by
  simp [delivered, cureContents]

--@ 43207 39953 | 允许的逾期费最多为逾期本息百分之三，补救行权费及期间违约律师费不加入，故仅本息日息及该费时总额有界 | §35A(d)、c.183 §59 假定已过宽限、有约定且非连锁，逾期本息不含预计税款
theorem cureCeiling (pi daily fee : Nat) (h : 100*fee≤3*pi) :
    100*(pi+daily+fee) ≤ 103*pi+100*daily := by omega

def feature (ltv dti combined : Nat) :=
  (90≤ltv ∧ 38<dti) ∨ 95<combined
def certainLoan (known unknown program : Prop) := (known ∨ unknown) ∧ ¬program

--@ 43208 | 贷款价值比恰九十、债收比恰三十八、合并比恰九十五未越过两分支，后两者任一增一即可 | §35B(a)(vi)(vii) 整百分点，适用合并交易，无前五特征且已查明，非排除项目
theorem leverageEdges :
    ¬feature 90 38 95 ∧ feature 90 39 95 ∧ feature 90 38 96 := by
  simp [feature]

--@ 43208 | 尽合理调查仍不知是否具备特征时适用纳入规则，明列机构项目仍被排除 | §35B(a) 假定个人用途及业主居住，排除项目限两类
theorem unresolvedFeatures (program : Prop) :
    certainLoan False True program ↔ ¬program := by simp [certainLoan]

def amortization (base amended : Nat) := amended≤base+15 ∧ amended≤45

--@ 43208 | 原三十年是可延长十五年和总期四十五年两项上限的切换点 | §35B(b)(2)(ii) 修改方案推定的年限条件，未断言必须获批
theorem shorterCap (base : Nat) :
    amortization base (base+15) ↔ base≤30 := by
  unfold amortization
  omega

def npvBranches (modified recovery : Nat) (affordable : Prop) :=
  modified>recovery ∨ modified<recovery ∨ ¬affordable

--@ 43208 | 修改净现值与止赎预期净回收相等且月供可负担时，严格大小两分支未直说该案 | §35B(b)(2)(iv) 仅文字条件真值，非确认法律漏洞，仍有一般善意要求
theorem npvTie (m r : Nat) :
    ¬npvBranches m r True ↔ m=r := by
  simp [npvBranches]
  omega

def rounds (a b c d : Nat) := a≤30 ∧ b≤30 ∧ c≤30 ∧ d≤30

--@ 43208 | 选择反要约时连续四段各三十日内完成，总计不超一百二十日；相对一百五十日至少余三十日 | §35B(c) 仅无在途延时且同起点的推演，非另定法定期
theorem turnBudget (a b c d : Nat) (h : rounds a b c d) :
    30≤150-(a+b+c+d) := by unfold rounds at h; omega

--@ 43207 43208 | 四年前同时用过两种权利，如今三年限制已过，五年限制仍可能阻却再次补救 | §§35A(a)、35B(c) 同一主体无其他使用记录，仅频率，未将修改等同补救
theorem frequencySplit (prior : Nat) :
    prior+3<prior+4 ∧ prior+4<prior+5 := by omega

def reportData (pre finalSale finalReport : Prop) :=
  pre ∧ (finalSale → finalReport)

--@ 43179 43207 | 向银行主管报送售前通知不能替代成交后日期及价格书面通知，年度报告可据此比较两类信息 | §§14A、35A(f) 住宅已拍卖，年度报告另需地理及利率趋势
theorem foreclosureReports (sold : Prop) :
    reportData True sold False ↔ ¬sold := by simp [reportData]

--@ 43217 | 以停摆结束后第七十五日为延期外界时，较默认三十日额外可延四十五日 | §42(g) 2025-11-25生效，采用结束日起总上限读法，不推定州长已延期
theorem extensionCeiling (ending expiry : Nat)
    (lo : ending+30≤expiry) (hi : expiry≤ending+75) :
    expiry-(ending+30)≤45 ∧ (expiry-(ending+30)=45 ↔ expiry=ending+75) := by omega

--@ 43217 | 一百八十日宽限中延期的付款默认移至末尾，未减少名义应付总额 | §42(c)(d) 已获合资格宽限，单次无另约、无新增罚费，仅本金付款账本，未判有效期后处理
theorem deferredNotForgiven (scheduled moved : Nat) (h : moved≤scheduled) :
    scheduled-moved+moved=scheduled := by omega

def rescue (transfer retained purpose : Prop) := transfer ∧ retained ∧ purpose
def compensation (nowGain contingent : Prop) := nowGain ∨ contingent

--@ 16618 16619 | 为避免止赎而转让住宅但保留租赁权益，未来或有收益也足以跨过有偿交易条件 | 940 CMR 25.01(1)、25.02(1) 麻州住宅，保留权益与避免目的均确立
theorem futureGain (future : Prop) :
    (rescue True True True ∧ compensation False future) ↔ future := by
  simp [rescue, compensation]

def badPromotion (intendsRescue goods method : Prop) :=
  intendsRescue ∨ ¬(goods ∧ method)

--@ 16618 16620 | 止赎相关服务广告即使清楚列明服务及方法，若拟用救援交易实施仍触发独立宣传限制 | 940 CMR 25.01(2)、25.03(b)(c) 仅比较两项，合格止赎关联服务
theorem disclosureNotCure (intent : Prop) :
    badPromotion intent True True ↔ intent := by simp [badPromotion]

def housingAuthority (cause bindingSale : Prop) := cause ∨ bindingSale
def rentClock (posted delivered attempted : Nat) := max posted delivered+30 ≤ attempted

--@ 40334 40335 40336 40337 | 即使已按程序提起费率争议且有旧租金凭证，欠租路径还须具备事由及公告交付后等待期 | c.186A §§2至5 无独立第三人买卖，通知和听证披露另齐，未判法院实体结果
theorem laterDelivery (p : Nat) :
    rentPresumed False True ∧ housingAuthority (nonpayment True True True) False ∧
    ¬rentClock p (p+3) (p+30) ∧ rentClock p (p+3) (p+33) := by
  simp [rentPresumed, housingAuthority, nonpayment, rentClock]

def remainingPeriod (used : Nat) := 180-used
def shutdownApplicant (debtStart shutdown : Nat) (worker tenants impact : Prop) :=
  debtStart<shutdown ∧ (worker ∨ tenants) ∧ impact
def requestGate (eligible requested sworn : Prop) := eligible ∧ requested ∧ sworn

--@ 43217 | 停摆开始日才负担抵押义务，即使本人受影响仍不满足事前义务定义；此前已负担且承租人受影响可过定义与影响门槛 | §42(a)(b) 生效后适用期内，显著影响，未推出自动暂停
theorem priorDebt (d : Nat) :
    ¬shutdownApplicant d d True False True ∧
    shutdownApplicant d (d+1) False True True := by simp [shutdownApplicant]

--@ 43217 | 暂停止赎的通知证明要件齐全不等于已向服务商提出附具宣誓的宽限申请 | §42(b)(c) 有效期间、合格住宅、未空置遗弃，书面证明未另作申请
theorem separateRequests :
    pause42 True True True True True ∧ ¬requestGate True False False := by
  simp [pause42, requestGate]

--@ 43217 | 同一次宽限已用天数不超过一百八十时，拟再用天数满足上限恰等于不超剩余 | §42(c) 只算同一次给付安排，不推断可二次申请，期限有效性另核
theorem forbearanceRemaining (used extra : Nat) (h : used≤180) :
    used+extra≤180 ↔ extra≤remainingPeriod used := by
  unfold remainingPeriod
  omega

def predicted (eligible needsCertification recorded : Prop) :=
  eligible ∧ (needsCertification → recorded)

--@ 43178 43208 43209 | 受让链引用正确无法替代刊登前修改合规与票据身份两项证明 | §§14、35B(f)、35C(b) 假定适用两处，要求已审业务记录、应登记，未断言须两张独立纸件
theorem cumulativeCertification (b c : Prop) :
    predicted (assigned 1 2 True) True (b ∧ c) ↔ b ∧ c := by
  simp [predicted, assigned]

def rentInterestAllowed (accounted : Prop) (rate : Nat) := accounted ∧ rate≤12

--@ 43194 43198 | 对账目作不合理拒绝的认定即使在利率低于百分之十二时仍使特定利息路径不成立 | §§24、28 租金账目已请求、无事先提出且条件未履行，同时取消原告必担诉费分支
theorem rateAloneInsufficient (rate : Nat) :
    ¬rentInterestAllowed False rate ∧ ¬plaintiffCosts True True True False := by
  simp [rentInterestAllowed, plaintiffCosts]

def trialConditions (publication deposit injunction : Prop) (entry sale suit : Nat) :=
  suit<entry+36 ∧ suit<sale ∧ saleCanContinue publication deposit injunction

--@ 43187 43192 | 三年届满前且拍卖前已提赎回诉，与抵押权人仍可继续此前公告的拍卖两个条件可并存 | §§18、22 无预先提出、未足额交法院且无禁令，时间按月，假定其他条件满足
theorem suitDoesNotStay (e : Nat) :
    trialConditions True False False e (e+20) (e+19) ∧
    ¬trialConditions True False True e (e+20) (e+19) := by
  simp [trialConditions, saleCanContinue]

--@ 43178 43185 | 同日寄两份合格通知并首次登报时，差额预警二十一日下限比两项邮寄十四日下限更强 | §§14、17B 另核后续连续周公告、地址、挂号回执和宣誓内容
theorem alignedMailings (m s a : Nat) (h : deficiencySteps m s a) :
    powerNotice m m m s True False := by
  simp [powerNotice]
  unfold deficiencySteps at h
  omega

end MA.Foreclose43.Foreclosure
#print axioms MA.Foreclose43.Foreclosure.unrecordedEntry
#print axioms MA.Foreclose43.Foreclosure.recordingDelay
#print axioms MA.Foreclose43.Foreclosure.earlierAnchor
#print axioms MA.Foreclose43.Foreclosure.outsiderConsent
#print axioms MA.Foreclose43.Foreclosure.saleNeedsSummons
#print axioms MA.Foreclose43.Foreclosure.interestNotCosts
#print axioms MA.Foreclose43.Foreclosure.afterLevy
#print axioms MA.Foreclose43.Foreclosure.formerOwner
#print axioms MA.Foreclose43.Foreclosure.mailingGap
#print axioms MA.Foreclose43.Foreclosure.limitedWaiver
#print axioms MA.Foreclose43.Foreclosure.latestOwnerMail
#print axioms MA.Foreclose43.Foreclosure.chainNotNote
#print axioms MA.Foreclose43.Foreclosure.postMailRecording
#print axioms MA.Foreclose43.Foreclosure.reportGap
#print axioms MA.Foreclose43.Foreclosure.independentLimit
#print axioms MA.Foreclose43.Foreclosure.nonWaivable
#print axioms MA.Foreclose43.Foreclosure.holderNotStranger
#print axioms MA.Foreclose43.Foreclosure.lateDefense
#print axioms MA.Foreclose43.Foreclosure.ordinaryLonger
#print axioms MA.Foreclose43.Foreclosure.distinctTenantClocks
#print axioms MA.Foreclose43.Foreclosure.rentEvidence
#print axioms MA.Foreclose43.Foreclosure.tenderBalance
#print axioms MA.Foreclose43.Foreclosure.accountConservation
#print axioms MA.Foreclose43.Foreclosure.excessRoutes
#print axioms MA.Foreclose43.Foreclosure.partialDeposit
#print axioms MA.Foreclose43.Foreclosure.interimPartial
#print axioms MA.Foreclose43.Foreclosure.unreasonableRefusal
#print axioms MA.Foreclose43.Foreclosure.interestBound
#print axioms MA.Foreclose43.Foreclosure.refusedPayment
#print axioms MA.Foreclose43.Foreclosure.residueGrowth
#print axioms MA.Foreclose43.Foreclosure.independentActors
#print axioms MA.Foreclose43.Foreclosure.judgmentReopens
#print axioms MA.Foreclose43.Foreclosure.suffolkException
#print axioms MA.Foreclose43.Foreclosure.stateRoute
#print axioms MA.Foreclose43.Foreclosure.earlierKnowledge
#print axioms MA.Foreclose43.Foreclosure.penaltyPlateau
#print axioms MA.Foreclose43.Foreclosure.receivership
#print axioms MA.Foreclose43.Foreclosure.shortCureNotice
#print axioms MA.Foreclose43.Foreclosure.cureCeiling
#print axioms MA.Foreclose43.Foreclosure.leverageEdges
#print axioms MA.Foreclose43.Foreclosure.unresolvedFeatures
#print axioms MA.Foreclose43.Foreclosure.shorterCap
#print axioms MA.Foreclose43.Foreclosure.npvTie
#print axioms MA.Foreclose43.Foreclosure.turnBudget
#print axioms MA.Foreclose43.Foreclosure.frequencySplit
#print axioms MA.Foreclose43.Foreclosure.foreclosureReports
#print axioms MA.Foreclose43.Foreclosure.extensionCeiling
#print axioms MA.Foreclose43.Foreclosure.deferredNotForgiven
#print axioms MA.Foreclose43.Foreclosure.futureGain
#print axioms MA.Foreclose43.Foreclosure.disclosureNotCure
#print axioms MA.Foreclose43.Foreclosure.laterDelivery
#print axioms MA.Foreclose43.Foreclosure.priorDebt
#print axioms MA.Foreclose43.Foreclosure.separateRequests
#print axioms MA.Foreclose43.Foreclosure.forbearanceRemaining
#print axioms MA.Foreclose43.Foreclosure.cumulativeCertification
#print axioms MA.Foreclose43.Foreclosure.rateAloneInsufficient
#print axioms MA.Foreclose43.Foreclosure.suitDoesNotStay
#print axioms MA.Foreclose43.Foreclosure.alignedMailings
