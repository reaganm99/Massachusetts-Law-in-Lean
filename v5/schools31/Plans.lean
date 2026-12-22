import Std
namespace MA.Plans31

def surplusOK (prior current spending cap : Nat) :=
  prior+current ≤ cap ∧ 4*(prior+current) ≤ spending
-- https://www.doe.mass.edu/lawsregs/603cmr50.html
--% m603-168 | 603 CMR 50.07(9) | 本年结余单独在限内仍可因以前年度结转而超限，恰在旧款超过协议及法定两项剩余额度中较小者时 | 整数同单位，支出为上年一般基金，扣除合格资本准备金、指定信托及预付项，协议上限已折金额
theorem carryover (old cur spend cap : Nat) (h : surplusOK 0 cur spend cap) :
    ¬surplusOK old cur spend cap ↔ old > min cap (spend/4)-cur := by
  unfold surplusOK at *
  omega

def rely (recent residualOK : Bool) (gaps : Nat) (sub still : Bool) :=
  recent && residualOK && (decide (gaps≤24) || (sub && still))
inductive Cost | worker | employer deriving DecidableEq
def pay (canRely : Bool) := if canRely then Cost.employer else Cost.worker
-- https://www.doe.mass.edu/lawsregs/603cmr51.html
--% m603-169 | 603 CMR 51.06(3), (5) | 总中断超过两年时，仍获原雇主认可的代课身份只补足就业条件；异地居住限制不符则再查费用回到本人 | 前次有利结果七年内且无不适任记录，居住按每段不超过三年，工作空档整月合计；可依赖但自愿重查才由雇主付款
theorem repeatCost (gaps : Nat) (h : gaps>24) (res sub still : Bool) :
    pay (rely true res gaps sub still) = .employer ↔ res ∧ sub ∧ still := by
  cases res <;> cases sub <;> cases still <;>
    simp [pay,rely,show ¬gaps≤24 by omega]

def nonattendanceVoid (attendingByCutoff grantedExtension : Bool) :=
  !attendingByCutoff && !grantedExtension
-- https://www.doe.mass.edu/lawsregs/603cmr52.html
--% m603-170 | 603 CMR 52.04(4)(a) | 开办年度的通常三至五年证期不能消除授证后19个月无人到读的失效条款，获延期则此失效原因不触发 | 期限按月份换算作长度比较，两时钟起点不同，届满在读事实外置，非推定延期后持续有效
theorem opening (years : Nat) (lo : 3≤years) (hi : years≤5) (ext : Bool) :
    (19 < 12*years ∧ 12*years ≤ 60) ∧
    (nonattendanceVoid false ext ↔ ¬ext) := by
  simp [nonattendanceVoid]; omega

def longTreatment (first second : Nat) := 10<first+second
-- https://www.doe.mass.edu/lawsregs/603cmr53.html
--% m603-171 | 603 CMR 53.02 In-school Suspension | 单次未越十日的两段校内停课仍可能按长期处理，误计仅限课外活动的排除日会在累计本不超十日时产生假阳性 | 同一学年多次普通违规、日期不重叠，只论正当程序、上诉及报告的分类
theorem activityDays (x y events : Nat) :
    (¬longTreatment x y ∧ longTreatment x (y+events) ↔
      x+y≤10 ∧ events>10-(x+y)) ∧ longTreatment 6 5 := by
  unfold longTreatment;omega

def transfer (notice receipt sent : Nat) :=
  notice≤5 ∧ notice≤receipt ∧ receipt≤sent ∧ sent≤receipt+10
-- https://www.doe.mass.edu/lawsregs/603cmr54.html
--% m603-172 | 603 CMR 54.03(3)(a)–(b) | 康复高中录取后两段传递的工作日上界为15加通知送达间隔，非一律15 | 学生最近在居住学区就读，按通知发出与收到分别计，仅外限；尽快义务仍独立
theorem receiptDelay (n r s : Nat) (h : transfer n r s) :
    s≤15+(r-n) ∧ transfer 5 6 16 := by
  unfold transfer at *
  omega

def metrics (standard district : Nat) (districtRigorous : Bool) :=
  3≤standard+district ∧ (0<district → districtRigorous)
-- https://www.doe.mass.edu/lawsregs/603cmr55.html
--% m603-173 | 603 CMR 55.03(2)(c), 55.04 | 恰填三项时，替换一个标准指标为学区指标不会改变总数，却令学区三年目标严格程度成为必要条件 | 两类分别计数，假设标准目标由主管部门提供，严格程度已按法定标准比较，仅指标环节
theorem localTargets (d : Nat) (h : 0<d) (k : d≤3) (rigorous : Bool) :
    metrics 3 0 false ∧ (metrics (3-d) d rigorous ↔ rigorous) := by
  unfold metrics
  simp [h,show 3≤3-d+d by omega]

def letterOrdinary (years : Nat) (endorsement : Bool) :=
  decide (2≤years) && endorsement
def letterAdvanced (prior specialty certifiedTerms : Bool) :=
  prior && specialty && certifiedTerms
-- https://www.doe.mass.edu/lawsregs/603cmr57.html
--% m603-175 | 603 CMR 57.03(3)–(4), 57.06(1) | 在高级专门口译经历及证明齐备时，截止前仅一年经历不满足普通背书路线，但高级背书句未列两年条件 | 未来条文2027年9月1日才生效，无另准豁免；假设学区主责及双语证明齐备，仅按背书句比较，不断言最终资格
theorem endorsement : ¬letterOrdinary 1 true ∧ letterAdvanced true true true := by decide

def presumption (overlap closure contraryEstablished : Bool) :=
  overlap && closure && !contraryEstablished
def statusClear (privateSchool overlap closure contraryEstablished : Bool) :=
  !privateSchool && !presumption overlap closure contraryEstablished
-- https://www.doe.mass.edu/lawsregs/603cmr52.html
--% m603-170 | 603 CMR 52.04(4)(b) | 反证成功仅在非私立学校申请人且治理层关联与关闭事实齐备时改变这两个障碍的联合结果 | 含教会学校；关闭含临近申请时拟关闭，反证指主管部门可据事实判断获公费并非首要原因，不保证发证
theorem rebut (privateSchool overlap closure : Bool) :
    statusClear privateSchool overlap closure false ≠ statusClear privateSchool overlap closure true ↔
      ¬privateSchool ∧ overlap ∧ closure := by
  cases privateSchool <;> cases overlap <;> cases closure <;> decide

def uncheckedNotice (tool information specialized : Bool) :=
  tool && information && !specialized
-- https://www.doe.mass.edu/lawsregs/603cmr57.html
--% m603-175 | 603 CMR 57.05(3), 57.06(1)–(2) | 单看没有专业术语就允许免校译，会在非信息通知或非指定沟通工具场景多放行 | 2027年9月1日才施行；公校面向英语能力有限家长，假设未获豁免，仅比较该项明示例外
theorem documentCheck (a b c : Bool) :
    (¬c ∧ ¬uncheckedNotice a b c) ↔ ¬c ∧ (¬a ∨ ¬b) := by
  cases a <;> cases b <;> cases c <;> decide

end MA.Plans31
#print axioms MA.Plans31.carryover
#print axioms MA.Plans31.repeatCost
#print axioms MA.Plans31.opening
#print axioms MA.Plans31.activityDays
#print axioms MA.Plans31.receiptDelay
#print axioms MA.Plans31.localTargets
#print axioms MA.Plans31.endorsement
#print axioms MA.Plans31.rebut
#print axioms MA.Plans31.documentCheck
