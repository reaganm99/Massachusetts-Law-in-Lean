import GoodsRows
namespace MAGoods
open T
def ex (xs : List F) (v : Option Nat := none) : Case := {facts := fun f => test (xs.contains f), value := v}
def recd (xs : List F) (v : Nat) := ex xs (some v)
def treasuryFacts : List F := [.treasuryEmployee,.inTreasury,.fraud]
def publicFacts : List F := [.cityOfficer,.publicPossession,.fraudulentTaking,.conversionPurpose]
def staff : List F := [.stateCharter168to172,.bankEmployee]
def money : List F := [.bankOwner,.bankPossession,.listedMoneySecurity]
def sec52 : List F := staff ++ money ++ [.fraudulentConversion]
def collusion : List F := staff ++ money ++ [.thirdPartyFraudulentTakingOrReceipt,
  .unlawfulAgreementCauses,.defraudBankPurpose]
def trial : List F := [.listedTrialCrime,.eligibleActorTrial,.eligibleOwnerTrial,.listedTrialProperty,
  .matchingEvidence,.afterChargedTime,.withinSixCalendarMonths]
def loan (a l sub : Nat) (extra : List F := []) : Case :=
  {ex (staff ++ [.qualifyingBankLoan,.knowsNetDeficit] ++ extra) with
   assets := some a, liabilities := some l, subordinated := some sub}
def cert (d b : Nat) : Case :=
  {ex (.certifiesCheckOnBank :: staff) with checkAmount := some 100, depositedCredit := some d, bookCredit := some b}
def deposit : List F := [.knowsInsolvency,.bankInsolvent,.permitsDeposit]
def receiver : List F := [.receiverByCourtOfRecord,.possessedByPosition,.fraudulentTaking,.conversionPurpose]
def broker : List F := [.corporateBrokerManager,.jointEntrustment,.coveredBrokerAsset,.writtenDirection,
  .violatesGoodFaith,.contraryToInstructions,.relatedAssetPartOrProceeds,.embezzles]
def escrow : List F := [.writtenEscrowCreatingTrust,.heldForAnotherInPart,.fraudulentIntent,.diverted,
  .ownBenefit,.trustPossessionOfAnotherProperty,.unconsentedTakingHidingOrConversion]
def official : List F := [.associationOfficer,.voluntaryAssociation,.associationOwns,.embezzles]
def delivered : List F := [.voluntaryAssociation,.associationOwns,.delivered,.larcenable,.embezzles]

theorem both_y (a b : T) : a ⋏ b = y ↔ a = y ∧ b = y := by cases a <;> cases b <;> decide
theorem gaps : offense52 {} = u ∧ offense53A {} = u ∧ offense57 {} = u ∧ offense59 {} = u := by decide
theorem treasury_nexus : treasury (ex treasuryFacts) = y ∧ treasury (ex [.treasuryEmployee,.fraud]) = n := by decide
theorem no_value_required : elements (ex treasuryFacts) 1662 = y ∧ indexed (ex treasuryFacts) 1662 = u := by decide
theorem scope51 : localOffice (ex publicFacts) = y ∧ localOffice (ex (publicFacts.erase .conversionPurpose)) = n := by decide
theorem section_difference : takingOrHiding (ex publicFacts) = y ∧ takingAndHiding (ex publicFacts) = n ∧
    offense55 (ex receiver) = n ∧ offense55 (ex (.fraudulentSecreting :: receiver)) = y := by decide
theorem bank_scope : bank (ex [.doingOrIncorporatedMA]) = n ∧
    bank (ex [.doingOrIncorporatedMA,.commissionerSupervision]) = y := by decide
theorem possession52 : offense52 (ex (sec52.erase .bankPossession)) = n ∧
    offense52 (ex (staff ++ [.listedMoneySecurity,.personOwner,.deposited,.fraudulentConversion])) = y := by decide
theorem custody_irrelevant : direct52 (ex sec52) = y ∧ direct52 (ex (.personallyEntrusted :: sec52)) = y := by decide
theorem outsider52 : offense52 (ex [.other52Established,.knowingCounsel]) = y ∧
    offense52 (ex [.knowingCounsel]) = n := by decide
theorem deeming_limits :
    waiveIdentification (ex collusion) = y ∧ direct52 (ex collusion) = n ∧
    direct52 (ex ([.fraudulentSecreting,.conversionPurpose] ++ collusion)) = y := by decide
theorem item_not_required : deem53 (ex collusion) = y ∧ deem53 (ex (.particularItemIdentified :: collusion)) = y := by decide
theorem proof_scope : evidenceWindow (ex trial) = y ∧ evidenceWindow (ex (trial.erase .afterChargedTime)) = n ∧
    evidenceWindow (ex (trial.erase .withinSixCalendarMonths)) = n ∧ offense52 (ex trial) = n := by decide
theorem misapplication_exception :
    offense53A (ex (.wilfulMisapplication :: sec52)) = n ∧
    offense53A (ex ([.wilfulMisapplication,.knowinglyCausesFalseEntry] ++ sec52)) = y := by decide
theorem independent_issue :
    let x := [.coveredIssuanceOrAcceptance,.purportsForBank] ++ staff
    offense53A (ex x) = y ∧ offense53A (ex (.authorizedByDirectorsOrTrustees :: x)) = n ∧
    offense53A (ex (.assignsBankProperty :: staff)) = y := by decide
theorem net_liabilities (a l sub : Nat) (h : sub ≤ l) : (a < l - sub) ↔ a + sub < l := by omega
theorem boundaries : direct53A (loan 99 120 20) = y ∧ direct53A (loan 100 120 20) = n ∧
    direct53A (loan 100 120 121) = u ∧ direct53A {loan 99 120 20 with assets := none} = u := by decide
theorem protections : badLoan (loan 99 120 20 [.adequatelySecured]) = n ∧
    badLoan (loan 99 120 20 [.necessaryToProtectExistingLoans]) = n ∧
    offense53A (loan 99 120 20 [.adequatelySecured,.knowinglyFalseEntry]) = y := by decide
theorem awareness_essential (x : Case) (h : badLoan x = y) : x .knowsNetDeficit = y := by
  simp only [badLoan,both_y] at h
  exact h.2.2.1
theorem obligations :
    let x := .knowinglyAcceptsBadObligation :: staff
    offense53A (ex (.necessaryAvoidPriorLoss :: x)) = y ∧
    offense53A (ex ([.necessaryAvoidPriorLoss,.priorGoodFaithDebt] ++ x)) = n ∧
    offense53A (ex (.otherwiseSufficient :: x)) = n := by decide
theorem credit_both : offense53A (cert 100 100) = n ∧ offense53A (cert 99 100) = y ∧
    offense53A (cert 100 99) = y ∧ offense53A {cert 100 100 with bookCredit := none} = u := by decide
theorem other_paths : offense53A (ex (.colorableAvoidance :: staff)) = y ∧
    offense53A (ex [.other53AEstablished,.knowingAbet]) = y ∧ offense53A (ex [.knowingAid]) = n := by decide
theorem roles54 : offense54 (ex (staff ++ deposit)) = y ∧
    offense54 (ex ([.stateCharter168to172,.bankDirector] ++ deposit)) = n ∧
    offense54 (ex (staff ++ deposit.erase .knowsInsolvency)) = n := by decide
theorem appointment55 :
    offense55 (ex [.employedUnder167s26,.possessedByPosition,.wilfulMisapplication]) = y ∧
    offense55 (ex [.receiverByCourtOfRecord,.embezzles]) = n := by decide
theorem broker_writing : offense56 (ex broker) = y ∧ offense56 (ex (broker.erase .writtenDirection)) = n ∧
    offense56 (ex (broker.erase .violatesGoodFaith)) = n := by decide
theorem degennaro : offense57 (ex escrow) = y ∧ ordinaryEmbezzlement (ex escrow) = n ∧
    ordinaryEmbezzlement (ex (.permanentDeprivationIntent :: escrow)) = y := by decide
theorem fraud_required (x : Case) (h : offense57 x = y) : x .fraudulentIntent = y := by
  simp only [offense57,both_y] at h
  exact h.2.2.1
theorem limits57 : offense57 (ex (.lawfulAuthority :: escrow)) = n ∧
    offense57 (ex (escrow.erase .fraudulentIntent)) = n ∧
    offense57 (ex [.guardian,.heldForAnotherInPart,.fraudulentDisposalOrDestruction,.fraudulentIntent]) = y := by decide
theorem role_vs_delivery : offense58 (ex official) = y ∧ offense59 (ex official) = n ∧
    offense59 (ex delivered) = y ∧ offense58 (ex delivered) = n := by decide
theorem membership_not_element : offense59 (ex delivered) = y ∧
    offense59 (ex ([.member,.membershipInterest] ++ delivered)) = y ∧
    offense59 (ex [.member,.membershipInterest]) = n := by decide
theorem certificate : sufficientDescription (ex [.generallyKnownName,.describedAsVoluntary]) = y ∧
    offense59 (ex [.generallyKnownName,.describedAsVoluntary]) = n := by decide
theorem delivery_requirement (x : Case) (h : offense59 x = y) : x .delivered = y := by
  simp only [offense59,both_y] at h
  exact h.2.2.1
theorem dollars1200 : indexed (recd official 120000) 1680 = y ∧ indexed (recd official 120000) 1681 = n ∧
    indexed (recd delivered 120001) 1685 = y ∧ indexed (recd delivered 120001) 1684 = n := by decide
theorem high_no_grid :
    let x := recd (.firearm121 :: delivered) 120000
    indexed x 1684 = n ∧ indexed x 1685 = n ∧ penalty30 x (.state 60) = y := by decide
theorem staircase : indexed (recd treasuryFacts 999999) 1662 = y ∧ indexed (recd treasuryFacts 1000000) 1663 = y ∧
    indexed (recd sec52 5000000) 1669 = u ∧ indexed (recd sec52 5000000) 1670 = y := by decide
theorem lower_boundary (n : Nat) : n > 120000 ↔ 120001 ≤ n := by omega
theorem cap_treasury : cap50 .life = y ∧ cap50 (.fine 2000) = y ∧ cap50 (.fine 2001) = n ∧
    cap50 (.state 360) = y := by decide
theorem state_terms : ordinaryMenu (.state 121) 1665 = n ∧ ordinaryMenu (.state 180) 1668 = y ∧
    ordinaryMenu (.state 61) 1674 = n ∧ ordinaryMenu (.state 120) 1679 = y := by decide
theorem paired_jail : ordinaryMenu (.jail 24 0) 1666 = n ∧ ordinaryMenu (.jail 24 1000) 1667 = y ∧
    ordinaryMenu (.jail 30 2000) 1669 = y ∧ ordinaryMenu (.fine 2000) 1670 = n := by decide
theorem terms_banks : sanction (.statePlus 120 10000) 1671 = y ∧ sanction (.statePlus 120 10000) 1668 = n ∧
    ordinaryMenu (.unspecified 30 5000) 1672 = y ∧ ordinaryMenu (.house 30 5000) 1672 = u := by decide
theorem local_menu : ordinaryMenu (.house 24 1000) 1673 = y ∧ ordinaryMenu (.house 24 1000) 1677 = n ∧
    ordinaryMenu (.jail 24 2000) 1677 = y ∧ ordinaryMenu (.jail 30 500) 1676 = n ∧ cap56 (.fine 500) = y := by decide
theorem association_term : candidate (recd official 120000) (.ordinary (.fine 1500)) 1680 = y ∧
    candidate (recd delivered 120001) (.ordinary (.jail 24 25000)) 1685 = y ∧
    candidate (recd delivered 120001) (.ordinary (.jail 24 0)) 1685 = n := by decide
theorem mapping_1662 : indexed (recd treasuryFacts 900000) 1662 = y ∧
    indexed (recd treasuryFacts 1000000) 1663 = y ∧ indexed (recd treasuryFacts 5000001) 1664 = y := by decide
theorem mapping_1665 : indexed (recd publicFacts 900000) 1665 = y ∧
    indexed (recd publicFacts 1000000) 1666 = y ∧ indexed (recd publicFacts 5000001) 1667 = y := by decide
theorem mapping_1668 : indexed (recd sec52 900000) 1668 = y ∧
    indexed (recd sec52 1000000) 1669 = y ∧ indexed (recd sec52 5000001) 1670 = y := by decide
theorem mapping_1674 : indexed (recd broker 900000) 1674 = y ∧
    indexed (recd broker 1000000) 1675 = y ∧ indexed (recd broker 5000001) 1676 = y := by decide
theorem mapping_1677 : indexed (recd escrow 900000) 1677 = y ∧
    indexed (recd escrow 1000000) 1678 = y ∧ indexed (recd escrow 5000001) 1679 = y := by decide
theorem mapping_1681 : indexed (recd official 900000) 1681 = y ∧
    indexed (recd official 1000000) 1682 = y ∧ indexed (recd official 5000001) 1683 = y := by decide
theorem mapping_1685 : indexed (recd delivered 900000) 1685 = y ∧
    indexed (recd delivered 1000000) 1686 = y ∧ indexed (recd delivered 5000001) 1687 = y := by decide
theorem singletons : indexed (loan 99 120 20) 1671 = y ∧ indexed (ex (staff ++ deposit)) 1672 = y ∧
    indexed (ex (.fraudulentSecreting :: receiver)) 1673 = y ∧ indexed (recd official 120000) 1680 = y ∧
    indexed (recd delivered 120000) 1684 = y := by decide
end MAGoods
#print axioms MAGoods.both_y
#print axioms MAGoods.gaps
#print axioms MAGoods.treasury_nexus
#print axioms MAGoods.no_value_required
#print axioms MAGoods.scope51
#print axioms MAGoods.section_difference
#print axioms MAGoods.bank_scope
#print axioms MAGoods.possession52
#print axioms MAGoods.custody_irrelevant
#print axioms MAGoods.outsider52
#print axioms MAGoods.deeming_limits
#print axioms MAGoods.item_not_required
#print axioms MAGoods.proof_scope
#print axioms MAGoods.misapplication_exception
#print axioms MAGoods.independent_issue
#print axioms MAGoods.net_liabilities
#print axioms MAGoods.boundaries
#print axioms MAGoods.protections
#print axioms MAGoods.awareness_essential
#print axioms MAGoods.obligations
#print axioms MAGoods.credit_both
#print axioms MAGoods.other_paths
#print axioms MAGoods.roles54
#print axioms MAGoods.appointment55
#print axioms MAGoods.broker_writing
#print axioms MAGoods.degennaro
#print axioms MAGoods.fraud_required
#print axioms MAGoods.limits57
#print axioms MAGoods.role_vs_delivery
#print axioms MAGoods.membership_not_element
#print axioms MAGoods.certificate
#print axioms MAGoods.delivery_requirement
#print axioms MAGoods.dollars1200
#print axioms MAGoods.high_no_grid
#print axioms MAGoods.staircase
#print axioms MAGoods.lower_boundary
#print axioms MAGoods.cap_treasury
#print axioms MAGoods.state_terms
#print axioms MAGoods.paired_jail
#print axioms MAGoods.terms_banks
#print axioms MAGoods.local_menu
#print axioms MAGoods.association_term
#print axioms MAGoods.mapping_1662
#print axioms MAGoods.mapping_1665
#print axioms MAGoods.mapping_1668
#print axioms MAGoods.mapping_1674
#print axioms MAGoods.mapping_1677
#print axioms MAGoods.mapping_1681
#print axioms MAGoods.mapping_1685
#print axioms MAGoods.singletons
