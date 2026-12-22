import Std
namespace MA.Amend28
-- XCV: the actual quoted words and the older target are deliberately NOT auto-corrected.
def deletion (actual : String) (normalizePlural : Bool) :=
  actual == "pauper and" || (normalizePlural && actual == "paupers and")
def editedBar (actual : String) (normalized affected other : Bool) :=
  other || (affected && !deletion actual normalized)
--@ 18365|XCV引文按单数精确匹配与兼容复数读法，面对复数目标时恰在仅有该单项障碍时改变筛选结果|XCV文字编辑检验。复数输入据第III条快照第584行，保留拼写疑点，不据此维持贫困排除|-z.Xor(O(a,b)!=b,A(a,N(b)))
theorem literalMismatch (affected other : Bool) :
    editedBar "paupers and" false affected other ≠ editedBar "paupers and" true affected other
    ↔ affected ∧ ¬ other := by cases affected <;> cases other <;> decide

-- Compare the grammar of loan purposes without deciding whether separate items are eligible.
def education (combined resident institution tuition board : Bool) :=
  resident && institution && (if combined then tuition && board else tuition || board)
--@ 18366|学费与食宿按两者均有或至少一项两种读法，分歧恰在居民和高等教育机构条件齐备且只有一项用途|XCVI条件比较，非断言两种解释法律地位相同，假设立法授权及合理条款|-z.Xor(A(a,b,O(c,d))!=A(a,b,c,d),A(a,b,c!=d))
theorem tuitionOnly (r i t b : Bool) :
    education true r i t b ≠ education false r i t b ↔ r ∧ i ∧ t ≠ b := by
  cases r <;> cases i <;> cases t <;> cases b <;> decide

def noise (excessive unnecessary : Bool) := excessive && unnecessary
def protect (necessary expedient : Bool) := necessary || expedient
--@ 18367|噪声条款的过度且不必要与保护立法的必要或适宜分别适用，保护立法授权不要求同时满足两个理由|XCVII替换XLIX，两个连接词按字面处理，未经司法认定的事实不据此判权利受侵害|-z.Xor(A(O(a,b),N(A(a,b))),a!=b)
theorem distinctConnectives (a b : Bool) :
    (protect a b ∧ ¬ noise a b) ↔ a ≠ b := by cases a <;> cases b <;> decide

def judicial (governor consent senate house notice hearing ground : Bool) :=
  (governor && consent && senate && house,
    governor && consent && notice && hearing && ground)
--@ 18368|依两院呈请免职与经通知听证因年龄或身心障碍退休两条裁量路径可双向分离，均需州长与顾问同意|XCVIII替换经LVIII修订的司法任期条，限未届强制退休的普通法官，免责与退休金另判|+A(a,b,c,d,N(e),f,g,A(a,b,c,d),N(A(a,b,e,f,g)))
theorem independentRemedies : judicial true true true true true false true = (true,false) ∧
    judicial true true false true true true true = (false,true) ∧
    judicial true false true true true true true = (false,false) := by decide

-- Contract creation, not the later invoice, supplies the clock.
def shield (filed made _billedAt : Nat) (written clerk : Bool) :=
  written && clerk && decide (filed < made)
--@ 18369|宗教团体成员书面向书记退会只就后来订立的合同取得本项免责，先签后收费不因账单在后而当然免除|XI替换权利宣言第三条，严格事件先后，同日先后不明不判；旧合同责任其他依据外审|+A(x<y,y<t,N(y<x),y<t)
theorem existingContract (contract filing charge : Nat) (h : contract < filing) (k : filing < charge) :
    ¬ shield filing contract charge true true ∧ shield filing charge charge true true ∧
    ¬ shield filing charge charge false true := by simp [shield];omega

-- XII merged towns. Poll totals fixed over the decade. Work in representative-years.
def years12 (n : Nat) := if n < 300 then n*10/300
  else 10 + 10*((n-300)/450) + ((n-300)%450)*10/450
--@ 18370|两小镇联合计算十年代表年既可能因整数余数获得一年，也可能跨300人后因分母变化减少，即使两镇人数相等|历史XII已由XIII等后法取代。计税人口固定，假定合法联合，不比较现制|+A(x==299,y==299,10+(x+y-300)*10/450<x*10/300+y*10/300)
theorem mergerNonmonotone :
    years12 (15+15) = years12 15 + years12 15 + 1 ∧
    years12 (299+299) = 16 ∧ years12 299 + years12 299 = 18 := by decide
--@ 18370|两镇合计不足300人时，联合后仅在各自除30的余数之和达到30时多一个代表年|历史XII小镇合并，限同一普查，未决定具体哪一年选举|-A(x>=0,y>=0,x+y<300,z.Xor((x+y)*10/300==x*10/300+y*10/300+1,x%30+y%30>=30))
theorem surplusCarry (x y : Nat) (h : x+y < 300) :
    years12 (x+y) = years12 x + years12 y + 1 ↔ 30 ≤ x%30 + y%30 := by
  have hx : x < 300 := by omega
  have hy : y < 300 := by omega
  simp [years12,h,hx,hy];omega

def soleHigh (a b c : Nat) := decide (b < a ∧ c < a)
--@ 18372|三名候选人中，领先者向第二名转移一票后仍唯一最高当且仅当原领先至少三票|XIV仅限宪定民选文职且按三人计，未规定平票解决，无重计程序结论|-A(x>y,y>=t,t>=0,z.Xor(A(x-1>y+1,x-1>t),x>=y+3))
theorem lead (a b c : Nat) (ordered : c ≤ b) :
    soleHigh (a-1) (b+1) c ↔ b+3 ≤ a := by simp [soleHigh];omega

def prescribed (generalLaw popular properElectorate termSet : Bool) :=
  (generalLaw && popular && properElectorate,termSet)
--@ 18373|按普通法由正确选区人民选举地方检察官与议会确定任期为两个要求，确定任期不能替代民选|XIX仅末句地方检察官，不用XXXVI已删除的破产专员|-A(a,N(b),c,d,A(a,b,c))
theorem termDoesNotAppoint : prescribed true false true true = (false,true) ∧
    prescribed true true true false = (true,false) := by decide

def bars (law electionCorruption : Bool) (expiry : Option Nat) (now : Nat) :=
  law && electionCorruption && (match expiry with | none => true | some e => decide (now < e))
--@ 18374|选举腐败禁权中永久与临时禁权在到期前一致，到期起才分离，单一不当行为不替代依法禁权|XL插入第III条，期限外给，截止为恢复第一时点，其他禁权另判|-A(x>=0,y>=0,z.Xor(N(x<y),x>=y))
theorem temporaryBar (e n : Nat) :
    (bars true true none n ≠ bars true true (some e) n ↔ e ≤ n) ∧
    ¬ bars false true none n := by simp [bars]

def trees (wild forest development conservation : Bool) :=
  (wild || forest) && development && conservation
--@ 18375|旧森林税法授权的土地范围为荒地或林地，而开发与保护森林资源按双重目的读取，荒地不以同时是林地为前提|历史XLI已由CX废止，不推断具体税率或地块分类|+A(a,N(b),c,d,O(a,b))
theorem wildAlone : trees true false true true ∧ trees false true true true ∧
    ¬ trees true true true false := by decide
end MA.Amend28
#print axioms MA.Amend28.literalMismatch
#print axioms MA.Amend28.tuitionOnly
#print axioms MA.Amend28.distinctConnectives
#print axioms MA.Amend28.independentRemedies
#print axioms MA.Amend28.existingContract
#print axioms MA.Amend28.mergerNonmonotone
#print axioms MA.Amend28.surplusCarry
#print axioms MA.Amend28.lead
#print axioms MA.Amend28.termDoesNotAppoint
#print axioms MA.Amend28.temporaryBar
#print axioms MA.Amend28.wildAlone
