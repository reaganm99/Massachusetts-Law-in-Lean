import Std
namespace MACorr
-- The CMR 131.01 purpose and 131.02 statutory anchor do not approve a single request.
def mediaScope (employee institution : Bool) := employee || institution
def priorPolicy131 (department previous media inconsistent : Bool) :=
  department && previous && media && inconsistent
structure Request where
  media : Bool := true
  film : Bool := true
  recording : Bool := false
  writtenToPublicAffairs : Bool := true
  purpose : Bool := true
  duration : Bool := true
  activities : Bool := true
  intervieweeList : Bool := true
  equipmentMinimized : Bool := false
  evaluatedByCommunicationsOutreach : Bool := true
def covered131 (x : Request) := x.media && (x.film || x.recording)
def complete131 (x : Request) := covered131 x && x.writtenToPublicAffairs && x.purpose &&
  x.duration && x.activities && x.intervieweeList
def process131 (x : Request) := complete131 x && x.evaluatedByCommunicationsOutreach
structure Access where
  publicationOrBroadcast : Bool := true
  newsItem : Bool := true
  methodEquipment : Bool := true
  allNames : Bool := true
  practicable : Bool := true
  leadHours : Nat := 48
  listedFactorsConsidered : Bool := true
def access09 (x : Request) (a : Access) := x.writtenToPublicAffairs && a.publicationOrBroadcast &&
  a.newsItem && a.methodEquipment && a.allNames && (!a.practicable || a.leadHours ≥ 48) &&
  a.listedFactorsConsidered && x.evaluatedByCommunicationsOutreach
def reasonsDue09 (denied writtenRequest mediaOrInmate : Bool) := denied && writtenRequest && mediaOrInmate
def stayWithin11 (inmateInterviewPhotoOrVoice statusChecked federalOrOtherState officialWrittenToCommissioner : Bool) :=
  !inmateInterviewPhotoOrVoice || (statusChecked && (!federalOrOtherState || officialWrittenToCommissioner))
inductive Person where
  | staff | inmate | other
  deriving DecidableEq
structure Appearance where
  person : Person := .inmate
  identifiableImage : Bool := false
  identifiableAudio : Bool := true
  signed : Bool := false
def needsForm (x : Appearance) := x.person != .other && (x.identifiableImage || x.identifiableAudio)
def escort13 (assignedBySuperintendent accompanies : Bool) (appearances : List Appearance) :=
  assignedBySuperintendent && accompanies && appearances.all (fun x => !needsForm x || x.signed)
def terms13 (commissioner designee : Bool) := commissioner || designee
def preview13 (commissionerOrDesignee maker beforePublic : Bool) :=
  (commissionerOrDesignee || maker) && beforePublic
theorem equipmentOnlyEncouraged (x : Request) :
    process131 {x with equipmentMinimized := false} = process131 {x with equipmentMinimized := true} := rfl
theorem separateRequirements : process131 {} = true ∧
    access09 {} {leadHours := 47} = false ∧ access09 {} {practicable := false,leadHours := 47} = true ∧
    process131 {duration := false} = false := by decide
theorem voiceSufficient : escort13 true true [{person := .staff}] = false ∧
    escort13 true true [{identifiableAudio := false}] = true ∧
    escort13 true true [{signed := true},{person := .staff}] = false := by decide
theorem agreementsDistinct : terms13 false true = true ∧ preview13 false true true = true ∧
    preview13 true false false = false ∧ stayWithin11 true true true false = false := by decide
theorem notAllExistingPolicies : priorPolicy131 true true true false = false := by decide
-- 155.03, .06, .07, .10, .11, .12
inductive File where
  | sixPart | detainee | mittimus | other
  deriving DecidableEq
def folder (sentenced detainee : Bool) : Option File :=
  if sentenced == detainee then none else some (if sentenced then .sixPart else .detainee)
def accompanies (f : File) (withinDepartment : Bool) := withinDepartment && (f == .sixPart || f == .detainee)
def auditDue (f : File) (intake scheduled : Bool) :=
  (f == .sixPart || f == .mittimus) && (intake || scheduled)
def route156 (concernsOutdatedInmateRecords staff : Bool) := concernsOutdatedInmateRecords && staff
-- External policy 103 DOC 156, reviewed March 2024. This is a necessary gate only.
def gate156 (f : File) (scheduleMet permissionRequested writtenBoardPermission : Bool) : Option Bool :=
  if f == .sixPart || f == .mittimus then some (scheduleMet && permissionRequested && writtenBoardPermission)
  else none
-- c.66 §8 ordinary residual state paper only. Do not apply to specially preserved instruments.
def residual66 (yearsAfterLatestEntry : Nat) (specialRetention : Option Bool)
    (supervisorWritten : Bool) :=
  supervisorWritten && specialRetention.getD (decide (yearsAfterLatestEntry ≥ 7))
def recordsGate (f : File) (scheduleMet requested board residualPaper supervisorWritten : Bool) :=
  (gate156 f scheduleMet requested board).map (fun ok => ok && (!residualPaper || supervisorWritten))
theorem distinctFolders : folder false true = some .detainee ∧ accompanies .detainee true = true ∧
    auditDue .detainee true false = false ∧ auditDue .mittimus false true = true := by decide
theorem noAutomaticDestruction : gate156 .detainee true true true = none ∧
    gate156 .sixPart true true false = some false ∧
    recordsGate .mittimus true true true true false = some false := by decide
theorem sevenYearsNotUniversal : residual66 6 none true = false ∧ residual66 6 (some true) true = true ∧
    residual66 8 none false = false := by decide
end MACorr
#print axioms MACorr.equipmentOnlyEncouraged
#print axioms MACorr.separateRequirements
#print axioms MACorr.voiceSufficient
#print axioms MACorr.agreementsDistinct
#print axioms MACorr.notAllExistingPolicies
#print axioms MACorr.distinctFolders
#print axioms MACorr.noAutomaticDestruction
#print axioms MACorr.sevenYearsNotUniversal
