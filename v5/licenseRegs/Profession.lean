import Std
namespace MA.LicenseRegs

-- 230 and 231 CMR. Keep instructional time distinct from accepted credit.
def schoolHour (minutes : Nat) (teaching : Bool) := teaching && decide (50 ≤ minutes ∧ minutes ≤ 60)
def architectHour (actual : Nat) (assigned : Option Nat) (unreasonable : Bool) : Option Bool :=
  match assigned with
  | none => some (schoolHour actual true)
  | some t => if unreasonable then none else some (schoolHour t true)
theorem prescribedTime : schoolHour 45 true = false ∧ schoolHour 60 false = false ∧
    architectHour 45 (some 50) false = some true ∧ architectHour 45 (some 50) true = none := by decide
def representative (schoolCurrent : Bool) (months : Nat) := schoolCurrent && decide (months < 24)
theorem schoolCondition : representative true 23 = true ∧ representative false 1 = false ∧
    representative true 24 = false := by decide
def curriculum (days : Nat) (outsideRequired approvedFirst : Bool) :=
  (decide (30 ≤ days), !outsideRequired || approvedFirst)
theorem programChange : curriculum 30 true false = (true,false) ∧
    curriculum 29 false false = (false,true) := by decide
def records (years : Nat) := (decide (years < 1),decide (years < 7))
theorem separatePeriods (n : Nat) : records n = (false,true) ↔ 1 ≤ n ∧ n < 7 := by
  simp [records]; omega
def reconsider (days : Nat) (written allGrounds factual : Bool) :=
  written && allGrounds && factual && decide (days ≤ 10)
theorem disputed : reconsider 10 true true true = true ∧ reconsider 8 true false true = false ∧
    reconsider 7 true true false = false := by decide
def transition (priorLicense newPrerequisite beforeExpiry : Bool) :=
  priorLicense && newPrerequisite && beforeExpiry
theorem existingRules : transition true false true = false ∧ transition true true true = true ∧
    transition true true false = false := by decide
def testing (professional independent statuteOtherwise : Bool) :=
  (professional && independent,!statuteOtherwise)
theorem separatePowers : testing true true true = (true,false) ∧ testing true false false = (false,true) := by decide
def apprentice (age : Nat) (licensed supervised nonapprentice : Bool) :=
  decide (16 ≤ age) && licensed && supervised && nonapprentice
def ordinaryAge (age : Nat) := decide (18 ≤ age)
theorem apprenticeGap (age : Nat) :
    (apprentice age true true true ∧ ¬ ordinaryAge age) ↔ age = 16 ∨ age = 17 := by
  simp [apprentice,ordinaryAge]; omega
def architectRenew (days : Nat) (application evidence payment : Bool) :=
  decide (days ≤ 60) && application && evidence && payment
theorem lapsed : architectRenew 60 true true true = true ∧ architectRenew 61 true true true = false ∧
    architectRenew 15 true false true = false := by decide
def deemed (per year : Nat) := decide (300000 ≤ per ∧ 1000000 ≤ year)
def chiropractic (per year : Nat) := decide (500000 ≤ per ∧ 1000000 ≤ year)
theorem insuranceDifference (p y : Nat) : (deemed p y ∧ ¬ chiropractic p y) ↔
    300000 ≤ p ∧ p < 500000 ∧ 1000000 ≤ y := by
  simp [deemed,chiropractic]; omega

-- 233 CMR
def applicant (years : Nat) (character written : Bool) := written && character && decide (18 ≤ years)
theorem proofOfCharacter : applicant 18 true false = false ∧ applicant 18 true true = true := by decide
def shortfall (approved : Nat) (waived : Bool) := !waived && decide (approved < 12)
theorem waiver : shortfall 11 true = false ∧ shortfall 11 false = true ∧ shortfall 12 false = false := by decide
def duties (daysAfterExit daysAfterAction : Nat) :=
  (decide (daysAfterExit ≤ 5),decide (daysAfterAction ≤ 10))
theorem overlap (days : Nat) : duties days days = (false,true) ↔ 6 ≤ days ∧ days ≤ 10 := by
  simp [duties]; omega

-- 235, 236, 239 CMR
def annualMeeting (month : Nat) (elect notice : Bool) := decide (month ≤ 10) && elect && notice
theorem officers : annualMeeting 10 true true = true ∧ annualMeeting 11 true true = false ∧
    annualMeeting 8 false true = false := by decide
def optician (spectacle contacts law cpr : Nat) :=
  decide (6 ≤ spectacle + min law 1 ∧ 6 ≤ contacts + min cpr 1)
theorem balance : optician 5 5 1 1 = true ∧ optician 4 7 2 0 = false ∧ optician 7 4 0 2 = false := by decide
def training (routeC : Bool) (hours months : Nat) :=
  if routeC then decide (4200 ≤ hours ∧ 36 ≤ months) else decide (2100 ≤ hours ∧ 18 ≤ months)
theorem doubling (h m : Nat) : training true (2*h) (2*m) = training false h m := by
  apply Bool.eq_iff_iff.mpr; simp [training]; omega
def agenda (written : Bool) (lead members : Nat) :=
  (written && decide (30 ≤ lead), decide (3 ≤ members))
theorem special : agenda true 29 3 = (false,true) ∧ agenda true 30 2 = (true,false) := by decide
def waterBoard (classified requestedUpdate : Bool) := classified && requestedUpdate
theorem annualList : waterBoard true false = false ∧ waterBoard true true = true := by decide
def vending (commonDiploma passed certificate diploma : Bool) (months : Nat) :=
  passed && ((decide (3 ≤ months) && (!commonDiploma || diploma)) || (certificate && diploma))
theorem scopeAmbiguity (m : Nat) (e c d : Bool) :
    vending true e c d m ≠ vending false e c d m ↔ e ∧ ¬ d ∧ 3 ≤ m := by
  cases e <;> cases c <;> cases d <;> simp [vending]
def enforcement (hearing misconduct : Bool) (members yes : Nat) :=
  hearing && misconduct && decide (members < 2*yes)
theorem majority : enforcement true true 6 3 = false ∧ enforcement true true 6 4 = true ∧
    enforcement false true 6 4 = false := by decide
def funeral (months : Nat) (specialApproval : Bool) :=
  decide (72 < months) && !specialApproval
theorem extended : funeral 73 true = false ∧ funeral 73 false = true ∧ funeral 71 false = false := by decide
def rescind (execution cancellation : Nat) := decide (execution ≤ cancellation ∧ cancellation ≤ execution+10)
theorem cooling (d : Nat) : rescind d (d+10) = true ∧ rescind d (d+11) = false := by simp [rescind]
def funeralHours (credit requiredPart : Nat) := decide (8 ≤ credit ∧ 1 ≤ requiredPart)
theorem notSubstitutable : funeralHours 8 1 = true ∧ funeralHours 12 0 = false := by decide
end MA.LicenseRegs
#print axioms MA.LicenseRegs.prescribedTime
#print axioms MA.LicenseRegs.schoolCondition
#print axioms MA.LicenseRegs.programChange
#print axioms MA.LicenseRegs.separatePeriods
#print axioms MA.LicenseRegs.disputed
#print axioms MA.LicenseRegs.existingRules
#print axioms MA.LicenseRegs.separatePowers
#print axioms MA.LicenseRegs.apprenticeGap
#print axioms MA.LicenseRegs.lapsed
#print axioms MA.LicenseRegs.insuranceDifference
#print axioms MA.LicenseRegs.proofOfCharacter
#print axioms MA.LicenseRegs.waiver
#print axioms MA.LicenseRegs.overlap
#print axioms MA.LicenseRegs.officers
#print axioms MA.LicenseRegs.balance
#print axioms MA.LicenseRegs.doubling
#print axioms MA.LicenseRegs.special
#print axioms MA.LicenseRegs.annualList
#print axioms MA.LicenseRegs.scopeAmbiguity
#print axioms MA.LicenseRegs.majority
#print axioms MA.LicenseRegs.extended
#print axioms MA.LicenseRegs.cooling
#print axioms MA.LicenseRegs.notSubstitutable
