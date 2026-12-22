import Std
namespace MA.ReportingIntervals
abbrev violation (aware intentional falsePretense extracted : Bool) :=
 aware && intentional && falsePretense && extracted
--@ 30413 | 明知并故意假借事由但未取得信息时不满足本条取得分支；欠缺故意时同样不能仅凭取得即推出 | 来源为消费者报告机构，信息相关性外给，未遂另论
theorem acquisition : violation true true true true ∧ ¬violation true true true false ∧
 ¬violation true false true true := by decide
abbrev surrender (days : Nat) (closed returnedList : List Nat) (address contact : Bool) :=
 days≤15 ∧ address ∧ contact ∧ closed.all (fun x => returnedList.contains x)
--@ 30548 | 停业后第15日交回两证也可能漏掉一个停业地址，同日逐点交齐才通过本项 | 证照编号按场所对应，通知书含存放处及授权联系人完整资料；既往民刑责任另存
theorem locations : surrender 15 [1,2] [2,1] true true ∧ ¬surrender 15 [1,2] [1,3] true true ∧
 ¬surrender 16 [1] [1] true true := by decide
def retention (payment assignment : Nat) := min payment assignment + 24
--@ 30550 | 把末次付款与让与取较晚者而非较早者，额外保管月数恰为两日期间距 | 二事件均有，整月格点，无法律或联邦合同特例，仅计算最低留存期限
theorem surplus (p a : Nat) :
 (max p a + 24) - retention p a = max p a - min p a := by unfold retention; omega
--@ 30550 | 即使尚在两年保管期，接到调取请求仍另受五个工作日约束，提出延长请求本身不是批准 | 以工作日序号计，延期截止日外给，仅比较部门调取
theorem produce :
 let ok := fun (elapsed : Nat) (extended : Option Nat) => elapsed≤extended.getD 5
 ok 5 none ∧ ¬ok 6 none ∧ ok 6 (some 7) := by decide
abbrev canned (grade quality packName packAddress sellerName sellerAddress : Bool) :=
 (grade || quality) && ((packName && packAddress) || (sellerName && sellerAddress))
--@ 30650 | 罐装食品标注等级或品质可择一，但包装人名称加销售者地址不能组成同一人的完整姓名地址 | 假定两者不同且无其他可识别信息，限本条出售前标示
theorem matched : canned true false true true false false ∧ canned false true false false true true ∧
 ¬canned true true true false false true := by decide
abbrev milk (net benchmark : Nat) (commission members : Bool) :=
 net<benchmark → commission ∧ members
--@ 31049 | 对会员净回报低于非会员适用净额，完整书面报告送交委员会还不够，每次付款须随附扣减明细 | 限第(b)款，比较基准依法外给，第(a)款成交最低价另行约束
theorem deductions (n : Nat) : milk n n false false ∧ ¬milk n (n+1) true false ∧
 ¬milk n (n+1) false true ∧ milk n (n+1) true true := by simp [milk]
abbrev within (fine term targetD targetM : Nat) := fine≤targetD ∧ term≤targetM ∧ 0<fine+term
--@ 31153 | 按罚金和刑期分别封顶，放弃罚金不能换取高于本罪上限的刑期 | 目标罪允许并科且两上限已依法确定，不推断法定最低刑、种类或多目标竞合
theorem component (d m : Nat) (h : 0<d) : within d m d m ∧ ¬within 0 (m+1) d m := by
 simp [within]; omega
abbrev renewal (app fee issue : Nat) (good filed : Bool) :=
 good ∧ filed ∧ max app fee≤issue ∧ issue≤max app fee+30
--@ 31202 | 延后收到续期费用时，仅按申请起算可能误报超期，最迟合规日为较晚收齐日后30天 | 良好状态且已交全部应报税表，按两项均收到解释，未判断续期待决时旧证效力
theorem clock (a f : Nat) (h : a<f) :
 renewal a f (f+30) true true ∧ ¬renewal a f (f+31) true true ∧ f+30>a+30 := by
 unfold renewal; simp; omega
--@ 31202 | 税表缺失使本项30天发证义务前提未成，不能推出行政机关一律不得续证 | 前两项已收，确有应申报的64N表
theorem filing (a f i : Nat) : ¬renewal a f i true false := by simp [renewal]
abbrev measurer (fraud lawful refused goodReason : Bool) :=
 fraud || (lawful && refused && !goodReason)
--@ 31232 | 正当理由只排除拒测分支，不能冲掉另有的测量舞弊 | 市镇木材测量员，fraud含串通，限第9节
theorem refusal : ¬measurer false true true true ∧ measurer true true true true ∧
 measurer false true true false := by decide
--@ 31226 | 以虚假计量为目的的引诱未成功也可入列，非买卖方不由本节覆盖 | 限已实施引诱或其尝试的行为，未定其他法责任
theorem attempt :
 let hit := fun (buyer seller induced attempted : Bool) => (buyer || seller) && (induced || attempted)
 hit true false false true ∧ ¬hit false false true true := by decide
def permissions (judicial consent : Bool) := (judicial,consent)
--@ 31884 | 患者同意查阅通信不自动满足调取治疗记录的司法令要求，司法令门槛也不代替通信同意 | 两位分别只标记录提供及通信审读必要条件，无其他法源，成年患者；不构成实际披露建议
theorem distinct : permissions false true=(false,true) ∧ permissions true false=(true,false) := by decide
abbrev pending (hours applied : Nat) (underReview permitted : Bool) :=
 hours≤48 ∨ (applied<48 ∧ underReview ∧ permitted)
--@ 31958 | 第47小时申请与第48小时才申请，在超过48小时的待审继续路径有别；仍须管理人行使裁量 | 适格且本人请求，原紧急期恰48小时，按严格早于届满解释，排除已完成第8节入院手续
theorem emergency : pending 49 47 true true ∧ ¬pending 49 48 true true ∧
 ¬pending 49 47 true false ∧ ¬pending 49 47 false true := by decide
--@ 31958 | 尚未完成正式入院时，第48小时跨入第49小时使待审路径中每一附加前提变成必要条件 | 仅时长测试，假设已经本人请求，不给医疗结论
theorem after (h a : Nat) (r p : Bool) (long : 48<h) :
 pending h a r p ↔ a<48 ∧ r ∧ p := by unfold pending; simp [Nat.not_le.mpr long]
--@ 31946 | 记录中的决定若缺书面理由，或理由虽写但未入卷，均无法满足记录要求 | 限本章要求的法院决定和命令
theorem docket :
 let ok := fun (written reasons entered : Bool) => written && reasons && entered
 ok true true true ∧ ¬ok true false true ∧ ¬ok true true false := by decide
--@ 31965 | 材料安全数据表保存满三十年不能替代向前雇员指定代表提供查阅复制 | 仅第11节要求的表格，假设保存期内有请求，合理时间已外给
theorem access :
 let ok := fun (y : Nat) (former designated timely copyOK : Bool) =>
   y≥30 ∧ ((former ∨ designated) → timely ∧ copyOK)
 ok 30 false true true true ∧ ¬ok 31 false true true false ∧ ¬ok 29 true false true true := by decide
abbrev seats (c p u : Nat) := 7+1+c+p+u=15 ∧ c≥3 ∧ p≥3 ∧ u≥1
--@ 31983 | 七机构与联盟占八席，其余席位按消费者、服务方及工会分别独立计数时，只能为3、3、1 | 明确假定类别互斥且全部席位由列举类别填满，未推断实际任命时兼类禁止
theorem unique (c p u : Nat) : seats c p u ↔ c=3 ∧ p=3 ∧ u=1 := by unfold seats; omega
--@ 31985 | 仅联邦经费的项目也有依要求报告路径，单凭接受资金不能推断某项具体资料已被要求 | 早期干预项目，要求限经咨询后为监测评估提出
theorem funded :
 let report := fun (state fed requested : Bool) => (state || fed) && requested
 report false true true ∧ ¬report true true false ∧ ¬report false false true := by decide
end MA.ReportingIntervals
#print axioms MA.ReportingIntervals.acquisition
#print axioms MA.ReportingIntervals.locations
#print axioms MA.ReportingIntervals.surplus
#print axioms MA.ReportingIntervals.produce
#print axioms MA.ReportingIntervals.matched
#print axioms MA.ReportingIntervals.deductions
#print axioms MA.ReportingIntervals.component
#print axioms MA.ReportingIntervals.clock
#print axioms MA.ReportingIntervals.filing
#print axioms MA.ReportingIntervals.refusal
#print axioms MA.ReportingIntervals.attempt
#print axioms MA.ReportingIntervals.distinct
#print axioms MA.ReportingIntervals.emergency
#print axioms MA.ReportingIntervals.after
#print axioms MA.ReportingIntervals.docket
#print axioms MA.ReportingIntervals.access
#print axioms MA.ReportingIntervals.unique
#print axioms MA.ReportingIntervals.funded
