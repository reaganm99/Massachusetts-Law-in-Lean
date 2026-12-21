import Assembly
import Health
import Brookline
namespace MA.PublicOrder

-- Keep original unit: a nominal 12-month axis cannot determine elapsed custody.
inductive UnitTerm where
  | jailMonths (n : Nat)
  | calendarYears (n : Nat)
  | registerMonths (n : Nat)
  | fractionalYears (halves : Nat)
  deriving DecidableEq
def nominal : UnitTerm → Nat
  | .jailMonths n | .registerMonths n => n
  | .calendarYears n => 12*n
  | .fractionalYears n => 6*n
def elapsed (u : UnitTerm) (anniversaryDays : Option Nat) : Option Nat :=
  match u with
  | .jailMonths n => some (30*n)
  | .calendarYears _ | .registerMonths _ => anniversaryDays
  | .fractionalYears _ => none
-- Only January 1 to the next January 1, Gregorian calendar.
def leap (y : Nat) := decide (y % 400 = 0 ∨ (y % 4 = 0 ∧ y % 100 ≠ 0))
def janYear (y : Nat) := if leap y then 366 else 365
def firstHalf (y : Nat) := if leap y then 182 else 181

inductive Venue where | absent | state | house | jail | unspecified deriving DecidableEq
structure Sanction where
  venue : Venue
  units : Nat
  fine : Nat
def term (x : Sanction) (v : Venue) (u : UnitTerm) :=
  decide (x.venue = v ∧ 1 ≤ x.units ∧ x.units ≤ nominal u)
def amount (x : Sanction) (lo hi : Nat) := decide (lo ≤ x.fine ∧ x.fine ≤ hi)
def fineOnly (x : Sanction) (lo hi : Nat) :=
  decide (x.venue = .absent) && x.units == 0 && amount x lo hi
def alternatives (x : Sanction) (custody : Bool) (lo hi : Nat) (joint : Bool) :=
  fineOnly x lo hi || (custody && (x.fine == 0 || (joint && amount x lo hi)))
def mixed7 (x : Sanction) (eligible279s11 discretion : Bool) :=
  (term x .state (.calendarYears 5) && x.fine == 0) ||
  (term x .jail (.calendarYears 2) && amount x 1 1000) ||
  (eligible279s11 && discretion && (fineOnly x 1 1000 ||
    (term x .jail (.calendarYears 2) && x.fine == 0)))
def penalty (n : Nat) (x : Sanction) :=
  match n with
  | 1922 => alternatives x (term x .unspecified (.calendarYears 1)) 100 500 true
  | 1923 => mixed7 x false false
  | 1999 => term x .state (.calendarYears 3) && x.fine == 0
  | 2000 => alternatives x (term x .state (.calendarYears 5) ||
      term x .house (.fractionalYears 5) || term x .jail (.fractionalYears 5)) 1 5000 true
  | 2001 => alternatives x (term x .unspecified (.jailMonths 2)) 1 50 false
  | 2002 => term x .state (.calendarYears 5) && x.fine == 0
  | 2003 => alternatives x (term x .unspecified (.jailMonths 2)) 1 100 false
  | 2004 => alternatives x (term x .unspecified (.jailMonths 1)) 1 50 false
  | 2005 | 2006 => alternatives x (term x .unspecified (.jailMonths 6)) 1 200 true
  | _ => false

def positive : List (Nat × Bool × Sanction) :=
  [(1922,refusal2 group call refusal,⟨.unspecified,12,100⟩),
   (1923,property7 dmg,⟨.jail,24,1000⟩),
   (1999,section1 true true false true,⟨.state,36,0⟩),
   (2000,section4 goods,⟨.house,30,5000⟩),
   (2001,section5 patient,⟨.unspecified,2,0⟩),
   (2002,section8A true true true false true,⟨.state,60,0⟩),
   (2003,town9 false {exampleFeed with source := .town},⟨.unspecified,2,0⟩),
   (2004,city9 exampleFeed,⟨.unspecified,1,0⟩),
   (2005,section18 conduct,⟨.unspecified,6,200⟩),
   (2006,defects19 registry,⟨.unspecified,6,200⟩)]

theorem nominalCollision : nominal (.calendarYears 1) = nominal (.jailMonths 12) ∧
    elapsed (.jailMonths 12) none = some 360 ∧
    elapsed (.calendarYears 1) (some (janYear 2024)) = some 366 ∧
    elapsed (.calendarYears 1) (some (janYear 2025)) = some 365 := by decide
theorem janGap (y : Nat) : janYear y - 360 = (if leap y then 6 else 5) := by
  unfold janYear
  split <;> rfl
theorem calendarOnly : elapsed (.fractionalYears 5) (some 900) = none ∧
    elapsed (.calendarYears 2) none = none ∧ elapsed (.registerMonths 6) none = none := by decide
theorem registryContrast :
    elapsed (.jailMonths 6) none = some 180 ∧ firstHalf 2024 = 182 ∧ firstHalf 2025 = 181 ∧
    missingRegister 0 180 (firstHalf 2024) false = some true := by decide
theorem century : leap 1900 = false ∧ leap 2000 = true ∧ leap 2100 = false := by decide
theorem rangeCheck : positive.map Prod.fst = [1922,1923,1999,2000,2001,2002,2003,2004,2005,2006] := by decide
theorem allTests : positive.all (fun (i,a,s) => a && penalty i s) = true := by decide
theorem overMaximum : positive.all (fun (i,_,s) => !penalty i {s with units := s.units+1}) = true := by decide
theorem floor : penalty 1922 ⟨.absent,0,99⟩ = false ∧
    penalty 1922 ⟨.unspecified,12,0⟩ = true ∧ penalty 1922 ⟨.absent,0,100⟩ = true := by decide
theorem differentLocalOptions : mixed7 ⟨.jail,12,0⟩ false false = false ∧
    mixed7 ⟨.jail,12,0⟩ true true = true ∧ mixed7 ⟨.jail,12,0⟩ true false = false := by decide
theorem cityNotTownCaps : overlap9 exampleFeed = true ∧
    penalty 2003 ⟨.unspecified,2,0⟩ = true ∧ penalty 2004 ⟨.unspecified,2,0⟩ = false ∧
    penalty 2003 ⟨.absent,0,51⟩ = true ∧ penalty 2004 ⟨.absent,0,51⟩ = false := by decide
theorem noAutomaticCombination : penalty 2003 ⟨.unspecified,1,1⟩ = false ∧
    penalty 2004 ⟨.unspecified,1,1⟩ = false ∧ penalty 2001 ⟨.unspecified,1,1⟩ = false := by decide

#print axioms MA.PublicOrder.nominalCollision
#print axioms MA.PublicOrder.janGap
#print axioms MA.PublicOrder.calendarOnly
#print axioms MA.PublicOrder.registryContrast
#print axioms MA.PublicOrder.century
#print axioms MA.PublicOrder.rangeCheck
#print axioms MA.PublicOrder.allTests
#print axioms MA.PublicOrder.overMaximum
#print axioms MA.PublicOrder.floor
#print axioms MA.PublicOrder.differentLocalOptions
#print axioms MA.PublicOrder.cityNotTownCaps
#print axioms MA.PublicOrder.noAutomaticCombination
end MA.PublicOrder
