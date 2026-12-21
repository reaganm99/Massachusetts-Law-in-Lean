import Predicate
import Relations
import TimeBars
namespace MAStatus

inductive Duration where
  | absent | months (n : Nat) | years (n : Nat) | twoAndHalf | life | noStatedCap
  deriving DecidableEq
open Duration
def days : Duration → Option Nat
  | .months n => some (30*n)
  | _ => none
theorem differentUnits : days (months 3) = some 90 ∧ days (months 6) = some 180 ∧
    days (years 1) = none ∧ days twoAndHalf = none := by decide
theorem notYear : days (months 12) = some 360 ∧ months 12 ≠ years 1 := by decide
theorem differentHalf : twoAndHalf ≠ months 30 := by decide

inductive VenueType where
  | unspecified | jail | correction | jailOrCorrection | unavailable
  deriving DecidableEq
inductive Mode where
  | alternative | mandatoryPair | localPair | pairAllowed | custodyOnly | fineOnly
  deriving DecidableEq
structure Range where
  lowerLocal : Duration
  upperLocal : Duration
  lowerState : Duration
  upperState : Duration
  venue : VenueType
  fineLow : Nat
  fineHigh : Nat
  mode : Mode
  deriving DecidableEq

-- Section text first.  Applied bounds for §7 are below, not the nominal 5/5.
def bounds : Charge → Range
  | .s1 => ⟨absent,years 1,absent,absent,.unspecified,0,1000,.pairAllowed⟩
  | .s2 => ⟨absent,years 1,absent,years 3,.jail,0,1000,.localPair⟩
  | .s3 => ⟨absent,absent,years 10,life,.unavailable,0,0,.custodyOnly⟩
  | .s4 => ⟨absent,twoAndHalf,absent,years 3,.jailOrCorrection,0,1000,.pairAllowed⟩
  | .s4a => ⟨absent,absent,years 3,years 5,.unavailable,5000,5000,.mandatoryPair⟩
  | .s4b => ⟨absent,absent,years 5,noStatedCap,.unavailable,5000,5000,.mandatoryPair⟩
  | .s6 | .s7 => ⟨absent,absent,years 5,years 5,.unavailable,5000,5000,.mandatoryPair⟩
  | .s8 => ⟨absent,twoAndHalf,absent,absent,.correction,1000,5000,.pairAllowed⟩
  | .s12 => ⟨months 3,years 2,absent,absent,.unspecified,100,500,.alternative⟩
  | .s13 => ⟨years 1,twoAndHalf,absent,years 5,.correction,100,500,.alternative⟩
  | .s15 => ⟨absent,twoAndHalf,absent,years 5,.jail,0,500,.alternative⟩
  | .s16 => ⟨absent,years 2,absent,years 3,.jail,0,300,.alternative⟩
  | .s17 => ⟨absent,twoAndHalf,absent,years 20,.correction,0,0,.custodyOnly⟩
  | .s22 => ⟨absent,years 1,absent,absent,.unspecified,0,100,.alternative⟩
  | .s24 => ⟨absent,years 2,absent,absent,.unspecified,0,0,.custodyOnly⟩
  | .s25 => ⟨absent,months 6,absent,absent,.unspecified,50,500,.pairAllowed⟩
  | .s26 => ⟨absent,years 1,absent,absent,.unspecified,25,500,.pairAllowed⟩
def agencyFine : Range := ⟨absent,absent,absent,absent,.unavailable,50,200,.fineOnly⟩

def historicalGrid : Former → Duration × Duration × Duration
  | .adultery => (years 2,absent,years 3)
  | .fornication => (months 3,absent,absent)
  | .fatal19 => (absent,years 5,years 20)
  | .nonfatal19 => (absent,absent,years 7)
  | .notice20 => (twoAndHalf,absent,years 3)
  | .article21 => (twoAndHalf,absent,years 5)

inductive Place where
  | neither | lower | state
  deriving DecidableEq
def combination (r : Range) (p : Place) (fine : Nat) :=
  let possible := match p with
    | .neither => true
    | .lower => r.upperLocal != absent
    | .state => r.upperState != absent
  let custody := p != .neither
  let money := fine != 0
  possible && (!money || decide (r.fineLow ≤ fine ∧ fine ≤ r.fineHigh)) &&
    match r.mode with
    | .alternative => money != custody
    | .mandatoryPair => money && custody
    | .localPair => (money || custody) && !(money && p == .state)
    | .pairAllowed => money || custody
    | .custodyOnly => custody && !money
    | .fineOnly => money && !custody

theorem jailCombination : combination (bounds .s2) .lower 500 = true ∧
    combination (bounds .s2) .state 500 = false ∧ combination (bounds .s4) .state 500 = true := by decide
theorem minimumFine8 : combination (bounds .s8) .neither 999 = false ∧
    combination (bounds .s8) .lower 0 = true := by decide
theorem separateAgency : combination agencyFine .neither 50 = true ∧
    combination (bounds .s12) .neither 50 = false := by decide
theorem noFine17 : combination (bounds .s17) .state 1 = false := by decide

def term3 : Duration → Bool
  | .years n => decide (10 ≤ n)
  | .life => true
  | _ => false
theorem finiteOrLife : term3 (years 9) = false ∧ term3 (years 10) = true ∧ term3 life = true := by decide

def floorYears : Charge → Nat
  | .s4a => 3
  | .s4b => 5
  | .s6 | .s7 => 2
  | _ => 0
def serviceBar (c : Charge) (yearsServed : Nat) := decide (yearsServed < floorYears c)
def noCwofOrFile (c : Charge) := floorYears c != 0
def selectedProhibitions (c : Charge) (served : Nat) (suspension cwof filed seeksEarlyBenefit : Bool) :=
  (noCwofOrFile c && (suspension || cwof || filed)) || (serviceBar c served && seeksEarlyBenefit)
theorem restrictionAfterFloor : serviceBar .s7 2 = false ∧
    selectedProhibitions .s7 2 false true false false = true := by decide
theorem differentMinimum : serviceBar .s4a 3 = false ∧ serviceBar .s4b 3 = true := by decide
theorem additionalFine : combination (bounds .s4a) .state 0 = false ∧
    combination (bounds .s4b) .state 5000 = true := by decide

def lightfootBounds : Range :=
  {bounds .s7 with lowerState := years 2, lowerLocal := years 2, upperLocal := twoAndHalf, venue := .correction}
-- Half-years stand for exact multiples of half a year, not 6-month units.
def lightfoot7 (district : Bool) (p : Place) (minHalfYears maxHalfYears fine : Nat) :=
  combination lightfootBounds p fine &&
  match p with
  | .neither => false
  | .lower => decide (minHalfYears = maxHalfYears ∧ 4 ≤ maxHalfYears ∧ maxHalfYears ≤ 5)
  | .state => !district && decide (4 ≤ minHalfYears ∧ minHalfYears < maxHalfYears ∧ maxHalfYears ≤ 10)
theorem contraryGrid : lightfoot7 false .state 6 8 5000 = true ∧
    (bounds .s7).lowerState = years 5 := by decide
theorem districtDifference : lightfoot7 true .lower 4 4 5000 = true ∧
    lightfoot7 true .state 6 8 5000 = false := by decide
theorem stateBounds (d : Bool) (a b f : Nat) (h : lightfoot7 d .state a b f = true) :
    d = false ∧ 4 ≤ a ∧ a < b ∧ b ≤ 10 := by
  simp [lightfoot7] at h
  exact h.2
end MAStatus
#print axioms MAStatus.differentUnits
#print axioms MAStatus.notYear
#print axioms MAStatus.differentHalf
#print axioms MAStatus.jailCombination
#print axioms MAStatus.minimumFine8
#print axioms MAStatus.separateAgency
#print axioms MAStatus.noFine17
#print axioms MAStatus.finiteOrLife
#print axioms MAStatus.restrictionAfterFloor
#print axioms MAStatus.differentMinimum
#print axioms MAStatus.additionalFine
#print axioms MAStatus.contraryGrid
#print axioms MAStatus.districtDifference
#print axioms MAStatus.stateBounds
