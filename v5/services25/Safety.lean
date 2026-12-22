import Std
namespace MA.Services25
-- 520 CMR: Three different appeal clocks. Each starts at its own statutory event.
def fineAppeal (warning written : Bool) (issued : Nat) :=
  !warning && written && decide (issued ≤ 120)
def vendorHearing (written : Bool) (received : Nat) := written && decide (received ≤ 10)
def elevatorReview (paid supported : Bool) (received : Nat) :=
  !paid && supported && decide (received ≤ 30)
def elevatorHearing (review deniedInPart : Bool) (fromDecision : Nat) :=
  review && deniedInPart && decide (fromDecision ≤ 30)
theorem clocks (n : Nat) :
    (fineAppeal false true n ∧ ¬ vendorHearing true n ∧ elevatorReview false true n)
      ↔ 10 < n ∧ n ≤ 30 := by simp [fineAppeal,vendorHearing,elevatorReview];omega
theorem secondClock : elevatorHearing (elevatorReview false true 30) true 30 ∧
    ¬ elevatorHearing (elevatorReview true true 1) true 1 ∧
    ¬ elevatorHearing (elevatorReview false true 10) false 0 ∧
    ¬ fineAppeal true true 5 := by decide
def carriage (fullTimeYears : Nat) (incident priorViolation sworn letters fee : Bool) :=
  (decide (2 ≤ fullTimeYears) && !incident && !priorViolation,sworn && letters && fee)
theorem applicationSurvives : carriage 2 false false true false true = (true,false) ∧
    carriage 4 false true true true true = (false,true) := by decide
def trench (emergency contracted making permitted : Bool) :=
  !emergency && (contracted || making) && !permitted
theorem contracting : trench false true false false ∧ ¬ trench true true true false ∧
    ¬ trench false true true true := by decide
def ride (oral posted impaired : Bool) := oral && posted && !impaired
theorem oralWarnings : ride true true false ∧ ¬ ride false true false ∧ ¬ ride true true true := by decide
def incident (serious reportable possibleMalfunction : Bool) (postmark : Nat) :=
  (serious, reportable && decide (4 < postmark), serious && possibleMalfunction)
theorem twoReports : incident true true true 4 = (true,false,true) ∧
    incident true true false 5 = (true,true,false) ∧
    incident false true true 5 = (false,true,false) := by decide

inductive Discharge where | honorable | general | uothc | other
def extension (d : Discharge) (days : Nat) :=
  match d with
  | .other => false
  | _ => decide (days ≤ 90)
theorem floorOnly : extension .uothc 90 ∧ extension .general 1 ∧ ¬ extension .other 1 ∧
    ¬ extension .honorable 91 := by decide
def apprentice (registered learning working direct master journey : Bool) :=
  registered && (learning || working) && direct && (master || journey)
theorem direct : apprentice true true false true false true ∧
    ¬ apprentice true true true false true true ∧ ¬ apprentice false false true true true false := by decide
def reference (original change nowAdopted : Bool) :=
  if change then nowAdopted else original
theorem superseded : ¬ reference true true false ∧ reference false true true ∧
    reference true false false := by decide
def assistance (fund award : Nat) (approved : Bool) := (decide (20*award ≤ fund),approved)
theorem fivePercent (n r : Nat) (h : r < 20) :
    assistance (20*n+r) n false = (true,false) ∧
    assistance (20*n+r) (n+1) true = (false,true) := by simp [assistance];omega

-- Interruption is in anniversary months. No presumption that the Committee grants a variation.
inductive ReturnPath where | short | medium | academy | modified
  deriving DecidableEq
def path (months : Nat) (shown authorized : Bool) : ReturnPath :=
  if months < 36 then .short else if months ≤ 60 then .medium else
    if shown && authorized then .modified else .academy
def ready (base extra core academy alternative : Bool) : ReturnPath → Bool
  | .short => base
  | .medium => base && extra && core
  | .academy => academy
  | .modified => alternative && core
theorem serviceBreak (n : Nat) :
    (ready true true false false true (path n true true) ↔ n < 36) := by
  by_cases h : n < 36
  · simp [path,h,ready]
  · by_cases k : n ≤ 60 <;> simp [path,h,k,ready]
theorem longReturn : path 60 true true = .medium ∧ path 61 true false = .academy ∧
    path 61 true true = .modified ∧ ¬ ready false false true false false .modified := by decide
def intervene (present observed excessive imminent _senior : Bool) :=
  present && observed && excessive && !imminent
theorem noRankException (p o e i : Bool) :
    intervene p o e i true = intervene p o e i false ∧
    (intervene true true true i true ↔ ¬ i) := by simp [intervene]

def psap (design implementation operation : Bool) :=
  design && implementation && operation
theorem stages : psap true true true ∧ ¬ psap true true false ∧ ¬ psap true false true := by decide
-- July 1, 2016: literal inclusive and replacement readings. Outputs cents per month.
def prepaid (inclusive : Bool) (date : Nat) : Option Nat :=
  if date < 20150701 then none else
  if date < 20160701 || (inclusive && date == 20160701) then some 125 else
  if date < 20190101 then some 100 else if date < 20290101 then some 150 else some 100
theorem boundaryDay (d : Nat) :
    prepaid true d ≠ prepaid false d ↔ d = 20160701 := by
  by_cases h : d = 20160701
  · subst d; decide
  · simp [prepaid,h]
theorem sunset : prepaid false 20281231 = some 150 ∧ prepaid false 20290101 = some 100 := by decide
def relocation (newSystem informed practicable : Bool) (business : Nat) :=
  informed && (if newSystem then practicable else decide (business ≤ 1))
theorem differentSystems : relocation false true false 1 ∧ ¬ relocation true true false 1 ∧
    ¬ relocation false true true 2 ∧ relocation true true true 2 := by decide
def dispatch (onSite certifiedExternal approvedSystem exigency : Bool) :=
  (onSite || certifiedExternal, approvedSystem || exigency)
theorem emergencyScope : dispatch false true false true = (true,true) ∧
    dispatch false false false true = (false,true) ∧ dispatch true false false false = (true,false) := by decide
end MA.Services25
#print axioms MA.Services25.clocks
#print axioms MA.Services25.secondClock
#print axioms MA.Services25.applicationSurvives
#print axioms MA.Services25.contracting
#print axioms MA.Services25.oralWarnings
#print axioms MA.Services25.twoReports
#print axioms MA.Services25.floorOnly
#print axioms MA.Services25.direct
#print axioms MA.Services25.superseded
#print axioms MA.Services25.fivePercent
#print axioms MA.Services25.serviceBreak
#print axioms MA.Services25.longReturn
#print axioms MA.Services25.noRankException
#print axioms MA.Services25.stages
#print axioms MA.Services25.boundaryDay
#print axioms MA.Services25.sunset
#print axioms MA.Services25.differentSystems
#print axioms MA.Services25.emergencyScope
