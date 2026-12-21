import Std
namespace MAInterference

inductive T where | y | n | u deriving DecidableEq, Repr
open T
def con : T → T → T
| y,b => b
| n,_ => n
| u,n => n
| u,_ => u
def dis : T → T → T
| n,b => b
| y,_ => y
| u,y => y
| u,_ => u
def neg : T → T | y => n | n => y | u => u
infixr:60 " ⋏ " => con
infixr:56 " ⋎ " => dis
def test (p : Bool) := if p then y else n

-- Only legal classification inputs. No construction, handling, or tactical detail.
inductive F where
| lawfulAuthority | possession | control | statutoryClassA1 | statutoryClassA2
| specificPurposeA1 | specificPurposeA2 | completeSet | statutoryHoax
| hoaxDirect | hoaxByAnother | otherPersonAware | hoaxPurpose
| category102c | conduct102A | purposeA1 | purposeA2 | purposeA3
| conduct102B | category102B | covered102C | knowingConduct102C
| intendsDeath | intendsInjury | intendsPropertyDamage
| coveredSeizure | unsafeToRetain | finalConviction | conviction | governmentCausalLoss
| willful | intentional | withoutRight | malicious | wanton
| act103 | building | vessel | unlawfulDamagePurpose | buildingDamage
| goalPostViolation | enters | researchInstitution | animalsHousedOrUsed
| interferenceProperty | interferenceAnimal
| enclosureWallConduct | resourceOfficer | witnessed | commercialIceDamage
| noLicense | impedesTaking | diminishedValue | bridgeOrCanalDamage | alternate107 | purpose107
| vesselDestroyed | ownerInjuryOrFraudPurpose | insurerInjuryOrFraudPurpose | insurerDeceptionPurpose
| preparation109 | assistance109 | intendsWillfulDestruction
| owner110 | concerned110 | falseCargoDocument | issuedOrExhibited | causedIssuanceOrExhibition
| seafarer111 | madeCausedOrSwore | concerned111 | procuredOrExhibited | falseAffidavitOrProtest
| company175 | policyClaim | policyApplication | specialPolicy111B | issuedByInsurer
| writtenDocument | statementOrProofB | presentation | assistingPresentation
| preparation | assistingPreparation | intendedPresentation | knowsPresentation
| falseRepresentation | knowledgeOfFalsity | material | underOath
| attorney | healthProfessional112 | healthPracticeOwner | apparentProvider | providerRepresentative
| pecuniaryBenefit | procurement | attemptedProcurement | providerDirectionOrCooperation
| providerFraudPurpose | publicMedia | authorizedReferral | knowinglyActs | knowinglyEngagesAnother
| intendedFraudAgainstInsuredOrCarrier
| animalOfAnother | coveredInjury112 | alternative112 | specificPurpose112 | prior112
| landOfAnother | coveredWood | coveredMaterial | coveredCrop | coveredPlant
| wharfOrLandingGoodsTaken | interestInGoods | ownerLicense
| sunday | disguise | nighttime | secret
| glassAnotherBuilding | fenceOfAnother | gateOrBarrierAct | leftOpenOrDown
| injuriousSeveranceFromAnother
| site115 | plantAct115 | takesFruitOrFlower | ownerConsent
| listedWildPlant | uproots | plantInjury | reasonablyNecessaryForFlower
| publicSite | writtenAuthority | commercialAct116A | unlawfulOrigin | knowsOrigin | reasonOrigin
| improvedLand117 | purpose117 | livestockCustody | permitsAccess118
| site118 | writtenProhibition | postedProhibition | authorizedByOwnerOrOccupant
| classified132 | knowingConduct119 | publicResearchState | publicResearchUSDA
| suppressionPurpose | knowingQuarantineViolation | validRegulation132
deriving Repr,DecidableEq,BEq
abbrev Case := F → T

-- §101 definitions are supplied as external statutory findings.
def held (x : Case) := x .possession ⋎ x .control
def a102 (x : Case) := neg (x .lawfulAuthority) ⋏ held x ⋏
  ((x .statutoryClassA1 ⋏ x .specificPurposeA1) ⋎ (x .statutoryClassA2 ⋏ x .specificPurposeA2))
def b102 (x : Case) := neg (x .lawfulAuthority) ⋏ x .statutoryHoax ⋏ x .hoaxPurpose ⋏
  (x .hoaxDirect ⋎ x .hoaxByAnother)
def c102 (x : Case) := neg (x .lawfulAuthority) ⋏ held x ⋏ x .category102c
def sectionA (x : Case) := neg (x .lawfulAuthority) ⋏ x .category102c ⋏ x .conduct102A ⋏
  (x .purposeA1 ⋎ x .purposeA2 ⋎ x .purposeA3)
def sectionB (x : Case) := neg (x .lawfulAuthority) ⋏ x .willful ⋏ x .category102B ⋏ x .conduct102B
def sectionC (x : Case) := neg (x .lawfulAuthority) ⋏ x .covered102C ⋏ x .knowingConduct102C ⋏
  (x .intendsDeath ⋎ x .intendsInjury ⋎ x .intendsPropertyDamage)
def priorSections (x : Case) := a102 x ⋎ b102 x ⋎ c102 x ⋎ sectionA x ⋎ sectionB x ⋎ sectionC x
def notice102D (x : Case) := priorSections x ⋏ x .coveredSeizure
def marshalDiscretion (x : Case) := notice102D x ⋏ x .unsafeToRetain
def forfeiture (x : Case) := notice102D x ⋏ x .finalConviction
def hearing102D (x : Case) := priorSections x ⋏ (x .conviction ⋎ x .finalConviction)
def governmentRestitution (x : Case) := hearing102D x ⋏ x .governmentCausalLoss

def wi (x : Case) := x .willful ⋏ x .intentional ⋏ x .withoutRight
def wm (x : Case) := x .willful ⋏ x .malicious
def s103 (x : Case) := wi x ⋏ x .act103 ⋏ (x .building ⋎ x .vessel) ⋏ x .unlawfulDamagePurpose
def s104 (x : Case) := wi x ⋏ x .building ⋏ x .buildingDamage
def s104A (x : Case) := x .willful ⋏ x .withoutRight ⋏ x .goalPostViolation
def s104B (x : Case) := x .enters ⋏ x .researchInstitution ⋏ x .animalsHousedOrUsed ⋏
  neg (x .lawfulAuthority) ⋏ (x .interferenceProperty ⋎ x .interferenceAnimal) ⋏ x .willful
def s105 (x : Case) := x .willful ⋏ x .withoutRight ⋏ x .enclosureWallConduct
def arrest105 (x : Case) := s105 x ⋏ x .resourceOfficer ⋏ x .witnessed
def s106 (x : Case) := wi x ⋏ x .noLicense ⋏ x .commercialIceDamage ⋏
  (x .impedesTaking ⋎ x .diminishedValue)
def s107 (x : Case) := wi x ⋏ (x .bridgeOrCanalDamage ⋎ (x .alternate107 ⋏ x .purpose107))

-- Marine and other insurance. The maritime exception attaches to the §111A penalty.
def marinePurpose (x : Case) := x .ownerInjuryOrFraudPurpose ⋎ x .insurerInjuryOrFraudPurpose
def insurancePurpose (x : Case) := x .insurerInjuryOrFraudPurpose ⋎ x .insurerDeceptionPurpose
def s108 (x : Case) := x .vesselDestroyed ⋏ marinePurpose x
def s109 (x : Case) := (x .preparation109 ⋎ x .assistance109) ⋏
  x .intendsWillfulDestruction ⋏ marinePurpose x
def s110 (x : Case) := (x .owner110 ⋎ x .concerned110) ⋏ x .falseCargoDocument ⋏
  (x .issuedOrExhibited ⋎ x .causedIssuanceOrExhibition) ⋏ x .insurerInjuryOrFraudPurpose
def s111 (x : Case) := x .falseAffidavitOrProtest ⋏ insurancePurpose x ⋏
  ((x .seafarer111 ⋏ x .madeCausedOrSwore) ⋎ (x .concerned111 ⋏ x .procuredOrExhibited))
def deception (x : Case) := insurancePurpose x ⋏ x .falseRepresentation ⋏
  x .knowledgeOfFalsity ⋏ x .material
def presented (x : Case) := x .presentation ⋎ x .assistingPresentation
def s111A (x : Case) := x .company175 ⋏ x .policyClaim ⋏ x .writtenDocument ⋏ deception x ⋏
  (presented x ⋎ ((x .preparation ⋎ x .assistingPreparation) ⋏ x .intendedPresentation))
def appliesPenaltyA (x : Case) := s111A x ⋏ neg (s110 x ⋎ s111 x)
def s111B (x : Case) := x .issuedByInsurer ⋏ x .specialPolicy111B ⋏
  (x .policyClaim ⋎ x .policyApplication) ⋏ x .statementOrProofB ⋏ x .knowsPresentation ⋏
  presented x ⋏ deception x
def provider (x : Case) := x .attorney ⋎ x .healthProfessional112 ⋎ x .healthPracticeOwner ⋎
  x .apparentProvider ⋎ x .providerRepresentative
def runner (x : Case) := provider x ⋏ x .pecuniaryBenefit ⋏ (x .procurement ⋎ x .attemptedProcurement) ⋏
  x .providerDirectionOrCooperation ⋏ x .providerFraudPurpose ⋏
  neg (x .publicMedia ⋎ x .authorizedReferral)
def s111C (x : Case) := runner x ⋏ (x .knowinglyActs ⋎ x .knowinglyEngagesAnother) ⋏
  x .intendedFraudAgainstInsuredOrCarrier

def s112 (x : Case) := wm x ⋏ x .animalOfAnother ⋏
  (x .coveredInjury112 ⋎ (x .alternative112 ⋏ x .specificPurpose112))
def aggravated (x : Case) := x .sunday ⋎ x .disguise ⋎ (x .secret ⋏ x .nighttime)
def s113 (x : Case) := x .willful ⋏ neg (x .ownerLicense) ⋏
  ((x .landOfAnother ⋏ (x .coveredWood ⋎ x .coveredMaterial ⋎ x .coveredCrop ⋎ x .coveredPlant)) ⋎
  (x .wharfOrLandingGoodsTaken ⋏ neg (x .interestInGoods)))
def s114 (x : Case) := ((wm x ⋎ x .wanton) ⋏ x .glassAnotherBuilding) ⋎
  (wm x ⋏ (x .fenceOfAnother ⋎ (x .gateOrBarrierAct ⋏ x .leftOpenOrDown))) ⋎
  (x .malicious ⋏ x .injuriousSeveranceFromAnother)
def s115 (x : Case) := wm x ⋏ x .enters ⋏ x .site115 ⋏
  (x .plantAct115 ⋎ x .takesFruitOrFlower) ⋏ neg (x .ownerConsent)
def s116A (x : Case) := x .listedWildPlant ⋏
  (((x .uproots ⋎ (x .plantInjury ⋏ neg (x .reasonablyNecessaryForFlower))) ⋏
    (x .publicSite ⋎ (x .landOfAnother ⋏ neg (x .writtenAuthority)))) ⋎
   (x .commercialAct116A ⋏ x .unlawfulOrigin ⋏ (x .knowsOrigin ⋎ x .reasonOrigin)))
def s117 (x : Case) := wi x ⋏ x .enters ⋏ x .improvedLand117 ⋏ x .landOfAnother ⋏ x .purpose117
def s118 (x : Case) := x .livestockCustody ⋏ x .willful ⋏ x .permitsAccess118 ⋏ x .site118 ⋏
  x .authorizedByOwnerOrOccupant ⋏ (x .writtenProhibition ⋎ x .postedProhibition)
def researchException (x : Case) := (x .publicResearchState ⋎ x .publicResearchUSDA) ⋏ x .suppressionPurpose
def s119 (x : Case) := (x .classified132 ⋏ x .knowingConduct119 ⋏ neg (researchException x)) ⋎
  (x .validRegulation132 ⋏ x .knowingQuarantineViolation)

def applies (x : Case) : Nat → T
| 1742 => a102 x
| 1743 => b102 x
| 1744 => c102 x
| 1745 => sectionA x
| 1746 => sectionB x
| 1747 => sectionC x
| 1748 => s103 x
| 1749 => s104 x
| 1750 => s104B x ⋏ x .malicious
| 1751 => s104B x ⋏ neg (x .malicious)
| 1752 => s107 x
| 1753 => s108 x
| 1754 => s109 x
| 1755 => s110 x
| 1756 => s111 x
| 1757 => s111A x
| 1758 => s111B x
| 1759 => s111C x
| 1760 => s112 x ⋏ neg (x .prior112)
| 1761 => s112 x ⋏ x .prior112
| 1762 => s113 x ⋏ neg (aggravated x)
| 1763 => s113 x ⋏ aggravated x
| 1764 => s114 x
| 1765 => s115 x
| 1766 => s117 x ⋏ neg (aggravated x)
| 1767 => s117 x ⋏ aggravated x
| 1768 => s119 x
| _ => u
end MAInterference
