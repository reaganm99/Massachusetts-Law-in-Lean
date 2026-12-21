import Std
namespace MACorr
inductive Loss where
  | lost | damaged | destroyed | other
  deriving DecidableEq
inductive Defendant where
  | state | department | employee | other
  deriving DecidableEq
inductive Reading where
  | independentLaw | noNewBasis | unresolved | outside
  deriving DecidableEq
def liability403 (stateInstitution coveredInmate bridgewaterCommitment : Bool) (loss : Loss)
    (party : Defendant) (establishedLiability : Option Bool) :=
  if !stateInstitution || !coveredInmate || bridgewaterCommitment || loss == .other || party == .other
  then Reading.outside
  else match establishedLiability with
    | none => .unresolved
    | some true => .independentLaw
    | some false => .noNewBasis
theorem notImmunity : liability403 true true false .lost .employee (some true) = .independentLaw ∧
    liability403 true true false .damaged .department (some false) = .noNewBasis ∧
    liability403 true true true .destroyed .state none = .outside ∧
    liability403 true true false .lost .employee none = .unresolved := by decide
inductive Regulation where
  | rh423 | phase424 | behavior431 | discipline430 | cadre453
  deriving DecidableEq
inductive Claim where
  | procedure | substance | privateAction
  deriving DecidableEq
def expressDisclaimer (r : Regulation) (claim : Claim) :=
  claim != .privateAction || r == .rh423 || r == .phase424 || r == .cadre453
def claimBasis (applies : Bool) (r : Regulation) (claim : Claim) (external : Option Bool) :=
  if !applies then Reading.outside
  else match external with
    | some true => .independentLaw
    | some false => if expressDisclaimer r claim then .noNewBasis else .unresolved
    | none => .unresolved
structure Population where
  restrictive : Bool := true
  disciplinary : Bool := false
  ddu : Bool := false
  disciplinaryDetention : Bool := false
  bridgewater : Bool := false
  oldColonyBridgewaterUnit : Bool := false
  civilMASAC : Bool := false
  treatmentCenter123A : Bool := false
  chapter123Patient : Bool := false
  departmentInmate : Bool := true
  otherMASAC : Bool := false
def nonDiscipline423 (p : Population) := p.restrictive && !p.disciplinary && !p.ddu &&
  !p.disciplinaryDetention && !p.bridgewater && !p.oldColonyBridgewaterUnit && !p.civilMASAC
def discipline430 (p : Population) := p.departmentInmate && !p.chapter123Patient &&
  !p.treatmentCenter123A && !p.civilMASAC && !p.otherMASAC
def treatment431 (p : Population) (employee : Bool) := p.treatmentCenter123A || employee
def phase424 (p : Population) (patientOrStaff : Bool) := p.bridgewater && patientOrStaff
theorem differentLanguage : claimBasis true .behavior431 .privateAction (some false) = .unresolved ∧
    claimBasis true .rh423 .privateAction (some false) = .noNewBasis ∧
    claimBasis true .phase424 .substance (some true) = .independentLaw := by decide
theorem dduRouting : nonDiscipline423 {ddu := true} = false ∧ discipline430 {ddu := true} = true ∧
    nonDiscipline423 {oldColonyBridgewaterUnit := true} = false ∧
    phase424 {bridgewater := true} true = true := by decide
theorem excludesResidents (p : Population) :
    discipline430 {p with treatmentCenter123A := true} = false := by simp [discipline430]
inductive PrintChoice where
  | literal | contextual | openIssue
  deriving DecidableEq
def directory421 (reading : PrintChoice) (title : Nat) : Option Bool :=
  if title != 103 && title != 130 then some false
  else match reading with
    | .literal => some (title == 130)
    | .contextual => some (title == 103)
    | .openIssue => none
def directory424 (is424Limit : Bool) := is424Limit
def waiver430 (is430Procedure names420_28or430_29 authority goodCause written : Bool) :=
  is430Procedure && !names420_28or430_29 && authority && goodCause && written
def waive431 (brcProcedure superintendentOrDesignee : Bool) := brcProcedure && superintendentOrDesignee
-- Directory classification alone does not erase, waive or suspend a timetable.
inductive Timing where
  | timely | late | waived | suspended
  deriving DecidableEq
def checkTime (elapsed allowed : Nat) (validWaiver suspension : Bool) :=
  if suspension then Timing.suspended else if validWaiver then .waived
  else if elapsed ≤ allowed then .timely else .late
def emergency421 (emergencyRequires commissionerOrders : Bool) := emergencyRequires && commissionerOrders
def emergency424 (commissionerDetermines commissionerOrders : Bool) := commissionerDetermines && commissionerOrders
def emergency430 (authorizedOfficerEmergencyOrder : Bool) (hours : Nat) (commissionerForGoodCause : Bool) :=
  authorizedOfficerEmergencyOrder && (hours ≤ 48 || commissionerForGoodCause)
theorem printed130 : directory421 .literal 103 = some false ∧ directory421 .contextual 103 = some true ∧
    directory421 .openIssue 103 = none ∧ directory421 .literal 130 = some true := by decide
theorem waiverContrast : waiver430 true false true true false = false ∧ waive431 true true = true ∧
    waiver430 true true true true true = false ∧ directory424 true = true ∧ checkTime 2 1 false false = .late := by decide
theorem emergencyThreshold : emergency430 true 48 false = true ∧ emergency430 true 49 false = false ∧
    emergency424 true false = false ∧ emergency421 false true = false := by decide

structure Awaiting where
  days : Nat := 16
  underInvestigation : Bool := false
  charged : Bool := false
  extensionGranted : Bool := false
  extraordinary : Bool := false
  noLongerThanNecessary : Bool := false
  hearingOrRelease : Bool := false
def baseDays (x : Awaiting) := if x.extensionGranted && (x.underInvestigation || x.charged) then 30 else 15
def excessive421 (x : Awaiting) := !x.hearingOrRelease && x.days > baseDays x &&
  !(x.extraordinary && x.noLongerThanNecessary)
def dsuCredit (x : Awaiting) := x.days - baseDays x
def reviews421 (x : Awaiting) := x.days / 15
def dsuGrounds (administrative substantialEvidence commissionerFinds threatSafety threatProperty
    threatOperations : Bool) :=
  administrative && substantialEvidence && commissionerFinds && (threatSafety || threatProperty || threatOperations)
def recommendationWindow (weekdaysExcludingHolidays : Nat) :=
  weekdaysExcludingHolidays ≥ 5 && weekdaysExcludingHolidays ≤ 10
theorem extensionCredit : excessive421 {} = true ∧ excessive421 {charged := true} = true ∧
    excessive421 {charged := true,extensionGranted := true} = false ∧
    excessive421 {extraordinary := true,noLongerThanNecessary := true} = false ∧
    dsuCredit {extraordinary := true,noLongerThanNecessary := true} = 1 := by decide
theorem reviewClock : reviews421 {days := 30,charged := true,extensionGranted := true} = 2 ∧
    recommendationWindow 4 = false ∧ recommendationWindow 5 = true ∧ recommendationWindow 11 = false := by decide
def phaseEligible (unsafeOrUnableAsFound emergencyInterventionRequired : Bool) :=
  unsafeOrUnableAsFound && !emergencyInterventionRequired
def interimPhaseOne (eligible outsideHours officerInCharge threatIfIgnored pendingEvaluation : Bool) :=
  eligible && outsideHours && officerInCharge && threatIfIgnored && pendingEvaluation
def phaseReview (businessDaysAfter : Nat) (authorizedReviewer : Bool) :=
  businessDaysAfter == 1 && authorizedReviewer
def stsDaily (contactByDirectorOrDesignee evaluated needsAddressed : Bool) :=
  contactByDirectorOrDesignee && evaluated && needsAddressed
def stsAssessment (days : Nat) (shorterInterval : Option Nat) (written includesRecommendation : Bool) :=
  days ≤ min 7 (shorterInterval.getD 7) && written && includesRecommendation
theorem clinicalTiming : interimPhaseOne true true true true true = true ∧
    phaseReview 2 true = false ∧ phaseReview 1 true = true ∧
    stsAssessment 7 none true true = true ∧ stsAssessment 7 (some 5) true true = false := by decide
end MACorr
#print axioms MACorr.notImmunity
#print axioms MACorr.differentLanguage
#print axioms MACorr.dduRouting
#print axioms MACorr.excludesResidents
#print axioms MACorr.printed130
#print axioms MACorr.waiverContrast
#print axioms MACorr.emergencyThreshold
#print axioms MACorr.extensionCredit
#print axioms MACorr.reviewClock
#print axioms MACorr.clinicalTiming
