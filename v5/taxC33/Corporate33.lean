import Std
namespace MA.Corporate33

def power (retail delivery plant : Bool) := if retail then delivery else plant
-- https://www.mass.gov/regulations/830-CMR-633810-apportionment-of-income-of-electric-industry
--% m830-169 | 830 CMR 63.38.10(3)(a),(c) | 同一发电商零售和批发归属分歧恰在交付州和发电州不同一侧时 | 仅自产单厂，两地各以是否在麻州表示，排除转售商
theorem generator (d p : Bool) : power true d p ≠ power false d p ↔ d≠p := by simp [power]

abbrev tel3 (phone total bundle : Nat) := phone-(total-bundle)/3
-- https://www.mass.gov/regulations/830-CMR-633811-apportionment-of-income-of-telecommunications-industry
--% m830-171 | 830 CMR 63.38.11(5)(h)1 | 三项打包降价时等额分摊和按单价比例分摊仅在电话占三分之一时相同 | 合计120美元，套餐90美元，电话至少10美元，比较四倍金额免舍入
theorem bundleShare (phone : Nat) (h : phone≥10) :
 4*tel3 phone 120 90=3*phone ↔ phone=40 := by unfold tel3;omega

def securities (instrument investment earlyOther lateOther : Bool) :=
 instrument && investment && !(earlyOther || lateOther)
-- https://www.mass.gov/regulations/830-CMR-6338b1-massachusetts-taxation-of-security-corporations
--% m830-173 | 830 CMR 63.38B.1(3)(a)–(b) | 年末持有合格投资不能弥补年初另营业务，年末快照会误判 | 限全年专营及证券投资条件，申请与分类决定另审
theorem yearEnd (early : Bool) : securities true true early false ↔ early=false := by cases early <;> decide

abbrev veteran (newHire : Bool) (delay employees : Nat) :=
 employees≤100 ∧ delay≤if newHire then 6 else 0
-- https://www.mass.gov/regulations/830-CMR-6338gg1-veterans-hiring-credit
--% m830-175 | 830 CMR 63.38GG.1(4)(a)2–3,(b)2 | 退伍军人认证新旧路径扩大范围恰在不超百人的雇主且迟一至六整月 | 以2024年8月8日为界，旧组自2017年7月1日，雇用日即开工，认证不早于开工，其余均已满足
theorem extended (m e : Nat) :
 (veteran true m e ∧ ¬veteran false m e) ↔ e≤100 ∧ 1≤m ∧ m≤6 := by
 simp [veteran];omega

def apprentice (w days : Nat) (cert : Bool) := if days≥180 ∧ cert=true then min 4800 (w/2) else 0
-- https://www.mass.gov/regulations/830-CMR-6338hh1-apprentice-tax-credit
--% m830-176 | 830 CMR 63.38HH.1(3),(5) | 续聘两名学徒工资合计19200仍可能比合并计算低2400，天数或续证不足另失资格 | 仅已获初次抵免、续年在二十名内，美元整偶工资
theorem wages :
 apprentice 4800 180 true + apprentice 14400 180 true + 2400 = 9600 ∧
 apprentice 14400 179 true=0 ∧ apprentice 14400 180 false=0 := by decide

abbrev detc10 (pay : Nat) := min 20000 (3*pay)
-- https://www.mass.gov/regulations/830-CMR-6338jj1-disability-employment-tax-credit
--% m830-177 | 830 CMR 63.38JJ.1(3),(4)(a)6 | 残障就业续年把跨年连续就业期的上年工资混入会高估抵免，恰在上年工资为正且当年未触顶 | 假定合格且适用续年2000上限、满足连续十二月，整美元工资，比较抵免的十分之一美元单位数
theorem priorWage (prior now : Nat) :
 detc10 (prior+now)>detc10 now ↔ prior>0 ∧ now≤6666 := by unfold detc10;omega

def guardCredit (year : Nat) (renewed : Bool) (unused : Nat) :=
 (if year=1 ∧ renewed=true then 2000 else 0) + (if 1≤year ∧ year≤3 then unused else 0)
-- https://www.mass.gov/regulations/830-CMR-6338kk1-national-guard-hiring-tax-credit
--% m830-178 | 830 CMR 63.38KK.1(3),(6) | 未作续聘认证仍可在第三后续年使用首年结余，第四年不能，续证另增加第二笔 | 已申领首年，结余仅首笔且不超2000，税负够高，排除第二笔再结转
theorem second (u : Nat) :
 guardCredit 1 true u=guardCredit 1 false u+2000 ∧ guardCredit 3 false u=u ∧
 guardCredit 4 false u=0 := by simp [guardCredit,Nat.add_comm]

abbrev research100 (q base basic : Nat) := 10*(q-base)+15*basic
-- https://www.mass.gov/regulations/830-CMR-6338m1-massachusetts-research-credit
--% m830-179 | 830 CMR 63.38M.1(3)(a) | 合格研究费用低于基数不会产生负项冲掉基础研究付款抵免 | 1998修订文本算法，独立核定两类输入，不推其他年度现行公式，金额百分之一美元
theorem independentBase (q b p : Nat) (h : q<b) (k : 0<p) :
 research100 q b p=15*p ∧ 0<research100 q b p := by unfold research100;omega

def deemedDisposal (claimed partialLease individualCorp : Bool) (ownership : Nat) :=
 claimed && partialLease && !(individualCorp && decide (ownership=100))
-- https://www.mass.gov/regulations/830-CMR-6338n1-economic-opportunity-area-credit
--% m830-181 | 830 CMR 63.38N.1(5)(b)1,(c) | 抵免后部分出租，个人与公司99%持股仍触发出租部分处置规则，100%关系阻却该路径 | 1998文本，仅考察第1种关系且无其他关联，总持股含间接，未计算实际追回额
theorem ownerException :
 deemedDisposal true true true 99 ∧ ¬deemedDisposal true true true 100 ∧
 ¬deemedDisposal false true true 99 := by decide

abbrev brown (cost reimb assessed : Nat) := 20*(cost-reimb)≥3*assessed
-- https://www.mass.gov/regulations/830-CMR-6338q1-massachusetts-brownfields-tax-credit
--% m830-183 | 830 CMR 63.38Q.1(4)(a)–(b) | 合格成本恰达估值百分之十五时，未来将收到一单位补偿也会使净成本失格 | 仅该比率门槛，单地产估值为20倍正单位，补偿属于可扣项目
theorem promised (n : Nat) (h : n>0) :
 brown (3*n) 0 (20*n) ∧ ¬brown (3*n) 1 (20*n) := by unfold brown;omega

abbrev theater100 (x y cert : Nat) := min (100*cert) (min 700000000 (35*(min x 100000 + min y 100000)))
-- https://www.mass.gov/regulations/830-CMR-6338qq1-live-theater-tax-credit
--% m830-184 | 830 CMR 63.38QQ.1(2) Payroll,(3) | 两位员工同总薪资不同分布，证书额度低时掩盖差异，超过35000美元时平均分配抵免更高 | 2026公布文本，同年合格州内工资，其余支出和政府资金为零，已获终证，比较百分之一美元
theorem production (c : Nat) :
 theater100 100000 100000 c > theater100 200000 0 c ↔ 35000<c := by
 unfold theater100;omega

abbrev restoration (expenses credit issued available : Nat) (finalCert placed : Bool) :=
 finalCert=true ∧ placed=true ∧ credit*5≤expenses ∧ issued+credit≤available
-- https://www.mass.gov/regulations/830-CMR-6338r1-historic-rehabilitation-tax-credit
--% m830-185 | 830 CMR 63.38R.1(3)(a),(d) | 单个修缮项目按两成达上限仍可能超过年度证书总额 | 2006修订文本，仅检必要条件，已有发证额不含本笔，未推实际分配率
theorem remaining (q : Nat) :
 restoration 500 100 q 800 true true ↔ q≤700 := by simp [restoration] <;> omega

abbrev grossFiling (gross : Nat) := gross≥1000
-- https://www.mass.gov/regulations/830-CMR-6338t1-taxation-of-unrelated-business-income-of-exempt-organizations
--% m830-188 | 830 CMR 63.38T.1(6) | 无关业务毛收入减费用后净额不足千元的错误筛选，会漏掉整个毛额达标而费用超过超额的区间 | 免税实体申报触发，费用为假设可扣额，未计算应税收入
theorem grossOnly (g e : Nat) :
 (grossFiling g ∧ ¬grossFiling (g-e)) ↔ g≥1000 ∧ g<e+1000 := by unfold grossFiling;omega

def shield (owner independent carrier : Bool) := owner && !independent && !carrier
-- https://www.mass.gov/regulations/830-CMR-63391-corporate-nexus
--% m830-189 | 830 CMR 63.39.1(4)(a)–(b) | 同批货物的单纯所有人例外不能移给车辆出入州的承运人，也不消除其他独立联系 | 仅一般公司持牌公仓及规定在途情形，未认定承运人实际应税
theorem transport : shield true false false ∧ ¬shield true true false ∧ ¬shield false false true := by decide

abbrev objectInTime (elapsed extra : Nat) (written : Bool) := written=true ∧ elapsed≤60+extra
-- https://www.mass.gov/regulations/830-CMR-63421-section-42-application-for-alternative-apportionment
--% m830-191 | 830 CMR 63.42.1(5)(b)2.a | 收到替代方法通知后第61日提出异议，至少一日明示延长并有书面才可 | 日数从收件算，额外天数限明确获准，非申请期限
theorem late (extra : Nat) (w : Bool) :
 objectInTime 61 extra w ↔ w=true ∧ extra≥1 := by cases w <;> simp [objectInTime] <;> omega

def juneDue (lateEstimate : Bool) (payment : Nat) :=
 if lateEstimate then 65*payment else 40*payment+25*payment
-- https://www.mass.gov/regulations/830-CMR-63b22-payments-of-estimated-corporate-excise-for-taxable-years-ending-on-or-after-december-31-1989
--% m830-193 | 830 CMR 63B.2.2(4)(b)2,(c)2 | 首次预计超过千元在第三至第五月，六月应缴首期等于通常前两期累计，但不能只交通常第二期 | 旧版普通十二月税年，以第六月指税年第六月，比较年应缴款百分数乘积，不含短税年
theorem catchUp (p : Nat) (h : p>0) :
 juneDue true p=juneDue false p ∧ juneDue true p>25*p := by simp [juneDue];omega


def veteranAmount (taxYear2024 hireAug : Bool) (delay : Nat) :=
 if veteran hireAug delay 99 then (if taxYear2024 then 2500 else 2000) else 0
--% m830-175 | 830 CMR 63.38GG.1(3)(a)–(b),(4)(a) | 财年始于2023而在2024年8月8日后雇用，已享六个月新认证窗口但仍适用两千额，不能把两次过渡统一到雇用日 | 财年横跨切点、已认证迟一至六整月、其余条件满足，比较单人名义额
theorem splitDates (d : Nat) (a : 1≤d) (b : d≤6) :
 veteranAmount false true d=2000 ∧ veteranAmount false false d=0 ∧ veteranAmount true true d=2500 := by
 simp [veteranAmount,veteran,b] <;> omega

abbrev excessApprentice (credit liability other : Nat) := credit-(liability-other)
--% m830-176 | 830 CMR 63.38HH.1(6)(a)–(b) | 先冲其他抵免比直接以原税额计算多出可退余额，恰在三者均正且两抵免合计超过税额 | 比较抵债前余额，若放弃退款可选次年预缴，未承诺收到现金
theorem orderRefund (c t o : Nat) :
 excessApprentice c t o>c-t ↔ c>0 ∧ t>0 ∧ o>0 ∧ c+o>t := by unfold excessApprentice;omega

def firstInstallment (month : Nat) : Nat × Nat :=
 if month≤2 then (3,40) else if month≤5 then (6,65) else if month≤8 then (9,90) else (12,100)
--% m830-193 | 830 CMR 63B.2.2(4)(b)2,(c)2–4 | 首次预计税款越线在前十一月时，首期到期月严格在后且至多晚三个月，第九月起一次缴清全年 | 十二月税年一般情形，税年月份编号，到期月均为十五日，未向第十二月外推
theorem dueMonth (m : Nat) (h : 1≤m) (k : m≤11) :
 m<(firstInstallment m).1 ∧ (firstInstallment m).1≤m+3 ∧
 ((firstInstallment m).2=100 ↔ m≥9) := by
 unfold firstInstallment
 by_cases a : m≤2 <;> by_cases b : m≤5 <;> by_cases c : m≤8 <;> simp [a,b,c] <;> omega

end MA.Corporate33
#print axioms MA.Corporate33.generator
#print axioms MA.Corporate33.bundleShare
#print axioms MA.Corporate33.yearEnd
#print axioms MA.Corporate33.extended
#print axioms MA.Corporate33.wages
#print axioms MA.Corporate33.priorWage
#print axioms MA.Corporate33.second
#print axioms MA.Corporate33.independentBase
#print axioms MA.Corporate33.ownerException
#print axioms MA.Corporate33.promised
#print axioms MA.Corporate33.production
#print axioms MA.Corporate33.remaining
#print axioms MA.Corporate33.grossOnly
#print axioms MA.Corporate33.transport
#print axioms MA.Corporate33.late
#print axioms MA.Corporate33.catchUp
#print axioms MA.Corporate33.splitDates
#print axioms MA.Corporate33.orderRefund
#print axioms MA.Corporate33.dueMonth
