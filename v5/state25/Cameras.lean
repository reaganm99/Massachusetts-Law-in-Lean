import Std
namespace MA.BusLaneReview
abbrev exempt (emergency funeral reported recovered agreement company compliant cited safety law : Bool) :=
 emergency || funeral || (reported && !recovered) || (agreement && company && compliant) ||
 cited || safety || law
--@ 28320 | 运营人有租约而车主未履第3节要求不足以免除车主，另有适法开单则独立改变结果 | 限登记车主罚款例外，承租运营，cited按90C第2节同一行为，其他豁免关闭
theorem leasing :
 let e := fun compliance cited => exempt false false false false true true compliance cited false false
 ¬e false false ∧ e false true ∧ e true false := by decide
--@ 28320 | 事前已报失但违章前已追回，丧失报失豁免；事后追回则不推翻原时点被盗事实 | reported指违章时已向警方报失，recovered为违章前追回
theorem theft :
 let e := fun r => exempt false false true r false false false false false false
 e false ∧ ¬e true := by decide
abbrev fine (stop : Bool) (n : Nat) := if stop then n=100 else 25≤n ∧ n≤125
--@ 28320 | 公交站与公交专用道罚额集合唯一交点为100美元，单看金额不能判明案由 | 分类标准已另行制定，仅比较车道可定范围，未选警告
theorem overlap (n : Nat) : (fine true n ∧ fine false n) ↔ n=100 := by simp [fine]; omega
abbrev mail (contest received issued paid : Nat) :=
 contest≤60 ∧ contest≤received ∧ received≤issued ∧ issued≤received+21 ∧ issued≤paid ∧ paid≤issued+14
--@ 28320 | 书面异议最晚日发出至收件有延迟时，未寻求司法审查的最迟付款日上界为违章后95天加传递延迟 | 选书面签署宣誓书、认定有责、作出决定即寄送，按日计不另顺延，认可提交日为行权日
theorem bound (c r i p : Nat) (h : mail c r i p) : p≤95+(r-c) := by unfold mail at h; omega
--@ 28320 | 如无另定传递延迟上限，本款数值条件本身不提供统一95天界，任意延迟都有等号排程 | 仅证明假设约束可满足，不预测实际邮程
theorem tight (lag : Nat) : mail 60 (60+lag) (81+lag) (95+lag) := by unfold mail; omega
--@ 28320 | 申请听证后21天从听证而非申请起算，听证越晚，申请后21日作为统一期限就可能过早 | 假定听证已依法安排，无其他时间约束，决定当日寄出
theorem later (request hearing : Nat) (h : request<hearing) :
 ∃ send, hearing≤send ∧ send≤hearing+21 ∧ request+21<send := ⟨hearing+21,by omega⟩
--@ 28320 | 按单一机关累计时两机关各有一到两张未解决通知不一定触发三张门槛 | 仅两机关，同一注册车主，按from an enforcing authority分组，未判断其他暂停登记理由
theorem split (a b : Nat) : (a+b≥3 ∧ ¬(a≥3 ∨ b≥3)) ↔
 (a=1 ∧ b=2 ∨ a=2 ∧ b=1 ∨ a=2 ∧ b=2) := by omega
abbrev unreasonable (review finding safety environment rights : Bool) :=
 review && finding && (safety || environment || rights)
--@ 28290 | 对单一权利冲突的列举路径，未经协调员审查不能代替程序完成后的专员判断 | 非穷尽列举，不由未命中推断一定合理
theorem cycle : unreasonable true true false false true ∧ ¬unreasonable false true false false true := by decide
abbrev gateway (senate house deadline : Nat) (prior next : Bool) :=
 max senate house≤deadline ∧ prior ∧ next
--@ 28310 | 向一院提前报告不能补另一院迟到，且需同时报告上年改进及次年项目 | 12月1日截止日序号外给，两院书记员分别收件
theorem report (d : Nat) : gateway d d d true true ∧ ¬gateway d (d+1) d true true ∧
 ¬gateway d d d true false := by simp [gateway]
abbrev streets (applied approved named trained priorities others : Bool) (meetings : Nat) :=
 applied ∧ approved ∧ named ∧ trained ∧ priorities ∧ others ∧ meetings>0
--@ 28315 | 已获批政策也须指明实施人且至少一次公开会议，会议数量不能替代培训 | 仅资助资格的列举前提，其他要求均已识别，不推出必获资助
theorem municipal (k : Nat) : streets true true true true true true 1 ∧
 ¬streets true true true true true true 0 ∧ ¬streets true true true false true true k ∧
 ¬streets true true false true true true k := by simp [streets]
abbrev fraud (knows intent device falseDisplay missing : Bool) :=
 knows && intent && device && falseDisplay && missing
--@ 28318 | 无气囊而虚假显示正常可进入第三分支，缺明知或故意均不足 | 限售装等列举行为和无气囊事实，未将文本21/2直接作量刑换算
theorem restraint : fraud true true true true true ∧ ¬fraud false true true true true ∧
 ¬fraud true false true true true := by decide
abbrev racing (days : Nat) (waived simulcast bets : Bool) := (waived ∨ days≥20) ∧ ¬simulcast ∧ ¬bets
--@ 28732 | 有效豁免能消除19个现场赛日不足，不能消除赛狗转播或受注禁止 | 纯血马场适格赛马持证人，委员会已依法判断财政需要
theorem waiver : racing 19 true false false ∧ ¬racing 19 false false false ∧
 ¬racing 20 true true false ∧ ¬racing 20 true false true := by decide
end MA.BusLaneReview
#print axioms MA.BusLaneReview.leasing
#print axioms MA.BusLaneReview.theft
#print axioms MA.BusLaneReview.overlap
#print axioms MA.BusLaneReview.bound
#print axioms MA.BusLaneReview.tight
#print axioms MA.BusLaneReview.later
#print axioms MA.BusLaneReview.split
#print axioms MA.BusLaneReview.cycle
#print axioms MA.BusLaneReview.report
#print axioms MA.BusLaneReview.municipal
#print axioms MA.BusLaneReview.restraint
#print axioms MA.BusLaneReview.waiver
