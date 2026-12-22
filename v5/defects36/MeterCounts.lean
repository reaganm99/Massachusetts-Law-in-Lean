import Std
namespace MA.MeterCounts36

-- Each entry is the number of nonconformities on one sampled meter, judged under a given specification.
def defective : List Nat → Nat
  | [] => 0
  | x::xs => (if 0 < x then 1 else 0) + defective xs
def excess : List Nat → Nat
  | [] => 0
  | x::xs => (x-1) + excess xs

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(1)(d)–(e),(2)(b),(3)(c),(7) | 任意有限样本的缺陷总数等于不合格件数加逐件超过第一项的累积；不合格件数始终不超过样本数 | 每项自然数称量同一单表适用要求的不符合次数，不把类别叠加成多台；不限每台缺陷数
theorem accounting (xs : List Nat) :
    xs.sum = defective xs + excess xs ∧ defective xs ≤ xs.length := by
  induction xs with
  | nil => simp [defective,excess]
  | cons x xs ih =>
    simp only [List.sum_cons,List.length_cons,defective,excess]
    split <;> omega

def cell (accept reject count : Nat) : Bool × Bool :=
  (decide (count ≤ accept), decide (reject ≤ count))
def actualCell (a r : Nat) (xs : List Nat) := cell a r (defective xs)
def wrongCell (a r : Nat) (xs : List Nat) := cell a r xs.sum

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(2)(b),(3)(c),(7) | 单台已有不合格时增加多个不符合项改变累计缺陷数却不改变表列接受和拒收两个判断 | 按件、同一检验要求、同一档，严重缺陷特别权与逐台处置另判
theorem additional (a r n d : Nat) (bad : n>0) (more : d>0) (tail : List Nat) :
    actualCell a r (n::tail) = actualCell a r ((n+d)::tail) ∧
    (n::tail).sum < ((n+d)::tail).sum := by
  simp [actualCell,defective,bad,show 0<n+d by omega]; omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(7) | 误按总数替代件数导致从可接受直跳必须拒收，恰在原件数不超上限且累计额外缺陷至少补足至拒收线时。反方向不可能 | 适用任一表档，比较两个计数谓词，误值即使大于样本量也仅为反事实阈值比较
theorem direction (a r : Nat) (h : a<r) (xs : List Nat) :
    ((actualCell a r xs).1 ∧ (wrongCell a r xs).2 ↔
      defective xs ≤ a ∧ r-defective xs ≤ excess xs) ∧
    ¬((actualCell a r xs).2 ∧ (wrongCell a r xs).1) := by
  have e := accounting xs
  simp [actualCell,wrongCell,cell]; omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(7) 51至90档 | 最早可受影响的13台样本，一台计两项与两台各一项，缺陷总数同为2而法定件数分类相反；错误总数规则无法区分 | 首批量51，均为非严重缺陷，假定确有两项独立不符合，未断言单一精度判据有重复缺陷
theorem sameTotal :
    let p := 2::List.replicate 12 0
    let q := 1::1::List.replicate 11 0
    p.length=13 ∧ q.length=13 ∧ p.sum=q.sum ∧
    actualCell 1 2 p = (true,false) ∧ actualCell 1 2 q = (false,true) ∧
    wrongCell 1 2 p = wrongCell 1 2 q := by decide

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(7) 125台样本 | 同档六件不合格时只多一个缺陷会误入表内空档，至少多两个才误入强制拒收 | 反事实替代计数的临界值，正确的件数结果不随额外缺陷变化
theorem twoStep (xs : List Nat) (six : defective xs=6) :
    ((wrongCell 6 8 xs = (false,false)) ↔ excess xs = 1) ∧
    ((wrongCell 6 8 xs).2 ↔ 2 ≤ excess xs) := by
  have h := accounting xs
  simp [wrongCell,cell]; omega

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(1)(d),(3)(c),(7) | 若每件至多两项，则样本总缺陷不超过件数的两倍。要使总数达到拒收阈值，至少须有该阈值一半向上取整的不合格件 | 两项是反例族的研究假设，非监管上限
theorem bounded (xs : List Nat) (cap : ∀ x ∈ xs, x≤2) :
    xs.sum ≤ 2*defective xs := by
  induction xs with
  | nil => simp
  | cons x tail ih =>
    have hx := cap x (by simp)
    have k := ih (fun y hy => cap y (by simp [hy]))
    simp only [List.sum_cons, defective]; split <;> omega

def realizable (n a r : Nat) :=
  ∃ xs : List Nat, xs.length=n ∧ (∀ x∈xs, x≤2) ∧ defective xs ≤ a ∧ xs.sum ≥ r

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(7) | 构造任意长度样本，指定件数台各有两处，其余均无，恰达两倍上界 | 纯假设序列，未限定实际抽样分布，不指定任何技术成因
theorem doubles (n k : Nat) (h : k ≤ n) :
    ∃ xs : List Nat, xs.length=n ∧ (∀ x∈xs,x≤2) ∧ defective xs=k ∧ xs.sum=2*k := by
  induction n generalizing k with
  | zero => exact ⟨[],rfl,by simp,by simp [defective];omega,by simp;omega⟩
  | succ n ih =>
    cases k with
    | zero =>
      obtain ⟨xs,e,b,u,s⟩ := ih 0 (by omega)
      exact ⟨0::xs,by simp [e],by simp; grind,by simp [defective,u],by simp [s]⟩
    | succ k =>
      obtain ⟨xs,e,b,u,s⟩ := ih k (by omega)
      exact ⟨2::xs,by simp [e],by simp; grind,by simp [defective,u]; omega,by simp [s];omega⟩

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(3)(c),(7) | 对任意合法表档，至多双缺陷模型存在直接翻转当且仅当拒收线不超接受线两倍；可取最少件数为拒收线一半向上取整 | 普通计数，判定翻转指合法件数可接受而错误总数达拒收线，非两种同等法定路径
theorem sharp (n a r : Nat) (hr : r≤n) :
    realizable n a r ↔ r ≤ 2*a := by
  constructor
  · rintro ⟨xs,_,b,u,s⟩
    have e := bounded xs b
    omega
  · intro h
    obtain ⟨xs,e,b,u,s⟩ := doubles n ((r+1)/2) (by omega)
    exact ⟨xs,e,b,by omega,by omega⟩

-- https://www.mass.gov/doc/220-cmr-3600-12-11-20/download
--% m220-74 | 220 CMR 36.08(7) 125台样本 | 在至多双缺陷情形，四台不合格可触发错误总数拒收且为最少。件数可接受直跳错误拒收至少需两项额外缺陷，两项也确实可达 | 研究阈值，并无每台至多两项的法定限制，严重缺陷特别权除外
theorem optimal125 :
    (∀ xs : List Nat, (∀ x∈xs,x≤2) → defective xs ≤ 6 → 8 ≤ xs.sum →
      4 ≤ defective xs ∧ 2 ≤ excess xs) ∧
    (∃ xs : List Nat, xs.length=125 ∧ (∀ x∈xs,x≤2) ∧ defective xs=4 ∧ xs.sum=8) ∧
    (∃ xs : List Nat, xs.length=125 ∧ (∀ x∈xs,x≤2) ∧ defective xs=6 ∧ xs.sum=8) := by
  refine ⟨?_,doubles 125 4 (by decide),?_⟩
  · intro xs b u s
    have c := bounded xs b
    have d := accounting xs
    omega
  · obtain ⟨xs,e,b,u,s⟩ := doubles 121 2 (by decide)
    exact ⟨1::1::1::1::xs,by simp [e],by simp; grind,by simp [defective,u],by simp [s]⟩

end MA.MeterCounts36
#print axioms MA.MeterCounts36.accounting
#print axioms MA.MeterCounts36.additional
#print axioms MA.MeterCounts36.direction
#print axioms MA.MeterCounts36.sameTotal
#print axioms MA.MeterCounts36.twoStep
#print axioms MA.MeterCounts36.bounded
#print axioms MA.MeterCounts36.doubles
#print axioms MA.MeterCounts36.sharp
#print axioms MA.MeterCounts36.optimal125
