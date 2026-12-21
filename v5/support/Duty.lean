import Std
namespace MA.Support

inductive Basis where
 | ch119 | ch207 | ch208 | ch209 | ch209A | ch209C | ch209D | ch273 | similarState | other
 deriving DecidableEq, Repr

def list15 : Basis → Bool
 | .ch119 | .ch207 | .ch209C | .ch209D | .ch273 | .similarState => true
 | _ => false
def list1 (b : Basis) := list15 b || b == .ch208 || b == .ch209
def list15B (b : Basis) := list1 b || b == .ch209A

structure Facts where
 spouse : Bool := false
 parent : Bool := true
 minor : Bool := true
 outsideMarriage : Bool := true
 bornHere : Bool := false
 abandoned : Bool := false
 noProvision : Bool := true
 outOfState : Bool := false -- left MA for another state
 fromState : Bool := false -- entered MA from another state
 domicileElsewhere : Bool := false
 neglect : Bool := false -- unreasonable shortfall in contribution, neglect or refusal
 deliberate : Bool := true
 basis : Basis := .other
 validEntry : Bool := true -- includes receipt or registration for 209D
 noncompliance : Bool := false
 funds : Bool := false
 capacity : Bool := false
 civil : Bool := false
 lostCustody : Bool := false
 deriving Repr

def dependent (x : Facts) := x.spouse || (x.parent && x.minor)
def special (x : Facts) := x.parent && x.minor && x.outsideMarriage
def breach (x : Facts) := x.validEntry && x.noncompliance && x.deliberate && (x.funds || x.capacity)
def entry (x : Facts) := x.fromState && x.noProvision && x.domicileElsewhere
def departure (x : Facts) := x.outOfState && x.noProvision
def desertion (x : Facts) := x.abandoned && x.noProvision

def route (r : Nat) (x : Facts) : Bool :=
 if r == 2159 then dependent x && desertion x else
 if r == 2160 then dependent x && departure x else
 if r == 2161 then dependent x && entry x else
 if r == 2162 then (x.spouse || x.parent) && breach x && list1 x.basis else
 if r == 2163 then special x && x.deliberate && x.neglect else
 if r == 2164 then special x && departure x else
 if r == 2165 then special x && entry x else
 if r == 2166 then special x && breach x && list15 x.basis else
 false

def tier2 (x : Facts) := route 2159 x || route 2162 x
def tier3 (x : Facts) := route 2160 x || route 2161 x
def uncovered (x : Facts) := route 2163 x && !(tier2 x || tier3 x)
def form15A (x : Facts) := special x && x.noProvision && x.fromState
def isolated : Facts := {neglect := true}
def crossing : Facts := {fromState := true}
def income : Facts := {basis := .ch209C,capacity := true,noncompliance := true}

theorem orderLists (b : Basis) : list15 b = true → list1 b = true := by cases b <;> decide
theorem assetLists (b : Basis) : list1 b = true → list15B b = true := by cases b <;> decide
theorem separate208 : list1 .ch208 ∧ ¬ list15 .ch208 := by decide
theorem separate209 : list1 .ch209 ∧ ¬ list15 .ch209 := by decide
theorem exclusive209A : list15B .ch209A ∧ ¬ list1 .ch209A := by decide
theorem entrySubset (x : Facts) : route 2165 x = true → route 2161 x = true := by
 simp [route,special,dependent]; grind
theorem leaveSubset (x : Facts) : route 2164 x = true → route 2160 x = true := by
 simp [route,special,dependent]; grind
theorem orderSubset (x : Facts) : route 2166 x = true → route 2162 x = true := by
 have h := orderLists x.basis
 simp [route,special]; grind
theorem validAdultOrder : route 2162 {income with minor := false} ∧ ¬ route 2166 {income with minor := false} := by decide
theorem omission : form15A crossing ∧ ¬ route 2165 crossing := by decide
theorem restored : route 2165 {crossing with domicileElsewhere := true} := by decide
theorem gap : uncovered isolated := by decide
theorem concurrent : tier2 {isolated with abandoned := true} ∧ route 2163 {isolated with abandoned := true} := by decide
theorem dual : tier2 {income with outOfState := true} ∧ tier3 {income with outOfState := true} := by decide
theorem howard : route 2162 income ∧ ¬ route 2162 {income with capacity := false} := by decide
theorem alternative : route 2162 {income with capacity := false, funds := true} := by decide
theorem nonpaymentInsufficient (x : Facts) (h : x.deliberate = false) : route 2162 x = false := by
 simp [route,breach,h]
theorem custodyCivil (x : Facts) : route 2163 {x with lostCustody := true,civil := true,bornHere := false} = route 2163 x := rfl
theorem noOrder : route 2163 isolated ∧ ¬ route 2166 isolated := by decide
theorem tableNotTotal :
 ¬ (∀ x : Facts, route 2163 x = true → tier2 x = true) := by
 intro h
 have hn : tier2 isolated = false := by decide
 have hy := h isolated (by decide)
 simp [hn] at hy


#print axioms MA.Support.orderLists
#print axioms MA.Support.assetLists
#print axioms MA.Support.separate208
#print axioms MA.Support.separate209
#print axioms MA.Support.exclusive209A
#print axioms MA.Support.entrySubset
#print axioms MA.Support.leaveSubset
#print axioms MA.Support.orderSubset
#print axioms MA.Support.validAdultOrder
#print axioms MA.Support.omission
#print axioms MA.Support.restored
#print axioms MA.Support.gap
#print axioms MA.Support.concurrent
#print axioms MA.Support.dual
#print axioms MA.Support.howard
#print axioms MA.Support.alternative
#print axioms MA.Support.nonpaymentInsufficient
#print axioms MA.Support.custodyCivil
#print axioms MA.Support.noOrder
#print axioms MA.Support.tableNotTotal
end MA.Support
