import Public
import Places
import Messages
import Student
namespace MAOrder

inductive Band where
  | s12 | s12a | s12b | dA | dB | dPlus | e | fb | fc | fd | fe | g
  | fire | report | threat | disruption | contact | psap | psapRepeat | odor
  | sale1 | sale2 | sale3 | initiation | omission
  deriving DecidableEq
inductive Combination where
  | alternative | eitherOrBoth | both
  deriving DecidableEq
structure Limits where
  dollarLo : Nat
  dollarHi : Nat
  localLo : Nat
  localHi : Nat
  stateLo : Nat
  stateHi : Nat
  unclassifiedLo : Nat
  unclassifiedHi : Nat
  mode : Combination
  deriving DecidableEq
def limits : Band → Limits
  | .s12 => ⟨50,1000,0,0,0,0,0,6,.alternative⟩
  | .s12a => ⟨50,200,0,0,0,0,0,6,.alternative⟩
  | .s12b => ⟨0,100,0,0,0,0,0,0,.alternative⟩
  | .dA => ⟨500,5000,0,24,0,0,0,0,.eitherOrBoth⟩
  | .dB => ⟨100,1000,0,0,0,0,0,0,.alternative⟩
  | .dPlus => ⟨1000,10000,0,0,0,0,12,120,.eitherOrBoth⟩
  | .e => ⟨50,100,0,3,0,0,0,0,.eitherOrBoth⟩
  | .fb => ⟨0,5000,0,30,0,60,0,0,.eitherOrBoth⟩
  | .fc => ⟨0,10000,0,24,0,120,0,0,.eitherOrBoth⟩
  | .fd => ⟨0,10000,0,30,0,120,0,0,.eitherOrBoth⟩
  | .fe => ⟨0,20000,0,0,0,240,0,0,.eitherOrBoth⟩
  | .g => ⟨0,10000,0,30,0,60,0,0,.eitherOrBoth⟩
  | .fire => ⟨100,500,0,12,0,0,0,0,.alternative⟩
  | .report => ⟨100,500,0,12,0,0,0,0,.eitherOrBoth⟩
  | .threat => ⟨0,10000,0,30,0,240,0,0,.eitherOrBoth⟩
  | .disruption => ⟨1000,50000,6,30,36,240,0,0,.eitherOrBoth⟩
  | .contact => ⟨0,500,0,0,0,0,0,3,.eitherOrBoth⟩
  | .psap => ⟨0,1000,0,30,0,0,0,0,.alternative⟩
  | .psapRepeat => ⟨0,5000,0,30,0,120,0,0,.eitherOrBoth⟩
  | .odor => ⟨10,200,0,0,0,0,0,0,.alternative⟩
  | .sale1 => ⟨100,100,0,0,0,0,0,0,.alternative⟩
  | .sale2 => ⟨500,500,0,0,0,0,0,0,.alternative⟩
  | .sale3 => ⟨1000,1000,6,12,0,0,0,0,.both⟩
  | .initiation => ⟨0,3000,0,12,0,0,0,0,.eitherOrBoth⟩
  | .omission => ⟨0,1000,0,0,0,0,0,0,.alternative⟩

def roadBand : RoadTier → Band
  | .normalLoaded => .dA
  | .normalUnloaded => .dB
  | .higherLoaded | .higherUnloaded => .dPlus
def saleBand : SaleGrade → Band
  | .first => .sale1
  | .second => .sale2
  | .later => .sale3
def callBand (x : Emergency) := (emergency x).map fun prior =>
  if prior then Band.psapRepeat else Band.psap

def within (x lo hi : Nat) := x == 0 || decide (lo ≤ x ∧ x ≤ hi)
def available (b : Band) (fine municipal state unspec : Nat) :=
  let l := limits b
  let custody := municipal + state + unspec
  within fine l.dollarLo l.dollarHi && within municipal l.localLo l.localHi &&
  within state l.stateLo l.stateHi && within unspec l.unclassifiedLo l.unclassifiedHi &&
  (municipal == custody || state == custody || unspec == custody) &&
  (match l.mode with
    | .alternative => (fine == 0) != (custody == 0)
    | .eitherOrBoth => fine + custody != 0
    | .both => fine != 0 && custody != 0)
theorem noTwoTerms (b : Band) (f h p u : Nat) (hh : 0 < h) (hp : 0 < p) :
    available b f h p u = false := by
  have a : h ≠ h+p+u := by omega
  have c : p ≠ h+p+u := by omega
  simp [available,a,c,Nat.ne_of_gt hh]
theorem saleMandatory (f h p u : Nat) (ok : available .sale3 f h p u = true) :
    f = 1000 ∧ 6 ≤ h ∧ h ≤ 12 ∧ p = 0 ∧ u = 0 := by
  simp [available,limits,within] at ok
  omega
theorem alarmDifference : available .fire 100 6 0 0 = false ∧ available .report 100 6 0 0 = true := by decide
theorem separateLocalCaps : available .fc 0 25 0 0 = false ∧ available .fd 0 25 0 0 = true := by decide
theorem discretionaryCustody : available .disruption 1000 0 0 0 = true ∧
    available .disruption 0 0 35 0 = false ∧ available .disruption 0 6 0 0 = true := by decide
theorem ordinaryBFineOnly : available (roadBand .normalUnloaded) 100 0 0 0 = true ∧
    available (roadBand .normalUnloaded) 0 0 0 12 = false := by decide
theorem sharedEnhancement : roadBand .higherLoaded = roadBand .higherUnloaded := rfl
theorem psapRepeatDifference : available .psap 500 12 0 0 = false ∧
    available .psapRepeat 500 12 0 0 = true := by decide

def confiscateB (x : MinorCase) := publicB x || dischargeB x
def sendB (x : MinorCase) (conviction writtenAuthority : Bool) :=
  confiscateB x && conviction && writtenAuthority

theorem distinguishingSeizure :
    confiscateB {} = true ∧ sendB {} false true = false ∧ seizeD false = false := by decide

structure Loss where
  causal : Bool := true
  emergencyProvider : Bool := false
  coveredLoss : Bool := true
  dollars : Nat := 50

def hearingBase (is14B : Bool) (losses : List Loss) : Nat :=
  (losses.filter (fun l => l.causal && l.coveredLoss && (!is14B || l.emergencyProvider))).foldl
    (fun total l => total + l.dollars) 0

def sampleLosses : List Loss :=
  [{}, {causal := false, emergencyProvider := true}, {emergencyProvider := true}]
theorem distinctClaimants : hearingBase true sampleLosses = 50 ∧
    hearingBase false sampleLosses = 100 := by decide
structure Review where
  resources : Bool := true
  burden : Bool := true
  employment : Bool := true
  earningAbility : Bool := true
  livingCosts : Bool := true
  dependents : Bool := true
  specialFactors : Bool := true
  presentAndFutureMeans : Bool := true

def reviewMet (is14B assessingFine : Bool) (r : Review) :=
  r.resources && (!assessingFine || r.presentAndFutureMeans) &&
  (if is14B then r.employment && r.earningAbility && r.livingCosts && r.dependents && r.specialFactors
   else r.burden)
theorem fineReview (is14B : Bool) :
    reviewMet is14B true {presentAndFutureMeans := false} = false := by
  simp [reviewMet]
theorem additionalFactors : reviewMet true true {employment := false} = false ∧
    reviewMet false true {employment := false} = true := by decide

end MAOrder
#print axioms MAOrder.noTwoTerms
#print axioms MAOrder.saleMandatory
#print axioms MAOrder.alarmDifference
#print axioms MAOrder.separateLocalCaps
#print axioms MAOrder.discretionaryCustody
#print axioms MAOrder.ordinaryBFineOnly
#print axioms MAOrder.sharedEnhancement
#print axioms MAOrder.psapRepeatDifference
#print axioms MAOrder.distinguishingSeizure
#print axioms MAOrder.distinctClaimants
#print axioms MAOrder.fineReview
#print axioms MAOrder.additionalFactors
