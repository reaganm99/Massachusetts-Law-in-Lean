import Perjury
namespace MA.Testimony

inductive Body where
  | utilities | telecomCable | highways | bankingInsurance | environmentalProtection
  | wasteCleanupRegistration | revenueCommissioner | other
  deriving BEq
structure CorporationReport where
  corporateStatement : Bool
  knowingly : Bool
  materiallyFalse : Bool
  madeExecutedPublishedOrCaused : Bool
  filedOnlyOrCausedFiling : Bool
  legallyRequiredInMA : Bool
  requiredByOtherJurisdiction : Bool
  conductWithinMA : Bool
def shared (x : CorporationReport) := x.corporateStatement && x.knowingly && x.materiallyFalse
def except48 (x : CorporationReport) := shared x && x.legallyRequiredInMA &&
  (x.madeExecutedPublishedOrCaused || x.filedOnlyOrCausedFiling)
def except49 (x : CorporationReport) := shared x && x.requiredByOtherJurisdiction &&
  x.conductWithinMA && x.madeExecutedPublishedOrCaused

structure Agency where
  recipient : Body
  willfulFalseReport : Bool
  falseMaterialTestimonyBeforeBody : Bool
  oathRequiredOrAuthorized : Bool
  falseEntryOrMemoForReportingCompany : Bool
  deceitOfCoveredPersonOrBody : Bool
  harmOrDefraudCompany : Bool
  aidsOtherViolation : Bool
  sameMatter : CorporationReport
def agency6 (a : Agency) :=
  a.recipient != .other && !except48 a.sameMatter && !except49 a.sameMatter &&
  (a.willfulFalseReport ||
   (a.falseMaterialTestimonyBeforeBody && a.oathRequiredOrAuthorized) ||
   ((a.falseEntryOrMemoForReportingCompany || a.aidsOtherViolation) &&
     (a.deceitOfCoveredPersonOrBody || a.harmOrDefraudCompany)))

structure Employee where
  officerEmployeeStateLocalOrStatutoryAuthority : Bool
  officialDuties : Bool
  executesFilesPublishes : Bool
  writtenReportMinutesOrStatement : Bool
  knowsMaterialFalsehood : Bool
def public6A (x : Employee) :=
  x.officerEmployeeStateLocalOrStatutoryAuthority && x.officialDuties &&
  x.executesFilesPublishes && x.writtenReportMinutesOrStatement && x.knowsMaterialFalsehood

def process6B (server returnsProcessToCourt willful falseService falseKind : Bool) :=
  server && returnsProcessToCourt && willful && (falseService || falseKind)

structure Appointment where
  authorityOrOfficer31 : Bool
  directlyOrThroughDelegate : Bool
  eligibleList31 : Bool
  classifiedCivilService : Bool
  refusalAppointmentOrPromotionFromActor : Bool
  compels : Bool
  induces : Bool
  threatOrOtherCoercion : Bool
def office8B (a : Appointment) :=
  a.authorityOrOfficer31 && a.directlyOrThroughDelegate && a.eligibleList31 &&
  a.classifiedCivilService && a.refusalAppointmentOrPromotionFromActor &&
  (a.compels || (a.induces && a.threatOrOtherCoercion))

def testimonial9A (stateOrLocalLawEnforcementRegulatoryInvestigatory electiveOffice
    testimonialOrEquivalent ticketsSaleOfferPayment solicitsOrAcceptsContributions : Bool) :=
  stateOrLocalLawEnforcementRegulatoryInvestigatory && !electiveOffice &&
    testimonialOrEquivalent && (ticketsSaleOfferPayment || solicitsOrAcceptsContributions)

def juror13 (coveredDecisionMaker pendingCourtInquestOrChosenMatter
    corruptOrAttempt byGiftOfferOrPromise intentInfluence : Bool) :=
  coveredDecisionMaker && pendingCourtInquestOrChosenMatter && corruptOrAttempt &&
  byGiftOfferOrPromise && intentInfluence
def accepts14 (summonedAppointedOrQualifyingOfficial corrupt takesForDecision
    receivesFromParty relevantAssignment : Bool) :=
  summonedAppointedOrQualifyingOfficial && corrupt && (takesForDecision ||
    (receivesFromParty && relevantAssignment))
def picket13A (picketOrParade nearCourt nearCoveredBuildingOrResidence
    intentInterfereJustice intentInfluenceDuty : Bool) :=
  picketOrParade && (nearCourt || nearCoveredBuildingOrResidence) &&
  (intentInterfereJustice || intentInfluenceDuty)
def disruption13C (commonwealthCourt willfulDisruption causes activelyParticipates : Bool) :=
  commonwealthCourt && willfulDisruption && (causes || activelyParticipates)

def jury14A (employer deprivation becauseJuryAttendanceOrService : Bool) :=
  employer && deprivation && becauseJuryAttendanceOrService
structure Absence where
  employer : Bool
  crimeVictimWithAccusatoryInstrument : Bool
  subpoenaed : Bool
  notifiedBeforeDay : Bool
  actualCriminalWitnessAttendance : Bool
  absenceCausedByWitnessService : Bool
  actionCausedByAbsence : Bool
  dischargeOrPenalty : Bool
  threat : Bool
def first14B (x : Absence) := x.employer &&
  (x.crimeVictimWithAccusatoryInstrument || (x.subpoenaed && x.notifiedBeforeDay)) &&
  x.absenceCausedByWitnessService && x.actionCausedByAbsence && x.dischargeOrPenalty
def second14B (x : Absence) := x.employer && x.actualCriminalWitnessAttendance &&
  x.absenceCausedByWitnessService && x.actionCausedByAbsence && (x.dischargeOrPenalty || x.threat)
def witness14B (x : Absence) := first14B x || second14B x

def corp : CorporationReport := ⟨true,true,true,false,true,true,false,true⟩
def filing : Agency := ⟨.utilities,true,false,false,false,false,false,false,{corp with corporateStatement := false}⟩
def employee : Employee := ⟨true,true,true,true,true⟩
def post : Appointment := ⟨true,true,true,true,true,false,true,true⟩
def witness : Absence := ⟨true,false,false,false,true,true,true,false,true⟩

theorem filingOnly :
    let foreign := {corp with legallyRequiredInMA := false, requiredByOtherJurisdiction := true}
    except48 corp = true ∧ except49 foreign = false ∧
    except49 {foreign with madeExecutedPublishedOrCaused := true} = true := by decide
theorem carveout : agency6 filing = true ∧ agency6 {filing with sameMatter := corp} = false ∧
    agency6 {filing with recipient := .other} = false := by decide
theorem aidWithIntent :
    let x := {filing with willfulFalseReport := false, aidsOtherViolation := true}
    agency6 x = false ∧ agency6 {x with harmOrDefraudCompany := true} = true := by decide
theorem officeContext : public6A employee = true ∧ public6A {employee with officialDuties := false} = false ∧
    public6A {employee with knowsMaterialFalsehood := false} = false := by decide
theorem wrongKind : process6B true true true false true = true ∧
    process6B true false true false true = false := by decide
theorem appointmentLimits : office8B post = true ∧
    office8B {post with threatOrOtherCoercion := false} = false ∧
    office8B {post with eligibleList31 := false} = false := by decide
theorem electedException : testimonial9A true true true true false = false ∧
    testimonial9A true false true true false = true := by decide
theorem differentSides : juror13 true true true true true = true ∧
    accepts14 true true false false true = false ∧ accepts14 true true false true true = true := by decide
theorem noGuiltByLocation : picket13A true true false false false = false ∧
    picket13A true false true false true = true ∧ disruption13C true true false false = false := by decide
theorem employerDifferentRoutes : jury14A true true true = true ∧
    first14B witness = false ∧ second14B witness = true ∧ witness14B witness = true ∧
    witness14B {witness with actionCausedByAbsence := false} = false := by decide
theorem noUniversalNoticeGate (x : Absence) (h : second14B x = true) :
    witness14B {x with notifiedBeforeDay := false} = true := by
  unfold witness14B
  change (_ || second14B x) = true
  rw [h]
  simp

#print axioms MA.Testimony.filingOnly
#print axioms MA.Testimony.carveout
#print axioms MA.Testimony.aidWithIntent
#print axioms MA.Testimony.officeContext
#print axioms MA.Testimony.wrongKind
#print axioms MA.Testimony.appointmentLimits
#print axioms MA.Testimony.electedException
#print axioms MA.Testimony.differentSides
#print axioms MA.Testimony.noGuiltByLocation
#print axioms MA.Testimony.employerDifferentRoutes
#print axioms MA.Testimony.noUniversalNoticeGate
end MA.Testimony
