import Representation
namespace MAEth

structure Participation where
  level : Level
  employee : Bool
  personalSubstantial : Bool
  particularMatter : Bool
  knowledge : Bool
  selfOrFamily : Bool
  partner : Bool
  businessServed : Bool
  employmentNegotiationsOrArrangement : Bool
  appointingFullyAdvised : Bool
  commissionFullyAdvised : Bool
  writtenClearanceBeforeParticipation : Bool
  electedDemandDepositWithPriorClerkFiling : Bool
  generalPolicySharedBroadly : Bool

def writtenClearance (x : Participation) := x.appointingFullyAdvised &&
  x.writtenClearanceBeforeParticipation && (x.level == .municipal || x.commissionFullyAdvised)
def participationException (x : Participation) := writtenClearance x ||
  (x.level == .municipal && (x.electedDemandDepositWithPriorClerkFiling ||
    (x.generalPolicySharedBroadly && x.selfOrFamily && !x.partner && !x.businessServed &&
    !x.employmentNegotiationsOrArrangement)))
def interest (x : Participation) := x.employee && x.personalSubstantial && x.particularMatter &&
  x.knowledge && (x.selfOrFamily || x.partner || x.businessServed ||
    x.employmentNegotiationsOrArrangement) && !participationException x
def disclosureDue (x : Participation) (dutiesRequire : Bool) :=
  x.level != .municipal && x.employee && dutiesRequire && x.particularMatter &&
  (x.selfOrFamily || x.partner || x.businessServed || x.employmentNegotiationsOrArrangement)
def recordRetentionYears (l : Level) : Option Nat :=
  if l == .municipal then none else some 6

-- One contract and one employee. Stock is represented in basis points.
structure Contract where
  level : Level
  employee : Bool := true
  correctAgencyAndParty : Bool := true
  hasDirectOrIndirectInterest : Bool := true
  knowledgeOrReason : Bool := true
  onlyCorporateStock : Bool := false
  stockBP : Nat := 0
  familyAggregateBP : Nat := 0
  goodFaith : Bool := false
  disclosedDays : Option Nat := none
  disposedDays : Option Nat := none
  independentOfActivities : Bool := false
  employedByAgencyOrRegulator : Bool := false
  competitiveBid : Bool := false
  publicNoticeWhenApplicable : Bool := false
  fullFamilyStatementProperOffice : Bool := false
  legislator : Bool := false
  outsideLegislature : Bool := false
  special : Bool := false
  properBodyExemption : Bool := false
  personalServices : Bool := false
  outsideNormalHours : Bool := false
  outsideRegularDuties : Bool := false
  annualCompensatedHours : Nat := 0
  noAvailableEmployeeCertifiedAndFiled : Bool := false
  additionalSpecificException : Option Bool := some false

def cure (x : Contract) := x.goodFaith &&
  x.disclosedDays.any (fun d => decide (d ≤ 30)) && x.disposedDays.any (fun d => decide (d ≤ 30))
def stock (x : Contract) := x.onlyCorporateStock && decide (x.stockBP < 100)
def servicesGate (x : Contract) := !x.personalServices ||
  (x.outsideNormalHours && x.outsideRegularDuties && decide (x.annualCompensatedHours ≤ 500) &&
    x.noAvailableEmployeeCertifiedAndFiled && (x.level != .municipal || x.properBodyExemption))
def ordinaryBid (x : Contract) :=
  if x.level == .county then x.independentOfActivities && x.competitiveBid &&
    decide (x.familyAggregateBP < 1000)
  else (x.level != .state || !x.legislator) && x.independentOfActivities &&
    !x.employedByAgencyOrRegulator && (x.competitiveBid || x.publicNoticeWhenApplicable) &&
    x.fullFamilyStatementProperOffice && servicesGate x
def legislativeBid (x : Contract) := x.level == .state && x.legislator && x.outsideLegislature &&
  decide (x.familyAggregateBP < 1000) && x.competitiveBid && x.fullFamilyStatementProperOffice
def specialContract (x : Contract) := x.special && x.fullFamilyStatementProperOffice &&
  if x.level == .county then x.independentOfActivities && x.properBodyExemption
  else x.independentOfActivities || x.properBodyExemption
def contractViolation (x : Contract) : Option Bool :=
  if x.employee && x.correctAgencyAndParty && x.hasDirectOrIndirectInterest && x.knowledgeOrReason &&
     !(cure x || stock x || ordinaryBid x || legislativeBid x || specialContract x)
  then x.additionalSpecificException.map (!·) else some false

-- Additional §7 and §20 exceptions, evaluated separately and supplied to the contract gate.
structure StateExtras where
  scheduledAssistanceChosenByRecipient : Bool := false
  partTimePublicTeaching : Bool := false
  partTimeContinuousCoveredFacility : Bool := false
  noFinancialManagement : Bool := false
  maxMinutesOnOverlappingPaidDay : Nat := 0
  rateWithinSchedule : Bool := false
  criticalNeedCertifiedFiled : Bool := false
  portAuthorityProgramNoResponsibility : Bool := false
def extra7 (x : StateExtras) :=
  x.scheduledAssistanceChosenByRecipient || x.portAuthorityProgramNoResponsibility ||
  (x.noFinancialManagement && (x.partTimePublicTeaching ||
    (x.partTimeContinuousCoveredFacility && decide (x.maxMinutesOnOverlappingPaidDay ≤ 240) &&
      x.rateWithinSchedule && x.criticalNeedCertifiedFiled)))

structure TownExtras where
  permittedOwnResidenceBenefit : Bool := false
  eligibleUsualHousingSubsidy : Bool := false
  rentsToSubsidizedTenant : Bool := false
  administersSubsidy : Bool := false
  emergencyPartTimeCallOrVolunteer : Bool := false
  fireDistrictOrTown : Bool := false
  city : Bool := false
  town : Bool := false
  population : Nat := 0
  unavailableCertifiedFiled : Bool := false
  approval : Bool := false
  multipleAppointedPositions : Bool := false
  qualifyingOfficeCombination : Bool := false
def extra20 (x : TownExtras) :=
  x.permittedOwnResidenceBenefit ||
  ((x.eligibleUsualHousingSubsidy || x.rentsToSubsidizedTenant) && !x.administersSubsidy) ||
  (x.emergencyPartTimeCallOrVolunteer && (x.fireDistrictOrTown ||
    (x.city && decide (x.population < 35000))) && x.unavailableCertifiedFiled && x.approval) ||
  (x.town && decide (x.population < 3500) && x.multipleAppointedPositions && x.approval) ||
  x.qualifyingOfficeCombination
def additionalAppointmentBlocked (coveredIncumbent formerWithinSixMonths : Bool) :=
  coveredIncumbent || formerWithinSixMonths
def groundsToAvoid (violation substantiallyInfluenced : Bool) := violation && substantiallyInfluenced

def conflicted (l : Level) : Participation :=
  ⟨l,true,true,true,true,true,false,false,false,true,false,false,false,false⟩
def ordinary (l : Level) : Contract := {level := l}
def bid (l : Level) : Contract :=
  {level := l, independentOfActivities := true, competitiveBid := true,
   fullFamilyStatementProperOffice := true, personalServices := true, outsideNormalHours := true,
   outsideRegularDuties := true, annualCompensatedHours := 500, noAvailableEmployeeCertifiedAndFiled := true}

theorem disclosure_alone : interest (conflicted .municipal) = true := by decide
theorem different_clearances :
    interest {conflicted .municipal with writtenClearanceBeforeParticipation := true} = false ∧
    interest {conflicted .county with writtenClearanceBeforeParticipation := true} = true := by decide
theorem policy_exception : interest {conflicted .municipal with generalPolicySharedBroadly := true}
    = false ∧ interest {conflicted .state with generalPolicySharedBroadly := true} = true := by decide
theorem one_percent :
    contractViolation {ordinary .state with onlyCorporateStock := true,stockBP := 99} = some false ∧
    contractViolation {ordinary .state with onlyCorporateStock := true,stockBP := 100} = some true := by decide
theorem cure_requires_both :
    cure {ordinary .county with goodFaith := true,disclosedDays := some 30,disposedDays := some 30} = true ∧
    cure {ordinary .county with goodFaith := true,disclosedDays := some 20,disposedDays := some 31} = false := by decide
theorem county_limit :
    ordinaryBid {bid .county with familyAggregateBP := 999} = true ∧
    ordinaryBid {bid .county with familyAggregateBP := 1000} = false := by decide
theorem public_services :
    contractViolation (bid .state) = some false ∧
    contractViolation {bid .state with annualCompensatedHours := 501} = some true ∧
    contractViolation (bid .municipal) = some true ∧
    contractViolation {bid .municipal with properBodyExemption := true} = some false := by decide
theorem special_difference :
    specialContract {bid .state with special := true} = true ∧
    specialContract {bid .county with special := true} = false := by decide
theorem extra_unresolved :
    contractViolation {ordinary .municipal with additionalSpecificException := none} = none := by decide
theorem city_limit (p : Nat) :
    extra20 {city := true, population := p, emergencyPartTimeCallOrVolunteer := true, unavailableCertifiedFiled := true, approval := true} = true ↔ p < 35000 := by simp [extra20]
theorem town_limit (p : Nat) :
    extra20 {town := true, population := p, multipleAppointedPositions := true, approval := true} = true ↔ p < 3500 := by simp [extra20]
theorem state_time :
    extra7 {partTimeContinuousCoveredFacility := true, noFinancialManagement := true, maxMinutesOnOverlappingPaidDay := 241, rateWithinSchedule := true, criticalNeedCertifiedFiled := true} = false := by decide

end MAEth

#print axioms MAEth.disclosure_alone
#print axioms MAEth.different_clearances
#print axioms MAEth.policy_exception
#print axioms MAEth.one_percent
#print axioms MAEth.cure_requires_both
#print axioms MAEth.county_limit
#print axioms MAEth.public_services
#print axioms MAEth.special_difference
#print axioms MAEth.extra_unresolved
#print axioms MAEth.city_limit
#print axioms MAEth.town_limit
#print axioms MAEth.state_time
