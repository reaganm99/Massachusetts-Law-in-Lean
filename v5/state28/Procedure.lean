import Std
namespace MA.Remedies28
def expiredAct (expiry notice act fine : Nat) :=
 expiry < act ∧ notice < act ∧ 100 ≤ fine ∧ fine ≤ 500
--@ 42245 | 任命届满和收到通知必须都早于继续活动，罚金合法区间有解的充要条件 | 仅本条，精确时点且已证明任职行为
theorem noticeGate (e n a : Nat) :
 (∃ fine, expiredAct e n a fine) ↔ max e n < a := by
 constructor
 · rintro ⟨f,h⟩; unfold expiredAct at h; omega
 · intro h; exact ⟨100,by unfold expiredAct; omega⟩
--@ 42216 | 知情毁损等情形的没收上限不能推出加上受害者损害赔偿后的合计上限 | 损害及金额外给，未规定赔偿上限不等于无限
theorem separateDamages (forfeit damages : Nat) (h : forfeit ≤ 1000) :
 forfeit + damages > 1000 ↔ damages > 1000 - forfeit := by omega

def execution (penalty equitable : Nat) := min penalty equitable
--@ 42423 | 保证条件违反后判决的罚额与公正应付的执行额严格分离的区间 | 假定一年内起诉，执行取公正应付额但不超判额
theorem lessExecution (p e : Nat) : (execution p e < p ↔ e < p) ∧ execution p e ≤ p := by
 unfold execution; omega
--@ 42414 42415 | 州追债羁押请求审查后，较迟的有效送达会缩短剩余准备期 | 本人或通常住所一次有效送达，不能按囚犯提出申请日算30天
theorem leadTime (ask service hearing : Nat) :
 (ask+30 ≤ hearing ∧ ¬(service+30 ≤ hearing)) ↔
 30 ≤ hearing-ask ∧ hearing-service < 30 := by omega

def trialPay (days : Nat) := (days - 3)*50
def grandPay (days rate : Nat) := (days - 3)*rate
--@ 42868 42870 42871 | 陪审两类州支付差异仅在超过三天且大陪审核定日额低于50时出现 | 同服务天数，仅算州分担，不替代雇主义务、听证或问卷
theorem gap (d r : Nat) (cap : r ≤ 50) :
 grandPay d r < trialPay d ↔ 3 < d ∧ r < 50 := by
 unfold grandPay trialPay
 constructor
 · intro h; constructor
   · apply Nat.lt_of_not_ge; intro hn
     simp [Nat.sub_eq_zero_of_le hn] at h
   · by_cases e : r = 50
     · subst r; omega
     · omega
 · rintro ⟨h,k⟩; exact Nat.mul_lt_mul_of_pos_left k (by omega)
--@ 42870 | 在法院给定合计目标与雇主给付下，补齐目标且不超州方50美元上限的可行条件 | 假定按目标足额正好补齐，未认定雇主给付封顶
theorem topUp (target employer : Nat) :
 (∃ state : Nat, state ≤ 50 ∧ employer+state = target) ↔ employer ≤ target ∧ target ≤ employer+50 := by
 constructor
 · rintro ⟨s,h,k⟩; omega
 · intro h; exact ⟨target-employer,by omega⟩

def ordinary (day : Nat) := 4 ≤ day ∧ day ≤ 14
def extended (value day : Nat) (request newspaper : Prop) :=
 value > 300 ∧ request ∧ newspaper ∧ day > 4 ∧ day ≤ 30
--@ 42943 42944 42945 | 估值超300且一方请求并已登报，扩展窗口独有的第15到30天 | 以请求触发延长期的读法，排除赎回及另行延期，整日
theorem longer (v d : Nat) :
 extended v d True True ∧ ¬ordinary d ↔ v ≥ 301 ∧ 15 ≤ d ∧ d ≤ 30 := by
 unfold extended ordinary; grind
def byValue (v d : Nat) (newspaper : Prop) := v > 300 ∧ newspaper ∧ 4 < d ∧ d ≤ 30
--@ 42945 | 不把请求条件延伸到时间许可时，无请求的第15日出现解释差 | 估值超过300且已有效登报；解释候选
theorem optionalRequest : byValue 301 15 True ∧ ¬extended 301 15 False True := by
 simp [byValue,extended]
--@ 42945 | 将请求看作仅触发广告义务或同时触发延期的完整分歧集合 | 两种均固定已登报、未赎回；比较是否额外获得第14日后的拍卖窗口
theorem extensionDelta (v d : Nat) (asked : Prop) :
 (byValue v d True ∧ ¬ordinary d ∧ ¬extended v d asked True) ↔
 v > 300 ∧ ¬asked ∧ 14 < d ∧ d ≤ 30 := by
 unfold byValue ordinary extended; grind
--@ 42946 | 每次延期不超七日并不推出两次累计不超七日 | 每一次均另有利益判断和当场公告；与最外截止期关系待核
theorem repeated : ∃ a b : Nat, a ≤ 7 ∧ b ≤ 7 ∧ a+b>7 ∧ a+b≤14 :=
 ⟨4,4,by decide⟩

def stayCap (farm disabled : Bool) (age : Nat) :=
 if farm then 2 else if disabled || decide (60 ≤ age) then 12 else 6
--@ 43085 | 满60岁亦受依法解雇且住宿系于农场雇佣的两月特别总限 | 其余无过错、房型、居住及申请要件已满足；仅上限
theorem farmOverride (age used asked : Nat) (h : 60 ≤ age) (d : Bool) :
 (used + asked ≤ stayCap false d age ∧ used + asked > stayCap true d age) ↔
 3 ≤ used+asked ∧ used+asked ≤ 12 := by simp [stayCap,h]; omega
def noPossession (landlord tenant interest costs credit paid days : Nat) :=
 landlord ≤ tenant ∨ (days ≤ 7 ∧ landlord + interest + costs ≤ tenant + credit + paid)
--@ 43084 | 金额互抵恰好相等时，不需要依赖一周期限和利息费用付款分支 | 仅第8A条末段，租户反请求已成立
theorem equalAward (award i c elapsed : Nat) : noPossession award award i c 0 0 elapsed := by
 exact Or.inl (Nat.le_refl _)
--@ 43084 | 房东胜差为正，书面通知后第七日能阻却而第八日不能据此阻却的最低缴款 | 已合格，按七日和足额以上建模，未涵盖其他抗辩
theorem seventh (l t i c k p : Nat) (h : t < l) :
 noPossession l t i c k p 7 ∧ ¬noPossession l t i c k p 8 ↔ l+i+c-(t+k) ≤ p := by
 unfold noPossession; omega

def bondScope (year : Nat) (ordered : Prop) := year ≤ 5 ∧ ordered
def valueAction (publicationAlone rightBarred underlyingExpired : Prop) :=
 publicationAlone ∧ rightBarred ∧ ¬underlyingExpired
--@ 43101 43113 | 判后五年是可能的担保范围，单靠它推不出第4节求偿资格或其时效 | 只有报纸通知，排除改良物；第197章与另行诉讼时效待核
theorem distinctRemedies :
 (bondScope 4 True ∧ ¬valueAction True True True) ∧
 (¬bondScope 6 True ∧ valueAction True True False) := by simp [bondScope,valueAction]

inductive Ground where
 | minority
 | defect
 | detention
 deriving DecidableEq
def route (gs : List Ground) := gs.filter (· != .minority)
--@ 43395 | 未满18岁本身既不动摇定罪也不产生释放权，重复列作理由不能排除独立羁押抗辩 | 仅就所列理由作筛选，保留理由不等于当然成功
theorem repeatedMinor (g : List Ground) (n : Nat) :
 route (List.replicate n .minority ++ g) = route g := by
 induction n with
 | zero => simp
 | succ n ih => simp [List.replicate_succ,route] at ih ⊢
--@ 43395 | 只有年龄理由的请求与另有羁押依据争议的请求在过滤后仍可区分 | 注明定罪时年龄，未推定其他请求的法律效力
theorem independentCustody :
 route [.minority] = [] ∧ route [.minority,.detention] = [.detention] := by decide

def election (recorded choice payment : Nat) :=
 recorded ≤ choice ∧ choice ≤ recorded+3 ∧ choice ≤ payment ∧ payment ≤ choice+3
--@ 43455 43456 43457 | 大坝损害一次性给付，两段三月的最迟付款日要求选择与付款均卡末日 | 已书面提交且选择总额，利息自裁决日；满意担保另可满足
theorem sixthMonth (r e p : Nat) (h : election r e p) : p ≤ r+6 ∧
 (p = r+6 ↔ e=r+3 ∧ p=e+3) := by unfold election at h; omega
--@ 43456 43457 | 六月总长检查会放过选择过迟或选择早而付得过迟的样本 | 记录裁决日为零，未给担保
theorem collapsed : ¬election 0 4 5 ∧ ¬election 0 1 5 ∧ election 0 2 5 := by simp [election]
end MA.Remedies28
#print axioms MA.Remedies28.noticeGate
#print axioms MA.Remedies28.separateDamages
#print axioms MA.Remedies28.lessExecution
#print axioms MA.Remedies28.leadTime
#print axioms MA.Remedies28.gap
#print axioms MA.Remedies28.topUp
#print axioms MA.Remedies28.longer
#print axioms MA.Remedies28.optionalRequest
#print axioms MA.Remedies28.repeated
#print axioms MA.Remedies28.farmOverride
#print axioms MA.Remedies28.equalAward
#print axioms MA.Remedies28.seventh
#print axioms MA.Remedies28.distinctRemedies
#print axioms MA.Remedies28.repeatedMinor
#print axioms MA.Remedies28.independentCustody
#print axioms MA.Remedies28.sixthMonth
#print axioms MA.Remedies28.collapsed
#print axioms MA.Remedies28.extensionDelta
