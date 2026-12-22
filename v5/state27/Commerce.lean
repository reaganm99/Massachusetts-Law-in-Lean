import Std
namespace MA.TradeLimits
abbrev auction (engaged acting exempt licensed : Bool) :=
 (engaged || acting) && !exempt && !licensed
--@ 29229 29227 | 临时拍卖行为即使不经营常设业务也可能触发无证限制，适用豁免则本路径关闭；不应把六个月和1000美元相互替代 | acting含间接或附带实际担任拍卖师，处罚按并科分支，仅核上界，实际裁量另行处理
theorem occasional : auction false true false false ∧ ¬auction false true true false ∧
 (let within := fun (d m : Nat) => d≤1000 ∧ m≤6
  within 1000 6 ∧ ¬within 999 7) := by decide
abbrev substitute (amount : Nat) (approved attached others : Bool) :=
 amount=10000 ∧ approved ∧ attached ∧ others
--@ 29247 | 以信用证替代保证金不能替代申请其余条件，金额正确但未随附或形式未获批仍失败 | 仅机动车维修登记申请，以条文所列精确金额测试
theorem credit : substitute 10000 true true true ∧ ¬substitute 10000 false true true ∧
 ¬substitute 10000 true false true ∧ ¬substitute 10000 true true false := by decide
abbrev repairs (registeredShop underControl : Bool) := registeredShop && underControl
--@ 29249 | 未登记者在已登记店直接指挥控制下维修与本人行使他人证书相互独立，前者可被允许而后者受限 | 匹配的修理类别，仅非持证员工例外，证书仍有效
theorem directed (owner worker : Nat) (different : owner≠worker) :
 repairs true true ∧ ¬repairs true false ∧ ¬(worker=owner) := by simp [repairs,Ne.symm different]
abbrev divide (total state town : Nat) := total≤20000 ∧ total=state+town ∧ state=town
--@ 29261 | 章内未许可流动售卖的没收款若严格按分平分，存在整数分配方案当且仅当总额不超200美元且为偶数分 | 金额单位美分，等分给州和行为地，未主张有奇数分判例
theorem divisible (t : Nat) : (∃ s c, divide t s c) ↔ t≤20000 ∧ t%2=0 := by
 constructor
 · rintro ⟨s,c,h⟩; unfold divide at h; omega
 · intro h; exact ⟨t/2,t/2,by unfold divide; omega⟩
--@ 29266 | 私人贩售许可的剩余规则不覆盖第16节禁止商品，也不能把第17节无证例外当作违规 | 已核流动商贩身份，分支仅判本节另领许可的必要性
theorem peddler :
 let needs := fun (under17 prohibited : Bool) => !under17 && !prohibited
 needs false false ∧ ¬needs true false ∧ ¬needs false true := by decide
abbrev lienDay (approved day : Nat) := 1≤day ∧ day≤60 ∧ approved≤day
--@ 29327 | 引航服务完毕后若委员会批准到第61日，按不得提前执行且60日届满解释，没有共同执行日 | 完毕为第0日，批准日可执行，无展期或追溯，不判断其他债权
theorem window (a : Nat) : (∃ d, lienDay a d) ↔ a≤60 := by
 constructor
 · rintro ⟨d,h⟩; unfold lienDay at h; omega
 · intro h; exact ⟨60,by unfold lienDay; omega⟩
--@ 29327 | 从第60日批准到第59日批准恰多一个可能日，二者均无批准后另加60日 | 仅日差，审批结论肯定
theorem last (d : Nat) : (lienDay 60 d ↔ d=60) ∧ (lienDay 59 d ↔ d=59 ∨ d=60) := by
 unfold lienDay; omega
abbrev receipt (noTitle lien mortgage valuable intent disclosed : Bool) :=
 (noTitle || lien || mortgage) && valuable && intent && !disclosed
--@ 29380 | 自有货物但设抵押也能触发隐瞒型仓储凭证责任，已披露或未有欺骗故意则相同路径失败 | 另有存货人取得可转让收据并随后转让的事实，valuable代表有偿转让，disclosed代表已揭示相关缺陷
theorem warehouse : receipt false false true true true false ∧ ¬receipt false false true true true true ∧
 ¬receipt true false false true false false := by decide
abbrev marking (issue aid fraudulent facePlain : Bool) := (issue || aid) && fraudulent && !facePlain
--@ 30029 | 协助签发不可转让提单、明知以欺骗为目的且正面未清楚标注时，仅背面注明不能消除该分支 | 只考察指定不可转让字样在正面的清楚标注，背面单独存在归为false
theorem bill : marking false true true false ∧ ¬marking false true true true ∧
 ¬marking true false false false := by decide
abbrev fine (count amount : Nat) (later : Bool) :=
 (if later then 200 else 50)*count≤amount ∧ amount≤(if later then 2000 else 500)*count
--@ 30172 | 同样数量的登记容器，初次与再犯罚金额区间重合部分恰为每件2至5美元的合计范围 | 假定同一次违法涉及若干容器，各项分别计，金额为整数美分，未判断从重顺序
theorem commonBand (n d : Nat) :
 (fine n d false ∧ fine n d true) ↔ 200*n≤d ∧ d≤500*n := by simp [fine]; omega
--@ 30172 | 对任意正件数，初犯和再犯存在相同总额，不能从总额唯一反推次数 | 假设按件线性合计，每件2美元
theorem ambiguous (n : Nat) (h : 0<n) : ∃ d, d>0 ∧ fine n d false ∧ fine n d true := by
 exact ⟨200*n,by simp [fine]; omega⟩
abbrev redeem (statement refused charter : Bool) (acquired redeemed : Nat) :=
 charter ∧ acquired=redeemed ∧ (¬statement ∨ refused)
--@ 30236 | 章程授权且表决拒绝后仍不可只赎一部分，未交收购声明则有独立分支 | 生效时点合格，按公允价值，股份数为正，未判强制赎回
theorem complete : redeem true true true 10 10 ∧ ¬redeem true true true 10 9 ∧
 redeem false false true 10 10 ∧ ¬redeem true false true 10 10 := by decide
def anchors (statement : Bool) (vote known decision : Nat) :=
 if statement then (vote,vote) else (known,decision)
--@ 30236 | 无声明时董事会实际知悉日与赎回决定日分管通知期限和估值，而投票否决路径两者同日起算 | 返回通知起点、价值日，声明路径只含正式否决，不推定声明延迟交付情形
theorem splitClock (v k d : Nat) (h : k<d) :
 (anchors false v k d).1+60<(anchors false v k d).2+60 ∧
 (anchors true v k d).1=(anchors true v k d).2 := by simp [anchors,h]
--@ 30237 | 投票权授权早于收购时，公司行动生效日可晚于估值日，估值仍受最高收购价托底 | 非收购方且未投赞成票，达到多数权力且无另定，公允值用下限截断，重复文本只作一项
theorem valuation (approval bought fair highest : Nat) (h : approval<bought ∧ fair<highest) :
 max approval bought>approval ∧ max fair highest=highest := by omega
def displaced (trigger specific : Bool) (clauses : List Nat) :=
 if trigger && specific then clauses else []
--@ 30244 | 组织地法律明确影响达到持股阈值的表决权且明示不一致时，也仅排除解决该不一致所需部分 | 已将必要排除的两款标为2和5，其余款未被此冲突排除，不判何法优先的实际案件
theorem narrow : 2 ∈ displaced true true [2,5] ∧ 3 ∉ displaced true true [2,5] ∧
 2 ∉ displaced true false [2,5] := by decide
end MA.TradeLimits
#print axioms MA.TradeLimits.occasional
#print axioms MA.TradeLimits.credit
#print axioms MA.TradeLimits.directed
#print axioms MA.TradeLimits.divisible
#print axioms MA.TradeLimits.peddler
#print axioms MA.TradeLimits.window
#print axioms MA.TradeLimits.last
#print axioms MA.TradeLimits.warehouse
#print axioms MA.TradeLimits.bill
#print axioms MA.TradeLimits.commonBand
#print axioms MA.TradeLimits.ambiguous
#print axioms MA.TradeLimits.complete
#print axioms MA.TradeLimits.splitClock
#print axioms MA.TradeLimits.valuation
#print axioms MA.TradeLimits.narrow
