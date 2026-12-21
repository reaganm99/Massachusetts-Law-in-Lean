import Std
namespace MAPartner
-- Chapter 109A. All claims concern the same debtor, creditor and event.
structure Balance where
  debts : Nat := 100
  securedOnExcluded : Nat := 0
  fairProperty : Nat := 80
  -- Union of exclusions, already net of overlap (§2 and §3(d)).
  excluded : Nat := 0
  isPartnership : Bool := true
  partnerOutside : List (Nat × Nat) := []
  generallyUnpaid : Bool := false
def outsideExcess (x : Balance) :=
  if x.isPartnership then (x.partnerOutside.map (fun p => p.1-p.2)).sum else 0
def insolvent3 (x : Balance) := decide (x.debts-x.securedOnExcluded >
  x.fairProperty-x.excluded+outsideExcess x)
def presumption3 (x : Balance) := x.generallyUnpaid
def finding3 (x : Balance) (presumptionSustained : Option Bool) : Option Bool :=
  if x.securedOnExcluded > x.debts || x.excluded > x.fairProperty then none
  else if insolvent3 x then some true
  else if presumption3 x then presumptionSustained else some false
theorem strictDeficit : insolvent3 {debts := 80} = false ∧
    insolvent3 {debts := 81} = true ∧ insolvent3 {securedOnExcluded := 20} = false := by decide
theorem positiveExcessOnly : insolvent3 {partnerOutside := [(140,120),(0,200)]} = false ∧
    insolvent3 {partnerOutside := [(140,120),(0,200)],isPartnership := false} = true := by decide
theorem notConclusive : finding3 {debts := 50,generallyUnpaid := true} none = none ∧
    finding3 {debts := 50,generallyUnpaid := true} (some true) = some true := by decide
structure Exchange where
  property : Bool := false
  oldDebtSatisfiedOrSecured : Bool := false
  unperformedExtraordinarySupportPromise : Bool := false
  acquiredOnDefaultUnderInstrument : Bool := false
  regularNoncollusiveForeclosureOrPowerSale : Bool := false
  independentlyEquivalent : Option Bool := some false
  intendContemporary : Bool := false
  substantiallyContemporary : Bool := false
def value4 (x : Exchange) := x.property || x.oldDebtSatisfiedOrSecured
def equivalent4 (x : Exchange) :=
  if x.acquiredOnDefaultUnderInstrument && x.regularNoncollusiveForeclosureOrPowerSale
  then some true else x.independentlyEquivalent
def present4 (x : Exchange) := x.intendContemporary && x.substantiallyContemporary
theorem oldDebtValue : value4 {oldDebtSatisfiedOrSecured := true} = true ∧
    equivalent4 {oldDebtSatisfiedOrSecured := true,independentlyEquivalent := none} = none ∧
    value4 {unperformedExtraordinarySupportPromise := true} = false := by decide
inductive Event where
  | transfer (acquired effective : Nat) (perfectible : Bool) (perfected : Option Nat)
  | oral (effective : Nat)
  | written (executedDelivered : Nat)
  deriving DecidableEq
def transferOnly : Event → Bool
  | .transfer .. => true
  | _ => false
-- Time on a discrete event axis with a reserved tick immediately preceding the action.
def event7 (action : Nat) : Event → Option Nat
  | .oral n | .written n => if n ≤ action then some n else none
  | .transfer acquired effective perfectible perfected =>
    if acquired > action || effective > action then none
    else if !perfectible then some (max acquired effective)
    else if perfected.any (fun p => p < action) then
      some (max acquired (perfected.getD effective))
    else if action == 0 || acquired ≥ action then none else some (action-1)
theorem deemedDate : event7 90 (.transfer 10 20 true (some 90)) = some 89 ∧
    event7 90 (.transfer 10 20 false none) = some 20 ∧
    event7 90 (.transfer 100 20 true none) = none := by decide
structure Transaction where
  event : Event := .transfer 1 4 true (some 5)
  action : Nat := 100
  claim : Nat := 3
  exchange : Exchange := {}
  balance : Balance := {}
  presumptionSustained : Option Bool := none
  becameBecause : Bool := false
  insider : Bool := true
  antecedentDebt : Bool := true
  reasonableCause : Bool := true
def earlier (x : Transaction) := (event7 x.action x.event).map (fun n => decide (x.claim < n))
def a6 (x : Transaction) : Option Bool := do
  if !(← earlier x) then return false
  if equivalent4 x.exchange == some true then return false
  if !x.becameBecause then
    if !(← finding3 x.balance x.presumptionSustained) then return false
  return !(← equivalent4 x.exchange)
def b6 (x : Transaction) : Option Bool := do
  if !(transferOnly x.event && x.insider && x.antecedentDebt && x.reasonableCause) then return false
  if !(← earlier x) then return false
  finding3 x.balance x.presumptionSustained
theorem bothRoutes : a6 {} = some true ∧ b6 {} = some true ∧
    a6 {claim := 5} = some false ∧ b6 {claim := 5} = some false := by decide
theorem obligationNotTransfer : a6 {event := .written 5} = some true ∧
    b6 {event := .written 5} = some false := by decide
theorem laterInsolvency : a6 {balance := {debts := 40},becameBecause := true} = some true ∧
    b6 {balance := {debts := 40},becameBecause := true} = some false := by decide
theorem independentInsider : a6 {exchange := {independentlyEquivalent := some true}} = some false ∧
    b6 {exchange := {independentlyEquivalent := some true}} = some true := by decide
theorem safeSale : a6 {exchange := {acquiredOnDefaultUnderInstrument := true,regularNoncollusiveForeclosureOrPowerSale := true}} = some false := by decide
structure Defenses where
  leaseTerminationOnDefault : Bool := false
  followsLease : Bool := false
  followsLaw : Bool := false
  article9EnforcementCompliant : Bool := false
  ordinaryDebtor : Bool := false
  ordinaryInsider : Bool := false
  goodFaithRehabilitation : Bool := false
  securesPresentRehabilitationValueAndOldDebt : Bool := false
  laterNewValueToOrForDebtor : Nat := 0
  validLienSecuredPart : Nat := 0
def blocked9e (x : Transaction) (d : Defenses) := transferOnly x.event &&
  ((d.leaseTerminationOnDefault && d.followsLease && d.followsLaw) || d.article9EnforcementCompliant)
def blocked9f (x : Transaction) (d : Defenses) :=
  (d.ordinaryDebtor && d.ordinaryInsider) ||
  (d.goodFaithRehabilitation && d.securesPresentRehabilitationValueAndOldDebt && present4 x.exchange)
def newValue9f (d : Defenses) := d.laterNewValueToOrForDebtor-d.validLienSecuredPart
inductive Basis where
  | inadequate | insider
  deriving DecidableEq
-- Date service supplies the last lawful filing tick under the applicable calendar.
structure EndDates where
  event : Nat := 5
  oneYear : Nat := 370
  fourYears : Nat := 1466
def within10 (x : Transaction) (r : Basis) (d : EndDates) : Option Bool := do
  if (← event7 x.action x.event) != d.event || d.oneYear ≤ d.event || d.fourYears ≤ d.oneYear then none
  else return decide (x.action ≤ (if r == .insider then d.oneYear else d.fourYears))
-- Upper bound for the same event in units of value, before selecting a remedy and §9(d).
def reach (x : Transaction) (r : Basis) (ends : EndDates) (d : Defenses)
    (adjustedValue necessary : Nat) : Option Nat := do
  if !(← within10 x r ends) || blocked9e x d then return 0
  if r == .insider then
    if blocked9f x d || !(← b6 x) then return 0
    if d.validLienSecuredPart > d.laterNewValueToOrForDebtor then none
    else return min (adjustedValue-newValue9f d) necessary
  else
    if !(← a6 x) then return 0
    return min adjustedValue necessary
def protected9d (goodFaith : Bool) (valueGiven interest : Nat) :=
  if goodFaith then min valueGiven interest else 0
def mayLevy8 (judgment courtOrder : Bool) := judgment && courtOrder
theorem timing10 : reach {action := 371} .insider {} {} 300 500 = some 0 ∧
    reach {action := 371} .inadequate {} {} 300 500 = some 300 ∧
    reach {action := 1467} .inadequate {} {} 300 500 = some 0 ∧
    reach {action := 370} .insider {} {} 300 500 = some 300 := by decide
theorem noStackingExample : reach {} .insider {} {ordinaryDebtor := true,ordinaryInsider := true} 80 60 = some 0 ∧
    reach {} .inadequate {} {ordinaryDebtor := true,ordinaryInsider := true} 80 60 = some 60 := by decide
theorem securedValue : reach {} .insider {} {laterNewValueToOrForDebtor := 30,validLienSecuredPart := 10} 80 100 =
    some 60 ∧ reach {} .inadequate {} {laterNewValueToOrForDebtor := 30} 80 100 = some 80 := by decide
theorem commonDefense : reach {} .insider {} {article9EnforcementCompliant := true} 90 100 = some 0 ∧
    reach {} .inadequate {} {article9EnforcementCompliant := true} 90 100 = some 0 := by decide
theorem reliefLimits : protected9d true 70 50 = 50 ∧ mayLevy8 true false = false := by decide
end MAPartner
#print axioms MAPartner.strictDeficit
#print axioms MAPartner.positiveExcessOnly
#print axioms MAPartner.notConclusive
#print axioms MAPartner.oldDebtValue
#print axioms MAPartner.deemedDate
#print axioms MAPartner.bothRoutes
#print axioms MAPartner.obligationNotTransfer
#print axioms MAPartner.laterInsolvency
#print axioms MAPartner.independentInsider
#print axioms MAPartner.safeSale
#print axioms MAPartner.timing10
#print axioms MAPartner.noStackingExample
#print axioms MAPartner.securedValue
#print axioms MAPartner.commonDefense
#print axioms MAPartner.reliefLimits
