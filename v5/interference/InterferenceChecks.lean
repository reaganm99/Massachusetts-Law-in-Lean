import Consequences
namespace MAInterference
open T
def unknown : Case := fun _ => u
def ex (xs : List F) : Case := fun f => test (xs.contains f)
def remCase (xs : List R) : Remedy := fun f => test (xs.contains f)
def st (m : Nat) (f : Nat := 0) : Sentence := ⟨.state,m,f,u⟩
def hc (m : Nat) (f : Nat := 0) : Sentence := ⟨.house,m,f,u⟩
def jail (m : Nat) (f : Nat := 0) : Sentence := ⟨.jail,m,f,u⟩
def fine (f : Nat) : Sentence := ⟨.none,0,f,u⟩
def un (m : Nat) (f : Nat := 0) : Sentence := ⟨.unspecified,m,f,u⟩
def goal : List F := [.willful,.intentional,.withoutRight]
def malicious : List F := [.willful,.malicious]
def p102 : List F := [.control,.statutoryClassA1,.specificPurposeA1]
def actual : List F := [.category102c,.possession]
def lab : List F := [.enters,.researchInstitution,.animalsHousedOrUsed,.interferenceAnimal,.willful]
def marine : List F := [.vesselDestroyed,.ownerInjuryOrFraudPurpose]
def doc : List F := [.owner110,.issuedOrExhibited,.falseCargoDocument,.insurerInjuryOrFraudPurpose]
def statement : List F := [.insurerDeceptionPurpose,.falseRepresentation,.knowledgeOfFalsity,.material]
def a : List F := [.company175,.policyClaim,.writtenDocument,.preparation,.intendedPresentation] ++ statement
def b : List F := [.issuedByInsurer,.specialPolicy111B,.policyApplication,.statementOrProofB,
  .knowsPresentation,.presentation] ++ statement
def c : List F := [.apparentProvider,.pecuniaryBenefit,.attemptedProcurement,
  .providerDirectionOrCooperation,.providerFraudPurpose,.knowinglyActs,.intendedFraudAgainstInsuredOrCarrier]
def animal : List F := malicious ++ [.animalOfAnother,.coveredInjury112]
def timber : List F := [.willful,.landOfAnother,.coveredWood]
def orchard : List F := goal ++ [.enters,.landOfAnother,.improvedLand117,.purpose117]
def covered : List F := [.classified132,.knowingConduct119]
def publicWork : List F := [.publicResearchState,.suppressionPurpose]
def loss : List R := [.insurer,.causalLoss,.aggrieved,.consents]
def pastDue : List R := [.restitutionOrdered,.defaulted]
def relief : List R := [.restitutionOrdered,.motion,.substantialHardshipAfterOrder]

theorem con_true (a b : T) : a ⋏ b = y ↔ a = y ∧ b = y := by cases a <;> cases b <;> decide
theorem right_zero (a : T) : a ⋏ n = n := by cases a <;> decide
theorem missing : applies unknown 1742 = u ∧ applies unknown 1757 = u ∧
    applies unknown 1768 = u := by decide
theorem authority (x : Case) (h : x .lawfulAuthority = y) : priorSections x = n := by
  simp only [priorSections,a102,b102,c102,sectionA,sectionB,sectionC,h,neg,con,dis]
theorem matching_purpose : applies (ex p102) 1742 = y ∧
    applies (ex [.possession,.statutoryClassA2,.specificPurposeA1]) 1742 = n ∧
    applies (ex [.possession,.statutoryClassA2,.specificPurposeA2]) 1742 = y := by decide
theorem no_completeness : applies (ex (.completeSet :: p102)) 1742 = applies (ex p102) 1742 := by decide
theorem intermediary : applies (ex [.statutoryHoax,.hoaxPurpose,.hoaxByAnother]) 1743 = y ∧
    applies (ex [.statutoryHoax,.hoaxByAnother,.otherPersonAware]) 1743 = n := by decide
theorem classes : applies (ex actual) 1744 = y ∧ applies (ex actual) 1742 = n ∧
    applies (ex [.category102c,.conduct102A,.purposeA3]) 1745 = y ∧
    applies (ex [.category102c,.conduct102A]) 1745 = n := by decide
theorem separate_102 : applies (ex [.willful,.conduct102B,.category102B]) 1746 = y ∧
    applies (ex [.covered102C,.knowingConduct102C,.intendsPropertyDamage]) 1747 = y ∧
    applies (ex [.covered102C,.knowingConduct102C]) 1747 = n := by decide
theorem procedural_timing : let x := ex ([.coveredSeizure,.conviction] ++ actual)
    notice102D x = y ∧ hearing102D x = y ∧ forfeiture x = n ∧ marshalDiscretion x = n ∧
    forfeiture (ex ([.coveredSeizure,.finalConviction] ++ actual)) = y := by decide
theorem cost_condition : governmentRestitution (ex (.conviction :: actual)) = n ∧
    governmentRestitution (ex ([.conviction,.governmentCausalLoss] ++ actual)) = y := by decide
theorem prison_floors : sanction (st 59) 1742 = n ∧ sanction (st 60) 1742 = y ∧
    sanction (hc 30 25000) 1742 = y ∧ sanction (st 61) 1743 = n ∧ sanction (st 119) 1744 = n ∧
    sanction (st 240) 1744 = y ∧ sanction (st 300) 1745 = y ∧ sanction (st 301) 1747 = n := by decide
theorem flat_fine : sanction (fine 49999) 1746 = n ∧ sanction (fine 50000) 1746 = y ∧
    sanction (st 180 1) 1746 = n ∧ sanction (st 180 50000) 1746 = y ∧
    sanction (st 179) 1746 = n ∧ sanction (fine 49999) 1747 = y := by decide
theorem building_results :
    applies (ex (goal ++ [.vessel,.act103,.unlawfulDamagePurpose])) 1748 = y ∧
    applies (ex (goal ++ [.building,.buildingDamage])) 1749 = y ∧
    applies (ex (goal ++ [.building,.act103])) 1748 = n := by decide
theorem lab_division : applies (ex (.malicious :: lab)) 1750 = y ∧
    applies (ex lab) 1751 = y ∧ applies (ex lab) 1750 = n ∧
    applies (ex (.lawfulAuthority :: lab)) 1751 = n := by decide
theorem lab_exclusive (x : Case) (h : s104B x ⋏ x .malicious = y) : s104B x ⋏ neg (x .malicious) = n := by
  rw [((con_true _ _).mp h).2]
  exact right_zero _
theorem public_facility : applies (ex (.bridgeOrCanalDamage :: goal)) 1752 = y ∧
    applies (ex (.alternate107 :: goal)) 1752 = n ∧ applies (ex ([.alternate107,.purpose107] ++ goal)) 1752 = y := by decide
theorem facility_terms : sanction (fine 301) 1748 = n ∧ sanction (un 2) 1749 = y ∧
    sanction (hc 30 25000) 1750 = y ∧ sanction (hc 30 25000) 1751 = n ∧
    sanction (jail 24 0) 1752 = n ∧ sanction (jail 24 500) 1752 = y := by decide
theorem marine_dual_intent : applies (ex marine) 1753 = y ∧
    applies (ex [.assistance109,.ownerInjuryOrFraudPurpose]) 1754 = n ∧
    applies (ex [.assistance109,.intendsWillfulDestruction,.ownerInjuryOrFraudPurpose]) 1754 = y := by decide
theorem marine_docs : applies (ex doc) 1755 = y ∧
    applies (ex [.seafarer111,.madeCausedOrSwore,.falseAffidavitOrProtest,.insurerDeceptionPurpose]) 1756 = y ∧
    applies (ex [.concerned111,.procuredOrExhibited,.falseAffidavitOrProtest]) 1756 = n := by decide
theorem marine_terms : sanction (jail 30) 1753 = y ∧ sanction (fine 1) 1753 = n ∧
    sanction (st 240) 1754 = y ∧ sanction (jail 25 5000) 1755 = n ∧ sanction (jail 24 5000) 1756 = y := by decide
theorem marine_exception :
    let x := ex (doc ++ a)
    applies x 1757 = y ∧ appliesPenaltyA x = n ∧ candidate x (st 60) 1757 = n ∧
    candidate x (st 60) 1755 = y := by decide
theorem document_stage : applies (ex a) 1757 = y ∧ applies (ex (a.erase .intendedPresentation)) 1757 = n ∧
    applies (ex (.underOath :: a)) 1757 = y ∧ applies (ex (a.erase .material)) 1757 = n := by decide
theorem jerome : applies (ex b) 1758 = y ∧ applies (ex (b.erase .knowledgeOfFalsity)) 1758 = n ∧
    applies (ex (b.erase .insurerDeceptionPurpose)) 1758 = n := by decide
theorem requires_materiality (x : Case) (h : s111B x = y) : x .material = y := by
  simp only [s111B,deception,con_true] at h
  exact h.2.2.2.2.2.2.2.2.2
theorem different_claims : applies (ex b) 1757 = n ∧ applies (ex a) 1758 = n := by decide
theorem referrals : applies (ex c) 1759 = y ∧ applies (ex (.publicMedia :: c)) 1759 = n ∧
    applies (ex (.authorizedReferral :: c)) 1759 = n ∧ applies (ex (c.erase .pecuniaryBenefit)) 1759 = n := by decide
theorem claim_terms : sanction (jail 6 500) 1757 = y ∧ sanction (st 60 500) 1757 = n ∧
    sanction (st 60 1000) 1758 = y ∧ sanction (hc 5) 1758 = n ∧ sanction (fine 999) 1758 = n ∧
    sanction (jail 6 1000) 1759 = n ∧ sanction (fine 4000) 1759 = y := by decide
theorem loss_consent :
    let x := ex (.conviction :: b)
    hearingB x = y ∧ requiresB x (remCase loss) = y ∧ requiresB x (remCase (loss.erase .consents)) = n := by decide
theorem written_exception :
    let x := ex (.conviction :: marine)
    requires108 x (remCase (.indigent :: loss)) = y ∧
    requires108 x (remCase ([.indigent,.courtFindsInterestsNotServed,.writtenFindings] ++ loss)) = n := by decide
theorem default_contrast : consequence (remCase pastDue) false = .permitted ∧
    consequence (remCase pastDue) true = .directed ∧
    consequence (remCase (.goodFaithEffort :: pastDue)) true = .notTriggered := by decide
theorem partial_relief : let r := remCase ([.motion,.goodFaithEffort] ++ pastDue)
    remissionDefault108 r = y ∧ noCompleteRemissionDefaultB r = y ∧
    hardshipMotion108 (remCase relief) = y ∧ hardshipMotionB (remCase relief) = n := by decide
theorem cash_boundary (cents : Nat) : doubledFeasible cents ↔ 50000 ≤ cents ∧ cents ≤ 500000 := by
  unfold doubledFeasible
  omega
theorem fine_target : doubledTarget 49999 y = n ∧ doubledTarget 50000 y = y ∧
    doubledTarget 500000 y = y ∧ doubledTarget 500001 y = n ∧ doubledTarget 60000 u = u := by decide
theorem license : revocationB (ex b) (remCase [.registeredShop]) = y ∧
    revocationTermB 24 = y ∧ revocationTermB 25 = n := by decide
theorem probation : probationScreen (remCase [.provenCausation,.ableToPay]) 10 11 = n ∧
    probationScreen (remCase [.provenCausation]) 10 10 = n ∧
    probationScreen (remCase [.provenCausation,.ableToPay]) 10 10 = y := by decide
theorem animal_prior : applies (ex animal) 1760 = y ∧ applies (ex (.prior112 :: animal)) 1761 = y ∧
    sanction (hc 30) 1760 = y ∧ sanction (hc 30) 1761 = n ∧ sanction (st 120 10000) 1761 = y := by decide
theorem night_alone : applies (ex (.nighttime :: timber)) 1762 = y ∧
    applies (ex ([.nighttime,.secret] ++ timber)) 1763 = y ∧ applies (ex (.sunday :: timber)) 1763 = y := by decide
theorem disguise_omitted : applies (ex orchard) 1766 = y ∧ applies (ex (.disguise :: orchard)) 1767 = y ∧
    applies (ex (.nighttime :: orchard)) 1767 = n := by decide
theorem crop_results : applies (ex (.gateOrBarrierAct :: malicious)) 1764 = n ∧
    applies (ex ([.gateOrBarrierAct,.leftOpenOrDown] ++ malicious)) 1764 = y ∧
    applies (ex ([.enters,.site115,.plantAct115] ++ malicious)) 1765 = y ∧
    applies (ex ([.ownerConsent,.enters,.site115,.plantAct115] ++ malicious)) 1765 = n := by decide
theorem minimums : sanction (fine 4) 1762 = y ∧ sanction (fine 4) 1763 = n ∧
    sanction (fine 5) 1767 = y ∧ sanction (un 1) 1767 = u ∧
    sanction ⟨.unspecified,1,0,n⟩ 1763 = n ∧ sanction ⟨.unspecified,1,0,y⟩ 1763 = y := by decide
theorem quarantine_scope : applies (ex covered) 1768 = y ∧ applies (ex (covered ++ publicWork)) 1768 = n ∧
    applies (ex ([.validRegulation132,.knowingQuarantineViolation] ++ publicWork)) 1768 = y ∧
    sanction (un 2 200) 1768 = y := by decide
theorem fine_routes : fine104A (ex [.goalPostViolation,.withoutRight,.willful]) (fine 50) = y ∧
    fine105 (ex [.enclosureWallConduct,.withoutRight,.willful]) (fine 11) = n ∧
    fine106 (ex ([.noLicense,.commercialIceDamage,.diminishedValue] ++ goal)) (fine 100) = y := by decide
theorem plants : fine116A (ex [.listedWildPlant,.publicSite,.uproots]) (fine 5) = y ∧
    s116A (ex [.listedWildPlant,.publicSite,.plantInjury,.reasonablyNecessaryForFlower]) = n ∧
    fine118 (ex [.livestockCustody,.willful,.permitsAccess118,.site118,.postedProhibition,
                 .authorizedByOwnerOrOccupant]) (fine 10) = y := by decide
theorem title_misses (s d t k : Bool) :
    ((s || d || (k && t)) = true ∧ (s || t) = false) ↔
      (s = false ∧ t = false ∧ d = true) := by
  cases s <;> cases d <;> cases t <;> cases k <;> decide
theorem title_overstates (s d t k : Bool) :
    ((s || t) = true ∧ (s || d || (k && t)) = false) ↔
      (s = false ∧ t = true ∧ d = false ∧ k = false) := by
  cases s <;> cases d <;> cases t <;> cases k <;> decide
end MAInterference
#print axioms MAInterference.con_true
#print axioms MAInterference.right_zero
#print axioms MAInterference.missing
#print axioms MAInterference.authority
#print axioms MAInterference.matching_purpose
#print axioms MAInterference.no_completeness
#print axioms MAInterference.intermediary
#print axioms MAInterference.classes
#print axioms MAInterference.separate_102
#print axioms MAInterference.procedural_timing
#print axioms MAInterference.cost_condition
#print axioms MAInterference.prison_floors
#print axioms MAInterference.flat_fine
#print axioms MAInterference.building_results
#print axioms MAInterference.lab_division
#print axioms MAInterference.lab_exclusive
#print axioms MAInterference.public_facility
#print axioms MAInterference.facility_terms
#print axioms MAInterference.marine_dual_intent
#print axioms MAInterference.marine_docs
#print axioms MAInterference.marine_terms
#print axioms MAInterference.marine_exception
#print axioms MAInterference.document_stage
#print axioms MAInterference.jerome
#print axioms MAInterference.requires_materiality
#print axioms MAInterference.different_claims
#print axioms MAInterference.referrals
#print axioms MAInterference.claim_terms
#print axioms MAInterference.loss_consent
#print axioms MAInterference.written_exception
#print axioms MAInterference.default_contrast
#print axioms MAInterference.partial_relief
#print axioms MAInterference.cash_boundary
#print axioms MAInterference.fine_target
#print axioms MAInterference.license
#print axioms MAInterference.probation
#print axioms MAInterference.animal_prior
#print axioms MAInterference.night_alone
#print axioms MAInterference.disguise_omitted
#print axioms MAInterference.crop_results
#print axioms MAInterference.minimums
#print axioms MAInterference.quarantine_scope
#print axioms MAInterference.fine_routes
#print axioms MAInterference.plants
#print axioms MAInterference.title_misses
#print axioms MAInterference.title_overstates
