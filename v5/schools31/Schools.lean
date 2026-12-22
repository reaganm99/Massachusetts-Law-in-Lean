import Std
namespace MA.Schools31

def maintenance (cost : Nat) (used agreement : Bool) :=
  decide (cost ≤ 150000) && used && agreement
-- https://www.doe.mass.edu/lawsregs/603cmr10.html
--% m603-17 | 603 CMR 10.02, 10.04(1)(f) | 同校单项目拆分的两张发票各未超限，合计越限仍不能作为特殊维修；限内的校外物业还需协议 | 限非教育市政部门本地收入支出，整美元、延长寿命的同一项目，校外非校园物业由公校使用，限直接成本，不推导其他科目
theorem invoice (x y : Nat) (hx : x≤150000) (hy : y≤150000) (total : x+y>150000) :
    maintenance x true true ∧ maintenance y true true ∧
    ¬maintenance (x+y) true true ∧ ¬maintenance x true false := by
  simp [maintenance,hx,hy]
  omega

def requestTimely (schoolReceipt boardReceipt : Nat) :=
  schoolReceipt ≤ boardReceipt ∧ boardReceipt ≤ schoolReceipt + 15
-- https://www.doe.mass.edu/lawsregs/603cmr1.html
--% m603-143 | 603 CMR 1.12(4)–(5) | 撤销先期通知按生效前60日发送时，最后可收到听证申请之日至生效尚有45日减途中时间，非固定45日 | 非即时停办、依法有听证权、书面申请致委员会，途中不超过45日，按日差
theorem transit (delay : Nat) (hd : delay ≤ 45) :
    requestTimely delay (delay+15) ∧ ¬requestTimely delay (delay+16) ∧
    60-(delay+15)=45-delay := by unfold requestTimely; omega

def assistance (broad bottom subgroup graduation participation : Bool) :=
  broad || bottom || subgroup || graduation || participation
-- https://www.doe.mass.edu/lawsregs/603cmr2.html
--% m603-144 | 603 CMR 2.03(3)(b) | 只看全州后十分位与全面支持状态时，漏判恰发生于其余三项任一触发且前二项均无 | 限学校年度分类；分组低表现、毕业率、参评率以法定框架认定为输入
theorem targeted (a b c d e : Bool) :
    (assistance a b c d e ∧ ¬(a || b)) ↔ ¬a ∧ ¬b ∧ (c ∨ d ∨ e) := by
  simp [assistance]; grind

def toSuperintendent (schools : Nat) (outsidePrincipal : Bool) :=
  decide (schools>1) || outsidePrincipal
def licensedRequired (left right : Nat) := 5 ≤ left + right
-- https://www.doe.mass.edu/lawsregs/603cmr4.html
--% m603-145 | 603 CMR 4.03(1)(b) | 两校各不足五项仍可触发学区聘任义务，恰满五且均不足五时两校必各有项目；跨校监管向主管学区者报告 | 综合公立高中不同已批项目，假定同一主任监管全部项目，不排除其他报告线
theorem pooledPrograms (l r : Nat) (h : l+r=5) (x : l<5) (y : r<5) :
    licensedRequired l r ∧ 0<l ∧ 0<r ∧ ¬licensedRequired l 0 ∧ ¬licensedRequired 0 r ∧
    toSuperintendent ((if l>0 then 1 else 0)+(if r>0 then 1 else 0)) false := by
  unfold licensedRequired toSuperintendent
  grind

def appeal (parent superintendent committee : Nat) :=
  parent≤30 ∧ superintendent≤15 ∧ committee≤30
-- https://www.doe.mass.edu/lawsregs/603cmr5.html
--% m603-146 | 603 CMR 5.03(1)–(5) | 三段明定期限不推出从校长决定到地方终局必在75日内，向学校委员会另提请求的等待期独立 | 无特殊情形，假设各段用满且其余程序满足；只论本条未明定额外等待上限，不授权无限拖延
theorem omittedGap (gap : Nat) :
    appeal 30 15 30 ∧ (30+15+gap+30>75 ↔ 0<gap) := by unfold appeal; omega

def majorityPassed (passed tested : Nat) := 2*passed>tested
-- https://www.doe.mass.edu/lawsregs/603cmr7.html
--% m603-147 | 603 CMR 7.02 Aggregate Pass Rate | 同一类别每人两试，一人全过、另一人只过一试，按试次得过半而法定按人全过恰半 | 同类别完成培养且参加考试者，过半只为比较基准，非设定合格线
theorem attempts (pairs : Nat) (h : 0<pairs) :
    majorityPassed (3*pairs) (4*pairs) ∧ ¬majorityPassed pairs (2*pairs) := by
  unfold majorityPassed;omega

def averageOK (a b : Nat) := a+b≤2*25
-- https://www.doe.mass.edu/lawsregs/603cmr8.html
--% m603-148 | 603 CMR 8.01(2), 8.03 | 两班等权平均时首班超过25的人数可由另一班等额或更多空位弥补 | 无已准困难豁免，假定以这两个班为平均范围，未断定实际平均单位
theorem averageCap (extra second : Nat) :
    averageOK (25+extra) second ↔ second+extra≤25 := by unfold averageOK;omega

def mayStart (stepsRequired written : Bool) := !stepsRequired || written
-- https://www.doe.mass.edu/lawsregs/603cmr14.html
--% m603-150 | 603 CMR 14.04(5) | 纠正通知与修订均用满所列时限仍不能按120日自动启动，另需书面许可 | 拟议英语学习项目，假定无送达间隔，通知要求已落实，附条件另计，不假定沉默许可
theorem revision (n r : Nat) (h : n≤90) (k : r≤30) :
    n+r≤120 ∧ ¬mayStart true false ∧ mayStart true true := by
  exact ⟨by omega,by decide,by decide⟩

def imbalance (m total : Nat) := 2*m>total
def isolation (m total : Nat) := 10*(total-m)>3*total
-- https://www.doe.mass.edu/lawsregs/603cmr17.html
--% m603-151 | 603 CMR 17.01, 17.02(1) | 按发布文字失衡与孤立可同时出现，区间严格大于50%且小于70%，10月普查若同分布还触发通知 | 按旧页明文非少数群体超过30%及两类互补，不裁定分类合法性或拨款，限文本审计
theorem censusOverlap (m t : Nat) (h : m≤t) :
    imbalance m t ∧ isolation m t ↔ 2*m>t ∧ 10*m<7*t := by
  unfold imbalance isolation;omega

def waking (n w : Nat) := 4*w≤n ∧ n≤6*w
def sleeping (n w : Nat) := 6*w≤n ∧ n≤8*w
-- https://www.doe.mass.edu/lawsregs/603cmr18.html
--% m603-152 | 603 CMR 18.03(2), 18.06 | 固定同一学生数和工作人员数同时满足醒时与睡时通常比例，比例必须恰为六比一 | 2026年8月17日施行文本，非上课醒时与睡时、人数为正，无批准替代比例，仅比例不等于批准
theorem dualRatio (n w : Nat) : waking n w ∧ sleeping n w ↔ n=6*w := by
  unfold waking sleeping;omega

def parentExercise (age : Nat) (limited inspect : Bool) :=
  decide (age<18) || !limited || inspect
-- https://www.doe.mass.edu/lawsregs/603cmr23.html
--% m603-153 | 603 CMR 23.01(2)–(3) | 家长查阅与其他可限制权利分离恰在年满十八且有效书面限制时 | 仅本条年龄规则，普通家长无其他独立禁令，限制覆盖被比较的权利
theorem inspection (age : Nat) (limited : Bool) :
    parentExercise age limited true ≠ parentExercise age limited false ↔
    18≤age ∧ limited := by
  cases limited <;> simp [parentExercise]

def separationBar (bySex solelySpecific otherGround : Bool) :=
  otherGround || (bySex && !solelySpecific)
-- https://www.doe.mass.edu/lawsregs/603cmr26.html
--% m603-154 | 603 CMR 26.03(3)–(5) | 仅专门内容片段的按性别分授例外不扩至混合片段，也不能解除另一项禁用分类 | 限公校本条排课，专门内容为纯人类性学教学，其他法另查
theorem segment (s p other : Bool) :
    separationBar s p other ≠ separationBar s false other ↔
    s ∧ p ∧ ¬other := by cases s <;> cases p <;> cases other <;> decide

def yearOK (scheduled lost : Nat) (operatingWaiver : Bool) : Prop :=
  185≤scheduled ∧ (operatingWaiver ∨ 180≤scheduled-lost)
-- https://www.doe.mass.edu/lawsregs/603cmr27.html
--% m603-155 | 603 CMR 27.03(2)–(3), 27.06(2) | 排定185天恰有五天停课余量；仅豁免运行下限仍不能补正排定不足 | 普通中小学，无补课，非幼儿园，不含其他全面豁免或紧急修改，豁免指已经获准
theorem schedule (lost : Nat) :
    (yearOK 185 lost false ↔ lost≤5) ∧ ¬yearOK 184 lost true := by
  simp [yearOK];omega

def septYear (birth : Nat) := birth + 6
abbrev underSixAtStart (birthMonth : Nat) := 9 < birthMonth
-- https://www.doe.mass.edu/lawsregs/603cmr8.html
--% m603-148 | 603 CMR 8.02, 8.03 | 按出生年加六的九月入学与要求已满六岁会在十至十二月出生者身上相差一学年 | 无困难豁免，只比较强制起点；不限制地方较早许可入学，排除九月生日的具体日歧义
theorem birthday (y m : Nat) (lo : 10≤m) (hi : m≤12) :
    underSixAtStart m ∧ m-9≤3 ∧
    (if underSixAtStart m then y+7 else y+6)=septYear y + 1 := by
  unfold underSixAtStart septYear
  split <;> omega

end MA.Schools31
#print axioms MA.Schools31.invoice
#print axioms MA.Schools31.transit
#print axioms MA.Schools31.targeted
#print axioms MA.Schools31.pooledPrograms
#print axioms MA.Schools31.omittedGap
#print axioms MA.Schools31.attempts
#print axioms MA.Schools31.averageCap
#print axioms MA.Schools31.revision
#print axioms MA.Schools31.censusOverlap
#print axioms MA.Schools31.dualRatio
#print axioms MA.Schools31.inspection
#print axioms MA.Schools31.segment
#print axioms MA.Schools31.schedule
#print axioms MA.Schools31.birthday
