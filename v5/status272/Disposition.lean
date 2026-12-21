import Penalty
namespace MAStatus

-- Compare the printed nominal term with the indeterminate-sentence requirement.
def nominalFiveFive (lo hi : Nat) := lo == 10 && hi == 10
def orderedRange (lo hi : Nat) := decide (lo < hi)
theorem fixedConflict (lo hi : Nat) (h : nominalFiveFive lo hi = true) :
    orderedRange lo hi = false := by
  simp [nominalFiveFive] at h
  simp [orderedRange,h.1,h.2]

def sixReading (adoptAnalogy : Option Bool) (lo hi fine : Nat) : Option Bool :=
  if fine != 5000 || lo < 4 || hi > 10 || !orderedRange lo hi then some false
  else if adoptAnalogy == some true then some true else none
theorem noAutomaticTransfer : sixReading none 6 8 5000 = none ∧
    lightfoot7 false .state 6 8 5000 = true := by decide
theorem sharedFloor (lo hi f : Nat) (h : lo < 4) :
    sixReading none lo hi f = some false := by simp [sixReading,h]

def requiredPass (elements process : Option Bool) : Option Bool :=
  if elements == some false || process == some false then some false
  else if elements == some true && process == some true then some true else none
def fourScreen (age : Nat) (induces unlawful : Bool) (status : Option Bool)
    (d : Deadline) (one material : Bool) :=
  requiredPass (s4 age induces unlawful status) (procedural .s4 d one material)
def sixScreen (x : Premises) (d : Deadline) (one material : Bool) :=
  requiredPass (some (s6 x)) (procedural .s6 d one material)
theorem uncertaintyAndBar :
    fourScreen 17 true true none {filed := 100} true false = some false ∧
    fourScreen 17 true true none {filed := 100} true true = none := by decide
theorem sixSpecialTime : s6 {} = true ∧ sixScreen {} {} false false = some false ∧
    sixScreen {} {filed := 100} false false = some true := by decide
theorem serviceNecessary (c : Charge) (served : Nat) (h : served < floorYears c) :
    selectedProhibitions c served false false false true = true := by
  simp [selectedProhibitions,serviceBar,h]

def applied22 (x : Concealment) (validity : Option Bool) :=
  requiredPass (some (s22 x)) validity
theorem reserveConstitutionalQuestion :
    s22 {} = true ∧ applied22 {} none = none ∧
    applied22 {parent := false} none = some false := by decide

end MAStatus
#print axioms MAStatus.fixedConflict
#print axioms MAStatus.noAutomaticTransfer
#print axioms MAStatus.sharedFloor
#print axioms MAStatus.uncertaintyAndBar
#print axioms MAStatus.sixSpecialTime
#print axioms MAStatus.serviceNecessary
#print axioms MAStatus.reserveConstitutionalQuestion
