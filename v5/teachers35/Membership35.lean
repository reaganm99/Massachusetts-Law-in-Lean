import Std
namespace MA.Membership35
-- https://mtrs.state.ma.us/about-us/807-cmr-2-00-rules-election/
-- https://mtrs.state.ma.us/about-us/807-cmr-3-00-retirement-credit-service/
-- https://mtrs.state.ma.us/about-us/807-cmr-4-00-eligibility-membership/
-- https://mtrs.state.ma.us/about-us/807-cmr-5-00-employer-reporting-requirements/
-- https://mtrs.state.ma.us/about-us/807-cmr-6-00-regular-compensation/
-- https://mtrs.state.ma.us/about-us/807-cmr-7-00-documentation-obtained-ordinary-accidental-disability-retirement/
-- https://mtrs.state.ma.us/about-us/807-cmr-9-00-elective-payroll-deduction-retirementplus-807-cmr-9-00-elective-payroll-deductions-retirementplus-accelerated-contributions-m-g-l-c-32-%c2%a7-5/
-- https://mtrs.state.ma.us/about-us/807-cmr-10-00-maternity-service-purchases/
-- https://mtrs.state.ma.us/about-us/807-cmr-21-00-maternity-service-credit/

-- MTRS informational texts, not a certification of current law.
def recount (margin afterReceipt : Nat) :=
  0 < margin ∧ margin < 200 ∧ afterReceipt ≤ 7
--% m807-18 | 807 CMR 2.08(3) | 若把选举结果认证日当作收到通知日，符合票差条件而受影响的请求恰在认证后超过七日但收件后未超七日 | 暂行紧急网页，假定败选且书面已交指定人员，未推定邮寄所需天数
theorem receiptClock (margin delay elapsed : Nat) :
    (recount margin elapsed ∧ ¬recount margin (delay+elapsed)) ↔
      1 ≤ margin ∧ margin ≤ 199 ∧ elapsed ≤ 7 ∧ 7-elapsed < delay := by
  unfold recount
  omega
--% m807-18 | 807 CMR 2.08(2)–(5) | 认证后第五日寄出，收到通知后第七日收到重计请求，再用五日重计，若投递历时逾43日则重计日会超过明列六十日保留期 | 暂行版，按日、端点均取满，未主张届满可销毁选票或有现实延误
theorem retentionRisk (transit : Nat) : (5+transit+7+5 > 60) ↔ 43 < transit := by omega
--% m807-19 | 807 CMR 3.02 与3.04(1)(a)–(c) | 仅有连续半职完整学年的教师，普通残疾退休十年资格计数已足而按比例计发年数不足十年的区间为十至十九学年 | 按每年十个学校月，资格仅测本项，排除特别待遇，非金额或批准判断
theorem disabilityCredit (years : Nat) :
    (years ≥ 10 ∧ years*10 < 10*20) ↔ 10 ≤ years ∧ years ≤ 19 := by omega
def ordinary (lic waiver agreement requiresLic : Prop) (pct : Nat) :=
  (lic ∨ waiver) ∧ agreement ∧ 50 ≤ pct ∧ requiresLic
def continuing (prior separated : Prop) (pct : Nat) :=
  prior ∧ pct < 50 ∧ ¬separated
--% m807-20 | 807 CMR 4.02(1),(2)(c) | 同为四成工时，一般入口不通而在职延续入口开放的条件是原为在职成员且没有中断 | 限两入口，其余特殊资格另核，separated按规则定义，非所有新雇员判断
theorem reducedPost (p s lic waiver contract requiresLic : Prop) :
    (¬ordinary lic waiver contract requiresLic 40 ∧ continuing p s 40) ↔ p ∧ ¬s := by
  simp [ordinary,continuing]
--% m807-20 | 807 CMR 4.02(1)(a)–(d) | 等待执照期间的豁免不能代替合同中要求执照这一条件 | 只按一般入口，假设理事会已认定其余要件
theorem independentLicense :
    ordinary False True True True 50 ∧ ¬ordinary False True True False 50 := by
  simp [ordinary]
def paperReport (count day : Nat) (explained granted : Prop) :=
  count ≤ 50 ∧ explained ∧ granted ∧ day ≤ 10
--% m807-21 | 807 CMR 5.02(1)–(3) | 五十名扣款成员且说明理由仍须获准，获准也不延长下月十日的申报时点 | 只判书面替代通常路径，人数按扣款成员，排除另发延期
theorem waiverAndTime (d : Nat) (grant : Prop) :
    paperReport 50 d True grant ↔ grant ∧ d ≤ 10 := by simp [paperReport]
--% m807-21 | 807 CMR 5.02(3) | 若以全体雇员代替实际扣款人数判断书面申请门槛，误拒条件为未扣款人数大于剩余名额 | 只测可请求资格，不保证批准
theorem wrongDenominator (withheld rest : Nat) :
    (withheld ≤ 50 ∧ withheld+rest > 50) ↔ withheld ≤ 50 ∧ rest > 50-withheld := by omega
def summerEscape (months : Nat) (contract : Prop) :=
  (months = 11 ∨ months = 12) ∧ contract
--% m807-22 | 807 CMR 6.01–6.02(2)(b) | 把多年集体协议排除于年度合同外，会在要求十一或十二个月工作的岗位误封暑期例外 | 仅暑期排除的例外，假定协议覆盖且明确约定，不保证其他报酬条件满足
theorem multiYear (m : Nat) :
    (summerEscape m True ∧ ¬summerEscape m False) ↔ m = 11 ∨ m = 12 := by simp [summerEscape]
--% m807-23 | 807 CMR 7.02(1)–(2) | 两份表格分日补齐时，把先到日当作新申请日可能误触同伤十二个月重复申请限制 | 同一伤病，无表决例外，以上次齐件为零，采用左闭右开月份，后提交者为最后齐件
theorem completeForms (application physician : Nat) :
    (min application physician < 12 ∧ 12 ≤ max application physician) ↔
    (application < 12 ∧ 12 ≤ physician) ∨ (physician < 12 ∧ 12 ≤ application) := by omega
def payoff (pay yearEnd sixMonths retire : Nat) :=
  pay ≤ yearEnd ∧ pay ≤ sixMonths ∧ pay < retire
--% m807-24 | 807 CMR 9.06(2) | 终止雇佣后的余额付款，最迟时点由当年末、六个月届满及退休前一日三者取早 | 按整数日，退休日在零日之后，假定适用本款且允许付清，未处理联邦限额
theorem earliestStop (p y s r : Nat) (h : 0 < r) :
    payoff p y s r ↔ p ≤ min y (min s (r-1)) := by
  unfold payoff
  omega
--% m807-24 | 807 CMR 9.06(2) | 只取六个月和退休两界会误放行跨年付款，恰在当年末早于两者容许的末日 | 假定能一次付清，年末和六个月日期由日历给出，退休日不计
theorem yearBinds (y s r : Nat) :
    (∃ p, p ≤ s ∧ p < r ∧ ¬payoff p y s r) ↔ y < s ∧ y+1 < r := by
  constructor
  · rintro ⟨p,_,_,h⟩
    unfold payoff at h
    omega
  · intro h
    exact ⟨y+1, by omega, by omega, by unfold payoff; omega⟩

def eligibleLeave (start : Int) (birthRelated : Prop) := start < 0 ∧ birthRelated
--% m807-25 | 807 CMR 10.02、10.04(1) | 1975年元旦前开始但跨入新年的合格产假，若要求假期也在元旦前结束则会漏计 | 以元旦为零，birthRelated已含生育或收养、时距及其他假期要件，仅测试日期，不承诺取得额度
theorem spanningLeave (start finish : Int) (cause : Prop) :
    (eligibleLeave start cause ∧ ¬(eligibleLeave start cause ∧ finish < 0)) ↔
      start < 0 ∧ cause ∧ 0 ≤ finish := by
  unfold eligibleLeave
  grind
--% m807-25 | 807 CMR 10.05(1)–(2) | 按表列1973至1974学年与次年各一全年，买回缴款本金相差8030美分 | 两名分别符合条件的全职者，无相反薪资记录，未加利息
theorem presumedCost : 12734*5 - 11128*5 = 8030 := by decide
--% m807-35 | 807 CMR 21.04(2)–(5) | 年限按原十月学年计时，两次各不超四年产假的累计超限量等于逐次算足超出四十个月的部分 | 合格退休成员，等长工作年，限原正常工作月份，不按日历年四十八个月
theorem aggregateMonths (a b : Nat) (h : a ≤ 40 ∧ b ≤ 40) :
    min a 40 + min b 40 - min (a+b) 40 = a+b-40 := by omega
--% m807-35 | 807 CMR 21.04(3)–(5) | 两次各二十四个正常工作月，误用四十八月上限会多计八个月 | 每年十个正常工作月，假设两次均符合起始日及人员资格
theorem calendarOvercount : min (24+24) 48 - min (24+24) (4*10) = 8 := by decide

end MA.Membership35
#print axioms MA.Membership35.receiptClock
#print axioms MA.Membership35.retentionRisk
#print axioms MA.Membership35.disabilityCredit
#print axioms MA.Membership35.reducedPost
#print axioms MA.Membership35.independentLicense
#print axioms MA.Membership35.waiverAndTime
#print axioms MA.Membership35.wrongDenominator
#print axioms MA.Membership35.multiYear
#print axioms MA.Membership35.completeForms
#print axioms MA.Membership35.earliestStop
#print axioms MA.Membership35.yearBinds
#print axioms MA.Membership35.spanningLeave
#print axioms MA.Membership35.presumedCost
#print axioms MA.Membership35.aggregateMonths
#print axioms MA.Membership35.calendarOvercount
