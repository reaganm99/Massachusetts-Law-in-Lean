import Std
namespace MA.Franchise29

def exceptionWindow (urgent : Bool) (months : Nat) :=
  urgent && decide (0<months ∧ months ≤ 12)
--@ 18416|急迫情形下相邻两段各自满足月限，连续合计恰在第二段超出首段余额时越界|第六章VII按整月且同一连续中止，分段应否累计待释|-A(x>0,x<=12,y>0,y<=12,z.Xor(x+y>12,y>12-x))
theorem stacked (a b : Nat) (x : exceptionWindow true a = true)
    (y : exceptionWindow true b = true) :
    exceptionWindow true (a+b) = false ↔ b > 12-a := by
  simp [exceptionWindow] at *
  omega

def style := "Be it enacted by the Senate and House of Representatives in General Court assembled, and by the authority of the same."
def exactForm (s : String) := s == style
--@ 18417|只匹配两院和会议开头会接受缺少权源结语的文本，精确匹配可检出|第六章VIII逐字检查，不从排印差异推论无效，Z3抽象首段与结语|+A(a,N(b),N(A(a,b)))
theorem enactment :
    exactForm "Be it enacted by the Senate and House of Representatives in General Court assembled." = false ∧
    exactForm "Be it enacted by the House of Representatives and Senate in General Court assembled, and by the authority of the same." = false ∧
    exactForm style = true := by decide

def callConvention (yes no : Nat) := 3*yes ≥ 2*(yes+no)
--@ 18419|两小镇各一人赞成，一大镇全反对，两镇占三分之二却无法定全州票数|第六章X仅1795程序，XLVIII撤销，假设全州仅三地合资格出席投票者|-A(x>=2,3*2>=2*(2+x))
theorem weighting (large : Nat) (h : large ≥ 2) :
    callConvention 2 1 ∧ ¬callConvention (1+1) large := by
  unfold callConvention
  omega

def contributionGap (share necessary service equivalent : Bool) :=
  !share || (necessary && !(service || equivalent))
--@ 18420|必要时提供等价物仅能补足个人服务，不能补足欠缴保护费用份额|权利宣言X假设费用义务独立且认可等价物，未及征收补偿|-z.Xor(O(N(a),A(True,N(O(b,True)))),N(a))
theorem substitute (share service : Bool) :
    contributionGap share true service true = !share ∧
    contributionGap true true service false = !service := by
  cases share <;> cases service <;> decide

def prefixDuty (parchment deposited : Bool) (editions : List Bool) :=
  parchment && deposited && editions.all id
--@ 18421|任一版漏在卷首印载，即使羊皮纸登记存放完整及新版补印也不能令全版次成立|第六章XI只检查给定未来版本序列，未推论补救后果|-A(a,b,N(c),d,A(a,b,c,d))
theorem intermediate (before later : List Bool) :
    prefixDuty true true (before ++ [false,true] ++ later) = false := by
  simp [prefixDuty]

end MA.Franchise29
#print axioms MA.Franchise29.stacked
#print axioms MA.Franchise29.enactment
#print axioms MA.Franchise29.weighting
#print axioms MA.Franchise29.substitute
#print axioms MA.Franchise29.intermediate
