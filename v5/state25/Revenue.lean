import Std
namespace MA.LocalRevenue
def situs (shop delivery : Nat) (resale destinationRule : Bool) :=
 if resale || destinationRule then delivery else shop
--@ 23921 | 同址配送由餐馆直送改为购入转售的外送商送达，来源地不同当且仅当门店和指定送达地不在同一市镇 | 普通餐馆无另定目的地规章，唯一营业地，区分转售与代送
theorem delivery (shop dest : Nat) :
 situs shop dest false false ≠ situs shop dest true false ↔ shop≠dest := by simp [situs]
--@ 23921 23922 23923 | 堂饮酒类可不分列，但不排除已加价税款形成对卖方债务 | 章内应税交易，分列例外按本条，非免税
theorem display :
 let separate := fun (drinkHere : Bool) => !drinkHere
 let debt := fun (tax : Nat) (added : Bool) => if added then tax else 0
 ¬separate true ∧ separate false ∧ debt 20 true=20 ∧ debt 20 false=0 := by decide
--@ 23924 | 公司职员职衔本身不能替代缴款职责，已履行也不触发未缴个人责任 | 限公司职员列举路径，存在应缴金额
theorem personal :
 let liable := fun (duty paid : Bool) => duty && !paid
 liable true false ∧ ¬liable false false ∧ ¬liable true true := by decide
def satBase (program rental badDebt lateFee : Nat) :=
 (program+rental+badDebt+lateFee)-(rental+badDebt+lateFee)
--@ 23925 23926 | 设备租金、未收坏账和迟付费不得推高卫星服务计税额，直接按四项账单合计课税恰在有排除额时多计 | 应税节目已实收，四项互不重叠，无其他减项，5%以100倍比较避免舍入
theorem overbill (p r b l : Nat) : 5*(p+r+b+l)>5*satBase p r b l ↔ r+b+l>0 := by
 unfold satBase; omega
--@ 23926 23927 23928 | 未获登记的业务禁令和已开账单所生偿付债务分别触发，不能从获登记推定账单已列税 | 仅对合规提供者检验债务时点，未认定无照交易可执行性
theorem invoice :
 let outstanding := fun (gross : Nat) (invoiced : Bool) => if invoiced then 5*gross else 0
 let barred := fun (registered : Bool) => !registered
 barred false ∧ ¬barred true ∧ outstanding 100 false=0 ∧ outstanding 100 true=500 := by decide
abbrev outside (medical eligible pursuant kTax : Bool) := (medical && eligible && pursuant) || kTax
abbrev applies (retail establishment exempt : Bool) := retail && !establishment && !exempt
--@ 23931 23932 23934 | 合格患者身份单独不足以触发医用交易例外，另受64K征税的非法销售则单独排除 | 取2026年4月19日起版本，medical含94I定义的医用机构或登记个人照护者，eligible含合格患者或个人照护者，假设其他事实相同
theorem exclusions : applies true false (outside false true true false) ∧
 ¬applies true false (outside true true true false) ∧
 ¬applies true false (outside false false false true) ∧ ¬applies true true false := by decide
abbrev startOK (acceptedDay quarter prevQuarter : Nat) :=
 prevQuarter≤acceptedDay+30 ∧ acceptedDay+30<quarter
--@ 23933 | 若第30日恰逢季首，按严格随后读法需等下一季，早一日接受则可在该季首生效 | 相邻季度第一日已外给，无指定更迟季度，模拟两季间距91日；不处理日历顺延
theorem quarterly :
 startOK 69 100 9 ∧ ¬startOK 70 100 9 ∧ startOK 70 191 100 := by decide
def consolidated (p rate : Nat) := 1075*p + rate*p
--@ 23932 23933 | 州消费税与已生效地方税合计上界为售价13.75%，正价下只有地方税率达到3%时取等 | 同一适格零售交易，不含64H等其他税，按基点计，比较放大10000倍金额
theorem limit (p r : Nat) (h : r≤300) (pos : 0<p) :
 consolidated p r≤1375*p ∧ (consolidated p r=1375*p ↔ r=300) := by
 have eq : consolidated p r=(1075+r)*p := (Nat.add_mul _ _ _).symm
 rw [eq]; constructor
 · exact Nat.mul_le_mul_right _ (by omega)
 · constructor
   · intro e; have z := Nat.eq_of_mul_eq_mul_right pos e; omega
   · intro e; rw [e]
--@ 23931 23932 23935 | 社会公平企业对应分配按售价1%从州消费税中划出，若错用消费税的1%则正销售额时必偏低 | 只计已收符合条件金额，排除64H，放大一百万倍，无分摊舍入
theorem notTaxShare (p : Nat) (h : 0<p) : 10000*p>1075*p ∧ 107500*p-10000*p=97500*p := by omega
--@ 23933 23935 | 两类分配均按各自实际分配日计算一年通知期，同日提出能只对后者及时 | 假设书面且期限以周年日闭区间，付款日不同
theorem challenge (earlier later : Nat) (h : earlier<later) :
 ∃ d, earlier<d ∧ d≤later := ⟨later,h,Nat.le_refl _⟩
abbrev allSimilar (states compliant : List Nat) := states.all (fun x => compliant.contains x)
--@ 23949 | 第三州也涉案时前两州具有实质相似法律仍不足，额外无关州不能弥补 | 每州法律是否实质相似外给，只检验必要条件
theorem every : allSimilar [2,7] [7,2] ∧ ¬allSimilar [2,7,9] [2,7,6] := by decide
abbrev exemptible (ownerFarm home exempt : Bool) := ownerFarm || home || exempt
--@ 24959 | 全部区内房产进入公式考量，免收费类别只给裁量，非自住且非农业、非免税房产无此路径 | home指自住住宅，ownerFarm指农业用地，不预设免除决定
theorem bid :
 let billed := fun (eligible waived : Bool) => !(eligible && waived)
 billed (exemptible true false false) false ∧ ¬billed (exemptible false true false) true ∧
 billed (exemptible false false false) true := by decide
--@ 25020 | 开发项目所在区域获批与项目减税申请获批是两步，区获批无法保证个案批准 | 已提交合法申请，限定本条授权
theorem development :
 let possible := fun (zone granted : Bool) => granted → zone
 possible true false ∧ possible true true ∧ ¬possible false true := by decide
end MA.LocalRevenue
#print axioms MA.LocalRevenue.delivery
#print axioms MA.LocalRevenue.display
#print axioms MA.LocalRevenue.personal
#print axioms MA.LocalRevenue.overbill
#print axioms MA.LocalRevenue.invoice
#print axioms MA.LocalRevenue.exclusions
#print axioms MA.LocalRevenue.quarterly
#print axioms MA.LocalRevenue.limit
#print axioms MA.LocalRevenue.notTaxShare
#print axioms MA.LocalRevenue.challenge
#print axioms MA.LocalRevenue.every
#print axioms MA.LocalRevenue.bid
#print axioms MA.LocalRevenue.development
