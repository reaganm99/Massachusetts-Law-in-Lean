import Std


namespace Misrepresentation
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

-- §35A. Each act is specific to its connection, statement or closing.
structure Loan where
  creditOrAgreementIncludingRenewalRefinance : T
  lienOrSecurityOnInterest : T
  residentialInMA : T
  families : Option Nat
def residential (l : Loan) := every [l.creditOrAgreementIncludingRenewalRefinance,
  l.lienOrSecurityOnInterest,l.residentialInMA,atLeast l.families 1,neg (above l.families 4)]
structure Statement where
  materialFalse : T
  knowsFalse : T
  omittedOrConcealed : T
  materialFact : T
  necessaryToPreventMisleading : T
  knowsMaterialOmission : T
def omission (s : Statement) := every [s.omittedOrConcealed,s.materialFact,s.necessaryToPreventMisleading]
def knownDefect (s : Statement) := alt (both s.materialFalse s.knowsFalse)
  (both (omission s) s.knowsMaterialOmission)
structure Mortgage where
  intentional : T
  loan : Loan
  connectedProcess : T
  statement : Statement
  intendedRelianceByParticipant : T
  madeOrCaused : T
  usedOrFacilitated : T
  receivedFunds : T
  closingNexus : T
  proceedsOf1Or2 : T
  knewSource : T
  filedOrCausedAtRegistry : T
def process35 (m : Mortgage) :=
  every [m.intentional,residential m.loan,m.connectedProcess,knownDefect m.statement,m.intendedRelianceByParticipant]
def makes (m : Mortgage) := both (process35 m) m.madeOrCaused
def uses (m : Mortgage) := both (process35 m) m.usedOrFacilitated
def receives (m : Mortgage) :=
  every [m.intentional,residential m.loan,m.receivedFunds,m.closingNexus,m.proceedsOf1Or2,m.knewSource]
def files (m : Mortgage) := every [m.intentional,m.filedOrCausedAtRegistry,knownDefect m.statement]
def mortgage35 (m : Mortgage) := anyOf [makes m,uses m,receives m,files m]
-- One validated property ID per entry, arbitrary many entries per violation.
structure Link where
  propertyID : Nat
  connectedResidentialProperty : T
  act : Mortgage
def hit (x : Link) := both x.connectedResidentialProperty (mortgage35 x.act)
def uniqueCount (ids : List Nat) := ids.eraseDups.length
def pattern35 (complete : T) (xs : List Link) :=
  let definite := uniqueCount ((xs.filter fun x => hit x == y).map Link.propertyID)
  let possible := uniqueCount ((xs.filter fun x => hit x != n).map Link.propertyID)
  if definite ≥ 3 then y else if possible < 3 && complete == y then n else none
structure Policy where
  convictionThroughAgentOrEmployee : T
  maintainedAtViolation : T
  stillInPlace : T
  written : T
  prohibitsConduct : T
  discipline : T
  education : T
  checksAuthorized : T
  priorCheckRequired : T
  barsFraudConvicts : T
  enforcementShown : T
  responsiblePersonGotCopyWithConsequencesBeforeViolation : T
def policy35 (p : Policy) :=
  every [p.maintainedAtViolation,p.stillInPlace,p.written,p.prohibitsConduct,p.discipline,p.education,
    alt (neg p.checksAuthorized) (both p.priorCheckRequired p.barsFraudConvicts)]
def factors35 (p : Policy) :=
  let f := both p.convictionThroughAgentOrEmployee (policy35 p)
  (f,both f p.enforcementShown,both f p.responsiblePersonGotCopyWithConsequencesBeforeViolation)

-- §37D. No actual card numbers or personal data.
structure Publication where
  communicatedOrCaused : T
  recipients : Option Nat
  utilityCardNumberOrCodeAnyStatus : T
  issuanceSystem : T
  telecomFraudInformation : T
  intendedFraudulentAvoidanceOfLawfulUtilityCharges : T
  knewOfSuchUse : T
def publish37D (f : Publication) :=
  let intent := f.intendedFraudulentAvoidanceOfLawfulUtilityCharges
  let base := every [f.communicatedOrCaused,atLeast f.recipients 1,
    anyOf [f.utilityCardNumberOrCodeAnyStatus,f.issuanceSystem,f.telecomFraudInformation]]
  both base (agree intent (alt intent f.knewOfSuchUse))

-- §37E. Posing in dealings with another is not merely submitting a false
-- document. Express permission for the transaction is a different issue.
def harass (willful malicious targeted seriousAlarm seriousAnnoyance reasonableSubstantialDistress : T) :=
  every [willful,malicious,targeted,alt seriousAlarm seriousAnnoyance,reasonableSubstantialDistress]
structure Identity where
  fraudIntent : T
  nameOrNumberCanAssumeIdentityAloneOrWithOtherInfo : T
  directPoseToThirdParty : T
  indirectPoseToThirdParty : T
  falseDocumentOnlyEvidence : T
  transactionAuthorized : T
  expressPoseAuthorization : T
  usesThatPersonsInformation : T
  obtainedOrAttemptedValue : T
  obtainedOrAttemptedID : T
  usedToHarass : T
  obtainedTheirInformation : T
  expressAcquisitionAuthorization : T
  intendedToPose : T
  intendedToHelpAnotherPose : T
  targetValueOrID : T
  targetHarassment : T
def poseB (f : Identity) := every [f.fraudIntent,f.nameOrNumberCanAssumeIdentityAloneOrWithOtherInfo,
  alt f.directPoseToThirdParty f.indirectPoseToThirdParty,neg f.expressPoseAuthorization,
  f.usesThatPersonsInformation,anyOf [f.obtainedOrAttemptedValue,f.obtainedOrAttemptedID,f.usedToHarass]]
def obtainC (f : Identity) := every [f.fraudIntent,f.nameOrNumberCanAssumeIdentityAloneOrWithOtherInfo,
  f.obtainedTheirInformation,neg f.expressAcquisitionAuthorization,
  alt f.intendedToPose f.intendedToHelpAnotherPose,alt f.targetValueOrID f.targetHarassment]
def deviceCHalf (possession adapted designed commonlyUsed listedAccessTargetOfAnother
    circumstancesShowIntendedTheftUse knowsSomeoneIntendsTheftUse : T) :=
  every [possession,anyOf [adapted,designed,commonlyUsed],listedAccessTargetOfAnother,
    alt circumstancesShowIntendedTheftUse knowsSomeoneIntendsTheftUse]
def victim37E (naturalPerson entityProvidedValue financialLoss directCommissionOrAttempt : T) :=
  every [alt naturalPerson entityProvidedValue,financialLoss,directCommissionOrAttempt]
def mustRestitute (guilty victim lossFromViolation : T) := every [guilty,victim,lossFromViolation]
def includableCost (creditCorrection civilOrAdministrativeDebtProcess qualifyingDebtProcessCost : T) :=
  alt creditCorrection (both civilOrAdministrativeDebtProcess qualifyingDebtProcessCost)
def mayArrest (officer probableCauseIdentityFraud : T) := both officer probableCauseIdentityFraud
def county (victimLivesHere infoStoredOrMaintainedHere principalBusinessHere breachInPartHere : T) :=
  anyOf [victimLivesHere,infoStoredOrMaintainedHere,principalBusinessHere,breachInPartHere]
def mustAccept (officer victim : T) := both officer victim
def mustCopy (officer victim requested : T) := every [officer,victim,requested]
def overdueCopy (duty delivered : T) (elapsedMinutes : Option Nat) :=
  every [duty,neg delivered,above elapsedMinutes 1440]

-- §38: adjudicated conduct concerns the money received or its substitute,
-- not merely the parcel or a shortage in an account.
structure Delivery where
  carrierForHire : T
  fromConsignorAgentOrConnectingCarrier : T
  acceptedForCOD : T
  receivedFromConsignee : T
  moneyInPartOrSubstitute : T
  contraryToInstructions : T
  consignorConsent : T
  embezzledOrFraudulentlyConvertedToOwnUse : T
  tookSecretedOrDisposed : T
  intentToUseOrEmbezzle : T
  fraudulentlyWithheldAppropriatedLentInvestedOrUsed : T
  individualCarrier : T
  partnershipMemberOrEmployee : T
  corporateOfficerOrEmployee : T
  ownPartnershipOrCorporateUse : T
def carrier38 (f : Delivery) :=
  let wrong := anyOf [f.embezzledOrFraudulentlyConvertedToOwnUse,
    both f.tookSecretedOrDisposed f.intentToUseOrEmbezzle,
    f.fraudulentlyWithheldAppropriatedLentInvestedOrUsed]
  every [f.carrierForHire,f.fromConsignorAgentOrConnectingCarrier,f.acceptedForCOD,
    f.receivedFromConsignee,f.moneyInPartOrSubstitute,alt f.contraryToInstructions (neg f.consignorConsent),
    wrong,alt f.individualCarrier (both (alt f.partnershipMemberOrEmployee f.corporateOfficerOrEmployee)
      f.ownPartnershipOrCorporateUse)]
structure Building where
  constructionLoanObtained : T
  realEstateMortgage : T
  qualifyingLabor : T
  qualifyingMaterials : T
  constructionRepairRemovalOrAlteration : T
  attachedOrToBeAttached : T
  fullPaymentForAllRelevantPastAndFutureInputs : T
  appliedAnyProceedsToDifferentUse : T
def loan38A (f : Building) := every [f.constructionLoanObtained,f.realEstateMortgage,
  alt f.qualifyingLabor f.qualifyingMaterials,f.constructionRepairRemovalOrAlteration,f.attachedOrToBeAttached,
  neg f.fullPaymentForAllRelevantPastAndFutureInputs,f.appliedAnyProceedsToDifferentUse]
def will39 (testamentaryInstrument stolen fraudulentPurpose destroyed mutilated concealed : T) :=
  both testamentaryInstrument (alt stolen (both fraudulentPurpose (anyOf [destroyed,mutilated,concealed])))
def sufficient39AsToValueOwnership (_valueAlleged _ownerAlleged : T) := y
def evidenceBar39 (trialUnder39 againstDiscloser verifiedCoveredDisclosure191s14 : T) :=
  every [trialUnder39,againstDiscloser,verifiedCoveredDisclosure191s14]

-- §40: adjudicated distinct legal larcenies, not document or count numbers.
structure Prior where
  larcenyID : Nat
  sittingID : Nat
  principal : T
  accessoryBefore : T
  convicted : T
  uponIndictment : T
def qualifies (p : Prior) := both p.convicted (alt p.principal p.accessoryBefore)
def successive40 (first second : Prior) (laterOffenseAfterEarlierConviction : T) :=
  every [qualifies first,qualifies second,first.uponIndictment,second.uponIndictment,
    money (first.larcenyID ≠ second.larcenyID),laterOffenseAfterEarlierConviction]
def sameSitting40 (id : Nat) (complete : T) (xs : List Prior) :=
  let here := xs.filter (fun p => p.sittingID == id)
  let sure := uniqueCount ((here.filter fun x => qualifies x == y).map Prior.larcenyID)
  let possible := uniqueCount ((here.filter fun x => qualifies x != n).map Prior.larcenyID)
  if sure ≥ 3 then y else if possible < 3 && complete == y then n else none
def notorious40 (priorChain sameSitting : T) := alt priorChain sameSitting
def bicycle41 (convicted : T) (number value : Option Nat) :=
  every [convicted,above value 1000,
    agree (number.map (· == 2)) (atLeast number 2)]
structure BankPaper where
  printedPaperOrBlank : T
  designedForIssueByIncorporatedUSBank : T
  bankBillCertificateOrNote : T
  printedWithPlateDesignedForSuchPaper : T
  injuryOrFraudIntent : T
  passOrUtterAsTrue : T
  causeOrAllowSame : T
  larceny : T
  employedToPrint : T
  helpedPrinting : T
  entrustedCustody : T
  retainedPossession : T
  corporateKnowledge : T
  corporateConsent : T
def bankBase (f : BankPaper) := every [f.printedPaperOrBlank,
  alt (both f.designedForIssueByIncorporatedUSBank f.bankBillCertificateOrNote)
    f.printedWithPlateDesignedForSuchPaper,
  f.injuryOrFraudIntent,alt f.passOrUtterAsTrue f.causeOrAllowSame]
def paper42 (f : BankPaper) := both (bankBase f) f.larceny
def printer43 (f : BankPaper) := every [bankBase f,
  anyOf [f.employedToPrint,f.helpedPrinting,f.entrustedCustody],f.retainedPossession,
  agree (neg (both f.corporateKnowledge f.corporateConsent))
    (both (neg f.corporateKnowledge) (neg f.corporateConsent))]
def tagged (suitableMaterial secureTag licenseNo town year : T) :=
  every [suitableMaterial,secureTag,licenseNo,town,year]
def collar47 (wrongful removedCollar licensedOrLegalSubstitute collaredUnder140 : T) :=
  every [wrongful,removedCollar,licensedOrLegalSubstitute,collaredUnder140]

inductive Place | absent | jail | state | house | unspecified | life deriving DecidableEq
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
def term (s : Sentence) (p : Place) (limit : Nat) :=
  both (money (s.place = p)) (interval s.months 1 limit)
def fineOnly (s : Sentence) (cap : Nat) :=
  both (money (s.place = .absent ∧ s.months = 0)) (interval s.fine 1 cap)
def prisonOnly (s : Sentence) (test : T) := both test (money (s.fine = 0))
def eitherBoth (s : Sentence) (test : T) (cap : Nat) :=
  alt (fineOnly s cap) (both test (interval s.fine 0 cap))
def mortgagePenalty (pattern : Bool) (naturalPerson : T) (s : Sentence) :=
  let prison := if pattern then term s .state 180 else alt (term s .state 60) (term s .house 30)
  consensus naturalPerson (eitherBoth s prison (if pattern then 5000000 else 1000000))
    (fineOnly s (if pattern then 50000000 else 10000000))
def publicationPenalty (s : Sentence) := eitherBoth s (term s .unspecified 12) 200000
def identityPenalty (s : Sentence) := eitherBoth s (term s .house 30) 500000
def deliveryPenalty (value : Option Nat) (s : Sentence) :=
  consensus (above value 120000)
    (alt (prisonOnly s (term s .state 60)) (both (term s .jail 24) (interval s.fine 1 2500000)))
    (alt (prisonOnly s (term s .jail 12)) (fineOnly s 150000))
inductive Band | low | small | middle | high
def deliveryBand (b : Band) (v : Nat) := match b with
  | .low => money (v ≤ 120000)
  | .small => money (120000 < v ∧ v < 1000000)
  | .middle => money (1000000 ≤ v ∧ v < 5000000)
  | .high => money (5000000 ≤ v)
def linked38 (f : Delivery) (ordinaryLinkConfirmed : T) (v : Nat) (b : Band) (s : Sentence) :=
  every [carrier38 f,ordinaryLinkConfirmed,deliveryBand b v,deliveryPenalty (some v) s]
def buildingPenalty (s : Sentence) := eitherBoth s (term s .jail 12) 50000
def willPenalty (s : Sentence) := prisonOnly s (alt (term s .state 60) (term s .house 24))
def notoriousPenalty (s : Sentence) := prisonOnly s (alt (term s .state 240) (term s .jail 30))
def bicyclePenalty (s : Sentence) :=
  alt (fineOnly s 20000) (prisonOnly s (alt (term s .state 60) (term s .jail 24)))
def bankPenalty (s : Sentence) :=
  prisonOnly s (money ((s.place = .life ∧ s.months = 0) ∨
    (s.place = .state ∧ 0 < s.months ∧ s.months % 12 = 0)))
def collarPenalty (s : Sentence) := eitherBoth s (money (s.place = .unspecified ∧ s.months = 6)) 10000

def loan : Loan := ⟨y,y,y,some 4⟩
def defect : Statement := ⟨n,n,y,y,y,y⟩
def filing : Mortgage := ⟨y,loan,n,defect,n,n,n,n,n,n,n,y⟩
def making : Mortgage := {filing with filedOrCausedAtRegistry := n,connectedProcess := y,intendedRelianceByParticipant := y,madeOrCaused := y}
def link (id : Nat) : Link := ⟨id,y,making⟩
def policy : Policy := ⟨y,y,y,y,y,y,y,n,n,n,y,y⟩
def publication : Publication := ⟨y,some 1,n,y,n,y,n⟩
def impersonation : Identity := ⟨y,y,n,y,n,y,n,y,y,n,n,n,n,n,n,n,n⟩
def acquire : Identity := ⟨y,y,n,n,n,n,n,n,n,n,n,y,n,n,y,y,n⟩
def cod : Delivery := ⟨y,y,y,y,y,y,y,n,n,n,y,n,n,y,y⟩
def construction : Building := ⟨y,y,n,y,y,y,n,y⟩
def offence (l s : Nat) : Prior := ⟨l,s,y,n,y,y⟩
def triple := [offence 1 5,offence 2 5,offence 3 5]
def held : BankPaper := ⟨y,n,n,y,y,n,y,n,n,n,y,y,n,n⟩
def state5 := Sentence.mk .state 60 0

theorem familyBoundary : residential loan = y ∧ residential {loan with families := some 5} = n ∧
    residential {loan with families := some 0} = n ∧ residential {loan with families := none} = none := by decide
theorem requiredOmission : knownDefect defect = y ∧
    knownDefect {defect with necessaryToPreventMisleading := n} = n ∧
    knownDefect {defect with knowsMaterialOmission := n,knowsFalse := y} = n := by decide
theorem separateRoutes :
    makes making = y ∧ uses {making with madeOrCaused := n,usedOrFacilitated := y} = y ∧
    mortgage35 {making with intendedRelianceByParticipant := n} = n ∧ files filing = y ∧
    files {filing with intentional := n} = n := by decide
theorem proceedsRoute :
    let f := {filing with filedOrCausedAtRegistry := n,receivedFunds := y,closingNexus := y,proceedsOf1Or2 := y,knewSource := y}
    mortgage35 f = y ∧ mortgage35 {f with proceedsOf1Or2 := n} = n ∧
    mortgage35 {f with knewSource := none} = none := by decide
theorem propertyCounting : pattern35 y [link 1,link 2,link 1] = n ∧
    pattern35 n [link 1,link 2,link 1] = none ∧ pattern35 n [link 1,link 2,link 3] = y ∧
    pattern35 y [link 1,link 2,⟨3,none,making⟩] = none := by decide
theorem mandatoryCheckOnlyIfAuthorized : factors35 policy = (y,y,y) ∧
    factors35 {policy with checksAuthorized := y} = (n,n,n) ∧
    factors35 {policy with checksAuthorized := none} = (none,none,none) ∧
    factors35 {policy with enforcementShown := n} = (y,n,y) := by decide
theorem mortgageLimits :
    mortgagePenalty false y ⟨.house,30,1000000⟩ = y ∧ mortgagePenalty true y ⟨.house,30,0⟩ = n ∧
    mortgagePenalty false y ⟨.absent,0,1000001⟩ = n ∧ mortgagePenalty false n ⟨.absent,0,1000001⟩ = y ∧
    mortgagePenalty true n ⟨.absent,0,50000000⟩ = y ∧ mortgagePenalty true n ⟨.absent,0,50000001⟩ = n := by decide
theorem publicationScope : publish37D publication = y ∧
    publish37D {publication with recipients := some 0} = n ∧
    publish37D {publication with intendedFraudulentAvoidanceOfLawfulUtilityCharges := n,knewOfSuchUse := y} = none := by decide
theorem mattier :
    poseB {impersonation with indirectPoseToThirdParty := n,falseDocumentOnlyEvidence := y} = n ∧
    poseB {impersonation with indirectPoseToThirdParty := none,falseDocumentOnlyEvidence := y} = none := by decide
theorem differentPermissions : poseB impersonation = y ∧
    poseB {impersonation with transactionAuthorized := n,expressPoseAuthorization := y} = n ∧
    obtainC {acquire with expressAcquisitionAuthorization := y} = n := by decide
theorem targetShared : obtainC acquire = y ∧ poseB acquire = n ∧
    obtainC {acquire with intendedToHelpAnotherPose := n,intendedToPose := y,targetValueOrID := n} = n ∧
    obtainC {acquire with fraudIntent := n} = n := by decide
theorem separateDevice : deviceCHalf y n y n y n y = y ∧ deviceCHalf y n y n y n n = n ∧
    identityPenalty ⟨.house,30,500000⟩ = y ∧ identityPenalty ⟨.house,30,500001⟩ = n := by decide
theorem distressTest : harass y y y n y n = n ∧ harass y y y n y y = y ∧ harass y n y y y y = n := by decide
theorem victimNotRequiredForOffense :
    poseB impersonation = y ∧ victim37E y n n y = n ∧
    mustRestitute y (victim37E n y y y) y = y ∧ mustRestitute y (victim37E n y y n) y = n := by decide
theorem noAutomaticCopy : mustAccept y y = y ∧ mustCopy y y n = n ∧
    overdueCopy (mustCopy y y y) n (some 1440) = n ∧ overdueCopy y n (some 1441) = y ∧
    county n n n y = y ∧ mayArrest y none = none := by decide
theorem timeCutoff (minutes : Nat) :
    overdueCopy y n (some minutes) = y ↔ 1441 ≤ minutes := by
  by_cases h : 1441 ≤ minutes <;> simp [overdueCopy,every,neg,both,above,atLeast,y,n,h]
theorem substituteOrPart : carrier38 cod = y ∧ carrier38 {cod with moneyInPartOrSubstitute := n} = n ∧
    carrier38 {cod with receivedFromConsignee := n} = n ∧
    carrier38 {cod with contraryToInstructions := n} = n ∧
    carrier38 {cod with contraryToInstructions := n,consignorConsent := n} = y := by decide
theorem codNexus : carrier38 {cod with ownPartnershipOrCorporateUse := n} = n ∧
    carrier38 {cod with corporateOfficerOrEmployee := n} = n ∧
    linked38 cod none 120001 .small state5 = none := by decide
theorem ordinaryGrade : deliveryPenalty (some 120000) state5 = n ∧ deliveryPenalty (some 120001) state5 = y ∧
    deliveryPenalty (some 120001) ⟨.jail,24,0⟩ = n ∧ deliveryPenalty (some 120001) ⟨.jail,24,1⟩ = y := by decide
theorem constructionOrder : loan38A construction = y ∧
    loan38A {construction with fullPaymentForAllRelevantPastAndFutureInputs := y} = n ∧
    loan38A {construction with realEstateMortgage := n} = n ∧
    loan38A {construction with attachedOrToBeAttached := none} = none := by decide
theorem willPurpose : will39 y y n n n n = y ∧ will39 y n n n n y = n ∧
    will39 y n y n y n = y ∧ sufficient39AsToValueOwnership n n = y := by decide
theorem brokenReference : evidenceBar39 y y none = none ∧ evidenceBar39 y n y = n ∧
    evidenceBar39 y y y = y ∧ will39 y n y y n n = y := by decide
theorem orderingMatters :
    successive40 (offence 1 1) (offence 2 2) n = n ∧ successive40 (offence 1 1) (offence 2 2) y = y ∧
    successive40 {offence 1 1 with uponIndictment := n} (offence 2 2) y = n := by decide
theorem countsNotCases : sameSitting40 5 y triple = y ∧
    sameSitting40 5 y [offence 1 5,offence 1 5,offence 2 5] = n ∧
    sameSitting40 5 y [offence 1 5,offence 2 5,offence 3 6] = n ∧
    sameSitting40 5 n [offence 1 5] = none := by decide
theorem bicycleBoundary : bicycle41 y (some 2) (some 1000) = n ∧
    bicycle41 y (some 2) (some 1001) = y ∧ bicycle41 y (some 3) (some 1001) = none ∧
    bicyclePenalty ⟨.jail,24,100⟩ = n ∧ bicyclePenalty ⟨.absent,0,20000⟩ = y := by decide
theorem exactSecondGap (k : Nat) : (2 ≤ k ∧ k ≠ 2) ↔ 3 ≤ k := by omega
theorem paperNexus : paper42 held = n ∧ printer43 held = y ∧
    printer43 {held with corporateKnowledge := y} = none ∧
    printer43 {held with corporateConsent := y,corporateKnowledge := y} = n ∧
    printer43 {held with entrustedCustody := n} = n ∧
    printer43 {held with injuryOrFraudIntent := n} = n := by decide
theorem lifeAlternative : bankPenalty ⟨.state,360,0⟩ = y ∧ bankPenalty ⟨.life,0,0⟩ = y ∧
    bankPenalty ⟨.state,360,1⟩ = n ∧ bankPenalty ⟨.jail,12,0⟩ = n := by decide
theorem dogRequirements : collar47 y n y y = n ∧ collar47 y y y (tagged y y y n y) = n ∧
    collarPenalty ⟨.unspecified,5,0⟩ = n ∧ collarPenalty ⟨.unspecified,6,10000⟩ = y ∧
    collarPenalty ⟨.absent,0,10000⟩ = y := by decide

def rows : List (Nat × T) :=
  [(1613,both (mortgage35 making) (mortgagePenalty false y state5)),
   (1614,both (pattern35 y [link 1,link 2,link 3]) (mortgagePenalty true y ⟨.state,180,0⟩)),
   (1647,both (publish37D publication) (publicationPenalty ⟨.unspecified,12,0⟩)),
   (1648,both (poseB impersonation) (identityPenalty ⟨.house,30,0⟩)),
   (1649,both (obtainC acquire) (identityPenalty ⟨.house,30,0⟩)),
   (1650,linked38 cod y 120000 .low ⟨.jail,12,0⟩),
   (1651,linked38 cod y 120001 .small state5),
   (1652,linked38 cod y 1000000 .middle state5),
   (1653,linked38 cod y 5000000 .high state5),
   (1654,both (loan38A construction) (buildingPenalty ⟨.jail,12,0⟩)),
   (1655,both (will39 y n y n n y) (willPenalty state5)),
   (1656,both (notorious40 n (sameSitting40 5 y triple)) (notoriousPenalty ⟨.state,240,0⟩)),
   (1657,both (bicycle41 y (some 2) (some 1001)) (bicyclePenalty state5)),
   (1658,both (paper42 {held with larceny := y}) (bankPenalty ⟨.life,0,0⟩)),
   (1659,both (printer43 held) (bankPenalty ⟨.life,0,0⟩)),
   (1660,both (collar47 y y y (tagged y y y y y)) (collarPenalty ⟨.unspecified,6,0⟩))]
def check : IO Unit := do
  for (i,a) in rows do
    unless a == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for i in [0:10] do
    for j in [0:10] do
      for k in [0:10] do
        let distinct := decide (i ≠ j ∧ j ≠ k ∧ i ≠ k)
        unless pattern35 y [link i,link j,link k] == some distinct &&
          sameSitting40 5 y [offence i 5,offence j 5,offence k 5] == some distinct do
          throw (IO.userError "duplicate counting")
        count := count + 1
  IO.println s!"PASS {count} triples"
#eval check
end Misrepresentation

#print axioms Misrepresentation.familyBoundary
#print axioms Misrepresentation.requiredOmission
#print axioms Misrepresentation.separateRoutes
#print axioms Misrepresentation.proceedsRoute
#print axioms Misrepresentation.propertyCounting
#print axioms Misrepresentation.mandatoryCheckOnlyIfAuthorized
#print axioms Misrepresentation.mortgageLimits
#print axioms Misrepresentation.publicationScope
#print axioms Misrepresentation.mattier
#print axioms Misrepresentation.differentPermissions
#print axioms Misrepresentation.targetShared
#print axioms Misrepresentation.separateDevice
#print axioms Misrepresentation.distressTest
#print axioms Misrepresentation.victimNotRequiredForOffense
#print axioms Misrepresentation.noAutomaticCopy
#print axioms Misrepresentation.timeCutoff
#print axioms Misrepresentation.substituteOrPart
#print axioms Misrepresentation.codNexus
#print axioms Misrepresentation.ordinaryGrade
#print axioms Misrepresentation.constructionOrder
#print axioms Misrepresentation.willPurpose
#print axioms Misrepresentation.brokenReference
#print axioms Misrepresentation.orderingMatters
#print axioms Misrepresentation.countsNotCases
#print axioms Misrepresentation.bicycleBoundary
#print axioms Misrepresentation.exactSecondGap
#print axioms Misrepresentation.paperNexus
#print axioms Misrepresentation.lifeAlternative
#print axioms Misrepresentation.dogRequirements
