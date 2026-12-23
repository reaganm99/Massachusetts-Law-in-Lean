import Std
namespace MA.Leave39

/- Theorems isolate necessary numeric or procedural tests. A successful test is
   never a determination of entitlement. Nat clocks use elapsed units. -/
def paid (total periods : Nat) : Prop := 0 < periods ∧ 11 * periods ≤ total
--@ 35068 16683 | 上年逐薪期人数和与11倍期数的差恰为达到带薪规模门槛所缺的最少人次 | 通常单一起算上年，跨州及临时工都计入，已处理特殊法定雇主
theorem payrollGap (sum periods added : Nat) (h : 0 < periods) :
    paid (sum + added) periods ↔ 11 * periods - sum ≤ added := by unfold paid; omega

def remittance5 (headcount med fam : Nat) := (if headcount < 25 then 2 else 5) * med + 5 * fam
--@ 16683 39065 | 逐期10名州内及1名州外工可同时达到病假带薪规模和PFML小雇主汇缴档 | 同一稳定人数，普通企业无合同工，缴费基数内，以五倍金额避免舍入
theorem distinctSizes (p med fam : Nat) (hp : 0 < p) :
    paid (10 * p + p) p ∧ remittance5 10 med fam = 2 * med + 5 * fam := by
  unfold paid remittance5; simp; omega

--@ 39065 | 医疗贡献非零时从24名到25名使同一工人的应汇额增加医疗贡献的六成 | 规模为州内法定计数含应计合同工，固定个人基数，非员工扣款
theorem thresholdJump (m f : Nat) (h : 0 < m) :
    remittance5 25 m f = remittance5 24 m f + 3*m ∧ remittance5 24 m f < remittance5 25 m f := by
  unfold remittance5; simp; omega

def paidChoice (p u used billed : Nat) : Prop :=
  billed ≤ p ∧ billed ≤ used ∧ used - billed ≤ u
--@ 16683 35068 | 规模变化前后两类结余并存时可选带薪小时数的完整区间 | 累积时性质不变，合计可用，整数小时，已符合年度使用上限及用途
theorem bankRange (p u used billed : Nat) :
    paidChoice p u used billed ↔ used - u ≤ billed ∧ billed ≤ min p used := by
  unfold paidChoice; omega

--@ 35068 | 满足90日等待后全额使用40小时所需的最少完整30小时工作块为40 | 无结转无既用、恰最低累积率、普通员工、只计完整块，同一年度
theorem fullBank (days blocks : Nat) :
    (90 ≤ days ∧ min 40 blocks = 40) ↔ 90 ≤ days ∧ 1200 ≤ 30 * blocks := by omega

def document (hours days age prior : Nat) (ending temp : Prop) : Prop :=
  hours > 24 ∨ days > 3 ∨ (ending ∧ ¬temp) ∨ prior ≥ 4 ∨ (age < 18 ∧ prior ≥ 3)
--@ 16685 35068 | 普通成人连续四个六小时班可触发规章的书证条件但未越过法条小时门槛 | 分开验证两个充分分支，非紧急，非个人事后核实，不推导法律冲突
theorem fourShortShifts : document (4*6) 4 25 0 False False ∧ ¬ (4*6 > 24) := by
  exact ⟨Or.inr (Or.inl (by decide)),by decide⟩

--@ 16685 | 临时工最后两周内短缺勤，未满18岁时的既往缺勤触发点比成人少一次 | 前三个月内不可预见且无文件，排除紧急特殊程序
theorem tempMinor (h d n age : Nat) (hh : h ≤ 24) (hd : d ≤ 3) :
    document h d age n True True ↔ (if age < 18 then 3 else 4) ≤ n := by
  unfold document; simp; split <;> omega

def delayBar (entitled waiting delayForCert : Prop) := entitled ∧ waiting ∧ delayForCert
--@ 35068 16685 | 带薪病假超过24连续排班小时且尚在七天提交期内，可要求书证与不得据缺证拖付并存 | 已享带薪资格，假定仅因等证而迟付，非无故逾期后追缴
theorem prematureHold (hours days : Nat) (hh : 24 < hours) (hd : days < 7) :
    document hours 1 30 0 False False ∧ days ≤ 7 ∧ delayBar True True True :=
  ⟨Or.inl hh,by omega,trivial,trivial,trivial⟩

def separate (equivalent splitExcess : Prop) := ¬equivalent ∨ splitExcess
--@ 16686 16688 35068 | 合规年初一次给足40小时可免追踪累积，超额分制仍需保留指定病假记录 | 超额假另定使用规则且容许员工指定，仅分开指定记录与追踪义务
theorem excessRecord (grant : Nat) (h : 40 < grant) (otherTerms : Prop) (ho : otherTerms) :
    (40 ≤ grant ∧ otherTerms) ∧ separate True True ∧ ¬ separate True False := by
  exact ⟨⟨by omega,ho⟩, Or.inr trivial, by simp [separate]⟩

def sickNotice (available required : Nat) := required ≤ 7 ∧ required ≤ available
def familyNotice (advance : Nat) (waived excused : Prop) := waived ∨ excused ∨ advance ≥ 30
--@ 16684 39063 | 预知30日时，满足病假七日书面政策但未达家庭假提前通知的区间正是7至29日 | 非紧急，雇主已履行告知，无不可控且尽快通知情形，两程序独立
theorem concurrentNotice (lead : Nat) :
    (sickNotice 30 7 ∧ 7 ≤ lead ∧ ¬familyNotice lead False False) ↔ 7 ≤ lead ∧ lead < 30 := by
  unfold sickNotice familyNotice; simp

--@ 39063 | 雇主漏告知使员工30日规则豁免，再犯按人罚款是首犯六倍 | 同一人数，§4(a)告知违规，非员工申请免证
theorem missingNotices (people lead : Nat) :
    familyNotice lead True False ∧ 300*people = 6*(50*people) :=
  ⟨Or.inl trivial,by omega⟩



def allot (family medical fmax mmax combined : Nat) :=
  family ≤ fmax ∧ medical ≤ mmax ∧ family + medical ≤ combined

--@ 39061 14075 | 普通家庭假后延长医疗假的可行增量是医疗限额与合计限额各自余额的较小值 | 本权益年内整周，已合法使用，非军人护理，延长仍需核准
theorem extensionRoom (f m extra : Nat) (h : allot f m 12 20 26) :
    allot f (m+extra) 12 20 26 ↔ extra ≤ min (20-m) (26-(f+m)) := by
  unfold allot at *; omega

--@ 39061 | 军人照护家庭假特档允许的额外组合必须越过普通家庭上限且保留合计余额 | 仅相同权益年整周比较，全部家庭假为法定军人护理的情形对照普通情形
theorem militaryOnly (f m : Nat) :
    (allot f m 26 20 26 ∧ ¬allot f m 12 20 26) ↔ 12 < f ∧ f+m ≤ 26 := by
  unfold allot; omega

--@ 39060 39061 | 私人双险计划的三项周数上限覆盖所有普通法定组合，当且仅当依次至少12、20、26 | 非军人特档，家庭、医疗和总额三重限制；仅检验周数，不断言批准
theorem privateDominates (fp mp agg : Nat) :
    (∀ f m, allot f m 12 20 26 → allot f m fp mp agg) ↔
    12 ≤ fp ∧ 20 ≤ mp ∧ 26 ≤ agg := by
  constructor
  · intro h
    have h₁ := h 12 14 (by unfold allot; decide)
    have h₂ := h 6 20 (by unfold allot; decide)
    unfold allot at *; omega
  · intro h f m hm
    unfold allot at *; omega

--@ 39060 39061 | 单项各多给一周仍可能拒绝法定12加14周组合 | 双险计划总量上限25，其他审批条件不在此模型
theorem richerButShort :
    allot 12 14 12 20 26 ∧ ¬ allot 12 14 13 21 25 := by unfold allot; omega

def wait (day : Nat) (birthChain extension : Prop) :=
  day < 7 ∧ ¬birthChain ∧ ¬extension
--@ 39061 39062 14075 | 同在首七个日历日，普通新假与有证明孕产医疗假紧接家庭假或获批延期的等待状态不同 | day从0开始，排除其他例外，等待豁免不等同批准或放款
theorem noSecondWait (d : Nat) (hd : d < 7) :
    wait d False False ∧ ¬ wait d True False ∧ ¬ wait d False True := by
  simp [wait,hd]

-- Scale the whole amount by 100. Above half the state wage s, the
-- replacement is 0.8(s/2)+0.5(w-s/2) = 0.5w+0.15s.
def base100 (w s : Nat) := if 2*w ≤ s then 80*w else 50*w + 15*s
def gross100 (w s : Nat) := min (base100 w s) (64*s)

--@ 39062 | 年调后周给付恰达上限的充要条件为个人平均周薪至少为州均薪的98% | §3(b)全周，纳入缴费口径，初始850美元阶段除外，连续比例未舍入，未抵减
theorem capThreshold (w s : Nat) :
    gross100 w s = 64*s ↔ 50*w ≥ 49*s := by
  unfold gross100 base100; split <;> omega

--@ 39062 | 定州均薪下增加计入周薪，满周毛给付不会下降且增幅不超过增加额八成 | 年调后未舍入、无抵减或比例折算
theorem wageSlope (w delta s : Nat) :
    gross100 w s ≤ gross100 (w+delta) s ∧
    gross100 (w+delta) s ≤ gross100 w s + 80*delta := by
  unfold gross100 base100; split <;> split <;> omega

--@ 39062 | 年调后雇员自愿病假补足不越平均周薪的最大空间是两档工资缺口与封顶缺口的最大值 | 2023年11月1日起提交申请，整周，无其他替代收入，百倍金额；超额仅失去本项不抵减保障
theorem supplementRoom (w s top100 : Nat) :
    gross100 w s + top100 ≤ 100*w ↔
    top100 ≤ max (20*w) (max (50*w - 15*s) (100*w - 64*s)) := by
  unfold gross100 base100; split <;> omega

--@ 39060 39062 | 私人计划的计算额及最高额均不低于法定值时，两者较小值也足以覆盖法定周给付 | 仅金额下界，年调后全周无抵减，不代表满足其他审批条件
theorem privateBenefit (w s raw cap : Nat) (hr : base100 w s ≤ raw) (hc : 64*s ≤ cap) :
    gross100 w s ≤ min raw cap := by unfold gross100; omega

def majorityWorkforce (contracts employees : Nat) := 2 * contracts > contracts + employees
--@ 14068 39065 | 在已正确扣除豁免者的稳定人员构成下，合同工严格过半且法定合计仍低于25时普通雇员最多11名 | §2.03快照1099-MISC、§151A分类已外判；同一州内恒定构成，覆盖主体计合同工
theorem smallCovered (c e : Nat) (h : majorityWorkforce c e) (hs : c+e < 25) :
    e ≤ 11 ∧ majorityWorkforce 12 11 := by unfold majorityWorkforce at *; omega

--@ 39066 | 信托基金低于140%目标时所需最少新增年化余额，等于五倍缺口向上除五 | 仅目标算术，支出含管理费，单位整数，不推出特定年度缴费率
theorem reserveFloor (spent available added : Nat) :
    7*spent ≤ 5*(available+added) ↔ (7*spent - 5*available + 4) / 5 ≤ added := by omega

def statuteStatement (willful actual : Prop) := willful ∧ actual
--@ 39064 14080 | 仅应知而无实际知悉的错误陈述，规章故意认定条件与成文法实际知悉条件可分离 | 仅申请人为获益提供错误信息，非善意事实错误，非隐瞒；不推论当然拒付或规章无效
theorem knowledgeGap (actual constructive : Prop) :
    ((actual ∨ constructive) ∧ ¬statuteStatement True actual) ↔
    constructive ∧ ¬actual := by unfold statuteStatement; grind


def presumptive (change nontrivial during afterLeave afterProceedings : Prop) :=
  change ∧ nontrivial ∧ (during ∨ afterLeave ∨ afterProceedings)
def rebuttal (clear independent sameTime sameMode noRetaliation : Prop) :=
  clear ∧ noRetaliation ∧ independent ∧ sameMode ∧ sameTime
--@ 39068 14081 | 休假期间实质减薪即使证明独立理由和同一方式，不能证明同时点仍不满足反驳组合 | 休假或复职后与程序结束后分别输入六个月窗口，不含善意举报，政策证据效力另判
theorem timingEssential (a b clear : Prop) :
    presumptive True True True a b ∧ ¬rebuttal clear True False True True := by
  simp [presumptive,rebuttal]

def sickAdverse (discipline threat bonusOnly : Prop) :=
  (discipline ∨ threat) ∧ ¬bonusOnly
--@ 16687 35068 | 仅未获出勤奖励与因合法使用病假而受考勤惩戒威胁分属不同分支 | 合规奖励制度且无其他不利行为，对比情形威胁因果已定
theorem incentiveDistinction :
    ¬sickAdverse False False True ∧ sickAdverse False True False := by simp [sickAdverse]

def appealDay (minute today next : Nat) := if 1020 < minute then next else today
--@ 14079 | 非邮递申诉在十日期限最后一天超过17时收到会跨期，17时整未跨期 | §2.14(3)(6)日历日，末日营业，收件日起算，无延期，行政复核
theorem closeOfBusiness (receipt next minute : Nat) (hn : receipt+10 < next) :
    appealDay minute (receipt+10) next ≤ receipt+10 ↔ minute ≤ 1020 := by
  unfold appealDay; split <;> omega

--@ 14079 39067 39060 | 私人计划驳回后的行政申诉与终局后诉讼，若相对各自收件的天数相同则11至30天仅满足后一期限 | 私人计划内部程序完结，行政申请副本已给雇主，无迟延豁免，法院地点另核
theorem twoReviews (admin final lag : Nat) :
    (admin+10 < admin+lag ∧ final+lag ≤ final+30) ↔ 11 ≤ lag ∧ lag ≤ 30 := by omega

--@ 14079 39067 | 听证后最迟30日决定，若同日营业时间内电送达，及时提诉相对听证不超过60日 | 部门终局，推定收件未被推翻；收件迟于决定时不适用
theorem hearingBound (hearing decision filed : Nat)
    (hd : decision ≤ hearing + 30) (hf : filed ≤ decision + 30) :
    filed ≤ hearing + 60 := by omega

def denyComplete (reasons rights : Prop) := reasons ∧ rights
--@ 14074 14079 | 书面拒绝给理由漏救济说明即内容不全，即便本人十日内申诉 | 未推导期限停止或拒绝无效
theorem timelyDespiteDefect (received : Nat) :
    ¬denyComplete True False ∧ received + 9 ≤ received + 10 := by
  simp [denyComplete]

--@ 39062 14078 | 间歇假一周比例为五分之二时按全周给付折算而非先将工资折成五分之二 | 州均薪及个人均薪均1000，整周已年调封顶，精确数无抵减
theorem prorateAfterCap :
    2*gross100 1000 1000 = 5*25600 ∧ 2*gross100 1000 1000 < 5*gross100 400 1000 := by decide

--@ 14076 | 间歇家庭医疗假重复复工证明的30日间隔在三次相邻请求上强制首尾相隔至少60天 | 每次均有相关安全担忧，另有病假证明惯例也不能缩短该规章间隔
theorem returnSpacing (first second third : Nat)
    (h : first+30 ≤ second) (k : second+30 ≤ third) : 60 ≤ third-first := by omega

--@ 14075 | 延长申请完整时间取所需信息收到与向雇主索取后十工作日之早者，晚到不再后移 | 单一工作日轴，信息类型按§2.10(4)(b)(c)，非自动批准
theorem completionBound (request arrival later : Nat) (h : request+10 ≤ arrival) :
    min (arrival+later) (request+10) = min arrival (request+10) := by omega

--@ 14073 39061 | 每周固定20小时的兼职员工照护重病家人，每周休五小时连续48周正好用完普通家庭假 | 2021年7月起，同一权益年，其他仅已有至多14周医疗假，已满足医疗必要性，按比例计
theorem partTimeCare (weeks medical : Nat) (h : medical ≤ 14) :
    (weeks*5 ≤ 12*20 ∧ 20*medical ≤ 20*20 ∧ weeks*5 + 20*medical ≤ 26*20) ↔
    weeks ≤ 48 := by omega

def assessment (payroll rate benefits : Nat) := payroll*rate + 10000*benefits
--@ 39067 14070 | 未汇缴评估总额超过工资额乘费率部分恰为相应已付福利 | 同一违规期间，万分率，规章正当事由调整前，无员工转嫁
theorem omittedBenefits (payroll rate benefits : Nat) :
    assessment payroll rate benefits - payroll*rate = 10000*benefits := by
  unfold assessment; omega

def quarterComplete (report payment deadline : Nat) :=
  report ≤ deadline ∧ payment ≤ deadline
--@ 14069 39066 | 季报和缴费在税务期限内完成仍可能错过主任另行调取资料的十日期限 | 同一日历日轴，已选参保自雇者，逾期仅可能承担费用
theorem twoFilings (request deadline : Nat) (h : request+10 < deadline) :
    quarterComplete deadline deadline deadline ∧ ¬ deadline ≤ request+10 := by
  unfold quarterComplete; omega

--@ 39059 | 镇大会仅赞成反对票时，通过PFML所需最少赞成票为总票半数下取整加一，与病假另行接受分开 | 适格镇大会，无弃权，过半基数已定，该票只处理175M，不推定另行表决或拨款
theorem municipalVote (yes no : Nat) :
    2*yes > yes+no ↔ (yes+no)/2 + 1 ≤ yes := by omega


end MA.Leave39
#print axioms MA.Leave39.payrollGap
#print axioms MA.Leave39.distinctSizes
#print axioms MA.Leave39.thresholdJump
#print axioms MA.Leave39.bankRange
#print axioms MA.Leave39.fullBank
#print axioms MA.Leave39.fourShortShifts
#print axioms MA.Leave39.tempMinor
#print axioms MA.Leave39.prematureHold
#print axioms MA.Leave39.excessRecord
#print axioms MA.Leave39.concurrentNotice
#print axioms MA.Leave39.missingNotices
#print axioms MA.Leave39.extensionRoom
#print axioms MA.Leave39.militaryOnly
#print axioms MA.Leave39.privateDominates
#print axioms MA.Leave39.richerButShort
#print axioms MA.Leave39.noSecondWait
#print axioms MA.Leave39.capThreshold
#print axioms MA.Leave39.wageSlope
#print axioms MA.Leave39.supplementRoom
#print axioms MA.Leave39.privateBenefit
#print axioms MA.Leave39.smallCovered
#print axioms MA.Leave39.reserveFloor
#print axioms MA.Leave39.knowledgeGap
#print axioms MA.Leave39.timingEssential
#print axioms MA.Leave39.incentiveDistinction
#print axioms MA.Leave39.closeOfBusiness
#print axioms MA.Leave39.twoReviews
#print axioms MA.Leave39.hearingBound
#print axioms MA.Leave39.timelyDespiteDefect
#print axioms MA.Leave39.prorateAfterCap
#print axioms MA.Leave39.returnSpacing
#print axioms MA.Leave39.completionBound
#print axioms MA.Leave39.partTimeCare
#print axioms MA.Leave39.omittedBenefits
#print axioms MA.Leave39.twoFilings
#print axioms MA.Leave39.municipalVote
