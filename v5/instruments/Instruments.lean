import Std


namespace Instruments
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


-- §75A–B. Facts are legal qualifications only.
structure Machine where
  lawfulCoin : T
  providerTokens : T
  propertyTransportOrService : T
  operatedOrCaused : T
  attempted : T
  listedUnlawfulMedium : T
  otherMethod : T
  authorized : T
  obtainedListedBenefit : T
  requiredValue : Option Nat
  validSurrenderedValue : Option Nat
def qualifying (f : Machine) := both (alt f.lawfulCoin f.providerTokens) f.propertyTransportOrService
def use75A (f : Machine) := every [qualifying f,alt f.operatedOrCaused f.attempted,
  alt f.listedUnlawfulMedium (both f.otherMethod (neg f.authorized))]
def shortfall75A (f : Machine) := every [qualifying f,f.obtainedListedBenefit,do
  let required ← f.requiredValue
  let paid ← f.validSurrenderedValue
  pure (decide (paid < required))]
def machine75A (f : Machine) := alt (use75A f) (shortfall75A f)
def supply75B (f : Machine) (madeForSale advertisedForSale soldOffered given
    designedForPlacement intentToDefraudEntitledPerson : T) :=
  every [qualifying f,anyOf [madeForSale,advertisedForSale,soldOffered,given],
    designedForPlacement,intentToDefraudEntitledPerson]

-- §255D:1 statutory inclusions and exceptions.
structure Gift where
  qualifyingWriting : T
  electronicStoredValue : T
  merchandiseCredit : T
  prepaidFaceValue : T
  otherConsiderationAtLeastEqual : T
  prepaidCalling : T
  electronicMultipleUnaffiliated : T
  sold : T
  offered : T
  paymentNotDueUntilUse : T
def certificate (g : Gift) :=
  every [anyOf [g.qualifyingWriting,g.electronicStoredValue,g.merchandiseCredit,
    g.prepaidFaceValue,g.otherConsiderationAtLeastEqual],neg g.prepaidCalling,neg g.electronicMultipleUnaffiliated]
def forSale (g : Gift) := both (certificate g) (alt g.sold g.offered)
def short75C (g : Gift) (limitedBelowSevenCalendarYears : T) :=
  every [forSale g,neg g.paymentNotDueUntilUse,limitedBelowSevenCalendarYears]
def refusal75C (g : Gift) (refusedBeforeExpiry : T) :=
  every [certificate g,g.sold,neg g.paymentNotDueUntilUse,refusedBeforeExpiry]
def fees75D (g : Gift) (listedKind otherFee reducesRedeemableAmount : T) :=
  every [forSale g,agree (alt listedKind (both otherFee reducesRedeemableAmount))
    (both (alt listedKind otherFee) reducesRedeemableAmount)]
def notice75E (g : Gift) (anyFee printedOnGift printedOnPackage : T) :=
  every [forSale g,anyFee,neg (alt printedOnGift printedOnPackage)]
def tip75F (g : Gift) (redeems deductedGratuity holderConsent : T) :=
  every [certificate g,redeems,deductedGratuity,neg holderConsent]

-- §76 presupposes a common-law conviction.
def gross76 (convicted commonLawGrossFraud commonLawCheat : T) :=
  both convicted (alt commonLawGrossFraud commonLawCheat)
def silver77 (coveredDispositionOrPossession sterling coin silverOnly : T) (pureThousandths : Option Nat) :=
  let below k := neg (atLeast pureThousandths k)
  both coveredDispositionOrPossession (anyOf [both sterling (below 925),both coin (below 900),
    both silverOnly none])
def excessByOne (claimed actual : Option Nat) := do
  let c ← claimed
  let a ← actual
  pure (decide (c > a+100))
-- hundredths of carats and hundredths of percentage points respectively
def gold78 (coveredConduct goldOrSimilar platedType clearlyPartSpecific : T)
    (claimedCarat wholeCarat partCarat claimedWeight actualWeight : Option Nat) :=
  let overstated := consensus clearlyPartSpecific (excessByOne claimedCarat partCarat)
    (excessByOne claimedCarat wholeCarat)
  both coveredConduct (alt (both goldOrSimilar overstated) (both platedType (excessByOne claimedWeight actualWeight)))
def fur79 (saleExchange exposure possessionForSaleOrExchange manufacturedImitation representedGenuine : T) :=
  every [anyOf [saleExchange,exposure,possessionForSaleOrExchange],manufacturedImitation,representedGenuine]

-- §§80–86. Disclosure before consideration is a distinct condition in §80.
def land80 (conveyed knownEncumbrance existenceDisclosed knownNatureDisclosed beforePayment : T) :=
  every [conveyed,knownEncumbrance,neg (every [existenceDisclosed,knownNatureDisclosed,beforePayment])]
def attachment81 (knowsOwnLandAttachedMesne sold conveyed notified fraudIntent : T) :=
  every [knowsOwnLandAttachedMesne,sold,conveyed,neg notified,fraudIntent]
structure Personal where
  mortgaged : T
  hiredOrLeased : T
  mortgagor : T
  hirerOrLessee : T
  removedConcealedOrAssisted : T
  fraudulentPurposeBeyondMortgagee : T
  assentsToSuchRemovalOrConcealment : T
  containerOrImplementOfUnlawfulLiquorSale : T
  soldOrConveyedAnyPart : T
  mortgageeWrittenConsent : T
  ownerOrLessorWrittenConsent : T
  granteeInformedMortgage : T
  granteeInformedLease : T
def movables82 (p : Personal) :=
  let removal := every [p.mortgaged,p.removedConcealedOrAssisted,p.fraudulentPurposeBeyondMortgagee]
  let assent := every [p.mortgaged,p.mortgagor,p.assentsToSuchRemovalOrConcealment]
  let liquor := both (alt p.hiredOrLeased p.mortgaged) p.containerOrImplementOfUnlawfulLiquorSale
  anyOf [removal,assent,liquor]
def alienate83 (p : Personal) :=
  every [p.mortgaged,p.mortgagor,p.soldOrConveyedAnyPart,neg p.mortgageeWrittenConsent,neg p.granteeInformedMortgage]
def alienate84 (p : Personal) :=
  every [p.hiredOrLeased,p.hirerOrLessee,p.soldOrConveyedAnyPart,neg p.ownerOrLessorWrittenConsent,neg p.granteeInformedLease]
def collateral85 (depositedSecurityForDebt sellsPledgesLendsOrDisposes beforeDueAndPayable depositorAuthority : T) :=
  every [depositedSecurityForDebt,sellsPledgesLendsOrDisposes,beforeDueAndPayable,neg depositorAuthority]
def receiving86 (fraudIntent buys receives aidsConcealment knowsLeaseOrHire knowsCollateral : T) :=
  every [fraudIntent,anyOf [buys,receives,aidsConcealment],alt knowsLeaseOrHire knowsCollateral]

-- §87. Clocks use the last day on which return could still be timely.
-- Calendar days since the relevant event, 10 inclusive, 11 overdue.
structure Lease where
  leasedOrRented : T
  concealedOrAssisted : T
  daysAfterExpiration : Option Nat
  unreturnedToOwnerAtExpiryDeadline : T
  soldConveyedPledged : T
  ownerWrittenConsent : T
  intentBeyondControl : T
  unawareAnotherOwnedIt : T
  rightToAcquireOrDisposeAsDone : T
structure Notice where
  actual : T
  writtenDemand : T
  certified : T
  registeredMail : T
  addressAtLease : T
  daysAfterProperNotice : Option Nat
  unreturnedToOwnerOrRepresentativeAtNoticeDeadline : T
  falseFictitiousMisleadingOrStaleMaterialInformationAtAcquisition : T
def proper (t : Notice) :=
  alt t.actual (every [t.writtenDemand,alt t.certified t.registeredMail,t.addressAtLease])
def primaFacie87 (t : Notice) :=
  alt t.falseFictitiousMisleadingOrStaleMaterialInformationAtAcquisition
    (every [proper t,above t.daysAfterProperNotice 10,t.unreturnedToOwnerOrRepresentativeAtNoticeDeadline])
def conduct87 (l : Lease) :=
  anyOf [l.concealedOrAssisted,both (above l.daysAfterExpiration 10) l.unreturnedToOwnerAtExpiryDeadline,
    both l.soldConveyedPledged (neg l.ownerWrittenConsent)]
def defense87 (l : Lease) := alt l.unawareAnotherOwnedIt l.rightToAcquireOrDisposeAsDone
def leased87 (l : Lease) := every [l.leasedOrRented,conduct87 l,l.intentBeyondControl,neg (defense87 l)]
def judgment87 (l : Lease) (_evidence : Notice) := leased87 l
def restitution87 (guilty financialLossOwner : T) := both guilty financialLossOwner
def report87A (rentedVehicle ownerOrLessee stolen beyondControl : T) :=
  every [rentedVehicle,ownerOrLessee,alt stolen beyondControl]
def properTown87A (townLeased townStolen : T) := alt townLeased townStolen
def listAndDisseminate87A (receivedStolenVehicleReport : T) := receivedStolenVehicleReport

structure Consignment where
  consigneeOrFactor : T
  violatesGoodFaith : T
  intentDefraudOwners : T
  negotiableInstrumentReceived : T
  merchandiseConsignedOrEntrusted : T
  billCertificateOrDeliveryOrder : T
  depositedOrPledged : T
  securesOwnBorrowing : T
  disposedOrAppliedPropertyToOwnUse : T
  proceedsOrInstrumentFromDisposition : T
  appliedProceedsToOwnUse : T
def factor88 (f : Consignment) :=
  every [f.consigneeOrFactor,f.violatesGoodFaith,f.intentDefraudOwners,
    anyOf [f.negotiableInstrumentReceived,f.merchandiseConsignedOrEntrusted,f.billCertificateOrDeliveryOrder],
    anyOf [both f.depositedOrPledged f.securesOwnBorrowing,f.disposedOrAppliedPropertyToOwnUse,
      both f.proceedsOrInstrumentFromDisposition f.appliedProceedsToOwnUse]]

structure Degree where
  writing : T
  knowinglyFalse : T
  claimsOfficeTeachingGraduationOrDegree : T
  degreeGrantingSchool : T
  massachusettsPublicSchool : T
  authority : T
  offersOrConfers : T
  usesUniversityOrCollege : T
  educationalInstitutionNameOn19190709 : T
def degree89 (d : Degree) := alt
  (every [d.writing,d.knowinglyFalse,d.claimsOfficeTeachingGraduationOrDegree,
    alt d.degreeGrantingSchool d.massachusettsPublicSchool])
  (both (neg d.authority) d.offersOrConfers)
def name89 (d : Degree) :=
  every [neg d.authority,d.usesUniversityOrCollege,neg d.educationalInstitutionNameOn19190709]
def endorsement90 (written fraudulentFalseClaim incorporatedSchoolOrOfficersOrInstructors
    assertsEndorsementOrAuthorityOrApproval forCommendationOrAdvertising : T) :=
  every [written,fraudulentFalseClaim,incorporatedSchoolOrOfficersOrInstructors,
    assertsEndorsementOrAuthorityOrApproval,forCommendationOrAdvertising]
structure Advertising where
  publicInMA : T
  promotionalPurpose91 : T
  untrueDeceptiveOrMisleadingFact : T
  knows : T
  discoverableOnReasonableInvestigation : T
  publicationRole91 : T
  protectedMediumOrAgency91B : T
  goodFaith : T
  goodsCommodityOrServiceForSale : T
  planOrScheme : T
  noSaleAtStatedPrice : T
  noSaleAtOtherCommunicatedPrice : T
  noSaleAtAll : T
def false91 (a : Advertising) :=
  every [a.publicInMA,a.promotionalPurpose91,a.untrueDeceptiveOrMisleadingFact,
    alt a.knows a.discoverableOnReasonableInvestigation,
    neg (every [a.publicationRole91,a.goodFaith,neg a.knows])]
def petition91 (a : Advertising) (agOrAggrieved : T) := both (false91 a) agOrAggrieved
def bait91A (a : Advertising) :=
  every [a.publicInMA,a.goodsCommodityOrServiceForSale,a.planOrScheme,alt a.noSaleAtStatedPrice a.noSaleAtAll]
def injunction91B (a : Advertising) (agOrAggrieved superiorCourt : T) :=
  every [a.publicInMA,a.goodsCommodityOrServiceForSale,agOrAggrieved,superiorCourt,
    anyOf [a.noSaleAtStatedPrice,a.noSaleAtOtherCommunicatedPrice,a.noSaleAtAll],
    neg (every [a.protectedMediumOrAgency91B,a.goodFaith,neg a.knows])]
def finance92 (willful fraudIntent makesPublishesCausesOrPermits qualifyingSubject falseStatement
    willfullyExaggerated tendsToUnderstate tendsToOverstate : T) :=
  every [willful,fraudIntent,makesPublishesCausesOrPermits,qualifyingSubject,
    alt falseStatement willfullyExaggerated,alt tendsToUnderstate tendsToOverstate]
def vehicle92A (sold knowsCoveredHistory disclosedInWritingOnBill policeVehicle nonPoliceUltimateUse
    isMAOrSubdivision distinctiveMarksRemoved markedStateVehicle singleColor : T) :=
  both sold (alt (both knowsCoveredHistory (neg disclosedInWritingOnBill))
    (every [policeVehicle,nonPoliceUltimateUse,neg isMAOrSubdivision,
      neg (both distinctiveMarksRemoved (alt (neg markedStateVehicle) singleColor))]))
def pedigree93 (registeredByFalsePretense breedSociety registrationCertificateOrTransfer
    knowing falsePedigreeWritten madeShownOrGiven : T) :=
  alt (every [registeredByFalsePretense,breedSociety,registrationCertificateOrTransfer])
    (every [knowing,falsePedigreeWritten,madeShownOrGiven])

structure Markers where
  willful : T
  intentional : T
  right : T
  boundaryMonumentOrMarkedTree : T
  mileageOrGuideOnPublicWayOrRail : T
  brokenInjuredRemovedDestroyed : T
  inscriptionDefacedOrAltered : T
  marredBuildingOrSignboard : T
  extinguishedOrDamagedListedFixturesAtCoveredPlace : T
  trafficDevice : T
  lawfullyPlacedUnderPublicAuthority : T
  onPublicWay : T
  damagedRemovedOrInterfered : T
def strictMind (willful intentional right : T) := every [willful,intentional,neg right]
def markers94 (m : Markers) :=
  both (strictMind m.willful m.intentional m.right)
    (anyOf [both (alt m.boundaryMonumentOrMarkedTree m.mileageOrGuideOnPublicWayOrRail)
      m.brokenInjuredRemovedDestroyed,both m.mileageOrGuideOnPublicWayOrRail m.inscriptionDefacedOrAltered,
      m.marredBuildingOrSignboard,m.extinguishedOrDamagedListedFixturesAtCoveredPlace,
      every [m.trafficDevice,m.lawfullyPlacedUnderPublicAuthority,m.onPublicWay,m.damagedRemovedOrInterfered]])
def historic95 (willful malicious historicalPlaceOrEventMarker removedMovedOrDamaged : T) :=
  every [alt willful malicious,historicalPlaceOrEventMarker,removedMovedOrDamaged]
def public96 (willful intentional right stateBuildingOrAppurtenance defacedMarredOrInjured : T) :=
  every [strictMind willful intentional right,stateBuildingOrAppurtenance,defacedMarredOrInjured]
def county97 (willful courtJailOrCorrection countyBusinessRoomOrBuildingOrAppurtenance marredOrInjured : T) :=
  every [willful,alt courtJailOrCorrection countyBusinessRoomOrBuildingOrAppurtenance,marredOrInjured]
def educational98 (willful intentional right wanton cause designatedBuilding relatedStructure
    relatedFurnitureApparatusOrProperty destroyedDefacedMarredOrInjured : T) :=
  every [alt (strictMind willful intentional right) (both wanton (neg cause)),designatedBuilding,
    alt relatedStructure relatedFurnitureApparatusOrProperty,destroyedDefacedMarredOrInjured]
inductive Payee | state | county deriving DecidableEq
def totalReimbursement (convicted : T) (required paid : Payee) (damage : Option Nat) (cents : Nat) :=
  every [convicted,money (required = paid),damage.map (· == cents)]
def restitution94 (convicted : T) := convicted

-- §75A uses days, each other maximum uses months. General = legislature
-- specified imprisonment without naming an institution.
inductive Place | absent | jail | house | state | general deriving DecidableEq
structure Sentence where
  place : Place
  months : Nat
  fine : Nat
def term (s : Sentence) (p : Place) (months : Nat) :=
  both (money (s.place = p)) (interval s.months 1 months)
def fineOnly (s : Sentence) (lo hi : Nat) :=
  both (money (s.place = .absent ∧ s.months = 0)) (interval s.fine lo hi)
def custodyOnly (s : Sentence) (t : T) := both t (money (s.fine = 0))
def unilateral (s : Sentence) (p : Place) (m lo hi : Nat) :=
  alt (fineOnly s lo hi) (custodyOnly s (term s p m))
def eitherBoth (s : Sentence) (p : Place) (m hi : Nat) :=
  alt (fineOnly s 1 hi) (both (term s p m) (interval s.fine 0 hi))
def days75A (houseDays fine : Nat) :=
  money (houseDays ≤ 30 ∧ fine ≤ 10000 ∧ (houseDays > 0 ∨ fine > 0))
inductive Rule
  | supply | gift | cheat | silver | gold | fur | land | attachment | control | saleMortgage
  | saleLease | collateral | receiving | lease | factor | education | schoolName | endorsement
  | misleading | bait | financial | usedVehicle | pedigree | marker | historic | stateBuilding
  | countyBusiness | churchSchool
def penalty (r : Rule) (s : Sentence) := match r with
  | .supply => eitherBoth s .house 12 50000
  | .gift => fineOnly s 1 30000
  | .cheat => alt (custodyOnly s (term s .state 120)) (unilateral s .jail 24 1 40000)
  | .silver => fineOnly s 1 10000
  | .gold => fineOnly s 1 50000
  | .fur => fineOnly s 20000 50000
  | .land | .control => unilateral s .general 12 1 100000
  | .attachment => custodyOnly s (alt (term s .state 36) (term s .jail 12))
  | .saleMortgage | .saleLease | .receiving => unilateral s .general 12 1 10000
  | .collateral => unilateral s .jail 24 1 50000
  | .lease | .education | .endorsement => eitherBoth s .general 12 100000
  | .factor => both (term s .general 60) (interval s.fine 1 500000)
  | .schoolName => fineOnly s 100000 100000
  | .misleading => fineOnly s 100000 200000
  | .bait => unilateral s .general 12 50000 100000
  | .financial => eitherBoth s .general 120 500000
  | .usedVehicle => fineOnly s 1000 50000
  | .pedigree => eitherBoth s .general 24 50000
  | .marker => unilateral s .general 6 1 20000
  | .historic => unilateral s .general 24 1 100000
  | .stateBuilding | .countyBusiness => unilateral s .general 24 10000 100000
  | .churchSchool => eitherBoth s .general 24 100000
-- §88 bare-text vs 266/88 complaint form. Compare officer's summary only
-- at the level of a single proposed fine or custody component.
def manual88 (s : Sentence) := unilateral s .general 60 1 500000
def relief11 (qualifiesAsJailOrHouse noPriorSimilarShown judicialDiscretionGranted : T) :=
  every [qualifiesAsJailOrHouse,noPriorSimilarShown,judicialDiscretionGranted]
def adjusted88 (s : Sentence) (authorizedRelief : T) :=
  alt (penalty .factor s) (both (manual88 s) authorizedRelief)
def executionBar23 (male localCustody : T) (months : Nat) :=
  every [male,localCustody,money (months > 30)]
-- Compare authority of the referenced provision with the body, separately
-- from whether a complaint can be amended.
inductive Subject | fraud | recognizance deriving DecidableEq
def operativeReference (chapter : Nat) : Option Subject :=
  if chapter = 266 then some .fraud else if chapter = 276 then some .recognizance else none

def machine : Machine := ⟨n,y,y,n,y,n,y,n,n,some 100,some 0⟩
def gift : Gift := ⟨n,y,n,n,n,n,n,y,n,n⟩
def personal : Personal := ⟨y,y,y,y,y,y,n,n,y,n,n,n,n⟩
def returning : Lease := ⟨y,n,some 11,y,n,n,y,n,n⟩
def letter : Notice := ⟨n,y,y,n,y,some 11,y,n⟩
def consignee : Consignment := ⟨y,y,y,n,y,n,y,y,n,n,n⟩
def school : Degree := ⟨y,y,y,y,n,n,n,y,n⟩
def ad : Advertising := ⟨y,y,y,n,y,n,n,n,y,y,y,n,n⟩
def traffic : Markers := ⟨y,y,n,n,n,n,n,n,n,y,y,y,y⟩
def oneYear := Sentence.mk .general 12 0
def twoYears := Sentence.mk .general 24 0

def under95or96 (convicted : T) (recipient : Payee) (damage : Option Nat) (paid : Nat) :=
  totalReimbursement convicted .state recipient damage paid
def under97 (convicted : T) (recipient : Payee) (damage : Option Nat) (paid : Nat) :=
  totalReimbursement convicted .county recipient damage paid
def decision88 (facts : Consignment) (s : Sentence) (localPunishment noPriorShown discretionGranted : T) :=
  both (factor88 facts) (adjusted88 s (relief11 localPunishment noPriorShown discretionGranted))
theorem attemptedAndReceived :
    use75A machine = y ∧ shortfall75A machine = n ∧
    use75A {machine with authorized := y} = n ∧
    shortfall75A {machine with obtainedListedBenefit := y,validSurrenderedValue := some 99} = y ∧
    shortfall75A {machine with obtainedListedBenefit := y,validSurrenderedValue := some 100} = n := by decide
theorem daysNotMonths : days75A 30 10000 = y ∧ days75A 31 1 = n ∧ days75A 0 0 = n := by decide
theorem supplyRequiresIntent : supply75B machine n n n y y n = n ∧
    supply75B machine n n n y y y = y ∧ supply75B machine n n n y n y = n := by decide
theorem exclusions : certificate gift = y ∧ certificate {gift with electronicMultipleUnaffiliated := y} = n ∧
    certificate {gift with prepaidCalling := y} = n := by decide
theorem deferral : short75C gift y = y ∧ short75C {gift with paymentNotDueUntilUse := y} y = n ∧
    refusal75C {gift with sold := n,offered := y} y = n ∧ short75C gift n = n := by decide
theorem feeAndNoticeDistinct :
    fees75D gift n y y = y ∧ fees75D gift y n n = none ∧
    notice75E gift y n y = n ∧ notice75E gift y n n = y ∧
    tip75F gift y y y = n ∧ tip75F gift y y n = y := by decide
theorem referenceMismatch :
    operativeReference 266 = some .fraud ∧ operativeReference 276 = some .recognizance ∧
    operativeReference 266 ≠ operativeReference 276 := by decide
theorem convictionInput : gross76 none y n = none ∧ gross76 n y y = n ∧
    penalty .cheat ⟨.jail,24,0⟩ = y ∧ penalty .cheat ⟨.jail,24,1⟩ = n := by decide
theorem silverThresholds :
    silver77 y y n n (some 924) = y ∧ silver77 y y n n (some 925) = n ∧
    silver77 y n y n (some 899) = y ∧ silver77 y n y n (some 900) = n ∧
    silver77 y n n y (some 900) = none := by decide
theorem goldScope :
    gold78 y y n n (some 1401) (some 1300) (some 1400) none none = y ∧
    gold78 y y n y (some 1401) (some 1300) (some 1400) none none = n ∧
    gold78 y n y n none none none (some 301) (some 200) = y := by decide
theorem exactExcess (a c : Nat) : excessByOne (some c) (some a) = y ↔ a+101 ≤ c := by
  simp [excessByOne,y]; omega
theorem furMinimum : fur79 n n y y y = y ∧ fur79 n n y y n = n ∧
    penalty .fur ⟨.absent,0,19999⟩ = n ∧ penalty .fur ⟨.absent,0,20000⟩ = y := by decide
theorem noticeTiming : land80 y y y y n = y ∧ land80 y y y n y = y ∧ land80 y y y y y = n ∧
    attachment81 y y y n n = n ∧ attachment81 y y n n y = n := by decide
theorem independentRoutes82 :
    movables82 {personal with removedConcealedOrAssisted := n,assentsToSuchRemovalOrConcealment := y} = y ∧
    movables82 {personal with mortgaged := n,containerOrImplementOfUnlawfulLiquorSale := y} = y ∧
    movables82 {personal with fraudulentPurposeBeyondMortgagee := n} = n := by decide
theorem bothAbsent :
    alienate83 personal = y ∧ alienate83 {personal with mortgageeWrittenConsent := y} = n ∧
    alienate83 {personal with granteeInformedMortgage := y} = n ∧
    alienate84 {personal with granteeInformedLease := y} = n ∧
    alienate84 {personal with ownerOrLessorWrittenConsent := none} = none := by decide
theorem thirdPartyNexus :
    collateral85 y y n n = n ∧ collateral85 y y y y = n ∧
    receiving86 n y n n y n = n ∧ receiving86 y n n y n y = y := by decide
theorem clockSeparation :
    leased87 {returning with daysAfterExpiration := some 10} = n ∧ primaFacie87 letter = y ∧
    leased87 returning = y ∧ primaFacie87 {letter with daysAfterProperNotice := some 10} = n := by decide
theorem clocksDiffer (expiration notice : Nat) :
    (10 < expiration ∧ ¬ (10 < notice)) ↔ (11 ≤ expiration ∧ notice ≤ 10) := by omega
theorem properNotice : proper {letter with addressAtLease := n} = n ∧
    proper {letter with certified := n,registeredMail := y} = y ∧
    proper {letter with addressAtLease := n,actual := y} = y ∧
    primaFacie87 {letter with certified := n,falseFictitiousMisleadingOrStaleMaterialInformationAtAcquisition := y} = y := by decide
theorem noAutomaticIntent :
    primaFacie87 letter = y ∧ judgment87 {returning with intentBeyondControl := none} letter = none ∧
    judgment87 {returning with intentBeyondControl := n} letter = n ∧ judgment87 returning letter = y := by decide
theorem evidenceDoesNotRewriteFinding (l : Lease) (a b : Notice) :
    judgment87 l a = judgment87 l b := by rfl
theorem defenses : leased87 {returning with unawareAnotherOwnedIt := y} = n ∧
    leased87 {returning with rightToAcquireOrDisposeAsDone := y} = n ∧
    restitution87 y y = y ∧ restitution87 n y = n := by decide
theorem differentNoticeToBuyer :
    alienate84 {personal with granteeInformedLease := y} = n ∧
    leased87 {returning with daysAfterExpiration := some 0,soldConveyedPledged := y} = y := by decide
theorem reportAndPolice : report87A y y n y = y ∧ properTown87A y n = y ∧
    listAndDisseminate87A none = none := by decide
theorem threeRoutes :
    factor88 consignee = y ∧ factor88 {consignee with securesOwnBorrowing := n} = n ∧
    factor88 {consignee with depositedOrPledged := n,disposedOrAppliedPropertyToOwnUse := y} = y ∧
    factor88 {consignee with depositedOrPledged := n,proceedsOrInstrumentFromDisposition := y,appliedProceedsToOwnUse := y} = y ∧
    factor88 {consignee with violatesGoodFaith := n} = n := by decide
theorem manualGap :
    manual88 ⟨.absent,0,10000⟩ = y ∧ penalty .factor ⟨.absent,0,10000⟩ = n ∧
    manual88 oneYear = y ∧ penalty .factor oneYear = n ∧
    penalty .factor ⟨.general,12,10000⟩ = y ∧ manual88 ⟨.general,12,10000⟩ = n := by decide
theorem separateDiscretion :
    adjusted88 oneYear (relief11 y y y) = y ∧ adjusted88 oneYear (relief11 y n y) = n ∧
    adjusted88 oneYear (relief11 none y y) = none ∧ adjusted88 ⟨.general,12,10000⟩ none = y := by decide
theorem undisclosedSite : executionBar23 y y 30 = n ∧ executionBar23 y y 31 = y ∧
    executionBar23 y none 60 = none := by decide
theorem conjunctiveAmounts (m f : Nat) :
    (penalty .factor ⟨.general,m,f⟩ = y) ↔ (1 ≤ m ∧ m ≤ 60 ∧ 1 ≤ f ∧ f ≤ 500000) := by
  by_cases a : 1 ≤ m <;> by_cases b : m ≤ 60 <;>
    by_cases c : 1 ≤ f <;> by_cases d : f ≤ 500000 <;>
    simp [penalty,term,interval,money,both,y,n,a,b,c,d]
theorem fixedNamePenalty :
    name89 school = y ∧ name89 {school with educationalInstitutionNameOn19190709 := y} = n ∧
    degree89 {school with educationalInstitutionNameOn19190709 := y} = y ∧
    penalty .schoolName ⟨.absent,0,99999⟩ = n ∧ penalty .education ⟨.absent,0,99999⟩ = y := by decide
theorem writingRequired : degree89 {school with writing := n} = n ∧
    degree89 {school with writing := n,offersOrConfers := y} = y ∧
    endorsement90 n y y y y = n := by decide
theorem advertisingDistinct :
    let f := {ad with noSaleAtStatedPrice := n,noSaleAtOtherCommunicatedPrice := y,planOrScheme := n}
    injunction91B f y y = y ∧ bait91A f = n ∧ false91 f = y := by decide
theorem mediaProtection :
    let f := {ad with publicationRole91 := y,protectedMediumOrAgency91B := y,goodFaith := y}
    false91 f = n ∧ injunction91B f y y = n ∧ injunction91B {f with knows := y} y y = y := by decide
theorem baitMinimum : penalty .bait ⟨.absent,0,49999⟩ = n ∧
    penalty .bait ⟨.absent,0,50000⟩ = y ∧ penalty .bait ⟨.general,1,50000⟩ = n := by decide
theorem intentAndDirection :
    finance92 y y y y n y y n = y ∧ finance92 y y y y y n n y = y ∧
    finance92 y n y y y n n y = n ∧ finance92 y y y y y n n n = n := by decide
theorem policeVehicle :
    vehicle92A y y n y y y n y n = y ∧ vehicle92A y n n y y y n y n = n ∧
    vehicle92A y y y y y n y y n = y ∧ vehicle92A y y y y y n y y y = n := by decide
theorem pedigreeBranches :
    pedigree93 y y y n n n = y ∧ pedigree93 n n n y y y = y ∧ pedigree93 n n n y n y = n := by decide
theorem markerAuthorization :
    markers94 traffic = y ∧ markers94 {traffic with lawfullyPlacedUnderPublicAuthority := n} = n ∧
    markers94 {traffic with right := y} = n ∧ restitution94 y = y := by decide
theorem noUniformMensRea : historic95 n y y y = y ∧ public96 y n n y y = n ∧ county97 y y n y = y ∧
    educational98 n n y y n y n y y = y ∧ educational98 n n y y y y n y y = n := by decide
theorem damageRecipients : totalReimbursement y .state .county (some 1000) 1000 = n ∧
    totalReimbursement y .county .county (some 1000) 1000 = y ∧
    totalReimbursement y .state .state (some 1000) 999 = n := by decide
theorem distinctDamageTerms :
    penalty .historic ⟨.absent,0,9999⟩ = y ∧ penalty .stateBuilding ⟨.absent,0,9999⟩ = n ∧
    penalty .countyBusiness ⟨.general,24,10000⟩ = n ∧ penalty .churchSchool ⟨.general,24,10000⟩ = y := by decide

theorem authorityRequired : decision88 consignee oneYear y y y = y ∧
    decision88 consignee oneYear n y y = n ∧ decision88 consignee oneYear none y y = none ∧
    decision88 {consignee with intentDefraudOwners := n} oneYear y y y = n := by decide
theorem distinctPayees :
    under95or96 y .state (some 100) 100 = y ∧ under97 y .state (some 100) 100 = n ∧
    under97 y .county (some 100) 100 = y ∧ under95or96 y .county (some 100) 100 = n := by decide
theorem statuteFormDisjoint (m f : Nat) (h : penalty .factor ⟨.general,m,f⟩ = y) :
    manual88 ⟨.general,m,f⟩ = n := by
  obtain ⟨a,b,c,_⟩ := (conjunctiveAmounts m f).mp h
  have nz : f ≠ 0 := by omega
  simp [manual88,unilateral,fineOnly,custodyOnly,term,interval,money,a,b,nz,y,n,alt,both]
  <;> split <;> simp_all

def rows : List (Nat × T) :=
  [(1714,both (machine75A machine) (days75A 30 0)),
   (1715,both (supply75B machine n n n y y y) (penalty .supply ⟨.house,12,0⟩)),
   (1716,both (gross76 y y n) (penalty .cheat ⟨.state,120,0⟩)),
   (1717,both (land80 y y n n n) (penalty .land oneYear)),
   (1718,both (attachment81 y y y n y) (penalty .attachment ⟨.state,36,0⟩)),
   (1719,both (movables82 personal) (penalty .control oneYear)),
   (1720,both (alienate83 personal) (penalty .saleMortgage oneYear)),
   (1721,both (alienate84 personal) (penalty .saleLease oneYear)),
   (1722,both (collateral85 y y y n) (penalty .collateral ⟨.jail,24,0⟩)),
   (1723,both (receiving86 y y n n y n) (penalty .receiving oneYear)),
   (1724,both (leased87 returning) (penalty .lease oneYear)),
   (1725,both (factor88 consignee) (penalty .factor ⟨.general,60,500000⟩)),
   (1726,both (degree89 school) (penalty .education oneYear)),
   (1727,both (endorsement90 y y y y y) (penalty .endorsement oneYear)),
   (1728,both (bait91A ad) (penalty .bait oneYear)),
   (1729,both (finance92 y y y y y n y n) (penalty .financial ⟨.general,120,0⟩)),
   (1730,both (pedigree93 n n n y y y) (penalty .pedigree twoYears)),
   (1731,both (markers94 traffic) (penalty .marker ⟨.general,6,0⟩)),
   (1732,both (historic95 n y y y) (penalty .historic twoYears)),
   (1733,both (public96 y y n y y) (penalty .stateBuilding twoYears)),
   (1734,both (county97 y y n y) (penalty .countyBusiness twoYears)),
   (1735,both (educational98 y y n n n y y n y) (penalty .churchSchool twoYears))]
def check : IO Unit := do
  for (i,a) in rows do
    unless a == y do throw (IO.userError s!"row {i}")
    IO.println s!"ROW {i}"
  let mut count := 0
  for x in [0:31] do
    for z in [0:31] do
      let l := {returning with daysAfterExpiration := some x}
      let t := {letter with daysAfterProperNotice := some z}
      unless leased87 l == some (decide (x > 10)) && primaFacie87 t == some (decide (z > 10)) do
        throw (IO.userError "clock check")
      count := count + 1
  IO.println s!"PASS {count} pairs"
#eval check
end Instruments

#print axioms Instruments.attemptedAndReceived
#print axioms Instruments.daysNotMonths
#print axioms Instruments.supplyRequiresIntent
#print axioms Instruments.exclusions
#print axioms Instruments.deferral
#print axioms Instruments.feeAndNoticeDistinct
#print axioms Instruments.referenceMismatch
#print axioms Instruments.convictionInput
#print axioms Instruments.silverThresholds
#print axioms Instruments.goldScope
#print axioms Instruments.exactExcess
#print axioms Instruments.furMinimum
#print axioms Instruments.noticeTiming
#print axioms Instruments.independentRoutes82
#print axioms Instruments.bothAbsent
#print axioms Instruments.thirdPartyNexus
#print axioms Instruments.clockSeparation
#print axioms Instruments.clocksDiffer
#print axioms Instruments.properNotice
#print axioms Instruments.noAutomaticIntent
#print axioms Instruments.evidenceDoesNotRewriteFinding
#print axioms Instruments.defenses
#print axioms Instruments.differentNoticeToBuyer
#print axioms Instruments.reportAndPolice
#print axioms Instruments.threeRoutes
#print axioms Instruments.manualGap
#print axioms Instruments.separateDiscretion
#print axioms Instruments.undisclosedSite
#print axioms Instruments.conjunctiveAmounts
#print axioms Instruments.fixedNamePenalty
#print axioms Instruments.writingRequired
#print axioms Instruments.advertisingDistinct
#print axioms Instruments.mediaProtection
#print axioms Instruments.baitMinimum
#print axioms Instruments.intentAndDirection
#print axioms Instruments.policeVehicle
#print axioms Instruments.pedigreeBranches
#print axioms Instruments.markerAuthorization
#print axioms Instruments.noUniformMensRea
#print axioms Instruments.damageRecipients
#print axioms Instruments.distinctDamageTerms
#print axioms Instruments.authorityRequired
#print axioms Instruments.distinctPayees
#print axioms Instruments.statuteFormDisjoint
