import Std
namespace MA.LicenseRegs

-- 201 CMR, restricted to stated subjects and procedural limbs
def allowance (abnormal : Bool) (agreedPercent : Option Nat) :=
  if abnormal then agreedPercent.getD 5 else 5
theorem bulkBoston : allowance false (some 7) = 5 ∧ allowance true (some 7) = 7 ∧
    allowance true none = 5 := by decide
def car (form firm office material : Bool) (months : Nat) :=
  form && (firm || office) && material && decide (months ≤ 18)
def chair (form office material : Bool) (months : Nat) :=
  form && office && material && decide (months ≤ 18)
theorem forum (m : Nat) :
    (car true true false true m ∧ ¬ chair true false true m) ↔ m ≤ 18 := by
  simp [car,chair]
theorem officeOnly (m : Nat) (f o s : Bool) : car f false o s m = chair f o s m := by simp [car,chair]
def listed (firstListing now : Nat) := decide (firstListing + 60 ≤ now)
theorem doNotCall (enrolled lag : Nat) (h : 0 < lag) :
    listed (enrolled+lag) (enrolled+60) = false ∧ listed (enrolled+lag) (enrolled+lag+60) = true := by
  simp [listed]; omega
def contractor (separate dated homeownerWriting : Bool) :=
  (separate && dated) || homeownerWriting
theorem missingDate : contractor true false false = false ∧ contractor true false true = true ∧
    contractor true true false = true := by decide
def freeze (placed confirmed : Nat) (prompt : Bool) :=
  prompt && decide (placed ≤ 3 ∧ confirmed ≤ 5)
theorem differentDeadlines : freeze 3 5 true = true ∧ freeze 4 4 true = false ∧ freeze 2 3 false = false := by decide
def exclusion (goodFaith lawful misuse redisclosed : Bool) :=
  goodFaith && lawful && !misuse && !redisclosed
theorem laterConduct : exclusion true true false false = true ∧ exclusion true true false true = false ∧
    exclusion true true true false = false := by decide
def supplementary (count parentExpiry : Nat) := (10*count,parentExpiry)
theorem oneMore (n d : Nat) :
    supplementary (n+1) d = ((supplementary n d).1+10,d) := by simp [supplementary,Nat.mul_add]

-- 202 CMR
def numeral (one : Bool) (height width : Nat) := decide (4 ≤ height) && (one || decide (height ≤ 3*width))
theorem aspect : numeral true 4 1 = true ∧ numeral false 4 1 = false ∧ numeral true 3 1 = false := by decide
inductive Commodity where | ordinary | petroleum | frozen | chilled
def declaredF (frozenTemp : Int) : Commodity → Int
  | .ordinary => 68
  | .petroleum => 60
  | .chilled => 40
  | .frozen => frozenTemp
theorem labelTemps (t : Int) : declaredF t .frozen = t ∧ declaredF t .ordinary = 68 ∧
    declaredF t .petroleum ≠ declaredF t .chilled := by simp [declaredF]
def threshold (nonFuel fuel : Nat) := decide (5000000 ≤ nonFuel + 0*fuel)
def affidavit (authorized sworn coversStore : Bool) (dayOfYear : Nat) :=
  authorized && sworn && coversStore && decide (dayOfYear ≤ 31)
theorem fuelExcluded : threshold 4999999 20000 = false ∧ threshold 5000000 0 = true ∧
    affidavit true true true 32 = false ∧ affidavit true true true 31 = true := by decide
def official (age : Nat) (diploma exam exempt character : Bool) :=
  decide (18 ≤ age) && diploma && (exam || exempt) && character
theorem civilService : official 18 true false true true = true ∧ official 17 true true true true = false ∧
    official 18 true false true false = false := by decide
def immediate (minutes : Nat) (practicable : Bool) := practicable && decide (minutes ≤ 120)
theorem outerBound : immediate 120 true = true ∧ immediate 121 true = false ∧ immediate 10 false = false := by decide

-- 212 CMR
def copies (insurerAppraiser repairAppraiser : Bool) (completedYears : Nat) :=
  (insurerAppraiser || repairAppraiser) && decide (completedYears < 2)
theorem appraisal : copies false true 1 = true ∧ copies true false 1 = true ∧
    copies false true 2 = false := by decide
end MA.LicenseRegs
#print axioms MA.LicenseRegs.bulkBoston
#print axioms MA.LicenseRegs.forum
#print axioms MA.LicenseRegs.officeOnly
#print axioms MA.LicenseRegs.doNotCall
#print axioms MA.LicenseRegs.missingDate
#print axioms MA.LicenseRegs.differentDeadlines
#print axioms MA.LicenseRegs.laterConduct
#print axioms MA.LicenseRegs.oneMore
#print axioms MA.LicenseRegs.aspect
#print axioms MA.LicenseRegs.labelTemps
#print axioms MA.LicenseRegs.fuelExcluded
#print axioms MA.LicenseRegs.civilService
#print axioms MA.LicenseRegs.outerBound
#print axioms MA.LicenseRegs.appraisal
