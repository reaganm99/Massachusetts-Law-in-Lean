import Std
namespace MA.HousingRegs

def monthly916 (designated admissions releases : Bool) := designated && admissions && releases
theorem bothDirections : monthly916 true true false = false ∧ monthly916 true true true = true := by decide
def project917 (review approved launch : Nat) := decide (review < launch ∧ approved < launch)
theorem beforeLaunch : project917 1 3 3 = false ∧ project917 1 2 3 = true := by decide
def transfer918 (emergency accompanies : Bool) (later : Option Nat) :=
  accompanies || (emergency && later.any (· ≤ 24))
theorem delayedRecords : transfer918 true false (some 24) = true ∧
    transfer918 false false (some 1) = false ∧ transfer918 true false (some 25) = false := by decide
def area920 (clear total awakeMinutes : Nat) :=
  decide (35 ≤ clear ∧ (awakeMinutes ≤ 600 ∨ 70 ≤ total))
theorem roomFloor : area920 35 69 600 = true ∧ area920 35 69 601 = false ∧ area920 34 80 601 = false := by decide
def control924 (single group : Bool) := !(single || group)
theorem collective : control924 false true = false ∧ control924 false false = true := by decide
def protective926 (self others proper : Bool) (workdays : Nat) :=
  (self || others) && proper && decide (workdays ≤ 3)
theorem reviewAuthority : protective926 false true true 3 = true ∧
    protective926 false true false 1 = false ∧ protective926 true true true 4 = false := by decide
def meals928 (count gapMinutes : Nat) := decide (3 ≤ count ∧ gapMinutes ≤ 840)
theorem noOffset : meals928 4 841 = false ∧ meals928 3 840 = true ∧ meals928 2 780 = false := by decide
def exam932 (termDays : Nat) (recent qualifyingScreen extended : Bool) : Option Nat :=
  if termDays < 30 || recent then none else some (if qualifyingScreen && extended then 14 else 7)
theorem extension : exam932 30 false true false = some 7 ∧ exam932 30 false true true = some 14 ∧
    exam932 30 true true true = none ∧ exam932 29 false true true = none := by decide
def remedy934 (investigated resolved : Nat) (emergency priority : Bool) :=
  decide (investigated ≤ 15 ∧ resolved ≤ 15) && (!emergency || priority)
theorem priorityDuty : remedy934 10 15 true false = false ∧ remedy934 10 16 true true = false ∧
    remedy934 10 15 false false = true := by decide
def study936 (literacy ged nonNative english : Bool) := literacy && ged && (!nonNative || english)
theorem classes : study936 true true true false = false ∧ study936 true true false false = true := by decide
def property940 (inventory secure retained receipt : Bool) := inventory && secure && (!retained || receipt)
theorem receiptDue : property940 true true true false = false ∧ property940 true true true true = true := by decide
def appeal942 (decision appeal answer : Nat) :=
  decide (decision ≤ appeal ∧ appeal ≤ decision+5 ∧ appeal ≤ answer ∧ answer ≤ appeal+10)
theorem fifteenBound (d a r : Nat) (h : appeal942 d a r = true) : r ≤ d+15 := by
  simp [appeal942] at h; omega
def pending943 (safety security punitive necessary written : Bool) (hours : Nat) :=
  (safety || security) && !punitive && necessary && written && decide (hours ≤ 72)
theorem noPunishment : pending943 true true true true true 1 = false ∧
    pending943 false true false true true 72 = true ∧ pending943 true false false true true 73 = false := by decide
def work944 (pretrial unsentenced housekeeping : Bool) :=
  (pretrial || unsentenced) && !housekeeping
theorem noCompulsion : work944 false true false = true ∧ work944 true true true = false := by decide
def collection948 (sunday postalHoliday : Bool) (collections : Nat) :=
  !sunday && !postalHoliday && decide (collections = 0)
theorem missedCollection : collection948 true false 0 = false ∧ collection948 false true 0 = false ∧
    collection948 false false 0 = true := by decide
def visitor950 (refusal motive pattern offensive : Bool) :=
  (refusal, (refusal && motive) || pattern || offensive)
theorem suspensionSeparate : visitor950 true false false false = (true,false) ∧
    visitor950 true false true false = (true,true) := by decide
def furlough952 (used request : Nat) := decide (request ≤ 7 ∧ used + request ≤ 14)
theorem remaining (used request : Nat) (h : used ≤ 14) :
    furlough952 used request = true ↔ request ≤ min 7 (14-used) := by
  simp [furlough952]; omega
def power973 (newFacility essential full quarterly manufacturer : Bool) :=
  essential && (!newFacility || full) && (quarterly || manufacturer)
theorem backup : power973 true true false true false = false ∧
    power973 false true false false true = true ∧ power973 false true true false false = false := by decide
def haircut974 (reasonable : Bool) (cents : Nat) := reasonable && decide (cents ≤ 1000)
theorem capNotEnough : haircut974 false 900 = false ∧ haircut974 true 1000 = true ∧
    haircut974 true 1001 = false := by decide
def volunteer979 (certified licensed proof : Bool) := (certified || licensed) && proof
theorem professional : volunteer979 true false false = false ∧ volunteer979 false true true = true := by decide
end MA.HousingRegs
#print axioms MA.HousingRegs.bothDirections
#print axioms MA.HousingRegs.beforeLaunch
#print axioms MA.HousingRegs.delayedRecords
#print axioms MA.HousingRegs.roomFloor
#print axioms MA.HousingRegs.collective
#print axioms MA.HousingRegs.reviewAuthority
#print axioms MA.HousingRegs.noOffset
#print axioms MA.HousingRegs.extension
#print axioms MA.HousingRegs.priorityDuty
#print axioms MA.HousingRegs.classes
#print axioms MA.HousingRegs.receiptDue
#print axioms MA.HousingRegs.fifteenBound
#print axioms MA.HousingRegs.noPunishment
#print axioms MA.HousingRegs.noCompulsion
#print axioms MA.HousingRegs.missedCollection
#print axioms MA.HousingRegs.suspensionSeparate
#print axioms MA.HousingRegs.remaining
#print axioms MA.HousingRegs.backup
#print axioms MA.HousingRegs.capNotEnough
#print axioms MA.HousingRegs.professional
