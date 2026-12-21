import Integrity
namespace MAEth

-- §§4/11/17. Inputs for claim, nexus, outsider and legal authorization are
-- evaluated against the relevant government and the particular charged clause.
structure Current where
  government : Level
  employee : Bool
  ownGovernment : Bool
  generalCourtOrCouncil : Bool
  special : Bool
  participatedEver : Bool
  responsibilityCurrent : Bool
  responsibilityWithinYear : Bool
  pendingOwnAgency : Bool
  maxDaysIn365 : Nat
  particularMatter : Bool
  publicPartyOrDirectSubstantial : Bool
  improperCompensationRequestOrReceipt : Bool
  knowinglyGivesPromisesOffersSuchCompensation : Bool
  representsAnother : Bool
  prosecutingOutsiderClaim : Bool
  properDischarge : Bool
  faithfulUnpaidPersonnelAid : Bool
  familyOrFiduciary : Bool
  appointingApproval : Bool
  contractAidCertifiedAndFiled : Bool
  swornOrCompelled : Bool
  localOfficeDuties : Bool
  withinEmployingAgencyPurview : Bool
  stateTaxFiling : Bool
  revenueEmployee : Bool
  permitApplicationOrPay : Bool
  servingGrantorOrRegulator : Bool

def specialScope (x : Current) := !x.special || x.participatedEver || x.responsibilityCurrent ||
  x.responsibilityWithinYear || (x.pendingOwnAgency && decide (60 < x.maxDaysIn365))
def legislative (x : Current) := x.government == .state && x.generalCourtOrCouncil
def ordinaryScope (x : Current) := x.employee && x.ownGovernment && !legislative x && specialScope x
def sharedExemption (x : Current) := x.faithfulUnpaidPersonnelAid || x.swornOrCompelled ||
  (x.familyOrFiduciary && x.appointingApproval && !x.participatedEver && !x.responsibilityCurrent) ||
  (x.special && x.contractAidCertifiedAndFiled) ||
  (x.government == .municipal && x.permitApplicationOrPay && !x.servingGrantorOrRegulator) ||
  (x.government != .municipal && x.localOfficeDuties && !x.withinEmployingAgencyPurview && !x.responsibilityCurrent)
def currentA (x : Current) := ordinaryScope x && x.particularMatter && x.publicPartyOrDirectSubstantial &&
  x.improperCompensationRequestOrReceipt && !x.properDischarge && !sharedExemption x &&
  !(x.government == .state && x.stateTaxFiling && !x.revenueEmployee)
def currentB (x : Current) := x.knowinglyGivesPromisesOffersSuchCompensation && !x.properDischarge &&
  x.particularMatter && x.publicPartyOrDirectSubstantial
def currentC (x : Current) := ordinaryScope x && x.representsAnother &&
  (x.prosecutingOutsiderClaim || (x.particularMatter && x.publicPartyOrDirectSubstantial)) &&
  !x.properDischarge && !sharedExemption x
def legislativeAppearance (member extraPaidPersonalAppearance ministerial court adjudicatory
    appealable bothIndependentCounsel : Bool) :=
  member && extraPaidPersonalAppearance && !ministerial && !court &&
  !(adjudicatory && appealable && bothIndependentCounsel)

-- §§5/12/18. The former employee and a partner may have different windows.
structure Former where
  government : Level
  formerEmployee : Bool
  sameParticularMatterWithPublicNexus : Bool
  knowinglyRepresentsOrReceivesOutsidePay : Bool
  participated : Bool
  withinYearAfterLeaving : Bool
  personalOutsideRepresentationBeforeCoveredBody : Bool
  responsibleInLastTwoYears : Bool
  formerTownCounsel : Bool
  salaryOrRetainerCents : Nat
  certifiedSpecialAid : Bool

def formerA (x : Former) := x.formerEmployee && x.sameParticularMatterWithPublicNexus &&
  x.knowinglyRepresentsOrReceivesOutsidePay && x.participated && !x.certifiedSpecialAid
def formerB (x : Former) := x.formerEmployee && x.sameParticularMatterWithPublicNexus &&
  x.withinYearAfterLeaving && x.personalOutsideRepresentationBeforeCoveredBody &&
  x.responsibleInLastTwoYears && !x.certifiedSpecialAid &&
  (!(x.government == .municipal && x.formerTownCounsel && decide (x.salaryOrRetainerCents < 200000)) ||
   x.participated)
def partnerC (x : Former) (partnerKnowinglyDoesABarredActivity separatePartnershipException : Bool) :=
  x.formerEmployee && x.withinYearAfterLeaving && partnerKnowinglyDoesABarredActivity &&
  !separatePartnershipException
def partnerD (currentPartner knowingOutsiderRepresentation particularPublicNexus
    participatedOrResponsible separatePartnershipException : Bool) :=
  currentPartner && knowingOutsiderRepresentation && particularPublicNexus &&
  participatedOrResponsible && !separatePartnershipException
def gaming5 (formerAnyLevel gamingParticipation applicantLicenseeJobOrInterest withinYear : Bool) :=
  formerAnyLevel && gamingParticipation && applicantLicenseeJobOrInterest && withinYear
def lobbying5 (formerStateOrElected outsideAgent beforeFormerBody withinYear : Bool) :=
  formerStateOrElected && outsideAgent && beforeFormerBody && withinYear
def privatization5 (formerState salaryAtLeastMVII joinedContractingBusiness participated
    stillParty withinYear governorFindingFiledBeforeExit : Bool) :=
  formerState && salaryAtLeastMVII && joinedContractingBusiness && participated &&
  (stillParty || withinYear) && !governorFindingFiledBeforeExit

def present (l : Level) : Current :=
  ⟨l,true,true,false,true,false,false,false,true,61,true,true,true,false,false,false,false,
    false,false,false,false,false,false,false,false,false,false,false⟩
def left (l : Level) : Former := ⟨l,true,true,true,true,false,false,false,false,0,false⟩
def counsel : Former := ⟨.municipal,true,true,false,false,true,true,true,true,199999,false⟩

theorem pending_limit (days : Nat) :
    currentA {present .state with maxDaysIn365 := days} = true ↔ 60 < days := by
  simp [currentA,ordinaryScope,specialScope,legislative,present,sharedExemption]
theorem prior_participation : currentA {present .county with maxDaysIn365 := 60, participatedEver := true} =
    true := by decide
theorem wrong_county : currentA {present .county with ownGovernment := false} = false := by decide
theorem permit_exception : currentA {present .municipal with permitApplicationOrPay := true} = false ∧
    currentA {present .municipal with permitApplicationOrPay := true, servingGrantorOrRegulator := true} =
    true := by decide
theorem revenue_exception : currentA {present .state with stateTaxFiling := true} = false ∧
    currentA {present .state with stateTaxFiling := true, revenueEmployee := true} = true := by decide
theorem unpaid_representation : currentC {present .state with
    representsAnother := true
    improperCompensationRequestOrReceipt := false} = true := by decide
theorem giver_separate : currentB {present .county with employee := false, knowinglyGivesPromisesOffersSuchCompensation := true} = true := by decide
theorem quasi_judicial : legislativeAppearance true true false false true true true = false ∧
    legislativeAppearance true true false false true true false = true := by decide
theorem ongoingA : formerA (left .municipal) = true ∧ formerB (left .municipal) = false := by decide
theorem town_boundary : formerB counsel = false ∧
    formerB {counsel with salaryOrRetainerCents := 200000} = true := by decide
theorem partnership_window : partnerC (left .state) true false = false ∧
    partnerC counsel true true = false := by decide
theorem contract_still_active : privatization5 true true true true true false false = true := by decide
theorem other_levels_covered : gaming5 true true true true = true := by decide
end MAEth

#print axioms MAEth.pending_limit
#print axioms MAEth.prior_participation
#print axioms MAEth.wrong_county
#print axioms MAEth.permit_exception
#print axioms MAEth.revenue_exception
#print axioms MAEth.unpaid_representation
#print axioms MAEth.giver_separate
#print axioms MAEth.quasi_judicial
#print axioms MAEth.ongoingA
#print axioms MAEth.town_boundary
#print axioms MAEth.partnership_window
#print axioms MAEth.contract_still_active
#print axioms MAEth.other_levels_covered
