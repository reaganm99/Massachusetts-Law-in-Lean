import Std


namespace Welfare272
abbrev T := Option Bool
def y : T := some true
def n : T := some false
def both : T → T → T
  | some false, _ | _, some false => n
  | some true, some true => y
  | _, _ => none
def alt : T → T → T
  | some true, _ | _, some true => y
  | some false, some false => n
  | _, _ => none
def every (xs : List T) := xs.foldr both y
def anyOf (xs : List T) := xs.foldr alt n
def neg (v : T) := v.map Bool.not
def atLeast (a : Option Nat) (k : Nat) := a.map fun x => decide (k ≤ x)

-- All amounts in cents. A missing amount is not a zero.
def above (a : Option Nat) (k : Nat) := atLeast a (k+1)
def money (p : Prop) [Decidable p] : T := some (decide p)
def consensus (flag yes no : T) : T :=
  if yes == no then yes else match flag with | some true => yes | some false => no | none => none

def interval (x a b : Nat) := money (a ≤ x ∧ x ≤ b)
def agree (x z : T) := if x == z then x else none



-- Statutory time units. Years use anniversaries; a month of imprisonment
-- alone is fixed at 30 days (c.4 §7 cl.19). No invented 30-month local cap.
def jailMonths (k : Nat) : Nat := 30*k
def leap (year : Nat) : Bool :=
  year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
def yearDays (year : Nat) := if leap year then 366 else 365
def sumYears (first : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => sumYears first k + yearDays (first+k)
-- For a valid date other than Feb 29, an anniversary span contains
-- this year's leap day iff its start was in January or February.
structure Start where
  year : Nat
  afterFebruary : Bool
  leapDay : Bool
def anniversary (s : Start) (k : Nat) : Option Nat :=
  if s.leapDay then none else some (sumYears (if s.afterFebruary then s.year+1 else s.year) k)
def withinYears (s : Start) (days k : Nat) := atLeast (anniversary s k) days
def underTwoAndHalf (s : Start) (days : Nat) (judicialCapDays : Option Nat) :=
  -- No rule equating a fractional year and a multiple of statutory months.
  if withinYears s days 2 == y then y
  else if withinYears s days 3 == n then n
  else atLeast judicialCapDays days

-- Distinguish statutory predicates and judicial limits from criminal judgments.
def under (age : Option Nat) (k : Nat) := neg (atLeast age k)
def minor58 (ageYears : Option Nat) (employs hasCareOrCustody permitsEmployment : T) :=
  both (under ageYears 15) (alt employs (both hasCareOrCustody permitsEmployment))
def sentenceGate61 (documentedFormer140Discharge laterConviction53
    offenseAfterPriorConviction _sameCounty : T) :=
  every [documentedFormer140Discharge,laterConviction53,offenseAfterPriorConviction]
def available61 (documentedFormer140Discharge laterConviction53
    offenseAfterPriorConviction continuingAuthority : T) :=
  both (sentenceGate61 documentedFormer140Discharge laterConviction53 offenseAfterPriorConviction none)
    continuingAuthority
def studentDelinquencyBar53b (subsectionB schoolPupil schoolOrEvent : T) :=
  every [subsectionB,schoolPupil,schoolOrEvent]
def count62 (complaintSpecificallyCharges provedCommonNightwalking
    abroadAtNight qualifyingSolicitation : T) (priorConvictionsSameProved : Option Nat) :=
  every [complaintSpecificallyCharges,provedCommonNightwalking,abroadAtNight,
    qualifyingSolicitation,atLeast priorConvictionsSameProved 2]
def alternatePlacement62 (designatedInStatute continuingAuthority : T) :=
  both designatedInStatute continuingAuthority

structure Circumstances where
  ageYears : Option Nat
  ownTownCharity : T
  roving : T
  begging : T
  noLaborOrVisibleSupport : T
  nonresidentSolicitation : T
  otherStatutoryEvidence : T
def primaFacie63 (c : Circumstances) :=
  alt c.nonresidentSolicitation c.otherStatutoryEvidence
def scope63 (c : Circumstances) :=
  every [atLeast c.ageYears 17,neg c.ownTownCharity,c.roving]
def text63 (c : Circumstances) :=
  both (scope63 c) (alt c.begging c.noLaborOrVisibleSupport)
def afterAlegata63 (c : Circumstances) (remainingConstitutionalAuthority : T) :=
  every [scope63 c,c.begging,remainingConstitutionalAuthority]
def aggravator64 (unauthorizedEntry injuryOrThreatInside willful malicious
    otherThreat coveredStatus : T) :=
  anyOf [unauthorizedEntry,both injuryOrThreatInside (alt willful malicious),otherThreat,coveredStatus]
def aggravated64 (c : Circumstances) (authority aggravation : T) :=
  both (afterAlegata63 c authority) aggravation
def referral64 (status independent269Violation : T) := both status independent269Violation
def text66 (wanderingBegging publicOrDoorConduct purpose notLicensed not63 : T) :=
  both (alt wanderingBegging (both publicOrDoorConduct purpose)) (alt notLicensed not63)
def afterBenefit66 (text : T) := both text n
def text68 (actualListedPriorConviction suspiciousConduct listedLocation : T) :=
  every [actualListedPriorConviction,suspiciousConduct,listedLocation]
def afterAlegata68 (text : T) := both text n
def derivativeAuthority (operativeOffense statutoryOfficer otherLegalAuthority : T) :=
  every [operativeOffense,statutoryOfficer,otherLegalAuthority]

def civil70 (sheriff deputy constable takesDeceased mesne execution : T) :=
  every [anyOf [sheriff,deputy,constable],takesDeceased,alt mesne execution]
def remains71 (humanRemains authorized substantiveAct willful aid knowing
    accessoryBefore accessoryAfter : T) :=
  every [humanRemains,neg authorized,anyOf [both substantiveAct willful,both aid knowing,
    accessoryBefore,accessoryAfter]]
def dealings72 (humanBody buys sells possesses transactionPurpose : T) :=
  both humanBody (anyOf [buys,sells,both possesses transactionPurpose])
structure Memorial where
  listedMemorial : T
  protectiveOrOrnamental : T
  listedDamageOrRemoval : T
  plantWithinEnclosure : T
  listedPlantAct : T
  willful : T
  disturbingContents : T
  wanton : T
  malicious : T
def memorial73 (m : Memorial) :=
  anyOf [every [alt m.listedMemorial m.protectiveOrOrnamental,m.listedDamageOrRemoval,m.willful],
    every [m.plantWithinEnclosure,m.listedPlantAct,m.willful],
    both m.disturbingContents (alt m.wanton m.malicious)]
def restitution73 (conviction : T) := conviction
structure Marker where
  commemorativeDesign : T
  veteran : T
  police : T
  fire : T
  stolen : T
  known : T
  shouldKnow : T
def qualifying73B (m : Marker) :=
  every [m.commemorativeDesign,anyOf [m.veteran,m.police,m.fire],m.stolen,alt m.known m.shouldKnow]
def sale73B (m : Marker) (sale attempt : T) := both (qualifying73B m) (alt sale attempt)
def receiptPenalty73B (m : Marker) (receivedOrRetained disposed
    intentReturnToListedRecipient actualReturnToListedRecipient : T) :=
  both (qualifying73B m) (alt (both receivedOrRetained (neg intentReturnToListedRecipient))
    (both disposed (neg actualReturnToListedRecipient)))
def remove75 (withoutAuthority listedToken removed listedBurialSite : T) :=
  every [withoutAuthority,listedToken,removed,listedBurialSite]
def easement76 (listedPublicWork coveredOwner burialEnclosure specialStatute priorConsent : T) :=
  every [listedPublicWork,coveredOwner,burialEnclosure,neg specialStatute,neg priorConsent]

-- §77. Abstract legal characterizations only. Knowledge and purpose on the
-- permission clause, deliberate omission for deprivation, distinct theories.
structure Care where
  animal : T
  owner : T
  possessor : T
  chargeOrCustody : T
  necessaryNeedMissing : T
  deliberateOmission : T
  unjustified : T
  grantedPermission : T
  awareOfUnnecessarySuffering : T
  intendedSuffering : T
def responsible (c : Care) := anyOf [c.owner,c.possessor,c.chargeOrCustody]
def deprivation77 (c : Care) :=
  every [c.animal,c.chargeOrCustody,c.necessaryNeedMissing,c.deliberateOmission,c.unjustified]
def authorization77 (c : Care) :=
  every [c.animal,responsible c,c.grantedPermission,c.awareOfUnnecessarySuffering,c.intendedSuffering]
structure Cruelty where
  listedDirectAct : T
  causedOrProcured : T
  deliberateAct : T
  coveredContestUse : T
  cruelUse : T
  fishingException : T
  unnecessaryCrueltyInflicted : T
  cruelWorkWhileUnfit : T
  willfulAbandonment : T
  carriageOrCausation : T
  cruelCarriage : T
  possibleDanger : T
def offense77 (c : Care) (f : Cruelty) :=
  both c.animal (anyOf [
    both (alt f.listedDirectAct f.causedOrProcured) f.deliberateAct,
    every [f.coveredContestUse,f.cruelUse,neg f.fishingException],
    every [c.chargeOrCustody,f.unnecessaryCrueltyInflicted,f.deliberateAct],
    deprivation77 c,authorization77 c,
    both (responsible c) (anyOf [f.cruelWorkWhileUnfit,f.willfulAbandonment,
      both f.carriageOrCausation (alt f.cruelCarriage f.possibleDanger)])])
def concurrent77 (under77 : T) := under77
def forfeiture77 (citation : String) (convicted animalBasis : T) :=
  every [convicted,animalBasis,some (["77","77A","77C","78","78A","79A","79B","80A","80B",
    "80C","80D","80E","80E1/2","80F","86","86A","86B","94"].contains citation)]
def employmentBar77 (convictedCruelty requiresAnimalContact : T) :=
  both convictedCruelty requiresAnimalContact
def police77A (coveredAnimal departmentOwned willful mistreatment interference lawfulDuty : T) :=
  every [coveredAnimal,departmentOwned,willful,alt mistreatment (both interference lawfulDuty)]
def arrest77A (offense authorizedOfficer inPresence : T) := every [offense,authorizedOfficer,inPresence]
structure Exhibition where
  wildAnimal : T
  exhibits : T
  sponsors : T
  attractTrade : T
  listedVenue : T
  zoo : T
  theaterOrCircus : T
  educational : T
  wildAnimalFarm : T
def exhibit77B (e : Exhibition) :=
  every [e.wildAnimal,alt e.exhibits e.sponsors,e.attractTrade,e.listedVenue,
    neg (anyOf [e.zoo,e.theaterOrCircus,e.educational,e.wildAnimalFarm])]
def separateReview131 (coveredSpecies travelingPerformance : T) :=
  both coveredSpecies travelingPerformance
structure Horse where
  unfitUnderCrueltyLaw : T
  licensedAuctioneer : T
  publicAuctionActivity : T
  privateSale : T
  publicWayConduct : T
  qualifyingHumaneOrMedicalPurpose : T
def unfit78 (h : Horse) :=
  let sales := alt (both h.licensedAuctioneer h.publicAuctionActivity) h.privateSale
  let regular := alt sales (both h.publicWayConduct (neg h.qualifyingHumaneOrMedicalPurpose))
  let broad := both (alt sales h.publicWayConduct) (neg h.qualifyingHumaneOrMedicalPurpose)
  both h.unfitUnderCrueltyLaw (agree regular broad)
def protectedPurchase78 (incorporatedHumaneSociety statutoryPurpose : T) :=
  both incorporatedHumaneSociety statutoryPurpose
def licenseLoss78 (h : Horse) := both h.licensedAuctioneer (unfit78 h)
def foal78A (ageCalendarMonths : Option Nat) (sale offer otherDisposal accompaniedByDam exceptedPurpose : T) :=
  every [under ageCalendarMonths 5,anyOf [sale,offer,otherDisposal],neg accompaniedByDam,neg exceptedPurpose]
def route79A (specifiedAct specifiedPurpose direct causes knowingPermission
    premisesRelation assists present : T) :=
  every [specifiedAct,specifiedPurpose,anyOf [direct,both premisesRelation (alt causes knowingPermission),
    assists,present]]
def evidence79A (specifiedFinding additionalCondition premisesOrCustody : T) :=
  every [specifiedFinding,additionalCondition,premisesOrCustody]

-- §80½(b)-(f). No procedural or technical details.
structure ProtectedAnimal where
  dogOrCat : T
  coveredProcedureAndResult : T
  performed : T
  caused : T
  licensedPerformer112 : T
  necessaryForIllnessDiseaseInjury : T
  necessaryForCongenitalCondition : T
  causesOrMayCauseHarm : T
  reliesOnLicensedOpinionOfNecessity : T
def medical80 (a : ProtectedAnimal) :=
  alt a.necessaryForIllnessDiseaseInjury (both a.necessaryForCongenitalCondition a.causesOrMayCauseHarm)
def professional80 (a : ProtectedAnimal) := both a.licensedPerformer112 (medical80 a)
def reliance80 (a : ProtectedAnimal) := both a.caused a.reliesOnLicensedOpinionOfNecessity
def route80 (a : ProtectedAnimal) :=
  every [a.dogOrCat,a.coveredProcedureAndResult,alt a.performed a.caused]
def parsed80 (a : ProtectedAnimal) :=
  both (route80 a) (neg (alt (professional80 a) (reliance80 a)))
def narrow80 (a : ProtectedAnimal) :=
  both (route80 a) (neg (both a.licensedPerformer112 (alt (medical80 a) (reliance80 a))))
def cautious80 (a : ProtectedAnimal) := agree (parsed80 a) (narrow80 a)
def collateral80 (violation courtOrder : T) := both violation courtOrder
def records80 (yearsAfterLastContact : Option Nat) (allFieldsKept : T) :=
  both (atLeast yearsAfterLastContact 4) allFieldsKept
def annual80 (board : Bool) (monthDay : Option Nat) :=
  monthDay.map fun d => decide (d ≤ (if board then 301 else 330))
def discipline80 (licensed anyProvisionViolated : T) := both licensed anyProvisionViolated

structure Stable where
  city : T
  coveredAnimals : T
  upper : T
  groundCount : Option Nat
  totalAtOneTime : Option Nat
  sprinkler : T
  twoOpposedToStreet : T
  twoClear : T
  suitablyApart : T
  safeGrade : T
  chiefApproval : T
  inCharge : T
  weeklyUseEach : T
  constantWatch : T
def lacksSystem (s : Stable) := both s.coveredAnimals (neg s.sprinkler)
def section86 (s : Stable) :=
  every [neg s.city,lacksSystem s,s.upper,neg s.twoOpposedToStreet]
def requirement86A (s : Stable) :=
  every [s.city,lacksSystem s,alt s.upper (above s.groundCount 6)]
def section86A (s : Stable) :=
  both (requirement86A s)
    (alt (neg (every [s.twoClear,s.suitablyApart,s.safeGrade,s.chiefApproval]))
      (both s.inCharge (neg s.weeklyUseEach)))
def requirement86B (s : Stable) := every [s.city,lacksSystem s,above s.totalAtOneTime 15]
def section86B (s : Stable) := both (requirement86B s) (neg s.constantWatch)
def section86C (s : Stable) (coveredPossession protectedRoom : T) :=
  every [alt (requirement86A s) (requirement86B s),coveredPossession,neg protectedRoom]
def deficient86D (units water sand : Nat) := money (water < 4*units ∨ sand < units)
def section86D (s : Stable) (area water sand : Nat) (allOtherRequirements : T) :=
  let low := deficient86D (area/1000) water sand
  let high := deficient86D ((area+999)/1000) water sand
  every [s.city,lacksSystem s,alt (agree low high) (neg allOtherRequirements)]
def order86E (s : Stable) (properOfficial reasonableHours withinJurisdiction
    coveredLocation fireRisk served : T) :=
  every [s.city,properOfficial,reasonableHours,withinJurisdiction,coveredLocation,fireRisk,served]
def default86F (effectiveOrder refusal unreasonableNeglect : T) :=
  both effectiveOrder (alt refusal unreasonableNeglect)

def birds87 (qualifyingUse actualOrParticipation premisesLet knowingPermit wildGame : T) :=
  both (neg wildGame) (anyOf [qualifyingUse,actualOrParticipation,premisesLet,knowingPermit])
def fights94 (coveredPossession intendedEvent promotes transfer specifiedPurpose
    breedingRole intendedOffspring : T) :=
  anyOf [both coveredPossession intendedEvent,promotes,both transfer specifiedPurpose,
    both breedingRole intendedOffspring]
def attendance95 (atPreparations intentToAttend actuallyPresent aids contributes : T) :=
  anyOf [both atPreparations intentToAttend,actuallyPresent,aids,contributes]

-- §92A and §98 have related but distinct protected categories.
structure Place where
  openPublic : T
  acceptsPublic : T
  solicitsPublic : T
  sexOnlyFitness : T
  bonaFideHealthPurpose : T
  governmentFunds : T
  federalSpecifiedPurpose : T
  exclusiveRoomPortion : T
  qualifyingSegregatedFacility : T
def publicPlace (p : Place) := both p.openPublic (alt p.acceptsPublic p.solicitsPublic)
def sexException (p : Place) :=
  anyOf [every [p.sexOnlyFitness,p.bonaFideHealthPurpose,neg p.governmentFunds],
    p.federalSpecifiedPurpose,p.exclusiveRoomPortion,p.qualifyingSegregatedFacility]
structure Ground where
  raceOrColor : T := n
  religiousCreed : T := n
  sex : T := n
  genderIdentity : T := n
  coveredOrientation : T := n
  hearingVisionDisability : T := n
  additional92AClassSectDenomination : T := n
  nationality : T := n
  nationalOrigin : T := n
  ancestry : T := n
def shared (p : Place) (g : Ground) :=
  anyOf [g.raceOrColor,g.religiousCreed,both g.sex (neg (sexException p)),g.genderIdentity,
    g.coveredOrientation,g.hearingVisionDisability]
def protected92 (p : Place) (g : Ground) :=
  anyOf [shared p g,g.additional92AClassSectDenomination,g.nationality]
def protected98 (p : Place) (g : Ground) := anyOf [shared p g,g.nationalOrigin,g.ancestry]
def notice92A (p : Place) (g : Ground) (listedRole publishesOrCauses
    protectedEnjoyment intended actual : T) :=
  every [publicPlace p,protected92 p g,listedRole,publishesOrCauses,protectedEnjoyment,alt intended actual]
def identityAccess92A (p : Place) (listedRole lawfullySeparates deniedConsistentAccess : T) :=
  every [publicPlace p,listedRole,lawfullySeparates,deniedConsistentAccess]
def aid92A (violation aidInciteOrCause : T) := both violation aidInciteOrCause
def section98 (p : Place) (g : Ground) (admissionOrTreatment discrimination
    actsDirectly aidsOrIncites compelledExpressionUnderHurley : T) :=
  every [publicPlace p,protected98 p g,admissionOrTreatment,discrimination,alt actsDirectly aidsOrIncites,
    neg compelledExpressionUnderHurley]
def civil98 (violation aggrieved damages151B : T) (forfeitureDollars defendantsRecoveredAgainstForOneAct : Nat) :=
  every [violation,aggrieved,damages151B,money (forfeitureDollars ≥ 300 ∧ defendantsRecoveredAgainstForOneAct = 1)]
def text98C (publishes falseWriting groupInMA enumeratedGround maliciousIntent : T) :=
  every [publishes,falseWriting,groupInMA,enumeratedGround,maliciousIntent]
def charge98C (statutory privileged nonmalicious attorneyGeneral properDistrictAttorney
    constitutionalAuthority : T) :=
  every [statutory,neg privileged,neg nonmalicious,alt attorneyGeneral properDistrictAttorney,
    constitutionalAuthority]

-- Additional statutory gates beyond the charging catalog.
def exempt73A (accepted rulesComplied removalForRepairOrReproduction memorialObject
    communitySponsored educational professionallyDirected : T) :=
  every [accepted,rulesComplied,removalForRepairOrReproduction,memorialObject,
    communitySponsored,educational,professionallyDirected]
def operative73 (m : Memorial) (qualifyingRemovalOnly : T) :=
  both (memorial73 m) (neg qualifyingRemovalOnly)
def section74 (wrongful damageToProtectedObject coveredByPreceding otherListedDesecration : T) :=
  both wrongful (alt (both damageToProtectedObject (neg coveredByPreceding)) otherListedDesecration)
def titleEvidence74 (burialUseAndOccupation : T) := burialUseAndOccupation
def listed79 (citation : String) :=
  some (["266/112","77","77A","77B","78","78A","79A","80½","80A","80B","80C","80D","80E",
    "80E1/2","80F","80G","80H","80I","81","85A","85B","87","94","95"].contains citation)
def agentAttribution79 (citation : String) (businessEntity agentOrServant animalNexus : T) :=
  every [listed79 citation,businessEntity,agentOrServant,animalNexus]
def entityFine79 (citation : String) (businessEntity violation fineAsProvided : T) :=
  every [listed79 citation,businessEntity,violation,fineAsProvided]
def show79B (showInMA specifiedCondition approvedAffidavitFiled allDetails
    lawfulOutOfState residentOwned : T) :=
  every [showInMA,specifiedCondition,neg (every [approvedAffidavitFiled,allDetails,
    lawfulOutOfState,residentOwned])]
def falseNotice96 (willful specifiedFalseNotice sentPublisher forPublication : T) :=
  every [willful,specifiedFalseNotice,sentPublisher,forPublication]
def showCause97A (complaint documentAttached localNexus allegedDebtUse processResemblance : T) :=
  every [complaint,documentAttached,localNexus,allegedDebtUse,processResemblance]
def guide98A (qualified accompanied coveredVenue unequalAccess additionalFare : T) :=
  every [qualified,accompanied,coveredVenue,alt unequalAccess additionalFare]
def recovery98A (aggrieved damages151B : T) (amount : Nat) :=
  every [aggrieved,damages151B,money (amount ≥ 100)]
def public98B (knowing willful discrimination publicEmployment publicBenefit enumeratedGround : T) :=
  every [knowing,willful,discrimination,alt publicEmployment publicBenefit,enumeratedGround]

inductive Site | noCustody | general | house | jail | state deriving DecidableEq
inductive Monetary | noneDue | fine | forfeiture deriving DecidableEq
structure Sentence where
  site : Site
  days : Nat
  monetary : Monetary
  dollars : Nat
  suspended : T
def financial (s : Sentence) (kind : Monetary) (lo hi : Nat) :=
  money (s.monetary = kind ∧ lo ≤ s.dollars ∧ s.dollars ≤ hi)
def noMoney (s : Sentence) := financial s .noneDue 0 0
def noCustody (s : Sentence) := money (s.site = .noCustody ∧ s.days = 0)
def monetaryOnly (s : Sentence) (kind : Monetary) (lo hi : Nat) :=
  both (noCustody s) (financial s kind lo hi)
def monthsOnly (s : Sentence) (lo hi : Nat) :=
  both (noMoney s) (money (s.site = .general ∧ 0 < s.days ∧ jailMonths lo ≤ s.days ∧ s.days ≤ jailMonths hi))
def termYears (s : Sentence) (site : Site) (start : Start) (k : Nat) :=
  both (money (s.site = site ∧ 0 < s.days)) (withinYears start s.days k)
def yearsOnly (s : Sentence) (site : Site) (start : Start) (k : Nat) :=
  both (noMoney s) (termYears s site start k)

def fine (s : Sentence) (lo hi : Nat) := monetaryOnly s .fine lo hi
def maximumDays (s : Sentence) (site : Site) (lo hi : Nat) :=
  both (noMoney s) (money (s.site = site ∧ lo ≤ s.days ∧ s.days ≤ hi))
def localRange (s : Sentence) (start : Start) (site : Site) (lo : Nat) :=
  both (money (s.site = site ∧ s.days ≥ lo)) (underTwoAndHalf start s.days none)
def combined (s : Sentence) (term : T) (lo hi : Nat) :=
  let f := financial s .fine lo hi
  anyOf [both term (noMoney s),both f (noCustody s),both term f]
def chained (s : Sentence) (start : Start) :=
  -- Two parses for §§73 and 73B(b). The fine unambiguously reaches
  -- local imprisonment. Its scope over the state term is held open.
  let localTerm := alt (localRange s start .jail 1) (localRange s start .house 1)
  let stateTerm := termYears s .state start 5
  let pay := financial s .fine 1 5000
  agree (alt (both stateTerm (noMoney s)) (both localTerm pay)) (both (alt stateTerm localTerm) pay)

inductive Charge
  | minor58 | former61 | night62 | simple64 | aggravated64 | vagrancy66 | status68
  | civil70 | remains71 | dealing72 | grave73 | sale73B | repeat73B | receipt73B | residual74
  | token75 | easement76 | cruelty77 | repeat77 | police77A | exhibit77B
  | unfit78 | young78A | first79A | second79A | show79B | protected80 | stable86 | birds87
  | notice92A | event94 | attendance95 | false96 | admission98 | guide98A | public98B | libel98C

-- Textual ceilings only. Applicability, collateral consequences and proof
-- of aggravating facts are intentionally checked separately.
def penalty (c : Charge) (s : Sentence) (start : Start) : T :=
  match c with
  | .minor58 => alt (fine s 1 200) (monthsOnly s 0 6)
  | .former61 => yearsOnly s .house start 1
  | .night62 => both (noMoney s) (localRange s start .house 1)
  | .simple64 => maximumDays s .house 1 30
  | .aggravated64 =>
    every [noMoney s,localRange s start .house 1,(anniversary start 1).map fun d => decide (s.days ≥ d)]
  | .vagrancy66 => maximumDays s .house 1 (jailMonths 6)
  | .status68 => maximumDays s .house (jailMonths 4) (jailMonths 12)
  | .civil70 => alt (fine s 1 500) (monthsOnly s 0 6)
  | .remains71 => anyOf [yearsOnly s .state start 3,both (noMoney s) (localRange s start .jail 1),fine s 1 4000]
  | .dealing72 => alt (fine s 50 1000) (both (noMoney s) (localRange s start .general (jailMonths 3)))
  | .grave73 | .repeat73B => chained s start
  | .sale73B | .receipt73B => fine s 1 5000
  | .residual74 => monetaryOnly s .forfeiture 5 100
  | .token75 => alt (fine s 1 1000) (monthsOnly s 0 6)
  | .easement76 => alt (fine s 1 2000) (yearsOnly s .general start 1)
  | .cruelty77 => combined s (alt (termYears s .state start 7) (localRange s start .house 1)) 1 5000
  | .repeat77 => combined s (termYears s .state start 10) 1 10000
  | .police77A => combined s (localRange s start .general 1) 100 500
  | .exhibit77B => alt (fine s 1 200) (maximumDays s .general 1 30)
  | .unfit78 => alt (fine s 5 100) (monthsOnly s 0 6)
  | .young78A => alt (fine s 1 100) (monthsOnly s 0 6)
  | .first79A => alt (fine s 100 300) (yearsOnly s .general start 1)
  | .second79A | .show79B => fine s 1 250
  | .protected80 => combined s (alt (termYears s .state start 5) (localRange s start .house 1)) 1 2500
  | .stable86 => combined s (money (s.site = .general ∧ s.days > 0 ∧ s.days ≤ jailMonths 1)) 1 200
  | .birds87 => combined s (money (s.site = .general ∧ s.days > 0 ∧ s.days ≤ jailMonths 1)) 1 50
  | .notice92A => combined s (money (s.site = .general ∧ s.days > 0 ∧ s.days ≤ 30)) 1 100
  | .event94 => combined s (alt (termYears s .state start 5) (termYears s .house start 1)) 1 1000
  | .attendance95 => combined s (alt (termYears s .state start 5) (localRange s start .house 1)) 1 1000
  | .false96 | .public98B => fine s 1 100
  | .admission98 => combined s (termYears s .general start 1) 1 2500
  | .guide98A => fine s 1 300
  | .libel98C => combined s (termYears s .general start 1) 1 1000
def daily86F (s : Sentence) (daysAfterService : Nat) := fine s 1 (10*daysAfterService)
def penal77 (subsequent : T) (s : Sentence) (start : Start) :=
  consensus subsequent (penalty .repeat77 s start) (penalty .cruelty77 s start)
def penal73B (subsequent : T) (s : Sentence) (start : Start) :=
  consensus subsequent (penalty .repeat73B s start) (penalty .sale73B s start)

def base : Start := ⟨2025,false,false⟩
def house (k : Nat) : Sentence := ⟨.house,k,.noneDue,0,n⟩
def custody (k : Nat) : Sentence := ⟨.general,k,.noneDue,0,n⟩
def state (k : Nat) : Sentence := ⟨.state,k,.noneDue,0,n⟩
def payment (k : Nat) : Sentence := ⟨.noCustody,0,.fine,k,n⟩
def bothLocal : Sentence := ⟨.house,365,.fine,5000,n⟩
def status : Circumstances := ⟨some 18,n,y,n,y,n,n⟩
def raw66 := text66 y n n y y
def raw68 := text68 y y y
def tomb : Memorial := ⟨y,n,y,n,n,y,n,n,n⟩
def marker : Marker := ⟨y,n,y,n,y,n,y⟩
def care : Care := ⟨y,n,n,y,y,y,y,n,n,n⟩
def noOther : Cruelty := ⟨n,n,n,n,n,n,n,n,n,n,n,n⟩
def display : Exhibition := ⟨y,n,y,y,y,n,n,n,n⟩
def unfit : Horse := ⟨y,y,y,n,n,n⟩
def animal : ProtectedAnimal := ⟨y,y,y,n,y,n,n,n,n⟩
def st (k : Nat) : Stable := ⟨y,y,n,some k,some k,n,n,n,y,y,y,y,y,n⟩
def stGroup : T :=
  every [section86 {(st 1) with city := n,upper := y},section86A (st 7),section86B (st 16),
    section86C (st 7) y n,section86D (st 6) 1000 3 1 y]
def venue : Place := ⟨y,n,y,n,n,n,n,n,n⟩
def identity : Ground := {genderIdentity := y}
def written := text98C y y y y y

def sample (e : T) (c : Charge) (s : Sentence) := both e (penalty c s base)
def rows : List (Nat × T) := [
  (2117,sample (minor58 (some 14) n y y) .minor58 (custody 180)),
  (2118,sample (both (sentenceGate61 y y y n) (neg (available61 n y y y))) .former61 (house 365)),
  (2119,sample (count62 y y y y (some 2)) .night62 (house 365)),
  (2120,sample (both (text63 status) (neg (afterAlegata63 status none))) .simple64 (house 30)),
  (2121,sample (both (text63 status) (aggravator64 y n n n n n)) .aggravated64 (house 365)),
  (2122,sample (both raw66 (neg (afterBenefit66 raw66))) .vagrancy66 (house 180)),
  (2123,sample (both raw68 (neg (afterAlegata68 raw68))) .status68 (house 120)),
  (2124,sample (civil70 n n y y y n) .civil70 (payment 500)),
  (2125,sample (remains71 y n n n y y n n) .remains71 (state 1095)),
  (2126,sample (dealings72 y n n y y) .dealing72 (custody 90)),
  (2127,sample (every [operative73 tomb n,restitution73 y]) .grave73 bothLocal),
  (2128,both (sale73B marker n y) (penal73B y bothLocal base)),
  (2129,sample (remove75 y y y y) .token75 (payment 1000)),
  (2130,sample (easement76 y y y n n) .easement76 (custody 365)),
  (2131,both (offense77 care noOther) (penal77 n (house 365) base)),
  (2132,both (offense77 care noOther) (penal77 y ⟨.state,3650,.fine,10000,n⟩ base)),
  (2133,sample (police77A y y y n y y) .police77A (payment 100)),
  (2134,sample (exhibit77B display) .exhibit77B (custody 30)),
  (2135,sample (both (unfit78 unfit) (licenseLoss78 unfit)) .unfit78 (payment 5)),
  (2136,sample (foal78A (some 4) n y n n n) .young78A (custody 180)),
  (2137,sample (route79A y y n n n n y n) .first79A (payment 300)),
  (2138,sample (cautious80 animal) .protected80 ⟨.house,180,.fine,2500,n⟩),
  (2139,sample stGroup .stable86 ⟨.general,30,.fine,200,n⟩),
  (2140,sample (birds87 n n y n n) .birds87 (payment 50)),
  (2141,sample (notice92A venue identity y y y y n) .notice92A (payment 100)),
  (2142,sample (fights94 n n y n n n n) .event94 (house 365)),
  (2143,sample (attendance95 y y n n n) .attendance95 (house 500)),
  (2144,sample (section98 venue identity y y n y n) .admission98 (payment 2500)),
  (2145,sample (both written (neg (charge98C written n n n n y))) .libel98C (custody 365))]

theorem childAge : minor58 (some 15) y n n = n := by decide
theorem careRequired : minor58 (some 14) n none y = none := by decide
theorem noSubstitution : available61 none y y y = none := by decide
theorem night : count62 y y y y (some 1) = n := by decide
theorem alegata : afterAlegata63 status y = n := by decide
theorem aggravationInsufficient : aggravated64 status y y = n := by decide
theorem unresolved : afterAlegata63 {status with begging := y} none = none := by decide
theorem benefit : afterBenefit66 raw66 = n := by decide
theorem statusBar : afterAlegata68 raw68 = n := by decide
theorem authorized : remains71 y y y y n n n n = n := by decide
theorem purpose : dealings72 y n n y n = n := by decide
theorem repair : operative73 tomb (exempt73A y y y y y y y) = n := by decide
theorem monetaryScope : chained (state 365) base = none := by decide
theorem saleAttempt : sale73B marker n y = y := by decide
theorem returnIntent : receiptPenalty73B marker y n y n = n := by decide
theorem actualReturn : receiptPenalty73B marker n y y n = y := by decide
theorem repeatedSale : penal73B n bothLocal base = n := by decide
theorem consent : easement76 y y y n y = n := by decide
theorem bonia : deprivation77 care = y ∧ authorization77 care = n := by decide
theorem russo : authorization77 {care with grantedPermission := y, awareOfUnnecessarySuffering := y} = n := by decide
theorem noCustodyEvidence : deprivation77 {care with chargeOrCustody := none} = none := by decide
theorem second : penal77 y (house 50) base = n ∧ penal77 n (house 50) base = y := by decide
theorem firstFine : penal77 n (payment 5001) base = n ∧ penal77 y (payment 5001) base = y := by decide
theorem differentLists : forfeiture77 "86C" y y = n ∧ forfeiture77 "86B" y y = y := by decide
theorem attribution : agentAttribution79 "80½" y y y = y ∧ forfeiture77 "80½" y y = n := by decide
theorem police : police77A y y y n y n = n := by decide
theorem circus : exhibit77B {display with theaterOrCircus := y} = n := by decide
theorem auction : unfit78 {unfit with qualifyingHumaneOrMedicalPurpose := y} = none := by decide
theorem foalAge : foal78A (some 5) y n n n n = n := by decide
theorem separatePenalties : penalty .second79A (custody 10) base = n := by decide
theorem qualified : cautious80 {animal with necessaryForIllnessDiseaseInjury := y} = n := by decide
theorem reports : annual80 true (some 302) = n ∧ annual80 false (some 302) = y := by decide
theorem six : section86A (st 6) = n ∧ section86A (st 7) = y := by decide
theorem fifteen : section86B (st 15) = n ∧ section86B (st 16) = y := by decide
theorem noncity : section86B {(st 16) with city := n} = n := by decide
theorem satisfiedButRequired : section86C {(st 16) with twoClear := y,constantWatch := y} y n = y := by decide
theorem fraction : section86D (st 6) 1001 4 1 y = none := by decide
theorem daily : daily86F (payment 21) 2 = n ∧ daily86F (payment 20) 2 = y := by decide
theorem birdException : birds87 y n n n y = n := by decide
theorem intent : attendance95 y n n n n = n := by decide
theorem presence : attendance95 n n y n n = y := by decide
theorem localDifference : penalty .event94 (house 366) base = n ∧ penalty .attendance95 (house 366) base = y := by decide
theorem ancestry : protected98 venue {ancestry := y} = y ∧ protected92 venue {ancestry := y} = n := by decide
theorem expression : section98 venue identity y y y n y = n := by decide
theorem damages : civil98 y y y 300 1 = y ∧ civil98 y y y 300 2 = n := by decide
theorem privilege : charge98C written y n y n y = n := by decide
theorem speech : charge98C written n n y n none = none := by decide
theorem monthly : jailMonths 4 = 120 ∧ jailMonths 12 = 360 := by decide
theorem anniversaryYear : anniversary ⟨2024,false,false⟩ 1 = some 366 := by decide
theorem unresolvedReliance : let a := {animal with performed := n, caused := y, licensedPerformer112 := n, reliesOnLicensedOpinionOfNecessity := y}
                            parsed80 a = n ∧ narrow80 a = y ∧ cautious80 a = none := by decide
theorem noCharge66 (p : T) : afterBenefit66 p = n := by cases p with | none => rfl | some b => cases b <;> rfl
theorem noCharge68 (p : T) : afterAlegata68 p = n := by cases p with | none => rfl | some b => cases b <;> rfl
theorem overlap (k : Nat) : k > 6 ∧ ¬ k > 15 ↔ 7 ≤ k ∧ k ≤ 15 := by omega
theorem dailyIncrement (k v : Nat) (h : v ≤ 10*k) : v ≤ (k+1)*10 := by omega

def check : IO Unit := do
  for (i,z) in rows do
    unless z == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for k in [1:41] do
    for z in [0:41] do
      unless section86A (st k) == some (decide (k > 6)) && section86B (st k) == some (decide (k > 15))
        && daily86F (payment z) k == some (decide (z > 0 ∧ z ≤ 10*k)) do
        throw (IO.userError "stable")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end Welfare272

#print axioms Welfare272.childAge
#print axioms Welfare272.careRequired
#print axioms Welfare272.noSubstitution
#print axioms Welfare272.night
#print axioms Welfare272.alegata
#print axioms Welfare272.aggravationInsufficient
#print axioms Welfare272.unresolved
#print axioms Welfare272.benefit
#print axioms Welfare272.statusBar
#print axioms Welfare272.authorized
#print axioms Welfare272.purpose
#print axioms Welfare272.repair
#print axioms Welfare272.monetaryScope
#print axioms Welfare272.saleAttempt
#print axioms Welfare272.returnIntent
#print axioms Welfare272.actualReturn
#print axioms Welfare272.repeatedSale
#print axioms Welfare272.consent
#print axioms Welfare272.bonia
#print axioms Welfare272.russo
#print axioms Welfare272.noCustodyEvidence
#print axioms Welfare272.second
#print axioms Welfare272.firstFine
#print axioms Welfare272.differentLists
#print axioms Welfare272.attribution
#print axioms Welfare272.police
#print axioms Welfare272.circus
#print axioms Welfare272.auction
#print axioms Welfare272.foalAge
#print axioms Welfare272.separatePenalties
#print axioms Welfare272.qualified
#print axioms Welfare272.reports
#print axioms Welfare272.six
#print axioms Welfare272.fifteen
#print axioms Welfare272.noncity
#print axioms Welfare272.satisfiedButRequired
#print axioms Welfare272.fraction
#print axioms Welfare272.daily
#print axioms Welfare272.birdException
#print axioms Welfare272.intent
#print axioms Welfare272.presence
#print axioms Welfare272.localDifference
#print axioms Welfare272.ancestry
#print axioms Welfare272.expression
#print axioms Welfare272.damages
#print axioms Welfare272.privilege
#print axioms Welfare272.speech
#print axioms Welfare272.monthly
#print axioms Welfare272.anniversaryYear
#print axioms Welfare272.unresolvedReliance
#print axioms Welfare272.noCharge66
#print axioms Welfare272.noCharge68
#print axioms Welfare272.overlap
#print axioms Welfare272.dailyIncrement
