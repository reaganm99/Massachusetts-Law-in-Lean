import Scope
namespace MACorr
structure Stay where
  inmate : Population := {ddu := true,disciplinary := true}
  dduDays : Nat := 31
  restrictiveDays : Nat := 31
  mandatoryRemaining : Option Nat := some 180
  paroleRemaining : Option Nat := none
  anticipatedRemaining : Option Nat := some 120
  authorizedDuration : Nat := 6
  substantialImmediateThreat : Bool := false
def inDDU (x : Stay) := discipline430 x.inmate && x.inmate.ddu
def programs32 (x : Stay) := inDDU x && x.dduDays > 30
def programs39E (x : Stay) := x.inmate.restrictive && x.restrictiveDays > 60
def parityDue (x : Stay) (participated : Bool) := (programs32 x || programs39E x) && participated
def programCheck (x : Stay) (maxVocational maxEducational maxRehab participated sameRate : Bool) :=
  !(programs32 x || programs39E x) ||
    (maxVocational && maxEducational && maxRehab && (!participated || sameRate))
def fewer180 (x : Stay) :=
  x.mandatoryRemaining.any (fun d => d < 180) || x.paroleRemaining.any (fun d => d < 180)
def reentry32 (x : Stay) := inDDU x && fewer180 x
def reentry39F (x : Stay) := x.inmate.restrictive && fewer180 x
def barred39F (x : Stay) : Option Bool :=
  if !x.inmate.restrictive || x.authorizedDuration ≤ 5 || x.substantialImmediateThreat then some false
  else x.anticipatedRemaining.map (fun n => decide (n < 120))
structure Services where
  offered : Bool := true
  groupResocialization : Bool := true
  regularMentalCounseling : Bool := true
  housing : Bool := true
  stateBenefits : Bool := true
  federalBenefits : Bool := true
  employment : Bool := true
  relationshipRebuilding : Bool := true
  parentingCourse : Bool := false
def completeOffer (s : Services) := s.offered && s.groupResocialization && s.regularMentalCounseling &&
  s.housing && s.stateBenefits && s.federalBenefits && s.employment && s.relationshipRebuilding
theorem earlierProgram : programs32 {} = true ∧ programs39E {} = false ∧
    programs32 {dduDays := 30} = false ∧ programs39E {restrictiveDays := 60} = false ∧
    programs39E {restrictiveDays := 61} = true := by decide
theorem parityTriggered : programCheck {} true true true false false = true ∧
    programCheck {} true true true true false = false := by decide
theorem independentOfDuration : reentry32 {dduDays := 1,paroleRemaining := some 179} = true ∧
    reentry32 {} = false ∧ completeOffer {} = true ∧ completeOffer {federalBenefits := false} = false := by decide
theorem notwithstanding : barred39F {anticipatedRemaining := some 119} = some true ∧
    barred39F {anticipatedRemaining := some 119,authorizedDuration := 5} = some false ∧
    reentry39F {anticipatedRemaining := some 119,mandatoryRemaining := some 119,authorizedDuration := 5} = true := by decide
theorem parentCourseOptional (x : Services) :
    completeOffer {x with parentingCourse := true} = completeOffer x := rfl

structure Discipline where
  daysPerOffense : List Nat := []
  disciplinary : Bool := true
  unitSecurityConflict : Bool := false
def perOffense39 (stateFacility : Bool) (x : Discipline) :=
  x.daysPerOffense.isEmpty || (x.disciplinary && x.daysPerOffense.all (fun n => n ≤ if stateFacility then 15 else 10))
def visit33 (x : Discipline) := perOffense39 true x
def canteen33 (x : Discipline) := x.unitSecurityConflict || perOffense39 true x
-- One type of sanction at a time. Actual days served, with concurrency already resolved.
def total26 (restrictive : Bool) (totalDays : Nat) := !restrictive || totalDays ≤ 15
def singleDevice26 (losesRadio losesTV retainsOther within25 : Bool) :=
  (losesRadio != losesTV) && retainsOther && within25
def simultaneousTest (x : Stay) (v : Discipline) (served : Nat) :=
  visit33 v && total26 x.inmate.restrictive served
theorem differentCaps : perOffense39 false {daysPerOffense := [11]} = false ∧
    visit33 {daysPerOffense := [11]} = true ∧ visit33 {daysPerOffense := [9,7]} = true ∧
    simultaneousTest {} {daysPerOffense := [9,7]} 16 = false ∧
    simultaneousTest {} {daysPerOffense := [9,7]} 9 = true := by decide
theorem securityNotVisit : canteen33 {daysPerOffense := [16],unitSecurityConflict := true} = true ∧
    visit33 {daysPerOffense := [16],unitSecurityConflict := true} = false ∧
    singleDevice26 true true false true = false := by decide

structure Conditions where
  mealStandards : Bool := true
  showerShaveDays : Nat := 3
  clothingExchange : Bool := true
  beddingLinen : Bool := true
  laundryBarberHair : Bool := true
  letterParity : Bool := true
  legalReferencesMaterials : Bool := true
  authorizedAccessOrPermittedDiminution : Bool := true
  readingWriting : Bool := true
  libraryBorrow : Bool := true
  clinicalContraindication : Bool := false
  radio : Bool := true
  tv : Bool := false
  periodicMentalPsychUnderDMH : Bool := true
  indicatedTreatmentUnderDMH : Bool := true
  canteenAndPropertyOrAllowedLimit : Bool := true
  exerciseMinutesByDay : List Nat := [60,60,60,60,60,0,0]
  safetyDictatesOtherwise : Bool := false
  doc650AdditionalMet : Bool := true
  phoneUnder482WithPermittedLimits : Bool := true
  disabilityParity : Bool := true
  disabilitySecurityConflict : Bool := false
def exercise (c : Conditions) :=
  (c.safetyDictatesOtherwise || (c.exerciseMinutesByDay.length == 7 &&
    (c.exerciseMinutesByDay.filter (fun n => n ≥ 60)).length ≥ 5)) && c.doc650AdditionalMet
def special33 (superintendent securityPurpose imminentDestruction imminentInjury : Bool) :=
  superintendent && securityPurpose && (imminentDestruction || imminentInjury)
def conditions33 (x : Stay) (c : Conditions) (validScrubsSubstitution : Bool) : Option Bool :=
  if !inDDU x then none else
  some (c.mealStandards && c.showerShaveDays ≥ 3 && (c.clothingExchange || validScrubsSubstitution) &&
    c.beddingLinen && c.laundryBarberHair && c.letterParity && c.legalReferencesMaterials &&
    c.authorizedAccessOrPermittedDiminution && (c.clinicalContraindication || (c.readingWriting && c.libraryBorrow)) &&
    (x.dduDays ≤ 30 || c.radio || c.tv) && c.periodicMentalPsychUnderDMH &&
    c.indicatedTreatmentUnderDMH && c.canteenAndPropertyOrAllowedLimit && exercise c &&
    c.phoneUnder482WithPermittedLimits && (c.disabilityParity || c.disabilitySecurityConflict))
def assess33 (authorized whetherAndExtent allPertinentConsidered : Bool) (_extraGranted : Bool) :=
  authorized && whetherAndExtent && allPertinentConsidered
theorem daysNotHours : exercise {exerciseMinutesByDay := [300,0,0,0,0,0,0]} = false ∧
    exercise {safetyDictatesOtherwise := true,doc650AdditionalMet := false} = false ∧
    assess33 true true true false = true := by decide
theorem basicConditions : conditions33 {} {} false = some true ∧
    conditions33 {} {radio := false} false = some false ∧
    conditions33 {dduDays := 30} {radio := false} false = some true ∧
    conditions33 {} {showerShaveDays := 2} false = some false := by decide
theorem narrowException : conditions33 {} {clothingExchange := false} (special33 true true false true) = some true ∧
    conditions33 {} {letterParity := false} true = some false := by decide

structure Screening where
  professionalBefore : Bool := true
  medicalPriorOrImmediateDocumented : Bool := true
  medicallyContraindicated : Bool := false
  seriousOrClinical : Bool := true
  writtenAuthorized : Bool := true
  hoursFromFinding : Nat := 72
  reasons : Bool := true
  noSecureTreatment : Bool := true
  noAdjustment : Bool := true
  effortsAndStatus : Bool := true
  resolutionTime : Bool := true
  exigentStatement : Bool := false
def cert39A (s : Screening) := s.writtenAuthorized && s.hoursFromFinding ≤ 72 &&
  s.reasons && s.noSecureTreatment && s.effortsAndStatus && s.resolutionTime
def dduScreen (s : Screening) := s.professionalBefore && s.medicalPriorOrImmediateDocumented &&
  !s.medicallyContraindicated
def cert31strict (s : Screening) := cert39A s && s.noAdjustment
def reviewHours39B (mental protective : Bool) := if mental || protective then some 72 else none
def reviewDDU (days : Nat) := days ≥ 180 && (days - 180) % 90 == 0
def goalsDue (expectedDays : Nat) := decide (expectedDays > 60)
theorem exigencyAlone : cert39A {exigentStatement := true,resolutionTime := false} = false ∧
    cert39A {hoursFromFinding := 73} = false ∧ cert39A {noAdjustment := false} = true ∧
    cert31strict {noAdjustment := false} = false := by decide
theorem clocks : reviewDDU 179 = false ∧ reviewDDU 180 = true ∧ reviewDDU 270 = true ∧
    reviewHours39B true false = some 72 ∧ goalsDue 60 = false := by decide
end MACorr
#print axioms MACorr.earlierProgram
#print axioms MACorr.parityTriggered
#print axioms MACorr.independentOfDuration
#print axioms MACorr.notwithstanding
#print axioms MACorr.parentCourseOptional
#print axioms MACorr.differentCaps
#print axioms MACorr.securityNotVisit
#print axioms MACorr.daysNotHours
#print axioms MACorr.basicConditions
#print axioms MACorr.narrowException
#print axioms MACorr.exigencyAlone
#print axioms MACorr.clocks
