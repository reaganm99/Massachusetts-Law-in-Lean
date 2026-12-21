import Std
namespace MACustody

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

-- Inputs are judicial or evidentiary findings for the same event and actors.
inductive F where
| coveredPlace | usefulConveyance | aidIntent | assistanceInEndeavor
| criminalCustody | rescueOrAttempt | forceOrFraud | sentencedState | chargedFelony
| sentencedElsewhereListed | chargedMisdemeanor | lawfulTownJail | escape
| penalPrisoner | heldCourt | civil123A | committedByOrder
| weekend6A | sentenceBegun | sentenceUnfinished | temporarilyReleased | release90A
| institutionOrGrounds | courtOrGrounds | inOfficerTransit | left | intentional | unauthorized
| overtAct | attemptIntent | knowing | monitorActOrAttempt | returnDue | nonreturn | unjustified
| lawfulCustodian | assistsEscapeOrAttempt | penalEmployee | confinedConvict
| voluntarilyAllowsEscape | consentsEscape | jailerOrOfficer | negligentEscape
| willful | refusesReceipt | lawfulCommitment | crimeOrProcess
| maInstitution | employed | contractor | workNexus | confinedThere | directControl
| relations | intentionalInappropriateContact | assertedConsent
| processOfficer | lawfulDirectedProcess | apprehendOrConfine | chargedOrConvicted
| corrupt | refuses | omissionOrDelay | resultingEscape
| commonwealthRequest | listedOfficer | criminalDuty | peaceKeeping | peaceApprehension
| civilEscapeOrRescue | neglects | justiceRequestApprehension | breachSeen | otherOffenseSeenCompetent
| justiceKnown | justiceDeclared
| alcohol138 | transfer | confined | inListedCustody | possessionInPrecincts | intentToPass
| appointedDoctor | publicInmateOrPatient | underPublicControl | personalUseIntent | authorizedDoctor
| drugOrArticle | prisonerListed28 | permission28 | listedInstitution30 | disruption
| seeksAttention | inmateCommunication | officerPermission
| article | deliveryOrProcurement | possession | confinedInmate | depositCovered
| intentInmateObtains | receivesFromInmate | intentTransferOut | violatesRules
| officerKnowledge | permission31 | correctionalInmate | returnsFurlough | returnsWork
| prohibitedCategory31 | conductOrAttempt31
| policeBoxPurpose | policeInterference | policeUnauthorized | firePurpose | wanton | withoutCause
| highwayPurpose | highwayInterference | highwayUnauthorized | highwayWantonPurpose
| firefighter | fightingForce | lawfulDuty | interference
| police | uniform | credentialsShown | knowsPolice | regularDuties | goodFaithJudgment
| seizure | arrestPurpose | understoodByArrestee | complete | reasonableArrestNotice
| knowsPreventionOrAttempt | forceOrThreat | otherMeans | substantialRisk | excessiveForceEvidence
| noExcess | noReasonableBelief | avoidanceFailure | responseExcess | illegalArrest
| newLaw | impersonation | listed33 | federal33 | actsAsSuch | demandsAid
| inspection | holdsOutLicensed | licensed
| disguise | obstructPurpose | intimidationOrHindrance | protectedRight
| postArrest | enforcementRecipient | falseName | falseOtherListed | falseRequestedId
| previousDifferentName | dishonestPurpose | priorNotDisclosed
| felonyKnowledge | acceptsBenefit | acceptsPromise | expressOrImpliedAgreement
| concealOrCompound | noProsecution | noEvidence | deathOrLife
| falseWritten | perjuryNotice | policeOrRegistry | vehicleTheftOrConversion | repeat39
deriving BEq, DecidableEq, Repr
abbrev Case := F → T
def aid15 (x : Case) :=
  (x .coveredPlace ⋏ ((x .usefulConveyance ⋏ x .aidIntent) ⋎ x .assistanceInEndeavor)) ⋎
  (x .criminalCustody ⋏ x .rescueOrAttempt ⋏ x .forceOrFraud)
def porter (x : Case) := x .weekend6A ⋏ x .sentenceBegun ⋏ x .sentenceUnfinished ⋏ x .temporarilyReleased
def status16 (x : Case) :=
  x .penalPrisoner ⋎ x .heldCourt ⋎ x .civil123A ⋎ x .committedByOrder ⋎ porter x
def departure (x : Case) :=
  (x .institutionOrGrounds ⋎ x .courtOrGrounds ⋎ x .inOfficerTransit) ⋏ x .unauthorized ⋏
    ((x .left ⋏ x .intentional) ⋎ (x .overtAct ⋏ x .attemptIntent))
def escape16 (x : Case) :=
  status16 x ⋏ (departure x ⋎ (x .knowing ⋏ x .monitorActOrAttempt) ⋎
    ((x .release90A ⋎ x .temporarilyReleased) ⋏ x .returnDue ⋏ x .nonreturn ⋏ x .unjustified))
def section23 (x : Case) (bothRequireCause : Bool) :=
  x .processOfficer ⋏ x .lawfulDirectedProcess ⋏ x .apprehendOrConfine ⋏ x .chargedOrConvicted ⋏
  x .willful ⋏ x .corrupt ⋏ ((x .refuses ⋏ (if bothRequireCause then x .resultingEscape else y)) ⋎
    (x .omissionOrDelay ⋏ x .resultingEscape))
def barredExcuse25 (x : Case) := x .justiceKnown ⋎ x .justiceDeclared
def transfer28 (x : Case) (permissionBoth : Bool) :=
  x .drugOrArticle ⋏ (((x .transfer ⋏ x .prisonerListed28) ⋏
    (if permissionBoth then neg (x .permission28) else y)) ⋎
    (x .possessionInPrecincts ⋏ x .intentToPass ⋏ neg (x .permission28)))
def article31 (x : Case) (requireBothAbsent : Bool) :=
  x .article ⋏ x .violatesRules ⋏
    (if requireBothAbsent then neg (x .officerKnowledge) ⋏ neg (x .permission31)
     else neg (x .officerKnowledge ⋏ x .permission31)) ⋏
    ((x .confinedInmate ⋏ (x .deliveryOrProcurement ⋎ (x .possession ⋏ x .intentToPass))) ⋎
     (x .depositCovered ⋏ x .intentInmateObtains) ⋎ (x .receivesFromInmate ⋏ x .intentTransferOut))
def highway32 (x : Case) := x .highwayPurpose ⋎ x .highwayInterference ⋎ x .highwayUnauthorized ⋎
    (x .highwayWantonPurpose ⋏ x .wanton ⋏ x .withoutCause)
def color (x : Case) := x .regularDuties ⋏ x .goodFaithJudgment
def phase (x : Case) := x .seizure ⋏ x .arrestPurpose ⋏ x .understoodByArrestee ⋏ neg (x .complete)
def defenseScreen (x : Case) := neg (x .excessiveForceEvidence) ⋎ x .noExcess ⋎ x .noReasonableBelief ⋎ x .avoidanceFailure ⋎ x .responseExcess
def resist (x : Case) :=
  phase x ⋏ x .police ⋏ (x .uniform ⋎ x .credentialsShown) ⋏ color x ⋏
  x .knowsPolice ⋏ x .reasonableArrestNotice ⋏ x .knowsPreventionOrAttempt ⋏
  (x .forceOrThreat ⋎ (x .otherMeans ⋏ x .substantialRisk)) ⋏ defenseScreen x
def compound (x : Case) := x .felonyKnowledge ⋏ (x .acceptsBenefit ⋎ x .acceptsPromise) ⋏
  x .expressOrImpliedAgreement ⋏ (x .concealOrCompound ⋎ x .noProsecution ⋎ x .noEvidence)
def report39 (x : Case) :=
  x .knowing ⋏ x .falseWritten ⋏ x .perjuryNotice ⋏ x .policeOrRegistry ⋏ x .vehicleTheftOrConversion
def priorDifference (x : Case) := x .previousDifferentName ⋏ x .priorNotDisclosed
def now33 (ymd : Nat) := test (ymd ≥ 20251125)
def applies (x : Case) : Nat → T
| 1874 => aid15 x ⋏ (x .sentencedState ⋎ x .chargedFelony)
| 1875 => aid15 x ⋏ x .sentencedElsewhereListed
| 1876 => aid15 x ⋏ x .chargedMisdemeanor
| 1877 => x .lawfulTownJail ⋏ x .escape
| 1878 => escape16 x
| 1879 => x .lawfulCustodian ⋏ x .assistsEscapeOrAttempt
| 1880 => x .penalEmployee ⋏ x .confinedConvict ⋏ (x .voluntarilyAllowsEscape ⋎ x .consentsEscape)
| 1881 => x .jailerOrOfficer ⋏ ((x .criminalCustody ⋏ x .negligentEscape) ⋎
  (x .willful ⋏ x .refusesReceipt ⋏ x .lawfulCommitment ⋏ x .crimeOrProcess))
| 1882 => x .maInstitution ⋏ (x .employed ⋎ x .contractor) ⋏ x .workNexus ⋏
  (x .confinedThere ⋎ x .directControl) ⋏ (x .relations ⋎ x .intentionalInappropriateContact)
| 1883 => section23 x false
| 1884 => x .commonwealthRequest ⋏ x .listedOfficer ⋏
  (x .criminalDuty ⋎ x .peaceKeeping ⋎ x .peaceApprehension ⋎ x .civilEscapeOrRescue) ⋏
  (x .neglects ⋎ x .refuses)
| 1885 => x .justiceRequestApprehension ⋏ (x .breachSeen ⋎ x .otherOffenseSeenCompetent) ⋏
  (x .neglects ⋎ x .refuses)
| 1886 => x .alcohol138 ⋏ neg (x .appointedDoctor) ⋏
  ((x .transfer ⋏ (x .confined ⋎ x .inListedCustody)) ⋎ (x .possessionInPrecincts ⋏ x .intentToPass))
| 1887 => x .alcohol138 ⋏ neg (x .authorizedDoctor) ⋏
  ((x .transfer ⋏ (x .publicInmateOrPatient ⋎ x .underPublicControl)) ⋎
   (x .possessionInPrecincts ⋏ (x .intentToPass ⋎ x .personalUseIntent)))
| 1888 => transfer28 x true
| 1889 => x .listedInstitution30 ⋏ ((x .willful ⋏ x .disruption) ⋎ x .seeksAttention ⋎
  (x .inmateCommunication ⋏ neg (x .officerPermission)))
| 1890 => article31 x false
| 1891 => x .correctionalInmate ⋏ (x .returnsFurlough ⋎ x .returnsWork) ⋏
  x .prohibitedCategory31 ⋏ x .conductOrAttempt31
| 1892 => x .policeBoxPurpose ⋎ x .policeInterference ⋎ x .policeUnauthorized ⋎
  (x .firePurpose ⋏ x .wanton ⋏ x .withoutCause)
| 1893 => x .willful ⋏ (x .firefighter ⋎ x .fightingForce) ⋏ x .lawfulDuty ⋏ x .interference
| 1894 => resist x
| 1895 => x .impersonation ⋏ (x .listed33 ⋎ (x .newLaw ⋏ x .federal33)) ⋏ (x .actsAsSuch ⋎ x .demandsAid)
| 1896 => neg (x .licensed) ⋏ (x .inspection ⋎ x .holdsOutLicensed)
| 1897 => x .disguise ⋏ (x .obstructPurpose ⋎ (x .intimidationOrHindrance ⋏ (x .lawfulDuty ⋎ x .protectedRight)))
| 1898 => x .postArrest ⋏ x .dishonestPurpose ⋏ x .enforcementRecipient ⋏ x .knowing ⋏ x .willful ⋏
  (x .falseName ⋎ x .falseOtherListed ⋎ x .falseRequestedId)
| 1899 => compound x ⋏ x .deathOrLife
| 1900 => compound x ⋏ neg (x .deathOrLife)
| 1901 => report39 x ⋏ neg (x .repeat39)
| 1902 => report39 x ⋏ x .repeat39
| _ => u
end MACustody
